unit fp_joltc;

interface

const
  {$IFDEF Linux}
  libjoltc = 'joltc';
  {$ENDIF}

  {$IFDEF Windows}
  libjoltc = 'joltcdll';
  {$ENDIF}

type
  Tuint8_t = uint8;
  Puint8_t = ^Tuint8_t;
  PPuint8_t = ^Puint8_t;
  Tuint16_t = uint16;
  Puint16_t = ^Tuint16_t;
  PPuint16_t = ^Puint16_t;
  Tuint32_t = uint32;
  Puint32_t = ^Tuint32_t;
  PPuint32_t = ^Puint32_t;
  Tuint64_t = uint64;
  Puint64_t = ^Tuint64_t;
  PPuint64_t = ^Puint64_t;

  Tint8_t = int8;
  Pint8_t = ^Tint8_t;
  PPint8_t = ^Pint8_t;
  Tint16_t = int16;
  Pint16_t = ^Tint16_t;
  PPint16_t = ^Pint16_t;
  Tint32_t = int32;
  Pint32_t = ^Tint32_t;
  PPint32_t = ^Pint32_t;
  Tint64_t = int64;
  Pint64_t = ^Tint64_t;
  PPint64_t = ^Pint64_t;


  {$IFDEF FPC}
  {$PACKRECORDS C}
  {$ENDIF}


const
  JPH_DEFAULT_COLLISION_TOLERANCE = 1.0e-4;
  JPH_DEFAULT_PENETRATION_TOLERANCE = 1.0e-4;
  JPH_DEFAULT_CONVEX_RADIUS = 0.05;
  JPH_CAPSULE_PROJECTION_SLOP = 0.02;
  JPH_MAX_PHYSICS_JOBS = 2048;
  JPH_MAX_PHYSICS_BARRIERS = 8;
  JPH_INVALID_COLLISION_GROUP_ID = not (0);
  JPH_INVALID_COLLISION_SUBGROUP_ID = not (0);
  JPH_M_PI = 3.14159265358979323846;

type
  PJPH_Bool = ^TJPH_Bool;
  TJPH_Bool = Tuint32_t;

  PJPH_BodyID = ^TJPH_BodyID;
  TJPH_BodyID = Tuint32_t;

  PJPH_SubShapeID = ^TJPH_SubShapeID;
  TJPH_SubShapeID = Tuint32_t;

  PJPH_ObjectLayer = ^TJPH_ObjectLayer;
  TJPH_ObjectLayer = Tuint32_t;

  PJPH_BroadPhaseLayer = ^TJPH_BroadPhaseLayer;
  TJPH_BroadPhaseLayer = Tuint8_t;

  PJPH_CollisionGroupID = ^TJPH_CollisionGroupID;
  TJPH_CollisionGroupID = Tuint32_t;

  PJPH_CollisionSubGroupID = ^TJPH_CollisionSubGroupID;
  TJPH_CollisionSubGroupID = Tuint32_t;

  PJPH_CharacterID = ^TJPH_CharacterID;
  TJPH_CharacterID = Tuint32_t;

  PJPH_TempAllocator = type Pointer;
  PJPH_BroadPhaseLayerInterface = type Pointer;
  PJPH_ObjectVsBroadPhaseLayerFilter = type Pointer;
  PJPH_ObjectLayerPairFilter = type Pointer;
  PJPH_BroadPhaseLayerFilter = type Pointer;
  PJPH_ObjectLayerFilter = type Pointer;
  PJPH_BodyFilter = type Pointer;
  PJPH_ShapeFilter = type Pointer;
  PJPH_SimShapeFilter = type Pointer;
  PJPH_PhysicsStepListener = type Pointer;
  PJPH_PhysicsSystem = type Pointer;
  PJPH_PhysicsMaterial = type Pointer;
  PJPH_LinearCurve = type Pointer;
  PJPH_ShapeSettings = type Pointer;
  PJPH_ConvexShapeSettings = type Pointer;
  PJPH_SphereShapeSettings = type Pointer;
  PJPH_BoxShapeSettings = type Pointer;
  PJPH_PlaneShapeSettings = type Pointer;
  PJPH_TriangleShapeSettings = type Pointer;
  PJPH_CapsuleShapeSettings = type Pointer;
  PJPH_TaperedCapsuleShapeSettings = type Pointer;
  PJPH_CylinderShapeSettings = type Pointer;
  PJPH_TaperedCylinderShapeSettings = type Pointer;
  PJPH_ConvexHullShapeSettings = type Pointer;
  PJPH_CompoundShapeSettings = type Pointer;
  PJPH_StaticCompoundShapeSettings = type Pointer;
  PJPH_MutableCompoundShapeSettings = type Pointer;
  PJPH_MeshShapeSettings = type Pointer;
  PJPH_HeightFieldShapeSettings = type Pointer;
  PJPH_RotatedTranslatedShapeSettings = type Pointer;
  PJPH_ScaledShapeSettings = type Pointer;
  PJPH_OffsetCenterOfMassShapeSettings = type Pointer;
  PJPH_EmptyShapeSettings = type Pointer;
  PJPH_Shape = type Pointer;
  PPJPH_Shape = ^PJPH_Shape;
  PJPH_ConvexShape = type Pointer;
  PJPH_SphereShape = type Pointer;
  PJPH_BoxShape = type Pointer;
  PJPH_PlaneShape = type Pointer;
  PJPH_CapsuleShape = type Pointer;
  PJPH_CylinderShape = type Pointer;
  PJPH_TaperedCylinderShape = type Pointer;
  PJPH_TriangleShape = type Pointer;
  PJPH_TaperedCapsuleShape = type Pointer;
  PJPH_ConvexHullShape = type Pointer;
  PJPH_CompoundShape = type Pointer;
  PJPH_StaticCompoundShape = type Pointer;
  PJPH_MutableCompoundShape = type Pointer;
  PJPH_MeshShape = type Pointer;
  PJPH_HeightFieldShape = type Pointer;
  PJPH_DecoratedShape = type Pointer;
  PJPH_RotatedTranslatedShape = type Pointer;
  PJPH_ScaledShape = type Pointer;
  PJPH_OffsetCenterOfMassShape = type Pointer;
  PJPH_EmptyShape = type Pointer;
  PJPH_BodyCreationSettings = type Pointer;
  PJPH_BodyInterface = type Pointer;
  PJPH_BodyLockInterface = type Pointer;
  PJPH_BroadPhaseQuery = type Pointer;
  PJPH_NarrowPhaseQuery = type Pointer;
  PJPH_MotionProperties = type Pointer;
  PJPH_Body = type Pointer;
  PJPH_ContactListener = type Pointer;
  PJPH_ContactManifold = type Pointer;
  PJPH_GroupFilter = type Pointer;
  PJPH_GroupFilterTable = type Pointer;
  PJPH_SoftBodyCreationSettings = type Pointer;
  PJPH_SoftBodySharedSettings = type Pointer;
  PJPH_SoftBodyMotionProperties = type Pointer;
  PJPH_SoftBodyContactListener = type Pointer;
  PJPH_SoftBodyManifold = type Pointer;

type
  PJPH_PhysicsUpdateError = ^TJPH_PhysicsUpdateError;
  TJPH_PhysicsUpdateError = longint;
const
  JPH_PhysicsUpdateError_None = 0;
  JPH_PhysicsUpdateError_ManifoldCacheFull = 1 shl 0;
  JPH_PhysicsUpdateError_BodyPairCacheFull = 1 shl 1;
  JPH_PhysicsUpdateError_ContactConstraintsFull = 1 shl 2;
  _JPH_PhysicsUpdateError_Count = (1 shl 2) + 1;
  _JPH_PhysicsUpdateError_Force32 = $7fffffff;

type
  PJPH_BodyType = ^TJPH_BodyType;
  TJPH_BodyType = longint;
const
  JPH_BodyType_Rigid = 0;
  JPH_BodyType_Soft = 1;
  _JPH_BodyType_Count = 2;
  _JPH_BodyType_Force32 = $7fffffff;

type
  PJPH_MotionType = ^TJPH_MotionType;
  TJPH_MotionType = longint;
const
  JPH_MotionType_Static = 0;
  JPH_MotionType_Kinematic = 1;
  JPH_MotionType_Dynamic = 2;
  _JPH_MotionType_Count = 3;
  _JPH_MotionType_Force32 = $7fffffff;

type
  PJPH_Activation = ^TJPH_Activation;
  TJPH_Activation = longint;
const
  JPH_Activation_Activate = 0;
  JPH_Activation_DontActivate = 1;
  _JPH_Activation_Count = 2;
  _JPH_Activation_Force32 = $7fffffff;

type
  PJPH_ValidateResult = ^TJPH_ValidateResult;
  TJPH_ValidateResult = longint;
const
  JPH_ValidateResult_AcceptAllContactsForThisBodyPair = 0;
  JPH_ValidateResult_AcceptContact = 1;
  JPH_ValidateResult_RejectContact = 2;
  JPH_ValidateResult_RejectAllContactsForThisBodyPair = 3;
  _JPH_ValidateResult_Count = 4;
  _JPH_ValidateResult_Force32 = $7fffffff;

type
  PJPH_ShapeType = ^TJPH_ShapeType;
  TJPH_ShapeType = longint;
const
  JPH_ShapeType_Convex = 0;
  JPH_ShapeType_Compound = 1;
  JPH_ShapeType_Decorated = 2;
  JPH_ShapeType_Mesh = 3;
  JPH_ShapeType_HeightField = 4;
  JPH_ShapeType_SoftBody = 5;
  JPH_ShapeType_User1 = 6;
  JPH_ShapeType_User2 = 7;
  JPH_ShapeType_User3 = 8;
  JPH_ShapeType_User4 = 9;
  _JPH_ShapeType_Count = 10;
  _JPH_ShapeType_Force32 = $7fffffff;

type
  PJPH_ShapeSubType = ^TJPH_ShapeSubType;
  TJPH_ShapeSubType = longint;
const
  JPH_ShapeSubType_Sphere = 0;
  JPH_ShapeSubType_Box = 1;
  JPH_ShapeSubType_Triangle = 2;
  JPH_ShapeSubType_Capsule = 3;
  JPH_ShapeSubType_TaperedCapsule = 4;
  JPH_ShapeSubType_Cylinder = 5;
  JPH_ShapeSubType_ConvexHull = 6;
  JPH_ShapeSubType_StaticCompound = 7;
  JPH_ShapeSubType_MutableCompound = 8;
  JPH_ShapeSubType_RotatedTranslated = 9;
  JPH_ShapeSubType_Scaled = 10;
  JPH_ShapeSubType_OffsetCenterOfMass = 11;
  JPH_ShapeSubType_Mesh = 12;
  JPH_ShapeSubType_HeightField = 13;
  JPH_ShapeSubType_SoftBody = 14;
  _JPH_ShapeSubType_Count = 15;
  _JPH_ShapeSubType_Force32 = $7fffffff;

type
  PJPH_ConstraintType = ^TJPH_ConstraintType;
  TJPH_ConstraintType = longint;
const
  JPH_ConstraintType_Constraint = 0;
  JPH_ConstraintType_TwoBodyConstraint = 1;
  _JPH_ConstraintType_Count = 2;
  _JPH_ConstraintType_Force32 = $7fffffff;

type
  PJPH_ConstraintSubType = ^TJPH_ConstraintSubType;
  TJPH_ConstraintSubType = longint;
const
  JPH_ConstraintSubType_Fixed = 0;
  JPH_ConstraintSubType_Point = 1;
  JPH_ConstraintSubType_Hinge = 2;
  JPH_ConstraintSubType_Slider = 3;
  JPH_ConstraintSubType_Distance = 4;
  JPH_ConstraintSubType_Cone = 5;
  JPH_ConstraintSubType_SwingTwist = 6;
  JPH_ConstraintSubType_SixDOF = 7;
  JPH_ConstraintSubType_Path = 8;
  JPH_ConstraintSubType_Vehicle = 9;
  JPH_ConstraintSubType_RackAndPinion = 10;
  JPH_ConstraintSubType_Gear = 11;
  JPH_ConstraintSubType_Pulley = 12;
  JPH_ConstraintSubType_User1 = 13;
  JPH_ConstraintSubType_User2 = 14;
  JPH_ConstraintSubType_User3 = 15;
  JPH_ConstraintSubType_User4 = 16;
  _JPH_ConstraintSubType_Count = 17;
  _JPH_ConstraintSubType_Force32 = $7fffffff;

type
  PJPH_ConstraintSpace = ^TJPH_ConstraintSpace;
  TJPH_ConstraintSpace = longint;
const
  JPH_ConstraintSpace_LocalToBodyCOM = 0;
  JPH_ConstraintSpace_WorldSpace = 1;
  _JPH_ConstraintSpace_Count = 2;
  _JPH_ConstraintSpace_Force32 = $7fffffff;

type
  PJPH_MotionQuality = ^TJPH_MotionQuality;
  TJPH_MotionQuality = longint;
const
  JPH_MotionQuality_Discrete = 0;
  JPH_MotionQuality_LinearCast = 1;
  _JPH_MotionQuality_Count = 2;
  _JPH_MotionQuality_Force32 = $7fffffff;

type
  PJPH_OverrideMassProperties = ^TJPH_OverrideMassProperties;
  TJPH_OverrideMassProperties = longint;
const
  JPH_OverrideMassProperties_CalculateMassAndInertia = 0;
  JPH_OverrideMassProperties_CalculateInertia = 1;
  JPH_OverrideMassProperties_MassAndInertiaProvided = 2;
  _JPH_JPH_OverrideMassProperties_Count = 3;
  _JPH_JPH_OverrideMassProperties_Force32 = $7FFFFFFF;

type
  PJPH_AllowedDOFs = ^TJPH_AllowedDOFs;
  TJPH_AllowedDOFs = longint;
const
  JPH_AllowedDOFs_All = %111111;
  JPH_AllowedDOFs_TranslationX = %000001;
  JPH_AllowedDOFs_TranslationY = %000010;
  JPH_AllowedDOFs_TranslationZ = %000100;
  JPH_AllowedDOFs_RotationX = %001000;
  JPH_AllowedDOFs_RotationY = %010000;
  JPH_AllowedDOFs_RotationZ = %100000;
  JPH_AllowedDOFs_Plane2D = JPH_AllowedDOFs_TranslationX or JPH_AllowedDOFs_TranslationY or JPH_AllowedDOFs_RotationZ;
  _JPH_AllowedDOFs_Count = 64;
  _JPH_AllowedDOFs_Force32 = $7FFFFFFF;

type
  PJPH_GroundState = ^TJPH_GroundState;
  TJPH_GroundState = longint;
const
  JPH_GroundState_OnGround = 0;
  JPH_GroundState_OnSteepGround = 1;
  JPH_GroundState_NotSupported = 2;
  JPH_GroundState_InAir = 3;
  _JPH_GroundState_Count = 4;
  _JPH_GroundState_Force32 = $7FFFFFFF;

type
  PJPH_BackFaceMode = ^TJPH_BackFaceMode;
  TJPH_BackFaceMode = longint;
const
  JPH_BackFaceMode_IgnoreBackFaces = 0;
  JPH_BackFaceMode_CollideWithBackFaces = 1;
  _JPH_BackFaceMode_Count = 2;
  _JPH_BackFaceMode_Force32 = $7FFFFFFF;

type
  PJPH_ActiveEdgeMode = ^TJPH_ActiveEdgeMode;
  TJPH_ActiveEdgeMode = longint;
const
  JPH_ActiveEdgeMode_CollideOnlyWithActive = 0;
  JPH_ActiveEdgeMode_CollideWithAll = 1;
  _JPH_ActiveEdgeMode_Count = 2;
  _JPH_ActiveEdgeMode_Force32 = $7FFFFFFF;

type
  PJPH_CollectFacesMode = ^TJPH_CollectFacesMode;
  TJPH_CollectFacesMode = longint;
const
  JPH_CollectFacesMode_CollectFaces = 0;
  JPH_CollectFacesMode_NoFaces = 1;
  _JPH_CollectFacesMode_Count = 2;
  _JPH_CollectFacesMode_Force32 = $7FFFFFFF;

type
  PJPH_MotorState = ^TJPH_MotorState;
  TJPH_MotorState = longint;
const
  JPH_MotorState_Off = 0;
  JPH_MotorState_Velocity = 1;
  JPH_MotorState_Position = 2;
  _JPH_MotorState_Count = 3;
  _JPH_MotorState_Force32 = $7FFFFFFF;

type
  PJPH_CollisionCollectorType = ^TJPH_CollisionCollectorType;
  TJPH_CollisionCollectorType = longint;
const
  JPH_CollisionCollectorType_AllHit = 0;
  JPH_CollisionCollectorType_AllHitSorted = 1;
  JPH_CollisionCollectorType_ClosestHit = 2;
  JPH_CollisionCollectorType_AnyHit = 3;
  _JPH_CollisionCollectorType_Count = 4;
  _JPH_CollisionCollectorType_Force32 = $7FFFFFFF;

type
  PJPH_SwingType = ^TJPH_SwingType;
  TJPH_SwingType = longint;
const
  JPH_SwingType_Cone = 0;
  JPH_SwingType_Pyramid = 1;
  _JPH_SwingType_Count = 2;
  _JPH_SwingType_Force32 = $7FFFFFFF;

type
  PJPH_SixDOFConstraintAxis = ^TJPH_SixDOFConstraintAxis;
  TJPH_SixDOFConstraintAxis = longint;
const
  JPH_SixDOFConstraintAxis_TranslationX = 0;
  JPH_SixDOFConstraintAxis_TranslationY = 1;
  JPH_SixDOFConstraintAxis_TranslationZ = 2;
  JPH_SixDOFConstraintAxis_RotationX = 3;
  JPH_SixDOFConstraintAxis_RotationY = 4;
  JPH_SixDOFConstraintAxis_RotationZ = 5;
  _JPH_SixDOFConstraintAxis_Num = 6;
  _JPH_SixDOFConstraintAxis_NumTranslation = JPH_SixDOFConstraintAxis_TranslationZ + 1;
  _JPH_SixDOFConstraintAxis_Force32 = $7FFFFFFF;

type
  PJPH_SpringMode = ^TJPH_SpringMode;
  TJPH_SpringMode = longint;
const
  JPH_SpringMode_FrequencyAndDamping = 0;
  JPH_SpringMode_StiffnessAndDamping = 1;
  _JPH_SpringMode_Count = 2;
  _JPH_SpringMode_Force32 = $7FFFFFFF;

type
  PJPH_BodyManager_ShapeColor = ^TJPH_BodyManager_ShapeColor;
  TJPH_BodyManager_ShapeColor = longint;
const
  JPH_BodyManager_ShapeColor_InstanceColor = 0;
  JPH_BodyManager_ShapeColor_ShapeTypeColor = 1;
  JPH_BodyManager_ShapeColor_MotionTypeColor = 2;
  JPH_BodyManager_ShapeColor_SleepColor = 3;
  JPH_BodyManager_ShapeColor_IslandColor = 4;
  JPH_BodyManager_ShapeColor_MaterialColor = 5;
  _JPH_BodyManager_ShapeColor_Count = 6;
  _JPH_BodyManager_ShapeColor_Force32 = $7FFFFFFF;

type
  PJPH_DebugRenderer_CastShadow = ^TJPH_DebugRenderer_CastShadow;
  TJPH_DebugRenderer_CastShadow = longint;
const
  JPH_DebugRenderer_CastShadow_On = 0;
  JPH_DebugRenderer_CastShadow_Off = 1;
  _JPH_DebugRenderer_CastShadow_Count = 2;
  _JPH_DebugRenderer_CastShadow_Force32 = $7FFFFFFF;

type
  PJPH_DebugRenderer_DrawMode = ^TJPH_DebugRenderer_DrawMode;
  TJPH_DebugRenderer_DrawMode = longint;
const
  JPH_DebugRenderer_DrawMode_Solid = 0;
  JPH_DebugRenderer_DrawMode_Wireframe = 1;
  _JPH_DebugRenderer_DrawMode_Count = 2;
  _JPH_DebugRenderer_DrawMode_Force32 = $7FFFFFFF;

type
  PJPH_Mesh_Shape_BuildQuality = ^TJPH_Mesh_Shape_BuildQuality;
  TJPH_Mesh_Shape_BuildQuality = longint;
const
  JPH_Mesh_Shape_BuildQuality_FavorRuntimePerformance = 0;
  JPH_Mesh_Shape_BuildQuality_FavorBuildSpeed = 1;
  _JPH_Mesh_Shape_BuildQuality_Count = 2;
  _JPH_Mesh_Shape_BuildQuality_Force32 = $7FFFFFFF;

type
  PJPH_TransmissionMode = ^TJPH_TransmissionMode;
  TJPH_TransmissionMode = longint;
const
  JPH_TransmissionMode_Auto = 0;
  JPH_TransmissionMode_Manual = 1;
  _JPH_TransmissionMode_Count = 2;
  _JPH_TransmissionMode_Force32 = $7FFFFFFF;

type
  PJPH_SoftBodyConstraintColor = ^TJPH_SoftBodyConstraintColor;
  TJPH_SoftBodyConstraintColor = longint;
const
  JPH_SoftBodyConstraintColor_ConstraintType = 0;
  JPH_SoftBodyConstraintColor_ConstraintGroup = 1;
  JPH_SoftBodyConstraintColor_ConstraintOrder = 2;
  _JPH_SoftBodyConstraintColor_Count = 3;
  _JPH_SoftBodyConstraintColor_Force32 = $7FFFFFFF;

type
  PJPH_Vec3 = ^TJPH_Vec3;
  TJPH_Vec3 = record
    case byte of
      1: (x, y, z: single);
      2: (items: array[0..2] of single);
  end;

  PJPH_Vec4 = ^TJPH_Vec4;
  TJPH_Vec4 = record
    case byte of
      1: (x, y, z, w: single);
      2: (items: array[0..3] of single);
  end;

  PJPH_Quat = ^TJPH_Quat;
  TJPH_Quat = record
    case byte of
      1: (x, y, z, w: single);
      2: (items: array[0..3] of single);
  end;

  PJPH_Plane = ^TJPH_Plane;
  TJPH_Plane = record
    normal: TJPH_Vec3;
    distance: single;
  end;

  PJPH_Mat4 = ^TJPH_Mat4;
  TJPH_Mat4 = record
    column: array[0..3] of TJPH_Vec4;
  end;

  PJPH_Point = ^TJPH_Point;
  TJPH_Point = record
    case byte of
      1: (x, y: single);
      2: (items: array[0..1] of single);
  end;

type
  PJPH_RVec3 = ^TJPH_RVec3;
  TJPH_RVec3 = TJPH_Vec3;

  PJPH_RMat4 = ^TJPH_RMat4;
  TJPH_RMat4 = TJPH_Mat4;

type
  PJPH_Color = ^TJPH_Color;
  TJPH_Color = Tuint32_t;

  PJPH_AABox = ^TJPH_AABox;
  TJPH_AABox = record
    min: TJPH_Vec3;
    max: TJPH_Vec3;
  end;

  PJPH_Triangle = ^TJPH_Triangle;
  TJPH_Triangle = record
    v1: TJPH_Vec3;
    v2: TJPH_Vec3;
    v3: TJPH_Vec3;
    materialIndex: Tuint32_t;
  end;

  PJPH_IndexedTriangleNoMaterial = ^TJPH_IndexedTriangleNoMaterial;
  TJPH_IndexedTriangleNoMaterial = record
    i1: Tuint32_t;
    i2: Tuint32_t;
    i3: Tuint32_t;
  end;

  PJPH_IndexedTriangle = ^TJPH_IndexedTriangle;
  TJPH_IndexedTriangle = record
    i1: Tuint32_t;
    i2: Tuint32_t;
    i3: Tuint32_t;
    materialIndex: Tuint32_t;
    userData: Tuint32_t;
  end;

  PJPH_MassProperties = ^TJPH_MassProperties;
  TJPH_MassProperties = record
    mass: single;
    inertia: TJPH_Mat4;
  end;

  PJPH_ContactSettings = ^TJPH_ContactSettings;
  TJPH_ContactSettings = record
    combinedFriction: single;
    combinedRestitution: single;
    invMassScale1: single;
    invInertiaScale1: single;
    invMassScale2: single;
    invInertiaScale2: single;
    isSensor: TJPH_Bool;
    relativeLinearSurfaceVelocity: TJPH_Vec3;
    relativeAngularSurfaceVelocity: TJPH_Vec3;
  end;

  PJPH_CollideSettingsBase = ^TJPH_CollideSettingsBase;
  TJPH_CollideSettingsBase = record
    activeEdgeMode: TJPH_ActiveEdgeMode;
    collectFacesMode: TJPH_CollectFacesMode;
    collisionTolerance: single;
    penetrationTolerance: single;
    activeEdgeMovementDirection: TJPH_Vec3;
  end;

  PJPH_CollideShapeSettings = ^TJPH_CollideShapeSettings;
  TJPH_CollideShapeSettings = record
    base: TJPH_CollideSettingsBase;
    maxSeparationDistance: single;
    backFaceMode: TJPH_BackFaceMode;
  end;

  PJPH_ShapeCastSettings = ^TJPH_ShapeCastSettings;
  TJPH_ShapeCastSettings = record
    base: TJPH_CollideSettingsBase;
    backFaceModeTriangles: TJPH_BackFaceMode;
    backFaceModeConvex: TJPH_BackFaceMode;
    useShrunkenShapeAndConvexRadius: boolean;
    returnDeepestPoint: boolean;
  end;

  PJPH_RayCastSettings = ^TJPH_RayCastSettings;
  TJPH_RayCastSettings = record
    backFaceModeTriangles: TJPH_BackFaceMode;
    backFaceModeConvex: TJPH_BackFaceMode;
    treatConvexAsSolid: boolean;
  end;

  PJPH_SpringSettings = ^TJPH_SpringSettings;
  TJPH_SpringSettings = record
    mode: TJPH_SpringMode;
    frequencyOrStiffness: single;
    damping: single;
  end;

  PJPH_MotorSettings = ^TJPH_MotorSettings;
  TJPH_MotorSettings = record
    springSettings: TJPH_SpringSettings;
    minForceLimit: single;
    maxForceLimit: single;
    minTorqueLimit: single;
    maxTorqueLimit: single;
  end;

  PJPH_SubShapeIDPair = ^TJPH_SubShapeIDPair;
  TJPH_SubShapeIDPair = record
    Body1ID: TJPH_BodyID;
    subShapeID1: TJPH_SubShapeID;
    Body2ID: TJPH_BodyID;
    subShapeID2: TJPH_SubShapeID;
  end;

  PJPH_BroadPhaseCastResult = ^TJPH_BroadPhaseCastResult;
  TJPH_BroadPhaseCastResult = record
    bodyID: TJPH_BodyID;
    fraction: single;
  end;

  PJPH_RayCastResult = ^TJPH_RayCastResult;
  TJPH_RayCastResult = record
    bodyID: TJPH_BodyID;
    fraction: single;
    subShapeID2: TJPH_SubShapeID;
  end;

  PJPH_CollidePointResult = ^TJPH_CollidePointResult;
  TJPH_CollidePointResult = record
    bodyID: TJPH_BodyID;
    subShapeID2: TJPH_SubShapeID;
  end;

  PJPH_CollideShapeResult = ^TJPH_CollideShapeResult;
  TJPH_CollideShapeResult = record
    contactPointOn1: TJPH_Vec3;
    contactPointOn2: TJPH_Vec3;
    penetrationAxis: TJPH_Vec3;
    penetrationDepth: single;
    subShapeID1: TJPH_SubShapeID;
    subShapeID2: TJPH_SubShapeID;
    bodyID2: TJPH_BodyID;
    shape1FaceCount: Tuint32_t;
    shape1Faces: PJPH_Vec3;
    shape2FaceCount: Tuint32_t;
    shape2Faces: PJPH_Vec3;
  end;

  PJPH_ShapeCastResult = ^TJPH_ShapeCastResult;
  TJPH_ShapeCastResult = record
    contactPointOn1: TJPH_Vec3;
    contactPointOn2: TJPH_Vec3;
    penetrationAxis: TJPH_Vec3;
    penetrationDepth: single;
    subShapeID1: TJPH_SubShapeID;
    subShapeID2: TJPH_SubShapeID;
    bodyID2: TJPH_BodyID;
    fraction: single;
    isBackFaceHit: boolean;
  end;

  PJPH_DrawSettings = ^TJPH_DrawSettings;
  TJPH_DrawSettings = record
    drawGetSupportFunction: boolean;
    drawSupportDirection: boolean;
    drawGetSupportingFace: boolean;
    drawShape: boolean;
    drawShapeWireframe: boolean;
    drawShapeColor: TJPH_BodyManager_ShapeColor;
    drawBoundingBox: boolean;
    drawCenterOfMassTransform: boolean;
    drawWorldTransform: boolean;
    drawVelocity: boolean;
    drawMassAndInertia: boolean;
    drawSleepStats: boolean;
    drawSoftBodyVertices: boolean;
    drawSoftBodyVertexVelocities: boolean;
    drawSoftBodyEdgeConstraints: boolean;
    drawSoftBodyBendConstraints: boolean;
    drawSoftBodyVolumeConstraints: boolean;
    drawSoftBodySkinConstraints: boolean;
    drawSoftBodyLRAConstraints: boolean;
    drawSoftBodyPredictedBounds: boolean;
    drawSoftBodyConstraintColor: TJPH_SoftBodyConstraintColor;
  end;

  PJPH_SupportingFace = ^TJPH_SupportingFace;
  TJPH_SupportingFace = record
    count: Tuint32_t;
    vertices: array[0..31] of TJPH_Vec3;
  end;

  PJPH_CollisionGroup = ^TJPH_CollisionGroup;
  TJPH_CollisionGroup = record
    groupFilter: PJPH_GroupFilter;
    groupID: TJPH_CollisionGroupID;
    subGroupID: TJPH_CollisionSubGroupID;
  end;

  TJPH_CastRayResultCallback = procedure(context: pointer; result: PJPH_RayCastResult); cdecl;
  TJPH_RayCastBodyResultCallback = procedure(context: pointer; result: PJPH_BroadPhaseCastResult); cdecl;
  TJPH_CollideShapeBodyResultCallback = procedure(context: pointer; result: TJPH_BodyID); cdecl;
  TJPH_CollidePointResultCallback = procedure(context: pointer; result: PJPH_CollidePointResult); cdecl;
  TJPH_CollideShapeResultCallback = procedure(context: pointer; result: PJPH_CollideShapeResult); cdecl;
  TJPH_CastShapeResultCallback = procedure(context: pointer; result: PJPH_ShapeCastResult); cdecl;
  TJPH_CastRayCollectorCallback = function(context: pointer; result: PJPH_RayCastResult): single; cdecl;
  TJPH_RayCastBodyCollectorCallback = function(context: pointer; result: PJPH_BroadPhaseCastResult): single; cdecl;
  TJPH_CollideShapeBodyCollectorCallback = function(context: pointer; result: TJPH_BodyID): single; cdecl;
  TJPH_CollidePointCollectorCallback = function(context: pointer; result: PJPH_CollidePointResult): single; cdecl;
  TJPH_CollideShapeCollectorCallback = function(context: pointer; result: PJPH_CollideShapeResult): single; cdecl;
  TJPH_CastShapeCollectorCallback = function(context: pointer; result: PJPH_ShapeCastResult): single; cdecl;

  PJPH_CollisionEstimationResult = ^TJPH_CollisionEstimationResult;
  TJPH_CollisionEstimationResult = record
    linearVelocity1: TJPH_Vec3;
    angularVelocity1: TJPH_Vec3;
    linearVelocity2: TJPH_Vec3;
    angularVelocity2: TJPH_Vec3;
    frictionPoint: TJPH_Vec3;
    frictionImpulse: TJPH_Vec3;
    angularFrictionImpulse: single;
    contactImpulseCount: Tuint32_t;
    contactImpulses: Psingle;
  end;

  PJPH_BodyActivationListener = type Pointer;
  PJPH_BodyDrawFilter = type Pointer;
  PJPH_SharedMutex = type Pointer;
  PJPH_DebugRenderer = type Pointer;
  PJPH_Constraint = type Pointer;
  PPJPH_Constraint = ^PJPH_Constraint;
  PJPH_TwoBodyConstraint = type Pointer;
  PJPH_FixedConstraint = type Pointer;
  PJPH_DistanceConstraint = type Pointer;
  PJPH_PointConstraint = type Pointer;
  PJPH_HingeConstraint = type Pointer;
  PJPH_SliderConstraint = type Pointer;
  PJPH_ConeConstraint = type Pointer;
  PJPH_SwingTwistConstraint = type Pointer;
  PJPH_SixDOFConstraint = type Pointer;
  PJPH_GearConstraint = type Pointer;
  PJPH_CharacterBase = type Pointer;
  PJPH_Character = type Pointer;
  PJPH_CharacterVirtual = type Pointer;
  PJPH_CharacterContactListener = type Pointer;
  PJPH_CharacterVsCharacterCollision = type Pointer;
  PJPH_Skeleton = type Pointer;
  PJPH_SkeletonPose = type Pointer;
  PJPH_SkeletalAnimation = type Pointer;
  PJPH_SkeletonMapper = type Pointer;
  PJPH_RagdollSettings = type Pointer;
  PJPH_Ragdoll = type Pointer;

  PJPH_ConstraintSettings = ^TJPH_ConstraintSettings;
  TJPH_ConstraintSettings = record
    enabled: boolean;
    constraintPriority: Tuint32_t;
    numVelocityStepsOverride: Tuint32_t;
    numPositionStepsOverride: Tuint32_t;
    drawConstraintSize: single;
    userData: Tuint64_t;
  end;

  PJPH_FixedConstraintSettings = ^TJPH_FixedConstraintSettings;
  TJPH_FixedConstraintSettings = record
    base: TJPH_ConstraintSettings;
    space: TJPH_ConstraintSpace;
    autoDetectPoint: boolean;
    point1: TJPH_RVec3;
    axisX1: TJPH_Vec3;
    axisY1: TJPH_Vec3;
    point2: TJPH_RVec3;
    axisX2: TJPH_Vec3;
    axisY2: TJPH_Vec3;
  end;

  PJPH_DistanceConstraintSettings = ^TJPH_DistanceConstraintSettings;
  TJPH_DistanceConstraintSettings = record
    base: TJPH_ConstraintSettings;
    space: TJPH_ConstraintSpace;
    point1: TJPH_RVec3;
    point2: TJPH_RVec3;
    minDistance: single;
    maxDistance: single;
    limitsSpringSettings: TJPH_SpringSettings;
  end;

  PJPH_PointConstraintSettings = ^TJPH_PointConstraintSettings;
  TJPH_PointConstraintSettings = record
    base: TJPH_ConstraintSettings;
    space: TJPH_ConstraintSpace;
    point1: TJPH_RVec3;
    point2: TJPH_RVec3;
  end;

  PJPH_HingeConstraintSettings = ^TJPH_HingeConstraintSettings;
  TJPH_HingeConstraintSettings = record
    base: TJPH_ConstraintSettings;
    space: TJPH_ConstraintSpace;
    point1: TJPH_RVec3;
    hingeAxis1: TJPH_Vec3;
    normalAxis1: TJPH_Vec3;
    point2: TJPH_RVec3;
    hingeAxis2: TJPH_Vec3;
    normalAxis2: TJPH_Vec3;
    limitsMin: single;
    limitsMax: single;
    limitsSpringSettings: TJPH_SpringSettings;
    maxFrictionTorque: single;
    motorSettings: TJPH_MotorSettings;
  end;

  PJPH_SliderConstraintSettings = ^TJPH_SliderConstraintSettings;
  TJPH_SliderConstraintSettings = record
    base: TJPH_ConstraintSettings;
    space: TJPH_ConstraintSpace;
    autoDetectPoint: boolean;
    point1: TJPH_RVec3;
    sliderAxis1: TJPH_Vec3;
    normalAxis1: TJPH_Vec3;
    point2: TJPH_RVec3;
    sliderAxis2: TJPH_Vec3;
    normalAxis2: TJPH_Vec3;
    limitsMin: single;
    limitsMax: single;
    limitsSpringSettings: TJPH_SpringSettings;
    maxFrictionForce: single;
    motorSettings: TJPH_MotorSettings;
  end;

  PJPH_ConeConstraintSettings = ^TJPH_ConeConstraintSettings;
  TJPH_ConeConstraintSettings = record
    base: TJPH_ConstraintSettings;
    space: TJPH_ConstraintSpace;
    point1: TJPH_RVec3;
    twistAxis1: TJPH_Vec3;
    point2: TJPH_RVec3;
    twistAxis2: TJPH_Vec3;
    halfConeAngle: single;
  end;

  PJPH_SwingTwistConstraintSettings = ^TJPH_SwingTwistConstraintSettings;
  TJPH_SwingTwistConstraintSettings = record
    base: TJPH_ConstraintSettings;
    space: TJPH_ConstraintSpace;
    position1: TJPH_RVec3;
    twistAxis1: TJPH_Vec3;
    planeAxis1: TJPH_Vec3;
    position2: TJPH_RVec3;
    twistAxis2: TJPH_Vec3;
    planeAxis2: TJPH_Vec3;
    swingType: TJPH_SwingType;
    normalHalfConeAngle: single;
    planeHalfConeAngle: single;
    twistMinAngle: single;
    twistMaxAngle: single;
    maxFrictionTorque: single;
    swingMotorSettings: TJPH_MotorSettings;
    twistMotorSettings: TJPH_MotorSettings;
  end;

  PJPH_SixDOFConstraintSettings = ^TJPH_SixDOFConstraintSettings;
  TJPH_SixDOFConstraintSettings = record
    base: TJPH_ConstraintSettings;
    space: TJPH_ConstraintSpace;
    position1: TJPH_RVec3;
    axisX1: TJPH_Vec3;
    axisY1: TJPH_Vec3;
    position2: TJPH_RVec3;
    axisX2: TJPH_Vec3;
    axisY2: TJPH_Vec3;
    maxFriction: array[0..(_JPH_SixDOFConstraintAxis_Num) - 1] of single;
    swingType: TJPH_SwingType;
    limitMin: array[0..(_JPH_SixDOFConstraintAxis_Num) - 1] of single;
    limitMax: array[0..(_JPH_SixDOFConstraintAxis_Num) - 1] of single;
    limitsSpringSettings: array[0..(_JPH_SixDOFConstraintAxis_NumTranslation) - 1] of TJPH_SpringSettings;
    motorSettings: array[0..(_JPH_SixDOFConstraintAxis_Num) - 1] of TJPH_MotorSettings;
  end;

  PJPH_GearConstraintSettings = ^TJPH_GearConstraintSettings;
  TJPH_GearConstraintSettings = record
    base: TJPH_ConstraintSettings;
    space: TJPH_ConstraintSpace;
    hingeAxis1: TJPH_Vec3;
    hingeAxis2: TJPH_Vec3;
    ratio: single;
  end;

  PJPH_BodyLockRead = ^TJPH_BodyLockRead;
  TJPH_BodyLockRead = record
    lockInterface: PJPH_BodyLockInterface;
    mutex: PJPH_SharedMutex;
    body: PJPH_Body;
  end;

  PJPH_BodyLockWrite = ^TJPH_BodyLockWrite;
  TJPH_BodyLockWrite = record
    lockInterface: PJPH_BodyLockInterface;
    mutex: PJPH_SharedMutex;
    body: PJPH_Body;
  end;

  PJPH_BodyLockMultiRead = type Pointer;
  PJPH_BodyLockMultiWrite = type Pointer;

  PJPH_ExtendedUpdateSettings = ^TJPH_ExtendedUpdateSettings;
  TJPH_ExtendedUpdateSettings = record
    stickToFloorStepDown: TJPH_Vec3;
    walkStairsStepUp: TJPH_Vec3;
    walkStairsMinStepForward: single;
    walkStairsStepForwardTest: single;
    walkStairsCosAngleForwardContact: single;
    walkStairsStepDownExtra: TJPH_Vec3;
  end;

  PJPH_CharacterBaseSettings = ^TJPH_CharacterBaseSettings;
  TJPH_CharacterBaseSettings = record
    up: TJPH_Vec3;
    supportingVolume: TJPH_Plane;
    maxSlopeAngle: single;
    enhancedInternalEdgeRemoval: boolean;
    shape: PJPH_Shape;
  end;

  PJPH_CharacterSettings = ^TJPH_CharacterSettings;
  TJPH_CharacterSettings = record
    base: TJPH_CharacterBaseSettings;
    layer: TJPH_ObjectLayer;
    mass: single;
    friction: single;
    gravityFactor: single;
    allowedDOFs: TJPH_AllowedDOFs;
  end;

  PJPH_CharacterVirtualSettings = ^TJPH_CharacterVirtualSettings;
  TJPH_CharacterVirtualSettings = record
    base: TJPH_CharacterBaseSettings;
    ID: TJPH_CharacterID;
    mass: single;
    maxStrength: single;
    shapeOffset: TJPH_Vec3;
    backFaceMode: TJPH_BackFaceMode;
    predictiveContactDistance: single;
    maxCollisionIterations: Tuint32_t;
    maxConstraintIterations: Tuint32_t;
    minTimeRemaining: single;
    collisionTolerance: single;
    characterPadding: single;
    maxNumHits: Tuint32_t;
    hitReductionCosMaxAngle: single;
    penetrationRecoverySpeed: single;
    innerBodyShape: PJPH_Shape;
    innerBodyIDOverride: TJPH_BodyID;
    innerBodyLayer: TJPH_ObjectLayer;
  end;

  PJPH_CharacterContactSettings = ^TJPH_CharacterContactSettings;
  TJPH_CharacterContactSettings = record
    canPushCharacter: boolean;
    canReceiveImpulses: boolean;
  end;

  PJPH_CharacterContact = ^TJPH_CharacterContact;
  TJPH_CharacterContact = record
    hash: Tuint64_t;
    bodyB: TJPH_BodyID;
    characterIDB: TJPH_CharacterID;
    subShapeIDB: TJPH_SubShapeID;
    position: TJPH_RVec3;
    linearVelocity: TJPH_Vec3;
    contactNormal: TJPH_Vec3;
    surfaceNormal: TJPH_Vec3;
    distance: single;
    fraction: single;
    motionTypeB: TJPH_MotionType;
    isSensorB: boolean;
    characterB: PJPH_CharacterVirtual;
    userData: Tuint64_t;
    material: PJPH_PhysicsMaterial;
    hadCollision: boolean;
    wasDiscarded: boolean;
    canPushCharacter: boolean;
    isBackFacingContact: boolean;
  end;

  TJPH_TraceFunc = procedure(message: Pchar); cdecl;
  TJPH_AssertFailureFunc = function(expression: Pchar; message: Pchar; file_: Pchar; line: Tuint32_t): boolean; cdecl;
  TJPH_JobFunction = procedure(arg: pointer); cdecl;
  TJPH_QueueJobCallback = procedure(context: pointer; job: TJPH_JobFunction; arg: pointer); cdecl;
  TJPH_QueueJobsCallback = procedure(context: pointer; job: TJPH_JobFunction; args: Ppointer; count: Tuint32_t); cdecl;

  PJobSystemThreadPoolConfig = ^TJobSystemThreadPoolConfig;
  TJobSystemThreadPoolConfig = record
    maxJobs: Tuint32_t;
    maxBarriers: Tuint32_t;
    numThreads: Tint32_t;
  end;

  PJPH_JobSystemConfig = ^TJPH_JobSystemConfig;
  TJPH_JobSystemConfig = record
    context: pointer;
    queueJob: TJPH_QueueJobCallback;
    queueJobs: TJPH_QueueJobsCallback;
    maxConcurrency: Tuint32_t;
    maxBarriers: Tuint32_t;
  end;

  PJPH_JobSystem = type Pointer;

  TJPH_TireMaxImpulseCallback = procedure(userData: pointer; wheelIndex: Tuint32_t; outLongitudinalImpulse: Psingle; outLateralImpulse: Psingle; suspensionImpulse: single; longitudinalFriction: single; lateralFriction: single; longitudinalSlip: single; lateralSlip: single; deltaTime: single); cdecl;

