program project1;

uses
  crt,
  fp_joltc;

const
  // Kollisions-Ebenen (Object Layers)
  LAYER_NON_MOVING = 0; // Statische Objekte (Boden, Wände)
  LAYER_MOVING = 1;     // Bewegliche Objekte (Kugel)
  NUM_LAYERS = 2;

  // Grobe Kollisions-Ebenen zur Optimierung (BroadPhase Layers)
  BP_LAYER_NON_MOVING = 0;
  BP_LAYER_MOVING = 1;
  NUM_BP_LAYERS = 2;


type
  TCube = record
    HalfExtent: TJPH_Vec3;
    Pos: TJPH_RVec3;
    Shape: PJPH_BoxShape;
    Settings: PJPH_BodyCreationSettings;
    ID: TJPH_BodyID;
  end;

  procedure main;
  var
    // Jolt-Basissysteme für Speicher, Multithreading und Physik-Verwaltung
    tempAllocator: PJPH_TempAllocator;
    jobConfig: TJobSystemThreadPoolConfig;
    jobSystem: PJPH_JobSystem;
    objectLayerPairFilter: PJPH_ObjectLayerPairFilter;
    bpLayerInterface: PJPH_BroadPhaseLayerInterface;
    objVsBpFilter: PJPH_ObjectVsBroadPhaseLayerFilter;
    sysSettings: TJPH_PhysicsSystemSettings;
    physicsSystem: PJPH_PhysicsSystem;
    bodyInterface: PJPH_BodyInterface;

    // Allgemeine Vektoren und Rotationen
    vel: TJPH_Vec3;
    p: TJPH_RVec3;
    identityRot: TJPH_Quat;

    // 1. Boden (Floor)
    floor: TCube;

    // 2. Rechte Mauer (Wall)
    wall: TCube;

    // 3. Kugel (Sphere)
    spherePos: TJPH_RVec3;
    sphereShape: PJPH_SphereShape;
    sphereSettings: PJPH_BodyCreationSettings;
    sphereID: TJPH_BodyID;

    // Schleifenzähler und Terminal-Koordinaten
    i, x, y: int64;
  begin
    // =========================================================================
    // 1. Jolt Physics Grundsystem initialisieren
    // =========================================================================
    JPH_RegisterDefaultAllocator;
    JPH_CreateFactory;
    JPH_RegisterTypes;

    // 10 MB temporärer Arbeitsspeicher für Berechnungen pro Physik-Schritt
    tempAllocator := JPH_TempAllocatorImpl_Create(10 * 1024 * 1024);

    // Thread-Pool für parallele Physik-Berechnungen einrichten (-1 = alle CPU-Kerne)
    with jobConfig do begin
      maxJobs := JPH_MAX_PHYSICS_JOBS;
      maxBarriers := JPH_MAX_PHYSICS_BARRIERS;
      numThreads := -1;
    end;
    jobSystem := JPH_JobSystemThreadPool_Create(@jobConfig);

    // =========================================================================
    // 2. Kollisions-Filter als Tabellen einrichten
    // =========================================================================
    // Festlegen, welche Objekt-Ebenen miteinander kollidieren dürfen
    objectLayerPairFilter := JPH_ObjectLayerPairFilterTable_Create(NUM_LAYERS);
    JPH_ObjectLayerPairFilterTable_EnableCollision(objectLayerPairFilter, LAYER_NON_MOVING, LAYER_MOVING);
    JPH_ObjectLayerPairFilterTable_EnableCollision(objectLayerPairFilter, LAYER_MOVING, LAYER_MOVING);

    // Zuordnung der Objekt-Ebenen zu den groben BroadPhase-Ebenen
    bpLayerInterface := JPH_BroadPhaseLayerInterfaceTable_Create(NUM_LAYERS, NUM_BP_LAYERS);
    JPH_BroadPhaseLayerInterfaceTable_MapObjectToBroadPhaseLayer(bpLayerInterface, LAYER_NON_MOVING, BP_LAYER_NON_MOVING);
    JPH_BroadPhaseLayerInterfaceTable_MapObjectToBroadPhaseLayer(bpLayerInterface, LAYER_MOVING, BP_LAYER_MOVING);

    objVsBpFilter := JPH_ObjectVsBroadPhaseLayerFilterTable_Create(bpLayerInterface, NUM_BP_LAYERS, objectLayerPairFilter, NUM_LAYERS);

    // =========================================================================
    // 3. Physik-Welt (PhysicsSystem) erstellen
    // =========================================================================
    sysSettings.maxBodies := 1024;
    sysSettings.numBodyMutexes := 0;
    sysSettings.maxBodyPairs := 1024;
    sysSettings.maxContactConstraints := 1024;
    sysSettings.broadPhaseLayerInterface := bpLayerInterface;
    sysSettings.objectLayerPairFilter := objectLayerPairFilter;
    sysSettings.objectVsBroadPhaseLayerFilter := objVsBpFilter;

    physicsSystem := JPH_PhysicsSystem_Create(@sysSettings);
    bodyInterface := JPH_PhysicsSystem_GetBodyInterface(physicsSystem);

    // =========================================================================
    // 4. Statische Umgebung erstellen (Boden & rechte Mauer)
    // =========================================================================
    // Neutrale Rotation (keine Drehung) für alle statischen Körper
    identityRot.items := [0.0, 0.0, 0.0, 1.0];

    // 4a. Boden: Mittelpunkt bei Y = -1.0, halbe Höhe = 1.0 -> Oberfläche liegt exakt bei Y = 0.0
    floor.HalfExtent.items := [100.0, 1.0, 100.0];
    floor.Shape := JPH_BoxShape_Create(@floor.HalfExtent, JPH_DEFAULT_CONVEX_RADIUS);
    floor.Pos.items := [0.0, -1.0, 0.0];

    floor.Settings := JPH_BodyCreationSettings_Create3(floor.Shape, @floor.Pos, @identityRot, JPH_MotionType_Static, LAYER_NON_MOVING);
    floor.ID := JPH_BodyInterface_CreateAndAddBody(bodyInterface, floor.Settings, JPH_Activation_DontActivate);
    JPH_BodyCreationSettings_Destroy(floor.Settings);

    // 4b. Rechte Mauer: Mittelpunkt bei X = 8.0, halbe Dicke = 1.0 -> Vorderkante liegt exakt bei X = 7.0
    wall.HalfExtent.items := [1.0, 10.0, 10.0];
    wall.Shape := JPH_BoxShape_Create(@wall.HalfExtent, JPH_DEFAULT_CONVEX_RADIUS);
    wall.Pos.items := [8.0, 10.0, 0.0];

    wall.Settings := JPH_BodyCreationSettings_Create3(wall.Shape, @wall.Pos, @identityRot, JPH_MotionType_Static, LAYER_NON_MOVING);
    wall.ID := JPH_BodyInterface_CreateAndAddBody(bodyInterface, wall.Settings, JPH_Activation_DontActivate);
    JPH_BodyCreationSettings_Destroy(wall.Settings);

    // =========================================================================
    // 5. Dynamische Kugel erstellen (Radius 0.1m = 10cm, Start bei Y = 2.0m)
    // =========================================================================
    sphereShape := JPH_SphereShape_Create(0.1);
    spherePos.items := [0.0, 2.0, 0.0];

    sphereSettings := JPH_BodyCreationSettings_Create3(sphereShape, @spherePos, @identityRot, JPH_MotionType_Dynamic, LAYER_MOVING);
    // Elastizität (Restitution): 0.8 bedeutet, die Kugel behält 80 % ihrer Sprungenergie beim Aufprall
    JPH_BodyCreationSettings_SetRestitution(sphereSettings, 0.8);

    sphereID := JPH_BodyInterface_CreateAndAddBody(bodyInterface, sphereSettings, JPH_Activation_Activate);
    JPH_BodyCreationSettings_Destroy(sphereSettings);

    // Startgeschwindigkeit: 5.0 m/s nach rechts (+X)
    vel.items := [5.0, 0.0, 0.0];
    JPH_BodyInterface_SetLinearVelocity(bodyInterface, sphereID, @vel);

    // =========================================================================
    // 6. Simulation starten und im Terminal zeichnen (901 Schritte à 1/120s)
    // =========================================================================
    JPH_PhysicsSystem_OptimizeBroadPhase(physicsSystem);

    ClrScr;
    // Bodenlinie in Zeile 41 zeichnen (entspricht Y = 0.0m)
    GotoXY(1, 41);
    WriteLn(StringOfChar('=', 150));

    // Linke Vorderkante der Mauer (X = 7.0m) als vertikale Linie zeichnen
    x := Round(7.0 * 16) + 1;
    for y := 1 to 40 do begin
      GotoXY(x, y);
      Write('|');
    end;

    // Simulationsschleife (ca. 7,5 Sekunden Echtzeit bei 120 Hz)
    for i := 0 to 900 do begin
      JPH_PhysicsSystem_Update(physicsSystem, 1.0 / 120.0, 1, tempAllocator, jobSystem);
      JPH_BodyInterface_GetCenterOfMassPosition(bodyInterface, sphereID, @p);
      JPH_BodyInterface_GetLinearVelocity(bodyInterface, sphereID, @vel);

      // Welt-Koordinaten (Meter) in Terminal-Spalten/Zeilen umrechnen (1 Meter = 16 Zeichen)
      x := Trunc(p.x * 16) + 1;
      y := 40 - Trunc(p.y * 16) + 1;

      // Farbe je nach Flugrichtung wählen: Weiß (15) nach rechts, Rot (4) nach links
      if vel.x > 0.0 then begin TextAttr := 15; end else begin TextAttr := 4; end;

      GotoXY(x, y);
      WriteLn('X');
    end;

    // Textfarbe zurücksetzen und Cursor unterhalb der Grafik platzieren
    TextAttr := 7;
    GotoXY(1, 42);

    // =========================================================================
    // 7. Speicher und Jolt-Objekte sauber aufräumen
    // =========================================================================
    JPH_BodyInterface_RemoveAndDestroyBody(bodyInterface, sphereID);
    JPH_BodyInterface_RemoveAndDestroyBody(bodyInterface, floor.ID);
    JPH_BodyInterface_RemoveAndDestroyBody(bodyInterface, wall.ID);

    JPH_Shape_Destroy(sphereShape);
    JPH_Shape_Destroy(floor.Shape);
    JPH_Shape_Destroy(wall.Shape);

    JPH_PhysicsSystem_Destroy(physicsSystem);
    JPH_JobSystem_Destroy(jobSystem);
    JPH_TempAllocator_Destroy(tempAllocator);
    JPH_UnregisterTypes;
    JPH_DestroyFactory;
  end;

begin
  main;
end.
