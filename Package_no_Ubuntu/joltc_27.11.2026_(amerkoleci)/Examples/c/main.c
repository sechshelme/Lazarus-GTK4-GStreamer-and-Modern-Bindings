


// gcc main.c -o main -ljoltc

#include <stdio.h>
#include <stdlib.h>
//#include "joltc.h"
#include <Jolt/joltc.h>



// Layer-Definitionen
enum {
    LAYER_NON_MOVING = 0,
    LAYER_MOVING     = 1,
    NUM_LAYERS       = 2
};

enum {
    BP_LAYER_NON_MOVING = 0,
    BP_LAYER_MOVING     = 1,
    NUM_BP_LAYERS       = 2
};

int main(void) {
    // 1. Jolt Basis-Systeme initialisieren
    JPH_RegisterDefaultAllocator();
    JPH_CreateFactory();
    JPH_RegisterTypes();

    JPH_TempAllocator* tempAllocator = JPH_TempAllocatorImpl_Create(10 * 1024 * 1024);
    JobSystemThreadPoolConfig jobConfig = {
        .maxJobs = JPH_MAX_PHYSICS_JOBS,
        .maxBarriers = JPH_MAX_PHYSICS_BARRIERS,
        .numThreads = -1 // Automatisch alle CPU-Kerne nutzen
    };
    JPH_JobSystem* jobSystem = JPH_JobSystemThreadPool_Create(&jobConfig);

    // 2. Kollisions-Layer konfigurieren
    JPH_ObjectLayerPairFilter* objectLayerPairFilter = JPH_ObjectLayerPairFilterTable_Create(NUM_LAYERS);
    JPH_ObjectLayerPairFilterTable_EnableCollision(objectLayerPairFilter, LAYER_NON_MOVING, LAYER_MOVING);
    JPH_ObjectLayerPairFilterTable_EnableCollision(objectLayerPairFilter, LAYER_MOVING, LAYER_MOVING);

    JPH_BroadPhaseLayerInterface* bpLayerInterface = JPH_BroadPhaseLayerInterfaceTable_Create(NUM_LAYERS, NUM_BP_LAYERS);
    JPH_BroadPhaseLayerInterfaceTable_MapObjectToBroadPhaseLayer(bpLayerInterface, LAYER_NON_MOVING, BP_LAYER_NON_MOVING);
    JPH_BroadPhaseLayerInterfaceTable_MapObjectToBroadPhaseLayer(bpLayerInterface, LAYER_MOVING, BP_LAYER_MOVING);

    JPH_ObjectVsBroadPhaseLayerFilter* objVsBpFilter = JPH_ObjectVsBroadPhaseLayerFilterTable_Create(
        bpLayerInterface, NUM_BP_LAYERS, objectLayerPairFilter, NUM_LAYERS);

    // 3. Physik-Welt erstellen
    JPH_PhysicsSystemSettings sysSettings = {
        .maxBodies = 1024,
        .numBodyMutexes = 0,
        .maxBodyPairs = 1024,
        .maxContactConstraints = 1024,
        .broadPhaseLayerInterface = bpLayerInterface,
        .objectLayerPairFilter = objectLayerPairFilter,
        .objectVsBroadPhaseLayerFilter = objVsBpFilter
    };
    JPH_PhysicsSystem* physicsSystem = JPH_PhysicsSystem_Create(&sysSettings);
    JPH_BodyInterface* bodyInterface = JPH_PhysicsSystem_GetBodyInterface(physicsSystem);

    // 4. Statischen Boden erstellen (Box 100x1x100 bei Y = -1.0)
    JPH_Vec3 floorHalfExtent = { 100.0f, 1.0f, 100.0f };
    JPH_BoxShape* floorShape = JPH_BoxShape_Create(&floorHalfExtent, JPH_DEFAULT_CONVEX_RADIUS);
    JPH_RVec3 floorPos = { 0.0f, -1.0f, 0.0f };
    JPH_Quat identityRot = { 0.0f, 0.0f, 0.0f, 1.0f };

    JPH_BodyCreationSettings* floorSettings = JPH_BodyCreationSettings_Create3(
        (const JPH_Shape*)floorShape, &floorPos, &identityRot, JPH_MotionType_Static, LAYER_NON_MOVING);
    JPH_BodyID floorID = JPH_BodyInterface_CreateAndAddBody(bodyInterface, floorSettings, JPH_Activation_DontActivate);
    JPH_BodyCreationSettings_Destroy(floorSettings);

    // 5. Dynamische Kugel erstellen (Radius 0.5m, startet in 5m Höhe)
    JPH_SphereShape* sphereShape = JPH_SphereShape_Create(0.5f);
    JPH_RVec3 spherePos = { 0.0f, 5.0f, 0.0f };

    JPH_BodyCreationSettings* sphereSettings = JPH_BodyCreationSettings_Create3(
        (const JPH_Shape*)sphereShape, &spherePos, &identityRot, JPH_MotionType_Dynamic, LAYER_MOVING);

JPH_BodyCreationSettings_SetRestitution(sphereSettings, 0.8f); // 80 % Sprungkraft


    JPH_BodyID sphereID = JPH_BodyInterface_CreateAndAddBody(bodyInterface, sphereSettings, JPH_Activation_Activate);
    JPH_BodyCreationSettings_Destroy(sphereSettings);

    // 6. Simulation starten (60 Hz)
    JPH_PhysicsSystem_OptimizeBroadPhase(physicsSystem);

    const float deltaTime = 1.0f / 60.0f;
    for (int step = 0; step < 120; ++step) {
        JPH_PhysicsSystem_Update(physicsSystem, deltaTime, 1, tempAllocator, jobSystem);

        JPH_RVec3 pos;
        JPH_Vec3 vel;
        JPH_BodyInterface_GetCenterOfMassPosition(bodyInterface, sphereID, &pos);
        JPH_BodyInterface_GetLinearVelocity(bodyInterface, sphereID, &vel);

        printf("Schritt %3d: Hoehe Y = %6.3f m | Geschwindigkeit Y = %6.3f m/s\n", step, pos.y, vel.y);
    }

    // 7. Aufräumen
    JPH_BodyInterface_RemoveAndDestroyBody(bodyInterface, sphereID);
    JPH_BodyInterface_RemoveAndDestroyBody(bodyInterface, floorID);
    JPH_Shape_Destroy((JPH_Shape*)sphereShape);
    JPH_Shape_Destroy((JPH_Shape*)floorShape);

    JPH_PhysicsSystem_Destroy(physicsSystem);
    JPH_JobSystem_Destroy(jobSystem);
    JPH_TempAllocator_Destroy(tempAllocator);
    JPH_UnregisterTypes();
    JPH_DestroyFactory();

    return 0;
}