function JPH_JobSystemThreadPool_Create(config: PJobSystemThreadPoolConfig): PJPH_JobSystem; cdecl; external libjoltc;
function JPH_JobSystemCallback_Create(config: PJPH_JobSystemConfig): PJPH_JobSystem; cdecl; external libjoltc;
procedure JPH_JobSystem_Destroy(jobSystem: PJPH_JobSystem); cdecl; external libjoltc;
procedure JPH_RegisterDefaultAllocator; cdecl; external libjoltc;
procedure JPH_CreateFactory; cdecl; external libjoltc;
procedure JPH_DestroyFactory; cdecl; external libjoltc;
procedure JPH_RegisterTypes; cdecl; external libjoltc;
procedure JPH_UnregisterTypes; cdecl; external libjoltc;
procedure JPH_SetTraceHandler(handler: TJPH_TraceFunc); cdecl; external libjoltc;
procedure JPH_SetAssertFailureHandler(handler: TJPH_AssertFailureFunc); cdecl; external libjoltc;
procedure JPH_CollideShapeResult_FreeMembers(result: PJPH_CollideShapeResult); cdecl; external libjoltc;
procedure JPH_CollisionEstimationResult_FreeMembers(result: PJPH_CollisionEstimationResult); cdecl; external libjoltc;
procedure JPH_BroadPhaseLayerInterface_Destroy(bpInterface: PJPH_BroadPhaseLayerInterface); cdecl; external libjoltc;
function JPH_BroadPhaseLayerInterfaceMask_Create(numBroadPhaseLayers: Tuint32_t): PJPH_BroadPhaseLayerInterface; cdecl; external libjoltc;
procedure JPH_BroadPhaseLayerInterfaceMask_ConfigureLayer(bpInterface: PJPH_BroadPhaseLayerInterface; broadPhaseLayer: TJPH_BroadPhaseLayer; groupsToInclude: Tuint32_t; groupsToExclude: Tuint32_t); cdecl; external libjoltc;
function JPH_BroadPhaseLayerInterfaceTable_Create(numObjectLayers: Tuint32_t; numBroadPhaseLayers: Tuint32_t): PJPH_BroadPhaseLayerInterface; cdecl; external libjoltc;
procedure JPH_BroadPhaseLayerInterfaceTable_MapObjectToBroadPhaseLayer(bpInterface: PJPH_BroadPhaseLayerInterface; objectLayer: TJPH_ObjectLayer; broadPhaseLayer: TJPH_BroadPhaseLayer); cdecl; external libjoltc;
procedure JPH_ObjectLayerPairFilter_Destroy(filter: PJPH_ObjectLayerPairFilter); cdecl; external libjoltc;
function JPH_ObjectLayerPairFilterMask_Create: PJPH_ObjectLayerPairFilter; cdecl; external libjoltc;
function JPH_ObjectLayerPairFilterMask_GetObjectLayer(group: Tuint32_t; mask: Tuint32_t): TJPH_ObjectLayer; cdecl; external libjoltc;
function JPH_ObjectLayerPairFilterMask_GetGroup(layer: TJPH_ObjectLayer): Tuint32_t; cdecl; external libjoltc;
function JPH_ObjectLayerPairFilterMask_GetMask(layer: TJPH_ObjectLayer): Tuint32_t; cdecl; external libjoltc;
function JPH_ObjectLayerPairFilterTable_Create(numObjectLayers: Tuint32_t): PJPH_ObjectLayerPairFilter; cdecl; external libjoltc;
procedure JPH_ObjectLayerPairFilterTable_DisableCollision(objectFilter: PJPH_ObjectLayerPairFilter; layer1: TJPH_ObjectLayer; layer2: TJPH_ObjectLayer); cdecl; external libjoltc;
procedure JPH_ObjectLayerPairFilterTable_EnableCollision(objectFilter: PJPH_ObjectLayerPairFilter; layer1: TJPH_ObjectLayer; layer2: TJPH_ObjectLayer); cdecl; external libjoltc;
function JPH_ObjectLayerPairFilterTable_ShouldCollide(objectFilter: PJPH_ObjectLayerPairFilter; layer1: TJPH_ObjectLayer; layer2: TJPH_ObjectLayer): boolean; cdecl; external libjoltc;
procedure JPH_ObjectVsBroadPhaseLayerFilter_Destroy(filter: PJPH_ObjectVsBroadPhaseLayerFilter); cdecl; external libjoltc;
function JPH_ObjectVsBroadPhaseLayerFilterMask_Create(broadPhaseLayerInterface: PJPH_BroadPhaseLayerInterface): PJPH_ObjectVsBroadPhaseLayerFilter; cdecl; external libjoltc;
function JPH_ObjectVsBroadPhaseLayerFilterTable_Create(broadPhaseLayerInterface: PJPH_BroadPhaseLayerInterface; numBroadPhaseLayers: Tuint32_t; objectLayerPairFilter: PJPH_ObjectLayerPairFilter; numObjectLayers: Tuint32_t): PJPH_ObjectVsBroadPhaseLayerFilter; cdecl; external libjoltc;
procedure JPH_DrawSettings_InitDefault(settings: PJPH_DrawSettings); cdecl; external libjoltc;

type
  PJPH_PhysicsSystemSettings = ^TJPH_PhysicsSystemSettings;
  TJPH_PhysicsSystemSettings = record
    maxBodies: Tuint32_t;
    numBodyMutexes: Tuint32_t;
    maxBodyPairs: Tuint32_t;
    maxContactConstraints: Tuint32_t;
    _padding: Tuint32_t;
    broadPhaseLayerInterface: PJPH_BroadPhaseLayerInterface;
    objectLayerPairFilter: PJPH_ObjectLayerPairFilter;
    objectVsBroadPhaseLayerFilter: PJPH_ObjectVsBroadPhaseLayerFilter;
  end;

  PJPH_PhysicsSettings = ^TJPH_PhysicsSettings;
  TJPH_PhysicsSettings = record
    maxInFlightBodyPairs: longint;
    stepListenersBatchSize: longint;
    stepListenerBatchesPerJob: longint;
    baumgarte: single;
    speculativeContactDistance: single;
    penetrationSlop: single;
    linearCastThreshold: single;
    linearCastMaxPenetration: single;
    manifoldTolerance: single;
    maxPenetrationDistance: single;
    bodyPairCacheMaxDeltaPositionSq: single;
    bodyPairCacheCosMaxDeltaRotationDiv2: single;
    contactNormalCosMaxDeltaRotation: single;
    contactPointPreserveLambdaMaxDistSq: single;
    numVelocitySteps: Tuint32_t;
    numPositionSteps: Tuint32_t;
    minVelocityForRestitution: single;
    timeBeforeSleep: single;
    pointVelocitySleepThreshold: single;
    constraintWarmStart: boolean;
    useBodyPairContactCache: boolean;
    useManifoldReduction: boolean;
    useLargeIslandSplitter: boolean;
    allowSleeping: boolean;
    checkActiveEdges: boolean;
  end;

function JPH_PhysicsSystem_Create(settings: PJPH_PhysicsSystemSettings): PJPH_PhysicsSystem; cdecl; external libjoltc;
procedure JPH_PhysicsSystem_Destroy(system: PJPH_PhysicsSystem); cdecl; external libjoltc;
procedure JPH_PhysicsSystem_SetPhysicsSettings(system: PJPH_PhysicsSystem; settings: PJPH_PhysicsSettings); cdecl; external libjoltc;
procedure JPH_PhysicsSystem_GetPhysicsSettings(system: PJPH_PhysicsSystem; result: PJPH_PhysicsSettings); cdecl; external libjoltc;
procedure JPH_PhysicsSystem_OptimizeBroadPhase(system: PJPH_PhysicsSystem); cdecl; external libjoltc;
function JPH_PhysicsSystem_Update(system: PJPH_PhysicsSystem; deltaTime: single; collisionSteps: longint; tempAllocator: PJPH_TempAllocator; jobSystem: PJPH_JobSystem): TJPH_PhysicsUpdateError; cdecl; external libjoltc;
function JPH_PhysicsSystem_GetBodyInterface(system: PJPH_PhysicsSystem): PJPH_BodyInterface; cdecl; external libjoltc;
function JPH_PhysicsSystem_GetBodyInterfaceNoLock(system: PJPH_PhysicsSystem): PJPH_BodyInterface; cdecl; external libjoltc;
function JPH_PhysicsSystem_GetBodyLockInterface(system: PJPH_PhysicsSystem): PJPH_BodyLockInterface; cdecl; external libjoltc;
function JPH_PhysicsSystem_GetBodyLockInterfaceNoLock(system: PJPH_PhysicsSystem): PJPH_BodyLockInterface; cdecl; external libjoltc;
function JPH_PhysicsSystem_GetBroadPhaseLayerInterface(system: PJPH_PhysicsSystem): PJPH_BroadPhaseLayerInterface; cdecl; external libjoltc;
function JPH_PhysicsSystem_GetObjectVsBroadPhaseLayerFilter(system: PJPH_PhysicsSystem): PJPH_ObjectVsBroadPhaseLayerFilter; cdecl; external libjoltc;
function JPH_PhysicsSystem_GetObjectLayerPairFilter(system: PJPH_PhysicsSystem): PJPH_ObjectLayerPairFilter; cdecl; external libjoltc;
function JPH_PhysicsSystem_GetBroadPhaseQuery(system: PJPH_PhysicsSystem): PJPH_BroadPhaseQuery; cdecl; external libjoltc;
function JPH_PhysicsSystem_GetNarrowPhaseQuery(system: PJPH_PhysicsSystem): PJPH_NarrowPhaseQuery; cdecl; external libjoltc;
function JPH_PhysicsSystem_GetNarrowPhaseQueryNoLock(system: PJPH_PhysicsSystem): PJPH_NarrowPhaseQuery; cdecl; external libjoltc;
procedure JPH_PhysicsSystem_SetContactListener(system: PJPH_PhysicsSystem; listener: PJPH_ContactListener); cdecl; external libjoltc;
procedure JPH_PhysicsSystem_SetBodyActivationListener(system: PJPH_PhysicsSystem; listener: PJPH_BodyActivationListener); cdecl; external libjoltc;
procedure JPH_PhysicsSystem_SetSimShapeFilter(system: PJPH_PhysicsSystem; filter: PJPH_SimShapeFilter); cdecl; external libjoltc;
function JPH_PhysicsSystem_WereBodiesInContact(system: PJPH_PhysicsSystem; body1: TJPH_BodyID; body2: TJPH_BodyID): boolean; cdecl; external libjoltc;
function JPH_PhysicsSystem_GetNumBodies(system: PJPH_PhysicsSystem): Tuint32_t; cdecl; external libjoltc;
function JPH_PhysicsSystem_GetNumActiveBodies(system: PJPH_PhysicsSystem; _type: TJPH_BodyType): Tuint32_t; cdecl; external libjoltc;
function JPH_PhysicsSystem_GetMaxBodies(system: PJPH_PhysicsSystem): Tuint32_t; cdecl; external libjoltc;
function JPH_PhysicsSystem_GetNumConstraints(system: PJPH_PhysicsSystem): Tuint32_t; cdecl; external libjoltc;
procedure JPH_PhysicsSystem_SetGravity(system: PJPH_PhysicsSystem; value: PJPH_Vec3); cdecl; external libjoltc;
procedure JPH_PhysicsSystem_GetGravity(system: PJPH_PhysicsSystem; result: PJPH_Vec3); cdecl; external libjoltc;
procedure JPH_PhysicsSystem_AddConstraint(system: PJPH_PhysicsSystem; constraint: PJPH_Constraint); cdecl; external libjoltc;
procedure JPH_PhysicsSystem_RemoveConstraint(system: PJPH_PhysicsSystem; constraint: PJPH_Constraint); cdecl; external libjoltc;
procedure JPH_PhysicsSystem_AddConstraints(system: PJPH_PhysicsSystem; constraints: PPJPH_Constraint; count: Tuint32_t); cdecl; external libjoltc;
procedure JPH_PhysicsSystem_RemoveConstraints(system: PJPH_PhysicsSystem; constraints: PPJPH_Constraint; count: Tuint32_t); cdecl; external libjoltc;
procedure JPH_PhysicsSystem_AddStepListener(system: PJPH_PhysicsSystem; listener: PJPH_PhysicsStepListener); cdecl; external libjoltc;
procedure JPH_PhysicsSystem_RemoveStepListener(system: PJPH_PhysicsSystem; listener: PJPH_PhysicsStepListener); cdecl; external libjoltc;
procedure JPH_PhysicsSystem_GetBodies(system: PJPH_PhysicsSystem; ids: PJPH_BodyID; count: Tuint32_t); cdecl; external libjoltc;
procedure JPH_PhysicsSystem_GetActiveBodies(system: PJPH_PhysicsSystem; _type: TJPH_BodyType; ids: PJPH_BodyID; count: Tuint32_t); cdecl; external libjoltc;
function JPH_PhysicsSystem_GetActiveBodiesUnsafe(system: PJPH_PhysicsSystem; _type: TJPH_BodyType): PJPH_BodyID; cdecl; external libjoltc;
procedure JPH_PhysicsSystem_GetConstraints(system: PJPH_PhysicsSystem; constraints: PPJPH_Constraint; count: Tuint32_t); cdecl; external libjoltc;
procedure JPH_PhysicsSystem_ActivateBodiesInAABox(system: PJPH_PhysicsSystem; box: PJPH_AABox; layer: TJPH_ObjectLayer); cdecl; external libjoltc;
procedure JPH_PhysicsSystem_DrawBodies(system: PJPH_PhysicsSystem; settings: PJPH_DrawSettings; renderer: PJPH_DebugRenderer; bodyFilter: PJPH_BodyDrawFilter); cdecl; external libjoltc;
procedure JPH_PhysicsSystem_DrawConstraints(system: PJPH_PhysicsSystem; renderer: PJPH_DebugRenderer); cdecl; external libjoltc;
procedure JPH_PhysicsSystem_DrawConstraintLimits(system: PJPH_PhysicsSystem; renderer: PJPH_DebugRenderer); cdecl; external libjoltc;
procedure JPH_PhysicsSystem_DrawConstraintReferenceFrame(system: PJPH_PhysicsSystem; renderer: PJPH_DebugRenderer); cdecl; external libjoltc;

type
  PJPH_PhysicsStepListenerContext = ^TJPH_PhysicsStepListenerContext;
  TJPH_PhysicsStepListenerContext = record
    deltaTime: single;
    isFirstStep: TJPH_Bool;
    isLastStep: TJPH_Bool;
    physicsSystem: PJPH_PhysicsSystem;
  end;

  PJPH_PhysicsStepListener_Procs = ^TJPH_PhysicsStepListener_Procs;
  TJPH_PhysicsStepListener_Procs = record
    OnStep: procedure(userData: pointer; context: PJPH_PhysicsStepListenerContext); cdecl;
  end;

procedure JPH_PhysicsStepListener_SetProcs(procs: PJPH_PhysicsStepListener_Procs); cdecl; external libjoltc;
function JPH_PhysicsStepListener_Create(userData: pointer): PJPH_PhysicsStepListener; cdecl; external libjoltc;
procedure JPH_PhysicsStepListener_Destroy(listener: PJPH_PhysicsStepListener); cdecl; external libjoltc;

function JPH_Math_Sin(value: single): single; cdecl; external libjoltc;
function JPH_Math_Cos(value: single): single; cdecl; external libjoltc;
procedure JPH_Quat_FromTo(from: PJPH_Vec3; to_: PJPH_Vec3; quat: PJPH_Quat); cdecl; external libjoltc;
procedure JPH_Quat_GetAxisAngle(quat: PJPH_Quat; outAxis: PJPH_Vec3; outAngle: Psingle); cdecl; external libjoltc;
procedure JPH_Quat_GetEulerAngles(quat: PJPH_Quat; result: PJPH_Vec3); cdecl; external libjoltc;
procedure JPH_Quat_RotateAxisX(quat: PJPH_Quat; result: PJPH_Vec3); cdecl; external libjoltc;
procedure JPH_Quat_RotateAxisY(quat: PJPH_Quat; result: PJPH_Vec3); cdecl; external libjoltc;
procedure JPH_Quat_RotateAxisZ(quat: PJPH_Quat; result: PJPH_Vec3); cdecl; external libjoltc;
procedure JPH_Quat_Inversed(quat: PJPH_Quat; result: PJPH_Quat); cdecl; external libjoltc;
procedure JPH_Quat_GetPerpendicular(quat: PJPH_Quat; result: PJPH_Quat); cdecl; external libjoltc;
function JPH_Quat_GetRotationAngle(quat: PJPH_Quat; axis: PJPH_Vec3): single; cdecl; external libjoltc;
procedure JPH_Quat_FromEulerAngles(angles: PJPH_Vec3; result: PJPH_Quat); cdecl; external libjoltc;
procedure JPH_Quat_Add(q1: PJPH_Quat; q2: PJPH_Quat; result: PJPH_Quat); cdecl; external libjoltc;
procedure JPH_Quat_Subtract(q1: PJPH_Quat; q2: PJPH_Quat; result: PJPH_Quat); cdecl; external libjoltc;
procedure JPH_Quat_Multiply(q1: PJPH_Quat; q2: PJPH_Quat; result: PJPH_Quat); cdecl; external libjoltc;
procedure JPH_Quat_MultiplyScalar(q: PJPH_Quat; scalar: single; result: PJPH_Quat); cdecl; external libjoltc;
procedure JPH_Quat_DivideScalar(q: PJPH_Quat; scalar: single; result: PJPH_Quat); cdecl; external libjoltc;
procedure JPH_Quat_Dot(q1: PJPH_Quat; q2: PJPH_Quat; result: Psingle); cdecl; external libjoltc;
procedure JPH_Quat_Conjugated(quat: PJPH_Quat; result: PJPH_Quat); cdecl; external libjoltc;
procedure JPH_Quat_GetTwist(quat: PJPH_Quat; axis: PJPH_Vec3; result: PJPH_Quat); cdecl; external libjoltc;
procedure JPH_Quat_GetSwingTwist(quat: PJPH_Quat; outSwing: PJPH_Quat; outTwist: PJPH_Quat); cdecl; external libjoltc;
procedure JPH_Quat_Lerp(from: PJPH_Quat; to_: PJPH_Quat; fraction: single; result: PJPH_Quat); cdecl; external libjoltc;
procedure JPH_Quat_Slerp(from: PJPH_Quat; to_: PJPH_Quat; fraction: single; result: PJPH_Quat); cdecl; external libjoltc;
procedure JPH_Quat_Rotate(quat: PJPH_Quat; vec: PJPH_Vec3; result: PJPH_Vec3); cdecl; external libjoltc;
procedure JPH_Quat_InverseRotate(quat: PJPH_Quat; vec: PJPH_Vec3; result: PJPH_Vec3); cdecl; external libjoltc;
procedure JPH_Vec3_AxisX(result: PJPH_Vec3); cdecl; external libjoltc;
procedure JPH_Vec3_AxisY(result: PJPH_Vec3); cdecl; external libjoltc;
procedure JPH_Vec3_AxisZ(result: PJPH_Vec3); cdecl; external libjoltc;
function JPH_Vec3_IsClose(v1: PJPH_Vec3; v2: PJPH_Vec3; maxDistSq: single): boolean; cdecl; external libjoltc;
function JPH_Vec3_IsNearZero(v: PJPH_Vec3; maxDistSq: single): boolean; cdecl; external libjoltc;
function JPH_Vec3_IsNormalized(v: PJPH_Vec3; tolerance: single): boolean; cdecl; external libjoltc;
function JPH_Vec3_IsNaN(v: PJPH_Vec3): boolean; cdecl; external libjoltc;
procedure JPH_Vec3_Negate(v: PJPH_Vec3; result: PJPH_Vec3); cdecl; external libjoltc;
procedure JPH_Vec3_Normalized(v: PJPH_Vec3; result: PJPH_Vec3); cdecl; external libjoltc;
procedure JPH_Vec3_Cross(v1: PJPH_Vec3; v2: PJPH_Vec3; result: PJPH_Vec3); cdecl; external libjoltc;
procedure JPH_Vec3_Abs(v: PJPH_Vec3; result: PJPH_Vec3); cdecl; external libjoltc;
function JPH_Vec3_Length(v: PJPH_Vec3): single; cdecl; external libjoltc;
function JPH_Vec3_LengthSquared(v: PJPH_Vec3): single; cdecl; external libjoltc;
procedure JPH_Vec3_DotProduct(v1: PJPH_Vec3; v2: PJPH_Vec3; result: Psingle); cdecl; external libjoltc;
procedure JPH_Vec3_Normalize(v: PJPH_Vec3; result: PJPH_Vec3); cdecl; external libjoltc;
procedure JPH_Vec3_Add(v1: PJPH_Vec3; v2: PJPH_Vec3; result: PJPH_Vec3); cdecl; external libjoltc;
procedure JPH_Vec3_Subtract(v1: PJPH_Vec3; v2: PJPH_Vec3; result: PJPH_Vec3); cdecl; external libjoltc;
procedure JPH_Vec3_Multiply(v1: PJPH_Vec3; v2: PJPH_Vec3; result: PJPH_Vec3); cdecl; external libjoltc;
procedure JPH_Vec3_MultiplyScalar(v: PJPH_Vec3; scalar: single; result: PJPH_Vec3); cdecl; external libjoltc;
procedure JPH_Vec3_MultiplyMatrix(left: PJPH_Mat4; right: PJPH_Vec3; result: PJPH_Vec3); cdecl; external libjoltc;
procedure JPH_Vec3_Divide(v1: PJPH_Vec3; v2: PJPH_Vec3; result: PJPH_Vec3); cdecl; external libjoltc;
procedure JPH_Vec3_DivideScalar(v: PJPH_Vec3; scalar: single; result: PJPH_Vec3); cdecl; external libjoltc;
procedure JPH_Vec3_GetNormalizedPerpendicular(v: PJPH_Vec3; result: PJPH_Vec3); cdecl; external libjoltc;
procedure JPH_Mat4_Add(m1: PJPH_Mat4; m2: PJPH_Mat4; result: PJPH_Mat4); cdecl; external libjoltc;
procedure JPH_Mat4_Subtract(m1: PJPH_Mat4; m2: PJPH_Mat4; result: PJPH_Mat4); cdecl; external libjoltc;
procedure JPH_Mat4_Multiply(m1: PJPH_Mat4; m2: PJPH_Mat4; result: PJPH_Mat4); cdecl; external libjoltc;
procedure JPH_Mat4_MultiplyScalar(m: PJPH_Mat4; scalar: single; result: PJPH_Mat4); cdecl; external libjoltc;
procedure JPH_Mat4_Zero(result: PJPH_Mat4); cdecl; external libjoltc;
procedure JPH_Mat4_Identity(result: PJPH_Mat4); cdecl; external libjoltc;
procedure JPH_Mat4_Rotation(result: PJPH_Mat4; rotation: PJPH_Quat); cdecl; external libjoltc;
procedure JPH_Mat4_Rotation2(result: PJPH_Mat4; axis: PJPH_Vec3; angle: single); cdecl; external libjoltc;
procedure JPH_Mat4_Translation(result: PJPH_Mat4; translation: PJPH_Vec3); cdecl; external libjoltc;
procedure JPH_Mat4_RotationTranslation(result: PJPH_Mat4; rotation: PJPH_Quat; translation: PJPH_Vec3); cdecl; external libjoltc;
procedure JPH_Mat4_InverseRotationTranslation(result: PJPH_Mat4; rotation: PJPH_Quat; translation: PJPH_Vec3); cdecl; external libjoltc;
procedure JPH_Mat4_Scale(result: PJPH_Mat4; scale: PJPH_Vec3); cdecl; external libjoltc;
procedure JPH_Mat4_Transposed(m: PJPH_Mat4; result: PJPH_Mat4); cdecl; external libjoltc;
procedure JPH_Mat4_Inversed(matrix: PJPH_Mat4; result: PJPH_Mat4); cdecl; external libjoltc;
procedure JPH_Mat4_GetAxisX(matrix: PJPH_Mat4; result: PJPH_Vec3); cdecl; external libjoltc;
procedure JPH_Mat4_GetAxisY(matrix: PJPH_Mat4; result: PJPH_Vec3); cdecl; external libjoltc;
procedure JPH_Mat4_GetAxisZ(matrix: PJPH_Mat4; result: PJPH_Vec3); cdecl; external libjoltc;
procedure JPH_Mat4_GetTranslation(matrix: PJPH_Mat4; result: PJPH_Vec3); cdecl; external libjoltc;
procedure JPH_Mat4_GetQuaternion(matrix: PJPH_Mat4; result: PJPH_Quat); cdecl; external libjoltc;

function JPH_PhysicsMaterial_Create(name: Pchar; color: Tuint32_t): PJPH_PhysicsMaterial; cdecl; external libjoltc;
procedure JPH_PhysicsMaterial_Destroy(material: PJPH_PhysicsMaterial); cdecl; external libjoltc;
function JPH_PhysicsMaterial_GetDebugName(material: PJPH_PhysicsMaterial): Pchar; cdecl; external libjoltc;
function JPH_PhysicsMaterial_GetDebugColor(material: PJPH_PhysicsMaterial): Tuint32_t; cdecl; external libjoltc;

procedure JPH_GroupFilter_Destroy(groupFilter: PJPH_GroupFilter); cdecl; external libjoltc;
function JPH_GroupFilter_CanCollide(groupFilter: PJPH_GroupFilter; group1: PJPH_CollisionGroup; group2: PJPH_CollisionGroup): boolean; cdecl; external libjoltc;
function JPH_GroupFilterTable_Create(numSubGroups: Tuint32_t): PJPH_GroupFilterTable; cdecl; external libjoltc;
procedure JPH_GroupFilterTable_DisableCollision(table: PJPH_GroupFilterTable; subGroup1: TJPH_CollisionSubGroupID; subGroup2: TJPH_CollisionSubGroupID); cdecl; external libjoltc;
procedure JPH_GroupFilterTable_EnableCollision(table: PJPH_GroupFilterTable; subGroup1: TJPH_CollisionSubGroupID; subGroup2: TJPH_CollisionSubGroupID); cdecl; external libjoltc;
function JPH_GroupFilterTable_IsCollisionEnabled(table: PJPH_GroupFilterTable; subGroup1: TJPH_CollisionSubGroupID; subGroup2: TJPH_CollisionSubGroupID): boolean; cdecl; external libjoltc;

procedure JPH_ShapeSettings_Destroy(settings: PJPH_ShapeSettings); cdecl; external libjoltc;
function JPH_ShapeSettings_GetUserData(settings: PJPH_ShapeSettings): Tuint64_t; cdecl; external libjoltc;
procedure JPH_ShapeSettings_SetUserData(settings: PJPH_ShapeSettings; userData: Tuint64_t); cdecl; external libjoltc;

procedure JPH_Shape_Draw(shape: PJPH_Shape; renderer: PJPH_DebugRenderer; centerOfMassTransform: PJPH_RMat4; scale: PJPH_Vec3; color: TJPH_Color;
  useMaterialColors: boolean; drawWireframe: boolean); cdecl; external libjoltc;
procedure JPH_Shape_Destroy(shape: PJPH_Shape); cdecl; external libjoltc;
function JPH_Shape_GetType(shape: PJPH_Shape): TJPH_ShapeType; cdecl; external libjoltc;
function JPH_Shape_GetSubType(shape: PJPH_Shape): TJPH_ShapeSubType; cdecl; external libjoltc;
function JPH_Shape_GetUserData(shape: PJPH_Shape): Tuint64_t; cdecl; external libjoltc;
procedure JPH_Shape_SetUserData(shape: PJPH_Shape; userData: Tuint64_t); cdecl; external libjoltc;
function JPH_Shape_MustBeStatic(shape: PJPH_Shape): boolean; cdecl; external libjoltc;
procedure JPH_Shape_GetCenterOfMass(shape: PJPH_Shape; result: PJPH_Vec3); cdecl; external libjoltc;
procedure JPH_Shape_GetLocalBounds(shape: PJPH_Shape; result: PJPH_AABox); cdecl; external libjoltc;
function JPH_Shape_GetSubShapeIDBitsRecursive(shape: PJPH_Shape): Tuint32_t; cdecl; external libjoltc;
procedure JPH_Shape_GetWorldSpaceBounds(shape: PJPH_Shape; centerOfMassTransform: PJPH_RMat4; scale: PJPH_Vec3; result: PJPH_AABox); cdecl; external libjoltc;
function JPH_Shape_GetInnerRadius(shape: PJPH_Shape): single; cdecl; external libjoltc;
procedure JPH_Shape_GetMassProperties(shape: PJPH_Shape; result: PJPH_MassProperties); cdecl; external libjoltc;
function JPH_Shape_GetLeafShape(shape: PJPH_Shape; subShapeID: TJPH_SubShapeID; remainder: PJPH_SubShapeID): PJPH_Shape; cdecl; external libjoltc;
function JPH_Shape_GetMaterial(shape: PJPH_Shape; subShapeID: TJPH_SubShapeID): PJPH_PhysicsMaterial; cdecl; external libjoltc;
procedure JPH_Shape_GetSurfaceNormal(shape: PJPH_Shape; subShapeID: TJPH_SubShapeID; localPosition: PJPH_Vec3; normal: PJPH_Vec3); cdecl; external libjoltc;
procedure JPH_Shape_GetSupportingFace(shape: PJPH_Shape; subShapeID: TJPH_SubShapeID; direction: PJPH_Vec3; scale: PJPH_Vec3; centerOfMassTransform: PJPH_Mat4;
  outVertices: PJPH_SupportingFace); cdecl; external libjoltc;
function JPH_Shape_GetVolume(shape: PJPH_Shape): single; cdecl; external libjoltc;
function JPH_Shape_IsValidScale(shape: PJPH_Shape; scale: PJPH_Vec3): boolean; cdecl; external libjoltc;
procedure JPH_Shape_MakeScaleValid(shape: PJPH_Shape; scale: PJPH_Vec3; result: PJPH_Vec3); cdecl; external libjoltc;
function JPH_Shape_ScaleShape(shape: PJPH_Shape; scale: PJPH_Vec3): PJPH_Shape; cdecl; external libjoltc;
function JPH_Shape_CastRay(shape: PJPH_Shape; origin: PJPH_Vec3; direction: PJPH_Vec3; hit: PJPH_RayCastResult): boolean; cdecl; external libjoltc;
function JPH_Shape_CastRay2(shape: PJPH_Shape; origin: PJPH_Vec3; direction: PJPH_Vec3; rayCastSettings: PJPH_RayCastSettings; collectorType: TJPH_CollisionCollectorType;
  callback: TJPH_CastRayResultCallback; userData: pointer; shapeFilter: PJPH_ShapeFilter): boolean; cdecl; external libjoltc;
