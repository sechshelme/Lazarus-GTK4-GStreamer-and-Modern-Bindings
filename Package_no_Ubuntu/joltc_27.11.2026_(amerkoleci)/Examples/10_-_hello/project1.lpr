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
    objLayerPairFilter: PJPH_ObjectLayerPairFilter;
    bpLayerInterface: PJPH_BroadPhaseLayerInterface;
    objVsBpFilter: PJPH_ObjectVsBroadPhaseLayerFilter;
    sysSettings: TJPH_PhysicsSystemSettings;
    physicsSystem: PJPH_PhysicsSystem;
    bodyInterface: PJPH_BodyInterface;
    floorHalfExtent, vel: TJPH_Vec3;
    floorPos, spherePos, p: TJPH_RVec3;
    floorShape: PJPH_BoxShape;
    identityRot: TJPH_Quat;
    floorSettings, sphereSettings: PJPH_BodyCreationSettings;
    floorID, sphereID: TJPH_BodyID;
    sphereShape: PJPH_SphereShape;
    deltaTime: single;
    i: integer;
  begin
    // 1. Jolt Basis-Systeme initialisieren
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

    // 2. Kollisions-Layer konfigurieren
    objLayerPairFilter := JPH_ObjectLayerPairFilterTable_Create(NUM_LAYERS);
    JPH_ObjectLayerPairFilterTable_EnableCollision(objLayerPairFilter, LAYER_NON_MOVING, LAYER_MOVING);
    JPH_ObjectLayerPairFilterTable_EnableCollision(objLayerPairFilter, LAYER_MOVING, LAYER_MOVING);

    bpLayerInterface := JPH_BroadPhaseLayerInterfaceTable_Create(NUM_LAYERS, NUM_BP_LAYERS);
    JPH_BroadPhaseLayerInterfaceTable_MapObjectToBroadPhaseLayer(bpLayerInterface, LAYER_NON_MOVING, BP_LAYER_NON_MOVING);
    JPH_BroadPhaseLayerInterfaceTable_MapObjectToBroadPhaseLayer(bpLayerInterface, LAYER_MOVING, BP_LAYER_MOVING);

    objVsBpFilter := JPH_ObjectVsBroadPhaseLayerFilterTable_Create(bpLayerInterface, NUM_BP_LAYERS, objLayerPairFilter, NUM_LAYERS);

    with sysSettings do begin
      maxBodies := 1024;
      numBodyMutexes := 0;
      maxBodyPairs := 1024;
      maxContactConstraints := 1024;
      broadPhaseLayerInterface := bpLayerInterface;
      objectLayerPairFilter := objLayerPairFilter;
      objectVsBroadPhaseLayerFilter := objVsBpFilter;
    end;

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

    // 5. Dynamische Kugel erstellen (Radius 0.5m, startet in 5m Höhe)
    sphereShape := JPH_SphereShape_Create(0.5);
    spherePos.items := [0.0, 5.0, 0.0];

    sphereSettings := JPH_BodyCreationSettings_Create3(sphereShape, @spherePos, @identityRot, JPH_MotionType_Dynamic, LAYER_MOVING);
    JPH_BodyCreationSettings_SetRestitution(sphereSettings, 0.8);

    sphereID := JPH_BodyInterface_CreateAndAddBody(bodyInterface, sphereSettings, JPH_Activation_Activate);
    JPH_BodyCreationSettings_Destroy(sphereSettings);

    // 6. Simulation starten (60 Hz)
    JPH_PhysicsSystem_OptimizeBroadPhase(physicsSystem);

    deltaTime := 1.0 / 60.0;
    for i := 0 to 149 do begin
      JPH_PhysicsSystem_Update(physicsSystem, 1.0 / 60.0, 1, tempAllocator, jobSystem);
      JPH_BodyInterface_GetCenterOfMassPosition(bodyInterface, sphereID, @p);
      JPH_BodyInterface_GetLinearVelocity(bodyInterface, sphereID, @vel);
      WriteLn(i: 4, ' | Pos: X=', p.x: 4: 2, ' Y=', p.y: 4: 2, ' Z=', p.z: 4: 2,
                   ' | Tempo: X=', vel.x: 5: 2, ' Y=', vel.y: 5: 2, ' Z=', vel.z: 5: 2, ' m/s');
    end;

    // 7. Aufräumen
    JPH_BodyInterface_RemoveAndDestroyBody(bodyInterface, sphereID);
    JPH_BodyInterface_RemoveAndDestroyBody(bodyInterface, floorID);
    JPH_Shape_Destroy(sphereShape);
    JPH_Shape_Destroy(floorShape);

    JPH_PhysicsSystem_Destroy(physicsSystem);
    JPH_JobSystem_Destroy(jobSystem);
    JPH_TempAllocator_Destroy(tempAllocator);
    JPH_UnregisterTypes;
    JPH_DestroyFactory;

    WriteLn('ende');
  end;

begin
  main;
end.
