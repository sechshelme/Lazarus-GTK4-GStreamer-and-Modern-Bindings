program project1;

uses
  fp_joltc;

const
  LAYER_NON_MOVING = 0;
  LAYER_MOVING = 1;
  NUM_LAYERS = 2;

  BP_LAYER_NON_MOVING = 0;
  BP_LAYER_MOVING = 1;
  NUM_BP_LAYERS = 2;

procedure main;
var
  tempAllocator: PJPH_TempAllocator;
  jobConfig: TJobSystemThreadPoolConfig;
  jobSystem: PJPH_JobSystem;
  objectLayerPairFilter: PJPH_ObjectLayerPairFilter;
  bpLayerInterface: PJPH_BroadPhaseLayerInterface;
  objVsBpFilter: PJPH_ObjectVsBroadPhaseLayerFilter;
  sysSettings: TJPH_PhysicsSystemSettings;
  physicsSystem: PJPH_PhysicsSystem;
  bodyInterface: PJPH_BodyInterface;

  floorHalfExtent, vel: TJPH_Vec3;
  floorPos, spherePos, p: TJPH_RVec3;
  identityRot: TJPH_Quat;

  floorShape: PJPH_BoxShape;
  sphereShape: PJPH_SphereShape;
  floorSettings, sphereSettings: PJPH_BodyCreationSettings;
  floorID, sphereID: TJPH_BodyID;
  i: integer;
begin
  // 1. Jolt initialisieren
  JPH_RegisterDefaultAllocator;
  JPH_CreateFactory;
  JPH_RegisterTypes;

  tempAllocator := JPH_TempAllocatorImpl_Create(10 * 1024 * 1024);
  with jobConfig do begin
    maxJobs := JPH_MAX_PHYSICS_JOBS;
    maxBarriers := JPH_MAX_PHYSICS_BARRIERS;
    numThreads := -1;
  end;
  jobSystem := JPH_JobSystemThreadPool_Create(@jobConfig);

  // 2. Kollisions-Filter als Tabellen einrichten (ersetzt die cdecl-Callbacks)
  objectLayerPairFilter := JPH_ObjectLayerPairFilterTable_Create(NUM_LAYERS);
  JPH_ObjectLayerPairFilterTable_EnableCollision(objectLayerPairFilter, LAYER_NON_MOVING, LAYER_MOVING);
  JPH_ObjectLayerPairFilterTable_EnableCollision(objectLayerPairFilter, LAYER_MOVING, LAYER_MOVING);

  bpLayerInterface := JPH_BroadPhaseLayerInterfaceTable_Create(NUM_LAYERS, NUM_BP_LAYERS);
  JPH_BroadPhaseLayerInterfaceTable_MapObjectToBroadPhaseLayer(bpLayerInterface, LAYER_NON_MOVING, BP_LAYER_NON_MOVING);
  JPH_BroadPhaseLayerInterfaceTable_MapObjectToBroadPhaseLayer(bpLayerInterface, LAYER_MOVING, BP_LAYER_MOVING);

  objVsBpFilter := JPH_ObjectVsBroadPhaseLayerFilterTable_Create(bpLayerInterface, NUM_BP_LAYERS, objectLayerPairFilter, NUM_LAYERS);

  // 3. Physik-System erstellen
  sysSettings.maxBodies := 1024;
  sysSettings.numBodyMutexes := 0;
  sysSettings.maxBodyPairs := 1024;
  sysSettings.maxContactConstraints := 1024;
  sysSettings.broadPhaseLayerInterface := bpLayerInterface;
  sysSettings.objectLayerPairFilter := objectLayerPairFilter;
  sysSettings.objectVsBroadPhaseLayerFilter := objVsBpFilter;

  physicsSystem := JPH_PhysicsSystem_Create(@sysSettings);
  bodyInterface := JPH_PhysicsSystem_GetBodyInterface(physicsSystem);

  // 4. Statischen Boden erstellen (Box 100x1x100 bei Y = -1.0)
  floorHalfExtent.items := [100.0, 1.0, 100.0];
  floorShape := JPH_BoxShape_Create(@floorHalfExtent, JPH_DEFAULT_CONVEX_RADIUS);

  floorPos.items := [0.0, -1.0, 0.0];
  identityRot.items := [0.0, 0.0, 0.0, 1.0];

  floorSettings := JPH_BodyCreationSettings_Create3(floorShape, @floorPos, @identityRot, JPH_MotionType_Static, LAYER_NON_MOVING);
  floorID := JPH_BodyInterface_CreateAndAddBody(bodyInterface, floorSettings, JPH_Activation_DontActivate);
  JPH_BodyCreationSettings_Destroy(floorSettings);

  // 5. Dynamische Kugel erstellen (Radius 0.5m, startet bei Y = 2.0m)
  sphereShape := JPH_SphereShape_Create(0.5);
  spherePos.items := [0.0, 2.0, 0.0];

  sphereSettings := JPH_BodyCreationSettings_Create3(sphereShape, @spherePos, @identityRot, JPH_MotionType_Dynamic, LAYER_MOVING);
  // Optional wie im zweiten Demo:
  JPH_BodyCreationSettings_SetRestitution(sphereSettings, 0.8);
  // JPH_BodyCreationSettings_SetAllowSleeping(sphereSettings, False);

  sphereID := JPH_BodyInterface_CreateAndAddBody(bodyInterface, sphereSettings, JPH_Activation_Activate);
  JPH_BodyCreationSettings_Destroy(sphereSettings);

  // Startgeschwindigkeit nach unten setzen (-5.0 m/s)
  vel.items := [0.0, 0.0, 5.0];
  JPH_BodyInterface_SetLinearVelocity(bodyInterface, sphereID, @vel);

  // 6. Simulation starten (50 Schritte)
  JPH_PhysicsSystem_OptimizeBroadPhase(physicsSystem);

  for i := 0 to 149 do begin
    JPH_PhysicsSystem_Update(physicsSystem, 1.0 / 60.0, 1, tempAllocator, jobSystem);
    JPH_BodyInterface_GetCenterOfMassPosition(bodyInterface, sphereID, @p);
    JPH_BodyInterface_GetLinearVelocity(bodyInterface, sphereID, @vel);
    WriteLn(i: 4, ' | Pos: X=', p.x: 4: 2, ' Y=', p.y: 4: 2, ' Z=', p.z: 4: 2,
                 ' | Tempo: X=', vel.x: 5: 2, ' Y=', vel.y: 5: 2, ' Z=', vel.z: 5: 2, ' m/s');
  end;
  // 7. Sauber aufräumen
  JPH_BodyInterface_RemoveAndDestroyBody(bodyInterface, sphereID);
  JPH_BodyInterface_RemoveAndDestroyBody(bodyInterface, floorID);
  JPH_Shape_Destroy(sphereShape);
  JPH_Shape_Destroy(floorShape);

  JPH_PhysicsSystem_Destroy(physicsSystem);
  JPH_JobSystem_Destroy(jobSystem);
  JPH_TempAllocator_Destroy(tempAllocator);
  JPH_UnregisterTypes;
  JPH_DestroyFactory;
end;

begin
  main;
end.