function JPH_Shape_CollidePoint(shape: PJPH_Shape; point: PJPH_Vec3; shapeFilter: PJPH_ShapeFilter): boolean; cdecl; external libjoltc;
function JPH_Shape_CollidePoint2(shape: PJPH_Shape; point: PJPH_Vec3; collectorType: TJPH_CollisionCollectorType; callback: TJPH_CollidePointResultCallback; userData: pointer;
  shapeFilter: PJPH_ShapeFilter): boolean; cdecl; external libjoltc;

function JPH_ConvexShapeSettings_GetDensity(shape: PJPH_ConvexShapeSettings): single; cdecl; external libjoltc;
procedure JPH_ConvexShapeSettings_SetDensity(shape: PJPH_ConvexShapeSettings; value: single); cdecl; external libjoltc;
function JPH_ConvexShape_GetDensity(shape: PJPH_ConvexShape): single; cdecl; external libjoltc;
procedure JPH_ConvexShape_SetDensity(shape: PJPH_ConvexShape; inDensity: single); cdecl; external libjoltc;

function JPH_BoxShapeSettings_Create(halfExtent: PJPH_Vec3; convexRadius: single): PJPH_BoxShapeSettings; cdecl; external libjoltc;
function JPH_BoxShapeSettings_CreateShape(settings: PJPH_BoxShapeSettings): PJPH_BoxShape; cdecl; external libjoltc;
function JPH_BoxShape_Create(halfExtent: PJPH_Vec3; convexRadius: single): PJPH_BoxShape; cdecl; external libjoltc;
procedure JPH_BoxShape_GetHalfExtent(shape: PJPH_BoxShape; halfExtent: PJPH_Vec3); cdecl; external libjoltc;
function JPH_BoxShape_GetConvexRadius(shape: PJPH_BoxShape): single; cdecl; external libjoltc;

function JPH_SphereShapeSettings_Create(radius: single): PJPH_SphereShapeSettings; cdecl; external libjoltc;
function JPH_SphereShapeSettings_CreateShape(settings: PJPH_SphereShapeSettings): PJPH_SphereShape; cdecl; external libjoltc;
function JPH_SphereShapeSettings_GetRadius(settings: PJPH_SphereShapeSettings): single; cdecl; external libjoltc;
procedure JPH_SphereShapeSettings_SetRadius(settings: PJPH_SphereShapeSettings; radius: single); cdecl; external libjoltc;
function JPH_SphereShape_Create(radius: single): PJPH_SphereShape; cdecl; external libjoltc;
function JPH_SphereShape_GetRadius(shape: PJPH_SphereShape): single; cdecl; external libjoltc;

function JPH_PlaneShapeSettings_Create(plane: PJPH_Plane; material: PJPH_PhysicsMaterial; halfExtent: single): PJPH_PlaneShapeSettings; cdecl; external libjoltc;
function JPH_PlaneShapeSettings_CreateShape(settings: PJPH_PlaneShapeSettings): PJPH_PlaneShape; cdecl; external libjoltc;
function JPH_PlaneShape_Create(plane: PJPH_Plane; material: PJPH_PhysicsMaterial; halfExtent: single): PJPH_PlaneShape; cdecl; external libjoltc;
procedure JPH_PlaneShape_GetPlane(shape: PJPH_PlaneShape; result: PJPH_Plane); cdecl; external libjoltc;
function JPH_PlaneShape_GetHalfExtent(shape: PJPH_PlaneShape): single; cdecl; external libjoltc;

function JPH_TriangleShapeSettings_Create(v1: PJPH_Vec3; v2: PJPH_Vec3; v3: PJPH_Vec3; convexRadius: single): PJPH_TriangleShapeSettings; cdecl; external libjoltc;
function JPH_TriangleShapeSettings_CreateShape(settings: PJPH_TriangleShapeSettings): PJPH_TriangleShape; cdecl; external libjoltc;
function JPH_TriangleShape_Create(v1: PJPH_Vec3; v2: PJPH_Vec3; v3: PJPH_Vec3; convexRadius: single): PJPH_TriangleShape; cdecl; external libjoltc;
function JPH_TriangleShape_GetConvexRadius(shape: PJPH_TriangleShape): single; cdecl; external libjoltc;
procedure JPH_TriangleShape_GetVertex1(shape: PJPH_TriangleShape; result: PJPH_Vec3); cdecl; external libjoltc;
procedure JPH_TriangleShape_GetVertex2(shape: PJPH_TriangleShape; result: PJPH_Vec3); cdecl; external libjoltc;
procedure JPH_TriangleShape_GetVertex3(shape: PJPH_TriangleShape; result: PJPH_Vec3); cdecl; external libjoltc;

function JPH_CapsuleShapeSettings_Create(halfHeightOfCylinder: single; radius: single): PJPH_CapsuleShapeSettings; cdecl; external libjoltc;
function JPH_CapsuleShapeSettings_CreateShape(settings: PJPH_CapsuleShapeSettings): PJPH_CapsuleShape; cdecl; external libjoltc;
function JPH_CapsuleShape_Create(halfHeightOfCylinder: single; radius: single): PJPH_CapsuleShape; cdecl; external libjoltc;
function JPH_CapsuleShape_GetRadius(shape: PJPH_CapsuleShape): single; cdecl; external libjoltc;
function JPH_CapsuleShape_GetHalfHeightOfCylinder(shape: PJPH_CapsuleShape): single; cdecl; external libjoltc;

function JPH_CylinderShapeSettings_Create(halfHeight: single; radius: single; convexRadius: single): PJPH_CylinderShapeSettings; cdecl; external libjoltc;
function JPH_CylinderShapeSettings_CreateShape(settings: PJPH_CylinderShapeSettings): PJPH_CylinderShape; cdecl; external libjoltc;
function JPH_CylinderShape_Create(halfHeight: single; radius: single): PJPH_CylinderShape; cdecl; external libjoltc;
function JPH_CylinderShape_GetRadius(shape: PJPH_CylinderShape): single; cdecl; external libjoltc;
function JPH_CylinderShape_GetHalfHeight(shape: PJPH_CylinderShape): single; cdecl; external libjoltc;

function JPH_TaperedCylinderShapeSettings_Create(halfHeightOfTaperedCylinder: single; topRadius: single; bottomRadius: single; convexRadius: single; material: PJPH_PhysicsMaterial): PJPH_TaperedCylinderShapeSettings; cdecl; external libjoltc;
function JPH_TaperedCylinderShapeSettings_CreateShape(settings: PJPH_TaperedCylinderShapeSettings): PJPH_TaperedCylinderShape; cdecl; external libjoltc;
function JPH_TaperedCylinderShape_GetTopRadius(shape: PJPH_TaperedCylinderShape): single; cdecl; external libjoltc;
function JPH_TaperedCylinderShape_GetBottomRadius(shape: PJPH_TaperedCylinderShape): single; cdecl; external libjoltc;
function JPH_TaperedCylinderShape_GetConvexRadius(shape: PJPH_TaperedCylinderShape): single; cdecl; external libjoltc;
function JPH_TaperedCylinderShape_GetHalfHeight(shape: PJPH_TaperedCylinderShape): single; cdecl; external libjoltc;

function JPH_ConvexHullShapeSettings_Create(points: PJPH_Vec3; pointsCount: Tuint32_t; maxConvexRadius: single): PJPH_ConvexHullShapeSettings; cdecl; external libjoltc;
function JPH_ConvexHullShapeSettings_CreateShape(settings: PJPH_ConvexHullShapeSettings): PJPH_ConvexHullShape; cdecl; external libjoltc;
function JPH_ConvexHullShape_GetNumPoints(shape: PJPH_ConvexHullShape): Tuint32_t; cdecl; external libjoltc;
procedure JPH_ConvexHullShape_GetPoint(shape: PJPH_ConvexHullShape; index: Tuint32_t; result: PJPH_Vec3); cdecl; external libjoltc;
function JPH_ConvexHullShape_GetNumFaces(shape: PJPH_ConvexHullShape): Tuint32_t; cdecl; external libjoltc;
function JPH_ConvexHullShape_GetNumVerticesInFace(shape: PJPH_ConvexHullShape; faceIndex: Tuint32_t): Tuint32_t; cdecl; external libjoltc;
function JPH_ConvexHullShape_GetFaceVertices(shape: PJPH_ConvexHullShape; faceIndex: Tuint32_t; maxVertices: Tuint32_t; vertices: Puint32_t): Tuint32_t; cdecl; external libjoltc;

function JPH_MeshShapeSettings_Create(triangles: PJPH_Triangle; triangleCount: Tuint32_t): PJPH_MeshShapeSettings; cdecl; external libjoltc;
function JPH_MeshShapeSettings_Create2(vertices: PJPH_Vec3; verticesCount: Tuint32_t; triangles: PJPH_IndexedTriangle; triangleCount: Tuint32_t): PJPH_MeshShapeSettings; cdecl; external libjoltc;
function JPH_MeshShapeSettings_GetMaxTrianglesPerLeaf(settings: PJPH_MeshShapeSettings): Tuint32_t; cdecl; external libjoltc;
procedure JPH_MeshShapeSettings_SetMaxTrianglesPerLeaf(settings: PJPH_MeshShapeSettings; value: Tuint32_t); cdecl; external libjoltc;
function JPH_MeshShapeSettings_GetActiveEdgeCosThresholdAngle(settings: PJPH_MeshShapeSettings): single; cdecl; external libjoltc;
procedure JPH_MeshShapeSettings_SetActiveEdgeCosThresholdAngle(settings: PJPH_MeshShapeSettings; value: single); cdecl; external libjoltc;
function JPH_MeshShapeSettings_GetPerTriangleUserData(settings: PJPH_MeshShapeSettings): boolean; cdecl; external libjoltc;
procedure JPH_MeshShapeSettings_SetPerTriangleUserData(settings: PJPH_MeshShapeSettings; value: boolean); cdecl; external libjoltc;
function JPH_MeshShapeSettings_GetBuildQuality(settings: PJPH_MeshShapeSettings): TJPH_Mesh_Shape_BuildQuality; cdecl; external libjoltc;
procedure JPH_MeshShapeSettings_SetBuildQuality(settings: PJPH_MeshShapeSettings; value: TJPH_Mesh_Shape_BuildQuality); cdecl; external libjoltc;
procedure JPH_MeshShapeSettings_Sanitize(settings: PJPH_MeshShapeSettings); cdecl; external libjoltc;
function JPH_MeshShapeSettings_CreateShape(settings: PJPH_MeshShapeSettings): PJPH_MeshShape; cdecl; external libjoltc;
function JPH_MeshShape_GetTriangleUserData(shape: PJPH_MeshShape; id: TJPH_SubShapeID): Tuint32_t; cdecl; external libjoltc;

function JPH_HeightFieldShapeSettings_Create(samples: Psingle; offset: PJPH_Vec3; scale: PJPH_Vec3; sampleCount: Tuint32_t; materialIndices: Puint8_t): PJPH_HeightFieldShapeSettings; cdecl; external libjoltc;
procedure JPH_HeightFieldShapeSettings_DetermineMinAndMaxSample(settings: PJPH_HeightFieldShapeSettings; pOutMinValue: Psingle; pOutMaxValue: Psingle; pOutQuantizationScale: Psingle); cdecl; external libjoltc;
function JPH_HeightFieldShapeSettings_CalculateBitsPerSampleForError(settings: PJPH_HeightFieldShapeSettings; maxError: single): Tuint32_t; cdecl; external libjoltc;
procedure JPH_HeightFieldShapeSettings_GetOffset(shape: PJPH_HeightFieldShapeSettings; result: PJPH_Vec3); cdecl; external libjoltc;
procedure JPH_HeightFieldShapeSettings_SetOffset(settings: PJPH_HeightFieldShapeSettings; value: PJPH_Vec3); cdecl; external libjoltc;
procedure JPH_HeightFieldShapeSettings_GetScale(shape: PJPH_HeightFieldShapeSettings; result: PJPH_Vec3); cdecl; external libjoltc;
procedure JPH_HeightFieldShapeSettings_SetScale(settings: PJPH_HeightFieldShapeSettings; value: PJPH_Vec3); cdecl; external libjoltc;
function JPH_HeightFieldShapeSettings_GetSampleCount(settings: PJPH_HeightFieldShapeSettings): Tuint32_t; cdecl; external libjoltc;
procedure JPH_HeightFieldShapeSettings_SetSampleCount(settings: PJPH_HeightFieldShapeSettings; value: Tuint32_t); cdecl; external libjoltc;
function JPH_HeightFieldShapeSettings_GetMinHeightValue(settings: PJPH_HeightFieldShapeSettings): single; cdecl; external libjoltc;
procedure JPH_HeightFieldShapeSettings_SetMinHeightValue(settings: PJPH_HeightFieldShapeSettings; value: single); cdecl; external libjoltc;
function JPH_HeightFieldShapeSettings_GetMaxHeightValue(settings: PJPH_HeightFieldShapeSettings): single; cdecl; external libjoltc;
procedure JPH_HeightFieldShapeSettings_SetMaxHeightValue(settings: PJPH_HeightFieldShapeSettings; value: single); cdecl; external libjoltc;
function JPH_HeightFieldShapeSettings_GetBlockSize(settings: PJPH_HeightFieldShapeSettings): Tuint32_t; cdecl; external libjoltc;
procedure JPH_HeightFieldShapeSettings_SetBlockSize(settings: PJPH_HeightFieldShapeSettings; value: Tuint32_t); cdecl; external libjoltc;
function JPH_HeightFieldShapeSettings_GetBitsPerSample(settings: PJPH_HeightFieldShapeSettings): Tuint32_t; cdecl; external libjoltc;
procedure JPH_HeightFieldShapeSettings_SetBitsPerSample(settings: PJPH_HeightFieldShapeSettings; value: Tuint32_t); cdecl; external libjoltc;
function JPH_HeightFieldShapeSettings_GetActiveEdgeCosThresholdAngle(settings: PJPH_HeightFieldShapeSettings): single; cdecl; external libjoltc;
procedure JPH_HeightFieldShapeSettings_SetActiveEdgeCosThresholdAngle(settings: PJPH_HeightFieldShapeSettings; value: single); cdecl; external libjoltc;
function JPH_HeightFieldShapeSettings_CreateShape(settings: PJPH_HeightFieldShapeSettings): PJPH_HeightFieldShape; cdecl; external libjoltc;
function JPH_HeightFieldShape_GetSampleCount(shape: PJPH_HeightFieldShape): Tuint32_t; cdecl; external libjoltc;
function JPH_HeightFieldShape_GetBlockSize(shape: PJPH_HeightFieldShape): Tuint32_t; cdecl; external libjoltc;
function JPH_HeightFieldShape_GetMaterial(shape: PJPH_HeightFieldShape; x: Tuint32_t; y: Tuint32_t): PJPH_PhysicsMaterial; cdecl; external libjoltc;
procedure JPH_HeightFieldShape_GetPosition(shape: PJPH_HeightFieldShape; x: Tuint32_t; y: Tuint32_t; result: PJPH_Vec3); cdecl; external libjoltc;
function JPH_HeightFieldShape_IsNoCollision(shape: PJPH_HeightFieldShape; x: Tuint32_t; y: Tuint32_t): boolean; cdecl; external libjoltc;
function JPH_HeightFieldShape_ProjectOntoSurface(shape: PJPH_HeightFieldShape; localPosition: PJPH_Vec3; outSurfacePosition: PJPH_Vec3; outSubShapeID: PJPH_SubShapeID): boolean; cdecl; external libjoltc;
function JPH_HeightFieldShape_GetMinHeightValue(shape: PJPH_HeightFieldShape): single; cdecl; external libjoltc;
function JPH_HeightFieldShape_GetMaxHeightValue(shape: PJPH_HeightFieldShape): single; cdecl; external libjoltc;

function JPH_TaperedCapsuleShapeSettings_Create(halfHeightOfTaperedCylinder: single; topRadius: single; bottomRadius: single): PJPH_TaperedCapsuleShapeSettings; cdecl; external libjoltc;
function JPH_TaperedCapsuleShapeSettings_CreateShape(settings: PJPH_TaperedCapsuleShapeSettings): PJPH_TaperedCapsuleShape; cdecl; external libjoltc;
function JPH_TaperedCapsuleShape_GetTopRadius(shape: PJPH_TaperedCapsuleShape): single; cdecl; external libjoltc;
function JPH_TaperedCapsuleShape_GetBottomRadius(shape: PJPH_TaperedCapsuleShape): single; cdecl; external libjoltc;
function JPH_TaperedCapsuleShape_GetHalfHeight(shape: PJPH_TaperedCapsuleShape): single; cdecl; external libjoltc;

procedure JPH_CompoundShapeSettings_AddShape(settings: PJPH_CompoundShapeSettings; position: PJPH_Vec3; rotation: PJPH_Quat; shapeSettings: PJPH_ShapeSettings; userData: Tuint32_t); cdecl; external libjoltc;
procedure JPH_CompoundShapeSettings_AddShape2(settings: PJPH_CompoundShapeSettings; position: PJPH_Vec3; rotation: PJPH_Quat; shape: PJPH_Shape; userData: Tuint32_t); cdecl; external libjoltc;
function JPH_CompoundShape_GetNumSubShapes(shape: PJPH_CompoundShape): Tuint32_t; cdecl; external libjoltc;
procedure JPH_CompoundShape_GetSubShape(shape: PJPH_CompoundShape; index: Tuint32_t; subShape: PPJPH_Shape; positionCOM: PJPH_Vec3; rotation: PJPH_Quat;
  userData: Puint32_t); cdecl; external libjoltc;
function JPH_CompoundShape_GetSubShapeIndexFromID(shape: PJPH_CompoundShape; id: TJPH_SubShapeID; remainder: PJPH_SubShapeID): Tuint32_t; cdecl; external libjoltc;

function JPH_StaticCompoundShapeSettings_Create: PJPH_StaticCompoundShapeSettings; cdecl; external libjoltc;
function JPH_StaticCompoundShape_Create(settings: PJPH_StaticCompoundShapeSettings): PJPH_StaticCompoundShape; cdecl; external libjoltc;

function JPH_MutableCompoundShapeSettings_Create: PJPH_MutableCompoundShapeSettings; cdecl; external libjoltc;
function JPH_MutableCompoundShape_Create(settings: PJPH_MutableCompoundShapeSettings): PJPH_MutableCompoundShape; cdecl; external libjoltc;
function JPH_MutableCompoundShape_AddShape(shape: PJPH_MutableCompoundShape; position: PJPH_Vec3; rotation: PJPH_Quat; child: PJPH_Shape; userData: Tuint32_t;
  index: Tuint32_t): Tuint32_t; cdecl; external libjoltc;
procedure JPH_MutableCompoundShape_RemoveShape(shape: PJPH_MutableCompoundShape; index: Tuint32_t); cdecl; external libjoltc;
procedure JPH_MutableCompoundShape_ModifyShape(shape: PJPH_MutableCompoundShape; index: Tuint32_t; position: PJPH_Vec3; rotation: PJPH_Quat); cdecl; external libjoltc;
procedure JPH_MutableCompoundShape_ModifyShape2(shape: PJPH_MutableCompoundShape; index: Tuint32_t; position: PJPH_Vec3; rotation: PJPH_Quat; newShape: PJPH_Shape); cdecl; external libjoltc;
procedure JPH_MutableCompoundShape_AdjustCenterOfMass(shape: PJPH_MutableCompoundShape); cdecl; external libjoltc;

function JPH_DecoratedShape_GetInnerShape(shape: PJPH_DecoratedShape): PJPH_Shape; cdecl; external libjoltc;

function JPH_RotatedTranslatedShapeSettings_Create(position: PJPH_Vec3; rotation: PJPH_Quat; shapeSettings: PJPH_ShapeSettings): PJPH_RotatedTranslatedShapeSettings; cdecl; external libjoltc;
function JPH_RotatedTranslatedShapeSettings_Create2(position: PJPH_Vec3; rotation: PJPH_Quat; shape: PJPH_Shape): PJPH_RotatedTranslatedShapeSettings; cdecl; external libjoltc;
function JPH_RotatedTranslatedShapeSettings_CreateShape(settings: PJPH_RotatedTranslatedShapeSettings): PJPH_RotatedTranslatedShape; cdecl; external libjoltc;
function JPH_RotatedTranslatedShape_Create(position: PJPH_Vec3; rotation: PJPH_Quat; shape: PJPH_Shape): PJPH_RotatedTranslatedShape; cdecl; external libjoltc;
procedure JPH_RotatedTranslatedShape_GetPosition(shape: PJPH_RotatedTranslatedShape; position: PJPH_Vec3); cdecl; external libjoltc;
procedure JPH_RotatedTranslatedShape_GetRotation(shape: PJPH_RotatedTranslatedShape; rotation: PJPH_Quat); cdecl; external libjoltc;

function JPH_ScaledShapeSettings_Create(shapeSettings: PJPH_ShapeSettings; scale: PJPH_Vec3): PJPH_ScaledShapeSettings; cdecl; external libjoltc;
function JPH_ScaledShapeSettings_Create2(shape: PJPH_Shape; scale: PJPH_Vec3): PJPH_ScaledShapeSettings; cdecl; external libjoltc;
function JPH_ScaledShapeSettings_CreateShape(settings: PJPH_ScaledShapeSettings): PJPH_ScaledShape; cdecl; external libjoltc;
function JPH_ScaledShape_Create(shape: PJPH_Shape; scale: PJPH_Vec3): PJPH_ScaledShape; cdecl; external libjoltc;
procedure JPH_ScaledShape_GetScale(shape: PJPH_ScaledShape; result: PJPH_Vec3); cdecl; external libjoltc;

function JPH_OffsetCenterOfMassShapeSettings_Create(offset: PJPH_Vec3; shapeSettings: PJPH_ShapeSettings): PJPH_OffsetCenterOfMassShapeSettings; cdecl; external libjoltc;
function JPH_OffsetCenterOfMassShapeSettings_Create2(offset: PJPH_Vec3; shape: PJPH_Shape): PJPH_OffsetCenterOfMassShapeSettings; cdecl; external libjoltc;
function JPH_OffsetCenterOfMassShapeSettings_CreateShape(settings: PJPH_OffsetCenterOfMassShapeSettings): PJPH_OffsetCenterOfMassShape; cdecl; external libjoltc;
function JPH_OffsetCenterOfMassShape_Create(offset: PJPH_Vec3; shape: PJPH_Shape): PJPH_OffsetCenterOfMassShape; cdecl; external libjoltc;
procedure JPH_OffsetCenterOfMassShape_GetOffset(shape: PJPH_OffsetCenterOfMassShape; result: PJPH_Vec3); cdecl; external libjoltc;

function JPH_EmptyShapeSettings_Create(centerOfMass: PJPH_Vec3): PJPH_EmptyShapeSettings; cdecl; external libjoltc;
function JPH_EmptyShapeSettings_CreateShape(settings: PJPH_EmptyShapeSettings): PJPH_EmptyShape; cdecl; external libjoltc;

function JPH_BodyCreationSettings_Create: PJPH_BodyCreationSettings; cdecl; external libjoltc;
function JPH_BodyCreationSettings_Create2(settings: PJPH_ShapeSettings; position: PJPH_RVec3; rotation: PJPH_Quat; motionType: TJPH_MotionType; objectLayer: TJPH_ObjectLayer): PJPH_BodyCreationSettings; cdecl; external libjoltc;
function JPH_BodyCreationSettings_Create3(shape: PJPH_Shape; position: PJPH_RVec3; rotation: PJPH_Quat; motionType: TJPH_MotionType; objectLayer: TJPH_ObjectLayer): PJPH_BodyCreationSettings; cdecl; external libjoltc;
procedure JPH_BodyCreationSettings_Destroy(settings: PJPH_BodyCreationSettings); cdecl; external libjoltc;
procedure JPH_BodyCreationSettings_GetPosition(settings: PJPH_BodyCreationSettings; result: PJPH_RVec3); cdecl; external libjoltc;
procedure JPH_BodyCreationSettings_SetPosition(settings: PJPH_BodyCreationSettings; value: PJPH_RVec3); cdecl; external libjoltc;
procedure JPH_BodyCreationSettings_GetRotation(settings: PJPH_BodyCreationSettings; result: PJPH_Quat); cdecl; external libjoltc;
procedure JPH_BodyCreationSettings_SetRotation(settings: PJPH_BodyCreationSettings; value: PJPH_Quat); cdecl; external libjoltc;
procedure JPH_BodyCreationSettings_GetLinearVelocity(settings: PJPH_BodyCreationSettings; velocity: PJPH_Vec3); cdecl; external libjoltc;
procedure JPH_BodyCreationSettings_SetLinearVelocity(settings: PJPH_BodyCreationSettings; velocity: PJPH_Vec3); cdecl; external libjoltc;
procedure JPH_BodyCreationSettings_GetAngularVelocity(settings: PJPH_BodyCreationSettings; velocity: PJPH_Vec3); cdecl; external libjoltc;
procedure JPH_BodyCreationSettings_SetAngularVelocity(settings: PJPH_BodyCreationSettings; velocity: PJPH_Vec3); cdecl; external libjoltc;
function JPH_BodyCreationSettings_GetUserData(settings: PJPH_BodyCreationSettings): Tuint64_t; cdecl; external libjoltc;
procedure JPH_BodyCreationSettings_SetUserData(settings: PJPH_BodyCreationSettings; value: Tuint64_t); cdecl; external libjoltc;
function JPH_BodyCreationSettings_GetObjectLayer(settings: PJPH_BodyCreationSettings): TJPH_ObjectLayer; cdecl; external libjoltc;
procedure JPH_BodyCreationSettings_SetObjectLayer(settings: PJPH_BodyCreationSettings; value: TJPH_ObjectLayer); cdecl; external libjoltc;
procedure JPH_BodyCreationSettings_GetCollisionGroup(settings: PJPH_BodyCreationSettings; result: PJPH_CollisionGroup); cdecl; external libjoltc;
procedure JPH_BodyCreationSettings_SetCollisionGroup(settings: PJPH_BodyCreationSettings; value: PJPH_CollisionGroup); cdecl; external libjoltc;
function JPH_BodyCreationSettings_GetMotionType(settings: PJPH_BodyCreationSettings): TJPH_MotionType; cdecl; external libjoltc;
procedure JPH_BodyCreationSettings_SetMotionType(settings: PJPH_BodyCreationSettings; value: TJPH_MotionType); cdecl; external libjoltc;
function JPH_BodyCreationSettings_GetAllowedDOFs(settings: PJPH_BodyCreationSettings): TJPH_AllowedDOFs; cdecl; external libjoltc;
procedure JPH_BodyCreationSettings_SetAllowedDOFs(settings: PJPH_BodyCreationSettings; value: TJPH_AllowedDOFs); cdecl; external libjoltc;
function JPH_BodyCreationSettings_GetAllowDynamicOrKinematic(settings: PJPH_BodyCreationSettings): boolean; cdecl; external libjoltc;
procedure JPH_BodyCreationSettings_SetAllowDynamicOrKinematic(settings: PJPH_BodyCreationSettings; value: boolean); cdecl; external libjoltc;
function JPH_BodyCreationSettings_GetIsSensor(settings: PJPH_BodyCreationSettings): boolean; cdecl; external libjoltc;
procedure JPH_BodyCreationSettings_SetIsSensor(settings: PJPH_BodyCreationSettings; value: boolean); cdecl; external libjoltc;
function JPH_BodyCreationSettings_GetCollideKinematicVsNonDynamic(settings: PJPH_BodyCreationSettings): boolean; cdecl; external libjoltc;
procedure JPH_BodyCreationSettings_SetCollideKinematicVsNonDynamic(settings: PJPH_BodyCreationSettings; value: boolean); cdecl; external libjoltc;
function JPH_BodyCreationSettings_GetUseManifoldReduction(settings: PJPH_BodyCreationSettings): boolean; cdecl; external libjoltc;
procedure JPH_BodyCreationSettings_SetUseManifoldReduction(settings: PJPH_BodyCreationSettings; value: boolean); cdecl; external libjoltc;
function JPH_BodyCreationSettings_GetApplyGyroscopicForce(settings: PJPH_BodyCreationSettings): boolean; cdecl; external libjoltc;
procedure JPH_BodyCreationSettings_SetApplyGyroscopicForce(settings: PJPH_BodyCreationSettings; value: boolean); cdecl; external libjoltc;
function JPH_BodyCreationSettings_GetMotionQuality(settings: PJPH_BodyCreationSettings): TJPH_MotionQuality; cdecl; external libjoltc;
procedure JPH_BodyCreationSettings_SetMotionQuality(settings: PJPH_BodyCreationSettings; value: TJPH_MotionQuality); cdecl; external libjoltc;
function JPH_BodyCreationSettings_GetEnhancedInternalEdgeRemoval(settings: PJPH_BodyCreationSettings): boolean; cdecl; external libjoltc;
procedure JPH_BodyCreationSettings_SetEnhancedInternalEdgeRemoval(settings: PJPH_BodyCreationSettings; value: boolean); cdecl; external libjoltc;
function JPH_BodyCreationSettings_GetAllowSleeping(settings: PJPH_BodyCreationSettings): boolean; cdecl; external libjoltc;
procedure JPH_BodyCreationSettings_SetAllowSleeping(settings: PJPH_BodyCreationSettings; value: boolean); cdecl; external libjoltc;
function JPH_BodyCreationSettings_GetFriction(settings: PJPH_BodyCreationSettings): single; cdecl; external libjoltc;
procedure JPH_BodyCreationSettings_SetFriction(settings: PJPH_BodyCreationSettings; value: single); cdecl; external libjoltc;
function JPH_BodyCreationSettings_GetRestitution(settings: PJPH_BodyCreationSettings): single; cdecl; external libjoltc;
procedure JPH_BodyCreationSettings_SetRestitution(settings: PJPH_BodyCreationSettings; value: single); cdecl; external libjoltc;
function JPH_BodyCreationSettings_GetLinearDamping(settings: PJPH_BodyCreationSettings): single; cdecl; external libjoltc;
procedure JPH_BodyCreationSettings_SetLinearDamping(settings: PJPH_BodyCreationSettings; value: single); cdecl; external libjoltc;
function JPH_BodyCreationSettings_GetAngularDamping(settings: PJPH_BodyCreationSettings): single; cdecl; external libjoltc;
procedure JPH_BodyCreationSettings_SetAngularDamping(settings: PJPH_BodyCreationSettings; value: single); cdecl; external libjoltc;
function JPH_BodyCreationSettings_GetMaxLinearVelocity(settings: PJPH_BodyCreationSettings): single; cdecl; external libjoltc;
procedure JPH_BodyCreationSettings_SetMaxLinearVelocity(settings: PJPH_BodyCreationSettings; value: single); cdecl; external libjoltc;
function JPH_BodyCreationSettings_GetMaxAngularVelocity(settings: PJPH_BodyCreationSettings): single; cdecl; external libjoltc;
procedure JPH_BodyCreationSettings_SetMaxAngularVelocity(settings: PJPH_BodyCreationSettings; value: single); cdecl; external libjoltc;
function JPH_BodyCreationSettings_GetGravityFactor(settings: PJPH_BodyCreationSettings): single; cdecl; external libjoltc;
procedure JPH_BodyCreationSettings_SetGravityFactor(settings: PJPH_BodyCreationSettings; value: single); cdecl; external libjoltc;
function JPH_BodyCreationSettings_GetNumVelocityStepsOverride(settings: PJPH_BodyCreationSettings): Tuint32_t; cdecl; external libjoltc;
procedure JPH_BodyCreationSettings_SetNumVelocityStepsOverride(settings: PJPH_BodyCreationSettings; value: Tuint32_t); cdecl; external libjoltc;
function JPH_BodyCreationSettings_GetNumPositionStepsOverride(settings: PJPH_BodyCreationSettings): Tuint32_t; cdecl; external libjoltc;
procedure JPH_BodyCreationSettings_SetNumPositionStepsOverride(settings: PJPH_BodyCreationSettings; value: Tuint32_t); cdecl; external libjoltc;
function JPH_BodyCreationSettings_GetOverrideMassProperties(settings: PJPH_BodyCreationSettings): TJPH_OverrideMassProperties; cdecl; external libjoltc;
procedure JPH_BodyCreationSettings_SetOverrideMassProperties(settings: PJPH_BodyCreationSettings; value: TJPH_OverrideMassProperties); cdecl; external libjoltc;
function JPH_BodyCreationSettings_GetInertiaMultiplier(settings: PJPH_BodyCreationSettings): single; cdecl; external libjoltc;
procedure JPH_BodyCreationSettings_SetInertiaMultiplier(settings: PJPH_BodyCreationSettings; value: single); cdecl; external libjoltc;
procedure JPH_BodyCreationSettings_GetMassPropertiesOverride(settings: PJPH_BodyCreationSettings; result: PJPH_MassProperties); cdecl; external libjoltc;
procedure JPH_BodyCreationSettings_SetMassPropertiesOverride(settings: PJPH_BodyCreationSettings; massProperties: PJPH_MassProperties); cdecl; external libjoltc;

procedure JPH_Constraint_Destroy(constraint: PJPH_Constraint); cdecl; external libjoltc;
function JPH_Constraint_GetType(constraint: PJPH_Constraint): TJPH_ConstraintType; cdecl; external libjoltc;
function JPH_Constraint_GetSubType(constraint: PJPH_Constraint): TJPH_ConstraintSubType; cdecl; external libjoltc;
function JPH_Constraint_GetConstraintPriority(constraint: PJPH_Constraint): Tuint32_t; cdecl; external libjoltc;
procedure JPH_Constraint_SetConstraintPriority(constraint: PJPH_Constraint; priority: Tuint32_t); cdecl; external libjoltc;
function JPH_Constraint_GetNumVelocityStepsOverride(constraint: PJPH_Constraint): Tuint32_t; cdecl; external libjoltc;
procedure JPH_Constraint_SetNumVelocityStepsOverride(constraint: PJPH_Constraint; value: Tuint32_t); cdecl; external libjoltc;
function JPH_Constraint_GetNumPositionStepsOverride(constraint: PJPH_Constraint): Tuint32_t; cdecl; external libjoltc;
procedure JPH_Constraint_SetNumPositionStepsOverride(constraint: PJPH_Constraint; value: Tuint32_t); cdecl; external libjoltc;
function JPH_Constraint_GetEnabled(constraint: PJPH_Constraint): boolean; cdecl; external libjoltc;
procedure JPH_Constraint_SetEnabled(constraint: PJPH_Constraint; enabled: boolean); cdecl; external libjoltc;
function JPH_Constraint_GetUserData(constraint: PJPH_Constraint): Tuint64_t; cdecl; external libjoltc;
procedure JPH_Constraint_SetUserData(constraint: PJPH_Constraint; userData: Tuint64_t); cdecl; external libjoltc;
procedure JPH_Constraint_NotifyShapeChanged(constraint: PJPH_Constraint; bodyID: TJPH_BodyID; deltaCOM: PJPH_Vec3); cdecl; external libjoltc;
procedure JPH_Constraint_ResetWarmStart(constraint: PJPH_Constraint); cdecl; external libjoltc;
function JPH_Constraint_IsActive(constraint: PJPH_Constraint): boolean; cdecl; external libjoltc;
procedure JPH_Constraint_SetupVelocityConstraint(constraint: PJPH_Constraint; deltaTime: single); cdecl; external libjoltc;
procedure JPH_Constraint_WarmStartVelocityConstraint(constraint: PJPH_Constraint; warmStartImpulseRatio: single); cdecl; external libjoltc;
function JPH_Constraint_SolveVelocityConstraint(constraint: PJPH_Constraint; deltaTime: single): boolean; cdecl; external libjoltc;
function JPH_Constraint_SolvePositionConstraint(constraint: PJPH_Constraint; deltaTime: single; baumgarte: single): boolean; cdecl; external libjoltc;
function JPH_TwoBodyConstraint_GetBody1(constraint: PJPH_TwoBodyConstraint): PJPH_Body; cdecl; external libjoltc;
function JPH_TwoBodyConstraint_GetBody2(constraint: PJPH_TwoBodyConstraint): PJPH_Body; cdecl; external libjoltc;
procedure JPH_TwoBodyConstraint_GetConstraintToBody1Matrix(constraint: PJPH_TwoBodyConstraint; result: PJPH_Mat4); cdecl; external libjoltc;
procedure JPH_TwoBodyConstraint_GetConstraintToBody2Matrix(constraint: PJPH_TwoBodyConstraint; result: PJPH_Mat4); cdecl; external libjoltc;

procedure JPH_FixedConstraintSettings_Init(settings: PJPH_FixedConstraintSettings); cdecl; external libjoltc;
function JPH_FixedConstraint_Create(settings: PJPH_FixedConstraintSettings; body1: PJPH_Body; body2: PJPH_Body): PJPH_FixedConstraint; cdecl; external libjoltc;
procedure JPH_FixedConstraint_GetSettings(constraint: PJPH_FixedConstraint; settings: PJPH_FixedConstraintSettings); cdecl; external libjoltc;
procedure JPH_FixedConstraint_GetTotalLambdaPosition(constraint: PJPH_FixedConstraint; result: PJPH_Vec3); cdecl; external libjoltc;
procedure JPH_FixedConstraint_GetTotalLambdaRotation(constraint: PJPH_FixedConstraint; result: PJPH_Vec3); cdecl; external libjoltc;

procedure JPH_DistanceConstraintSettings_Init(settings: PJPH_DistanceConstraintSettings); cdecl; external libjoltc;
function JPH_DistanceConstraint_Create(settings: PJPH_DistanceConstraintSettings; body1: PJPH_Body; body2: PJPH_Body): PJPH_DistanceConstraint; cdecl; external libjoltc;
procedure JPH_DistanceConstraint_GetSettings(constraint: PJPH_DistanceConstraint; settings: PJPH_DistanceConstraintSettings); cdecl; external libjoltc;
procedure JPH_DistanceConstraint_SetDistance(constraint: PJPH_DistanceConstraint; minDistance: single; maxDistance: single); cdecl; external libjoltc;
function JPH_DistanceConstraint_GetMinDistance(constraint: PJPH_DistanceConstraint): single; cdecl; external libjoltc;
function JPH_DistanceConstraint_GetMaxDistance(constraint: PJPH_DistanceConstraint): single; cdecl; external libjoltc;
procedure JPH_DistanceConstraint_GetLimitsSpringSettings(constraint: PJPH_DistanceConstraint; result: PJPH_SpringSettings); cdecl; external libjoltc;
procedure JPH_DistanceConstraint_SetLimitsSpringSettings(constraint: PJPH_DistanceConstraint; settings: PJPH_SpringSettings); cdecl; external libjoltc;
function JPH_DistanceConstraint_GetTotalLambdaPosition(constraint: PJPH_DistanceConstraint): single; cdecl; external libjoltc;

procedure JPH_PointConstraintSettings_Init(settings: PJPH_PointConstraintSettings); cdecl; external libjoltc;
function JPH_PointConstraint_Create(settings: PJPH_PointConstraintSettings; body1: PJPH_Body; body2: PJPH_Body): PJPH_PointConstraint; cdecl; external libjoltc;
procedure JPH_PointConstraint_GetSettings(constraint: PJPH_PointConstraint; settings: PJPH_PointConstraintSettings); cdecl; external libjoltc;
procedure JPH_PointConstraint_SetPoint1(constraint: PJPH_PointConstraint; space: TJPH_ConstraintSpace; value: PJPH_RVec3); cdecl; external libjoltc;
procedure JPH_PointConstraint_SetPoint2(constraint: PJPH_PointConstraint; space: TJPH_ConstraintSpace; value: PJPH_RVec3); cdecl; external libjoltc;
procedure JPH_PointConstraint_GetLocalSpacePoint1(constraint: PJPH_PointConstraint; result: PJPH_Vec3); cdecl; external libjoltc;
procedure JPH_PointConstraint_GetLocalSpacePoint2(constraint: PJPH_PointConstraint; result: PJPH_Vec3); cdecl; external libjoltc;
procedure JPH_PointConstraint_GetTotalLambdaPosition(constraint: PJPH_PointConstraint; result: PJPH_Vec3); cdecl; external libjoltc;

procedure JPH_HingeConstraintSettings_Init(settings: PJPH_HingeConstraintSettings); cdecl; external libjoltc;
function JPH_HingeConstraint_Create(settings: PJPH_HingeConstraintSettings; body1: PJPH_Body; body2: PJPH_Body): PJPH_HingeConstraint; cdecl; external libjoltc;
procedure JPH_HingeConstraint_GetSettings(constraint: PJPH_HingeConstraint; settings: PJPH_HingeConstraintSettings); cdecl; external libjoltc;
procedure JPH_HingeConstraint_GetLocalSpacePoint1(constraint: PJPH_HingeConstraint; result: PJPH_Vec3); cdecl; external libjoltc;
procedure JPH_HingeConstraint_GetLocalSpacePoint2(constraint: PJPH_HingeConstraint; result: PJPH_Vec3); cdecl; external libjoltc;
procedure JPH_HingeConstraint_GetLocalSpaceHingeAxis1(constraint: PJPH_HingeConstraint; result: PJPH_Vec3); cdecl; external libjoltc;
procedure JPH_HingeConstraint_GetLocalSpaceHingeAxis2(constraint: PJPH_HingeConstraint; result: PJPH_Vec3); cdecl; external libjoltc;
procedure JPH_HingeConstraint_GetLocalSpaceNormalAxis1(constraint: PJPH_HingeConstraint; result: PJPH_Vec3); cdecl; external libjoltc;
procedure JPH_HingeConstraint_GetLocalSpaceNormalAxis2(constraint: PJPH_HingeConstraint; result: PJPH_Vec3); cdecl; external libjoltc;
function JPH_HingeConstraint_GetCurrentAngle(constraint: PJPH_HingeConstraint): single; cdecl; external libjoltc;
procedure JPH_HingeConstraint_SetMaxFrictionTorque(constraint: PJPH_HingeConstraint; frictionTorque: single); cdecl; external libjoltc;
function JPH_HingeConstraint_GetMaxFrictionTorque(constraint: PJPH_HingeConstraint): single; cdecl; external libjoltc;
procedure JPH_HingeConstraint_SetMotorSettings(constraint: PJPH_HingeConstraint; settings: PJPH_MotorSettings); cdecl; external libjoltc;
procedure JPH_HingeConstraint_GetMotorSettings(constraint: PJPH_HingeConstraint; result: PJPH_MotorSettings); cdecl; external libjoltc;
procedure JPH_HingeConstraint_SetMotorState(constraint: PJPH_HingeConstraint; state: TJPH_MotorState); cdecl; external libjoltc;
function JPH_HingeConstraint_GetMotorState(constraint: PJPH_HingeConstraint): TJPH_MotorState; cdecl; external libjoltc;
procedure JPH_HingeConstraint_SetTargetAngularVelocity(constraint: PJPH_HingeConstraint; angularVelocity: single); cdecl; external libjoltc;
function JPH_HingeConstraint_GetTargetAngularVelocity(constraint: PJPH_HingeConstraint): single; cdecl; external libjoltc;
procedure JPH_HingeConstraint_SetTargetAngle(constraint: PJPH_HingeConstraint; angle: single); cdecl; external libjoltc;
function JPH_HingeConstraint_GetTargetAngle(constraint: PJPH_HingeConstraint): single; cdecl; external libjoltc;
procedure JPH_HingeConstraint_SetLimits(constraint: PJPH_HingeConstraint; inLimitsMin: single; inLimitsMax: single); cdecl; external libjoltc;
function JPH_HingeConstraint_GetLimitsMin(constraint: PJPH_HingeConstraint): single; cdecl; external libjoltc;
function JPH_HingeConstraint_GetLimitsMax(constraint: PJPH_HingeConstraint): single; cdecl; external libjoltc;
function JPH_HingeConstraint_HasLimits(constraint: PJPH_HingeConstraint): boolean; cdecl; external libjoltc;
procedure JPH_HingeConstraint_GetLimitsSpringSettings(constraint: PJPH_HingeConstraint; result: PJPH_SpringSettings); cdecl; external libjoltc;
procedure JPH_HingeConstraint_SetLimitsSpringSettings(constraint: PJPH_HingeConstraint; settings: PJPH_SpringSettings); cdecl; external libjoltc;
procedure JPH_HingeConstraint_GetTotalLambdaPosition(constraint: PJPH_HingeConstraint; result: PJPH_Vec3); cdecl; external libjoltc;
procedure JPH_HingeConstraint_GetTotalLambdaRotation(constraint: PJPH_HingeConstraint; rotation: Psingle); cdecl; external libjoltc;
function JPH_HingeConstraint_GetTotalLambdaRotationLimits(constraint: PJPH_HingeConstraint): single; cdecl; external libjoltc;
function JPH_HingeConstraint_GetTotalLambdaMotor(constraint: PJPH_HingeConstraint): single; cdecl; external libjoltc;

procedure JPH_SliderConstraintSettings_Init(settings: PJPH_SliderConstraintSettings); cdecl; external libjoltc;
procedure JPH_SliderConstraintSettings_SetSliderAxis(settings: PJPH_SliderConstraintSettings; axis: PJPH_Vec3); cdecl; external libjoltc;
function JPH_SliderConstraint_Create(settings: PJPH_SliderConstraintSettings; body1: PJPH_Body; body2: PJPH_Body): PJPH_SliderConstraint; cdecl; external libjoltc;
procedure JPH_SliderConstraint_GetSettings(constraint: PJPH_SliderConstraint; settings: PJPH_SliderConstraintSettings); cdecl; external libjoltc;
function JPH_SliderConstraint_GetCurrentPosition(constraint: PJPH_SliderConstraint): single; cdecl; external libjoltc;
procedure JPH_SliderConstraint_SetMaxFrictionForce(constraint: PJPH_SliderConstraint; frictionForce: single); cdecl; external libjoltc;
function JPH_SliderConstraint_GetMaxFrictionForce(constraint: PJPH_SliderConstraint): single; cdecl; external libjoltc;
procedure JPH_SliderConstraint_SetMotorSettings(constraint: PJPH_SliderConstraint; settings: PJPH_MotorSettings); cdecl; external libjoltc;
procedure JPH_SliderConstraint_GetMotorSettings(constraint: PJPH_SliderConstraint; result: PJPH_MotorSettings); cdecl; external libjoltc;
procedure JPH_SliderConstraint_SetMotorState(constraint: PJPH_SliderConstraint; state: TJPH_MotorState); cdecl; external libjoltc;
function JPH_SliderConstraint_GetMotorState(constraint: PJPH_SliderConstraint): TJPH_MotorState; cdecl; external libjoltc;
procedure JPH_SliderConstraint_SetTargetVelocity(constraint: PJPH_SliderConstraint; velocity: single); cdecl; external libjoltc;
function JPH_SliderConstraint_GetTargetVelocity(constraint: PJPH_SliderConstraint): single; cdecl; external libjoltc;
procedure JPH_SliderConstraint_SetTargetPosition(constraint: PJPH_SliderConstraint; position: single); cdecl; external libjoltc;
function JPH_SliderConstraint_GetTargetPosition(constraint: PJPH_SliderConstraint): single; cdecl; external libjoltc;
procedure JPH_SliderConstraint_SetLimits(constraint: PJPH_SliderConstraint; inLimitsMin: single; inLimitsMax: single); cdecl; external libjoltc;
function JPH_SliderConstraint_GetLimitsMin(constraint: PJPH_SliderConstraint): single; cdecl; external libjoltc;
function JPH_SliderConstraint_GetLimitsMax(constraint: PJPH_SliderConstraint): single; cdecl; external libjoltc;
function JPH_SliderConstraint_HasLimits(constraint: PJPH_SliderConstraint): boolean; cdecl; external libjoltc;
procedure JPH_SliderConstraint_GetLimitsSpringSettings(constraint: PJPH_SliderConstraint; result: PJPH_SpringSettings); cdecl; external libjoltc;
procedure JPH_SliderConstraint_SetLimitsSpringSettings(constraint: PJPH_SliderConstraint; settings: PJPH_SpringSettings); cdecl; external libjoltc;
procedure JPH_SliderConstraint_GetTotalLambdaPosition(constraint: PJPH_SliderConstraint; position: Psingle); cdecl; external libjoltc;
function JPH_SliderConstraint_GetTotalLambdaPositionLimits(constraint: PJPH_SliderConstraint): single; cdecl; external libjoltc;
procedure JPH_SliderConstraint_GetTotalLambdaRotation(constraint: PJPH_SliderConstraint; result: PJPH_Vec3); cdecl; external libjoltc;
function JPH_SliderConstraint_GetTotalLambdaMotor(constraint: PJPH_SliderConstraint): single; cdecl; external libjoltc;

procedure JPH_ConeConstraintSettings_Init(settings: PJPH_ConeConstraintSettings); cdecl; external libjoltc;
function JPH_ConeConstraint_Create(settings: PJPH_ConeConstraintSettings; body1: PJPH_Body; body2: PJPH_Body): PJPH_ConeConstraint; cdecl; external libjoltc;
procedure JPH_ConeConstraint_GetSettings(constraint: PJPH_ConeConstraint; settings: PJPH_ConeConstraintSettings); cdecl; external libjoltc;
procedure JPH_ConeConstraint_SetHalfConeAngle(constraint: PJPH_ConeConstraint; halfConeAngle: single); cdecl; external libjoltc;
function JPH_ConeConstraint_GetCosHalfConeAngle(constraint: PJPH_ConeConstraint): single; cdecl; external libjoltc;
procedure JPH_ConeConstraint_GetTotalLambdaPosition(constraint: PJPH_ConeConstraint; result: PJPH_Vec3); cdecl; external libjoltc;
function JPH_ConeConstraint_GetTotalLambdaRotation(constraint: PJPH_ConeConstraint): single; cdecl; external libjoltc;

procedure JPH_SwingTwistConstraintSettings_Init(settings: PJPH_SwingTwistConstraintSettings); cdecl; external libjoltc;
function JPH_SwingTwistConstraint_Create(settings: PJPH_SwingTwistConstraintSettings; body1: PJPH_Body; body2: PJPH_Body): PJPH_SwingTwistConstraint; cdecl; external libjoltc;
procedure JPH_SwingTwistConstraint_GetSettings(constraint: PJPH_SwingTwistConstraint; settings: PJPH_SwingTwistConstraintSettings); cdecl; external libjoltc;
function JPH_SwingTwistConstraint_GetNormalHalfConeAngle(constraint: PJPH_SwingTwistConstraint): single; cdecl; external libjoltc;
procedure JPH_SwingTwistConstraint_GetTotalLambdaPosition(constraint: PJPH_SwingTwistConstraint; result: PJPH_Vec3); cdecl; external libjoltc;
function JPH_SwingTwistConstraint_GetTotalLambdaTwist(constraint: PJPH_SwingTwistConstraint): single; cdecl; external libjoltc;
function JPH_SwingTwistConstraint_GetTotalLambdaSwingY(constraint: PJPH_SwingTwistConstraint): single; cdecl; external libjoltc;
function JPH_SwingTwistConstraint_GetTotalLambdaSwingZ(constraint: PJPH_SwingTwistConstraint): single; cdecl; external libjoltc;
procedure JPH_SwingTwistConstraint_GetTotalLambdaMotor(constraint: PJPH_SwingTwistConstraint; result: PJPH_Vec3); cdecl; external libjoltc;

procedure JPH_SixDOFConstraintSettings_Init(settings: PJPH_SixDOFConstraintSettings); cdecl; external libjoltc;
procedure JPH_SixDOFConstraintSettings_MakeFreeAxis(settings: PJPH_SixDOFConstraintSettings; axis: TJPH_SixDOFConstraintAxis); cdecl; external libjoltc;
function JPH_SixDOFConstraintSettings_IsFreeAxis(settings: PJPH_SixDOFConstraintSettings; axis: TJPH_SixDOFConstraintAxis): boolean; cdecl; external libjoltc;
procedure JPH_SixDOFConstraintSettings_MakeFixedAxis(settings: PJPH_SixDOFConstraintSettings; axis: TJPH_SixDOFConstraintAxis); cdecl; external libjoltc;
function JPH_SixDOFConstraintSettings_IsFixedAxis(settings: PJPH_SixDOFConstraintSettings; axis: TJPH_SixDOFConstraintAxis): boolean; cdecl; external libjoltc;
procedure JPH_SixDOFConstraintSettings_SetLimitedAxis(settings: PJPH_SixDOFConstraintSettings; axis: TJPH_SixDOFConstraintAxis; min: single; max: single); cdecl; external libjoltc;
function JPH_SixDOFConstraint_Create(settings: PJPH_SixDOFConstraintSettings; body1: PJPH_Body; body2: PJPH_Body): PJPH_SixDOFConstraint; cdecl; external libjoltc;
procedure JPH_SixDOFConstraint_GetSettings(constraint: PJPH_SixDOFConstraint; settings: PJPH_SixDOFConstraintSettings); cdecl; external libjoltc;
function JPH_SixDOFConstraint_GetLimitsMin(constraint: PJPH_SixDOFConstraint; axis: TJPH_SixDOFConstraintAxis): single; cdecl; external libjoltc;
function JPH_SixDOFConstraint_GetLimitsMax(constraint: PJPH_SixDOFConstraint; axis: TJPH_SixDOFConstraintAxis): single; cdecl; external libjoltc;
procedure JPH_SixDOFConstraint_GetTotalLambdaPosition(constraint: PJPH_SixDOFConstraint; result: PJPH_Vec3); cdecl; external libjoltc;
procedure JPH_SixDOFConstraint_GetTotalLambdaRotation(constraint: PJPH_SixDOFConstraint; result: PJPH_Vec3); cdecl; external libjoltc;
procedure JPH_SixDOFConstraint_GetTotalLambdaMotorTranslation(constraint: PJPH_SixDOFConstraint; result: PJPH_Vec3); cdecl; external libjoltc;
procedure JPH_SixDOFConstraint_GetTotalLambdaMotorRotation(constraint: PJPH_SixDOFConstraint; result: PJPH_Vec3); cdecl; external libjoltc;
procedure JPH_SixDOFConstraint_GetTranslationLimitsMin(constraint: PJPH_SixDOFConstraint; result: PJPH_Vec3); cdecl; external libjoltc;
procedure JPH_SixDOFConstraint_GetTranslationLimitsMax(constraint: PJPH_SixDOFConstraint; result: PJPH_Vec3); cdecl; external libjoltc;
procedure JPH_SixDOFConstraint_GetRotationLimitsMin(constraint: PJPH_SixDOFConstraint; result: PJPH_Vec3); cdecl; external libjoltc;
procedure JPH_SixDOFConstraint_GetRotationLimitsMax(constraint: PJPH_SixDOFConstraint; result: PJPH_Vec3); cdecl; external libjoltc;
function JPH_SixDOFConstraint_IsFixedAxis(constraint: PJPH_SixDOFConstraint; axis: TJPH_SixDOFConstraintAxis): boolean; cdecl; external libjoltc;
function JPH_SixDOFConstraint_IsFreeAxis(constraint: PJPH_SixDOFConstraint; axis: TJPH_SixDOFConstraintAxis): boolean; cdecl; external libjoltc;
procedure JPH_SixDOFConstraint_GetLimitsSpringSettings(constraint: PJPH_SixDOFConstraint; result: PJPH_SpringSettings; axis: TJPH_SixDOFConstraintAxis); cdecl; external libjoltc;
procedure JPH_SixDOFConstraint_SetLimitsSpringSettings(constraint: PJPH_SixDOFConstraint; settings: PJPH_SpringSettings; axis: TJPH_SixDOFConstraintAxis); cdecl; external libjoltc;
procedure JPH_SixDOFConstraint_SetMaxFriction(constraint: PJPH_SixDOFConstraint; axis: TJPH_SixDOFConstraintAxis; inFriction: single); cdecl; external libjoltc;
function JPH_SixDOFConstraint_GetMaxFriction(constraint: PJPH_SixDOFConstraint; axis: TJPH_SixDOFConstraintAxis): single; cdecl; external libjoltc;
procedure JPH_SixDOFConstraint_GetRotationInConstraintSpace(constraint: PJPH_SixDOFConstraint; result: PJPH_Quat); cdecl; external libjoltc;
procedure JPH_SixDOFConstraint_GetMotorSettings(constraint: PJPH_SixDOFConstraint; axis: TJPH_SixDOFConstraintAxis; settings: PJPH_MotorSettings); cdecl; external libjoltc;
procedure JPH_SixDOFConstraint_SetMotorState(constraint: PJPH_SixDOFConstraint; axis: TJPH_SixDOFConstraintAxis; state: TJPH_MotorState); cdecl; external libjoltc;
function JPH_SixDOFConstraint_GetMotorState(constraint: PJPH_SixDOFConstraint; axis: TJPH_SixDOFConstraintAxis): TJPH_MotorState; cdecl; external libjoltc;
procedure JPH_SixDOFConstraint_SetTargetVelocityCS(constraint: PJPH_SixDOFConstraint; inVelocity: PJPH_Vec3); cdecl; external libjoltc;
procedure JPH_SixDOFConstraint_GetTargetVelocityCS(constraint: PJPH_SixDOFConstraint; result: PJPH_Vec3); cdecl; external libjoltc;
procedure JPH_SixDOFConstraint_SetTargetAngularVelocityCS(constraint: PJPH_SixDOFConstraint; inAngularVelocity: PJPH_Vec3); cdecl; external libjoltc;
procedure JPH_SixDOFConstraint_GetTargetAngularVelocityCS(constraint: PJPH_SixDOFConstraint; result: PJPH_Vec3); cdecl; external libjoltc;
procedure JPH_SixDOFConstraint_SetTargetPositionCS(constraint: PJPH_SixDOFConstraint; inPosition: PJPH_Vec3); cdecl; external libjoltc;
procedure JPH_SixDOFConstraint_GetTargetPositionCS(constraint: PJPH_SixDOFConstraint; result: PJPH_Vec3); cdecl; external libjoltc;
procedure JPH_SixDOFConstraint_SetTargetOrientationCS(constraint: PJPH_SixDOFConstraint; inOrientation: PJPH_Quat); cdecl; external libjoltc;
procedure JPH_SixDOFConstraint_GetTargetOrientationCS(constraint: PJPH_SixDOFConstraint; result: PJPH_Quat); cdecl; external libjoltc;
procedure JPH_SixDOFConstraint_SetTargetOrientationBS(constraint: PJPH_SixDOFConstraint; inOrientation: PJPH_Quat); cdecl; external libjoltc;

procedure JPH_GearConstraintSettings_Init(settings: PJPH_GearConstraintSettings); cdecl; external libjoltc;
function JPH_GearConstraint_Create(settings: PJPH_GearConstraintSettings; body1: PJPH_Body; body2: PJPH_Body): PJPH_GearConstraint; cdecl; external libjoltc;
procedure JPH_GearConstraint_GetSettings(constraint: PJPH_GearConstraint; settings: PJPH_GearConstraintSettings); cdecl; external libjoltc;
procedure JPH_GearConstraint_SetConstraints(constraint: PJPH_GearConstraint; gear1: PJPH_Constraint; gear2: PJPH_Constraint); cdecl; external libjoltc;
function JPH_GearConstraint_GetTotalLambda(constraint: PJPH_GearConstraint): single; cdecl; external libjoltc;

procedure JPH_BodyInterface_DestroyBody(bodyInterface: PJPH_BodyInterface; bodyID: TJPH_BodyID); cdecl; external libjoltc;
function JPH_BodyInterface_CreateAndAddBody(bodyInterface: PJPH_BodyInterface; settings: PJPH_BodyCreationSettings; activationMode: TJPH_Activation): TJPH_BodyID; cdecl; external libjoltc;
function JPH_BodyInterface_CreateBody(bodyInterface: PJPH_BodyInterface; settings: PJPH_BodyCreationSettings): PJPH_Body; cdecl; external libjoltc;
function JPH_BodyInterface_CreateBodyWithID(bodyInterface: PJPH_BodyInterface; bodyID: TJPH_BodyID; settings: PJPH_BodyCreationSettings): PJPH_Body; cdecl; external libjoltc;
function JPH_BodyInterface_CreateBodyWithoutID(bodyInterface: PJPH_BodyInterface; settings: PJPH_BodyCreationSettings): PJPH_Body; cdecl; external libjoltc;
procedure JPH_BodyInterface_DestroyBodyWithoutID(bodyInterface: PJPH_BodyInterface; body: PJPH_Body); cdecl; external libjoltc;
function JPH_BodyInterface_AssignBodyID(bodyInterface: PJPH_BodyInterface; body: PJPH_Body): boolean; cdecl; external libjoltc;
function JPH_BodyInterface_AssignBodyID2(bodyInterface: PJPH_BodyInterface; body: PJPH_Body; bodyID: TJPH_BodyID): boolean; cdecl; external libjoltc;
function JPH_BodyInterface_UnassignBodyID(bodyInterface: PJPH_BodyInterface; bodyID: TJPH_BodyID): PJPH_Body; cdecl; external libjoltc;
function JPH_BodyInterface_CreateSoftBody(bodyInterface: PJPH_BodyInterface; settings: PJPH_SoftBodyCreationSettings): PJPH_Body; cdecl; external libjoltc;
function JPH_BodyInterface_CreateSoftBodyWithID(bodyInterface: PJPH_BodyInterface; bodyID: TJPH_BodyID; settings: PJPH_SoftBodyCreationSettings): PJPH_Body; cdecl; external libjoltc;
function JPH_BodyInterface_CreateSoftBodyWithoutID(bodyInterface: PJPH_BodyInterface; settings: PJPH_SoftBodyCreationSettings): PJPH_Body; cdecl; external libjoltc;
function JPH_BodyInterface_CreateAndAddSoftBody(bodyInterface: PJPH_BodyInterface; settings: PJPH_SoftBodyCreationSettings; activationMode: TJPH_Activation): TJPH_BodyID; cdecl; external libjoltc;
procedure JPH_BodyInterface_AddBody(bodyInterface: PJPH_BodyInterface; bodyID: TJPH_BodyID; activationMode: TJPH_Activation); cdecl; external libjoltc;
procedure JPH_BodyInterface_RemoveBody(bodyInterface: PJPH_BodyInterface; bodyID: TJPH_BodyID); cdecl; external libjoltc;
procedure JPH_BodyInterface_RemoveAndDestroyBody(bodyInterface: PJPH_BodyInterface; bodyID: TJPH_BodyID); cdecl; external libjoltc;
function JPH_BodyInterface_IsAdded(bodyInterface: PJPH_BodyInterface; bodyID: TJPH_BodyID): boolean; cdecl; external libjoltc;
function JPH_BodyInterface_GetBodyType(bodyInterface: PJPH_BodyInterface; bodyID: TJPH_BodyID): TJPH_BodyType; cdecl; external libjoltc;
function JPH_PhysicsSystem_GetBodyPtr(system: PJPH_PhysicsSystem; bodyID: TJPH_BodyID): PJPH_Body; cdecl; external libjoltc;
procedure JPH_BodyInterface_SetLinearVelocity(bodyInterface: PJPH_BodyInterface; bodyID: TJPH_BodyID; velocity: PJPH_Vec3); cdecl; external libjoltc;
procedure JPH_BodyInterface_GetLinearVelocity(bodyInterface: PJPH_BodyInterface; bodyID: TJPH_BodyID; velocity: PJPH_Vec3); cdecl; external libjoltc;
procedure JPH_BodyInterface_GetCenterOfMassPosition(bodyInterface: PJPH_BodyInterface; bodyID: TJPH_BodyID; position: PJPH_RVec3); cdecl; external libjoltc;
function JPH_BodyInterface_GetMotionType(bodyInterface: PJPH_BodyInterface; bodyID: TJPH_BodyID): TJPH_MotionType; cdecl; external libjoltc;
procedure JPH_BodyInterface_SetMotionType(bodyInterface: PJPH_BodyInterface; bodyID: TJPH_BodyID; motionType: TJPH_MotionType; activationMode: TJPH_Activation); cdecl; external libjoltc;
function JPH_BodyInterface_GetRestitution(bodyInterface: PJPH_BodyInterface; bodyID: TJPH_BodyID): single; cdecl; external libjoltc;
procedure JPH_BodyInterface_SetRestitution(bodyInterface: PJPH_BodyInterface; bodyID: TJPH_BodyID; restitution: single); cdecl; external libjoltc;
function JPH_BodyInterface_GetFriction(bodyInterface: PJPH_BodyInterface; bodyID: TJPH_BodyID): single; cdecl; external libjoltc;
procedure JPH_BodyInterface_SetFriction(bodyInterface: PJPH_BodyInterface; bodyID: TJPH_BodyID; friction: single); cdecl; external libjoltc;
procedure JPH_BodyInterface_SetPosition(bodyInterface: PJPH_BodyInterface; bodyId: TJPH_BodyID; position: PJPH_RVec3; activationMode: TJPH_Activation); cdecl; external libjoltc;
procedure JPH_BodyInterface_GetPosition(bodyInterface: PJPH_BodyInterface; bodyId: TJPH_BodyID; result: PJPH_RVec3); cdecl; external libjoltc;
procedure JPH_BodyInterface_SetRotation(bodyInterface: PJPH_BodyInterface; bodyId: TJPH_BodyID; rotation: PJPH_Quat; activationMode: TJPH_Activation); cdecl; external libjoltc;
procedure JPH_BodyInterface_GetRotation(bodyInterface: PJPH_BodyInterface; bodyId: TJPH_BodyID; result: PJPH_Quat); cdecl; external libjoltc;
procedure JPH_BodyInterface_SetPositionAndRotation(bodyInterface: PJPH_BodyInterface; bodyId: TJPH_BodyID; position: PJPH_RVec3; rotation: PJPH_Quat; activationMode: TJPH_Activation); cdecl; external libjoltc;
procedure JPH_BodyInterface_SetPositionAndRotationWhenChanged(bodyInterface: PJPH_BodyInterface; bodyId: TJPH_BodyID; position: PJPH_RVec3; rotation: PJPH_Quat; activationMode: TJPH_Activation); cdecl; external libjoltc;
procedure JPH_BodyInterface_GetPositionAndRotation(bodyInterface: PJPH_BodyInterface; bodyId: TJPH_BodyID; position: PJPH_RVec3; rotation: PJPH_Quat); cdecl; external libjoltc;
procedure JPH_BodyInterface_SetPositionRotationAndVelocity(bodyInterface: PJPH_BodyInterface; bodyId: TJPH_BodyID; position: PJPH_RVec3; rotation: PJPH_Quat; linearVelocity: PJPH_Vec3;
  angularVelocity: PJPH_Vec3); cdecl; external libjoltc;
procedure JPH_BodyInterface_GetCollisionGroup(bodyInterface: PJPH_BodyInterface; bodyId: TJPH_BodyID; result: PJPH_CollisionGroup); cdecl; external libjoltc;
procedure JPH_BodyInterface_SetCollisionGroup(bodyInterface: PJPH_BodyInterface; bodyId: TJPH_BodyID; group: PJPH_CollisionGroup); cdecl; external libjoltc;
function JPH_BodyInterface_GetShape(bodyInterface: PJPH_BodyInterface; bodyId: TJPH_BodyID): PJPH_Shape; cdecl; external libjoltc;
procedure JPH_BodyInterface_SetShape(bodyInterface: PJPH_BodyInterface; bodyId: TJPH_BodyID; shape: PJPH_Shape; updateMassProperties: boolean; activationMode: TJPH_Activation); cdecl; external libjoltc;
procedure JPH_BodyInterface_NotifyShapeChanged(bodyInterface: PJPH_BodyInterface; bodyId: TJPH_BodyID; previousCenterOfMass: PJPH_Vec3; updateMassProperties: boolean; activationMode: TJPH_Activation); cdecl; external libjoltc;
procedure JPH_BodyInterface_ActivateBody(bodyInterface: PJPH_BodyInterface; bodyId: TJPH_BodyID); cdecl; external libjoltc;
procedure JPH_BodyInterface_ActivateBodies(bodyInterface: PJPH_BodyInterface; bodyIDs: PJPH_BodyID; count: Tuint32_t); cdecl; external libjoltc;
procedure JPH_BodyInterface_ActivateBodiesInAABox(bodyInterface: PJPH_BodyInterface; box: PJPH_AABox; broadPhaseLayerFilter: PJPH_BroadPhaseLayerFilter; objectLayerFilter: PJPH_ObjectLayerFilter); cdecl; external libjoltc;
procedure JPH_BodyInterface_DeactivateBody(bodyInterface: PJPH_BodyInterface; bodyId: TJPH_BodyID); cdecl; external libjoltc;
procedure JPH_BodyInterface_DeactivateBodies(bodyInterface: PJPH_BodyInterface; bodyIDs: PJPH_BodyID; count: Tuint32_t); cdecl; external libjoltc;
function JPH_BodyInterface_IsActive(bodyInterface: PJPH_BodyInterface; bodyID: TJPH_BodyID): boolean; cdecl; external libjoltc;
procedure JPH_BodyInterface_ResetSleepTimer(bodyInterface: PJPH_BodyInterface; bodyID: TJPH_BodyID); cdecl; external libjoltc;
function JPH_BodyInterface_GetObjectLayer(bodyInterface: PJPH_BodyInterface; bodyId: TJPH_BodyID): TJPH_ObjectLayer; cdecl; external libjoltc;
procedure JPH_BodyInterface_SetObjectLayer(bodyInterface: PJPH_BodyInterface; bodyId: TJPH_BodyID; layer: TJPH_ObjectLayer); cdecl; external libjoltc;
procedure JPH_BodyInterface_GetWorldTransform(bodyInterface: PJPH_BodyInterface; bodyId: TJPH_BodyID; result: PJPH_RMat4); cdecl; external libjoltc;
procedure JPH_BodyInterface_GetCenterOfMassTransform(bodyInterface: PJPH_BodyInterface; bodyId: TJPH_BodyID; result: PJPH_RMat4); cdecl; external libjoltc;
procedure JPH_BodyInterface_MoveKinematic(bodyInterface: PJPH_BodyInterface; bodyId: TJPH_BodyID; targetPosition: PJPH_RVec3; targetRotation: PJPH_Quat; deltaTime: single); cdecl; external libjoltc;
function JPH_BodyInterface_ApplyBuoyancyImpulse(bodyInterface: PJPH_BodyInterface; bodyId: TJPH_BodyID; surfacePosition: PJPH_RVec3; surfaceNormal: PJPH_Vec3; buoyancy: single;
  linearDrag: single; angularDrag: single; fluidVelocity: PJPH_Vec3; gravity: PJPH_Vec3; deltaTime: single): boolean; cdecl; external libjoltc;
procedure JPH_BodyInterface_SetLinearAndAngularVelocity(bodyInterface: PJPH_BodyInterface; bodyId: TJPH_BodyID; linearVelocity: PJPH_Vec3; angularVelocity: PJPH_Vec3); cdecl; external libjoltc;
procedure JPH_BodyInterface_GetLinearAndAngularVelocity(bodyInterface: PJPH_BodyInterface; bodyId: TJPH_BodyID; linearVelocity: PJPH_Vec3; angularVelocity: PJPH_Vec3); cdecl; external libjoltc;
procedure JPH_BodyInterface_AddLinearVelocity(bodyInterface: PJPH_BodyInterface; bodyId: TJPH_BodyID; linearVelocity: PJPH_Vec3); cdecl; external libjoltc;
procedure JPH_BodyInterface_AddLinearAndAngularVelocity(bodyInterface: PJPH_BodyInterface; bodyId: TJPH_BodyID; linearVelocity: PJPH_Vec3; angularVelocity: PJPH_Vec3); cdecl; external libjoltc;
procedure JPH_BodyInterface_SetAngularVelocity(bodyInterface: PJPH_BodyInterface; bodyId: TJPH_BodyID; angularVelocity: PJPH_Vec3); cdecl; external libjoltc;
procedure JPH_BodyInterface_GetAngularVelocity(bodyInterface: PJPH_BodyInterface; bodyId: TJPH_BodyID; angularVelocity: PJPH_Vec3); cdecl; external libjoltc;
procedure JPH_BodyInterface_GetPointVelocity(bodyInterface: PJPH_BodyInterface; bodyId: TJPH_BodyID; point: PJPH_RVec3; velocity: PJPH_Vec3); cdecl; external libjoltc;
procedure JPH_BodyInterface_AddForce(bodyInterface: PJPH_BodyInterface; bodyId: TJPH_BodyID; force: PJPH_Vec3); cdecl; external libjoltc;
procedure JPH_BodyInterface_AddForce2(bodyInterface: PJPH_BodyInterface; bodyId: TJPH_BodyID; force: PJPH_Vec3; point: PJPH_RVec3); cdecl; external libjoltc;
procedure JPH_BodyInterface_AddTorque(bodyInterface: PJPH_BodyInterface; bodyId: TJPH_BodyID; torque: PJPH_Vec3); cdecl; external libjoltc;
procedure JPH_BodyInterface_AddForceAndTorque(bodyInterface: PJPH_BodyInterface; bodyId: TJPH_BodyID; force: PJPH_Vec3; torque: PJPH_Vec3); cdecl; external libjoltc;
procedure JPH_BodyInterface_AddImpulse(bodyInterface: PJPH_BodyInterface; bodyId: TJPH_BodyID; impulse: PJPH_Vec3); cdecl; external libjoltc;
procedure JPH_BodyInterface_AddImpulse2(bodyInterface: PJPH_BodyInterface; bodyId: TJPH_BodyID; impulse: PJPH_Vec3; point: PJPH_RVec3); cdecl; external libjoltc;
procedure JPH_BodyInterface_AddAngularImpulse(bodyInterface: PJPH_BodyInterface; bodyId: TJPH_BodyID; angularImpulse: PJPH_Vec3); cdecl; external libjoltc;
procedure JPH_BodyInterface_SetMotionQuality(bodyInterface: PJPH_BodyInterface; bodyId: TJPH_BodyID; quality: TJPH_MotionQuality); cdecl; external libjoltc;
function JPH_BodyInterface_GetMotionQuality(bodyInterface: PJPH_BodyInterface; bodyId: TJPH_BodyID): TJPH_MotionQuality; cdecl; external libjoltc;
procedure JPH_BodyInterface_GetInverseInertia(bodyInterface: PJPH_BodyInterface; bodyId: TJPH_BodyID; result: PJPH_Mat4); cdecl; external libjoltc;
procedure JPH_BodyInterface_SetGravityFactor(bodyInterface: PJPH_BodyInterface; bodyId: TJPH_BodyID; value: single); cdecl; external libjoltc;
function JPH_BodyInterface_GetGravityFactor(bodyInterface: PJPH_BodyInterface; bodyId: TJPH_BodyID): single; cdecl; external libjoltc;
procedure JPH_BodyInterface_SetUseManifoldReduction(bodyInterface: PJPH_BodyInterface; bodyId: TJPH_BodyID; value: boolean); cdecl; external libjoltc;
function JPH_BodyInterface_GetUseManifoldReduction(bodyInterface: PJPH_BodyInterface; bodyId: TJPH_BodyID): boolean; cdecl; external libjoltc;
procedure JPH_BodyInterface_SetUserData(bodyInterface: PJPH_BodyInterface; bodyId: TJPH_BodyID; inUserData: Tuint64_t); cdecl; external libjoltc;
function JPH_BodyInterface_GetUserData(bodyInterface: PJPH_BodyInterface; bodyId: TJPH_BodyID): Tuint64_t; cdecl; external libjoltc;
procedure JPH_BodyInterface_SetIsSensor(bodyInterface: PJPH_BodyInterface; bodyId: TJPH_BodyID; value: boolean); cdecl; external libjoltc;
function JPH_BodyInterface_IsSensor(bodyInterface: PJPH_BodyInterface; bodyId: TJPH_BodyID): boolean; cdecl; external libjoltc;
function JPH_BodyInterface_GetMaterial(bodyInterface: PJPH_BodyInterface; bodyId: TJPH_BodyID; subShapeID: TJPH_SubShapeID): PJPH_PhysicsMaterial; cdecl; external libjoltc;
procedure JPH_BodyInterface_InvalidateContactCache(bodyInterface: PJPH_BodyInterface; bodyId: TJPH_BodyID); cdecl; external libjoltc;

procedure JPH_BodyLockInterface_LockRead(lockInterface: PJPH_BodyLockInterface; bodyID: TJPH_BodyID; outLock: PJPH_BodyLockRead); cdecl; external libjoltc;
procedure JPH_BodyLockInterface_UnlockRead(lockInterface: PJPH_BodyLockInterface; ioLock: PJPH_BodyLockRead); cdecl; external libjoltc;
procedure JPH_BodyLockInterface_LockWrite(lockInterface: PJPH_BodyLockInterface; bodyID: TJPH_BodyID; outLock: PJPH_BodyLockWrite); cdecl; external libjoltc;
procedure JPH_BodyLockInterface_UnlockWrite(lockInterface: PJPH_BodyLockInterface; ioLock: PJPH_BodyLockWrite); cdecl; external libjoltc;
function JPH_BodyLockInterface_LockMultiRead(lockInterface: PJPH_BodyLockInterface; bodyIDs: PJPH_BodyID; count: Tuint32_t): PJPH_BodyLockMultiRead; cdecl; external libjoltc;
procedure JPH_BodyLockMultiRead_Destroy(ioLock: PJPH_BodyLockMultiRead); cdecl; external libjoltc;
function JPH_BodyLockMultiRead_GetBody(ioLock: PJPH_BodyLockMultiRead; bodyIndex: Tuint32_t): PJPH_Body; cdecl; external libjoltc;
function JPH_BodyLockInterface_LockMultiWrite(lockInterface: PJPH_BodyLockInterface; bodyIDs: PJPH_BodyID; count: Tuint32_t): PJPH_BodyLockMultiWrite; cdecl; external libjoltc;
procedure JPH_BodyLockMultiWrite_Destroy(ioLock: PJPH_BodyLockMultiWrite); cdecl; external libjoltc;
function JPH_BodyLockMultiWrite_GetBody(ioLock: PJPH_BodyLockMultiWrite; bodyIndex: Tuint32_t): PJPH_Body; cdecl; external libjoltc;

function JPH_MotionProperties_GetAllowedDOFs(properties: PJPH_MotionProperties): TJPH_AllowedDOFs; cdecl; external libjoltc;
procedure JPH_MotionProperties_SetLinearDamping(properties: PJPH_MotionProperties; damping: single); cdecl; external libjoltc;
function JPH_MotionProperties_GetLinearDamping(properties: PJPH_MotionProperties): single; cdecl; external libjoltc;
procedure JPH_MotionProperties_SetAngularDamping(properties: PJPH_MotionProperties; damping: single); cdecl; external libjoltc;
function JPH_MotionProperties_GetAngularDamping(properties: PJPH_MotionProperties): single; cdecl; external libjoltc;
procedure JPH_MotionProperties_SetMassProperties(properties: PJPH_MotionProperties; allowedDOFs: TJPH_AllowedDOFs; massProperties: PJPH_MassProperties); cdecl; external libjoltc;
function JPH_MotionProperties_GetInverseMassUnchecked(properties: PJPH_MotionProperties): single; cdecl; external libjoltc;
procedure JPH_MotionProperties_SetInverseMass(properties: PJPH_MotionProperties; inverseMass: single); cdecl; external libjoltc;
procedure JPH_MotionProperties_GetInverseInertiaDiagonal(properties: PJPH_MotionProperties; result: PJPH_Vec3); cdecl; external libjoltc;
procedure JPH_MotionProperties_GetInertiaRotation(properties: PJPH_MotionProperties; result: PJPH_Quat); cdecl; external libjoltc;
procedure JPH_MotionProperties_SetInverseInertia(properties: PJPH_MotionProperties; diagonal: PJPH_Vec3; rot: PJPH_Quat); cdecl; external libjoltc;
procedure JPH_MotionProperties_ScaleToMass(properties: PJPH_MotionProperties; mass: single); cdecl; external libjoltc;

procedure JPH_RayCast_GetPointOnRay(origin: PJPH_Vec3; direction: PJPH_Vec3; fraction: single; result: PJPH_Vec3); cdecl; external libjoltc;
procedure JPH_RRayCast_GetPointOnRay(origin: PJPH_RVec3; direction: PJPH_Vec3; fraction: single; result: PJPH_RVec3); cdecl; external libjoltc;

procedure JPH_MassProperties_DecomposePrincipalMomentsOfInertia(properties: PJPH_MassProperties; rotation: PJPH_Mat4; diagonal: PJPH_Vec3); cdecl; external libjoltc;
procedure JPH_MassProperties_ScaleToMass(properties: PJPH_MassProperties; mass: single); cdecl; external libjoltc;
procedure JPH_MassProperties_GetEquivalentSolidBoxSize(mass: single; inertiaDiagonal: PJPH_Vec3; result: PJPH_Vec3); cdecl; external libjoltc;

procedure JPH_CollideShapeSettings_Init(settings: PJPH_CollideShapeSettings); cdecl; external libjoltc;

procedure JPH_ShapeCastSettings_Init(settings: PJPH_ShapeCastSettings); cdecl; external libjoltc;

function JPH_BroadPhaseQuery_CastRay(query: PJPH_BroadPhaseQuery; origin: PJPH_Vec3; direction: PJPH_Vec3; callback: TJPH_RayCastBodyCollectorCallback; userData: pointer;
  broadPhaseLayerFilter: PJPH_BroadPhaseLayerFilter; objectLayerFilter: PJPH_ObjectLayerFilter): boolean; cdecl; external libjoltc;
function JPH_BroadPhaseQuery_CastRay2(query: PJPH_BroadPhaseQuery; origin: PJPH_Vec3; direction: PJPH_Vec3; collectorType: TJPH_CollisionCollectorType; callback: TJPH_RayCastBodyResultCallback;
  userData: pointer; broadPhaseLayerFilter: PJPH_BroadPhaseLayerFilter; objectLayerFilter: PJPH_ObjectLayerFilter): boolean; cdecl; external libjoltc;
function JPH_BroadPhaseQuery_CollideAABox(query: PJPH_BroadPhaseQuery; box: PJPH_AABox; callback: TJPH_CollideShapeBodyCollectorCallback; userData: pointer; broadPhaseLayerFilter: PJPH_BroadPhaseLayerFilter;
  objectLayerFilter: PJPH_ObjectLayerFilter): boolean; cdecl; external libjoltc;
function JPH_BroadPhaseQuery_CollideSphere(query: PJPH_BroadPhaseQuery; center: PJPH_Vec3; radius: single; callback: TJPH_CollideShapeBodyCollectorCallback; userData: pointer;
  broadPhaseLayerFilter: PJPH_BroadPhaseLayerFilter; objectLayerFilter: PJPH_ObjectLayerFilter): boolean; cdecl; external libjoltc;
function JPH_BroadPhaseQuery_CollidePoint(query: PJPH_BroadPhaseQuery; point: PJPH_Vec3; callback: TJPH_CollideShapeBodyCollectorCallback; userData: pointer; broadPhaseLayerFilter: PJPH_BroadPhaseLayerFilter;
  objectLayerFilter: PJPH_ObjectLayerFilter): boolean; cdecl; external libjoltc;

function JPH_NarrowPhaseQuery_CastRay(query: PJPH_NarrowPhaseQuery; origin: PJPH_RVec3; direction: PJPH_Vec3; hit: PJPH_RayCastResult; broadPhaseLayerFilter: PJPH_BroadPhaseLayerFilter;
  objectLayerFilter: PJPH_ObjectLayerFilter; bodyFilter: PJPH_BodyFilter): boolean; cdecl; external libjoltc;
function JPH_NarrowPhaseQuery_CastRay2(query: PJPH_NarrowPhaseQuery; origin: PJPH_RVec3; direction: PJPH_Vec3; rayCastSettings: PJPH_RayCastSettings; callback: TJPH_CastRayCollectorCallback;
  userData: pointer; broadPhaseLayerFilter: PJPH_BroadPhaseLayerFilter; objectLayerFilter: PJPH_ObjectLayerFilter; bodyFilter: PJPH_BodyFilter; shapeFilter: PJPH_ShapeFilter): boolean; cdecl; external libjoltc;
function JPH_NarrowPhaseQuery_CastRay3(query: PJPH_NarrowPhaseQuery; origin: PJPH_RVec3; direction: PJPH_Vec3; rayCastSettings: PJPH_RayCastSettings; collectorType: TJPH_CollisionCollectorType;
  callback: TJPH_CastRayResultCallback; userData: pointer; broadPhaseLayerFilter: PJPH_BroadPhaseLayerFilter; objectLayerFilter: PJPH_ObjectLayerFilter; bodyFilter: PJPH_BodyFilter;
  shapeFilter: PJPH_ShapeFilter): boolean; cdecl; external libjoltc;
function JPH_NarrowPhaseQuery_CollidePoint(query: PJPH_NarrowPhaseQuery; point: PJPH_RVec3; callback: TJPH_CollidePointCollectorCallback; userData: pointer; broadPhaseLayerFilter: PJPH_BroadPhaseLayerFilter;
  objectLayerFilter: PJPH_ObjectLayerFilter; bodyFilter: PJPH_BodyFilter; shapeFilter: PJPH_ShapeFilter): boolean; cdecl; external libjoltc;
function JPH_NarrowPhaseQuery_CollidePoint2(query: PJPH_NarrowPhaseQuery; point: PJPH_RVec3; collectorType: TJPH_CollisionCollectorType; callback: TJPH_CollidePointResultCallback; userData: pointer;
  broadPhaseLayerFilter: PJPH_BroadPhaseLayerFilter; objectLayerFilter: PJPH_ObjectLayerFilter; bodyFilter: PJPH_BodyFilter; shapeFilter: PJPH_ShapeFilter): boolean; cdecl; external libjoltc;
function JPH_NarrowPhaseQuery_CollideShape(query: PJPH_NarrowPhaseQuery; shape: PJPH_Shape; scale: PJPH_Vec3; centerOfMassTransform: PJPH_RMat4; settings: PJPH_CollideShapeSettings;
  baseOffset: PJPH_RVec3; callback: TJPH_CollideShapeCollectorCallback; userData: pointer; broadPhaseLayerFilter: PJPH_BroadPhaseLayerFilter; objectLayerFilter: PJPH_ObjectLayerFilter;
  bodyFilter: PJPH_BodyFilter; shapeFilter: PJPH_ShapeFilter): boolean; cdecl; external libjoltc;
function JPH_NarrowPhaseQuery_CollideShape2(query: PJPH_NarrowPhaseQuery; shape: PJPH_Shape; scale: PJPH_Vec3; centerOfMassTransform: PJPH_RMat4; settings: PJPH_CollideShapeSettings;
  baseOffset: PJPH_RVec3; collectorType: TJPH_CollisionCollectorType; callback: TJPH_CollideShapeResultCallback; userData: pointer; broadPhaseLayerFilter: PJPH_BroadPhaseLayerFilter;
  objectLayerFilter: PJPH_ObjectLayerFilter; bodyFilter: PJPH_BodyFilter; shapeFilter: PJPH_ShapeFilter): boolean; cdecl; external libjoltc;
function JPH_NarrowPhaseQuery_CastShape(query: PJPH_NarrowPhaseQuery; shape: PJPH_Shape; worldTransform: PJPH_RMat4; direction: PJPH_Vec3; settings: PJPH_ShapeCastSettings;
  baseOffset: PJPH_RVec3; callback: TJPH_CastShapeCollectorCallback; userData: pointer; broadPhaseLayerFilter: PJPH_BroadPhaseLayerFilter; objectLayerFilter: PJPH_ObjectLayerFilter;
  bodyFilter: PJPH_BodyFilter; shapeFilter: PJPH_ShapeFilter): boolean; cdecl; external libjoltc;
function JPH_NarrowPhaseQuery_CastShape2(query: PJPH_NarrowPhaseQuery; shape: PJPH_Shape; worldTransform: PJPH_RMat4; direction: PJPH_Vec3; settings: PJPH_ShapeCastSettings;
  baseOffset: PJPH_RVec3; collectorType: TJPH_CollisionCollectorType; callback: TJPH_CastShapeResultCallback; userData: pointer; broadPhaseLayerFilter: PJPH_BroadPhaseLayerFilter;
  objectLayerFilter: PJPH_ObjectLayerFilter; bodyFilter: PJPH_BodyFilter; shapeFilter: PJPH_ShapeFilter): boolean; cdecl; external libjoltc;

function JPH_Body_GetID(body: PJPH_Body): TJPH_BodyID; cdecl; external libjoltc;
function JPH_Body_GetBodyType(body: PJPH_Body): TJPH_BodyType; cdecl; external libjoltc;
function JPH_Body_IsRigidBody(body: PJPH_Body): boolean; cdecl; external libjoltc;
function JPH_Body_IsSoftBody(body: PJPH_Body): boolean; cdecl; external libjoltc;
function JPH_Body_IsActive(body: PJPH_Body): boolean; cdecl; external libjoltc;
function JPH_Body_IsStatic(body: PJPH_Body): boolean; cdecl; external libjoltc;
function JPH_Body_IsKinematic(body: PJPH_Body): boolean; cdecl; external libjoltc;
function JPH_Body_IsDynamic(body: PJPH_Body): boolean; cdecl; external libjoltc;
function JPH_Body_CanBeKinematicOrDynamic(body: PJPH_Body): boolean; cdecl; external libjoltc;
procedure JPH_Body_SetIsSensor(body: PJPH_Body; value: boolean); cdecl; external libjoltc;
function JPH_Body_IsSensor(body: PJPH_Body): boolean; cdecl; external libjoltc;
procedure JPH_Body_SetCollideKinematicVsNonDynamic(body: PJPH_Body; value: boolean); cdecl; external libjoltc;
function JPH_Body_GetCollideKinematicVsNonDynamic(body: PJPH_Body): boolean; cdecl; external libjoltc;
procedure JPH_Body_SetUseManifoldReduction(body: PJPH_Body; value: boolean); cdecl; external libjoltc;
function JPH_Body_GetUseManifoldReduction(body: PJPH_Body): boolean; cdecl; external libjoltc;
function JPH_Body_GetUseManifoldReductionWithBody(body: PJPH_Body; other: PJPH_Body): boolean; cdecl; external libjoltc;
procedure JPH_Body_SetApplyGyroscopicForce(body: PJPH_Body; value: boolean); cdecl; external libjoltc;
function JPH_Body_GetApplyGyroscopicForce(body: PJPH_Body): boolean; cdecl; external libjoltc;
procedure JPH_Body_SetEnhancedInternalEdgeRemoval(body: PJPH_Body; value: boolean); cdecl; external libjoltc;
function JPH_Body_GetEnhancedInternalEdgeRemoval(body: PJPH_Body): boolean; cdecl; external libjoltc;
function JPH_Body_GetEnhancedInternalEdgeRemovalWithBody(body: PJPH_Body; other: PJPH_Body): boolean; cdecl; external libjoltc;
function JPH_Body_GetMotionType(body: PJPH_Body): TJPH_MotionType; cdecl; external libjoltc;
procedure JPH_Body_SetMotionType(body: PJPH_Body; motionType: TJPH_MotionType); cdecl; external libjoltc;
function JPH_Body_GetBroadPhaseLayer(body: PJPH_Body): TJPH_BroadPhaseLayer; cdecl; external libjoltc;
function JPH_Body_GetObjectLayer(body: PJPH_Body): TJPH_ObjectLayer; cdecl; external libjoltc;
procedure JPH_Body_GetCollisionGroup(body: PJPH_Body; result: PJPH_CollisionGroup); cdecl; external libjoltc;
procedure JPH_Body_SetCollisionGroup(body: PJPH_Body; value: PJPH_CollisionGroup); cdecl; external libjoltc;
function JPH_Body_GetAllowSleeping(body: PJPH_Body): boolean; cdecl; external libjoltc;
procedure JPH_Body_SetAllowSleeping(body: PJPH_Body; allowSleeping: boolean); cdecl; external libjoltc;
procedure JPH_Body_ResetSleepTimer(body: PJPH_Body); cdecl; external libjoltc;
function JPH_Body_GetFriction(body: PJPH_Body): single; cdecl; external libjoltc;
procedure JPH_Body_SetFriction(body: PJPH_Body; friction: single); cdecl; external libjoltc;
function JPH_Body_GetRestitution(body: PJPH_Body): single; cdecl; external libjoltc;
procedure JPH_Body_SetRestitution(body: PJPH_Body; restitution: single); cdecl; external libjoltc;
procedure JPH_Body_GetLinearVelocity(body: PJPH_Body; velocity: PJPH_Vec3); cdecl; external libjoltc;
procedure JPH_Body_SetLinearVelocity(body: PJPH_Body; velocity: PJPH_Vec3); cdecl; external libjoltc;
procedure JPH_Body_SetLinearVelocityClamped(body: PJPH_Body; velocity: PJPH_Vec3); cdecl; external libjoltc;
procedure JPH_Body_GetAngularVelocity(body: PJPH_Body; velocity: PJPH_Vec3); cdecl; external libjoltc;
procedure JPH_Body_SetAngularVelocity(body: PJPH_Body; velocity: PJPH_Vec3); cdecl; external libjoltc;
procedure JPH_Body_SetAngularVelocityClamped(body: PJPH_Body; velocity: PJPH_Vec3); cdecl; external libjoltc;
procedure JPH_Body_GetPointVelocityCOM(body: PJPH_Body; pointRelativeToCOM: PJPH_Vec3; velocity: PJPH_Vec3); cdecl; external libjoltc;
procedure JPH_Body_GetPointVelocity(body: PJPH_Body; point: PJPH_RVec3; velocity: PJPH_Vec3); cdecl; external libjoltc;
procedure JPH_Body_AddForce(body: PJPH_Body; force: PJPH_Vec3); cdecl; external libjoltc;
procedure JPH_Body_AddForceAtPosition(body: PJPH_Body; force: PJPH_Vec3; position: PJPH_RVec3); cdecl; external libjoltc;
procedure JPH_Body_AddTorque(body: PJPH_Body; force: PJPH_Vec3); cdecl; external libjoltc;
procedure JPH_Body_GetAccumulatedForce(body: PJPH_Body; force: PJPH_Vec3); cdecl; external libjoltc;
procedure JPH_Body_GetAccumulatedTorque(body: PJPH_Body; force: PJPH_Vec3); cdecl; external libjoltc;
procedure JPH_Body_ResetForce(body: PJPH_Body); cdecl; external libjoltc;
procedure JPH_Body_ResetTorque(body: PJPH_Body); cdecl; external libjoltc;
procedure JPH_Body_ResetMotion(body: PJPH_Body); cdecl; external libjoltc;
procedure JPH_Body_GetInverseInertia(body: PJPH_Body; result: PJPH_Mat4); cdecl; external libjoltc;
procedure JPH_Body_AddImpulse(body: PJPH_Body; impulse: PJPH_Vec3); cdecl; external libjoltc;
procedure JPH_Body_AddImpulseAtPosition(body: PJPH_Body; impulse: PJPH_Vec3; position: PJPH_RVec3); cdecl; external libjoltc;
procedure JPH_Body_AddAngularImpulse(body: PJPH_Body; angularImpulse: PJPH_Vec3); cdecl; external libjoltc;
procedure JPH_Body_MoveKinematic(body: PJPH_Body; targetPosition: PJPH_RVec3; targetRotation: PJPH_Quat; deltaTime: single); cdecl; external libjoltc;
function JPH_Body_ApplyBuoyancyImpulse(body: PJPH_Body; surfacePosition: PJPH_RVec3; surfaceNormal: PJPH_Vec3; buoyancy: single; linearDrag: single;
  angularDrag: single; fluidVelocity: PJPH_Vec3; gravity: PJPH_Vec3; deltaTime: single): boolean; cdecl; external libjoltc;
function JPH_Body_IsInBroadPhase(body: PJPH_Body): boolean; cdecl; external libjoltc;
function JPH_Body_IsCollisionCacheInvalid(body: PJPH_Body): boolean; cdecl; external libjoltc;
function JPH_Body_GetShape(body: PJPH_Body): PJPH_Shape; cdecl; external libjoltc;
procedure JPH_Body_GetPosition(body: PJPH_Body; result: PJPH_RVec3); cdecl; external libjoltc;
procedure JPH_Body_GetRotation(body: PJPH_Body; result: PJPH_Quat); cdecl; external libjoltc;
procedure JPH_Body_GetWorldTransform(body: PJPH_Body; result: PJPH_RMat4); cdecl; external libjoltc;
procedure JPH_Body_GetCenterOfMassPosition(body: PJPH_Body; result: PJPH_RVec3); cdecl; external libjoltc;
procedure JPH_Body_GetCenterOfMassTransform(body: PJPH_Body; result: PJPH_RMat4); cdecl; external libjoltc;
procedure JPH_Body_GetInverseCenterOfMassTransform(body: PJPH_Body; result: PJPH_RMat4); cdecl; external libjoltc;
procedure JPH_Body_GetWorldSpaceBounds(body: PJPH_Body; result: PJPH_AABox); cdecl; external libjoltc;
procedure JPH_Body_GetWorldSpaceSurfaceNormal(body: PJPH_Body; subShapeID: TJPH_SubShapeID; position: PJPH_RVec3; normal: PJPH_Vec3); cdecl; external libjoltc;
function JPH_Body_GetMotionProperties(body: PJPH_Body): PJPH_MotionProperties; cdecl; external libjoltc;
function JPH_Body_GetMotionPropertiesUnchecked(body: PJPH_Body): PJPH_MotionProperties; cdecl; external libjoltc;
procedure JPH_Body_SetUserData(body: PJPH_Body; userData: Tuint64_t); cdecl; external libjoltc;
function JPH_Body_GetUserData(body: PJPH_Body): Tuint64_t; cdecl; external libjoltc;
function JPH_Body_GetFixedToWorldBody: PJPH_Body; cdecl; external libjoltc;
function JPH_Body_GetSoftBodyVertexCount(body: PJPH_Body): Tuint32_t; cdecl; external libjoltc;
procedure JPH_Body_GetSoftBodyVertexPosition(body: PJPH_Body; index: Tuint32_t; outPos: PJPH_Vec3); cdecl; external libjoltc;
procedure JPH_Body_GetSoftBodyVertexPositions(body: PJPH_Body; outPositions: PJPH_Vec3; capacity: Tuint32_t; outCount: Puint32_t); cdecl; external libjoltc;

type
  PJPH_BroadPhaseLayerFilter_Procs = ^TJPH_BroadPhaseLayerFilter_Procs;
  TJPH_BroadPhaseLayerFilter_Procs = record
    ShouldCollide: function(userData: pointer; layer: TJPH_BroadPhaseLayer): boolean; cdecl;
  end;

procedure JPH_BroadPhaseLayerFilter_SetProcs(procs: PJPH_BroadPhaseLayerFilter_Procs); cdecl; external libjoltc;
function JPH_BroadPhaseLayerFilter_Create(userData: pointer): PJPH_BroadPhaseLayerFilter; cdecl; external libjoltc;
procedure JPH_BroadPhaseLayerFilter_Destroy(filter: PJPH_BroadPhaseLayerFilter); cdecl; external libjoltc;

type
  PJPH_ObjectLayerFilter_Procs = ^TJPH_ObjectLayerFilter_Procs;
  TJPH_ObjectLayerFilter_Procs = record
    ShouldCollide: function(userData: pointer; layer: TJPH_ObjectLayer): boolean; cdecl;
  end;

procedure JPH_ObjectLayerFilter_SetProcs(procs: PJPH_ObjectLayerFilter_Procs); cdecl; external libjoltc;
function JPH_ObjectLayerFilter_Create(userData: pointer): PJPH_ObjectLayerFilter; cdecl; external libjoltc;
procedure JPH_ObjectLayerFilter_Destroy(filter: PJPH_ObjectLayerFilter); cdecl; external libjoltc;

type
  PJPH_BodyFilter_Procs = ^TJPH_BodyFilter_Procs;
  TJPH_BodyFilter_Procs = record
    ShouldCollide: function(userData: pointer; bodyID: TJPH_BodyID): boolean; cdecl;
    ShouldCollideLocked: function(userData: pointer; bodyID: PJPH_Body): boolean; cdecl;
  end;

procedure JPH_BodyFilter_SetProcs(procs: PJPH_BodyFilter_Procs); cdecl; external libjoltc;
function JPH_BodyFilter_Create(userData: pointer): PJPH_BodyFilter; cdecl; external libjoltc;
procedure JPH_BodyFilter_Destroy(filter: PJPH_BodyFilter); cdecl; external libjoltc;

type
  PJPH_ShapeFilter_Procs = ^TJPH_ShapeFilter_Procs;
  TJPH_ShapeFilter_Procs = record
    ShouldCollide: function(userData: pointer; shape2: PJPH_Shape; subShapeIDOfShape2: PJPH_SubShapeID): boolean; cdecl;
    ShouldCollide2: function(userData: pointer; shape1: PJPH_Shape; subShapeIDOfShape1: PJPH_SubShapeID; shape2: PJPH_Shape; subShapeIDOfShape2: PJPH_SubShapeID): boolean; cdecl;
  end;

procedure JPH_ShapeFilter_SetProcs(procs: PJPH_ShapeFilter_Procs); cdecl; external libjoltc;
function JPH_ShapeFilter_Create(userData: pointer): PJPH_ShapeFilter; cdecl; external libjoltc;
procedure JPH_ShapeFilter_Destroy(filter: PJPH_ShapeFilter); cdecl; external libjoltc;
function JPH_ShapeFilter_GetBodyID2(filter: PJPH_ShapeFilter): TJPH_BodyID; cdecl; external libjoltc;
procedure JPH_ShapeFilter_SetBodyID2(filter: PJPH_ShapeFilter; id: TJPH_BodyID); cdecl; external libjoltc;

type
  PJPH_SimShapeFilter_Procs = ^TJPH_SimShapeFilter_Procs;
  TJPH_SimShapeFilter_Procs = record
    ShouldCollide: function(userData: pointer; body1: PJPH_Body; shape1: PJPH_Shape; subShapeIDOfShape1: PJPH_SubShapeID; body2: PJPH_Body;
      shape2: PJPH_Shape; subShapeIDOfShape2: PJPH_SubShapeID): boolean; cdecl;
  end;

procedure JPH_SimShapeFilter_SetProcs(procs: PJPH_SimShapeFilter_Procs); cdecl; external libjoltc;
function JPH_SimShapeFilter_Create(userData: pointer): PJPH_SimShapeFilter; cdecl; external libjoltc;
procedure JPH_SimShapeFilter_Destroy(filter: PJPH_SimShapeFilter); cdecl; external libjoltc;

type
  PJPH_ContactListener_Procs = ^TJPH_ContactListener_Procs;
  TJPH_ContactListener_Procs = record
    OnContactValidate: function(userData: pointer; body1: PJPH_Body; body2: PJPH_Body; baseOffset: PJPH_RVec3; collisionResult: PJPH_CollideShapeResult): TJPH_ValidateResult; cdecl;
    OnContactAdded: procedure(userData: pointer; body1: PJPH_Body; body2: PJPH_Body; manifold: PJPH_ContactManifold; settings: PJPH_ContactSettings); cdecl;
    OnContactPersisted: procedure(userData: pointer; body1: PJPH_Body; body2: PJPH_Body; manifold: PJPH_ContactManifold; settings: PJPH_ContactSettings); cdecl;
    OnContactRemoved: procedure(userData: pointer; subShapePair: PJPH_SubShapeIDPair); cdecl;
  end;

procedure JPH_ContactListener_SetProcs(procs: PJPH_ContactListener_Procs); cdecl; external libjoltc;
function JPH_ContactListener_Create(userData: pointer): PJPH_ContactListener; cdecl; external libjoltc;
procedure JPH_ContactListener_Destroy(listener: PJPH_ContactListener); cdecl; external libjoltc;

type
  PJPH_BodyActivationListener_Procs = ^TJPH_BodyActivationListener_Procs;
  TJPH_BodyActivationListener_Procs = record
    OnBodyActivated: procedure(userData: pointer; bodyID: TJPH_BodyID; bodyUserData: Tuint64_t); cdecl;
    OnBodyDeactivated: procedure(userData: pointer; bodyID: TJPH_BodyID; bodyUserData: Tuint64_t); cdecl;
  end;

procedure JPH_BodyActivationListener_SetProcs(procs: PJPH_BodyActivationListener_Procs); cdecl; external libjoltc;
function JPH_BodyActivationListener_Create(userData: pointer): PJPH_BodyActivationListener; cdecl; external libjoltc;
procedure JPH_BodyActivationListener_Destroy(listener: PJPH_BodyActivationListener); cdecl; external libjoltc;

type
  PJPH_BodyDrawFilter_Procs = ^TJPH_BodyDrawFilter_Procs;
  TJPH_BodyDrawFilter_Procs = record
    ShouldDraw: function(userData: pointer; body: PJPH_Body): boolean; cdecl;
  end;

procedure JPH_BodyDrawFilter_SetProcs(procs: PJPH_BodyDrawFilter_Procs); cdecl; external libjoltc;
function JPH_BodyDrawFilter_Create(userData: pointer): PJPH_BodyDrawFilter; cdecl; external libjoltc;
procedure JPH_BodyDrawFilter_Destroy(filter: PJPH_BodyDrawFilter); cdecl; external libjoltc;

procedure JPH_ContactManifold_GetWorldSpaceNormal(manifold: PJPH_ContactManifold; result: PJPH_Vec3); cdecl; external libjoltc;
function JPH_ContactManifold_GetPenetrationDepth(manifold: PJPH_ContactManifold): single; cdecl; external libjoltc;
function JPH_ContactManifold_GetSubShapeID1(manifold: PJPH_ContactManifold): TJPH_SubShapeID; cdecl; external libjoltc;
function JPH_ContactManifold_GetSubShapeID2(manifold: PJPH_ContactManifold): TJPH_SubShapeID; cdecl; external libjoltc;
function JPH_ContactManifold_GetPointCount(manifold: PJPH_ContactManifold): Tuint32_t; cdecl; external libjoltc;
procedure JPH_ContactManifold_GetWorldSpaceContactPointOn1(manifold: PJPH_ContactManifold; index: Tuint32_t; result: PJPH_RVec3); cdecl; external libjoltc;
procedure JPH_ContactManifold_GetWorldSpaceContactPointOn2(manifold: PJPH_ContactManifold; index: Tuint32_t; result: PJPH_RVec3); cdecl; external libjoltc;

procedure JPH_CharacterBase_Destroy(character: PJPH_CharacterBase); cdecl; external libjoltc;
function JPH_CharacterBase_GetCosMaxSlopeAngle(character: PJPH_CharacterBase): single; cdecl; external libjoltc;
procedure JPH_CharacterBase_SetMaxSlopeAngle(character: PJPH_CharacterBase; maxSlopeAngle: single); cdecl; external libjoltc;
procedure JPH_CharacterBase_GetUp(character: PJPH_CharacterBase; result: PJPH_Vec3); cdecl; external libjoltc;
procedure JPH_CharacterBase_SetUp(character: PJPH_CharacterBase; value: PJPH_Vec3); cdecl; external libjoltc;
function JPH_CharacterBase_IsSlopeTooSteep(character: PJPH_CharacterBase; value: PJPH_Vec3): boolean; cdecl; external libjoltc;
function JPH_CharacterBase_GetShape(character: PJPH_CharacterBase): PJPH_Shape; cdecl; external libjoltc;
function JPH_CharacterBase_GetGroundState(character: PJPH_CharacterBase): TJPH_GroundState; cdecl; external libjoltc;
function JPH_CharacterBase_IsSupported(character: PJPH_CharacterBase): boolean; cdecl; external libjoltc;
procedure JPH_CharacterBase_GetGroundPosition(character: PJPH_CharacterBase; position: PJPH_RVec3); cdecl; external libjoltc;
procedure JPH_CharacterBase_GetGroundNormal(character: PJPH_CharacterBase; normal: PJPH_Vec3); cdecl; external libjoltc;
procedure JPH_CharacterBase_GetGroundVelocity(character: PJPH_CharacterBase; velocity: PJPH_Vec3); cdecl; external libjoltc;
function JPH_CharacterBase_GetGroundMaterial(character: PJPH_CharacterBase): PJPH_PhysicsMaterial; cdecl; external libjoltc;
function JPH_CharacterBase_GetGroundBodyId(character: PJPH_CharacterBase): TJPH_BodyID; cdecl; external libjoltc;
function JPH_CharacterBase_GetGroundSubShapeId(character: PJPH_CharacterBase): TJPH_SubShapeID; cdecl; external libjoltc;
function JPH_CharacterBase_GetGroundUserData(character: PJPH_CharacterBase): Tuint64_t; cdecl; external libjoltc;

procedure JPH_CharacterSettings_Init(settings: PJPH_CharacterSettings); cdecl; external libjoltc;

function JPH_Character_Create(settings: PJPH_CharacterSettings; position: PJPH_RVec3; rotation: PJPH_Quat; userData: Tuint64_t; system: PJPH_PhysicsSystem): PJPH_Character; cdecl; external libjoltc;
procedure JPH_Character_AddToPhysicsSystem(character: PJPH_Character; activationMode: TJPH_Activation; lockBodies: boolean); cdecl; external libjoltc;
procedure JPH_Character_RemoveFromPhysicsSystem(character: PJPH_Character; lockBodies: boolean); cdecl; external libjoltc;
procedure JPH_Character_Activate(character: PJPH_Character; lockBodies: boolean); cdecl; external libjoltc;
procedure JPH_Character_PostSimulation(character: PJPH_Character; maxSeparationDistance: single; lockBodies: boolean); cdecl; external libjoltc;
procedure JPH_Character_SetLinearAndAngularVelocity(character: PJPH_Character; linearVelocity: PJPH_Vec3; angularVelocity: PJPH_Vec3; lockBodies: boolean); cdecl; external libjoltc;
procedure JPH_Character_GetLinearVelocity(character: PJPH_Character; result: PJPH_Vec3); cdecl; external libjoltc;
procedure JPH_Character_SetLinearVelocity(character: PJPH_Character; value: PJPH_Vec3; lockBodies: boolean); cdecl; external libjoltc;
procedure JPH_Character_AddLinearVelocity(character: PJPH_Character; value: PJPH_Vec3; lockBodies: boolean); cdecl; external libjoltc;
procedure JPH_Character_AddImpulse(character: PJPH_Character; value: PJPH_Vec3; lockBodies: boolean); cdecl; external libjoltc;
function JPH_Character_GetBodyID(character: PJPH_Character): TJPH_BodyID; cdecl; external libjoltc;
procedure JPH_Character_GetPositionAndRotation(character: PJPH_Character; position: PJPH_RVec3; rotation: PJPH_Quat; lockBodies: boolean); cdecl; external libjoltc;
procedure JPH_Character_SetPositionAndRotation(character: PJPH_Character; position: PJPH_RVec3; rotation: PJPH_Quat; activationMode: TJPH_Activation; lockBodies: boolean); cdecl; external libjoltc;
procedure JPH_Character_GetPosition(character: PJPH_Character; position: PJPH_RVec3; lockBodies: boolean); cdecl; external libjoltc;
procedure JPH_Character_SetPosition(character: PJPH_Character; position: PJPH_RVec3; activationMode: TJPH_Activation; lockBodies: boolean); cdecl; external libjoltc;
procedure JPH_Character_GetRotation(character: PJPH_Character; rotation: PJPH_Quat; lockBodies: boolean); cdecl; external libjoltc;
procedure JPH_Character_SetRotation(character: PJPH_Character; rotation: PJPH_Quat; activationMode: TJPH_Activation; lockBodies: boolean); cdecl; external libjoltc;
procedure JPH_Character_GetCenterOfMassPosition(character: PJPH_Character; result: PJPH_RVec3; lockBodies: boolean); cdecl; external libjoltc;
procedure JPH_Character_GetWorldTransform(character: PJPH_Character; result: PJPH_RMat4; lockBodies: boolean); cdecl; external libjoltc;
function JPH_Character_GetLayer(character: PJPH_Character): TJPH_ObjectLayer; cdecl; external libjoltc;
procedure JPH_Character_SetLayer(character: PJPH_Character; value: TJPH_ObjectLayer; lockBodies: boolean); cdecl; external libjoltc;
procedure JPH_Character_SetShape(character: PJPH_Character; shape: PJPH_Shape; maxPenetrationDepth: single; lockBodies: boolean); cdecl; external libjoltc;

procedure JPH_CharacterVirtualSettings_Init(settings: PJPH_CharacterVirtualSettings); cdecl; external libjoltc;

function JPH_CharacterVirtual_Create(settings: PJPH_CharacterVirtualSettings; position: PJPH_RVec3; rotation: PJPH_Quat; userData: Tuint64_t; system: PJPH_PhysicsSystem): PJPH_CharacterVirtual; cdecl; external libjoltc;
function JPH_CharacterVirtual_GetID(character: PJPH_CharacterVirtual): TJPH_CharacterID; cdecl; external libjoltc;
procedure JPH_CharacterVirtual_SetListener(character: PJPH_CharacterVirtual; listener: PJPH_CharacterContactListener); cdecl; external libjoltc;
procedure JPH_CharacterVirtual_SetCharacterVsCharacterCollision(character: PJPH_CharacterVirtual; characterVsCharacterCollision: PJPH_CharacterVsCharacterCollision); cdecl; external libjoltc;
procedure JPH_CharacterVirtual_GetLinearVelocity(character: PJPH_CharacterVirtual; velocity: PJPH_Vec3); cdecl; external libjoltc;
procedure JPH_CharacterVirtual_SetLinearVelocity(character: PJPH_CharacterVirtual; velocity: PJPH_Vec3); cdecl; external libjoltc;
procedure JPH_CharacterVirtual_GetPosition(character: PJPH_CharacterVirtual; position: PJPH_RVec3); cdecl; external libjoltc;
procedure JPH_CharacterVirtual_SetPosition(character: PJPH_CharacterVirtual; position: PJPH_RVec3); cdecl; external libjoltc;
procedure JPH_CharacterVirtual_GetRotation(character: PJPH_CharacterVirtual; rotation: PJPH_Quat); cdecl; external libjoltc;
procedure JPH_CharacterVirtual_SetRotation(character: PJPH_CharacterVirtual; rotation: PJPH_Quat); cdecl; external libjoltc;
procedure JPH_CharacterVirtual_GetWorldTransform(character: PJPH_CharacterVirtual; result: PJPH_RMat4); cdecl; external libjoltc;
procedure JPH_CharacterVirtual_GetCenterOfMassTransform(character: PJPH_CharacterVirtual; result: PJPH_RMat4); cdecl; external libjoltc;
function JPH_CharacterVirtual_GetMass(character: PJPH_CharacterVirtual): single; cdecl; external libjoltc;
procedure JPH_CharacterVirtual_SetMass(character: PJPH_CharacterVirtual; value: single); cdecl; external libjoltc;
function JPH_CharacterVirtual_GetMaxStrength(character: PJPH_CharacterVirtual): single; cdecl; external libjoltc;
procedure JPH_CharacterVirtual_SetMaxStrength(character: PJPH_CharacterVirtual; value: single); cdecl; external libjoltc;
function JPH_CharacterVirtual_GetPenetrationRecoverySpeed(character: PJPH_CharacterVirtual): single; cdecl; external libjoltc;
procedure JPH_CharacterVirtual_SetPenetrationRecoverySpeed(character: PJPH_CharacterVirtual; value: single); cdecl; external libjoltc;
function JPH_CharacterVirtual_GetEnhancedInternalEdgeRemoval(character: PJPH_CharacterVirtual): boolean; cdecl; external libjoltc;
procedure JPH_CharacterVirtual_SetEnhancedInternalEdgeRemoval(character: PJPH_CharacterVirtual; value: boolean); cdecl; external libjoltc;
function JPH_CharacterVirtual_GetCharacterPadding(character: PJPH_CharacterVirtual): single; cdecl; external libjoltc;
function JPH_CharacterVirtual_GetMaxNumHits(character: PJPH_CharacterVirtual): Tuint32_t; cdecl; external libjoltc;
procedure JPH_CharacterVirtual_SetMaxNumHits(character: PJPH_CharacterVirtual; value: Tuint32_t); cdecl; external libjoltc;
function JPH_CharacterVirtual_GetHitReductionCosMaxAngle(character: PJPH_CharacterVirtual): single; cdecl; external libjoltc;
procedure JPH_CharacterVirtual_SetHitReductionCosMaxAngle(character: PJPH_CharacterVirtual; value: single); cdecl; external libjoltc;
function JPH_CharacterVirtual_GetMaxHitsExceeded(character: PJPH_CharacterVirtual): boolean; cdecl; external libjoltc;
procedure JPH_CharacterVirtual_GetShapeOffset(character: PJPH_CharacterVirtual; result: PJPH_Vec3); cdecl; external libjoltc;
procedure JPH_CharacterVirtual_SetShapeOffset(character: PJPH_CharacterVirtual; value: PJPH_Vec3); cdecl; external libjoltc;
function JPH_CharacterVirtual_GetUserData(character: PJPH_CharacterVirtual): Tuint64_t; cdecl; external libjoltc;
procedure JPH_CharacterVirtual_SetUserData(character: PJPH_CharacterVirtual; value: Tuint64_t); cdecl; external libjoltc;
function JPH_CharacterVirtual_GetInnerBodyID(character: PJPH_CharacterVirtual): TJPH_BodyID; cdecl; external libjoltc;
procedure JPH_CharacterVirtual_CancelVelocityTowardsSteepSlopes(character: PJPH_CharacterVirtual; desiredVelocity: PJPH_Vec3; velocity: PJPH_Vec3); cdecl; external libjoltc;
procedure JPH_CharacterVirtual_StartTrackingContactChanges(character: PJPH_CharacterVirtual); cdecl; external libjoltc;
procedure JPH_CharacterVirtual_FinishTrackingContactChanges(character: PJPH_CharacterVirtual); cdecl; external libjoltc;
procedure JPH_CharacterVirtual_Update(character: PJPH_CharacterVirtual; deltaTime: single; layer: TJPH_ObjectLayer; system: PJPH_PhysicsSystem; bodyFilter: PJPH_BodyFilter;
  shapeFilter: PJPH_ShapeFilter; tempAllocator: PJPH_TempAllocator); cdecl; external libjoltc;
procedure JPH_CharacterVirtual_ExtendedUpdate(character: PJPH_CharacterVirtual; deltaTime: single; settings: PJPH_ExtendedUpdateSettings; layer: TJPH_ObjectLayer; system: PJPH_PhysicsSystem;
  bodyFilter: PJPH_BodyFilter; shapeFilter: PJPH_ShapeFilter; tempAllocator: PJPH_TempAllocator); cdecl; external libjoltc;
procedure JPH_CharacterVirtual_RefreshContacts(character: PJPH_CharacterVirtual; layer: TJPH_ObjectLayer; system: PJPH_PhysicsSystem; bodyFilter: PJPH_BodyFilter; shapeFilter: PJPH_ShapeFilter;
  tempAllocator: PJPH_TempAllocator); cdecl; external libjoltc;
function JPH_CharacterVirtual_CanWalkStairs(character: PJPH_CharacterVirtual; linearVelocity: PJPH_Vec3): boolean; cdecl; external libjoltc;
function JPH_CharacterVirtual_WalkStairs(character: PJPH_CharacterVirtual; deltaTime: single; stepUp: PJPH_Vec3; stepForward: PJPH_Vec3; stepForwardTest: PJPH_Vec3;
  stepDownExtra: PJPH_Vec3; layer: TJPH_ObjectLayer; system: PJPH_PhysicsSystem; bodyFilter: PJPH_BodyFilter; shapeFilter: PJPH_ShapeFilter;
  tempAllocator: PJPH_TempAllocator): boolean; cdecl; external libjoltc;
function JPH_CharacterVirtual_StickToFloor(character: PJPH_CharacterVirtual; stepDown: PJPH_Vec3; layer: TJPH_ObjectLayer; system: PJPH_PhysicsSystem; bodyFilter: PJPH_BodyFilter;
  shapeFilter: PJPH_ShapeFilter; tempAllocator: PJPH_TempAllocator): boolean; cdecl; external libjoltc;
procedure JPH_CharacterVirtual_UpdateGroundVelocity(character: PJPH_CharacterVirtual); cdecl; external libjoltc;
function JPH_CharacterVirtual_SetShape(character: PJPH_CharacterVirtual; shape: PJPH_Shape; maxPenetrationDepth: single; layer: TJPH_ObjectLayer; system: PJPH_PhysicsSystem;
  bodyFilter: PJPH_BodyFilter; shapeFilter: PJPH_ShapeFilter; tempAllocator: PJPH_TempAllocator): boolean; cdecl; external libjoltc;
procedure JPH_CharacterVirtual_SetInnerBodyShape(character: PJPH_CharacterVirtual; shape: PJPH_Shape); cdecl; external libjoltc;
function JPH_CharacterVirtual_GetNumActiveContacts(character: PJPH_CharacterVirtual): Tuint32_t; cdecl; external libjoltc;
procedure JPH_CharacterVirtual_GetActiveContact(character: PJPH_CharacterVirtual; index: Tuint32_t; result: PJPH_CharacterContact); cdecl; external libjoltc;
function JPH_CharacterVirtual_HasCollidedWithBody(character: PJPH_CharacterVirtual; body: TJPH_BodyID): boolean; cdecl; external libjoltc;
function JPH_CharacterVirtual_HasCollidedWith(character: PJPH_CharacterVirtual; other: TJPH_CharacterID): boolean; cdecl; external libjoltc;
function JPH_CharacterVirtual_HasCollidedWithCharacter(character: PJPH_CharacterVirtual; other: PJPH_CharacterVirtual): boolean; cdecl; external libjoltc;

type
  PJPH_CharacterContactListener_Procs = ^TJPH_CharacterContactListener_Procs;
  TJPH_CharacterContactListener_Procs = record
    OnAdjustBodyVelocity: procedure(userData: pointer; character: PJPH_CharacterVirtual; body2: PJPH_Body; ioLinearVelocity: PJPH_Vec3; ioAngularVelocity: PJPH_Vec3); cdecl;
    OnContactValidate: function(userData: pointer; character: PJPH_CharacterVirtual; contact: PJPH_CharacterContact): boolean; cdecl;
    OnCharacterContactValidate: function(userData: pointer; character: PJPH_CharacterVirtual; contact: PJPH_CharacterContact): boolean; cdecl;
    OnContactAdded: procedure(userData: pointer; character: PJPH_CharacterVirtual; contact: PJPH_CharacterContact; ioSettings: PJPH_CharacterContactSettings); cdecl;
    OnContactPersisted: procedure(userData: pointer; character: PJPH_CharacterVirtual; contact: PJPH_CharacterContact; ioSettings: PJPH_CharacterContactSettings); cdecl;
    OnContactRemoved: procedure(userData: pointer; character: PJPH_CharacterVirtual; bodyID2: TJPH_BodyID; subShapeID2: TJPH_SubShapeID); cdecl;
    OnCharacterContactAdded: procedure(userData: pointer; character: PJPH_CharacterVirtual; contact: PJPH_CharacterContact; ioSettings: PJPH_CharacterContactSettings); cdecl;
    OnCharacterContactPersisted: procedure(userData: pointer; character: PJPH_CharacterVirtual; contact: PJPH_CharacterContact; ioSettings: PJPH_CharacterContactSettings); cdecl;
    OnCharacterContactRemoved: procedure(userData: pointer; character: PJPH_CharacterVirtual; otherCharacterID: TJPH_CharacterID; subShapeID2: TJPH_SubShapeID); cdecl;
    OnContactSolve: procedure(userData: pointer; character: PJPH_CharacterVirtual; bodyID2: TJPH_BodyID; subShapeID2: TJPH_SubShapeID; contactPosition: PJPH_RVec3; contactNormal: PJPH_Vec3; contactVelocity: PJPH_Vec3;
      contactMaterial: PJPH_PhysicsMaterial; characterVelocity: PJPH_Vec3; newCharacterVelocity: PJPH_Vec3); cdecl;
    OnCharacterContactSolve: procedure(userData: pointer; character: PJPH_CharacterVirtual; otherCharacter: PJPH_CharacterVirtual; subShapeID2: TJPH_SubShapeID; contactPosition: PJPH_RVec3; contactNormal: PJPH_Vec3;
      contactVelocity: PJPH_Vec3; contactMaterial: PJPH_PhysicsMaterial; characterVelocity: PJPH_Vec3; newCharacterVelocity: PJPH_Vec3); cdecl;
  end;

procedure JPH_CharacterContactListener_SetProcs(procs: PJPH_CharacterContactListener_Procs); cdecl; external libjoltc;
function JPH_CharacterContactListener_Create(userData: pointer): PJPH_CharacterContactListener; cdecl; external libjoltc;
procedure JPH_CharacterContactListener_Destroy(listener: PJPH_CharacterContactListener); cdecl; external libjoltc;

type
  PJPH_CharacterVsCharacterCollision_Procs = ^TJPH_CharacterVsCharacterCollision_Procs;
  TJPH_CharacterVsCharacterCollision_Procs = record
    CollideCharacter: procedure(userData: pointer; character: PJPH_CharacterVirtual; centerOfMassTransform: PJPH_RMat4; collideShapeSettings: PJPH_CollideShapeSettings; baseOffset: PJPH_RVec3); cdecl;
    CastCharacter: procedure(userData: pointer; character: PJPH_CharacterVirtual; centerOfMassTransform: PJPH_RMat4; direction: PJPH_Vec3; shapeCastSettings: PJPH_ShapeCastSettings;
      baseOffset: PJPH_RVec3); cdecl;
  end;

procedure JPH_CharacterVsCharacterCollision_SetProcs(procs: PJPH_CharacterVsCharacterCollision_Procs); cdecl; external libjoltc;
function JPH_CharacterVsCharacterCollision_Create(userData: pointer): PJPH_CharacterVsCharacterCollision; cdecl; external libjoltc;
function JPH_CharacterVsCharacterCollision_CreateSimple: PJPH_CharacterVsCharacterCollision; cdecl; external libjoltc;
procedure JPH_CharacterVsCharacterCollisionSimple_AddCharacter(characterVsCharacter: PJPH_CharacterVsCharacterCollision; character: PJPH_CharacterVirtual); cdecl; external libjoltc;
procedure JPH_CharacterVsCharacterCollisionSimple_RemoveCharacter(characterVsCharacter: PJPH_CharacterVsCharacterCollision; character: PJPH_CharacterVirtual); cdecl; external libjoltc;
procedure JPH_CharacterVsCharacterCollision_Destroy(listener: PJPH_CharacterVsCharacterCollision); cdecl; external libjoltc;

function JPH_CollisionDispatch_CollideShapeVsShape(shape1: PJPH_Shape; shape2: PJPH_Shape; scale1: PJPH_Vec3; scale2: PJPH_Vec3; centerOfMassTransform1: PJPH_Mat4;
  centerOfMassTransform2: PJPH_Mat4; collideShapeSettings: PJPH_CollideShapeSettings; callback: TJPH_CollideShapeCollectorCallback; userData: pointer; shapeFilter: PJPH_ShapeFilter): boolean; cdecl; external libjoltc;
function JPH_CollisionDispatch_CastShapeVsShapeLocalSpace(direction: PJPH_Vec3; shape1: PJPH_Shape; shape2: PJPH_Shape; scale1InShape2LocalSpace: PJPH_Vec3; scale2: PJPH_Vec3;
  centerOfMassTransform1InShape2LocalSpace: PJPH_Mat4; centerOfMassWorldTransform2: PJPH_Mat4; shapeCastSettings: PJPH_ShapeCastSettings; callback: TJPH_CastShapeCollectorCallback; userData: pointer;
  shapeFilter: PJPH_ShapeFilter): boolean; cdecl; external libjoltc;
function JPH_CollisionDispatch_CastShapeVsShapeWorldSpace(direction: PJPH_Vec3; shape1: PJPH_Shape; shape2: PJPH_Shape; scale1: PJPH_Vec3; inScale2: PJPH_Vec3;
  centerOfMassWorldTransform1: PJPH_Mat4; centerOfMassWorldTransform2: PJPH_Mat4; shapeCastSettings: PJPH_ShapeCastSettings; callback: TJPH_CastShapeCollectorCallback; userData: pointer;
  shapeFilter: PJPH_ShapeFilter): boolean; cdecl; external libjoltc;

type
  PJPH_DebugRenderer_Procs = ^TJPH_DebugRenderer_Procs;
  TJPH_DebugRenderer_Procs = record
    DrawLine: procedure(userData: pointer; from: PJPH_RVec3; to_: PJPH_RVec3; color: TJPH_Color); cdecl;
    DrawTriangle: procedure(userData: pointer; v1: PJPH_RVec3; v2: PJPH_RVec3; v3: PJPH_RVec3; color: TJPH_Color; castShadow: TJPH_DebugRenderer_CastShadow); cdecl;
    DrawText3D: procedure(userData: pointer; position: PJPH_RVec3; str: Pchar; color: TJPH_Color; height: single); cdecl;
  end;

procedure JPH_DebugRenderer_SetProcs(procs: PJPH_DebugRenderer_Procs); cdecl; external libjoltc;
function JPH_DebugRenderer_Create(userData: pointer): PJPH_DebugRenderer; cdecl; external libjoltc;
procedure JPH_DebugRenderer_Destroy(renderer: PJPH_DebugRenderer); cdecl; external libjoltc;
procedure JPH_DebugRenderer_NextFrame(renderer: PJPH_DebugRenderer); cdecl; external libjoltc;
procedure JPH_DebugRenderer_SetCameraPos(renderer: PJPH_DebugRenderer; position: PJPH_RVec3); cdecl; external libjoltc;
procedure JPH_DebugRenderer_DrawLine(renderer: PJPH_DebugRenderer; from: PJPH_RVec3; to_: PJPH_RVec3; color: TJPH_Color); cdecl; external libjoltc;
procedure JPH_DebugRenderer_DrawWireBox(renderer: PJPH_DebugRenderer; box: PJPH_AABox; color: TJPH_Color); cdecl; external libjoltc;
procedure JPH_DebugRenderer_DrawWireBox2(renderer: PJPH_DebugRenderer; matrix: PJPH_RMat4; box: PJPH_AABox; color: TJPH_Color); cdecl; external libjoltc;
procedure JPH_DebugRenderer_DrawMarker(renderer: PJPH_DebugRenderer; position: PJPH_RVec3; color: TJPH_Color; size: single); cdecl; external libjoltc;
procedure JPH_DebugRenderer_DrawArrow(renderer: PJPH_DebugRenderer; from: PJPH_RVec3; to_: PJPH_RVec3; color: TJPH_Color; size: single); cdecl; external libjoltc;
procedure JPH_DebugRenderer_DrawCoordinateSystem(renderer: PJPH_DebugRenderer; matrix: PJPH_RMat4; size: single); cdecl; external libjoltc;
procedure JPH_DebugRenderer_DrawPlane(renderer: PJPH_DebugRenderer; point: PJPH_RVec3; normal: PJPH_Vec3; color: TJPH_Color; size: single); cdecl; external libjoltc;
procedure JPH_DebugRenderer_DrawWireTriangle(renderer: PJPH_DebugRenderer; v1: PJPH_RVec3; v2: PJPH_RVec3; v3: PJPH_RVec3; color: TJPH_Color); cdecl; external libjoltc;
procedure JPH_DebugRenderer_DrawWireSphere(renderer: PJPH_DebugRenderer; center: PJPH_RVec3; radius: single; color: TJPH_Color; level: longint); cdecl; external libjoltc;
procedure JPH_DebugRenderer_DrawWireUnitSphere(renderer: PJPH_DebugRenderer; matrix: PJPH_RMat4; color: TJPH_Color; level: longint); cdecl; external libjoltc;
procedure JPH_DebugRenderer_DrawTriangle(renderer: PJPH_DebugRenderer; v1: PJPH_RVec3; v2: PJPH_RVec3; v3: PJPH_RVec3; color: TJPH_Color;
  castShadow: TJPH_DebugRenderer_CastShadow); cdecl; external libjoltc;
procedure JPH_DebugRenderer_DrawBox(renderer: PJPH_DebugRenderer; box: PJPH_AABox; color: TJPH_Color; castShadow: TJPH_DebugRenderer_CastShadow; drawMode: TJPH_DebugRenderer_DrawMode); cdecl; external libjoltc;
procedure JPH_DebugRenderer_DrawBox2(renderer: PJPH_DebugRenderer; matrix: PJPH_RMat4; box: PJPH_AABox; color: TJPH_Color; castShadow: TJPH_DebugRenderer_CastShadow;
  drawMode: TJPH_DebugRenderer_DrawMode); cdecl; external libjoltc;
procedure JPH_DebugRenderer_DrawSphere(renderer: PJPH_DebugRenderer; center: PJPH_RVec3; radius: single; color: TJPH_Color; castShadow: TJPH_DebugRenderer_CastShadow;
  drawMode: TJPH_DebugRenderer_DrawMode); cdecl; external libjoltc;
procedure JPH_DebugRenderer_DrawUnitSphere(renderer: PJPH_DebugRenderer; matrix: TJPH_RMat4; color: TJPH_Color; castShadow: TJPH_DebugRenderer_CastShadow; drawMode: TJPH_DebugRenderer_DrawMode); cdecl; external libjoltc;
procedure JPH_DebugRenderer_DrawCapsule(renderer: PJPH_DebugRenderer; matrix: PJPH_RMat4; halfHeightOfCylinder: single; radius: single; color: TJPH_Color;
  castShadow: TJPH_DebugRenderer_CastShadow; drawMode: TJPH_DebugRenderer_DrawMode); cdecl; external libjoltc;
procedure JPH_DebugRenderer_DrawCylinder(renderer: PJPH_DebugRenderer; matrix: PJPH_RMat4; halfHeight: single; radius: single; color: TJPH_Color;
  castShadow: TJPH_DebugRenderer_CastShadow; drawMode: TJPH_DebugRenderer_DrawMode); cdecl; external libjoltc;
procedure JPH_DebugRenderer_DrawOpenCone(renderer: PJPH_DebugRenderer; top: PJPH_RVec3; axis: PJPH_Vec3; perpendicular: PJPH_Vec3; halfAngle: single;
  length: single; color: TJPH_Color; castShadow: TJPH_DebugRenderer_CastShadow; drawMode: TJPH_DebugRenderer_DrawMode); cdecl; external libjoltc;
procedure JPH_DebugRenderer_DrawSwingConeLimits(renderer: PJPH_DebugRenderer; matrix: PJPH_RMat4; swingYHalfAngle: single; swingZHalfAngle: single; edgeLength: single;
  color: TJPH_Color; castShadow: TJPH_DebugRenderer_CastShadow; drawMode: TJPH_DebugRenderer_DrawMode); cdecl; external libjoltc;
procedure JPH_DebugRenderer_DrawSwingPyramidLimits(renderer: PJPH_DebugRenderer; matrix: PJPH_RMat4; minSwingYAngle: single; maxSwingYAngle: single; minSwingZAngle: single;
  maxSwingZAngle: single; edgeLength: single; color: TJPH_Color; castShadow: TJPH_DebugRenderer_CastShadow; drawMode: TJPH_DebugRenderer_DrawMode); cdecl; external libjoltc;
procedure JPH_DebugRenderer_DrawPie(renderer: PJPH_DebugRenderer; center: PJPH_RVec3; radius: single; normal: PJPH_Vec3; axis: PJPH_Vec3;
  minAngle: single; maxAngle: single; color: TJPH_Color; castShadow: TJPH_DebugRenderer_CastShadow; drawMode: TJPH_DebugRenderer_DrawMode); cdecl; external libjoltc;
procedure JPH_DebugRenderer_DrawTaperedCylinder(renderer: PJPH_DebugRenderer; inMatrix: PJPH_RMat4; top: single; bottom: single; topRadius: single;
  bottomRadius: single; color: TJPH_Color; castShadow: TJPH_DebugRenderer_CastShadow; drawMode: TJPH_DebugRenderer_DrawMode); cdecl; external libjoltc;

type
  PJPH_SkeletonJoint = ^TJPH_SkeletonJoint;
  TJPH_SkeletonJoint = record
    name: Pchar;
    parentName: Pchar;
    parentJointIndex: longint;
  end;

function JPH_Skeleton_Create: PJPH_Skeleton; cdecl; external libjoltc;
procedure JPH_Skeleton_Destroy(skeleton: PJPH_Skeleton); cdecl; external libjoltc;
function JPH_Skeleton_AddJoint(skeleton: PJPH_Skeleton; name: Pchar): Tuint32_t; cdecl; external libjoltc;
function JPH_Skeleton_AddJoint2(skeleton: PJPH_Skeleton; name: Pchar; parentIndex: longint): Tuint32_t; cdecl; external libjoltc;
function JPH_Skeleton_AddJoint3(skeleton: PJPH_Skeleton; name: Pchar; parentName: Pchar): Tuint32_t; cdecl; external libjoltc;
function JPH_Skeleton_GetJointCount(skeleton: PJPH_Skeleton): longint; cdecl; external libjoltc;
procedure JPH_Skeleton_GetJoint(skeleton: PJPH_Skeleton; index: longint; joint: PJPH_SkeletonJoint); cdecl; external libjoltc;
function JPH_Skeleton_GetJointIndex(skeleton: PJPH_Skeleton; name: Pchar): longint; cdecl; external libjoltc;
procedure JPH_Skeleton_CalculateParentJointIndices(skeleton: PJPH_Skeleton); cdecl; external libjoltc;
function JPH_Skeleton_AreJointsCorrectlyOrdered(skeleton: PJPH_Skeleton): boolean; cdecl; external libjoltc;

function JPH_SkeletonPose_Create: PJPH_SkeletonPose; cdecl; external libjoltc;
procedure JPH_SkeletonPose_Destroy(pose: PJPH_SkeletonPose); cdecl; external libjoltc;
procedure JPH_SkeletonPose_SetSkeleton(pose: PJPH_SkeletonPose; skeleton: PJPH_Skeleton); cdecl; external libjoltc;
function JPH_SkeletonPose_GetSkeleton(pose: PJPH_SkeletonPose): PJPH_Skeleton; cdecl; external libjoltc;
procedure JPH_SkeletonPose_SetRootOffset(pose: PJPH_SkeletonPose; offset: PJPH_RVec3); cdecl; external libjoltc;
procedure JPH_SkeletonPose_GetRootOffset(pose: PJPH_SkeletonPose; result: PJPH_RVec3); cdecl; external libjoltc;
function JPH_SkeletonPose_GetJointCount(pose: PJPH_SkeletonPose): longint; cdecl; external libjoltc;
procedure JPH_SkeletonPose_GetJointState(pose: PJPH_SkeletonPose; index: longint; outTranslation: PJPH_Vec3; outRotation: PJPH_Quat); cdecl; external libjoltc;
procedure JPH_SkeletonPose_SetJointState(pose: PJPH_SkeletonPose; index: longint; translation: PJPH_Vec3; rotation: PJPH_Quat); cdecl; external libjoltc;
procedure JPH_SkeletonPose_GetJointMatrix(pose: PJPH_SkeletonPose; index: longint; result: PJPH_Mat4); cdecl; external libjoltc;
procedure JPH_SkeletonPose_SetJointMatrix(pose: PJPH_SkeletonPose; index: longint; matrix: PJPH_Mat4); cdecl; external libjoltc;
procedure JPH_SkeletonPose_GetJointMatrices(pose: PJPH_SkeletonPose; outMatrices: PJPH_Mat4; count: longint); cdecl; external libjoltc;
procedure JPH_SkeletonPose_SetJointMatrices(pose: PJPH_SkeletonPose; matrices: PJPH_Mat4; count: longint); cdecl; external libjoltc;
procedure JPH_SkeletonPose_CalculateJointMatrices(pose: PJPH_SkeletonPose); cdecl; external libjoltc;
procedure JPH_SkeletonPose_CalculateJointStates(pose: PJPH_SkeletonPose); cdecl; external libjoltc;
procedure JPH_SkeletonPose_CalculateLocalSpaceJointMatrices(pose: PJPH_SkeletonPose; outMatrices: PJPH_Mat4); cdecl; external libjoltc;
{ SkeletalAnimation  }
function JPH_SkeletalAnimation_Create: PJPH_SkeletalAnimation; cdecl; external libjoltc;
procedure JPH_SkeletalAnimation_Destroy(animation: PJPH_SkeletalAnimation); cdecl; external libjoltc;
function JPH_SkeletalAnimation_GetDuration(animation: PJPH_SkeletalAnimation): single; cdecl; external libjoltc;
function JPH_SkeletalAnimation_IsLooping(animation: PJPH_SkeletalAnimation): boolean; cdecl; external libjoltc;
procedure JPH_SkeletalAnimation_SetIsLooping(animation: PJPH_SkeletalAnimation; looping: boolean); cdecl; external libjoltc;
procedure JPH_SkeletalAnimation_ScaleJoints(animation: PJPH_SkeletalAnimation; scale: single); cdecl; external libjoltc;
procedure JPH_SkeletalAnimation_Sample(animation: PJPH_SkeletalAnimation; time: single; pose: PJPH_SkeletonPose); cdecl; external libjoltc;
function JPH_SkeletalAnimation_GetAnimatedJointCount(animation: PJPH_SkeletalAnimation): longint; cdecl; external libjoltc;
procedure JPH_SkeletalAnimation_AddAnimatedJoint(animation: PJPH_SkeletalAnimation; jointName: Pchar); cdecl; external libjoltc;
procedure JPH_SkeletalAnimation_AddKeyframe(animation: PJPH_SkeletalAnimation; jointIndex: longint; time: single; translation: PJPH_Vec3; rotation: PJPH_Quat); cdecl; external libjoltc;

function JPH_SkeletonMapper_Create: PJPH_SkeletonMapper; cdecl; external libjoltc;
procedure JPH_SkeletonMapper_Destroy(mapper: PJPH_SkeletonMapper); cdecl; external libjoltc;
procedure JPH_SkeletonMapper_Initialize(mapper: PJPH_SkeletonMapper; skeleton1: PJPH_Skeleton; neutralPose1: PJPH_Mat4; skeleton2: PJPH_Skeleton; neutralPose2: PJPH_Mat4); cdecl; external libjoltc;
procedure JPH_SkeletonMapper_LockAllTranslations(mapper: PJPH_SkeletonMapper; skeleton2: PJPH_Skeleton; neutralPose2: PJPH_Mat4); cdecl; external libjoltc;
procedure JPH_SkeletonMapper_LockTranslations(mapper: PJPH_SkeletonMapper; skeleton2: PJPH_Skeleton; lockedTranslations: PBoolean; neutralPose2: PJPH_Mat4); cdecl; external libjoltc;
procedure JPH_SkeletonMapper_Map(mapper: PJPH_SkeletonMapper; pose1ModelSpace: PJPH_Mat4; pose2LocalSpace: PJPH_Mat4; outPose2ModelSpace: PJPH_Mat4); cdecl; external libjoltc;
procedure JPH_SkeletonMapper_MapReverse(mapper: PJPH_SkeletonMapper; pose2ModelSpace: PJPH_Mat4; outPose1ModelSpace: PJPH_Mat4); cdecl; external libjoltc;
function JPH_SkeletonMapper_GetMappedJointIndex(mapper: PJPH_SkeletonMapper; joint1Index: longint): longint; cdecl; external libjoltc;
function JPH_SkeletonMapper_IsJointTranslationLocked(mapper: PJPH_SkeletonMapper; joint2Index: longint): boolean; cdecl; external libjoltc;

function JPH_RagdollSettings_Create: PJPH_RagdollSettings; cdecl; external libjoltc;
procedure JPH_RagdollSettings_Destroy(settings: PJPH_RagdollSettings); cdecl; external libjoltc;
function JPH_RagdollSettings_GetSkeleton(character: PJPH_RagdollSettings): PJPH_Skeleton; cdecl; external libjoltc;
procedure JPH_RagdollSettings_SetSkeleton(character: PJPH_RagdollSettings; skeleton: PJPH_Skeleton); cdecl; external libjoltc;
function JPH_RagdollSettings_Stabilize(settings: PJPH_RagdollSettings): boolean; cdecl; external libjoltc;
procedure JPH_RagdollSettings_DisableParentChildCollisions(settings: PJPH_RagdollSettings; jointMatrices: PJPH_Mat4; minSeparationDistance: single); cdecl; external libjoltc;
procedure JPH_RagdollSettings_CalculateBodyIndexToConstraintIndex(settings: PJPH_RagdollSettings); cdecl; external libjoltc;
function JPH_RagdollSettings_GetConstraintIndexForBodyIndex(settings: PJPH_RagdollSettings; bodyIndex: longint): longint; cdecl; external libjoltc;
procedure JPH_RagdollSettings_CalculateConstraintIndexToBodyIdxPair(settings: PJPH_RagdollSettings); cdecl; external libjoltc;
procedure JPH_RagdollSettings_ResizeParts(settings: PJPH_RagdollSettings; count: longint); cdecl; external libjoltc;
function JPH_RagdollSettings_GetPartCount(settings: PJPH_RagdollSettings): longint; cdecl; external libjoltc;
procedure JPH_RagdollSettings_SetPartShape(settings: PJPH_RagdollSettings; partIndex: longint; shape: PJPH_Shape); cdecl; external libjoltc;
procedure JPH_RagdollSettings_SetPartPosition(settings: PJPH_RagdollSettings; partIndex: longint; position: PJPH_RVec3); cdecl; external libjoltc;
procedure JPH_RagdollSettings_SetPartRotation(settings: PJPH_RagdollSettings; partIndex: longint; rotation: PJPH_Quat); cdecl; external libjoltc;
procedure JPH_RagdollSettings_SetPartMotionType(settings: PJPH_RagdollSettings; partIndex: longint; motionType: TJPH_MotionType); cdecl; external libjoltc;
procedure JPH_RagdollSettings_SetPartObjectLayer(settings: PJPH_RagdollSettings; partIndex: longint; layer: TJPH_ObjectLayer); cdecl; external libjoltc;
procedure JPH_RagdollSettings_SetPartMassProperties(settings: PJPH_RagdollSettings; partIndex: longint; mass: single); cdecl; external libjoltc;
procedure JPH_RagdollSettings_SetPartToParent(settings: PJPH_RagdollSettings; partIndex: longint; constraintSettings: PJPH_SwingTwistConstraintSettings); cdecl; external libjoltc;
function JPH_RagdollSettings_CreateRagdoll(settings: PJPH_RagdollSettings; system: PJPH_PhysicsSystem; collisionGroup: TJPH_CollisionGroupID; userData: Tuint64_t): PJPH_Ragdoll; cdecl; external libjoltc;

procedure JPH_Ragdoll_Destroy(ragdoll: PJPH_Ragdoll); cdecl; external libjoltc;
procedure JPH_Ragdoll_AddToPhysicsSystem(ragdoll: PJPH_Ragdoll; activationMode: TJPH_Activation; lockBodies: boolean); cdecl; external libjoltc;
procedure JPH_Ragdoll_RemoveFromPhysicsSystem(ragdoll: PJPH_Ragdoll; lockBodies: boolean); cdecl; external libjoltc;
procedure JPH_Ragdoll_Activate(ragdoll: PJPH_Ragdoll; lockBodies: boolean); cdecl; external libjoltc;
function JPH_Ragdoll_IsActive(ragdoll: PJPH_Ragdoll; lockBodies: boolean): boolean; cdecl; external libjoltc;
procedure JPH_Ragdoll_ResetWarmStart(ragdoll: PJPH_Ragdoll); cdecl; external libjoltc;
procedure JPH_Ragdoll_SetPose(ragdoll: PJPH_Ragdoll; pose: PJPH_SkeletonPose; lockBodies: boolean); cdecl; external libjoltc;
procedure JPH_Ragdoll_SetPose2(ragdoll: PJPH_Ragdoll; rootOffset: PJPH_RVec3; jointMatrices: PJPH_Mat4; lockBodies: boolean); cdecl; external libjoltc;
procedure JPH_Ragdoll_GetPose(ragdoll: PJPH_Ragdoll; outPose: PJPH_SkeletonPose; lockBodies: boolean); cdecl; external libjoltc;
procedure JPH_Ragdoll_GetPose2(ragdoll: PJPH_Ragdoll; outRootOffset: PJPH_RVec3; outJointMatrices: PJPH_Mat4; lockBodies: boolean); cdecl; external libjoltc;
procedure JPH_Ragdoll_DriveToPoseUsingMotors(ragdoll: PJPH_Ragdoll; pose: PJPH_SkeletonPose); cdecl; external libjoltc;
procedure JPH_Ragdoll_DriveToPoseUsingKinematics(ragdoll: PJPH_Ragdoll; pose: PJPH_SkeletonPose; deltaTime: single; lockBodies: boolean); cdecl; external libjoltc;
function JPH_Ragdoll_GetBodyCount(ragdoll: PJPH_Ragdoll): longint; cdecl; external libjoltc;
function JPH_Ragdoll_GetBodyID(ragdoll: PJPH_Ragdoll; bodyIndex: longint): TJPH_BodyID; cdecl; external libjoltc;
function JPH_Ragdoll_GetConstraintCount(ragdoll: PJPH_Ragdoll): longint; cdecl; external libjoltc;
function JPH_Ragdoll_GetConstraint(ragdoll: PJPH_Ragdoll; constraintIndex: longint): PJPH_TwoBodyConstraint; cdecl; external libjoltc;
procedure JPH_Ragdoll_GetRootTransform(ragdoll: PJPH_Ragdoll; outPosition: PJPH_RVec3; outRotation: PJPH_Quat; lockBodies: boolean); cdecl; external libjoltc;
function JPH_Ragdoll_GetRagdollSettings(ragdoll: PJPH_Ragdoll): PJPH_RagdollSettings; cdecl; external libjoltc;

procedure JPH_EstimateCollisionResponse(body1: PJPH_Body; body2: PJPH_Body; manifold: PJPH_ContactManifold; contactSettings: PJPH_ContactSettings; minVelocityForRestitution: single;
  numIterations: Tuint32_t; result: PJPH_CollisionEstimationResult); cdecl; external libjoltc;

type
  PJPH_WheelSettings = type Pointer;
  PJPH_WheelSettingsWV = type Pointer;
  PJPH_WheelSettingsTV = type Pointer;
  PJPH_Wheel = type Pointer;
  PJPH_WheelWV = type Pointer;
  PJPH_WheelTV = type Pointer;
  PJPH_VehicleEngine = type Pointer;
  PJPH_VehicleTransmission = type Pointer;
  PJPH_VehicleTransmissionSettings = type Pointer;
  PJPH_VehicleCollisionTester = type Pointer;
  PJPH_VehicleCollisionTesterRay = type Pointer;
  PJPH_VehicleCollisionTesterCastSphere = type Pointer;
  PJPH_VehicleCollisionTesterCastCylinder = type Pointer;
  PJPH_VehicleConstraint = type Pointer;
  PJPH_VehicleControllerSettings = type Pointer;
  PJPH_WheeledVehicleControllerSettings = type Pointer;
  PJPH_MotorcycleControllerSettings = type Pointer;
  PJPH_TrackedVehicleControllerSettings = type Pointer;
  PJPH_WheeledVehicleController = type Pointer;
  PJPH_MotorcycleController = type Pointer;
  PJPH_TrackedVehicleController = type Pointer;
  PJPH_VehicleController = type Pointer;

type
  PJPH_VehicleAntiRollBar = ^TJPH_VehicleAntiRollBar;
  TJPH_VehicleAntiRollBar = record
    leftWheel: longint;
    rightWheel: longint;
    stiffness: single;
  end;

  PJPH_VehicleConstraintSettings = ^TJPH_VehicleConstraintSettings;
  TJPH_VehicleConstraintSettings = record
    base: TJPH_ConstraintSettings;
    up: TJPH_Vec3;
    forward: TJPH_Vec3;
    maxPitchRollAngle: single;
    wheelsCount: Tuint32_t;
    wheels: ^PJPH_WheelSettings;
    antiRollBarsCount: Tuint32_t;
    antiRollBars: PJPH_VehicleAntiRollBar;
    controller: PJPH_VehicleControllerSettings;
  end;

  PJPH_VehicleEngineSettings = ^TJPH_VehicleEngineSettings;
  TJPH_VehicleEngineSettings = record
    maxTorque: single;
    minRPM: single;
    maxRPM: single;
    normalizedTorque: PJPH_LinearCurve;
    inertia: single;
    angularDamping: single;
  end;

  PJPH_VehicleDifferentialSettings = ^TJPH_VehicleDifferentialSettings;
  TJPH_VehicleDifferentialSettings = record
    leftWheel: longint;
    rightWheel: longint;
    differentialRatio: single;
    leftRightSplit: single;
    limitedSlipRatio: single;
    engineTorqueRatio: single;
  end;

procedure JPH_VehicleConstraintSettings_Init(settings: PJPH_VehicleConstraintSettings); cdecl; external libjoltc;
function JPH_VehicleConstraint_Create(body: PJPH_Body; settings: PJPH_VehicleConstraintSettings): PJPH_VehicleConstraint; cdecl; external libjoltc;
function JPH_VehicleConstraint_AsPhysicsStepListener(constraint: PJPH_VehicleConstraint): PJPH_PhysicsStepListener; cdecl; external libjoltc;
procedure JPH_VehicleConstraint_SetMaxPitchRollAngle(constraint: PJPH_VehicleConstraint; maxPitchRollAngle: single); cdecl; external libjoltc;
procedure JPH_VehicleConstraint_SetVehicleCollisionTester(constraint: PJPH_VehicleConstraint; tester: PJPH_VehicleCollisionTester); cdecl; external libjoltc;
procedure JPH_VehicleConstraint_OverrideGravity(constraint: PJPH_VehicleConstraint; value: PJPH_Vec3); cdecl; external libjoltc;
function JPH_VehicleConstraint_IsGravityOverridden(constraint: PJPH_VehicleConstraint): boolean; cdecl; external libjoltc;
procedure JPH_VehicleConstraint_GetGravityOverride(constraint: PJPH_VehicleConstraint; result: PJPH_Vec3); cdecl; external libjoltc;
procedure JPH_VehicleConstraint_ResetGravityOverride(constraint: PJPH_VehicleConstraint); cdecl; external libjoltc;
procedure JPH_VehicleConstraint_GetLocalForward(constraint: PJPH_VehicleConstraint; result: PJPH_Vec3); cdecl; external libjoltc;
procedure JPH_VehicleConstraint_GetLocalUp(constraint: PJPH_VehicleConstraint; result: PJPH_Vec3); cdecl; external libjoltc;
procedure JPH_VehicleConstraint_GetWorldUp(constraint: PJPH_VehicleConstraint; result: PJPH_Vec3); cdecl; external libjoltc;
function JPH_VehicleConstraint_GetVehicleBody(constraint: PJPH_VehicleConstraint): PJPH_Body; cdecl; external libjoltc;
function JPH_VehicleConstraint_GetController(constraint: PJPH_VehicleConstraint): PJPH_VehicleController; cdecl; external libjoltc;
function JPH_VehicleConstraint_GetWheelsCount(constraint: PJPH_VehicleConstraint): Tuint32_t; cdecl; external libjoltc;
function JPH_VehicleConstraint_GetWheel(constraint: PJPH_VehicleConstraint; index: Tuint32_t): PJPH_Wheel; cdecl; external libjoltc;
procedure JPH_VehicleConstraint_GetWheelLocalBasis(constraint: PJPH_VehicleConstraint; wheel: PJPH_Wheel; outForward: PJPH_Vec3; outUp: PJPH_Vec3; outRight: PJPH_Vec3); cdecl; external libjoltc;
procedure JPH_VehicleConstraint_GetWheelLocalTransform(constraint: PJPH_VehicleConstraint; wheelIndex: Tuint32_t; wheelRight: PJPH_Vec3; wheelUp: PJPH_Vec3; result: PJPH_Mat4); cdecl; external libjoltc;
procedure JPH_VehicleConstraint_GetWheelWorldTransform(constraint: PJPH_VehicleConstraint; wheelIndex: Tuint32_t; wheelRight: PJPH_Vec3; wheelUp: PJPH_Vec3; result: PJPH_RMat4); cdecl; external libjoltc;

function JPH_WheelSettings_Create: PJPH_WheelSettings; cdecl; external libjoltc;
procedure JPH_WheelSettings_Destroy(settings: PJPH_WheelSettings); cdecl; external libjoltc;
procedure JPH_WheelSettings_GetPosition(settings: PJPH_WheelSettings; result: PJPH_Vec3); cdecl; external libjoltc;
procedure JPH_WheelSettings_SetPosition(settings: PJPH_WheelSettings; value: PJPH_Vec3); cdecl; external libjoltc;
procedure JPH_WheelSettings_GetSuspensionForcePoint(settings: PJPH_WheelSettings; result: PJPH_Vec3); cdecl; external libjoltc;
procedure JPH_WheelSettings_SetSuspensionForcePoint(settings: PJPH_WheelSettings; value: PJPH_Vec3); cdecl; external libjoltc;
procedure JPH_WheelSettings_GetSuspensionDirection(settings: PJPH_WheelSettings; result: PJPH_Vec3); cdecl; external libjoltc;
procedure JPH_WheelSettings_SetSuspensionDirection(settings: PJPH_WheelSettings; value: PJPH_Vec3); cdecl; external libjoltc;
procedure JPH_WheelSettings_GetSteeringAxis(settings: PJPH_WheelSettings; result: PJPH_Vec3); cdecl; external libjoltc;
procedure JPH_WheelSettings_SetSteeringAxis(settings: PJPH_WheelSettings; value: PJPH_Vec3); cdecl; external libjoltc;
procedure JPH_WheelSettings_GetWheelUp(settings: PJPH_WheelSettings; result: PJPH_Vec3); cdecl; external libjoltc;
procedure JPH_WheelSettings_SetWheelUp(settings: PJPH_WheelSettings; value: PJPH_Vec3); cdecl; external libjoltc;
procedure JPH_WheelSettings_GetWheelForward(settings: PJPH_WheelSettings; result: PJPH_Vec3); cdecl; external libjoltc;
procedure JPH_WheelSettings_SetWheelForward(settings: PJPH_WheelSettings; value: PJPH_Vec3); cdecl; external libjoltc;
function JPH_WheelSettings_GetSuspensionMinLength(settings: PJPH_WheelSettings): single; cdecl; external libjoltc;
procedure JPH_WheelSettings_SetSuspensionMinLength(settings: PJPH_WheelSettings; value: single); cdecl; external libjoltc;
function JPH_WheelSettings_GetSuspensionMaxLength(settings: PJPH_WheelSettings): single; cdecl; external libjoltc;
procedure JPH_WheelSettings_SetSuspensionMaxLength(settings: PJPH_WheelSettings; value: single); cdecl; external libjoltc;
function JPH_WheelSettings_GetSuspensionPreloadLength(settings: PJPH_WheelSettings): single; cdecl; external libjoltc;
procedure JPH_WheelSettings_SetSuspensionPreloadLength(settings: PJPH_WheelSettings; value: single); cdecl; external libjoltc;
procedure JPH_WheelSettings_GetSuspensionSpring(settings: PJPH_WheelSettings; result: PJPH_SpringSettings); cdecl; external libjoltc;
procedure JPH_WheelSettings_SetSuspensionSpring(settings: PJPH_WheelSettings; springSettings: PJPH_SpringSettings); cdecl; external libjoltc;
function JPH_WheelSettings_GetRadius(settings: PJPH_WheelSettings): single; cdecl; external libjoltc;
procedure JPH_WheelSettings_SetRadius(settings: PJPH_WheelSettings; value: single); cdecl; external libjoltc;
function JPH_WheelSettings_GetWidth(settings: PJPH_WheelSettings): single; cdecl; external libjoltc;
procedure JPH_WheelSettings_SetWidth(settings: PJPH_WheelSettings; value: single); cdecl; external libjoltc;
function JPH_WheelSettings_GetEnableSuspensionForcePoint(settings: PJPH_WheelSettings): boolean; cdecl; external libjoltc;
procedure JPH_WheelSettings_SetEnableSuspensionForcePoint(settings: PJPH_WheelSettings; value: boolean); cdecl; external libjoltc;
function JPH_Wheel_Create(settings: PJPH_WheelSettings): PJPH_Wheel; cdecl; external libjoltc;
procedure JPH_Wheel_Destroy(wheel: PJPH_Wheel); cdecl; external libjoltc;
function JPH_Wheel_GetSettings(wheel: PJPH_Wheel): PJPH_WheelSettings; cdecl; external libjoltc;
function JPH_Wheel_GetAngularVelocity(wheel: PJPH_Wheel): single; cdecl; external libjoltc;
procedure JPH_Wheel_SetAngularVelocity(wheel: PJPH_Wheel; value: single); cdecl; external libjoltc;
function JPH_Wheel_GetRotationAngle(wheel: PJPH_Wheel): single; cdecl; external libjoltc;
procedure JPH_Wheel_SetRotationAngle(wheel: PJPH_Wheel; value: single); cdecl; external libjoltc;
function JPH_Wheel_GetSteerAngle(wheel: PJPH_Wheel): single; cdecl; external libjoltc;
procedure JPH_Wheel_SetSteerAngle(wheel: PJPH_Wheel; value: single); cdecl; external libjoltc;
function JPH_Wheel_HasContact(wheel: PJPH_Wheel): boolean; cdecl; external libjoltc;
function JPH_Wheel_GetContactBodyID(wheel: PJPH_Wheel): TJPH_BodyID; cdecl; external libjoltc;
function JPH_Wheel_GetContactSubShapeID(wheel: PJPH_Wheel): TJPH_SubShapeID; cdecl; external libjoltc;
procedure JPH_Wheel_GetContactPosition(wheel: PJPH_Wheel; result: PJPH_RVec3); cdecl; external libjoltc;
procedure JPH_Wheel_GetContactPointVelocity(wheel: PJPH_Wheel; result: PJPH_Vec3); cdecl; external libjoltc;
procedure JPH_Wheel_GetContactNormal(wheel: PJPH_Wheel; result: PJPH_Vec3); cdecl; external libjoltc;
procedure JPH_Wheel_GetContactLongitudinal(wheel: PJPH_Wheel; result: PJPH_Vec3); cdecl; external libjoltc;
procedure JPH_Wheel_GetContactLateral(wheel: PJPH_Wheel; result: PJPH_Vec3); cdecl; external libjoltc;
function JPH_Wheel_GetSuspensionLength(wheel: PJPH_Wheel): single; cdecl; external libjoltc;
function JPH_Wheel_GetSuspensionLambda(wheel: PJPH_Wheel): single; cdecl; external libjoltc;
function JPH_Wheel_GetLongitudinalLambda(wheel: PJPH_Wheel): single; cdecl; external libjoltc;
function JPH_Wheel_GetLateralLambda(wheel: PJPH_Wheel): single; cdecl; external libjoltc;
function JPH_Wheel_HasHitHardPoint(wheel: PJPH_Wheel): boolean; cdecl; external libjoltc;

procedure JPH_VehicleAntiRollBar_Init(antiRollBar: PJPH_VehicleAntiRollBar); cdecl; external libjoltc;

procedure JPH_VehicleEngineSettings_Init(settings: PJPH_VehicleEngineSettings); cdecl; external libjoltc;

procedure JPH_VehicleEngine_ClampRPM(engine: PJPH_VehicleEngine); cdecl; external libjoltc;
function JPH_VehicleEngine_GetCurrentRPM(engine: PJPH_VehicleEngine): single; cdecl; external libjoltc;
procedure JPH_VehicleEngine_SetCurrentRPM(engine: PJPH_VehicleEngine; rpm: single); cdecl; external libjoltc;
function JPH_VehicleEngine_GetAngularVelocity(engine: PJPH_VehicleEngine): single; cdecl; external libjoltc;
function JPH_VehicleEngine_GetTorque(engine: PJPH_VehicleEngine; acceleration: single): single; cdecl; external libjoltc;
procedure JPH_VehicleEngine_ApplyTorque(engine: PJPH_VehicleEngine; torque: single; deltaTime: single); cdecl; external libjoltc;
procedure JPH_VehicleEngine_ApplyDamping(engine: PJPH_VehicleEngine; deltaTime: single); cdecl; external libjoltc;
function JPH_VehicleEngine_AllowSleep(engine: PJPH_VehicleEngine): boolean; cdecl; external libjoltc;

procedure JPH_VehicleDifferentialSettings_Init(settings: PJPH_VehicleDifferentialSettings); cdecl; external libjoltc;

function JPH_VehicleTransmissionSettings_Create: PJPH_VehicleTransmissionSettings; cdecl; external libjoltc;
procedure JPH_VehicleTransmissionSettings_Destroy(settings: PJPH_VehicleTransmissionSettings); cdecl; external libjoltc;
function JPH_VehicleTransmissionSettings_GetMode(settings: PJPH_VehicleTransmissionSettings): TJPH_TransmissionMode; cdecl; external libjoltc;
procedure JPH_VehicleTransmissionSettings_SetMode(settings: PJPH_VehicleTransmissionSettings; value: TJPH_TransmissionMode); cdecl; external libjoltc;
function JPH_VehicleTransmissionSettings_GetGearRatioCount(settings: PJPH_VehicleTransmissionSettings): Tuint32_t; cdecl; external libjoltc;
function JPH_VehicleTransmissionSettings_GetGearRatio(settings: PJPH_VehicleTransmissionSettings; index: Tuint32_t): single; cdecl; external libjoltc;
procedure JPH_VehicleTransmissionSettings_SetGearRatio(settings: PJPH_VehicleTransmissionSettings; index: Tuint32_t; value: single); cdecl; external libjoltc;
function JPH_VehicleTransmissionSettings_GetGearRatios(settings: PJPH_VehicleTransmissionSettings): Psingle; cdecl; external libjoltc;
procedure JPH_VehicleTransmissionSettings_SetGearRatios(settings: PJPH_VehicleTransmissionSettings; values: Psingle; count: Tuint32_t); cdecl; external libjoltc;
function JPH_VehicleTransmissionSettings_GetReverseGearRatioCount(settings: PJPH_VehicleTransmissionSettings): Tuint32_t; cdecl; external libjoltc;
function JPH_VehicleTransmissionSettings_GetReverseGearRatio(settings: PJPH_VehicleTransmissionSettings; index: Tuint32_t): single; cdecl; external libjoltc;
procedure JPH_VehicleTransmissionSettings_SetReverseGearRatio(settings: PJPH_VehicleTransmissionSettings; index: Tuint32_t; value: single); cdecl; external libjoltc;
function JPH_VehicleTransmissionSettings_GetReverseGearRatios(settings: PJPH_VehicleTransmissionSettings): Psingle; cdecl; external libjoltc;
procedure JPH_VehicleTransmissionSettings_SetReverseGearRatios(settings: PJPH_VehicleTransmissionSettings; values: Psingle; count: Tuint32_t); cdecl; external libjoltc;
function JPH_VehicleTransmissionSettings_GetSwitchTime(settings: PJPH_VehicleTransmissionSettings): single; cdecl; external libjoltc;
procedure JPH_VehicleTransmissionSettings_SetSwitchTime(settings: PJPH_VehicleTransmissionSettings; value: single); cdecl; external libjoltc;
function JPH_VehicleTransmissionSettings_GetClutchReleaseTime(settings: PJPH_VehicleTransmissionSettings): single; cdecl; external libjoltc;
procedure JPH_VehicleTransmissionSettings_SetClutchReleaseTime(settings: PJPH_VehicleTransmissionSettings; value: single); cdecl; external libjoltc;
function JPH_VehicleTransmissionSettings_GetSwitchLatency(settings: PJPH_VehicleTransmissionSettings): single; cdecl; external libjoltc;
procedure JPH_VehicleTransmissionSettings_SetSwitchLatency(settings: PJPH_VehicleTransmissionSettings; value: single); cdecl; external libjoltc;
function JPH_VehicleTransmissionSettings_GetShiftUpRPM(settings: PJPH_VehicleTransmissionSettings): single; cdecl; external libjoltc;
procedure JPH_VehicleTransmissionSettings_SetShiftUpRPM(settings: PJPH_VehicleTransmissionSettings; value: single); cdecl; external libjoltc;
function JPH_VehicleTransmissionSettings_GetShiftDownRPM(settings: PJPH_VehicleTransmissionSettings): single; cdecl; external libjoltc;
procedure JPH_VehicleTransmissionSettings_SetShiftDownRPM(settings: PJPH_VehicleTransmissionSettings; value: single); cdecl; external libjoltc;
function JPH_VehicleTransmissionSettings_GetClutchStrength(settings: PJPH_VehicleTransmissionSettings): single; cdecl; external libjoltc;
procedure JPH_VehicleTransmissionSettings_SetClutchStrength(settings: PJPH_VehicleTransmissionSettings; value: single); cdecl; external libjoltc;

procedure JPH_VehicleTransmission_SetMode(transmission: PJPH_VehicleTransmission; mode: TJPH_TransmissionMode); cdecl; external libjoltc;
procedure JPH_VehicleTransmission_Set(transmission: PJPH_VehicleTransmission; currentGear: longint; clutchFriction: single); cdecl; external libjoltc;
procedure JPH_VehicleTransmission_Update(transmission: PJPH_VehicleTransmission; deltaTime: single; currentRPM: single; forwardInput: single; canShiftUp: boolean); cdecl; external libjoltc;
function JPH_VehicleTransmission_GetCurrentGear(transmission: PJPH_VehicleTransmission): longint; cdecl; external libjoltc;
function JPH_VehicleTransmission_GetClutchFriction(transmission: PJPH_VehicleTransmission): single; cdecl; external libjoltc;
function JPH_VehicleTransmission_IsSwitchingGear(transmission: PJPH_VehicleTransmission): boolean; cdecl; external libjoltc;
function JPH_VehicleTransmission_GetCurrentRatio(transmission: PJPH_VehicleTransmission): single; cdecl; external libjoltc;
function JPH_VehicleTransmission_AllowSleep(transmission: PJPH_VehicleTransmission): boolean; cdecl; external libjoltc;

procedure JPH_VehicleCollisionTester_Destroy(tester: PJPH_VehicleCollisionTester); cdecl; external libjoltc;
function JPH_VehicleCollisionTester_GetObjectLayer(tester: PJPH_VehicleCollisionTester): TJPH_ObjectLayer; cdecl; external libjoltc;
procedure JPH_VehicleCollisionTester_SetObjectLayer(tester: PJPH_VehicleCollisionTester; value: TJPH_ObjectLayer); cdecl; external libjoltc;
function JPH_VehicleCollisionTesterRay_Create(layer: TJPH_ObjectLayer; up: PJPH_Vec3; maxSlopeAngle: single): PJPH_VehicleCollisionTesterRay; cdecl; external libjoltc;
function JPH_VehicleCollisionTesterCastSphere_Create(layer: TJPH_ObjectLayer; radius: single; up: PJPH_Vec3; maxSlopeAngle: single): PJPH_VehicleCollisionTesterCastSphere; cdecl; external libjoltc;
function JPH_VehicleCollisionTesterCastCylinder_Create(layer: TJPH_ObjectLayer; convexRadiusFraction: single): PJPH_VehicleCollisionTesterCastCylinder; cdecl; external libjoltc;

procedure JPH_VehicleControllerSettings_Destroy(settings: PJPH_VehicleControllerSettings); cdecl; external libjoltc;
function JPH_VehicleController_GetConstraint(controller: PJPH_VehicleController): PJPH_VehicleConstraint; cdecl; external libjoltc;

function JPH_WheelSettingsWV_Create: PJPH_WheelSettingsWV; cdecl; external libjoltc;
function JPH_WheelSettingsWV_GetInertia(settings: PJPH_WheelSettingsWV): single; cdecl; external libjoltc;
procedure JPH_WheelSettingsWV_SetInertia(settings: PJPH_WheelSettingsWV; value: single); cdecl; external libjoltc;
function JPH_WheelSettingsWV_GetAngularDamping(settings: PJPH_WheelSettingsWV): single; cdecl; external libjoltc;
procedure JPH_WheelSettingsWV_SetAngularDamping(settings: PJPH_WheelSettingsWV; value: single); cdecl; external libjoltc;
function JPH_WheelSettingsWV_GetMaxSteerAngle(settings: PJPH_WheelSettingsWV): single; cdecl; external libjoltc;
procedure JPH_WheelSettingsWV_SetMaxSteerAngle(settings: PJPH_WheelSettingsWV; value: single); cdecl; external libjoltc;
function JPH_WheelSettingsWV_GetLongitudinalFriction(settings: PJPH_WheelSettingsWV): PJPH_LinearCurve; cdecl; external libjoltc;
procedure JPH_WheelSettingsWV_SetLongitudinalFriction(settings: PJPH_WheelSettingsWV; value: PJPH_LinearCurve); cdecl; external libjoltc;
function JPH_WheelSettingsWV_GetLateralFriction(settings: PJPH_WheelSettingsWV): PJPH_LinearCurve; cdecl; external libjoltc;
procedure JPH_WheelSettingsWV_SetLateralFriction(settings: PJPH_WheelSettingsWV; value: PJPH_LinearCurve); cdecl; external libjoltc;
function JPH_WheelSettingsWV_GetMaxBrakeTorque(settings: PJPH_WheelSettingsWV): single; cdecl; external libjoltc;
procedure JPH_WheelSettingsWV_SetMaxBrakeTorque(settings: PJPH_WheelSettingsWV; value: single); cdecl; external libjoltc;
function JPH_WheelSettingsWV_GetMaxHandBrakeTorque(settings: PJPH_WheelSettingsWV): single; cdecl; external libjoltc;
procedure JPH_WheelSettingsWV_SetMaxHandBrakeTorque(settings: PJPH_WheelSettingsWV; value: single); cdecl; external libjoltc;
function JPH_WheelWV_Create(settings: PJPH_WheelSettingsWV): PJPH_WheelWV; cdecl; external libjoltc;
function JPH_WheelWV_GetSettings(wheel: PJPH_WheelWV): PJPH_WheelSettingsWV; cdecl; external libjoltc;
procedure JPH_WheelWV_ApplyTorque(wheel: PJPH_WheelWV; torque: single; deltaTime: single); cdecl; external libjoltc;
function JPH_WheeledVehicleControllerSettings_Create: PJPH_WheeledVehicleControllerSettings; cdecl; external libjoltc;
procedure JPH_WheeledVehicleControllerSettings_GetEngine(settings: PJPH_WheeledVehicleControllerSettings; result: PJPH_VehicleEngineSettings); cdecl; external libjoltc;
procedure JPH_WheeledVehicleControllerSettings_SetEngine(settings: PJPH_WheeledVehicleControllerSettings; value: PJPH_VehicleEngineSettings); cdecl; external libjoltc;
function JPH_WheeledVehicleControllerSettings_GetTransmission(settings: PJPH_WheeledVehicleControllerSettings): PJPH_VehicleTransmissionSettings; cdecl; external libjoltc;
procedure JPH_WheeledVehicleControllerSettings_SetTransmission(settings: PJPH_WheeledVehicleControllerSettings; value: PJPH_VehicleTransmissionSettings); cdecl; external libjoltc;
function JPH_WheeledVehicleControllerSettings_GetDifferentialsCount(settings: PJPH_WheeledVehicleControllerSettings): Tuint32_t; cdecl; external libjoltc;
procedure JPH_WheeledVehicleControllerSettings_SetDifferentialsCount(settings: PJPH_WheeledVehicleControllerSettings; count: Tuint32_t); cdecl; external libjoltc;
procedure JPH_WheeledVehicleControllerSettings_GetDifferential(settings: PJPH_WheeledVehicleControllerSettings; index: Tuint32_t; result: PJPH_VehicleDifferentialSettings); cdecl; external libjoltc;
procedure JPH_WheeledVehicleControllerSettings_SetDifferential(settings: PJPH_WheeledVehicleControllerSettings; index: Tuint32_t; value: PJPH_VehicleDifferentialSettings); cdecl; external libjoltc;
procedure JPH_WheeledVehicleControllerSettings_SetDifferentials(settings: PJPH_WheeledVehicleControllerSettings; values: PJPH_VehicleDifferentialSettings; count: Tuint32_t); cdecl; external libjoltc;
procedure JPH_WheeledVehicleControllerSettings_AddDifferential(settings: PJPH_WheeledVehicleControllerSettings; leftWheel: longint; rightWheel: longint); cdecl; external libjoltc;
function JPH_WheeledVehicleControllerSettings_GetDifferentialLimitedSlipRatio(settings: PJPH_WheeledVehicleControllerSettings): single; cdecl; external libjoltc;
procedure JPH_WheeledVehicleControllerSettings_SetDifferentialLimitedSlipRatio(settings: PJPH_WheeledVehicleControllerSettings; value: single); cdecl; external libjoltc;
procedure JPH_WheeledVehicleController_SetDriverInput(controller: PJPH_WheeledVehicleController; forward: single; right: single; brake: single; handBrake: single); cdecl; external libjoltc;
procedure JPH_WheeledVehicleController_SetForwardInput(controller: PJPH_WheeledVehicleController; forward: single); cdecl; external libjoltc;
function JPH_WheeledVehicleController_GetForwardInput(controller: PJPH_WheeledVehicleController): single; cdecl; external libjoltc;
procedure JPH_WheeledVehicleController_SetRightInput(controller: PJPH_WheeledVehicleController; rightRatio: single); cdecl; external libjoltc;
function JPH_WheeledVehicleController_GetRightInput(controller: PJPH_WheeledVehicleController): single; cdecl; external libjoltc;
procedure JPH_WheeledVehicleController_SetBrakeInput(controller: PJPH_WheeledVehicleController; brakeInput: single); cdecl; external libjoltc;
function JPH_WheeledVehicleController_GetBrakeInput(controller: PJPH_WheeledVehicleController): single; cdecl; external libjoltc;
procedure JPH_WheeledVehicleController_SetHandBrakeInput(controller: PJPH_WheeledVehicleController; handBrakeInput: single); cdecl; external libjoltc;
function JPH_WheeledVehicleController_GetHandBrakeInput(controller: PJPH_WheeledVehicleController): single; cdecl; external libjoltc;
function JPH_WheeledVehicleController_GetWheelSpeedAtClutch(controller: PJPH_WheeledVehicleController): single; cdecl; external libjoltc;
procedure JPH_WheeledVehicleController_SetTireMaxImpulseCallback(controller: PJPH_WheeledVehicleController; tireMaxImpulseCallback: TJPH_TireMaxImpulseCallback; userData: pointer); cdecl; external libjoltc;
function JPH_WheeledVehicleController_GetEngine(controller: PJPH_WheeledVehicleController): PJPH_VehicleEngine; cdecl; external libjoltc;
function JPH_WheeledVehicleController_GetTransmission(controller: PJPH_WheeledVehicleController): PJPH_VehicleTransmission; cdecl; external libjoltc;

type
  PJPH_VehicleTrack = type Pointer;

type
  PJPH_TrackSide = ^TJPH_TrackSide;
  TJPH_TrackSide = longint;
const
  JPH_TrackSide_Left = 0;
  JPH_TrackSide_Right = 1;

type
  PJPH_VehicleTrackSettings = ^TJPH_VehicleTrackSettings;
  TJPH_VehicleTrackSettings = record
    drivenWheel: Tuint32_t;
    wheels: Puint32_t;
    wheelsCount: Tuint32_t;
    inertia: single;
    angularDamping: single;
    maxBrakeTorque: single;
    differentialRatio: single;
  end;

procedure JPH_VehicleTrackSettings_Init(settings: PJPH_VehicleTrackSettings); cdecl; external libjoltc;
function JPH_VehicleTrack_GetAngularVelocity(track: PJPH_VehicleTrack): single; cdecl; external libjoltc;
procedure JPH_VehicleTrack_SetAngularVelocity(track: PJPH_VehicleTrack; velocity: single); cdecl; external libjoltc;
function JPH_VehicleTrack_GetDrivenWheel(track: PJPH_VehicleTrack): Tuint32_t; cdecl; external libjoltc;
function JPH_VehicleTrack_GetInertia(track: PJPH_VehicleTrack): single; cdecl; external libjoltc;
function JPH_VehicleTrack_GetAngularDamping(track: PJPH_VehicleTrack): single; cdecl; external libjoltc;
function JPH_VehicleTrack_GetMaxBrakeTorque(track: PJPH_VehicleTrack): single; cdecl; external libjoltc;
function JPH_VehicleTrack_GetDifferentialRatio(track: PJPH_VehicleTrack): single; cdecl; external libjoltc;
function JPH_TrackedVehicleController_GetTrack(controller: PJPH_TrackedVehicleController; side: TJPH_TrackSide): PJPH_VehicleTrack; cdecl; external libjoltc;

function JPH_WheelSettingsTV_Create: PJPH_WheelSettingsTV; cdecl; external libjoltc;
function JPH_WheelSettingsTV_GetLongitudinalFriction(settings: PJPH_WheelSettingsTV): single; cdecl; external libjoltc;
procedure JPH_WheelSettingsTV_SetLongitudinalFriction(settings: PJPH_WheelSettingsTV; value: single); cdecl; external libjoltc;
function JPH_WheelSettingsTV_GetLateralFriction(settings: PJPH_WheelSettingsTV): single; cdecl; external libjoltc;
procedure JPH_WheelSettingsTV_SetLateralFriction(settings: PJPH_WheelSettingsTV; value: single); cdecl; external libjoltc;
function JPH_WheelTV_Create(settings: PJPH_WheelSettingsTV): PJPH_WheelTV; cdecl; external libjoltc;
function JPH_WheelTV_GetSettings(wheel: PJPH_WheelTV): PJPH_WheelSettingsTV; cdecl; external libjoltc;
function JPH_TrackedVehicleControllerSettings_Create: PJPH_TrackedVehicleControllerSettings; cdecl; external libjoltc;
procedure JPH_TrackedVehicleControllerSettings_GetEngine(settings: PJPH_TrackedVehicleControllerSettings; result: PJPH_VehicleEngineSettings); cdecl; external libjoltc;
procedure JPH_TrackedVehicleControllerSettings_SetEngine(settings: PJPH_TrackedVehicleControllerSettings; value: PJPH_VehicleEngineSettings); cdecl; external libjoltc;
function JPH_TrackedVehicleControllerSettings_GetTransmission(settings: PJPH_TrackedVehicleControllerSettings): PJPH_VehicleTransmissionSettings; cdecl; external libjoltc;
procedure JPH_TrackedVehicleControllerSettings_SetTransmission(settings: PJPH_TrackedVehicleControllerSettings; value: PJPH_VehicleTransmissionSettings); cdecl; external libjoltc;
procedure JPH_TrackedVehicleControllerSettings_SetTrack(settings: PJPH_TrackedVehicleControllerSettings; index: Tuint32_t; track: PJPH_VehicleTrackSettings); cdecl; external libjoltc;
procedure JPH_TrackedVehicleController_SetDriverInput(controller: PJPH_TrackedVehicleController; forward: single; leftRatio: single; rightRatio: single; brake: single); cdecl; external libjoltc;
function JPH_TrackedVehicleController_GetForwardInput(controller: PJPH_TrackedVehicleController): single; cdecl; external libjoltc;
procedure JPH_TrackedVehicleController_SetForwardInput(controller: PJPH_TrackedVehicleController; value: single); cdecl; external libjoltc;
function JPH_TrackedVehicleController_GetLeftRatio(controller: PJPH_TrackedVehicleController): single; cdecl; external libjoltc;
procedure JPH_TrackedVehicleController_SetLeftRatio(controller: PJPH_TrackedVehicleController; value: single); cdecl; external libjoltc;
function JPH_TrackedVehicleController_GetRightRatio(controller: PJPH_TrackedVehicleController): single; cdecl; external libjoltc;
procedure JPH_TrackedVehicleController_SetRightRatio(controller: PJPH_TrackedVehicleController; value: single); cdecl; external libjoltc;
function JPH_TrackedVehicleController_GetBrakeInput(controller: PJPH_TrackedVehicleController): single; cdecl; external libjoltc;
procedure JPH_TrackedVehicleController_SetBrakeInput(controller: PJPH_TrackedVehicleController; value: single); cdecl; external libjoltc;
function JPH_TrackedVehicleController_GetEngine(controller: PJPH_TrackedVehicleController): PJPH_VehicleEngine; cdecl; external libjoltc;
function JPH_TrackedVehicleController_GetTransmission(controller: PJPH_TrackedVehicleController): PJPH_VehicleTransmission; cdecl; external libjoltc;

function JPH_MotorcycleControllerSettings_Create: PJPH_MotorcycleControllerSettings; cdecl; external libjoltc;
function JPH_MotorcycleControllerSettings_GetMaxLeanAngle(settings: PJPH_MotorcycleControllerSettings): single; cdecl; external libjoltc;
procedure JPH_MotorcycleControllerSettings_SetMaxLeanAngle(settings: PJPH_MotorcycleControllerSettings; value: single); cdecl; external libjoltc;
function JPH_MotorcycleControllerSettings_GetLeanSpringConstant(settings: PJPH_MotorcycleControllerSettings): single; cdecl; external libjoltc;
procedure JPH_MotorcycleControllerSettings_SetLeanSpringConstant(settings: PJPH_MotorcycleControllerSettings; value: single); cdecl; external libjoltc;
function JPH_MotorcycleControllerSettings_GetLeanSpringDamping(settings: PJPH_MotorcycleControllerSettings): single; cdecl; external libjoltc;
procedure JPH_MotorcycleControllerSettings_SetLeanSpringDamping(settings: PJPH_MotorcycleControllerSettings; value: single); cdecl; external libjoltc;
function JPH_MotorcycleControllerSettings_GetLeanSpringIntegrationCoefficient(settings: PJPH_MotorcycleControllerSettings): single; cdecl; external libjoltc;
procedure JPH_MotorcycleControllerSettings_SetLeanSpringIntegrationCoefficient(settings: PJPH_MotorcycleControllerSettings; value: single); cdecl; external libjoltc;
function JPH_MotorcycleControllerSettings_GetLeanSpringIntegrationCoefficientDecay(settings: PJPH_MotorcycleControllerSettings): single; cdecl; external libjoltc;
procedure JPH_MotorcycleControllerSettings_SetLeanSpringIntegrationCoefficientDecay(settings: PJPH_MotorcycleControllerSettings; value: single); cdecl; external libjoltc;
function JPH_MotorcycleControllerSettings_GetLeanSmoothingFactor(settings: PJPH_MotorcycleControllerSettings): single; cdecl; external libjoltc;
procedure JPH_MotorcycleControllerSettings_SetLeanSmoothingFactor(settings: PJPH_MotorcycleControllerSettings; value: single); cdecl; external libjoltc;
function JPH_MotorcycleController_GetWheelBase(controller: PJPH_MotorcycleController): single; cdecl; external libjoltc;
function JPH_MotorcycleController_IsLeanControllerEnabled(controller: PJPH_MotorcycleController): boolean; cdecl; external libjoltc;
procedure JPH_MotorcycleController_EnableLeanController(controller: PJPH_MotorcycleController; value: boolean); cdecl; external libjoltc;
function JPH_MotorcycleController_IsLeanSteeringLimitEnabled(controller: PJPH_MotorcycleController): boolean; cdecl; external libjoltc;
procedure JPH_MotorcycleController_EnableLeanSteeringLimit(controller: PJPH_MotorcycleController; value: boolean); cdecl; external libjoltc;
function JPH_MotorcycleController_GetLeanSpringConstant(controller: PJPH_MotorcycleController): single; cdecl; external libjoltc;
procedure JPH_MotorcycleController_SetLeanSpringConstant(controller: PJPH_MotorcycleController; value: single); cdecl; external libjoltc;
function JPH_MotorcycleController_GetLeanSpringDamping(controller: PJPH_MotorcycleController): single; cdecl; external libjoltc;
procedure JPH_MotorcycleController_SetLeanSpringDamping(controller: PJPH_MotorcycleController; value: single); cdecl; external libjoltc;
function JPH_MotorcycleController_GetLeanSpringIntegrationCoefficient(controller: PJPH_MotorcycleController): single; cdecl; external libjoltc;
procedure JPH_MotorcycleController_SetLeanSpringIntegrationCoefficient(controller: PJPH_MotorcycleController; value: single); cdecl; external libjoltc;
function JPH_MotorcycleController_GetLeanSpringIntegrationCoefficientDecay(controller: PJPH_MotorcycleController): single; cdecl; external libjoltc;
procedure JPH_MotorcycleController_SetLeanSpringIntegrationCoefficientDecay(controller: PJPH_MotorcycleController; value: single); cdecl; external libjoltc;
function JPH_MotorcycleController_GetLeanSmoothingFactor(controller: PJPH_MotorcycleController): single; cdecl; external libjoltc;
procedure JPH_MotorcycleController_SetLeanSmoothingFactor(controller: PJPH_MotorcycleController; value: single); cdecl; external libjoltc;

function JPH_LinearCurve_Create: PJPH_LinearCurve; cdecl; external libjoltc;
procedure JPH_LinearCurve_Destroy(curve: PJPH_LinearCurve); cdecl; external libjoltc;
procedure JPH_LinearCurve_Clear(curve: PJPH_LinearCurve); cdecl; external libjoltc;
procedure JPH_LinearCurve_Reserve(curve: PJPH_LinearCurve; numPoints: Tuint32_t); cdecl; external libjoltc;
procedure JPH_LinearCurve_AddPoint(curve: PJPH_LinearCurve; x: single; y: single); cdecl; external libjoltc;
procedure JPH_LinearCurve_Sort(curve: PJPH_LinearCurve); cdecl; external libjoltc;
function JPH_LinearCurve_GetMinX(curve: PJPH_LinearCurve): single; cdecl; external libjoltc;
function JPH_LinearCurve_GetMaxX(curve: PJPH_LinearCurve): single; cdecl; external libjoltc;
function JPH_LinearCurve_GetValue(curve: PJPH_LinearCurve; x: single): single; cdecl; external libjoltc;
function JPH_LinearCurve_GetPointCount(curve: PJPH_LinearCurve): Tuint32_t; cdecl; external libjoltc;
procedure JPH_LinearCurve_GetPoint(curve: PJPH_LinearCurve; index: Tuint32_t; result: PJPH_Point); cdecl; external libjoltc;
procedure JPH_LinearCurve_GetPoints(curve: PJPH_LinearCurve; points: PJPH_Point; count: Puint32_t); cdecl; external libjoltc;

function JPH_TempAllocator_CreateDefault: PJPH_TempAllocator; cdecl; external libjoltc;
function JPH_TempAllocatorImpl_Create(size: Tuint32_t): PJPH_TempAllocator; cdecl; external libjoltc;
function JPH_TempAllocatorImplWithMallocFallback_Create(size: Tuint32_t): PJPH_TempAllocator; cdecl; external libjoltc;
function JPH_TempAllocatorMalloc_Create: PJPH_TempAllocator; cdecl; external libjoltc;
procedure JPH_TempAllocator_Destroy(allocator: PJPH_TempAllocator); cdecl; external libjoltc;

function JPH_PhysicsSystem_Update2(system: PJPH_PhysicsSystem; deltaTime: single; collisionSteps: longint; tempAllocator: PJPH_TempAllocator; jobSystem: PJPH_JobSystem): TJPH_PhysicsUpdateError; cdecl; external libjoltc;

type
  PJPH_SoftBodyValidateResult = ^TJPH_SoftBodyValidateResult;
  TJPH_SoftBodyValidateResult = longint;
const
  JPH_SoftBodyValidateResult_AcceptContact = 0;
  JPH_SoftBodyValidateResult_RejectContact = 1;
  _JPH_SoftBodyValidateResult_Count = 2;
  _JPH_SoftBodyValidateResult_Force32 = $7fffffff;

type
  PJPH_SoftBodyBendType = ^TJPH_SoftBodyBendType;
  TJPH_SoftBodyBendType = longint;
const
  JPH_SoftBodyBendType_None = 0;
  JPH_SoftBodyBendType_Distance = 1;
  JPH_SoftBodyBendType_Dihedral = 2;

type
  PJPH_SoftBodyLRAType = ^TJPH_SoftBodyLRAType;
  TJPH_SoftBodyLRAType = longint;
const
  JPH_SoftBodyLRAType_None = 0;
  JPH_SoftBodyLRAType_EuclideanDistance = 1;
  JPH_SoftBodyLRAType_GeodesicDistance = 2;

type
  PJPH_SoftVertex = ^TJPH_SoftVertex;
  TJPH_SoftVertex = record
    position: TJPH_Vec3;
    velocity: TJPH_Vec3;
    invMass: single;
  end;

  PJPH_SoftFace = ^TJPH_SoftFace;
  TJPH_SoftFace = record
    vertex1: Tuint32_t;
    vertex2: Tuint32_t;
    vertex3: Tuint32_t;
    materialIndex: Tuint32_t;
  end;

  PJPH_SoftBodyVertexAttributes = ^TJPH_SoftBodyVertexAttributes;
  TJPH_SoftBodyVertexAttributes = record
    compliance: single;
    shearCompliance: single;
    bendCompliance: single;
    lraType: TJPH_SoftBodyLRAType;
    lraMaxDistanceMultiplier: single;
  end;

  PJPH_SoftEdge = ^TJPH_SoftEdge;
  TJPH_SoftEdge = record
    vertex1: Tuint32_t;
    vertex2: Tuint32_t;
    restLength: single;
    compliance: single;
  end;

  PJPH_SoftDihedralBend = ^TJPH_SoftDihedralBend;
  TJPH_SoftDihedralBend = record
    vertex1: Tuint32_t;
    vertex2: Tuint32_t;
    vertex3: Tuint32_t;
    vertex4: Tuint32_t;
    compliance: single;
    initialAngle: single;
  end;

  PJPH_SoftVolume = ^TJPH_SoftVolume;
  TJPH_SoftVolume = record
    vertex1: Tuint32_t;
    vertex2: Tuint32_t;
    vertex3: Tuint32_t;
    vertex4: Tuint32_t;
    sixRestVolume: single;
    compliance: single;
  end;

  PJPH_SoftInvBind = ^TJPH_SoftInvBind;
  TJPH_SoftInvBind = record
    jointIndex: Tuint32_t;
    invBind: TJPH_Mat4;
  end;

  PJPH_SoftSkinWeight = ^TJPH_SoftSkinWeight;
  TJPH_SoftSkinWeight = record
    invBindIndex: Tuint32_t;
    weight: single;
  end;

  PJPH_SoftSkinned = ^TJPH_SoftSkinned;
  TJPH_SoftSkinned = record
    vertex: Tuint32_t;
    weights: array[0..3] of TJPH_SoftSkinWeight;
    maxDistance: single;
    backStopDistance: single;
    backStopRadius: single;
    normalInfo: Tuint32_t;
  end;

  PJPH_SoftLRA = ^TJPH_SoftLRA;
  TJPH_SoftLRA = record
    vertex1: Tuint32_t;
    vertex2: Tuint32_t;
    maxDistance: single;
  end;

  PJPH_SoftRodStretchShear = ^TJPH_SoftRodStretchShear;
  TJPH_SoftRodStretchShear = record
    vertex1: Tuint32_t;
    vertex2: Tuint32_t;
    length: single;
    invMass: single;
    compliance: single;
    bishop: TJPH_Quat;
  end;

  PJPH_SoftRodBendTwist = ^TJPH_SoftRodBendTwist;
  TJPH_SoftRodBendTwist = record
    rod1: Tuint32_t;
    rod2: Tuint32_t;
    compliance: single;
    omega0: TJPH_Quat;
  end;

  PJPH_SoftBodyVertex = ^TJPH_SoftBodyVertex;
  TJPH_SoftBodyVertex = record
    previousPosition: TJPH_Vec3;
    position: TJPH_Vec3;
    velocity: TJPH_Vec3;
    collisionPlane: TJPH_Plane;
    collidingShapeIndex: Tint32_t;
    hasContact: boolean;
    largestPenetration: single;
    invMass: single;
  end;

  PJPH_SoftBodyContactSettings = ^TJPH_SoftBodyContactSettings;
  TJPH_SoftBodyContactSettings = record
    invMassScale1: single;
    invMassScale2: single;
    invInertiaScale2: single;
    isSensor: boolean;
  end;

function JPH_SoftBodySharedSettings_Create: PJPH_SoftBodySharedSettings; cdecl; external libjoltc;
function JPH_SoftBodySharedSettings_CreateCube(gridSize: Tuint32_t; gridSpacing: single): PJPH_SoftBodySharedSettings; cdecl; external libjoltc;
function JPH_SoftBodySharedSettings_Clone(settings: PJPH_SoftBodySharedSettings): PJPH_SoftBodySharedSettings; cdecl; external libjoltc;
procedure JPH_SoftBodySharedSettings_Destroy(settings: PJPH_SoftBodySharedSettings); cdecl; external libjoltc;
procedure JPH_SoftBodySharedSettings_AddVertex(settings: PJPH_SoftBodySharedSettings; vertex: PJPH_SoftVertex); cdecl; external libjoltc;
procedure JPH_SoftBodySharedSettings_AddVertices(settings: PJPH_SoftBodySharedSettings; vertices: PJPH_SoftVertex; count: Tuint32_t); cdecl; external libjoltc;
function JPH_SoftBodySharedSettings_RemoveVertex(settings: PJPH_SoftBodySharedSettings; index: Tuint32_t): boolean; cdecl; external libjoltc;
function JPH_SoftBodySharedSettings_GetVertexCount(settings: PJPH_SoftBodySharedSettings): Tuint32_t; cdecl; external libjoltc;
function JPH_SoftBodySharedSettings_GetVertex(settings: PJPH_SoftBodySharedSettings; index: Tuint32_t; outVertex: PJPH_SoftVertex): boolean; cdecl; external libjoltc;
procedure JPH_SoftBodySharedSettings_AddFace(settings: PJPH_SoftBodySharedSettings; face: PJPH_SoftFace); cdecl; external libjoltc;
procedure JPH_SoftBodySharedSettings_AddFaces(settings: PJPH_SoftBodySharedSettings; faces: PJPH_SoftFace; count: Tuint32_t); cdecl; external libjoltc;
function JPH_SoftBodySharedSettings_RemoveFace(settings: PJPH_SoftBodySharedSettings; index: Tuint32_t): boolean; cdecl; external libjoltc;
function JPH_SoftBodySharedSettings_GetFaceCount(settings: PJPH_SoftBodySharedSettings): Tuint32_t; cdecl; external libjoltc;
function JPH_SoftBodySharedSettings_GetFace(settings: PJPH_SoftBodySharedSettings; index: Tuint32_t; outFace: PJPH_SoftFace): boolean; cdecl; external libjoltc;
procedure JPH_SoftBodySharedSettings_CreateConstraints(settings: PJPH_SoftBodySharedSettings; compliance: single; bendType: TJPH_SoftBodyBendType); cdecl; external libjoltc;
procedure JPH_SoftBodySharedSettings_CreateConstraints2(settings: PJPH_SoftBodySharedSettings; attributes: PJPH_SoftBodyVertexAttributes; attributeCount: Tuint32_t; bendType: TJPH_SoftBodyBendType; angleTolerance: single); cdecl; external libjoltc;
procedure JPH_SoftBodySharedSettings_CalculateEdgeLengths(settings: PJPH_SoftBodySharedSettings); cdecl; external libjoltc;
procedure JPH_SoftBodySharedSettings_CalculateRodProperties(settings: PJPH_SoftBodySharedSettings); cdecl; external libjoltc;
procedure JPH_SoftBodySharedSettings_CalculateLRALengths(settings: PJPH_SoftBodySharedSettings; maxDistanceMultiplier: single); cdecl; external libjoltc;
procedure JPH_SoftBodySharedSettings_CalculateBendConstraintConstants(settings: PJPH_SoftBodySharedSettings); cdecl; external libjoltc;
procedure JPH_SoftBodySharedSettings_CalculateVolumeConstraintVolumes(settings: PJPH_SoftBodySharedSettings); cdecl; external libjoltc;
procedure JPH_SoftBodySharedSettings_CalculateSkinnedConstraintNormals(settings: PJPH_SoftBodySharedSettings); cdecl; external libjoltc;
procedure JPH_SoftBodySharedSettings_Optimize(settings: PJPH_SoftBodySharedSettings); cdecl; external libjoltc;
procedure JPH_SoftBodySharedSettings_AddEdgeConstraint(settings: PJPH_SoftBodySharedSettings; edge: PJPH_SoftEdge); cdecl; external libjoltc;
function JPH_SoftBodySharedSettings_GetEdgeConstraintCount(settings: PJPH_SoftBodySharedSettings): Tuint32_t; cdecl; external libjoltc;
function JPH_SoftBodySharedSettings_GetEdgeConstraint(settings: PJPH_SoftBodySharedSettings; index: Tuint32_t; outEdge: PJPH_SoftEdge): boolean; cdecl; external libjoltc;
function JPH_SoftBodySharedSettings_SetEdgeRestLength(settings: PJPH_SoftBodySharedSettings; index: Tuint32_t; restLength: single): boolean; cdecl; external libjoltc;
procedure JPH_SoftBodySharedSettings_AddDihedralBendConstraint(settings: PJPH_SoftBodySharedSettings; bend: PJPH_SoftDihedralBend); cdecl; external libjoltc;
function JPH_SoftBodySharedSettings_GetDihedralBendConstraintCount(settings: PJPH_SoftBodySharedSettings): Tuint32_t; cdecl; external libjoltc;
function JPH_SoftBodySharedSettings_GetDihedralBendConstraint(settings: PJPH_SoftBodySharedSettings; index: Tuint32_t; outBend: PJPH_SoftDihedralBend): boolean; cdecl; external libjoltc;
procedure JPH_SoftBodySharedSettings_AddVolumeConstraint(settings: PJPH_SoftBodySharedSettings; volume: PJPH_SoftVolume); cdecl; external libjoltc;
function JPH_SoftBodySharedSettings_GetVolumeConstraintCount(settings: PJPH_SoftBodySharedSettings): Tuint32_t; cdecl; external libjoltc;
function JPH_SoftBodySharedSettings_GetVolumeConstraint(settings: PJPH_SoftBodySharedSettings; index: Tuint32_t; outVolume: PJPH_SoftVolume): boolean; cdecl; external libjoltc;
procedure JPH_SoftBodySharedSettings_AddLRAConstraint(settings: PJPH_SoftBodySharedSettings; lra: PJPH_SoftLRA); cdecl; external libjoltc;
function JPH_SoftBodySharedSettings_GetLRAConstraintCount(settings: PJPH_SoftBodySharedSettings): Tuint32_t; cdecl; external libjoltc;
function JPH_SoftBodySharedSettings_GetLRAConstraint(settings: PJPH_SoftBodySharedSettings; index: Tuint32_t; outLRA: PJPH_SoftLRA): boolean; cdecl; external libjoltc;
procedure JPH_SoftBodySharedSettings_AddInvBind(settings: PJPH_SoftBodySharedSettings; invBind: PJPH_SoftInvBind); cdecl; external libjoltc;
function JPH_SoftBodySharedSettings_GetInvBindCount(settings: PJPH_SoftBodySharedSettings): Tuint32_t; cdecl; external libjoltc;
function JPH_SoftBodySharedSettings_GetInvBind(settings: PJPH_SoftBodySharedSettings; index: Tuint32_t; outInvBind: PJPH_SoftInvBind): boolean; cdecl; external libjoltc;
procedure JPH_SoftBodySharedSettings_AddSkinnedConstraint(settings: PJPH_SoftBodySharedSettings; skinned: PJPH_SoftSkinned); cdecl; external libjoltc;
function JPH_SoftBodySharedSettings_GetSkinnedConstraintCount(settings: PJPH_SoftBodySharedSettings): Tuint32_t; cdecl; external libjoltc;
function JPH_SoftBodySharedSettings_GetSkinnedConstraint(settings: PJPH_SoftBodySharedSettings; index: Tuint32_t; outSkinned: PJPH_SoftSkinned): boolean; cdecl; external libjoltc;
procedure JPH_SoftBodySharedSettings_AddRodStretchShearConstraint(settings: PJPH_SoftBodySharedSettings; rod: PJPH_SoftRodStretchShear); cdecl; external libjoltc;
function JPH_SoftBodySharedSettings_GetRodStretchShearConstraintCount(settings: PJPH_SoftBodySharedSettings): Tuint32_t; cdecl; external libjoltc;
function JPH_SoftBodySharedSettings_GetRodStretchShearConstraint(settings: PJPH_SoftBodySharedSettings; index: Tuint32_t; outRod: PJPH_SoftRodStretchShear): boolean; cdecl; external libjoltc;
procedure JPH_SoftBodySharedSettings_AddRodBendTwistConstraint(settings: PJPH_SoftBodySharedSettings; rod: PJPH_SoftRodBendTwist); cdecl; external libjoltc;
function JPH_SoftBodySharedSettings_GetRodBendTwistConstraintCount(settings: PJPH_SoftBodySharedSettings): Tuint32_t; cdecl; external libjoltc;
function JPH_SoftBodySharedSettings_GetRodBendTwistConstraint(settings: PJPH_SoftBodySharedSettings; index: Tuint32_t; outRod: PJPH_SoftRodBendTwist): boolean; cdecl; external libjoltc;

function JPH_SoftBodyCreationSettings_Create: PJPH_SoftBodyCreationSettings; cdecl; external libjoltc;
function JPH_SoftBodyCreationSettings_Create2(settings: PJPH_SoftBodySharedSettings; position: PJPH_RVec3; rotation: PJPH_Quat; objectLayer: TJPH_ObjectLayer): PJPH_SoftBodyCreationSettings; cdecl; external libjoltc;
procedure JPH_SoftBodyCreationSettings_Destroy(settings: PJPH_SoftBodyCreationSettings); cdecl; external libjoltc;
function JPH_SoftBodyCreationSettings_GetSettings(settings: PJPH_SoftBodyCreationSettings): PJPH_SoftBodySharedSettings; cdecl; external libjoltc;
procedure JPH_SoftBodyCreationSettings_SetSettings(settings: PJPH_SoftBodyCreationSettings; sharedSettings: PJPH_SoftBodySharedSettings); cdecl; external libjoltc;
procedure JPH_SoftBodyCreationSettings_GetPosition(settings: PJPH_SoftBodyCreationSettings; result: PJPH_RVec3); cdecl; external libjoltc;
procedure JPH_SoftBodyCreationSettings_SetPosition(settings: PJPH_SoftBodyCreationSettings; value: PJPH_RVec3); cdecl; external libjoltc;
procedure JPH_SoftBodyCreationSettings_GetRotation(settings: PJPH_SoftBodyCreationSettings; result: PJPH_Quat); cdecl; external libjoltc;
procedure JPH_SoftBodyCreationSettings_SetRotation(settings: PJPH_SoftBodyCreationSettings; value: PJPH_Quat); cdecl; external libjoltc;
function JPH_SoftBodyCreationSettings_GetUserData(settings: PJPH_SoftBodyCreationSettings): Tuint64_t; cdecl; external libjoltc;
procedure JPH_SoftBodyCreationSettings_SetUserData(settings: PJPH_SoftBodyCreationSettings; userData: Tuint64_t); cdecl; external libjoltc;
function JPH_SoftBodyCreationSettings_GetObjectLayer(settings: PJPH_SoftBodyCreationSettings): TJPH_ObjectLayer; cdecl; external libjoltc;
procedure JPH_SoftBodyCreationSettings_SetObjectLayer(settings: PJPH_SoftBodyCreationSettings; value: TJPH_ObjectLayer); cdecl; external libjoltc;
procedure JPH_SoftBodyCreationSettings_GetCollisionGroup(settings: PJPH_SoftBodyCreationSettings; result: PJPH_CollisionGroup); cdecl; external libjoltc;
procedure JPH_SoftBodyCreationSettings_SetCollisionGroup(settings: PJPH_SoftBodyCreationSettings; group: PJPH_CollisionGroup); cdecl; external libjoltc;
function JPH_SoftBodyCreationSettings_GetNumIterations(settings: PJPH_SoftBodyCreationSettings): Tuint32_t; cdecl; external libjoltc;
procedure JPH_SoftBodyCreationSettings_SetNumIterations(settings: PJPH_SoftBodyCreationSettings; iterations: Tuint32_t); cdecl; external libjoltc;
function JPH_SoftBodyCreationSettings_GetLinearDamping(settings: PJPH_SoftBodyCreationSettings): single; cdecl; external libjoltc;
procedure JPH_SoftBodyCreationSettings_SetLinearDamping(settings: PJPH_SoftBodyCreationSettings; value: single); cdecl; external libjoltc;
function JPH_SoftBodyCreationSettings_GetMaxLinearVelocity(settings: PJPH_SoftBodyCreationSettings): single; cdecl; external libjoltc;
procedure JPH_SoftBodyCreationSettings_SetMaxLinearVelocity(settings: PJPH_SoftBodyCreationSettings; value: single); cdecl; external libjoltc;
function JPH_SoftBodyCreationSettings_GetRestitution(settings: PJPH_SoftBodyCreationSettings): single; cdecl; external libjoltc;
procedure JPH_SoftBodyCreationSettings_SetRestitution(settings: PJPH_SoftBodyCreationSettings; value: single); cdecl; external libjoltc;
function JPH_SoftBodyCreationSettings_GetFriction(settings: PJPH_SoftBodyCreationSettings): single; cdecl; external libjoltc;
procedure JPH_SoftBodyCreationSettings_SetFriction(settings: PJPH_SoftBodyCreationSettings; value: single); cdecl; external libjoltc;
function JPH_SoftBodyCreationSettings_GetPressure(settings: PJPH_SoftBodyCreationSettings): single; cdecl; external libjoltc;
procedure JPH_SoftBodyCreationSettings_SetPressure(settings: PJPH_SoftBodyCreationSettings; value: single); cdecl; external libjoltc;
function JPH_SoftBodyCreationSettings_GetGravityFactor(settings: PJPH_SoftBodyCreationSettings): single; cdecl; external libjoltc;
procedure JPH_SoftBodyCreationSettings_SetGravityFactor(settings: PJPH_SoftBodyCreationSettings; value: single); cdecl; external libjoltc;
function JPH_SoftBodyCreationSettings_GetVertexRadius(settings: PJPH_SoftBodyCreationSettings): single; cdecl; external libjoltc;
procedure JPH_SoftBodyCreationSettings_SetVertexRadius(settings: PJPH_SoftBodyCreationSettings; value: single); cdecl; external libjoltc;
function JPH_SoftBodyCreationSettings_GetUpdatePosition(settings: PJPH_SoftBodyCreationSettings): boolean; cdecl; external libjoltc;
procedure JPH_SoftBodyCreationSettings_SetUpdatePosition(settings: PJPH_SoftBodyCreationSettings; value: boolean); cdecl; external libjoltc;
function JPH_SoftBodyCreationSettings_GetMakeRotationIdentity(settings: PJPH_SoftBodyCreationSettings): boolean; cdecl; external libjoltc;
procedure JPH_SoftBodyCreationSettings_SetMakeRotationIdentity(settings: PJPH_SoftBodyCreationSettings; value: boolean); cdecl; external libjoltc;
function JPH_SoftBodyCreationSettings_GetAllowSleeping(settings: PJPH_SoftBodyCreationSettings): boolean; cdecl; external libjoltc;
procedure JPH_SoftBodyCreationSettings_SetAllowSleeping(settings: PJPH_SoftBodyCreationSettings; value: boolean); cdecl; external libjoltc;
function JPH_SoftBodyCreationSettings_GetFacesDoubleSided(settings: PJPH_SoftBodyCreationSettings): boolean; cdecl; external libjoltc;
procedure JPH_SoftBodyCreationSettings_SetFacesDoubleSided(settings: PJPH_SoftBodyCreationSettings; value: boolean); cdecl; external libjoltc;

function JPH_Body_GetSoftBodyMotionProperties(body: PJPH_Body): PJPH_SoftBodyMotionProperties; cdecl; external libjoltc;
function JPH_SoftBodyMotionProperties_GetSettings(properties: PJPH_SoftBodyMotionProperties): PJPH_SoftBodySharedSettings; cdecl; external libjoltc;
function JPH_SoftBodyMotionProperties_GetVertexCount(properties: PJPH_SoftBodyMotionProperties): Tuint32_t; cdecl; external libjoltc;
function JPH_SoftBodyMotionProperties_GetVertex(properties: PJPH_SoftBodyMotionProperties; index: Tuint32_t; outVertex: PJPH_SoftBodyVertex): boolean; cdecl; external libjoltc;
function JPH_SoftBodyMotionProperties_GetVertexPosition(properties: PJPH_SoftBodyMotionProperties; index: Tuint32_t; outPosition: PJPH_Vec3): boolean; cdecl; external libjoltc;
function JPH_SoftBodyMotionProperties_GetVertexVelocity(properties: PJPH_SoftBodyMotionProperties; index: Tuint32_t; outVelocity: PJPH_Vec3): boolean; cdecl; external libjoltc;
function JPH_SoftBodyMotionProperties_SetVertexVelocity(properties: PJPH_SoftBodyMotionProperties; index: Tuint32_t; velocity: PJPH_Vec3): boolean; cdecl; external libjoltc;
function JPH_SoftBodyMotionProperties_GetVertexInvMass(properties: PJPH_SoftBodyMotionProperties; index: Tuint32_t; outInvMass: Psingle): boolean; cdecl; external libjoltc;
function JPH_SoftBodyMotionProperties_SetVertexInvMass(properties: PJPH_SoftBodyMotionProperties; index: Tuint32_t; invMass: single): boolean; cdecl; external libjoltc;
procedure JPH_SoftBodyMotionProperties_GetVertexPositions(properties: PJPH_SoftBodyMotionProperties; outPositions: PJPH_Vec3; capacity: Tuint32_t; outCount: Puint32_t); cdecl; external libjoltc;
function JPH_SoftBodyMotionProperties_GetFaceCount(properties: PJPH_SoftBodyMotionProperties): Tuint32_t; cdecl; external libjoltc;
function JPH_SoftBodyMotionProperties_GetFace(properties: PJPH_SoftBodyMotionProperties; index: Tuint32_t; outFace: PJPH_SoftFace): boolean; cdecl; external libjoltc;
function JPH_SoftBodyMotionProperties_GetNumIterations(properties: PJPH_SoftBodyMotionProperties): Tuint32_t; cdecl; external libjoltc;
procedure JPH_SoftBodyMotionProperties_SetNumIterations(properties: PJPH_SoftBodyMotionProperties; iterations: Tuint32_t); cdecl; external libjoltc;
function JPH_SoftBodyMotionProperties_GetPressure(properties: PJPH_SoftBodyMotionProperties): single; cdecl; external libjoltc;
procedure JPH_SoftBodyMotionProperties_SetPressure(properties: PJPH_SoftBodyMotionProperties; pressure: single); cdecl; external libjoltc;
function JPH_SoftBodyMotionProperties_GetUpdatePosition(properties: PJPH_SoftBodyMotionProperties): boolean; cdecl; external libjoltc;
procedure JPH_SoftBodyMotionProperties_SetUpdatePosition(properties: PJPH_SoftBodyMotionProperties; updatePosition: boolean); cdecl; external libjoltc;
function JPH_SoftBodyMotionProperties_GetFacesDoubleSided(properties: PJPH_SoftBodyMotionProperties): boolean; cdecl; external libjoltc;
procedure JPH_SoftBodyMotionProperties_SetFacesDoubleSided(properties: PJPH_SoftBodyMotionProperties; facesDoubleSided: boolean); cdecl; external libjoltc;
function JPH_SoftBodyMotionProperties_GetEnableSkinConstraints(properties: PJPH_SoftBodyMotionProperties): boolean; cdecl; external libjoltc;
procedure JPH_SoftBodyMotionProperties_SetEnableSkinConstraints(properties: PJPH_SoftBodyMotionProperties; enabled: boolean); cdecl; external libjoltc;
function JPH_SoftBodyMotionProperties_GetSkinnedMaxDistanceMultiplier(properties: PJPH_SoftBodyMotionProperties): single; cdecl; external libjoltc;
procedure JPH_SoftBodyMotionProperties_SetSkinnedMaxDistanceMultiplier(properties: PJPH_SoftBodyMotionProperties; multiplier: single); cdecl; external libjoltc;
function JPH_SoftBodyMotionProperties_GetVertexRadius(properties: PJPH_SoftBodyMotionProperties): single; cdecl; external libjoltc;
procedure JPH_SoftBodyMotionProperties_SetVertexRadius(properties: PJPH_SoftBodyMotionProperties; radius: single); cdecl; external libjoltc;
procedure JPH_SoftBodyMotionProperties_GetLocalBounds(properties: PJPH_SoftBodyMotionProperties; result: PJPH_AABox); cdecl; external libjoltc;
function JPH_SoftBodyMotionProperties_GetVolume(properties: PJPH_SoftBodyMotionProperties): single; cdecl; external libjoltc;
procedure JPH_SoftBodyMotionProperties_CalculateMassAndInertia(properties: PJPH_SoftBodyMotionProperties); cdecl; external libjoltc;
function JPH_SoftBodyMotionProperties_GetRodCount(properties: PJPH_SoftBodyMotionProperties): Tuint32_t; cdecl; external libjoltc;
function JPH_SoftBodyMotionProperties_GetRodRotation(properties: PJPH_SoftBodyMotionProperties; index: Tuint32_t; result: PJPH_Quat): boolean; cdecl; external libjoltc;
function JPH_SoftBodyMotionProperties_GetRodAngularVelocity(properties: PJPH_SoftBodyMotionProperties; index: Tuint32_t; result: PJPH_Vec3): boolean; cdecl; external libjoltc;
procedure JPH_SoftBodyMotionProperties_SkinVertices(properties: PJPH_SoftBodyMotionProperties; centerOfMassTransform: PJPH_RMat4; jointMatrices: PJPH_Mat4; jointCount: Tuint32_t; hardSkinAll: boolean;
  tempAllocator: PJPH_TempAllocator); cdecl; external libjoltc;
procedure JPH_SoftBodyMotionProperties_CustomUpdate(properties: PJPH_SoftBodyMotionProperties; deltaTime: single; body: PJPH_Body; system: PJPH_PhysicsSystem); cdecl; external libjoltc;

function JPH_SoftBodyManifold_GetVertexCount(manifold: PJPH_SoftBodyManifold): Tuint32_t; cdecl; external libjoltc;
function JPH_SoftBodyManifold_GetVertex(manifold: PJPH_SoftBodyManifold; index: Tuint32_t; outVertex: PJPH_SoftBodyVertex): boolean; cdecl; external libjoltc;
function JPH_SoftBodyManifold_HasContact(manifold: PJPH_SoftBodyManifold; index: Tuint32_t): boolean; cdecl; external libjoltc;
function JPH_SoftBodyManifold_GetLocalContactPoint(manifold: PJPH_SoftBodyManifold; index: Tuint32_t; result: PJPH_Vec3): boolean; cdecl; external libjoltc;
function JPH_SoftBodyManifold_GetWorldContactPoint(manifold: PJPH_SoftBodyManifold; softBody: PJPH_Body; index: Tuint32_t; result: PJPH_RVec3): boolean; cdecl; external libjoltc;
function JPH_SoftBodyManifold_GetContactNormal(manifold: PJPH_SoftBodyManifold; index: Tuint32_t; result: PJPH_Vec3): boolean; cdecl; external libjoltc;
function JPH_SoftBodyManifold_GetWorldContactNormal(manifold: PJPH_SoftBodyManifold; softBody: PJPH_Body; index: Tuint32_t; result: PJPH_Vec3): boolean; cdecl; external libjoltc;
function JPH_SoftBodyManifold_GetContactBodyID(manifold: PJPH_SoftBodyManifold; index: Tuint32_t): TJPH_BodyID; cdecl; external libjoltc;
function JPH_SoftBodyManifold_GetSensorContactCount(manifold: PJPH_SoftBodyManifold): Tuint32_t; cdecl; external libjoltc;
function JPH_SoftBodyManifold_GetSensorContactBodyID(manifold: PJPH_SoftBodyManifold; index: Tuint32_t): TJPH_BodyID; cdecl; external libjoltc;

type
  PJPH_SoftBodyContactListener_Procs = ^TJPH_SoftBodyContactListener_Procs;
  TJPH_SoftBodyContactListener_Procs = record
    OnSoftBodyContactValidate: function(userData: pointer; softBody: PJPH_Body; otherBody: PJPH_Body; ioSettings: PJPH_SoftBodyContactSettings): TJPH_SoftBodyValidateResult; cdecl;
    OnSoftBodyContactAdded: procedure(userData: pointer; softBody: PJPH_Body; manifold: PJPH_SoftBodyManifold); cdecl;
  end;

procedure JPH_SoftBodyContactListener_SetProcs(procs: PJPH_SoftBodyContactListener_Procs); cdecl; external libjoltc;
function JPH_SoftBodyContactListener_Create(userData: pointer): PJPH_SoftBodyContactListener; cdecl; external libjoltc;
procedure JPH_SoftBodyContactListener_Destroy(listener: PJPH_SoftBodyContactListener); cdecl; external libjoltc;
procedure JPH_PhysicsSystem_SetSoftBodyContactListener(system: PJPH_PhysicsSystem; listener: PJPH_SoftBodyContactListener); cdecl; external libjoltc;

// === Konventiert am: 1-12-26 14:46:16 ===


implementation

{$IF defined(CPUX86) or defined(CPUX64)}
{$asmmode intel}
procedure SetMXCSR;
var
  w2: dword = 8064;
begin
  asm
           Ldmxcsr w2
  end;
end;
{$ENDIF}

begin
  {$IF defined(CPUX86) or defined(CPUX64)}
  SetMXCSR;
  {$ENDIF}
end.

end.
