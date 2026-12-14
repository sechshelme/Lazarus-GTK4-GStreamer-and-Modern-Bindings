unit fp_webgpu;

{$modeswitch advancedrecords}

interface

const
  {$ifdef linux}
  libwebgpu_dawn = 'webgpu_dawn';
  {$endif}

  {$ifdef windows}
  libwebgpu_dawn = 'webgpu_dawn.dll';
  {$endif}

const
  UINT32_MAX = High(uint32);
  UINT64_MAX = High(uint64);
  SIZE_MAX = High(SizeUInt);
  NAN = 0.0 / 0.0;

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

  Tsize_t = SizeUInt;
  Psize_t = ^Tsize_t;

  Tssize_t = SizeInt;
  Pssize_t = ^Tssize_t;


  {$IFDEF FPC}
  {$PACKRECORDS C}
  {$ENDIF}


const
  WGPU_TRUE = True;
  WGPU_FALSE = False;

const
  WGPU_ARRAY_LAYER_COUNT_UNDEFINED = UINT32_MAX;
  WGPU_COPY_STRIDE_UNDEFINED = UINT32_MAX;
  WGPU_DEPTH_CLEAR_VALUE_UNDEFINED = NAN;
  WGPU_DEPTH_SLICE_UNDEFINED = UINT32_MAX;
  WGPU_INVALID_BINDING = UINT32_MAX;
  WGPU_LIMIT_U32_UNDEFINED = UINT32_MAX;
  WGPU_LIMIT_U64_UNDEFINED = UINT64_MAX;
  WGPU_MIP_LEVEL_COUNT_UNDEFINED = UINT32_MAX;
  WGPU_QUERY_SET_INDEX_UNDEFINED = UINT32_MAX;
  WGPU_STRLEN = SIZE_MAX;
  WGPU_WHOLE_MAP_SIZE = SIZE_MAX;
  WGPU_WHOLE_SIZE = UINT64_MAX;

type
  PWGPUStringView = ^TWGPUStringView;


  { TWGPUStringView }

  TWGPUStringView = record
    data: Pchar;
    length: Tsize_t;
    constructor Init(Adata: Pchar; Alength: Tsize_t);
  end;

  PWGPUFlags = ^TWGPUFlags;
  TWGPUFlags = Tuint64_t;

  PWGPUBool = ^TWGPUBool;
  TWGPUBool = Boolean32;

type
  TWGPUAdapter = type Pointer;
  PWGPUAdapter = ^TWGPUAdapter;

  TWGPUBindGroup = type Pointer;
  PWGPUBindGroup = ^TWGPUBindGroup;

  TWGPUBindGroupLayout = type Pointer;
  PWGPUBindGroupLayout = ^TWGPUBindGroupLayout;

  TWGPUBuffer = type Pointer;
  PWGPUBuffer = ^TWGPUBuffer;

  TWGPUCommandBuffer = type Pointer;
  PWGPUCommandBuffer = ^TWGPUCommandBuffer;

  TWGPUCommandEncoder = type Pointer;
  PWGPUCommandEncoder = ^TWGPUCommandEncoder;

  TWGPUComputePassEncoder = type Pointer;
  PWGPUComputePassEncoder = ^TWGPUComputePassEncoder;

  TWGPUComputePipeline = type Pointer;
  PWGPUComputePipeline = ^TWGPUComputePipeline;

  TWGPUDevice = type Pointer;
  PWGPUDevice = ^TWGPUDevice;

  TWGPUExternalTexture = type Pointer;
  PWGPUExternalTexture = ^TWGPUExternalTexture;

  TWGPUInstance = type Pointer;
  PWGPUInstance = ^TWGPUInstance;

  TWGPUPipelineLayout = type Pointer;
  PWGPUPipelineLayout = ^TWGPUPipelineLayout;

  TWGPUQuerySet = type Pointer;
  PWGPUQuerySet = ^TWGPUQuerySet;

  TWGPUQueue = type Pointer;
  PWGPUQueue = ^TWGPUQueue;

  TWGPURenderBundle = type Pointer;
  PWGPURenderBundle = ^TWGPURenderBundle;

  TWGPURenderBundleEncoder = type Pointer;
  PWGPURenderBundleEncoder = ^TWGPURenderBundleEncoder;

  TWGPURenderPassEncoder = type Pointer;
  PWGPURenderPassEncoder = ^TWGPURenderPassEncoder;

  TWGPURenderPipeline = type Pointer;
  PWGPURenderPipeline = ^TWGPURenderPipeline;

  TWGPUResourceTable = type Pointer;
  PWGPUResourceTable = ^TWGPUResourceTable;

  TWGPUSampler = type Pointer;
  PWGPUSampler = ^TWGPUSampler;

  TWGPUShaderModule = type Pointer;
  PWGPUShaderModule = ^TWGPUShaderModule;

  TWGPUSharedBufferMemory = type Pointer;
  PWGPUSharedBufferMemory = ^TWGPUSharedBufferMemory;

  TWGPUSharedFence = type Pointer;
  PWGPUSharedFence = ^TWGPUSharedFence;

  TWGPUSharedTextureMemory = type Pointer;
  PWGPUSharedTextureMemory = ^TWGPUSharedTextureMemory;

  TWGPUSurface = type Pointer;
  PWGPUSurface = ^TWGPUSurface;

  TWGPUTexelBufferView = type Pointer;
  PWGPUnitTexelBufferView = ^TWGPUTexelBufferView;

  TWGPUTexture = type Pointer;
  PWGPUnitTexture = ^TWGPUTexture;

  TWGPUTextureView = type Pointer;
  PWGPUnitTextureView = ^TWGPUTextureView;

type
  PWGPUAdapterType = ^TWGPUAdapterType;
  TWGPUAdapterType = longint;

const
  WGPUAdapterType_DiscreteGPU = $00000001;
  WGPUAdapterType_IntegratedGPU = $00000002;
  WGPUAdapterType_CPU = $00000003;
  WGPUAdapterType_Unknown = $00000004;
  WGPUAdapterType_Force32 = $7FFFFFFF;

type
  PWGPUAddressMode = ^TWGPUAddressMode;
  TWGPUAddressMode = longint;

const
  WGPUAddressMode_Undefined = $00000000;
  WGPUAddressMode_ClampToEdge = $00000001;
  WGPUAddressMode_Repeat = $00000002;
  WGPUAddressMode_MirrorRepeat = $00000003;
  WGPUAddressMode_Force32 = $7FFFFFFF;

type
  PWGPUAlphaMode = ^TWGPUAlphaMode;
  TWGPUAlphaMode = longint;

const
  WGPUAlphaMode_Opaque = $00000001;
  WGPUAlphaMode_Premultiplied = $00000002;
  WGPUAlphaMode_Unpremultiplied = $00000003;
  WGPUAlphaMode_Force32 = $7FFFFFFF;

type
  PWGPUBackendType = ^TWGPUBackendType;
  TWGPUBackendType = longint;

const
  WGPUBackendType_Undefined = $00000000;
  WGPUBackendType_Null = $00000001;
  WGPUBackendType_WebGPU = $00000002;
  WGPUBackendType_D3D11 = $00000003;
  WGPUBackendType_D3D12 = $00000004;
  WGPUBackendType_Metal = $00000005;
  WGPUBackendType_Vulkan = $00000006;
  WGPUBackendType_OpenGL = $00000007;
  WGPUBackendType_OpenGLES = $00000008;
  WGPUBackendType_Force32 = $7FFFFFFF;

type
  PWGPUBlendFactor = ^TWGPUBlendFactor;
  TWGPUBlendFactor = longint;

const
  WGPUBlendFactor_Undefined = $00000000;
  WGPUBlendFactor_Zero = $00000001;
  WGPUBlendFactor_One = $00000002;
  WGPUBlendFactor_Src = $00000003;
  WGPUBlendFactor_OneMinusSrc = $00000004;
  WGPUBlendFactor_SrcAlpha = $00000005;
  WGPUBlendFactor_OneMinusSrcAlpha = $00000006;
  WGPUBlendFactor_Dst = $00000007;
  WGPUBlendFactor_OneMinusDst = $00000008;
  WGPUBlendFactor_DstAlpha = $00000009;
  WGPUBlendFactor_OneMinusDstAlpha = $0000000A;
  WGPUBlendFactor_SrcAlphaSaturated = $0000000B;
  WGPUBlendFactor_Constant = $0000000C;
  WGPUBlendFactor_OneMinusConstant = $0000000D;
  WGPUBlendFactor_Src1 = $0000000E;
  WGPUBlendFactor_OneMinusSrc1 = $0000000F;
  WGPUBlendFactor_Src1Alpha = $00000010;
  WGPUBlendFactor_OneMinusSrc1Alpha = $00000011;
  WGPUBlendFactor_Force32 = $7FFFFFFF;

type
  PWGPUBlendOperation = ^TWGPUBlendOperation;
  TWGPUBlendOperation = longint;

const
  WGPUBlendOperation_Undefined = $00000000;
  WGPUBlendOperation_Add = $00000001;
  WGPUBlendOperation_Subtract = $00000002;
  WGPUBlendOperation_ReverseSubtract = $00000003;
  WGPUBlendOperation_Min = $00000004;
  WGPUBlendOperation_Max = $00000005;
  WGPUBlendOperation_Force32 = $7FFFFFFF;

type
  PWGPUBufferBindingType = ^TWGPUBufferBindingType;
  TWGPUBufferBindingType = longint;

const
  WGPUBufferBindingType_BindingNotUsed = $00000000;
  WGPUBufferBindingType_Undefined = $00000001;
  WGPUBufferBindingType_Uniform = $00000002;
  WGPUBufferBindingType_Storage = $00000003;
  WGPUBufferBindingType_ReadOnlyStorage = $00000004;
  WGPUBufferBindingType_Force32 = $7FFFFFFF;

type
  PWGPUBufferMapState = ^TWGPUBufferMapState;
  TWGPUBufferMapState = longint;

const
  WGPUBufferMapState_Unmapped = $00000001;
  WGPUBufferMapState_Pending = $00000002;
  WGPUBufferMapState_Mapped = $00000003;
  WGPUBufferMapState_Force32 = $7FFFFFFF;

type
  PWGPUCallbackMode = ^TWGPUCallbackMode;
  TWGPUCallbackMode = longint;

const
  WGPUCallbackMode_WaitAnyOnly = $00000001;
  WGPUCallbackMode_AllowProcessEvents = $00000002;
  WGPUCallbackMode_AllowSpontaneous = $00000003;
  WGPUCallbackMode_Force32 = $7FFFFFFF;

type
  PWGPUCallbackStatus = ^TWGPUCallbackStatus;
  TWGPUCallbackStatus = longint;

const
  WGPUCallbackStatus_Success = $00000001;
  WGPUCallbackStatus_Error = $00000002;
  WGPUCallbackStatus_Force32 = $7FFFFFFF;

type
  PWGPUColorSpacePrimariesDawn = ^TWGPUColorSpacePrimariesDawn;
  TWGPUColorSpacePrimariesDawn = longint;

const
  WGPUColorSpacePrimariesDawn_SRGB = $00000001;
  WGPUColorSpacePrimariesDawn_Rec709 = $00000001;
  WGPUColorSpacePrimariesDawn_Rec601 = $00000002;
  WGPUColorSpacePrimariesDawn_Rec2020 = $00000003;
  WGPUColorSpacePrimariesDawn_DisplayP3 = $00000004;
  WGPUColorSpacePrimariesDawn_Force32 = $7FFFFFFF;

type
  PWGPUColorSpaceTransferDawn = ^TWGPUColorSpaceTransferDawn;
  TWGPUColorSpaceTransferDawn = longint;

const
  WGPUColorSpaceTransferDawn_Identity = $00000001;
  WGPUColorSpaceTransferDawn_SRGB = $00000002;
  WGPUColorSpaceTransferDawn_DisplayP3 = $00000003;
  WGPUColorSpaceTransferDawn_SMPTE_170M = $00000004;
  WGPUColorSpaceTransferDawn_HLG = $00000005;
  WGPUColorSpaceTransferDawn_PQ = $00000006;
  WGPUColorSpaceTransferDawn_BT_1886 = $00000007;
  WGPUColorSpaceTransferDawn_Force32 = $7FFFFFFF;

type
  PWGPUColorSpaceYCbCrMatrixDawn = ^TWGPUColorSpaceYCbCrMatrixDawn;
  TWGPUColorSpaceYCbCrMatrixDawn = longint;

const
  WGPUColorSpaceYCbCrMatrixDawn_Identity = $00000001;
  WGPUColorSpaceYCbCrMatrixDawn_Rec601 = $00000002;
  WGPUColorSpaceYCbCrMatrixDawn_Rec709 = $00000003;
  WGPUColorSpaceYCbCrMatrixDawn_Rec2020 = $00000004;
  WGPUColorSpaceYCbCrMatrixDawn_Force32 = $7FFFFFFF;

type
  PWGPUColorSpaceYCbCrRangeDawn = ^TWGPUColorSpaceYCbCrRangeDawn;
  TWGPUColorSpaceYCbCrRangeDawn = longint;

const
  WGPUColorSpaceYCbCrRangeDawn_Identity = $00000001;
  WGPUColorSpaceYCbCrRangeDawn_Narrow = $00000002;
  WGPUColorSpaceYCbCrRangeDawn_Full = $00000003;
  WGPUColorSpaceYCbCrRangeDawn_Force32 = $7FFFFFFF;

type
  PWGPUCompareFunction = ^TWGPUCompareFunction;
  TWGPUCompareFunction = longint;

const
  WGPUCompareFunction_Undefined = $00000000;
  WGPUCompareFunction_Never = $00000001;
  WGPUCompareFunction_Less = $00000002;
  WGPUCompareFunction_Equal = $00000003;
  WGPUCompareFunction_LessEqual = $00000004;
  WGPUCompareFunction_Greater = $00000005;
  WGPUCompareFunction_NotEqual = $00000006;
  WGPUCompareFunction_GreaterEqual = $00000007;
  WGPUCompareFunction_Always = $00000008;
  WGPUCompareFunction_Force32 = $7FFFFFFF;

type
  PWGPUCompilationInfoRequestStatus = ^TWGPUCompilationInfoRequestStatus;
  TWGPUCompilationInfoRequestStatus = longint;

const
  WGPUCompilationInfoRequestStatus_Success = $00000001;
  WGPUCompilationInfoRequestStatus_CallbackCancelled = $00000002;
  WGPUCompilationInfoRequestStatus_Force32 = $7FFFFFFF;

type
  PWGPUCompilationMessageType = ^TWGPUCompilationMessageType;
  TWGPUCompilationMessageType = longint;

const
  WGPUCompilationMessageType_Error = $00000001;
  WGPUCompilationMessageType_Warning = $00000002;
  WGPUCompilationMessageType_Info = $00000003;
  WGPUCompilationMessageType_Force32 = $7FFFFFFF;

type
  PWGPUComponentSwizzle = ^TWGPUComponentSwizzle;
  TWGPUComponentSwizzle = longint;

const
  WGPUComponentSwizzle_Undefined = $00000000;
  WGPUComponentSwizzle_Zero = $00000001;
  WGPUComponentSwizzle_One = $00000002;
  WGPUComponentSwizzle_R = $00000003;
  WGPUComponentSwizzle_G = $00000004;
  WGPUComponentSwizzle_B = $00000005;
  WGPUComponentSwizzle_A = $00000006;
  WGPUComponentSwizzle_Force32 = $7FFFFFFF;

type
  PWGPUCompositeAlphaMode = ^TWGPUCompositeAlphaMode;
  TWGPUCompositeAlphaMode = longint;

const
  WGPUCompositeAlphaMode_Auto = $00000000;
  WGPUCompositeAlphaMode_Opaque = $00000001;
  WGPUCompositeAlphaMode_Premultiplied = $00000002;
  WGPUCompositeAlphaMode_Unpremultiplied = $00000003;
  WGPUCompositeAlphaMode_Inherit = $00000004;
  WGPUCompositeAlphaMode_Force32 = $7FFFFFFF;

type
  PWGPUCreatePipelineAsyncStatus = ^TWGPUCreatePipelineAsyncStatus;
  TWGPUCreatePipelineAsyncStatus = longint;

const
  WGPUCreatePipelineAsyncStatus_Success = $00000001;
  WGPUCreatePipelineAsyncStatus_CallbackCancelled = $00000002;
  WGPUCreatePipelineAsyncStatus_ValidationError = $00000003;
  WGPUCreatePipelineAsyncStatus_InternalError = $00000004;
  WGPUCreatePipelineAsyncStatus_Force32 = $7FFFFFFF;

type
  PWGPUCullMode = ^TWGPUCullMode;
  TWGPUCullMode = longint;

const
  WGPUCullMode_Undefined = $00000000;
  WGPUCullMode_None = $00000001;
  WGPUCullMode_Front = $00000002;
  WGPUCullMode_Back = $00000003;
  WGPUCullMode_Force32 = $7FFFFFFF;

type
  PWGPUDeviceLostReason = ^TWGPUDeviceLostReason;
  TWGPUDeviceLostReason = longint;

const
  WGPUDeviceLostReason_Unknown = $00000001;
  WGPUDeviceLostReason_Destroyed = $00000002;
  WGPUDeviceLostReason_CallbackCancelled = $00000003;
  WGPUDeviceLostReason_FailedCreation = $00000004;
  WGPUDeviceLostReason_Force32 = $7FFFFFFF;

type
  PWGPUErrorFilter = ^TWGPUErrorFilter;
  TWGPUErrorFilter = longint;

const
  WGPUErrorFilter_Validation = $00000001;
  WGPUErrorFilter_OutOfMemory = $00000002;
  WGPUErrorFilter_Internal = $00000003;
  WGPUErrorFilter_Force32 = $7FFFFFFF;

type
  PWGPUErrorType = ^TWGPUErrorType;
  TWGPUErrorType = longint;

const
  WGPUErrorType_NoError = $00000001;
  WGPUErrorType_Validation = $00000002;
  WGPUErrorType_OutOfMemory = $00000003;
  WGPUErrorType_Internal = $00000004;
  WGPUErrorType_Unknown = $00000005;
  WGPUErrorType_Force32 = $7FFFFFFF;

type
  PWGPUExternalTextureRotation = ^TWGPUExternalTextureRotation;
  TWGPUExternalTextureRotation = longint;

const
  WGPUExternalTextureRotation_Rotate0Degrees = $00000001;
  WGPUExternalTextureRotation_Rotate90Degrees = $00000002;
  WGPUExternalTextureRotation_Rotate180Degrees = $00000003;
  WGPUExternalTextureRotation_Rotate270Degrees = $00000004;
  WGPUExternalTextureRotation_Force32 = $7FFFFFFF;

type
  PWGPUFeatureLevel = ^TWGPUFeatureLevel;
  TWGPUFeatureLevel = longint;

const
  WGPUFeatureLevel_Undefined = $00000000;
  WGPUFeatureLevel_Compatibility = $00000001;
  WGPUFeatureLevel_Core = $00000002;
  WGPUFeatureLevel_Force32 = $7FFFFFFF;

type
  PWGPUFeatureName = ^TWGPUFeatureName;
  TWGPUFeatureName = longint;

const
  WGPUFeatureName_CoreFeaturesAndLimits = $00000001;
  WGPUFeatureName_DepthClipControl = $00000002;
  WGPUFeatureName_Depth32FloatStencil8 = $00000003;
  WGPUFeatureName_TextureCompressionBC = $00000004;
  WGPUFeatureName_TextureCompressionBCSliced3D = $00000005;
  WGPUFeatureName_TextureCompressionETC2 = $00000006;
  WGPUFeatureName_TextureCompressionASTC = $00000007;
  WGPUFeatureName_TextureCompressionASTCSliced3D = $00000008;
  WGPUFeatureName_TimestampQuery = $00000009;
  WGPUFeatureName_IndirectFirstInstance = $0000000A;
  WGPUFeatureName_ShaderF16 = $0000000B;
  WGPUFeatureName_RG11B10UfloatRenderable = $0000000C;
  WGPUFeatureName_BGRA8UnormStorage = $0000000D;
  WGPUFeatureName_Float32Filterable = $0000000E;
  WGPUFeatureName_Float32Blendable = $0000000F;
  WGPUFeatureName_ClipDistances = $00000010;
  WGPUFeatureName_DualSourceBlending = $00000011;
  WGPUFeatureName_Subgroups = $00000012;
  WGPUFeatureName_TextureFormatsTier1 = $00000013;
  WGPUFeatureName_TextureFormatsTier2 = $00000014;
  WGPUFeatureName_PrimitiveIndex = $00000015;
  WGPUFeatureName_TextureComponentSwizzle = $00000016;
  WGPUFeatureName_SubgroupSizeControl = $00000017;
  WGPUFeatureName_TextureCompressionUnaligned = $00000018;
  WGPUFeatureName_AtomicVec2uMinMax = $00000019;
  WGPUFeatureName_DawnInternalUsages = $00050000;
  WGPUFeatureName_DawnMultiPlanarFormats = $00050001;
  WGPUFeatureName_DawnNative = $00050002;
  WGPUFeatureName_ChromiumExperimentalTimestampQueryInsidePasses = $00050003;
  WGPUFeatureName_ImplicitDeviceSynchronization = $00050004;
  WGPUFeatureName_TransientAttachments = $00050006;
  WGPUFeatureName_MSAARenderToSingleSampled = $00050007;
  WGPUFeatureName_D3D11MultithreadProtected = $00050008;
  WGPUFeatureName_ANGLETextureSharing = $00050009;
  WGPUFeatureName_PixelLocalStorageCoherent = $0005000A;
  WGPUFeatureName_PixelLocalStorageNonCoherent = $0005000B;
  WGPUFeatureName_Unorm16TextureFormats = $0005000C;
  WGPUFeatureName_MultiPlanarFormatExtendedUsages = $0005000D;
  WGPUFeatureName_MultiPlanarFormatP010 = $0005000E;
  WGPUFeatureName_HostMappedPointer = $0005000F;
  WGPUFeatureName_MultiPlanarRenderTargets = $00050010;
  WGPUFeatureName_MultiPlanarFormatNv12a = $00050011;
  WGPUFeatureName_FramebufferFetch = $00050012;
  WGPUFeatureName_BufferMapExtendedUsages = $00050013;
  WGPUFeatureName_AdapterPropertiesMemoryHeaps = $00050014;
  WGPUFeatureName_AdapterPropertiesD3D = $00050015;
  WGPUFeatureName_AdapterPropertiesVk = $00050016;
  WGPUFeatureName_DawnFormatCapabilities = $00050017;
  WGPUFeatureName_DawnDrmFormatCapabilities = $00050018;
  WGPUFeatureName_MultiPlanarFormatNv16 = $00050019;
  WGPUFeatureName_MultiPlanarFormatNv24 = $0005001A;
  WGPUFeatureName_MultiPlanarFormatP210 = $0005001B;
  WGPUFeatureName_MultiPlanarFormatP410 = $0005001C;
  WGPUFeatureName_SharedTextureMemoryVkDedicatedAllocation = $0005001D;
  WGPUFeatureName_SharedTextureMemoryAHardwareBuffer = $0005001E;
  WGPUFeatureName_SharedTextureMemoryDmaBuf = $0005001F;
  WGPUFeatureName_SharedTextureMemoryOpaqueFD = $00050020;
  WGPUFeatureName_SharedTextureMemoryZirconHandle = $00050021;
  WGPUFeatureName_SharedTextureMemoryDXGISharedHandle = $00050022;
  WGPUFeatureName_SharedTextureMemoryD3D11Texture2D = $00050023;
  WGPUFeatureName_SharedTextureMemoryIOSurface = $00050024;
  WGPUFeatureName_SharedTextureMemoryEGLImage = $00050025;
  WGPUFeatureName_SharedFenceVkSemaphoreOpaqueFD = $00050026;
  WGPUFeatureName_SharedFenceSyncFD = $00050027;
  WGPUFeatureName_SharedFenceVkSemaphoreZirconHandle = $00050028;
  WGPUFeatureName_SharedFenceDXGISharedHandle = $00050029;
  WGPUFeatureName_SharedFenceMTLSharedEvent = $0005002A;
  WGPUFeatureName_SharedBufferMemoryD3D12Resource = $0005002B;
  WGPUFeatureName_StaticSamplers = $0005002C;
  WGPUFeatureName_YCbCrVulkanSamplers = $0005002D;
  WGPUFeatureName_ShaderModuleCompilationOptions = $0005002E;
  WGPUFeatureName_DawnLoadResolveTexture = $0005002F;
  WGPUFeatureName_DawnPartialLoadResolveTexture = $00050030;
  WGPUFeatureName_MultiDrawIndirect = $00050031;
  WGPUFeatureName_DawnTexelCopyBufferRowAlignment = $00050032;
  WGPUFeatureName_FlexibleTextureViews = $00050033;
  WGPUFeatureName_ChromiumExperimentalSubgroupMatrix = $00050034;
  WGPUFeatureName_SharedFenceEGLSync = $00050035;
  WGPUFeatureName_DawnDeviceAllocatorControl = $00050036;
  WGPUFeatureName_AdapterPropertiesWGPU = $00050037;
  WGPUFeatureName_SharedBufferMemoryFromWindowsHandle = $00050038;
  WGPUFeatureName_SharedTextureMemoryD3D12Resource = $00050039;
  WGPUFeatureName_ChromiumExperimentalSamplingResourceTable = $0005003A;
  WGPUFeatureName_Unorm16FormatsForExternalTexture = $0005003B;
  WGPUFeatureName_OpaqueYCbCrAndroidForExternalTexture = $0005003C;
  WGPUFeatureName_Unorm16Filterable = $0005003D;
  WGPUFeatureName_RenderPassRenderArea = $0005003E;
  WGPUFeatureName_AdapterPropertiesDrm = $0005003F;
  WGPUFeatureName_DawnAllowUndefinedLoadStoreOp = $00050040;
  WGPUFeatureName_BufferMapWriteExtendedUsages = $00050041;
  WGPUFeatureName_SharedBufferMemoryHostPointer = $00050042;
  WGPUFeatureName_SharedTextureMemoryDXGIY410 = $00050043;
  WGPUFeatureName_SharedTextureMemoryDXGIY210 = $00050044;
  WGPUFeatureName_DawnMultiPlanarPlaneCopy = $00050045;
  WGPUFeatureName_Force32 = $7FFFFFFF;

type
  PWGPUFilterMode = ^TWGPUFilterMode;
  TWGPUFilterMode = longint;

const
  WGPUFilterMode_Undefined = $00000000;
  WGPUFilterMode_Nearest = $00000001;
  WGPUFilterMode_Linear = $00000002;
  WGPUFilterMode_Force32 = $7FFFFFFF;

type
  PWGPUFrontFace = ^TWGPUFrontFace;
  TWGPUFrontFace = longint;

const
  WGPUFrontFace_Undefined = $00000000;
  WGPUFrontFace_CCW = $00000001;
  WGPUFrontFace_CW = $00000002;
  WGPUFrontFace_Force32 = $7FFFFFFF;

type
  PWGPUIndexFormat = ^TWGPUIndexFormat;
  TWGPUIndexFormat = longint;

const
  WGPUIndexFormat_Undefined = $00000000;
  WGPUIndexFormat_Uint16 = $00000001;
  WGPUIndexFormat_Uint32 = $00000002;
  WGPUIndexFormat_Force32 = $7FFFFFFF;

type
  PWGPUInstanceFeatureName = ^TWGPUInstanceFeatureName;
  TWGPUInstanceFeatureName = longint;

const
  WGPUInstanceFeatureName_TimedWaitAny = $00000001;
  WGPUInstanceFeatureName_ShaderSourceSPIRV = $00000002;
  WGPUInstanceFeatureName_MultipleDevicesPerAdapter = $00000003;
  WGPUInstanceFeatureName_Force32 = $7FFFFFFF;

type
  PWGPULoadOp = ^TWGPULoadOp;
  TWGPULoadOp = longint;

const
  WGPULoadOp_Undefined = $00000000;
  WGPULoadOp_Load = $00000001;
  WGPULoadOp_Clear = $00000002;
  WGPULoadOp_ExpandResolveTexture = $00050003;
  WGPULoadOp_Force32 = $7FFFFFFF;

type
  PWGPULoggingType = ^TWGPULoggingType;
  TWGPULoggingType = longint;

const
  WGPULoggingType_Verbose = $00000001;
  WGPULoggingType_Info = $00000002;
  WGPULoggingType_Warning = $00000003;
  WGPULoggingType_Error = $00000004;
  WGPULoggingType_Force32 = $7FFFFFFF;

type
  PWGPUMapAsyncStatus = ^TWGPUMapAsyncStatus;
  TWGPUMapAsyncStatus = longint;

const
  WGPUMapAsyncStatus_Success = $00000001;
  WGPUMapAsyncStatus_CallbackCancelled = $00000002;
  WGPUMapAsyncStatus_Error = $00000003;
  WGPUMapAsyncStatus_Aborted = $00000004;
  WGPUMapAsyncStatus_Force32 = $7FFFFFFF;

type
  PWGPUMipmapFilterMode = ^TWGPUMipmapFilterMode;
  TWGPUMipmapFilterMode = longint;

const
  WGPUMipmapFilterMode_Undefined = $00000000;
  WGPUMipmapFilterMode_Nearest = $00000001;
  WGPUMipmapFilterMode_Linear = $00000002;
  WGPUMipmapFilterMode_Force32 = $7FFFFFFF;

type
  PWGPUOptionalBool = ^TWGPUOptionalBool;
  TWGPUOptionalBool = longint;

const
  WGPUOptionalBool_False = $00000000;
  WGPUOptionalBool_True = $00000001;
  WGPUOptionalBool_Undefined = $00000002;
  WGPUOptionalBool_Force32 = $7FFFFFFF;

type
  PWGPUPopErrorScopeStatus = ^TWGPUPopErrorScopeStatus;
  TWGPUPopErrorScopeStatus = longint;

const
  WGPUPopErrorScopeStatus_Success = $00000001;
  WGPUPopErrorScopeStatus_CallbackCancelled = $00000002;
  WGPUPopErrorScopeStatus_Error = $00000003;
  WGPUPopErrorScopeStatus_Force32 = $7FFFFFFF;

type
  PWGPUPowerPreference = ^TWGPUPowerPreference;
  TWGPUPowerPreference = longint;

const
  WGPUPowerPreference_Undefined = $00000000;
  WGPUPowerPreference_LowPower = $00000001;
  WGPUPowerPreference_HighPerformance = $00000002;
  WGPUPowerPreference_Force32 = $7FFFFFFF;

type
  PWGPUPredefinedColorSpace = ^TWGPUPredefinedColorSpace;
  TWGPUPredefinedColorSpace = longint;

const
  WGPUPredefinedColorSpace_SRGB = $00000001;
  WGPUPredefinedColorSpace_DisplayP3 = $00000002;
  WGPUPredefinedColorSpace_SRGBLinear = $00050003;
  WGPUPredefinedColorSpace_DisplayP3Linear = $00050004;
  WGPUPredefinedColorSpace_Rec2020Linear = $00050005;
  WGPUPredefinedColorSpace_Force32 = $7FFFFFFF;

type
  PWGPUPresentMode = ^TWGPUPresentMode;
  TWGPUPresentMode = longint;

const
  WGPUPresentMode_Undefined = $00000000;
  WGPUPresentMode_Fifo = $00000001;
  WGPUPresentMode_FifoRelaxed = $00000002;
  WGPUPresentMode_Immediate = $00000003;
  WGPUPresentMode_Mailbox = $00000004;
  WGPUPresentMode_Force32 = $7FFFFFFF;

type
  PWGPUPrimitiveTopology = ^TWGPUPrimitiveTopology;
  TWGPUPrimitiveTopology = longint;

const
  WGPUPrimitiveTopology_Undefined = $00000000;
  WGPUPrimitiveTopology_PointList = $00000001;
  WGPUPrimitiveTopology_LineList = $00000002;
  WGPUPrimitiveTopology_LineStrip = $00000003;
  WGPUPrimitiveTopology_TriangleList = $00000004;
  WGPUPrimitiveTopology_TriangleStrip = $00000005;
  WGPUPrimitiveTopology_Force32 = $7FFFFFFF;

type
  PWGPUQueryType = ^TWGPUQueryType;
  TWGPUQueryType = longint;

const
  WGPUQueryType_Occlusion = $00000001;
  WGPUQueryType_Timestamp = $00000002;
  WGPUQueryType_Force32 = $7FFFFFFF;

type
  PWGPUQueueWorkDoneStatus = ^TWGPUQueueWorkDoneStatus;
  TWGPUQueueWorkDoneStatus = longint;

const
  WGPUQueueWorkDoneStatus_Success = $00000001;
  WGPUQueueWorkDoneStatus_CallbackCancelled = $00000002;
  WGPUQueueWorkDoneStatus_Error = $00000003;
  WGPUQueueWorkDoneStatus_Force32 = $7FFFFFFF;

type
  PWGPURequestAdapterStatus = ^TWGPURequestAdapterStatus;
  TWGPURequestAdapterStatus = longint;

const
  WGPURequestAdapterStatus_Success = $00000001;
  WGPURequestAdapterStatus_CallbackCancelled = $00000002;
  WGPURequestAdapterStatus_Unavailable = $00000003;
  WGPURequestAdapterStatus_Error = $00000004;
  WGPURequestAdapterStatus_Force32 = $7FFFFFFF;

type
  PWGPURequestDeviceStatus = ^TWGPURequestDeviceStatus;
  TWGPURequestDeviceStatus = longint;

const
  WGPURequestDeviceStatus_Success = $00000001;
  WGPURequestDeviceStatus_CallbackCancelled = $00000002;
  WGPURequestDeviceStatus_Error = $00000003;
  WGPURequestDeviceStatus_Force32 = $7FFFFFFF;

type
  PWGPUResourceTableUsage = ^TWGPUResourceTableUsage;
  TWGPUResourceTableUsage = longint;

const
  WGPUResourceTableUsage_None = $00000001;
  WGPUResourceTableUsage_ReadOnly = $00000002;
  WGPUResourceTableUsage_Force32 = $7FFFFFFF;

type
  PWGPUSamplerBindingType = ^TWGPUSamplerBindingType;
  TWGPUSamplerBindingType = longint;

const
  WGPUSamplerBindingType_BindingNotUsed = $00000000;
  WGPUSamplerBindingType_Undefined = $00000001;
  WGPUSamplerBindingType_Filtering = $00000002;
  WGPUSamplerBindingType_NonFiltering = $00000003;
  WGPUSamplerBindingType_Comparison = $00000004;
  WGPUSamplerBindingType_Force32 = $7FFFFFFF;

type
  PWGPUSharedFenceType = ^TWGPUSharedFenceType;
  TWGPUSharedFenceType = longint;

const
  WGPUSharedFenceType_VkSemaphoreOpaqueFD = $00000001;
  WGPUSharedFenceType_SyncFD = $00000002;
  WGPUSharedFenceType_VkSemaphoreZirconHandle = $00000003;
  WGPUSharedFenceType_DXGISharedHandle = $00000004;
  WGPUSharedFenceType_MTLSharedEvent = $00000005;
  WGPUSharedFenceType_EGLSync = $00000006;
  WGPUSharedFenceType_Force32 = $7FFFFFFF;

type
  PWGPUStatus = ^TWGPUStatus;
  TWGPUStatus = longint;

const
  WGPUStatus_Success = $00000001;
  WGPUStatus_Error = $00000002;
  WGPUStatus_Force32 = $7FFFFFFF;

type
  PWGPUStencilOperation = ^TWGPUStencilOperation;
  TWGPUStencilOperation = longint;

const
  WGPUStencilOperation_Undefined = $00000000;
  WGPUStencilOperation_Keep = $00000001;
  WGPUStencilOperation_Zero = $00000002;
  WGPUStencilOperation_Replace = $00000003;
  WGPUStencilOperation_Invert = $00000004;
  WGPUStencilOperation_IncrementClamp = $00000005;
  WGPUStencilOperation_DecrementClamp = $00000006;
  WGPUStencilOperation_IncrementWrap = $00000007;
  WGPUStencilOperation_DecrementWrap = $00000008;
  WGPUStencilOperation_Force32 = $7FFFFFFF;

type
  PWGPUStorageTextureAccess = ^TWGPUStorageTextureAccess;
  TWGPUStorageTextureAccess = longint;

const
  WGPUStorageTextureAccess_BindingNotUsed = $00000000;
  WGPUStorageTextureAccess_Undefined = $00000001;
  WGPUStorageTextureAccess_WriteOnly = $00000002;
  WGPUStorageTextureAccess_ReadOnly = $00000003;
  WGPUStorageTextureAccess_ReadWrite = $00000004;
  WGPUStorageTextureAccess_Force32 = $7FFFFFFF;

type
  PWGPUStoreOp = ^TWGPUStoreOp;
  TWGPUStoreOp = longint;

const
  WGPUStoreOp_Undefined = $00000000;
  WGPUStoreOp_Store = $00000001;
  WGPUStoreOp_Discard = $00000002;
  WGPUStoreOp_Force32 = $7FFFFFFF;

type
  PWGPUSType = ^TWGPUSType;
  TWGPUSType = longint;

const
  WGPUSType_ShaderSourceSPIRV = $00000001;
  WGPUSType_ShaderSourceWGSL = $00000002;
  WGPUSType_RenderPassMaxDrawCount = $00000003;
  WGPUSType_SurfaceSourceMetalLayer = $00000004;
  WGPUSType_SurfaceSourceWindowsHWND = $00000005;
  WGPUSType_SurfaceSourceXlibWindow = $00000006;
  WGPUSType_SurfaceSourceWaylandSurface = $00000007;
  WGPUSType_SurfaceSourceAndroidNativeWindow = $00000008;
  WGPUSType_SurfaceSourceXCBWindow = $00000009;
  WGPUSType_SurfaceColorManagement = $0000000A;
  WGPUSType_RequestAdapterWebXROptions = $0000000B;
  WGPUSType_TextureComponentSwizzleDescriptor = $0000000C;
  WGPUSType_ExternalTextureBindingLayout = $0000000D;
  WGPUSType_ExternalTextureBindingEntry = $0000000E;
  WGPUSType_CompatibilityModeLimits = $0000000F;
  WGPUSType_TextureBindingViewDimension = $00000010;
  WGPUSType_EmscriptenSurfaceSourceCanvasHTMLSelector = $00040000;
  WGPUSType_SurfaceDescriptorFromWindowsCoreWindow = $00050000;
  WGPUSType_SurfaceDescriptorFromWindowsUWPSwapChainPanel = $00050003;
  WGPUSType_DawnTextureInternalUsageDescriptor = $00050004;
  WGPUSType_DawnEncoderInternalUsageDescriptor = $00050005;
  WGPUSType_DawnInstanceDescriptor = $00050006;
  WGPUSType_DawnCacheDeviceDescriptor = $00050007;
  WGPUSType_DawnAdapterPropertiesPowerPreference = $00050008;
  WGPUSType_DawnBufferDescriptorErrorInfoFromWireClient = $00050009;
  WGPUSType_DawnTogglesDescriptor = $0005000A;
  WGPUSType_DawnShaderModuleSPIRVOptionsDescriptor = $0005000B;
  WGPUSType_RequestAdapterOptionsLUID = $0005000C;
  WGPUSType_RequestAdapterOptionsGetGLProc = $0005000D;
  WGPUSType_RequestAdapterOptionsD3D11Device = $0005000E;
  WGPUSType_DawnRenderPassSampleCount = $0005000F;
  WGPUSType_RenderPassPixelLocalStorage = $00050010;
  WGPUSType_PipelineLayoutPixelLocalStorage = $00050011;
  WGPUSType_BufferHostMappedPointer = $00050012;
  WGPUSType_AdapterPropertiesMemoryHeaps = $00050013;
  WGPUSType_AdapterPropertiesD3D = $00050014;
  WGPUSType_AdapterPropertiesVk = $00050015;
  WGPUSType_DawnWireWGSLControl = $00050016;
  WGPUSType_DawnWGSLBlocklist = $00050017;
  WGPUSType_DawnDrmFormatCapabilities = $00050018;
  WGPUSType_ShaderModuleCompilationOptions = $00050019;
  WGPUSType_ColorTargetStateExpandResolveTextureDawn = $0005001A;
  WGPUSType_RenderPassRenderAreaRect = $0005001B;
  WGPUSType_SharedTextureMemoryVkDedicatedAllocationDescriptor = $0005001C;
  WGPUSType_SharedTextureMemoryAHardwareBufferDescriptor = $0005001D;
  WGPUSType_SharedTextureMemoryDmaBufDescriptor = $0005001E;
  WGPUSType_SharedTextureMemoryOpaqueFDDescriptor = $0005001F;
  WGPUSType_SharedTextureMemoryZirconHandleDescriptor = $00050020;
  WGPUSType_SharedTextureMemoryDXGISharedHandleDescriptor = $00050021;
  WGPUSType_SharedTextureMemoryD3D11Texture2DDescriptor = $00050022;
  WGPUSType_SharedTextureMemoryIOSurfaceDescriptor = $00050023;
  WGPUSType_SharedTextureMemoryEGLImageDescriptor = $00050024;
  WGPUSType_SharedTextureMemoryInitializedBeginState = $00050025;
  WGPUSType_SharedTextureMemoryInitializedEndState = $00050026;
  WGPUSType_SharedTextureMemoryVkImageLayoutBeginState = $00050027;
  WGPUSType_SharedTextureMemoryVkImageLayoutEndState = $00050028;
  WGPUSType_SharedTextureMemoryD3DSwapchainBeginState = $00050029;
  WGPUSType_SharedFenceVkSemaphoreOpaqueFDDescriptor = $0005002A;
  WGPUSType_SharedFenceVkSemaphoreOpaqueFDExportInfo = $0005002B;
  WGPUSType_SharedFenceSyncFDDescriptor = $0005002C;
  WGPUSType_SharedFenceSyncFDExportInfo = $0005002D;
  WGPUSType_SharedFenceVkSemaphoreZirconHandleDescriptor = $0005002E;
  WGPUSType_SharedFenceVkSemaphoreZirconHandleExportInfo = $0005002F;
  WGPUSType_SharedFenceDXGISharedHandleDescriptor = $00050030;
  WGPUSType_SharedFenceDXGISharedHandleExportInfo = $00050031;
  WGPUSType_SharedFenceMTLSharedEventDescriptor = $00050032;
  WGPUSType_SharedFenceMTLSharedEventExportInfo = $00050033;
  WGPUSType_SharedBufferMemoryD3D12ResourceDescriptor = $00050034;
  WGPUSType_StaticSamplerBindingLayout = $00050035;
  WGPUSType_YCbCrVkDescriptor = $00050036;
  WGPUSType_SharedTextureMemoryAHardwareBufferProperties = $00050037;
  WGPUSType_AHardwareBufferProperties = $00050038;
  WGPUSType_DawnTexelCopyBufferRowAlignmentLimits = $0005003A;
  WGPUSType_AdapterPropertiesSubgroupMatrixConfigs = $0005003B;
  WGPUSType_SharedFenceEGLSyncDescriptor = $0005003C;
  WGPUSType_SharedFenceEGLSyncExportInfo = $0005003D;
  WGPUSType_DawnInjectedInvalidSType = $0005003E;
  WGPUSType_DawnCompilationMessageUtf16 = $0005003F;
  WGPUSType_DawnFakeBufferOOMForTesting = $00050040;
  WGPUSType_SurfaceDescriptorFromWindowsWinUISwapChainPanel = $00050041;
  WGPUSType_DawnDeviceAllocatorControl = $00050042;
  WGPUSType_DawnHostMappedPointerLimits = $00050043;
  WGPUSType_RenderPassDescriptorResolveRect = $00050044;
  WGPUSType_RequestAdapterWebGPUBackendOptions = $00050045;
  WGPUSType_DawnFakeDeviceInitializeErrorForTesting = $00050046;
  WGPUSType_SharedTextureMemoryD3D11BeginState = $00050047;
  WGPUSType_DawnConsumeAdapterDescriptor = $00050048;
  WGPUSType_TexelBufferBindingEntry = $00050049;
  WGPUSType_TexelBufferBindingLayout = $0005004A;
  WGPUSType_SharedTextureMemoryMetalEndAccessState = $0005004B;
  WGPUSType_AdapterPropertiesWGPU = $0005004C;
  WGPUSType_SharedBufferMemoryFromWindowsHandleDescriptor = $0005004D;
  WGPUSType_SharedTextureMemoryD3D12ResourceDescriptor = $0005004E;
  WGPUSType_RequestAdapterOptionsAngleVirtualizationGroup = $0005004F;
  WGPUSType_PipelineLayoutResourceTable = $00050050;
  WGPUSType_AdapterPropertiesDrm = $00050051;
  WGPUSType_RenderBundleEncoderResourceTable = $00050052;
  WGPUSType_DawnShaderSourceSPIRV = $00050053;
  WGPUSType_SharedBufferMemoryHostPointerDescriptor = $00050054;
  WGPUSType_RequestAdapterOptionsVulkanUUIDs = $00050055;
  WGPUSType_AdapterPropertiesVulkanUUIDs = $00050056;
  WGPUSType_Force32 = $7FFFFFFF;

type
  PWGPUSubgroupMatrixComponentType = ^TWGPUSubgroupMatrixComponentType;
  TWGPUSubgroupMatrixComponentType = longint;

const
  WGPUSubgroupMatrixComponentType_F32 = $00000001;
  WGPUSubgroupMatrixComponentType_F16 = $00000002;
  WGPUSubgroupMatrixComponentType_U32 = $00000003;
  WGPUSubgroupMatrixComponentType_I32 = $00000004;
  WGPUSubgroupMatrixComponentType_U8 = $00000005;
  WGPUSubgroupMatrixComponentType_I8 = $00000006;
  WGPUSubgroupMatrixComponentType_Bf16 = $00000007;
  WGPUSubgroupMatrixComponentType_F8_e4m3 = $00000008;
  WGPUSubgroupMatrixComponentType_F8_e5m2 = $00000009;
  WGPUSubgroupMatrixComponentType_Force32 = $7FFFFFFF;

type
  PWGPUSurfaceGetCurrentTextureStatus = ^TWGPUSurfaceGetCurrentTextureStatus;
  TWGPUSurfaceGetCurrentTextureStatus = longint;

const
  WGPUSurfaceGetCurrentTextureStatus_SuccessOptimal = $00000001;
  WGPUSurfaceGetCurrentTextureStatus_SuccessSuboptimal = $00000002;
  WGPUSurfaceGetCurrentTextureStatus_Timeout = $00000003;
  WGPUSurfaceGetCurrentTextureStatus_Outdated = $00000004;
  WGPUSurfaceGetCurrentTextureStatus_Lost = $00000005;
  WGPUSurfaceGetCurrentTextureStatus_Error = $00000006;
  WGPUSurfaceGetCurrentTextureStatus_Force32 = $7FFFFFFF;

type
  PWGPUTexelBufferAccess = ^TWGPUTexelBufferAccess;
  TWGPUTexelBufferAccess = longint;

const
  WGPUTexelBufferAccess_Undefined = $00000000;
  WGPUTexelBufferAccess_ReadOnly = $00000001;
  WGPUTexelBufferAccess_ReadWrite = $00000002;
  WGPUTexelBufferAccess_Force32 = $7FFFFFFF;

type
  PWGPUTextureAspect = ^TWGPUTextureAspect;
  TWGPUTextureAspect = longint;

const
  WGPUTextureAspect_Undefined = $00000000;
  WGPUTextureAspect_All = $00000001;
  WGPUTextureAspect_StencilOnly = $00000002;
  WGPUTextureAspect_DepthOnly = $00000003;
  WGPUTextureAspect_Plane0Only = $00050000;
  WGPUTextureAspect_Plane1Only = $00050001;
  WGPUTextureAspect_Plane2Only = $00050002;
  WGPUTextureAspect_Force32 = $7FFFFFFF;

type
  PWGPUTextureDimension = ^TWGPUTextureDimension;
  TWGPUTextureDimension = longint;

const
  WGPUTextureDimension_Undefined = $00000000;
  WGPUTextureDimension_1D = $00000001;
  WGPUTextureDimension_2D = $00000002;
  WGPUTextureDimension_3D = $00000003;
  WGPUTextureDimension_Force32 = $7FFFFFFF;

type
  PWGPUTextureFormat = ^TWGPUTextureFormat;
  TWGPUTextureFormat = longint;

const
  WGPUTextureFormat_Undefined = $00000000;
  WGPUTextureFormat_R8Unorm = $00000001;
  WGPUTextureFormat_R8Snorm = $00000002;
  WGPUTextureFormat_R8Uint = $00000003;
  WGPUTextureFormat_R8Sint = $00000004;
  WGPUTextureFormat_R16Unorm = $00000005;
  WGPUTextureFormat_R16Snorm = $00000006;
  WGPUTextureFormat_R16Uint = $00000007;
  WGPUTextureFormat_R16Sint = $00000008;
  WGPUTextureFormat_R16Float = $00000009;
  WGPUTextureFormat_RG8Unorm = $0000000A;
  WGPUTextureFormat_RG8Snorm = $0000000B;
  WGPUTextureFormat_RG8Uint = $0000000C;
  WGPUTextureFormat_RG8Sint = $0000000D;
  WGPUTextureFormat_R32Float = $0000000E;
  WGPUTextureFormat_R32Uint = $0000000F;
  WGPUTextureFormat_R32Sint = $00000010;
  WGPUTextureFormat_RG16Unorm = $00000011;
  WGPUTextureFormat_RG16Snorm = $00000012;
  WGPUTextureFormat_RG16Uint = $00000013;
  WGPUTextureFormat_RG16Sint = $00000014;
  WGPUTextureFormat_RG16Float = $00000015;
  WGPUTextureFormat_RGBA8Unorm = $00000016;
  WGPUTextureFormat_RGBA8UnormSrgb = $00000017;
  WGPUTextureFormat_RGBA8Snorm = $00000018;
  WGPUTextureFormat_RGBA8Uint = $00000019;
  WGPUTextureFormat_RGBA8Sint = $0000001A;
  WGPUTextureFormat_BGRA8Unorm = $0000001B;
  WGPUTextureFormat_BGRA8UnormSrgb = $0000001C;
  WGPUTextureFormat_RGB10A2Uint = $0000001D;
  WGPUTextureFormat_RGB10A2Unorm = $0000001E;
  WGPUTextureFormat_RG11B10Ufloat = $0000001F;
  WGPUTextureFormat_RGB9E5Ufloat = $00000020;
  WGPUTextureFormat_RG32Float = $00000021;
  WGPUTextureFormat_RG32Uint = $00000022;
  WGPUTextureFormat_RG32Sint = $00000023;
  WGPUTextureFormat_RGBA16Unorm = $00000024;
  WGPUTextureFormat_RGBA16Snorm = $00000025;
  WGPUTextureFormat_RGBA16Uint = $00000026;
  WGPUTextureFormat_RGBA16Sint = $00000027;
  WGPUTextureFormat_RGBA16Float = $00000028;
  WGPUTextureFormat_RGBA32Float = $00000029;
  WGPUTextureFormat_RGBA32Uint = $0000002A;
  WGPUTextureFormat_RGBA32Sint = $0000002B;
  WGPUTextureFormat_Stencil8 = $0000002C;
  WGPUTextureFormat_Depth16Unorm = $0000002D;
  WGPUTextureFormat_Depth24Plus = $0000002E;
  WGPUTextureFormat_Depth24PlusStencil8 = $0000002F;
  WGPUTextureFormat_Depth32Float = $00000030;
  WGPUTextureFormat_Depth32FloatStencil8 = $00000031;
  WGPUTextureFormat_BC1RGBAUnorm = $00000032;
  WGPUTextureFormat_BC1RGBAUnormSrgb = $00000033;
  WGPUTextureFormat_BC2RGBAUnorm = $00000034;
  WGPUTextureFormat_BC2RGBAUnormSrgb = $00000035;
  WGPUTextureFormat_BC3RGBAUnorm = $00000036;
  WGPUTextureFormat_BC3RGBAUnormSrgb = $00000037;
  WGPUTextureFormat_BC4RUnorm = $00000038;
  WGPUTextureFormat_BC4RSnorm = $00000039;
  WGPUTextureFormat_BC5RGUnorm = $0000003A;
  WGPUTextureFormat_BC5RGSnorm = $0000003B;
  WGPUTextureFormat_BC6HRGBUfloat = $0000003C;
  WGPUTextureFormat_BC6HRGBFloat = $0000003D;
  WGPUTextureFormat_BC7RGBAUnorm = $0000003E;
  WGPUTextureFormat_BC7RGBAUnormSrgb = $0000003F;
  WGPUTextureFormat_ETC2RGB8Unorm = $00000040;
  WGPUTextureFormat_ETC2RGB8UnormSrgb = $00000041;
  WGPUTextureFormat_ETC2RGB8A1Unorm = $00000042;
  WGPUTextureFormat_ETC2RGB8A1UnormSrgb = $00000043;
  WGPUTextureFormat_ETC2RGBA8Unorm = $00000044;
  WGPUTextureFormat_ETC2RGBA8UnormSrgb = $00000045;
  WGPUTextureFormat_EACR11Unorm = $00000046;
  WGPUTextureFormat_EACR11Snorm = $00000047;
  WGPUTextureFormat_EACRG11Unorm = $00000048;
  WGPUTextureFormat_EACRG11Snorm = $00000049;
  WGPUTextureFormat_ASTC4x4Unorm = $0000004A;
  WGPUTextureFormat_ASTC4x4UnormSrgb = $0000004B;
  WGPUTextureFormat_ASTC5x4Unorm = $0000004C;
  WGPUTextureFormat_ASTC5x4UnormSrgb = $0000004D;
  WGPUTextureFormat_ASTC5x5Unorm = $0000004E;
  WGPUTextureFormat_ASTC5x5UnormSrgb = $0000004F;
  WGPUTextureFormat_ASTC6x5Unorm = $00000050;
  WGPUTextureFormat_ASTC6x5UnormSrgb = $00000051;
  WGPUTextureFormat_ASTC6x6Unorm = $00000052;
  WGPUTextureFormat_ASTC6x6UnormSrgb = $00000053;
  WGPUTextureFormat_ASTC8x5Unorm = $00000054;
  WGPUTextureFormat_ASTC8x5UnormSrgb = $00000055;
  WGPUTextureFormat_ASTC8x6Unorm = $00000056;
  WGPUTextureFormat_ASTC8x6UnormSrgb = $00000057;
  WGPUTextureFormat_ASTC8x8Unorm = $00000058;
  WGPUTextureFormat_ASTC8x8UnormSrgb = $00000059;
  WGPUTextureFormat_ASTC10x5Unorm = $0000005A;
  WGPUTextureFormat_ASTC10x5UnormSrgb = $0000005B;
  WGPUTextureFormat_ASTC10x6Unorm = $0000005C;
  WGPUTextureFormat_ASTC10x6UnormSrgb = $0000005D;
  WGPUTextureFormat_ASTC10x8Unorm = $0000005E;
  WGPUTextureFormat_ASTC10x8UnormSrgb = $0000005F;
  WGPUTextureFormat_ASTC10x10Unorm = $00000060;
  WGPUTextureFormat_ASTC10x10UnormSrgb = $00000061;
  WGPUTextureFormat_ASTC12x10Unorm = $00000062;
  WGPUTextureFormat_ASTC12x10UnormSrgb = $00000063;
  WGPUTextureFormat_ASTC12x12Unorm = $00000064;
  WGPUTextureFormat_ASTC12x12UnormSrgb = $00000065;
  WGPUTextureFormat_R8BG8Biplanar420Unorm = $00050000;
  WGPUTextureFormat_R10X6BG10X6Biplanar420Unorm = $00050001;
  WGPUTextureFormat_R8BG8A8Triplanar420Unorm = $00050002;
  WGPUTextureFormat_R8BG8Biplanar422Unorm = $00050003;
  WGPUTextureFormat_R8BG8Biplanar444Unorm = $00050004;
  WGPUTextureFormat_R10X6BG10X6Biplanar422Unorm = $00050005;
  WGPUTextureFormat_R10X6BG10X6Biplanar444Unorm = $00050006;
  WGPUTextureFormat_OpaqueYCbCrAndroid = $00050007;
  WGPUTextureFormat_Force32 = $7FFFFFFF;

type
  PWGPUTextureSampleType = ^TWGPUTextureSampleType;
  TWGPUTextureSampleType = longint;

const
  WGPUTextureSampleType_BindingNotUsed = $00000000;
  WGPUTextureSampleType_Undefined = $00000001;
  WGPUTextureSampleType_Float = $00000002;
  WGPUTextureSampleType_UnfilterableFloat = $00000003;
  WGPUTextureSampleType_Depth = $00000004;
  WGPUTextureSampleType_Sint = $00000005;
  WGPUTextureSampleType_Uint = $00000006;
  WGPUTextureSampleType_Force32 = $7FFFFFFF;

type
  PWGPUTextureViewDimension = ^TWGPUTextureViewDimension;
  TWGPUTextureViewDimension = longint;

const
  WGPUTextureViewDimension_Undefined = $00000000;
  WGPUTextureViewDimension_1D = $00000001;
  WGPUTextureViewDimension_2D = $00000002;
  WGPUTextureViewDimension_2DArray = $00000003;
  WGPUTextureViewDimension_Cube = $00000004;
  WGPUTextureViewDimension_CubeArray = $00000005;
  WGPUTextureViewDimension_3D = $00000006;
  WGPUTextureViewDimension_Force32 = $7FFFFFFF;

type
  PWGPUToneMappingMode = ^TWGPUToneMappingMode;
  TWGPUToneMappingMode = longint;

const
  WGPUToneMappingMode_Standard = $00000001;
  WGPUToneMappingMode_Extended = $00000002;
  WGPUToneMappingMode_Force32 = $7FFFFFFF;

type
  PWGPUVertexFormat = ^TWGPUVertexFormat;
  TWGPUVertexFormat = longint;

const
  WGPUVertexFormat_Uint8 = $00000001;
  WGPUVertexFormat_Uint8x2 = $00000002;
  WGPUVertexFormat_Uint8x4 = $00000003;
  WGPUVertexFormat_Sint8 = $00000004;
  WGPUVertexFormat_Sint8x2 = $00000005;
  WGPUVertexFormat_Sint8x4 = $00000006;
  WGPUVertexFormat_Unorm8 = $00000007;
  WGPUVertexFormat_Unorm8x2 = $00000008;
  WGPUVertexFormat_Unorm8x4 = $00000009;
  WGPUVertexFormat_Snorm8 = $0000000A;
  WGPUVertexFormat_Snorm8x2 = $0000000B;
  WGPUVertexFormat_Snorm8x4 = $0000000C;
  WGPUVertexFormat_Uint16 = $0000000D;
  WGPUVertexFormat_Uint16x2 = $0000000E;
  WGPUVertexFormat_Uint16x4 = $0000000F;
  WGPUVertexFormat_Sint16 = $00000010;
  WGPUVertexFormat_Sint16x2 = $00000011;
  WGPUVertexFormat_Sint16x4 = $00000012;
  WGPUVertexFormat_Unorm16 = $00000013;
  WGPUVertexFormat_Unorm16x2 = $00000014;
  WGPUVertexFormat_Unorm16x4 = $00000015;
  WGPUVertexFormat_Snorm16 = $00000016;
  WGPUVertexFormat_Snorm16x2 = $00000017;
  WGPUVertexFormat_Snorm16x4 = $00000018;
  WGPUVertexFormat_Float16 = $00000019;
  WGPUVertexFormat_Float16x2 = $0000001A;
  WGPUVertexFormat_Float16x4 = $0000001B;
  WGPUVertexFormat_Float32 = $0000001C;
  WGPUVertexFormat_Float32x2 = $0000001D;
  WGPUVertexFormat_Float32x3 = $0000001E;
  WGPUVertexFormat_Float32x4 = $0000001F;
  WGPUVertexFormat_Uint32 = $00000020;
  WGPUVertexFormat_Uint32x2 = $00000021;
  WGPUVertexFormat_Uint32x3 = $00000022;
  WGPUVertexFormat_Uint32x4 = $00000023;
  WGPUVertexFormat_Sint32 = $00000024;
  WGPUVertexFormat_Sint32x2 = $00000025;
  WGPUVertexFormat_Sint32x3 = $00000026;
  WGPUVertexFormat_Sint32x4 = $00000027;
  WGPUVertexFormat_Unorm10_10_10_2 = $00000028;
  WGPUVertexFormat_Unorm8x4BGRA = $00000029;
  WGPUVertexFormat_Snorm10_10_10_2 = $0000002A;
  WGPUVertexFormat_Force32 = $7FFFFFFF;

type
  PWGPUVertexStepMode = ^TWGPUVertexStepMode;
  TWGPUVertexStepMode = longint;

const
  WGPUVertexStepMode_Undefined = $00000000;
  WGPUVertexStepMode_Vertex = $00000001;
  WGPUVertexStepMode_Instance = $00000002;
  WGPUVertexStepMode_Force32 = $7FFFFFFF;

type
  PWGPUWaitStatus = ^TWGPUWaitStatus;
  TWGPUWaitStatus = longint;

const
  WGPUWaitStatus_Success = $00000001;
  WGPUWaitStatus_TimedOut = $00000002;
  WGPUWaitStatus_Error = $00000003;
  WGPUWaitStatus_Force32 = $7FFFFFFF;

type
  PWGPUWGSLLanguageFeatureName = ^TWGPUWGSLLanguageFeatureName;
  TWGPUWGSLLanguageFeatureName = longint;

const
  WGPUWGSLLanguageFeatureName_ReadonlyAndReadwriteStorageTextures = $00000001;
  WGPUWGSLLanguageFeatureName_Packed4x8IntegerDotProduct = $00000002;
  WGPUWGSLLanguageFeatureName_UnrestrictedPointerParameters = $00000003;
  WGPUWGSLLanguageFeatureName_PointerCompositeAccess = $00000004;
  WGPUWGSLLanguageFeatureName_UniformBufferStandardLayout = $00000005;
  WGPUWGSLLanguageFeatureName_SubgroupId = $00000006;
  WGPUWGSLLanguageFeatureName_TextureAndSamplerLet = $00000007;
  WGPUWGSLLanguageFeatureName_SubgroupUniformity = $00000008;
  WGPUWGSLLanguageFeatureName_TextureFormatsTier1 = $00000009;
  WGPUWGSLLanguageFeatureName_LinearIndexing = $0000000A;
  WGPUWGSLLanguageFeatureName_ImmediateAddressSpace = $0000000B;
  WGPUWGSLLanguageFeatureName_BufferView = $0000000C;
  WGPUWGSLLanguageFeatureName_SwizzleAssignment = $0000000D;
  WGPUWGSLLanguageFeatureName_FragmentDepth = $0000000E;
  WGPUWGSLLanguageFeatureName_ChromiumTestingUnimplemented = $00050000;
  WGPUWGSLLanguageFeatureName_ChromiumTestingUnsafeExperimental = $00050001;
  WGPUWGSLLanguageFeatureName_ChromiumTestingExperimental = $00050002;
  WGPUWGSLLanguageFeatureName_ChromiumTestingShippedWithKillswitch = $00050003;
  WGPUWGSLLanguageFeatureName_ChromiumTestingShipped = $00050004;
  WGPUWGSLLanguageFeatureName_SizedBindingArray = $00050005;
  WGPUWGSLLanguageFeatureName_TexelBuffers = $00050006;
  WGPUWGSLLanguageFeatureName_ChromiumPrint = $00050007;
  WGPUWGSLLanguageFeatureName_MultisampledArrayTextures = $00050008;
  WGPUWGSLLanguageFeatureName_UnrestrictedAliasing = $00050009;
  WGPUWGSLLanguageFeatureName_Force32 = $7FFFFFFF;

type
  TWGPUBufferUsage = TWGPUFlags;
  PWGPUBufferUsage = ^TWGPUBufferUsage;

const
  WGPUBufferUsage_None = $0000000000000000;
  WGPUBufferUsage_MapRead = $0000000000000001;
  WGPUBufferUsage_MapWrite = $0000000000000002;
  WGPUBufferUsage_CopySrc = $0000000000000004;
  WGPUBufferUsage_CopyDst = $0000000000000008;
  WGPUBufferUsage_Index = $0000000000000010;
  WGPUBufferUsage_Vertex = $0000000000000020;
  WGPUBufferUsage_Uniform = $0000000000000040;
  WGPUBufferUsage_Storage = $0000000000000080;
  WGPUBufferUsage_Indirect = $0000000000000100;
  WGPUBufferUsage_QueryResolve = $0000000000000200;
  WGPUBufferUsage_TexelBuffer = $0000000000000400;

type
  TWGPUColorWriteMask = TWGPUFlags;
  PWGPUColorWriteMask = ^TWGPUColorWriteMask;

const
  WGPUColorWriteMask_None = $0000000000000000;
  WGPUColorWriteMask_Red = $0000000000000001;
  WGPUColorWriteMask_Green = $0000000000000002;
  WGPUColorWriteMask_Blue = $0000000000000004;
  WGPUColorWriteMask_Alpha = $0000000000000008;
  WGPUColorWriteMask_All = $000000000000000F;

type
  TWGPUHeapProperty = TWGPUFlags;
  PWGPUHeapProperty = ^TWGPUHeapProperty;

const
  WGPUHeapProperty_None = $0000000000000000;
  WGPUHeapProperty_DeviceLocal = $0000000000000001;
  WGPUHeapProperty_HostVisible = $0000000000000002;
  WGPUHeapProperty_HostCoherent = $0000000000000004;
  WGPUHeapProperty_HostUncached = $0000000000000008;
  WGPUHeapProperty_HostCached = $0000000000000010;

type
  TWGPUMapMode = TWGPUFlags;
  PWGPUMapMode = ^TWGPUMapMode;

const
  WGPUMapMode_None = $0000000000000000;
  WGPUMapMode_Read = $0000000000000001;
  WGPUMapMode_Write = $0000000000000002;

type
  TWGPUShaderStage = TWGPUFlags;
  PWGPUShaderStage = ^TWGPUShaderStage;

const
  WGPUShaderStage_None = $0000000000000000;
  WGPUShaderStage_Vertex = $0000000000000001;
  WGPUShaderStage_Fragment = $0000000000000002;
  WGPUShaderStage_Compute = $0000000000000004;

type
  TWGPUTextureUsage = TWGPUFlags;
  PWGPUTextureUsage = ^TWGPUTextureUsage;

const
  WGPUTextureUsage_None = $0000000000000000;
  WGPUTextureUsage_CopySrc = $0000000000000001;
  WGPUTextureUsage_CopyDst = $0000000000000002;
  WGPUTextureUsage_TextureBinding = $0000000000000004;
  WGPUTextureUsage_StorageBinding = $0000000000000008;
  WGPUTextureUsage_RenderAttachment = $0000000000000010;
  WGPUTextureUsage_TransientAttachment = $0000000000000020;
  WGPUTextureUsage_StorageAttachment = $0000000000000040;

type
  PWGPUCompilationInfo = ^TWGPUCompilationInfo;

  TWGPUCallback = procedure(userdata: pointer); cdecl;
  TWGPUProc = procedure(para1: pointer); cdecl;
  TWGPUBufferMapCallback = procedure(status: TWGPUMapAsyncStatus; message: TWGPUStringView; userdata1: pointer; userdata2: pointer); cdecl;
  TWGPUCompilationInfoCallback = procedure(status: TWGPUCompilationInfoRequestStatus; compilationInfo: PWGPUCompilationInfo; userdata1: pointer; userdata2: pointer); cdecl;
  TWGPUCreateComputePipelineAsyncCallback = procedure(status: TWGPUCreatePipelineAsyncStatus; pipeline: TWGPUComputePipeline; message: TWGPUStringView; userdata1: pointer; userdata2: pointer); cdecl;
  TWGPUCreateRenderPipelineAsyncCallback = procedure(status: TWGPUCreatePipelineAsyncStatus; pipeline: TWGPURenderPipeline; message: TWGPUStringView; userdata1: pointer; userdata2: pointer); cdecl;
  TWGPUDawnLoadCacheDataCallback = function(keySize: Tsize_t; key: Puint8_t; valueSize: Tsize_t; value: Puint8_t; userdata1: pointer; userdata2: pointer): Tsize_t; cdecl;
  TWGPUDawnStoreCacheDataCallback = procedure(keySize: Tsize_t; key: Puint8_t; valueSize: Tsize_t; value: Puint8_t; userdata1: pointer; userdata2: pointer); cdecl;
  TWGPUDeviceLostCallback = procedure(device: PWGPUDevice; reason: TWGPUDeviceLostReason; message: TWGPUStringView; userdata1: pointer; userdata2: pointer); cdecl;
  TWGPUDisposeCallback = procedure(status: TWGPUCallbackStatus; userdata1: pointer; userdata2: pointer); cdecl;
  TWGPULoggingCallback = procedure(_type: TWGPULoggingType; message: TWGPUStringView; userdata1: pointer; userdata2: pointer); cdecl;
  TWGPUPopErrorScopeCallback = procedure(status: TWGPUPopErrorScopeStatus; _type: TWGPUErrorType; message: TWGPUStringView; userdata1: pointer; userdata2: pointer); cdecl;
  TWGPUQueueWorkDoneCallback = procedure(status: TWGPUQueueWorkDoneStatus; message: TWGPUStringView; userdata1: pointer; userdata2: pointer); cdecl;
  TWGPURequestAdapterCallback = procedure(status: TWGPURequestAdapterStatus; adapter: TWGPUAdapter; message: TWGPUStringView; userdata1: pointer; userdata2: pointer); cdecl;
  TWGPURequestDeviceCallback = procedure(status: TWGPURequestDeviceStatus; device: TWGPUDevice; message: TWGPUStringView; userdata1: pointer; userdata2: pointer); cdecl;
  TWGPUUncapturedErrorCallback = procedure(device: PWGPUDevice; _type: TWGPUErrorType; message: TWGPUStringView; userdata1: pointer; userdata2: pointer); cdecl;

  PWGPUChainedStruct = ^TWGPUChainedStruct;
  TWGPUChainedStruct = record
    next: PWGPUChainedStruct;
    sType: TWGPUSType;
    constructor Init(Anext: PWGPUChainedStruct; AsType: TWGPUSType);
  end;

  PWGPUBufferMapCallbackInfo = ^TWGPUBufferMapCallbackInfo;
  TWGPUBufferMapCallbackInfo = record
    nextInChain: PWGPUChainedStruct;
    mode: TWGPUCallbackMode;
    callback: TWGPUBufferMapCallback;
    userdata1: pointer;
    userdata2: pointer;
    constructor Init(AnextInChain: PWGPUChainedStruct; Amode: TWGPUCallbackMode; Acallback: TWGPUBufferMapCallback; Auserdata1: pointer; Auserdata2: pointer);
  end;

  PWGPUCompilationInfoCallbackInfo = ^TWGPUCompilationInfoCallbackInfo;
  TWGPUCompilationInfoCallbackInfo = record
    nextInChain: PWGPUChainedStruct;
    mode: TWGPUCallbackMode;
    callback: TWGPUCompilationInfoCallback;
    userdata1: pointer;
    userdata2: pointer;
    constructor Init(AnextInChain: PWGPUChainedStruct; Amode: TWGPUCallbackMode; Acallback: TWGPUCompilationInfoCallback; Auserdata1: pointer; Auserdata2: pointer);
  end;

  PWGPUCreateComputePipelineAsyncCallbackInfo = ^TWGPUCreateComputePipelineAsyncCallbackInfo;
  TWGPUCreateComputePipelineAsyncCallbackInfo = record
    nextInChain: PWGPUChainedStruct;
    mode: TWGPUCallbackMode;
    callback: TWGPUCreateComputePipelineAsyncCallback;
    userdata1: pointer;
    userdata2: pointer;
    constructor Init(AnextInChain: PWGPUChainedStruct; Amode: TWGPUCallbackMode; Acallback: TWGPUCreateComputePipelineAsyncCallback; Auserdata1: pointer; Auserdata2: pointer);
  end;

  PWGPUCreateRenderPipelineAsyncCallbackInfo = ^TWGPUCreateRenderPipelineAsyncCallbackInfo;
  TWGPUCreateRenderPipelineAsyncCallbackInfo = record
    nextInChain: PWGPUChainedStruct;
    mode: TWGPUCallbackMode;
    callback: TWGPUCreateRenderPipelineAsyncCallback;
    userdata1: pointer;
    userdata2: pointer;
    constructor Init(AnextInChain: PWGPUChainedStruct; Amode: TWGPUCallbackMode; Acallback: TWGPUCreateRenderPipelineAsyncCallback; Auserdata1: pointer; Auserdata2: pointer);
  end;

  PWGPUDawnLoadCacheDataCallbackInfo = ^TWGPUDawnLoadCacheDataCallbackInfo;
  TWGPUDawnLoadCacheDataCallbackInfo = record
    nextInChain: PWGPUChainedStruct;
    callback: TWGPUDawnLoadCacheDataCallback;
    userdata1: pointer;
    userdata2: pointer;
    constructor Init(AnextInChain: PWGPUChainedStruct; Acallback: TWGPUDawnLoadCacheDataCallback; Auserdata1: pointer; Auserdata2: pointer);
  end;

  PWGPUDawnStoreCacheDataCallbackInfo = ^TWGPUDawnStoreCacheDataCallbackInfo;
  TWGPUDawnStoreCacheDataCallbackInfo = record
    nextInChain: PWGPUChainedStruct;
    callback: TWGPUDawnStoreCacheDataCallback;
    userdata1: pointer;
    userdata2: pointer;
    constructor Init(AnextInChain: PWGPUChainedStruct; Acallback: TWGPUDawnStoreCacheDataCallback; Auserdata1: pointer; Auserdata2: pointer);
  end;

  PWGPUDeviceLostCallbackInfo = ^TWGPUDeviceLostCallbackInfo;
  TWGPUDeviceLostCallbackInfo = record
    nextInChain: PWGPUChainedStruct;
    mode: TWGPUCallbackMode;
    callback: TWGPUDeviceLostCallback;
    userdata1: pointer;
    userdata2: pointer;
    constructor Init(AnextInChain: PWGPUChainedStruct; Amode: TWGPUCallbackMode; Acallback: TWGPUDeviceLostCallback; Auserdata1: pointer; Auserdata2: pointer);
  end;

  PWGPUDisposeCallbackInfo = ^TWGPUDisposeCallbackInfo;
  TWGPUDisposeCallbackInfo = record
    nextInChain: PWGPUChainedStruct;
    mode: TWGPUCallbackMode;
    callback: TWGPUDisposeCallback;
    userdata1: pointer;
    userdata2: pointer;
    constructor Init(AnextInChain: PWGPUChainedStruct; Amode: TWGPUCallbackMode; Acallback: TWGPUDisposeCallback; Auserdata1: pointer; Auserdata2: pointer);
  end;

  PWGPULoggingCallbackInfo = ^TWGPULoggingCallbackInfo;
  TWGPULoggingCallbackInfo = record
    nextInChain: PWGPUChainedStruct;
    callback: TWGPULoggingCallback;
    userdata1: pointer;
    userdata2: pointer;
    constructor Init(AnextInChain: PWGPUChainedStruct; Acallback: TWGPULoggingCallback; Auserdata1: pointer; Auserdata2: pointer);
  end;

  PWGPUPopErrorScopeCallbackInfo = ^TWGPUPopErrorScopeCallbackInfo;
  TWGPUPopErrorScopeCallbackInfo = record
    nextInChain: PWGPUChainedStruct;
    mode: TWGPUCallbackMode;
    callback: TWGPUPopErrorScopeCallback;
    userdata1: pointer;
    userdata2: pointer;
    constructor Init(AnextInChain: PWGPUChainedStruct; Amode: TWGPUCallbackMode; Acallback: TWGPUPopErrorScopeCallback; Auserdata1: pointer; Auserdata2: pointer);
  end;

  PWGPUQueueWorkDoneCallbackInfo = ^TWGPUQueueWorkDoneCallbackInfo;
  TWGPUQueueWorkDoneCallbackInfo = record
    nextInChain: PWGPUChainedStruct;
    mode: TWGPUCallbackMode;
    callback: TWGPUQueueWorkDoneCallback;
    userdata1: pointer;
    userdata2: pointer;
    constructor Init(AnextInChain: PWGPUChainedStruct; Amode: TWGPUCallbackMode; Acallback: TWGPUQueueWorkDoneCallback; Auserdata1: pointer; Auserdata2: pointer);
  end;

  PWGPURequestAdapterCallbackInfo = ^TWGPURequestAdapterCallbackInfo;
  TWGPURequestAdapterCallbackInfo = record
    nextInChain: PWGPUChainedStruct;
    mode: TWGPUCallbackMode;
    callback: TWGPURequestAdapterCallback;
    userdata1: pointer;
    userdata2: pointer;
    constructor Init(AnextInChain: PWGPUChainedStruct; Amode: TWGPUCallbackMode; Acallback: TWGPURequestAdapterCallback; Auserdata1: pointer; Auserdata2: pointer);
  end;

  PWGPURequestDeviceCallbackInfo = ^TWGPURequestDeviceCallbackInfo;
  TWGPURequestDeviceCallbackInfo = record
    nextInChain: PWGPUChainedStruct;
    mode: TWGPUCallbackMode;
    callback: TWGPURequestDeviceCallback;
    userdata1: pointer;
    userdata2: pointer;
    constructor Init(AnextInChain: PWGPUChainedStruct; Amode: TWGPUCallbackMode; Acallback: TWGPURequestDeviceCallback; Auserdata1: pointer; Auserdata2: pointer);
  end;

  PWGPUUncapturedErrorCallbackInfo = ^TWGPUUncapturedErrorCallbackInfo;
  TWGPUUncapturedErrorCallbackInfo = record
    nextInChain: PWGPUChainedStruct;
    callback: TWGPUUncapturedErrorCallback;
    userdata1: pointer;
    userdata2: pointer;
    constructor Init(AnextInChain: PWGPUChainedStruct; Acallback: TWGPUUncapturedErrorCallback; Auserdata1: pointer; Auserdata2: pointer);
  end;

  PWGPUAdapterPropertiesD3D = ^TWGPUAdapterPropertiesD3D;
  TWGPUAdapterPropertiesD3D = record
    chain: TWGPUChainedStruct;
    shaderModel: Tuint32_t;
    adapterLUIDLowPart: Tuint32_t;
    adapterLUIDHighPart: Tuint32_t;
    constructor Init(Achain: TWGPUChainedStruct; AshaderModel: Tuint32_t; AadapterLUIDLowPart: Tuint32_t; AadapterLUIDHighPart: Tuint32_t);
  end;

  PWGPUAdapterPropertiesDrm = ^TWGPUAdapterPropertiesDrm;
  TWGPUAdapterPropertiesDrm = record
    chain: TWGPUChainedStruct;
    hasPrimary: TWGPUBool;
    hasRender: TWGPUBool;
    primaryMajor: Tuint64_t;
    primaryMinor: Tuint64_t;
    renderMajor: Tuint64_t;
    renderMinor: Tuint64_t;
    constructor Init(Achain: TWGPUChainedStruct; AhasPrimary: TWGPUBool; AhasRender: TWGPUBool; AprimaryMajor: Tuint64_t; AprimaryMinor: Tuint64_t; ArenderMajor: Tuint64_t; ArenderMinor: Tuint64_t);
  end;

  PWGPUAdapterPropertiesVk = ^TWGPUAdapterPropertiesVk;
  TWGPUAdapterPropertiesVk = record
    chain: TWGPUChainedStruct;
    driverVersion: Tuint32_t;
    constructor Init(Achain: TWGPUChainedStruct; AdriverVersion: Tuint32_t);
  end;

  PWGPUAdapterPropertiesWGPU = ^TWGPUAdapterPropertiesWGPU;
  TWGPUAdapterPropertiesWGPU = record
    chain: TWGPUChainedStruct;
    backendType: TWGPUBackendType;
    constructor Init(Achain: TWGPUChainedStruct; AbackendType: TWGPUBackendType);
  end;

  PWGPUBindingResource = ^TWGPUBindingResource;
  TWGPUBindingResource = record
    nextInChain: PWGPUChainedStruct;
    buffer: TWGPUBuffer;
    offset: Tuint64_t;
    size: Tuint64_t;
    sampler: TWGPUSampler;
    textureView: TWGPUTextureView;
    constructor Init(AnextInChain: PWGPUChainedStruct; Abuffer: TWGPUBuffer; Aoffset: Tuint64_t; Asize: Tuint64_t; Asampler: TWGPUSampler; AtextureView: TWGPUTextureView);
  end;

  PWGPUBlendComponent = ^TWGPUBlendComponent;
  TWGPUBlendComponent = record
    operation: TWGPUBlendOperation;
    srcFactor: TWGPUBlendFactor;
    dstFactor: TWGPUBlendFactor;
    constructor Init(Aoperation: TWGPUBlendOperation; AsrcFactor: TWGPUBlendFactor; AdstFactor: TWGPUBlendFactor);
  end;

  PWGPUBufferBindingLayout = ^TWGPUBufferBindingLayout;
  TWGPUBufferBindingLayout = record
    nextInChain: PWGPUChainedStruct;
    _type: TWGPUBufferBindingType;
    hasDynamicOffset: TWGPUBool;
    minBindingSize: Tuint64_t;
    constructor Init(AnextInChain: PWGPUChainedStruct; Atype: TWGPUBufferBindingType; AhasDynamicOffset: TWGPUBool; AminBindingSize: Tuint64_t);
  end;

  PWGPUBufferHostMappedPointer = ^TWGPUBufferHostMappedPointer;
  TWGPUBufferHostMappedPointer = record
    chain: TWGPUChainedStruct;
    pointer: pointer;
    disposeCallback: TWGPUCallback;
    userdata: pointer;
    constructor Init(Achain: TWGPUChainedStruct; Apointer: pointer; AdisposeCallback: TWGPUCallback; Auserdata: pointer);
  end;

  PWGPUColor = ^TWGPUColor;
  TWGPUColor = record
    r: double;
    g: double;
    b: double;
    a: double;
    constructor Init(Ar: double; Ag: double; Ab: double; Aa: double);
  end;

  PWGPUColorSpaceDawn = ^TWGPUColorSpaceDawn;
  TWGPUColorSpaceDawn = record
    nextInChain: PWGPUChainedStruct;
    primaries: TWGPUColorSpacePrimariesDawn;
    transfer: TWGPUColorSpaceTransferDawn;
    yCbCrRange: TWGPUColorSpaceYCbCrRangeDawn;
    yCbCrMatrix: TWGPUColorSpaceYCbCrMatrixDawn;
    hdrReferenceWhiteLuminance: single;
    constructor Init(AnextInChain: PWGPUChainedStruct; Aprimaries: TWGPUColorSpacePrimariesDawn; Atransfer: TWGPUColorSpaceTransferDawn; AyCbCrRange: TWGPUColorSpaceYCbCrRangeDawn; AyCbCrMatrix: TWGPUColorSpaceYCbCrMatrixDawn; AhdrReferenceWhiteLuminance: single);
  end;

  PWGPUColorTargetStateExpandResolveTextureDawn = ^TWGPUColorTargetStateExpandResolveTextureDawn;
  TWGPUColorTargetStateExpandResolveTextureDawn = record
    chain: TWGPUChainedStruct;
    enabled: TWGPUBool;
    constructor Init(Achain: TWGPUChainedStruct; Aenabled: TWGPUBool);
  end;

  PWGPUCommandBufferDescriptor = ^TWGPUCommandBufferDescriptor;
  TWGPUCommandBufferDescriptor = record
    nextInChain: PWGPUChainedStruct;
    _label: TWGPUStringView;
    constructor Init(AnextInChain: PWGPUChainedStruct; Alabel: TWGPUStringView);
  end;

  PWGPUCompatibilityModeLimits = ^TWGPUCompatibilityModeLimits;
  TWGPUCompatibilityModeLimits = record
    chain: TWGPUChainedStruct;
    maxStorageBuffersInVertexStage: Tuint32_t;
    maxStorageTexturesInVertexStage: Tuint32_t;
    maxStorageBuffersInFragmentStage: Tuint32_t;
    maxStorageTexturesInFragmentStage: Tuint32_t;
    constructor Init(Achain: TWGPUChainedStruct; AmaxStorageBuffersInVertexStage: Tuint32_t; AmaxStorageTexturesInVertexStage: Tuint32_t; AmaxStorageBuffersInFragmentStage: Tuint32_t; AmaxStorageTexturesInFragmentStage: Tuint32_t);
  end;

  PWGPUConstantEntry = ^TWGPUConstantEntry;
  TWGPUConstantEntry = record
    nextInChain: PWGPUChainedStruct;
    key: TWGPUStringView;
    value: double;
    constructor Init(AnextInChain: PWGPUChainedStruct; Akey: TWGPUStringView; Avalue: double);
  end;

  PWGPUCopyTextureForBrowserOptions = ^TWGPUCopyTextureForBrowserOptions;
  TWGPUCopyTextureForBrowserOptions = record
    nextInChain: PWGPUChainedStruct;
    flipY: TWGPUBool;
    needsColorSpaceConversion: TWGPUBool;
    srcAlphaMode: TWGPUAlphaMode;
    srcTransferFunctionParameters: Psingle;
    conversionMatrix: Psingle;
    dstTransferFunctionParameters: Psingle;
    dstAlphaMode: TWGPUAlphaMode;
    internalUsage: TWGPUBool;
    constructor Init(AnextInChain: PWGPUChainedStruct; AflipY: TWGPUBool; AneedsColorSpaceConversion: TWGPUBool; AsrcAlphaMode: TWGPUAlphaMode; AsrcTransferFunctionParameters: Psingle; AconversionMatrix: Psingle; AdstTransferFunctionParameters: Psingle; AdstAlphaMode: TWGPUAlphaMode; AinternalUsage: TWGPUBool);
  end;

  PWGPUDawnAdapterPropertiesPowerPreference = ^TWGPUDawnAdapterPropertiesPowerPreference;
  TWGPUDawnAdapterPropertiesPowerPreference = record
    chain: TWGPUChainedStruct;
    powerPreference: TWGPUPowerPreference;
    constructor Init(Achain: TWGPUChainedStruct; ApowerPreference: TWGPUPowerPreference);
  end;

  PWGPUDawnBufferDescriptorErrorInfoFromWireClient = ^TWGPUDawnBufferDescriptorErrorInfoFromWireClient;
  TWGPUDawnBufferDescriptorErrorInfoFromWireClient = record
    chain: TWGPUChainedStruct;
    outOfMemory: TWGPUBool;
    constructor Init(Achain: TWGPUChainedStruct; AoutOfMemory: TWGPUBool);
  end;

  PWGPUDawnCacheDeviceDescriptor = ^TWGPUDawnCacheDeviceDescriptor;
  TWGPUDawnCacheDeviceDescriptor = record
    chain: TWGPUChainedStruct;
    isolationKey: TWGPUStringView;
    dawnLoadCacheDataCallbackInfo: TWGPUDawnLoadCacheDataCallbackInfo;
    dawnStoreCacheDataCallbackInfo: TWGPUDawnStoreCacheDataCallbackInfo;
    constructor Init(Achain: TWGPUChainedStruct; AisolationKey: TWGPUStringView; AdawnLoadCacheDataCallbackInfo: TWGPUDawnLoadCacheDataCallbackInfo; AdawnStoreCacheDataCallbackInfo: TWGPUDawnStoreCacheDataCallbackInfo);
  end;

  PWGPUDawnCompilationMessageUtf16 = ^TWGPUDawnCompilationMessageUtf16;
  TWGPUDawnCompilationMessageUtf16 = record
    chain: TWGPUChainedStruct;
    linePos: Tuint64_t;
    offset: Tuint64_t;
    length: Tuint64_t;
    constructor Init(Achain: TWGPUChainedStruct; AlinePos: Tuint64_t; Aoffset: Tuint64_t; Alength: Tuint64_t);
  end;

  PWGPUDawnConsumeAdapterDescriptor = ^TWGPUDawnConsumeAdapterDescriptor;
  TWGPUDawnConsumeAdapterDescriptor = record
    chain: TWGPUChainedStruct;
    consumeAdapter: TWGPUBool;
    constructor Init(Achain: TWGPUChainedStruct; AconsumeAdapter: TWGPUBool);
  end;

  PWGPUDawnDeviceAllocatorControl = ^TWGPUDawnDeviceAllocatorControl;
  TWGPUDawnDeviceAllocatorControl = record
    chain: TWGPUChainedStruct;
    allocatorHeapBlockSize: Tsize_t;
    constructor Init(Achain: TWGPUChainedStruct; AallocatorHeapBlockSize: Tsize_t);
  end;

  PWGPUDawnDrmFormatProperties = ^TWGPUDawnDrmFormatProperties;
  TWGPUDawnDrmFormatProperties = record
    modifier: Tuint64_t;
    modifierPlaneCount: Tuint32_t;
    constructor Init(Amodifier: Tuint64_t; AmodifierPlaneCount: Tuint32_t);
  end;

  PWGPUDawnEncoderInternalUsageDescriptor = ^TWGPUDawnEncoderInternalUsageDescriptor;
  TWGPUDawnEncoderInternalUsageDescriptor = record
    chain: TWGPUChainedStruct;
    useInternalUsages: TWGPUBool;
    constructor Init(Achain: TWGPUChainedStruct; AuseInternalUsages: TWGPUBool);
  end;

  PWGPUDawnFakeBufferOOMForTesting = ^TWGPUDawnFakeBufferOOMForTesting;
  TWGPUDawnFakeBufferOOMForTesting = record
    chain: TWGPUChainedStruct;
    fakeOOMAtWireClientMap: TWGPUBool;
    fakeOOMAtNativeMap: TWGPUBool;
    fakeOOMAtDevice: TWGPUBool;
    constructor Init(Achain: TWGPUChainedStruct; AfakeOOMAtWireClientMap: TWGPUBool; AfakeOOMAtNativeMap: TWGPUBool; AfakeOOMAtDevice: TWGPUBool);
  end;

  PWGPUDawnFakeDeviceInitializeErrorForTesting = ^TWGPUDawnFakeDeviceInitializeErrorForTesting;
  TWGPUDawnFakeDeviceInitializeErrorForTesting = record
    chain: TWGPUChainedStruct;
    constructor Init(Achain: TWGPUChainedStruct);
  end;

  PWGPUDawnHostMappedPointerLimits = ^TWGPUDawnHostMappedPointerLimits;
  TWGPUDawnHostMappedPointerLimits = record
    chain: TWGPUChainedStruct;
    hostMappedPointerAlignment: Tuint32_t;
    constructor Init(Achain: TWGPUChainedStruct; AhostMappedPointerAlignment: Tuint32_t);
  end;

  PWGPUDawnInjectedInvalidSType = ^TWGPUDawnInjectedInvalidSType;
  TWGPUDawnInjectedInvalidSType = record
    chain: TWGPUChainedStruct;
    invalidSType: TWGPUSType;
    constructor Init(Achain: TWGPUChainedStruct; AinvalidSType: TWGPUSType);
  end;

  PWGPUDawnRenderPassSampleCount = ^TWGPUDawnRenderPassSampleCount;
  TWGPUDawnRenderPassSampleCount = record
    chain: TWGPUChainedStruct;
    sampleCount: Tuint32_t;
    constructor Init(Achain: TWGPUChainedStruct; AsampleCount: Tuint32_t);
  end;

  PWGPUDawnShaderModuleSPIRVOptionsDescriptor = ^TWGPUDawnShaderModuleSPIRVOptionsDescriptor;
  TWGPUDawnShaderModuleSPIRVOptionsDescriptor = record
    chain: TWGPUChainedStruct;
    allowNonUniformDerivatives: TWGPUBool;
    constructor Init(Achain: TWGPUChainedStruct; AallowNonUniformDerivatives: TWGPUBool);
  end;

  PWGPUDawnShaderSourceSPIRV = ^TWGPUDawnShaderSourceSPIRV;
  TWGPUDawnShaderSourceSPIRV = record
    chain: TWGPUChainedStruct;
    codeSize: Tsize_t;
    code: Puint32_t;
    constructor Init(Achain: TWGPUChainedStruct; AcodeSize: Tsize_t; Acode: Puint32_t);
  end;

  PWGPUDawnTexelCopyBufferRowAlignmentLimits = ^TWGPUDawnTexelCopyBufferRowAlignmentLimits;
  TWGPUDawnTexelCopyBufferRowAlignmentLimits = record
    chain: TWGPUChainedStruct;
    minTexelCopyBufferRowAlignment: Tuint32_t;
    constructor Init(Achain: TWGPUChainedStruct; AminTexelCopyBufferRowAlignment: Tuint32_t);
  end;

  PWGPUDawnTextureInternalUsageDescriptor = ^TWGPUDawnTextureInternalUsageDescriptor;
  TWGPUDawnTextureInternalUsageDescriptor = record
    chain: TWGPUChainedStruct;
    internalUsage: TWGPUTextureUsage;
    constructor Init(Achain: TWGPUChainedStruct; AinternalUsage: TWGPUTextureUsage);
  end;

  PWGPUDawnTogglesDescriptor = ^TWGPUDawnTogglesDescriptor;
  TWGPUDawnTogglesDescriptor = record
    chain: TWGPUChainedStruct;
    enabledToggleCount: Tsize_t;
    enabledToggles: ^Pchar;
    disabledToggleCount: Tsize_t;
    disabledToggles: ^Pchar;
    constructor Init(Achain: TWGPUChainedStruct; AenabledToggleCount: Tsize_t; AenabledToggles: PPchar; AdisabledToggleCount: Tsize_t; AdisabledToggles: PPchar);
  end;

  PWGPUDawnWGSLBlocklist = ^TWGPUDawnWGSLBlocklist;
  TWGPUDawnWGSLBlocklist = record
    chain: TWGPUChainedStruct;
    blocklistedFeatureCount: Tsize_t;
    blocklistedFeatures: ^Pchar;
    constructor Init(Achain: TWGPUChainedStruct; AblocklistedFeatureCount: Tsize_t; AblocklistedFeatures: PPchar);
  end;

  PWGPUDawnWireWGSLControl = ^TWGPUDawnWireWGSLControl;
  TWGPUDawnWireWGSLControl = record
    chain: TWGPUChainedStruct;
    enableExperimental: TWGPUBool;
    enableUnsafe: TWGPUBool;
    enableTesting: TWGPUBool;
    constructor Init(Achain: TWGPUChainedStruct; AenableExperimental: TWGPUBool; AenableUnsafe: TWGPUBool; AenableTesting: TWGPUBool);
  end;

  PWGPUEmscriptenSurfaceSourceCanvasHTMLSelector = ^TWGPUEmscriptenSurfaceSourceCanvasHTMLSelector;
  TWGPUEmscriptenSurfaceSourceCanvasHTMLSelector = record
    chain: TWGPUChainedStruct;
    selector: TWGPUStringView;
    constructor Init(Achain: TWGPUChainedStruct; Aselector: TWGPUStringView);
  end;

  PWGPUExtent2D = ^TWGPUExtent2D;
  TWGPUExtent2D = record
    width: Tuint32_t;
    height: Tuint32_t;
    constructor Init(Awidth: Tuint32_t; Aheight: Tuint32_t);
  end;

  PWGPUExtent3D = ^TWGPUExtent3D;
  TWGPUExtent3D = record
    width: Tuint32_t;
    height: Tuint32_t;
    depthOrArrayLayers: Tuint32_t;
    constructor Init(Awidth: Tuint32_t; Aheight: Tuint32_t; AdepthOrArrayLayers: Tuint32_t);
  end;

  PWGPUExternalTextureBindingEntry = ^TWGPUExternalTextureBindingEntry;
  TWGPUExternalTextureBindingEntry = record
    chain: TWGPUChainedStruct;
    externalTexture: TWGPUExternalTexture;
    constructor Init(Achain: TWGPUChainedStruct; AexternalTexture: TWGPUExternalTexture);
  end;

  PWGPUExternalTextureBindingLayout = ^TWGPUExternalTextureBindingLayout;
  TWGPUExternalTextureBindingLayout = record
    chain: TWGPUChainedStruct;
    constructor Init(Achain: TWGPUChainedStruct);
  end;

  PWGPUFuture = ^TWGPUFuture;
  TWGPUFuture = record
    id: Tuint64_t;
    constructor Init(Aid: Tuint64_t);
  end;

  PWGPUInstanceLimits = ^TWGPUInstanceLimits;
  TWGPUInstanceLimits = record
    nextInChain: PWGPUChainedStruct;
    timedWaitAnyMaxCount: Tsize_t;
    constructor Init(AnextInChain: PWGPUChainedStruct; AtimedWaitAnyMaxCount: Tsize_t);
  end;

  PWGPUINTERNAL_HAVE_EMDAWNWEBGPU_HEADER = ^TWGPUINTERNAL_HAVE_EMDAWNWEBGPU_HEADER;
  TWGPUINTERNAL_HAVE_EMDAWNWEBGPU_HEADER = record
    unused: TWGPUBool;
    constructor Init(Aunused: TWGPUBool);
  end;

  PWGPUMemoryHeapInfo = ^TWGPUMemoryHeapInfo;
  TWGPUMemoryHeapInfo = record
    properties: TWGPUHeapProperty;
    size: Tuint64_t;
    constructor Init(Aproperties: TWGPUHeapProperty; Asize: Tuint64_t);
  end;

  PWGPUMultisampleState = ^TWGPUMultisampleState;
  TWGPUMultisampleState = record
    nextInChain: PWGPUChainedStruct;
    count: Tuint32_t;
    mask: Tuint32_t;
    alphaToCoverageEnabled: TWGPUBool;
    constructor Init(AnextInChain: PWGPUChainedStruct; Acount: Tuint32_t; Amask: Tuint32_t; AalphaToCoverageEnabled: TWGPUBool);
  end;

  PWGPUOrigin2D = ^TWGPUOrigin2D;
  TWGPUOrigin2D = record
    x: Tuint32_t;
    y: Tuint32_t;
    constructor Init(Ax: Tuint32_t; Ay: Tuint32_t);
  end;

  PWGPUOrigin3D = ^TWGPUOrigin3D;
  TWGPUOrigin3D = record
    x: Tuint32_t;
    y: Tuint32_t;
    z: Tuint32_t;
    constructor Init(Ax: Tuint32_t; Ay: Tuint32_t; Az: Tuint32_t);
  end;

  PWGPUPassTimestampWrites = ^TWGPUPassTimestampWrites;
  TWGPUPassTimestampWrites = record
    nextInChain: PWGPUChainedStruct;
    querySet: TWGPUQuerySet;
    beginningOfPassWriteIndex: Tuint32_t;
    endOfPassWriteIndex: Tuint32_t;
    constructor Init(AnextInChain: PWGPUChainedStruct; AquerySet: TWGPUQuerySet; AbeginningOfPassWriteIndex: Tuint32_t; AendOfPassWriteIndex: Tuint32_t);
  end;

  PWGPUPipelineLayoutResourceTable = ^TWGPUPipelineLayoutResourceTable;
  TWGPUPipelineLayoutResourceTable = record
    chain: TWGPUChainedStruct;
    usesResourceTable: TWGPUBool;
    constructor Init(Achain: TWGPUChainedStruct; AusesResourceTable: TWGPUBool);
  end;

  PWGPUPipelineLayoutStorageAttachment = ^TWGPUPipelineLayoutStorageAttachment;
  TWGPUPipelineLayoutStorageAttachment = record
    nextInChain: PWGPUChainedStruct;
    offset: Tuint64_t;
    format: TWGPUTextureFormat;
    constructor Init(AnextInChain: PWGPUChainedStruct; Aoffset: Tuint64_t; Aformat: TWGPUTextureFormat);
  end;

  PWGPUPrimitiveState = ^TWGPUPrimitiveState;
  TWGPUPrimitiveState = record
    nextInChain: PWGPUChainedStruct;
    topology: TWGPUPrimitiveTopology;
    stripIndexFormat: TWGPUIndexFormat;
    frontFace: TWGPUFrontFace;
    cullMode: TWGPUCullMode;
    unclippedDepth: TWGPUBool;
    constructor Init(AnextInChain: PWGPUChainedStruct; Atopology: TWGPUPrimitiveTopology; AstripIndexFormat: TWGPUIndexFormat; AfrontFace: TWGPUFrontFace; AcullMode: TWGPUCullMode; AunclippedDepth: TWGPUBool);
  end;

  PWGPUQuerySetDescriptor = ^TWGPUQuerySetDescriptor;
  TWGPUQuerySetDescriptor = record
    nextInChain: PWGPUChainedStruct;
    _label: TWGPUStringView;
    _type: TWGPUQueryType;
    count: Tuint32_t;
    constructor Init(AnextInChain: PWGPUChainedStruct; Alabel: TWGPUStringView; Atype: TWGPUQueryType; Acount: Tuint32_t);
  end;

  PWGPUQueueDescriptor = ^TWGPUQueueDescriptor;
  TWGPUQueueDescriptor = record
    nextInChain: PWGPUChainedStruct;
    _label: TWGPUStringView;
    constructor Init(AnextInChain: PWGPUChainedStruct; Alabel: TWGPUStringView);
  end;

  PWGPURenderBundleDescriptor = ^TWGPURenderBundleDescriptor;
  TWGPURenderBundleDescriptor = record
    nextInChain: PWGPUChainedStruct;
    _label: TWGPUStringView;
    constructor Init(AnextInChain: PWGPUChainedStruct; Alabel: TWGPUStringView);
  end;

  PWGPURenderBundleEncoderResourceTable = ^TWGPURenderBundleEncoderResourceTable;
  TWGPURenderBundleEncoderResourceTable = record
    chain: TWGPUChainedStruct;
    usesResourceTable: TWGPUBool;
    constructor Init(Achain: TWGPUChainedStruct; AusesResourceTable: TWGPUBool);
  end;

  PWGPURenderPassDepthStencilAttachment = ^TWGPURenderPassDepthStencilAttachment;
  TWGPURenderPassDepthStencilAttachment = record
    nextInChain: PWGPUChainedStruct;
    view: TWGPUTextureView;
    depthLoadOp: TWGPULoadOp;
    depthStoreOp: TWGPUStoreOp;
    depthClearValue: single;
    depthReadOnly: TWGPUBool;
    stencilLoadOp: TWGPULoadOp;
    stencilStoreOp: TWGPUStoreOp;
    stencilClearValue: Tuint32_t;
    stencilReadOnly: TWGPUBool;
    constructor Init(AnextInChain: PWGPUChainedStruct; Aview: TWGPUTextureView; AdepthLoadOp: TWGPULoadOp; AdepthStoreOp: TWGPUStoreOp; AdepthClearValue: single; AdepthReadOnly: TWGPUBool; AstencilLoadOp: TWGPULoadOp; AstencilStoreOp: TWGPUStoreOp; AstencilClearValue: Tuint32_t; AstencilReadOnly: TWGPUBool);
  end;

  PWGPURenderPassDescriptorResolveRect = ^TWGPURenderPassDescriptorResolveRect;
  TWGPURenderPassDescriptorResolveRect = record
    chain: TWGPUChainedStruct;
    colorOffsetX: Tuint32_t;
    colorOffsetY: Tuint32_t;
    resolveOffsetX: Tuint32_t;
    resolveOffsetY: Tuint32_t;
    width: Tuint32_t;
    height: Tuint32_t;
    constructor Init(Achain: TWGPUChainedStruct; AcolorOffsetX: Tuint32_t; AcolorOffsetY: Tuint32_t; AresolveOffsetX: Tuint32_t; AresolveOffsetY: Tuint32_t; Awidth: Tuint32_t; Aheight: Tuint32_t);
  end;

  PWGPURenderPassMaxDrawCount = ^TWGPURenderPassMaxDrawCount;
  TWGPURenderPassMaxDrawCount = record
    chain: TWGPUChainedStruct;
    maxDrawCount: Tuint64_t;
    constructor Init(Achain: TWGPUChainedStruct; AmaxDrawCount: Tuint64_t);
  end;

  PWGPURequestAdapterWebGPUBackendOptions = ^TWGPURequestAdapterWebGPUBackendOptions;
  TWGPURequestAdapterWebGPUBackendOptions = record
    chain: TWGPUChainedStruct;
    constructor Init(Achain: TWGPUChainedStruct);
  end;

  PWGPURequestAdapterWebXROptions = ^TWGPURequestAdapterWebXROptions;
  TWGPURequestAdapterWebXROptions = record
    chain: TWGPUChainedStruct;
    xrCompatible: TWGPUBool;
    constructor Init(Achain: TWGPUChainedStruct; AxrCompatible: TWGPUBool);
  end;

  PWGPUResourceTableDescriptor = ^TWGPUResourceTableDescriptor;
  TWGPUResourceTableDescriptor = record
    nextInChain: PWGPUChainedStruct;
    _label: TWGPUStringView;
    size: Tuint32_t;
    constructor Init(AnextInChain: PWGPUChainedStruct; Alabel: TWGPUStringView; Asize: Tuint32_t);
  end;

  PWGPUSamplerBindingLayout = ^TWGPUSamplerBindingLayout;
  TWGPUSamplerBindingLayout = record
    nextInChain: PWGPUChainedStruct;
    _type: TWGPUSamplerBindingType;
    constructor Init(AnextInChain: PWGPUChainedStruct; Atype: TWGPUSamplerBindingType);
  end;

  PWGPUShaderModuleCompilationOptions = ^TWGPUShaderModuleCompilationOptions;
  TWGPUShaderModuleCompilationOptions = record
    chain: TWGPUChainedStruct;
    strictMath: TWGPUBool;
    constructor Init(Achain: TWGPUChainedStruct; AstrictMath: TWGPUBool);
  end;

  PWGPUShaderSourceSPIRV = ^TWGPUShaderSourceSPIRV;
  TWGPUShaderSourceSPIRV = record
    chain: TWGPUChainedStruct;
    codeSize: Tuint32_t;
    code: Puint32_t;
    constructor Init(Achain: TWGPUChainedStruct; AcodeSize: Tuint32_t; Acode: Puint32_t);
  end;

  PWGPUShaderSourceWGSL = ^TWGPUShaderSourceWGSL;
  TWGPUShaderSourceWGSL = record
    chain: TWGPUChainedStruct;
    code: TWGPUStringView;
    constructor Init(Achain: TWGPUChainedStruct; Acode: TWGPUStringView);
  end;

  PWGPUSharedBufferMemoryBeginAccessDescriptor = ^TWGPUSharedBufferMemoryBeginAccessDescriptor;
  TWGPUSharedBufferMemoryBeginAccessDescriptor = record
    nextInChain: PWGPUChainedStruct;
    initialized: TWGPUBool;
    fenceCount: Tsize_t;
    fences: PWGPUSharedFence;
    signaledValueCount: Tsize_t;
    signaledValues: Puint64_t;
    constructor Init(AnextInChain: PWGPUChainedStruct; Ainitialized: TWGPUBool; AfenceCount: Tsize_t; Afences: PWGPUSharedFence; AsignaledValueCount: Tsize_t; AsignaledValues: Puint64_t);
  end;

  PWGPUSharedBufferMemoryEndAccessState = ^TWGPUSharedBufferMemoryEndAccessState;
  TWGPUSharedBufferMemoryEndAccessState = record
    nextInChain: PWGPUChainedStruct;
    initialized: TWGPUBool;
    fenceCount: Tsize_t;
    fences: PWGPUSharedFence;
    signaledValueCount: Tsize_t;
    signaledValues: Puint64_t;
    constructor Init(AnextInChain: PWGPUChainedStruct; Ainitialized: TWGPUBool; AfenceCount: Tsize_t; Afences: PWGPUSharedFence; AsignaledValueCount: Tsize_t; AsignaledValues: Puint64_t);
  end;

  PWGPUSharedBufferMemoryFromWindowsHandleDescriptor = ^TWGPUSharedBufferMemoryFromWindowsHandleDescriptor;
  TWGPUSharedBufferMemoryFromWindowsHandleDescriptor = record
    chain: TWGPUChainedStruct;
    handle: pointer;
    size: Tuint64_t;
    constructor Init(Achain: TWGPUChainedStruct; Ahandle: pointer; Asize: Tuint64_t);
  end;

  PWGPUSharedBufferMemoryHostPointerDescriptor = ^TWGPUSharedBufferMemoryHostPointerDescriptor;
  TWGPUSharedBufferMemoryHostPointerDescriptor = record
    chain: TWGPUChainedStruct;
    pointer: pointer;
    size: Tuint64_t;
    disposeCallbackInfo: TWGPUDisposeCallbackInfo;
    constructor Init(Achain: TWGPUChainedStruct; Apointer: pointer; Asize: Tuint64_t; AdisposeCallbackInfo: TWGPUDisposeCallbackInfo);
  end;

  PWGPUSharedBufferMemoryProperties = ^TWGPUSharedBufferMemoryProperties;
  TWGPUSharedBufferMemoryProperties = record
    nextInChain: PWGPUChainedStruct;
    usage: TWGPUBufferUsage;
    size: Tuint64_t;
    constructor Init(AnextInChain: PWGPUChainedStruct; Ausage: TWGPUBufferUsage; Asize: Tuint64_t);
  end;

  PWGPUSharedFenceDXGISharedHandleDescriptor = ^TWGPUSharedFenceDXGISharedHandleDescriptor;
  TWGPUSharedFenceDXGISharedHandleDescriptor = record
    chain: TWGPUChainedStruct;
    handle: pointer;
    constructor Init(Achain: TWGPUChainedStruct; Ahandle: pointer);
  end;

  PWGPUSharedFenceDXGISharedHandleExportInfo = ^TWGPUSharedFenceDXGISharedHandleExportInfo;
  TWGPUSharedFenceDXGISharedHandleExportInfo = record
    chain: TWGPUChainedStruct;
    handle: pointer;
    constructor Init(Achain: TWGPUChainedStruct; Ahandle: pointer);
  end;

  PWGPUSharedFenceEGLSyncDescriptor = ^TWGPUSharedFenceEGLSyncDescriptor;
  TWGPUSharedFenceEGLSyncDescriptor = record
    chain: TWGPUChainedStruct;
    sync: pointer;
    constructor Init(Achain: TWGPUChainedStruct; Async: pointer);
  end;

  PWGPUSharedFenceEGLSyncExportInfo = ^TWGPUSharedFenceEGLSyncExportInfo;
  TWGPUSharedFenceEGLSyncExportInfo = record
    chain: TWGPUChainedStruct;
    sync: pointer;
    constructor Init(Achain: TWGPUChainedStruct; Async: pointer);
  end;

  PWGPUSharedFenceMTLSharedEventDescriptor = ^TWGPUSharedFenceMTLSharedEventDescriptor;
  TWGPUSharedFenceMTLSharedEventDescriptor = record
    chain: TWGPUChainedStruct;
    sharedEvent: pointer;
    constructor Init(Achain: TWGPUChainedStruct; AsharedEvent: pointer);
  end;

  PWGPUSharedFenceMTLSharedEventExportInfo = ^TWGPUSharedFenceMTLSharedEventExportInfo;
  TWGPUSharedFenceMTLSharedEventExportInfo = record
    chain: TWGPUChainedStruct;
    sharedEvent: pointer;
    constructor Init(Achain: TWGPUChainedStruct; AsharedEvent: pointer);
  end;

  PWGPUSharedFenceSyncFDDescriptor = ^TWGPUSharedFenceSyncFDDescriptor;
  TWGPUSharedFenceSyncFDDescriptor = record
    chain: TWGPUChainedStruct;
    handle: longint;
    constructor Init(Achain: TWGPUChainedStruct; Ahandle: longint);
  end;

  PWGPUSharedFenceSyncFDExportInfo = ^TWGPUSharedFenceSyncFDExportInfo;
  TWGPUSharedFenceSyncFDExportInfo = record
    chain: TWGPUChainedStruct;
    handle: longint;
    constructor Init(Achain: TWGPUChainedStruct; Ahandle: longint);
  end;

  PWGPUSharedFenceVkSemaphoreOpaqueFDDescriptor = ^TWGPUSharedFenceVkSemaphoreOpaqueFDDescriptor;
  TWGPUSharedFenceVkSemaphoreOpaqueFDDescriptor = record
    chain: TWGPUChainedStruct;
    handle: longint;
    constructor Init(Achain: TWGPUChainedStruct; Ahandle: longint);
  end;

  PWGPUSharedFenceVkSemaphoreOpaqueFDExportInfo = ^TWGPUSharedFenceVkSemaphoreOpaqueFDExportInfo;
  TWGPUSharedFenceVkSemaphoreOpaqueFDExportInfo = record
    chain: TWGPUChainedStruct;
    handle: longint;
    constructor Init(Achain: TWGPUChainedStruct; Ahandle: longint);
  end;

  PWGPUSharedFenceVkSemaphoreZirconHandleDescriptor = ^TWGPUSharedFenceVkSemaphoreZirconHandleDescriptor;
  TWGPUSharedFenceVkSemaphoreZirconHandleDescriptor = record
    chain: TWGPUChainedStruct;
    handle: Tuint32_t;
    constructor Init(Achain: TWGPUChainedStruct; Ahandle: Tuint32_t);
  end;

  PWGPUSharedFenceVkSemaphoreZirconHandleExportInfo = ^TWGPUSharedFenceVkSemaphoreZirconHandleExportInfo;
  TWGPUSharedFenceVkSemaphoreZirconHandleExportInfo = record
    chain: TWGPUChainedStruct;
    handle: Tuint32_t;
    constructor Init(Achain: TWGPUChainedStruct; Ahandle: Tuint32_t);
  end;

  PWGPUSharedTextureMemoryAHardwareBufferDescriptor = ^TWGPUSharedTextureMemoryAHardwareBufferDescriptor;
  TWGPUSharedTextureMemoryAHardwareBufferDescriptor = record
    chain: TWGPUChainedStruct;
    handle: pointer;
    constructor Init(Achain: TWGPUChainedStruct; Ahandle: pointer);
  end;

  PWGPUSharedTextureMemoryD3D11BeginState = ^TWGPUSharedTextureMemoryD3D11BeginState;
  TWGPUSharedTextureMemoryD3D11BeginState = record
    chain: TWGPUChainedStruct;
    requiresEndAccessFence: TWGPUBool;
    constructor Init(Achain: TWGPUChainedStruct; ArequiresEndAccessFence: TWGPUBool);
  end;

  PWGPUSharedTextureMemoryD3DSwapchainBeginState = ^TWGPUSharedTextureMemoryD3DSwapchainBeginState;
  TWGPUSharedTextureMemoryD3DSwapchainBeginState = record
    chain: TWGPUChainedStruct;
    isSwapchain: TWGPUBool;
    constructor Init(Achain: TWGPUChainedStruct; AisSwapchain: TWGPUBool);
  end;

  PWGPUSharedTextureMemoryDmaBufPlane = ^TWGPUSharedTextureMemoryDmaBufPlane;
  TWGPUSharedTextureMemoryDmaBufPlane = record
    fd: longint;
    offset: Tuint64_t;
    stride: Tuint32_t;
    constructor Init(Afd: longint; Aoffset: Tuint64_t; Astride: Tuint32_t);
  end;

  PWGPUSharedTextureMemoryDXGISharedHandleDescriptor = ^TWGPUSharedTextureMemoryDXGISharedHandleDescriptor;
  TWGPUSharedTextureMemoryDXGISharedHandleDescriptor = record
    chain: TWGPUChainedStruct;
    handle: pointer;
    useKeyedMutex: TWGPUBool;
    constructor Init(Achain: TWGPUChainedStruct; Ahandle: pointer; AuseKeyedMutex: TWGPUBool);
  end;

  PWGPUSharedTextureMemoryEGLImageDescriptor = ^TWGPUSharedTextureMemoryEGLImageDescriptor;
  TWGPUSharedTextureMemoryEGLImageDescriptor = record
    chain: TWGPUChainedStruct;
    image: pointer;
    constructor Init(Achain: TWGPUChainedStruct; Aimage: pointer);
  end;

  PWGPUSharedTextureMemoryIOSurfaceDescriptor = ^TWGPUSharedTextureMemoryIOSurfaceDescriptor;
  TWGPUSharedTextureMemoryIOSurfaceDescriptor = record
    chain: TWGPUChainedStruct;
    ioSurface: pointer;
    allowStorageBinding: TWGPUBool;
    constructor Init(Achain: TWGPUChainedStruct; AioSurface: pointer; AallowStorageBinding: TWGPUBool);
  end;

  PWGPUSharedTextureMemoryOpaqueFDDescriptor = ^TWGPUSharedTextureMemoryOpaqueFDDescriptor;
  TWGPUSharedTextureMemoryOpaqueFDDescriptor = record
    chain: TWGPUChainedStruct;
    vkImageCreateInfo: pointer;
    memoryFD: longint;
    memoryTypeIndex: Tuint32_t;
    allocationSize: Tuint64_t;
    dedicatedAllocation: TWGPUBool;
    constructor Init(Achain: TWGPUChainedStruct; AvkImageCreateInfo: pointer; AmemoryFD: longint; AmemoryTypeIndex: Tuint32_t; AallocationSize: Tuint64_t; AdedicatedAllocation: TWGPUBool);
  end;

  PWGPUSharedTextureMemoryVkDedicatedAllocationDescriptor = ^TWGPUSharedTextureMemoryVkDedicatedAllocationDescriptor;
  TWGPUSharedTextureMemoryVkDedicatedAllocationDescriptor = record
    chain: TWGPUChainedStruct;
    dedicatedAllocation: TWGPUBool;
    constructor Init(Achain: TWGPUChainedStruct; AdedicatedAllocation: TWGPUBool);
  end;

  PWGPUSharedTextureMemoryVkImageLayoutBeginState = ^TWGPUSharedTextureMemoryVkImageLayoutBeginState;
  TWGPUSharedTextureMemoryVkImageLayoutBeginState = record
    chain: TWGPUChainedStruct;
    oldLayout: Tint32_t;
    newLayout: Tint32_t;
    constructor Init(Achain: TWGPUChainedStruct; AoldLayout: Tint32_t; AnewLayout: Tint32_t);
  end;

  PWGPUSharedTextureMemoryVkImageLayoutEndState = ^TWGPUSharedTextureMemoryVkImageLayoutEndState;
  TWGPUSharedTextureMemoryVkImageLayoutEndState = record
    chain: TWGPUChainedStruct;
    oldLayout: Tint32_t;
    newLayout: Tint32_t;
    constructor Init(Achain: TWGPUChainedStruct; AoldLayout: Tint32_t; AnewLayout: Tint32_t);
  end;

  PWGPUSharedTextureMemoryZirconHandleDescriptor = ^TWGPUSharedTextureMemoryZirconHandleDescriptor;
  TWGPUSharedTextureMemoryZirconHandleDescriptor = record
    chain: TWGPUChainedStruct;
    memoryFD: Tuint32_t;
    allocationSize: Tuint64_t;
    constructor Init(Achain: TWGPUChainedStruct; AmemoryFD: Tuint32_t; AallocationSize: Tuint64_t);
  end;

  PWGPUStaticSamplerBindingLayout = ^TWGPUStaticSamplerBindingLayout;
  TWGPUStaticSamplerBindingLayout = record
    chain: TWGPUChainedStruct;
    sampler: TWGPUSampler;
    sampledTextureBinding: Tuint32_t;
    constructor Init(Achain: TWGPUChainedStruct; Asampler: TWGPUSampler; AsampledTextureBinding: Tuint32_t);
  end;

  PWGPUStencilFaceState = ^TWGPUStencilFaceState;
  TWGPUStencilFaceState = record
    compare: TWGPUCompareFunction;
    failOp: TWGPUStencilOperation;
    depthFailOp: TWGPUStencilOperation;
    passOp: TWGPUStencilOperation;
    constructor Init(Acompare: TWGPUCompareFunction; AfailOp: TWGPUStencilOperation; AdepthFailOp: TWGPUStencilOperation; ApassOp: TWGPUStencilOperation);
  end;

  PWGPUStorageTextureBindingLayout = ^TWGPUStorageTextureBindingLayout;
  TWGPUStorageTextureBindingLayout = record
    nextInChain: PWGPUChainedStruct;
    access: TWGPUStorageTextureAccess;
    format: TWGPUTextureFormat;
    viewDimension: TWGPUTextureViewDimension;
    constructor Init(AnextInChain: PWGPUChainedStruct; Aaccess: TWGPUStorageTextureAccess; Aformat: TWGPUTextureFormat; AviewDimension: TWGPUTextureViewDimension);
  end;

  PWGPUSubgroupMatrixConfig = ^TWGPUSubgroupMatrixConfig;
  TWGPUSubgroupMatrixConfig = record
    componentType: TWGPUSubgroupMatrixComponentType;
    resultComponentType: TWGPUSubgroupMatrixComponentType;
    M: Tuint32_t;
    N: Tuint32_t;
    K: Tuint32_t;
    minSubgroupSize: Tuint32_t;
    maxSubgroupSize: Tuint32_t;
    constructor Init(AcomponentType: TWGPUSubgroupMatrixComponentType; AresultComponentType: TWGPUSubgroupMatrixComponentType; AM: Tuint32_t; AN: Tuint32_t; AK: Tuint32_t; AminSubgroupSize: Tuint32_t; AmaxSubgroupSize: Tuint32_t);
  end;

  PWGPUSupportedFeatures = ^TWGPUSupportedFeatures;
  TWGPUSupportedFeatures = record
    featureCount: Tsize_t;
    features: PWGPUFeatureName;
    constructor Init(AfeatureCount: Tsize_t; Afeatures: PWGPUFeatureName);
  end;

  PWGPUSupportedInstanceFeatures = ^TWGPUSupportedInstanceFeatures;
  TWGPUSupportedInstanceFeatures = record
    featureCount: Tsize_t;
    features: PWGPUInstanceFeatureName;
    constructor Init(AfeatureCount: Tsize_t; Afeatures: PWGPUInstanceFeatureName);
  end;

  PWGPUSupportedWGSLLanguageFeatures = ^TWGPUSupportedWGSLLanguageFeatures;
  TWGPUSupportedWGSLLanguageFeatures = record
    featureCount: Tsize_t;
    features: PWGPUWGSLLanguageFeatureName;
    constructor Init(AfeatureCount: Tsize_t; Afeatures: PWGPUWGSLLanguageFeatureName);
  end;

  PWGPUSurfaceCapabilities = ^TWGPUSurfaceCapabilities;
  TWGPUSurfaceCapabilities = record
    nextInChain: PWGPUChainedStruct;
    usages: TWGPUTextureUsage;
    formatCount: Tsize_t;
    formats: PWGPUTextureFormat;
    presentModeCount: Tsize_t;
    presentModes: PWGPUPresentMode;
    alphaModeCount: Tsize_t;
    alphaModes: PWGPUCompositeAlphaMode;
    constructor Init(AnextInChain: PWGPUChainedStruct; Ausages: TWGPUTextureUsage; AformatCount: Tsize_t; Aformats: PWGPUTextureFormat; ApresentModeCount: Tsize_t; ApresentModes: PWGPUPresentMode; AalphaModeCount: Tsize_t; AalphaModes: PWGPUCompositeAlphaMode);
  end;

  PWGPUSurfaceColorManagement = ^TWGPUSurfaceColorManagement;
  TWGPUSurfaceColorManagement = record
    chain: TWGPUChainedStruct;
    colorSpace: TWGPUPredefinedColorSpace;
    toneMappingMode: TWGPUToneMappingMode;
    constructor Init(Achain: TWGPUChainedStruct; AcolorSpace: TWGPUPredefinedColorSpace; AtoneMappingMode: TWGPUToneMappingMode);
  end;

  PWGPUSurfaceConfiguration = ^TWGPUSurfaceConfiguration;
  TWGPUSurfaceConfiguration = record
    nextInChain: PWGPUChainedStruct;
    device: TWGPUDevice;
    format: TWGPUTextureFormat;
    usage: TWGPUTextureUsage;
    width: Tuint32_t;
    height: Tuint32_t;
    viewFormatCount: Tsize_t;
    viewFormats: PWGPUTextureFormat;
    alphaMode: TWGPUCompositeAlphaMode;
    presentMode: TWGPUPresentMode;
    constructor Init(AnextInChain: PWGPUChainedStruct; Adevice: TWGPUDevice; Aformat: TWGPUTextureFormat; Ausage: TWGPUTextureUsage; Awidth: Tuint32_t; Aheight: Tuint32_t; AviewFormatCount: Tsize_t; AviewFormats: PWGPUTextureFormat; AalphaMode: TWGPUCompositeAlphaMode; ApresentMode: TWGPUPresentMode);
  end;

  PWGPUSurfaceDescriptorFromWindowsCoreWindow = ^TWGPUSurfaceDescriptorFromWindowsCoreWindow;
  TWGPUSurfaceDescriptorFromWindowsCoreWindow = record
    chain: TWGPUChainedStruct;
    coreWindow: pointer;
    constructor Init(Achain: TWGPUChainedStruct; AcoreWindow: pointer);
  end;

  PWGPUSurfaceDescriptorFromWindowsUWPSwapChainPanel = ^TWGPUSurfaceDescriptorFromWindowsUWPSwapChainPanel;
  TWGPUSurfaceDescriptorFromWindowsUWPSwapChainPanel = record
    chain: TWGPUChainedStruct;
    swapChainPanel: pointer;
    constructor Init(Achain: TWGPUChainedStruct; AswapChainPanel: pointer);
  end;

  PWGPUSurfaceDescriptorFromWindowsWinUISwapChainPanel = ^TWGPUSurfaceDescriptorFromWindowsWinUISwapChainPanel;
  TWGPUSurfaceDescriptorFromWindowsWinUISwapChainPanel = record
    chain: TWGPUChainedStruct;
    swapChainPanel: pointer;
    constructor Init(Achain: TWGPUChainedStruct; AswapChainPanel: pointer);
  end;

  PWGPUSurfaceSourceAndroidNativeWindow = ^TWGPUSurfaceSourceAndroidNativeWindow;
  TWGPUSurfaceSourceAndroidNativeWindow = record
    chain: TWGPUChainedStruct;
    window: pointer;
    constructor Init(Achain: TWGPUChainedStruct; Awindow: pointer);
  end;

  PWGPUSurfaceSourceMetalLayer = ^TWGPUSurfaceSourceMetalLayer;
  TWGPUSurfaceSourceMetalLayer = record
    chain: TWGPUChainedStruct;
    layer: pointer;
    constructor Init(Achain: TWGPUChainedStruct; Alayer: pointer);
  end;

  PWGPUSurfaceSourceWaylandSurface = ^TWGPUSurfaceSourceWaylandSurface;
  TWGPUSurfaceSourceWaylandSurface = record
    chain: TWGPUChainedStruct;
    display: pointer;
    surface: pointer;
    constructor Init(Achain: TWGPUChainedStruct; Adisplay: pointer; Asurface: pointer);
  end;

  PWGPUSurfaceSourceWindowsHWND = ^TWGPUSurfaceSourceWindowsHWND;
  TWGPUSurfaceSourceWindowsHWND = record
    chain: TWGPUChainedStruct;
    hinstance: pointer;
    hwnd: pointer;
    constructor Init(Achain: TWGPUChainedStruct; Ahinstance: pointer; Ahwnd: pointer);
  end;

  PWGPUSurfaceSourceXCBWindow = ^TWGPUSurfaceSourceXCBWindow;
  TWGPUSurfaceSourceXCBWindow = record
    chain: TWGPUChainedStruct;
    connection: pointer;
    window: Tuint32_t;
    constructor Init(Achain: TWGPUChainedStruct; Aconnection: pointer; Awindow: Tuint32_t);
  end;

  PWGPUSurfaceSourceXlibWindow = ^TWGPUSurfaceSourceXlibWindow;
  TWGPUSurfaceSourceXlibWindow = record
    chain: TWGPUChainedStruct;
    display: pointer;
    window: Tuint64_t;
    constructor Init(Achain: TWGPUChainedStruct; Adisplay: pointer; Awindow: Tuint64_t);
  end;

  PWGPUSurfaceTexture = ^TWGPUSurfaceTexture;
  TWGPUSurfaceTexture = record
    nextInChain: PWGPUChainedStruct;
    texture: TWGPUTexture;
    status: TWGPUSurfaceGetCurrentTextureStatus;
    constructor Init(AnextInChain: PWGPUChainedStruct; Atexture: TWGPUTexture; Astatus: TWGPUSurfaceGetCurrentTextureStatus);
  end;

  PWGPUTexelBufferBindingEntry = ^TWGPUTexelBufferBindingEntry;
  TWGPUTexelBufferBindingEntry = record
    chain: TWGPUChainedStruct;
    texelBufferView: TWGPUTexelBufferView;
    constructor Init(Achain: TWGPUChainedStruct; AtexelBufferView: TWGPUTexelBufferView);
  end;

  PWGPUTexelBufferBindingLayout = ^TWGPUTexelBufferBindingLayout;
  TWGPUTexelBufferBindingLayout = record
    chain: TWGPUChainedStruct;
    access: TWGPUTexelBufferAccess;
    format: TWGPUTextureFormat;
    constructor Init(Achain: TWGPUChainedStruct; Aaccess: TWGPUTexelBufferAccess; Aformat: TWGPUTextureFormat);
  end;

  PWGPUTexelBufferViewDescriptor = ^TWGPUTexelBufferViewDescriptor;
  TWGPUTexelBufferViewDescriptor = record
    nextInChain: PWGPUChainedStruct;
    _label: TWGPUStringView;
    format: TWGPUTextureFormat;
    offset: Tuint64_t;
    size: Tuint64_t;
    constructor Init(AnextInChain: PWGPUChainedStruct; Alabel: TWGPUStringView; Aformat: TWGPUTextureFormat; Aoffset: Tuint64_t; Asize: Tuint64_t);
  end;

  PWGPUTexelCopyBufferLayout = ^TWGPUTexelCopyBufferLayout;
  TWGPUTexelCopyBufferLayout = record
    offset: Tuint64_t;
    bytesPerRow: Tuint32_t;
    rowsPerImage: Tuint32_t;
    constructor Init(Aoffset: Tuint64_t; AbytesPerRow: Tuint32_t; ArowsPerImage: Tuint32_t);
  end;

  PWGPUTextureBindingLayout = ^TWGPUTextureBindingLayout;
  TWGPUTextureBindingLayout = record
    nextInChain: PWGPUChainedStruct;
    sampleType: TWGPUTextureSampleType;
    viewDimension: TWGPUTextureViewDimension;
    multisampled: TWGPUBool;
    constructor Init(AnextInChain: PWGPUChainedStruct; AsampleType: TWGPUTextureSampleType; AviewDimension: TWGPUTextureViewDimension; Amultisampled: TWGPUBool);
  end;

  PWGPUTextureBindingViewDimension = ^TWGPUTextureBindingViewDimension;
  TWGPUTextureBindingViewDimension = record
    chain: TWGPUChainedStruct;
    textureBindingViewDimension: TWGPUTextureViewDimension;
    constructor Init(Achain: TWGPUChainedStruct; AtextureBindingViewDimension: TWGPUTextureViewDimension);
  end;

  PWGPUTextureComponentSwizzle = ^TWGPUTextureComponentSwizzle;
  TWGPUTextureComponentSwizzle = record
    r: TWGPUComponentSwizzle;
    g: TWGPUComponentSwizzle;
    b: TWGPUComponentSwizzle;
    a: TWGPUComponentSwizzle;
    constructor Init(Ar: TWGPUComponentSwizzle; Ag: TWGPUComponentSwizzle; Ab: TWGPUComponentSwizzle; Aa: TWGPUComponentSwizzle);
  end;

  PWGPUUsageBindingResource = ^TWGPUUsageBindingResource;
  TWGPUUsageBindingResource = record
    nextInChain: PWGPUChainedStruct;
    buffer: TWGPUBuffer;
    texture: TWGPUTexture;
    constructor Init(AnextInChain: PWGPUChainedStruct; Abuffer: TWGPUBuffer; Atexture: TWGPUTexture);
  end;

  PWGPUVertexAttribute = ^TWGPUVertexAttribute;
  TWGPUVertexAttribute = record
    nextInChain: PWGPUChainedStruct;
    format: TWGPUVertexFormat;
    offset: Tuint64_t;
    shaderLocation: Tuint32_t;
    constructor Init(AnextInChain: PWGPUChainedStruct; Aformat: TWGPUVertexFormat; Aoffset: Tuint64_t; AshaderLocation: Tuint32_t);
  end;

  PWGPUYCbCrVkDescriptor = ^TWGPUYCbCrVkDescriptor;
  TWGPUYCbCrVkDescriptor = record
    chain: TWGPUChainedStruct;
    vkFormat: Tuint32_t;
    vkYCbCrModel: Tuint32_t;
    vkYCbCrRange: Tuint32_t;
    vkComponentSwizzleRed: Tuint32_t;
    vkComponentSwizzleGreen: Tuint32_t;
    vkComponentSwizzleBlue: Tuint32_t;
    vkComponentSwizzleAlpha: Tuint32_t;
    vkXChromaOffset: Tuint32_t;
    vkYChromaOffset: Tuint32_t;
    vkChromaFilter: TWGPUFilterMode;
    forceExplicitReconstruction: TWGPUBool;
    externalFormat: Tuint64_t;
    constructor Init(Achain: TWGPUChainedStruct; AvkFormat: Tuint32_t; AvkYCbCrModel: Tuint32_t; AvkYCbCrRange: Tuint32_t; AvkComponentSwizzleRed: Tuint32_t; AvkComponentSwizzleGreen: Tuint32_t; AvkComponentSwizzleBlue: Tuint32_t; AvkComponentSwizzleAlpha: Tuint32_t; AvkXChromaOffset: Tuint32_t; AvkYChromaOffset: Tuint32_t; AvkChromaFilter: TWGPUFilterMode; AforceExplicitReconstruction: TWGPUBool; AexternalFormat: Tuint64_t);
  end;

  PWGPUAdapterPropertiesMemoryHeaps = ^TWGPUAdapterPropertiesMemoryHeaps;
  TWGPUAdapterPropertiesMemoryHeaps = record
    chain: TWGPUChainedStruct;
    heapCount: Tsize_t;
    heapInfo: PWGPUMemoryHeapInfo;
    constructor Init(Achain: TWGPUChainedStruct; AheapCount: Tsize_t; AheapInfo: PWGPUMemoryHeapInfo);
  end;

  PWGPUAdapterPropertiesSubgroupMatrixConfigs = ^TWGPUAdapterPropertiesSubgroupMatrixConfigs;
  TWGPUAdapterPropertiesSubgroupMatrixConfigs = record
    chain: TWGPUChainedStruct;
    configCount: Tsize_t;
    configs: PWGPUSubgroupMatrixConfig;
    constructor Init(Achain: TWGPUChainedStruct; AconfigCount: Tsize_t; Aconfigs: PWGPUSubgroupMatrixConfig);
  end;

  PWGPUAHardwareBufferProperties = ^TWGPUAHardwareBufferProperties;
  TWGPUAHardwareBufferProperties = record
    yCbCrInfo: TWGPUYCbCrVkDescriptor;
    constructor Init(AyCbCrInfo: TWGPUYCbCrVkDescriptor);
  end;

  PWGPUBindGroupEntry = ^TWGPUBindGroupEntry;
  TWGPUBindGroupEntry = record
    nextInChain: PWGPUChainedStruct;
    binding: Tuint32_t;
    buffer: TWGPUBuffer;
    offset: Tuint64_t;
    size: Tuint64_t;
    sampler: TWGPUSampler;
    textureView: TWGPUTextureView;
    constructor Init(AnextInChain: PWGPUChainedStruct; Abinding: Tuint32_t; Abuffer: TWGPUBuffer; Aoffset: Tuint64_t; Asize: Tuint64_t; Asampler: TWGPUSampler; AtextureView: TWGPUTextureView);
  end;

  PWGPUBindGroupLayoutEntry = ^TWGPUBindGroupLayoutEntry;
  TWGPUBindGroupLayoutEntry = record
    nextInChain: PWGPUChainedStruct;
    binding: Tuint32_t;
    visibility: TWGPUShaderStage;
    bindingArraySize: Tuint32_t;
    buffer: TWGPUBufferBindingLayout;
    sampler: TWGPUSamplerBindingLayout;
    texture: TWGPUTextureBindingLayout;
    storageTexture: TWGPUStorageTextureBindingLayout;
    constructor Init(AnextInChain: PWGPUChainedStruct; Abinding: Tuint32_t; Avisibility: TWGPUShaderStage; AbindingArraySize: Tuint32_t; Abuffer: TWGPUBufferBindingLayout; Asampler: TWGPUSamplerBindingLayout; Atexture: TWGPUTextureBindingLayout; AstorageTexture: TWGPUStorageTextureBindingLayout);
  end;

  PWGPUBlendState = ^TWGPUBlendState;
  TWGPUBlendState = record
    color: TWGPUBlendComponent;
    alpha: TWGPUBlendComponent;
    constructor Init(Acolor: TWGPUBlendComponent; Aalpha: TWGPUBlendComponent);
  end;

  PWGPUBufferDescriptor = ^TWGPUBufferDescriptor;
  TWGPUBufferDescriptor = record
    nextInChain: PWGPUChainedStruct;
    _label: TWGPUStringView;
    usage: TWGPUBufferUsage;
    size: Tuint64_t;
    mappedAtCreation: TWGPUBool;
    constructor Init(AnextInChain: PWGPUChainedStruct; Alabel: TWGPUStringView; Ausage: TWGPUBufferUsage; Asize: Tuint64_t; AmappedAtCreation: TWGPUBool);
  end;

  PWGPUCommandEncoderDescriptor = ^TWGPUCommandEncoderDescriptor;
  TWGPUCommandEncoderDescriptor = record
    nextInChain: PWGPUChainedStruct;
    _label: TWGPUStringView;
    constructor Init(AnextInChain: PWGPUChainedStruct; Alabel: TWGPUStringView);
  end;

  PWGPUCompilationMessage = ^TWGPUCompilationMessage;
  TWGPUCompilationMessage = record
    nextInChain: PWGPUChainedStruct;
    message: TWGPUStringView;
    _type: TWGPUCompilationMessageType;
    lineNum: Tuint64_t;
    linePos: Tuint64_t;
    offset: Tuint64_t;
    length: Tuint64_t;
    constructor Init(AnextInChain: PWGPUChainedStruct; Amessage: TWGPUStringView; Atype: TWGPUCompilationMessageType; AlineNum: Tuint64_t; AlinePos: Tuint64_t; Aoffset: Tuint64_t; Alength: Tuint64_t);
  end;

  PWGPUComputePassDescriptor = ^TWGPUComputePassDescriptor;
  TWGPUComputePassDescriptor = record
    nextInChain: PWGPUChainedStruct;
    _label: TWGPUStringView;
    timestampWrites: PWGPUPassTimestampWrites;
    constructor Init(AnextInChain: PWGPUChainedStruct; Alabel: TWGPUStringView; AtimestampWrites: PWGPUPassTimestampWrites);
  end;

  PWGPUComputeState = ^TWGPUComputeState;
  TWGPUComputeState = record
    nextInChain: PWGPUChainedStruct;
    module: TWGPUShaderModule;
    entryPoint: TWGPUStringView;
    constantCount: Tsize_t;
    constants: PWGPUConstantEntry;
    constructor Init(AnextInChain: PWGPUChainedStruct; Amodule: TWGPUShaderModule; AentryPoint: TWGPUStringView; AconstantCount: Tsize_t; Aconstants: PWGPUConstantEntry);
  end;

  PWGPUDawnDrmFormatCapabilities = ^TWGPUDawnDrmFormatCapabilities;
  TWGPUDawnDrmFormatCapabilities = record
    chain: TWGPUChainedStruct;
    propertiesCount: Tsize_t;
    properties: PWGPUDawnDrmFormatProperties;
    constructor Init(Achain: TWGPUChainedStruct; ApropertiesCount: Tsize_t; Aproperties: PWGPUDawnDrmFormatProperties);
  end;

  PWGPUDepthStencilState = ^TWGPUDepthStencilState;
  TWGPUDepthStencilState = record
    nextInChain: PWGPUChainedStruct;
    format: TWGPUTextureFormat;
    depthWriteEnabled: TWGPUOptionalBool;
    depthCompare: TWGPUCompareFunction;
    stencilFront: TWGPUStencilFaceState;
    stencilBack: TWGPUStencilFaceState;
    stencilReadMask: Tuint32_t;
    stencilWriteMask: Tuint32_t;
    depthBias: Tint32_t;
    depthBiasSlopeScale: single;
    depthBiasClamp: single;
    constructor Init(AnextInChain: PWGPUChainedStruct; Aformat: TWGPUTextureFormat; AdepthWriteEnabled: TWGPUOptionalBool; AdepthCompare: TWGPUCompareFunction; AstencilFront: TWGPUStencilFaceState; AstencilBack: TWGPUStencilFaceState; AstencilReadMask: Tuint32_t; AstencilWriteMask: Tuint32_t; AdepthBias: Tint32_t; AdepthBiasSlopeScale: single; AdepthBiasClamp: single);
  end;

  PWGPUExternalTextureDescriptor = ^TWGPUExternalTextureDescriptor;
  TWGPUExternalTextureDescriptor = record
    nextInChain: PWGPUChainedStruct;
    _label: TWGPUStringView;
    plane0: TWGPUTextureView;
    plane1: TWGPUTextureView;
    cropOrigin: TWGPUOrigin2D;
    cropSize: TWGPUExtent2D;
    apparentSize: TWGPUExtent2D;
    doYuvToRgbConversionOnly: TWGPUBool;
    yuvToRgbConversionMatrix: Psingle;
    srcTransferFunctionParameters: Psingle;
    dstTransferFunctionParameters: Psingle;
    gamutConversionMatrix: Psingle;
    mirrored: TWGPUBool;
    rotation: TWGPUExternalTextureRotation;
    constructor Init(AnextInChain: PWGPUChainedStruct; Alabel: TWGPUStringView; Aplane0: TWGPUTextureView; Aplane1: TWGPUTextureView; AcropOrigin: TWGPUOrigin2D; AcropSize: TWGPUExtent2D; AapparentSize: TWGPUExtent2D; AdoYuvToRgbConversionOnly: TWGPUBool; AyuvToRgbConversionMatrix: Psingle; AsrcTransferFunctionParameters: Psingle; AdstTransferFunctionParameters: Psingle; AgamutConversionMatrix: Psingle; Amirrored: TWGPUBool; Arotation: TWGPUExternalTextureRotation);
  end;

  PWGPUFutureWaitInfo = ^TWGPUFutureWaitInfo;
  TWGPUFutureWaitInfo = record
    future: TWGPUFuture;
    completed: TWGPUBool;
    constructor Init(Afuture: TWGPUFuture; Acompleted: TWGPUBool);
  end;

  PWGPUImageCopyExternalTexture = ^TWGPUImageCopyExternalTexture;
  TWGPUImageCopyExternalTexture = record
    nextInChain: PWGPUChainedStruct;
    externalTexture: TWGPUExternalTexture;
    origin: TWGPUOrigin3D;
    naturalSize: TWGPUExtent2D;
    constructor Init(AnextInChain: PWGPUChainedStruct; AexternalTexture: TWGPUExternalTexture; Aorigin: TWGPUOrigin3D; AnaturalSize: TWGPUExtent2D);
  end;

  PWGPUInstanceDescriptor = ^TWGPUInstanceDescriptor;
  TWGPUInstanceDescriptor = record
    nextInChain: PWGPUChainedStruct;
    requiredFeatureCount: Tsize_t;
    requiredFeatures: PWGPUInstanceFeatureName;
    requiredLimits: PWGPUInstanceLimits;
    constructor Init(AnextInChain: PWGPUChainedStruct; ArequiredFeatureCount: Tsize_t; ArequiredFeatures: PWGPUInstanceFeatureName; ArequiredLimits: PWGPUInstanceLimits);
  end;

  PWGPULimits = ^TWGPULimits;
  TWGPULimits = record
    nextInChain: PWGPUChainedStruct;
    maxTextureDimension1D: Tuint32_t;
    maxTextureDimension2D: Tuint32_t;
    maxTextureDimension3D: Tuint32_t;
    maxTextureArrayLayers: Tuint32_t;
    maxBindGroups: Tuint32_t;
    maxBindGroupsPlusVertexBuffers: Tuint32_t;
    maxBindingsPerBindGroup: Tuint32_t;
    maxDynamicUniformBuffersPerPipelineLayout: Tuint32_t;
    maxDynamicStorageBuffersPerPipelineLayout: Tuint32_t;
    maxSampledTexturesPerShaderStage: Tuint32_t;
    maxSamplersPerShaderStage: Tuint32_t;
    maxStorageBuffersPerShaderStage: Tuint32_t;
    maxStorageTexturesPerShaderStage: Tuint32_t;
    maxUniformBuffersPerShaderStage: Tuint32_t;
    maxUniformBufferBindingSize: Tuint64_t;
    maxStorageBufferBindingSize: Tuint64_t;
    minUniformBufferOffsetAlignment: Tuint32_t;
    minStorageBufferOffsetAlignment: Tuint32_t;
    maxVertexBuffers: Tuint32_t;
    maxBufferSize: Tuint64_t;
    maxVertexAttributes: Tuint32_t;
    maxVertexBufferArrayStride: Tuint32_t;
    maxInterStageShaderVariables: Tuint32_t;
    maxColorAttachments: Tuint32_t;
    maxColorAttachmentBytesPerSample: Tuint32_t;
    maxComputeWorkgroupStorageSize: Tuint32_t;
    maxComputeInvocationsPerWorkgroup: Tuint32_t;
    maxComputeWorkgroupSizeX: Tuint32_t;
    maxComputeWorkgroupSizeY: Tuint32_t;
    maxComputeWorkgroupSizeZ: Tuint32_t;
    maxComputeWorkgroupsPerDimension: Tuint32_t;
    maxImmediateSize: Tuint32_t;
    constructor Init(AnextInChain: PWGPUChainedStruct; AmaxTextureDimension1D: Tuint32_t; AmaxTextureDimension2D: Tuint32_t; AmaxTextureDimension3D: Tuint32_t; AmaxTextureArrayLayers: Tuint32_t; AmaxBindGroups: Tuint32_t; AmaxBindGroupsPlusVertexBuffers: Tuint32_t; AmaxBindingsPerBindGroup: Tuint32_t; AmaxDynamicUniformBuffersPerPipelineLayout: Tuint32_t; AmaxDynamicStorageBuffersPerPipelineLayout: Tuint32_t; AmaxSampledTexturesPerShaderStage: Tuint32_t; AmaxSamplersPerShaderStage: Tuint32_t; AmaxStorageBuffersPerShaderStage: Tuint32_t; AmaxStorageTexturesPerShaderStage: Tuint32_t; AmaxUniformBuffersPerShaderStage: Tuint32_t; AmaxUniformBufferBindingSize: Tuint64_t; AmaxStorageBufferBindingSize: Tuint64_t; AminUniformBufferOffsetAlignment: Tuint32_t; AminStorageBufferOffsetAlignment: Tuint32_t; AmaxVertexBuffers: Tuint32_t; AmaxBufferSize: Tuint64_t; AmaxVertexAttributes: Tuint32_t; AmaxVertexBufferArrayStride: Tuint32_t; AmaxInterStageShaderVariables: Tuint32_t; AmaxColorAttachments: Tuint32_t; AmaxColorAttachmentBytesPerSample: Tuint32_t; AmaxComputeWorkgroupStorageSize: Tuint32_t; AmaxComputeInvocationsPerWorkgroup: Tuint32_t; AmaxComputeWorkgroupSizeX: Tuint32_t; AmaxComputeWorkgroupSizeY: Tuint32_t; AmaxComputeWorkgroupSizeZ: Tuint32_t; AmaxComputeWorkgroupsPerDimension: Tuint32_t; AmaxImmediateSize: Tuint32_t);
  end;

  PWGPUPipelineLayoutPixelLocalStorage = ^TWGPUPipelineLayoutPixelLocalStorage;
  TWGPUPipelineLayoutPixelLocalStorage = record
    chain: TWGPUChainedStruct;
    totalPixelLocalStorageSize: Tuint64_t;
    storageAttachmentCount: Tsize_t;
    storageAttachments: PWGPUPipelineLayoutStorageAttachment;
    constructor Init(Achain: TWGPUChainedStruct; AtotalPixelLocalStorageSize: Tuint64_t; AstorageAttachmentCount: Tsize_t; AstorageAttachments: PWGPUPipelineLayoutStorageAttachment);
  end;

  PWGPURenderBundleEncoderDescriptor = ^TWGPURenderBundleEncoderDescriptor;
  TWGPURenderBundleEncoderDescriptor = record
    nextInChain: PWGPUChainedStruct;
    _label: TWGPUStringView;
    colorFormatCount: Tsize_t;
    colorFormats: PWGPUTextureFormat;
    depthStencilFormat: TWGPUTextureFormat;
    sampleCount: Tuint32_t;
    depthReadOnly: TWGPUBool;
    stencilReadOnly: TWGPUBool;
    constructor Init(AnextInChain: PWGPUChainedStruct; Alabel: TWGPUStringView; AcolorFormatCount: Tsize_t; AcolorFormats: PWGPUTextureFormat; AdepthStencilFormat: TWGPUTextureFormat; AsampleCount: Tuint32_t; AdepthReadOnly: TWGPUBool; AstencilReadOnly: TWGPUBool);
  end;

  PWGPURenderPassColorAttachment = ^TWGPURenderPassColorAttachment;
  TWGPURenderPassColorAttachment = record
    nextInChain: PWGPUChainedStruct;
    view: TWGPUTextureView;
    depthSlice: Tuint32_t;
    resolveTarget: TWGPUTextureView;
    loadOp: TWGPULoadOp;
    storeOp: TWGPUStoreOp;
    clearValue: TWGPUColor;
    constructor Init(AnextInChain: PWGPUChainedStruct; Aview: TWGPUTextureView; AdepthSlice: Tuint32_t; AresolveTarget: TWGPUTextureView; AloadOp: TWGPULoadOp; AstoreOp: TWGPUStoreOp; AclearValue: TWGPUColor);
  end;

  PWGPURenderPassRenderAreaRect = ^TWGPURenderPassRenderAreaRect;
  TWGPURenderPassRenderAreaRect = record
    chain: TWGPUChainedStruct;
    origin: TWGPUOrigin2D;
    size: TWGPUExtent2D;
    constructor Init(Achain: TWGPUChainedStruct; Aorigin: TWGPUOrigin2D; Asize: TWGPUExtent2D);
  end;

  PWGPURenderPassStorageAttachment = ^TWGPURenderPassStorageAttachment;
  TWGPURenderPassStorageAttachment = record
    nextInChain: PWGPUChainedStruct;
    offset: Tuint64_t;
    storage: TWGPUTextureView;
    loadOp: TWGPULoadOp;
    storeOp: TWGPUStoreOp;
    clearValue: TWGPUColor;
    constructor Init(AnextInChain: PWGPUChainedStruct; Aoffset: Tuint64_t; Astorage: TWGPUTextureView; AloadOp: TWGPULoadOp; AstoreOp: TWGPUStoreOp; AclearValue: TWGPUColor);
  end;

  PWGPURequestAdapterOptions = ^TWGPURequestAdapterOptions;
  TWGPURequestAdapterOptions = record
    nextInChain: PWGPUChainedStruct;
    featureLevel: TWGPUFeatureLevel;
    powerPreference: TWGPUPowerPreference;
    forceFallbackAdapter: TWGPUBool;
    backendType: TWGPUBackendType;
    compatibleSurface: TWGPUSurface;
    constructor Init(AnextInChain: PWGPUChainedStruct; AfeatureLevel: TWGPUFeatureLevel; ApowerPreference: TWGPUPowerPreference; AforceFallbackAdapter: TWGPUBool; AbackendType: TWGPUBackendType; AcompatibleSurface: TWGPUSurface);
  end;

  PWGPUSamplerDescriptor = ^TWGPUSamplerDescriptor;
  TWGPUSamplerDescriptor = record
    nextInChain: PWGPUChainedStruct;
    _label: TWGPUStringView;
    addressModeU: TWGPUAddressMode;
    addressModeV: TWGPUAddressMode;
    addressModeW: TWGPUAddressMode;
    magFilter: TWGPUFilterMode;
    minFilter: TWGPUFilterMode;
    mipmapFilter: TWGPUMipmapFilterMode;
    lodMinClamp: single;
    lodMaxClamp: single;
    compare: TWGPUCompareFunction;
    maxAnisotropy: Tuint16_t;
    constructor Init(AnextInChain: PWGPUChainedStruct; Alabel: TWGPUStringView; AaddressModeU: TWGPUAddressMode; AaddressModeV: TWGPUAddressMode; AaddressModeW: TWGPUAddressMode; AmagFilter: TWGPUFilterMode; AminFilter: TWGPUFilterMode; AmipmapFilter: TWGPUMipmapFilterMode; AlodMinClamp: single; AlodMaxClamp: single; Acompare: TWGPUCompareFunction; AmaxAnisotropy: Tuint16_t);
  end;

  PWGPUShaderModuleDescriptor = ^TWGPUShaderModuleDescriptor;
  TWGPUShaderModuleDescriptor = record
    nextInChain: PWGPUChainedStruct;
    _label: TWGPUStringView;
    constructor Init(AnextInChain: PWGPUChainedStruct; Alabel: TWGPUStringView);
  end;

  PWGPUSharedBufferMemoryDescriptor = ^TWGPUSharedBufferMemoryDescriptor;
  TWGPUSharedBufferMemoryDescriptor = record
    nextInChain: PWGPUChainedStruct;
    _label: TWGPUStringView;
    constructor Init(AnextInChain: PWGPUChainedStruct; Alabel: TWGPUStringView);
  end;

  PWGPUSharedFenceDescriptor = ^TWGPUSharedFenceDescriptor;
  TWGPUSharedFenceDescriptor = record
    nextInChain: PWGPUChainedStruct;
    _label: TWGPUStringView;
    constructor Init(AnextInChain: PWGPUChainedStruct; Alabel: TWGPUStringView);
  end;

  PWGPUSharedFenceExportInfo = ^TWGPUSharedFenceExportInfo;
  TWGPUSharedFenceExportInfo = record
    nextInChain: PWGPUChainedStruct;
    _type: TWGPUSharedFenceType;
    constructor Init(AnextInChain: PWGPUChainedStruct; Atype: TWGPUSharedFenceType);
  end;

  PWGPUSharedTextureMemoryAHardwareBufferProperties = ^TWGPUSharedTextureMemoryAHardwareBufferProperties;
  TWGPUSharedTextureMemoryAHardwareBufferProperties = record
    chain: TWGPUChainedStruct;
    yCbCrInfo: TWGPUYCbCrVkDescriptor;
    constructor Init(Achain: TWGPUChainedStruct; AyCbCrInfo: TWGPUYCbCrVkDescriptor);
  end;

  PWGPUSharedTextureMemoryBeginAccessDescriptor = ^TWGPUSharedTextureMemoryBeginAccessDescriptor;
  TWGPUSharedTextureMemoryBeginAccessDescriptor = record
    nextInChain: PWGPUChainedStruct;
    concurrentRead: TWGPUBool;
    initialized: TWGPUBool;
    fenceCount: Tsize_t;
    fences: PWGPUSharedFence;
    signaledValueCount: Tsize_t;
    signaledValues: Puint64_t;
    constructor Init(AnextInChain: PWGPUChainedStruct; AconcurrentRead: TWGPUBool; Ainitialized: TWGPUBool; AfenceCount: Tsize_t; Afences: PWGPUSharedFence; AsignaledValueCount: Tsize_t; AsignaledValues: Puint64_t);
  end;

  PWGPUSharedTextureMemoryDmaBufDescriptor = ^TWGPUSharedTextureMemoryDmaBufDescriptor;
  TWGPUSharedTextureMemoryDmaBufDescriptor = record
    chain: TWGPUChainedStruct;
    size: TWGPUExtent3D;
    drmFormat: Tuint32_t;
    drmModifier: Tuint64_t;
    planeCount: Tsize_t;
    planes: PWGPUSharedTextureMemoryDmaBufPlane;
    constructor Init(Achain: TWGPUChainedStruct; Asize: TWGPUExtent3D; AdrmFormat: Tuint32_t; AdrmModifier: Tuint64_t; AplaneCount: Tsize_t; Aplanes: PWGPUSharedTextureMemoryDmaBufPlane);
  end;

  PWGPUSharedTextureMemoryMetalEndAccessState = ^TWGPUSharedTextureMemoryMetalEndAccessState;
  TWGPUSharedTextureMemoryMetalEndAccessState = record
    chain: TWGPUChainedStruct;
    commandsScheduledFuture: TWGPUFuture;
    constructor Init(Achain: TWGPUChainedStruct; AcommandsScheduledFuture: TWGPUFuture);
  end;

  PWGPUSurfaceDescriptor = ^TWGPUSurfaceDescriptor;
  TWGPUSurfaceDescriptor = record
    nextInChain: PWGPUChainedStruct;
    _label: TWGPUStringView;
    constructor Init(AnextInChain: PWGPUChainedStruct; Alabel: TWGPUStringView);
  end;

  PWGPUTexelCopyBufferInfo = ^TWGPUTexelCopyBufferInfo;
  TWGPUTexelCopyBufferInfo = record
    layout: TWGPUTexelCopyBufferLayout;
    buffer: TWGPUBuffer;
    constructor Init(Alayout: TWGPUTexelCopyBufferLayout; Abuffer: TWGPUBuffer);
  end;

  PWGPUTexelCopyTextureInfo = ^TWGPUTexelCopyTextureInfo;
  TWGPUTexelCopyTextureInfo = record
    texture: TWGPUTexture;
    mipLevel: Tuint32_t;
    origin: TWGPUOrigin3D;
    aspect: TWGPUTextureAspect;
    constructor Init(Atexture: TWGPUTexture; AmipLevel: Tuint32_t; Aorigin: TWGPUOrigin3D; Aaspect: TWGPUTextureAspect);
  end;

  PWGPUTextureComponentSwizzleDescriptor = ^TWGPUTextureComponentSwizzleDescriptor;
  TWGPUTextureComponentSwizzleDescriptor = record
    chain: TWGPUChainedStruct;
    swizzle: TWGPUTextureComponentSwizzle;
    constructor Init(Achain: TWGPUChainedStruct; Aswizzle: TWGPUTextureComponentSwizzle);
  end;

  PWGPUTextureDescriptor = ^TWGPUTextureDescriptor;
  TWGPUTextureDescriptor = record
    nextInChain: PWGPUChainedStruct;
    _label: TWGPUStringView;
    usage: TWGPUTextureUsage;
    dimension: TWGPUTextureDimension;
    size: TWGPUExtent3D;
    format: TWGPUTextureFormat;
    mipLevelCount: Tuint32_t;
    sampleCount: Tuint32_t;
    viewFormatCount: Tsize_t;
    viewFormats: PWGPUTextureFormat;
    constructor Init(AnextInChain: PWGPUChainedStruct; Alabel: TWGPUStringView; Ausage: TWGPUTextureUsage; Adimension: TWGPUTextureDimension; Asize: TWGPUExtent3D; Aformat: TWGPUTextureFormat; AmipLevelCount: Tuint32_t; AsampleCount: Tuint32_t; AviewFormatCount: Tsize_t; AviewFormats: PWGPUTextureFormat);
  end;

  PWGPUVertexBufferLayout = ^TWGPUVertexBufferLayout;
  TWGPUVertexBufferLayout = record
    nextInChain: PWGPUChainedStruct;
    stepMode: TWGPUVertexStepMode;
    arrayStride: Tuint64_t;
    attributeCount: Tsize_t;
    attributes: PWGPUVertexAttribute;
    constructor Init(AnextInChain: PWGPUChainedStruct; AstepMode: TWGPUVertexStepMode; AarrayStride: Tuint64_t; AattributeCount: Tsize_t; Aattributes: PWGPUVertexAttribute);
  end;

  PWGPUAdapterInfo = ^TWGPUAdapterInfo;
  TWGPUAdapterInfo = record
    nextInChain: PWGPUChainedStruct;
    vendor: TWGPUStringView;
    architecture: TWGPUStringView;
    device: TWGPUStringView;
    description: TWGPUStringView;
    backendType: TWGPUBackendType;
    adapterType: TWGPUAdapterType;
    vendorID: Tuint32_t;
    deviceID: Tuint32_t;
    subgroupMinSize: Tuint32_t;
    subgroupMaxSize: Tuint32_t;
    constructor Init(AnextInChain: PWGPUChainedStruct; Avendor: TWGPUStringView; Aarchitecture: TWGPUStringView; Adevice: TWGPUStringView; Adescription: TWGPUStringView; AbackendType: TWGPUBackendType; AadapterType: TWGPUAdapterType; AvendorID: Tuint32_t; AdeviceID: Tuint32_t; AsubgroupMinSize: Tuint32_t; AsubgroupMaxSize: Tuint32_t);
  end;

  PWGPUBindGroupDescriptor = ^TWGPUBindGroupDescriptor;
  TWGPUBindGroupDescriptor = record
    nextInChain: PWGPUChainedStruct;
    _label: TWGPUStringView;
    layout: TWGPUBindGroupLayout;
    entryCount: Tsize_t;
    entries: PWGPUBindGroupEntry;
    constructor Init(AnextInChain: PWGPUChainedStruct; Alabel: TWGPUStringView; Alayout: TWGPUBindGroupLayout; AentryCount: Tsize_t; Aentries: PWGPUBindGroupEntry);
  end;

  PWGPUBindGroupLayoutDescriptor = ^TWGPUBindGroupLayoutDescriptor;
  TWGPUBindGroupLayoutDescriptor = record
    nextInChain: PWGPUChainedStruct;
    _label: TWGPUStringView;
    entryCount: Tsize_t;
    entries: PWGPUBindGroupLayoutEntry;
    constructor Init(AnextInChain: PWGPUChainedStruct; Alabel: TWGPUStringView; AentryCount: Tsize_t; Aentries: PWGPUBindGroupLayoutEntry);
  end;

  PWGPUColorTargetState = ^TWGPUColorTargetState;
  TWGPUColorTargetState = record
    nextInChain: PWGPUChainedStruct;
    format: TWGPUTextureFormat;
    blend: PWGPUBlendState;
    writeMask: TWGPUColorWriteMask;
    constructor Init(AnextInChain: PWGPUChainedStruct; Aformat: TWGPUTextureFormat; Ablend: PWGPUBlendState; AwriteMask: TWGPUColorWriteMask);
  end;

  TWGPUCompilationInfo = record
    nextInChain: PWGPUChainedStruct;
    messageCount: Tsize_t;
    messages: PWGPUCompilationMessage;
    constructor Init(AnextInChain: PWGPUChainedStruct; AmessageCount: Tsize_t; Amessages: PWGPUCompilationMessage);
  end;

  PWGPUComputePipelineDescriptor = ^TWGPUComputePipelineDescriptor;
  TWGPUComputePipelineDescriptor = record
    nextInChain: PWGPUChainedStruct;
    _label: TWGPUStringView;
    layout: TWGPUPipelineLayout;
    compute: TWGPUComputeState;
    constructor Init(AnextInChain: PWGPUChainedStruct; Alabel: TWGPUStringView; Alayout: TWGPUPipelineLayout; Acompute: TWGPUComputeState);
  end;

  PWGPUDawnFormatCapabilities = ^TWGPUDawnFormatCapabilities;
  TWGPUDawnFormatCapabilities = record
    nextInChain: PWGPUChainedStruct;
    constructor Init(AnextInChain: PWGPUChainedStruct);
  end;

  PWGPUDeviceDescriptor = ^TWGPUDeviceDescriptor;
  TWGPUDeviceDescriptor = record
    nextInChain: PWGPUChainedStruct;
    _label: TWGPUStringView;
    requiredFeatureCount: Tsize_t;
    requiredFeatures: PWGPUFeatureName;
    requiredLimits: PWGPULimits;
    defaultQueue: TWGPUQueueDescriptor;
    deviceLostCallbackInfo: TWGPUDeviceLostCallbackInfo;
    uncapturedErrorCallbackInfo: TWGPUUncapturedErrorCallbackInfo;
    constructor Init(AnextInChain: PWGPUChainedStruct; Alabel: TWGPUStringView; ArequiredFeatureCount: Tsize_t; ArequiredFeatures: PWGPUFeatureName; ArequiredLimits: PWGPULimits; AdefaultQueue: TWGPUQueueDescriptor; AdeviceLostCallbackInfo: TWGPUDeviceLostCallbackInfo; AuncapturedErrorCallbackInfo: TWGPUUncapturedErrorCallbackInfo);
  end;

  PWGPUPipelineLayoutDescriptor = ^TWGPUPipelineLayoutDescriptor;
  TWGPUPipelineLayoutDescriptor = record
    nextInChain: PWGPUChainedStruct;
    _label: TWGPUStringView;
    bindGroupLayoutCount: Tsize_t;
    bindGroupLayouts: PWGPUBindGroupLayout;
    immediateSize: Tuint32_t;
    constructor Init(AnextInChain: PWGPUChainedStruct; Alabel: TWGPUStringView; AbindGroupLayoutCount: Tsize_t; AbindGroupLayouts: PWGPUBindGroupLayout; AimmediateSize: Tuint32_t);
  end;

  PWGPURenderPassPixelLocalStorage = ^TWGPURenderPassPixelLocalStorage;
  TWGPURenderPassPixelLocalStorage = record
    chain: TWGPUChainedStruct;
    totalPixelLocalStorageSize: Tuint64_t;
    storageAttachmentCount: Tsize_t;
    storageAttachments: PWGPURenderPassStorageAttachment;
    constructor Init(Achain: TWGPUChainedStruct; AtotalPixelLocalStorageSize: Tuint64_t; AstorageAttachmentCount: Tsize_t; AstorageAttachments: PWGPURenderPassStorageAttachment);
  end;

  PWGPUSharedTextureMemoryDescriptor = ^TWGPUSharedTextureMemoryDescriptor;
  TWGPUSharedTextureMemoryDescriptor = record
    nextInChain: PWGPUChainedStruct;
    _label: TWGPUStringView;
    constructor Init(AnextInChain: PWGPUChainedStruct; Alabel: TWGPUStringView);
  end;

  PWGPUSharedTextureMemoryEndAccessState = ^TWGPUSharedTextureMemoryEndAccessState;
  TWGPUSharedTextureMemoryEndAccessState = record
    nextInChain: PWGPUChainedStruct;
    initialized: TWGPUBool;
    fenceCount: Tsize_t;
    fences: PWGPUSharedFence;
    signaledValueCount: Tsize_t;
    signaledValues: Puint64_t;
    constructor Init(AnextInChain: PWGPUChainedStruct; Ainitialized: TWGPUBool; AfenceCount: Tsize_t; Afences: PWGPUSharedFence; AsignaledValueCount: Tsize_t; AsignaledValues: Puint64_t);
  end;

  PWGPUSharedTextureMemoryProperties = ^TWGPUSharedTextureMemoryProperties;
  TWGPUSharedTextureMemoryProperties = record
    nextInChain: PWGPUChainedStruct;
    usage: TWGPUTextureUsage;
    size: TWGPUExtent3D;
    format: TWGPUTextureFormat;
    constructor Init(AnextInChain: PWGPUChainedStruct; Ausage: TWGPUTextureUsage; Asize: TWGPUExtent3D; Aformat: TWGPUTextureFormat);
  end;

  PWGPUTextureViewDescriptor = ^TWGPUTextureViewDescriptor;
  TWGPUTextureViewDescriptor = record
    nextInChain: PWGPUChainedStruct;
    _label: TWGPUStringView;
    format: TWGPUTextureFormat;
    dimension: TWGPUTextureViewDimension;
    baseMipLevel: Tuint32_t;
    mipLevelCount: Tuint32_t;
    baseArrayLayer: Tuint32_t;
    arrayLayerCount: Tuint32_t;
    aspect: TWGPUTextureAspect;
    usage: TWGPUTextureUsage;
    constructor Init(AnextInChain: PWGPUChainedStruct; Alabel: TWGPUStringView; Aformat: TWGPUTextureFormat; Adimension: TWGPUTextureViewDimension; AbaseMipLevel: Tuint32_t; AmipLevelCount: Tuint32_t; AbaseArrayLayer: Tuint32_t; AarrayLayerCount: Tuint32_t; Aaspect: TWGPUTextureAspect; Ausage: TWGPUTextureUsage);
  end;

  PWGPUVertexState = ^TWGPUVertexState;
  TWGPUVertexState = record
    nextInChain: PWGPUChainedStruct;
    module: TWGPUShaderModule;
    entryPoint: TWGPUStringView;
    constantCount: Tsize_t;
    constants: PWGPUConstantEntry;
    bufferCount: Tsize_t;
    buffers: PWGPUVertexBufferLayout;
    constructor Init(AnextInChain: PWGPUChainedStruct; Amodule: TWGPUShaderModule; AentryPoint: TWGPUStringView; AconstantCount: Tsize_t; Aconstants: PWGPUConstantEntry; AbufferCount: Tsize_t; Abuffers: PWGPUVertexBufferLayout);
  end;

  PWGPUFragmentState = ^TWGPUFragmentState;
  TWGPUFragmentState = record
    nextInChain: PWGPUChainedStruct;
    module: TWGPUShaderModule;
    entryPoint: TWGPUStringView;
    constantCount: Tsize_t;
    constants: PWGPUConstantEntry;
    targetCount: Tsize_t;
    targets: PWGPUColorTargetState;
    constructor Init(AnextInChain: PWGPUChainedStruct; Amodule: TWGPUShaderModule; AentryPoint: TWGPUStringView; AconstantCount: Tsize_t; Aconstants: PWGPUConstantEntry; AtargetCount: Tsize_t; Atargets: PWGPUColorTargetState);
  end;

  PWGPURenderPassDescriptor = ^TWGPURenderPassDescriptor;
  TWGPURenderPassDescriptor = record
    nextInChain: PWGPUChainedStruct;
    _label: TWGPUStringView;
    colorAttachmentCount: Tsize_t;
    colorAttachments: PWGPURenderPassColorAttachment;
    depthStencilAttachment: PWGPURenderPassDepthStencilAttachment;
    occlusionQuerySet: TWGPUQuerySet;
    timestampWrites: PWGPUPassTimestampWrites;
    constructor Init(AnextInChain: PWGPUChainedStruct; Alabel: TWGPUStringView; AcolorAttachmentCount: Tsize_t; AcolorAttachments: PWGPURenderPassColorAttachment; AdepthStencilAttachment: PWGPURenderPassDepthStencilAttachment; AocclusionQuerySet: TWGPUQuerySet; AtimestampWrites: PWGPUPassTimestampWrites);
  end;

  PWGPURenderPipelineDescriptor = ^TWGPURenderPipelineDescriptor;
  TWGPURenderPipelineDescriptor = record
    nextInChain: PWGPUChainedStruct;
    _label: TWGPUStringView;
    layout: TWGPUPipelineLayout;
    vertex: TWGPUVertexState;
    primitive: TWGPUPrimitiveState;
    depthStencil: PWGPUDepthStencilState;
    multisample: TWGPUMultisampleState;
    fragment: PWGPUFragmentState;
    constructor Init(AnextInChain: PWGPUChainedStruct; Alabel: TWGPUStringView; Alayout: TWGPUPipelineLayout; Avertex: TWGPUVertexState; Aprimitive: TWGPUPrimitiveState; AdepthStencil: PWGPUDepthStencilState; Amultisample: TWGPUMultisampleState; Afragment: PWGPUFragmentState);
  end;

function emscripten_webgpu_get_device: TWGPUDevice; cdecl; external libwebgpu_dawn;

type
  TWGPUProcCreateInstance = function(descriptor: PWGPUInstanceDescriptor): TWGPUInstance; cdecl;
  TWGPUProcGetInstanceFeatures = procedure(features: PWGPUSupportedInstanceFeatures); cdecl;
  TWGPUProcGetInstanceLimits = function(limits: PWGPUInstanceLimits): TWGPUStatus; cdecl;
  TWGPUProcHasInstanceFeature = function(feature: TWGPUInstanceFeatureName): TWGPUBool; cdecl;
  TWGPUProcGetProcAddress = function(procName: TWGPUStringView): TWGPUProc; cdecl;
  TWGPUProcAdapterCreateDevice = function(adapter: TWGPUAdapter; descriptor: PWGPUDeviceDescriptor): TWGPUDevice; cdecl;
  TWGPUProcAdapterGetFeatures = procedure(adapter: TWGPUAdapter; features: PWGPUSupportedFeatures); cdecl;
  TWGPUProcAdapterGetFormatCapabilities = function(adapter: TWGPUAdapter; format: TWGPUTextureFormat; capabilities: PWGPUDawnFormatCapabilities): TWGPUStatus; cdecl;
  TWGPUProcAdapterGetInfo = function(adapter: TWGPUAdapter; info: PWGPUAdapterInfo): TWGPUStatus; cdecl;
  TWGPUProcAdapterGetInstance = function(adapter: TWGPUAdapter): TWGPUInstance; cdecl;
  TWGPUProcAdapterGetLimits = function(adapter: TWGPUAdapter; limits: PWGPULimits): TWGPUStatus; cdecl;
  TWGPUProcAdapterHasFeature = function(adapter: TWGPUAdapter; feature: TWGPUFeatureName): TWGPUBool; cdecl;
  TWGPUProcAdapterRequestDevice = function(adapter: TWGPUAdapter; descriptor: PWGPUDeviceDescriptor; callbackInfo: TWGPURequestDeviceCallbackInfo): TWGPUFuture; cdecl;
  TWGPUProcAdapterAddRef = procedure(adapter: TWGPUAdapter); cdecl;
  TWGPUProcAdapterRelease = procedure(adapter: TWGPUAdapter); cdecl;
  TWGPUProcAdapterInfoFreeMembers = procedure(adapterInfo: TWGPUAdapterInfo); cdecl;
  TWGPUProcAdapterPropertiesMemoryHeapsFreeMembers = procedure(adapterPropertiesMemoryHeaps: TWGPUAdapterPropertiesMemoryHeaps); cdecl;
  TWGPUProcAdapterPropertiesSubgroupMatrixConfigsFreeMembers = procedure(adapterPropertiesSubgroupMatrixConfigs: TWGPUAdapterPropertiesSubgroupMatrixConfigs); cdecl;
  TWGPUProcBindGroupSetLabel = procedure(bindGroup: TWGPUBindGroup; _label: TWGPUStringView); cdecl;
  TWGPUProcBindGroupAddRef = procedure(bindGroup: TWGPUBindGroup); cdecl;
  TWGPUProcBindGroupRelease = procedure(bindGroup: TWGPUBindGroup); cdecl;
  TWGPUProcBindGroupLayoutSetLabel = procedure(bindGroupLayout: TWGPUBindGroupLayout; _label: TWGPUStringView); cdecl;
  TWGPUProcBindGroupLayoutAddRef = procedure(bindGroupLayout: TWGPUBindGroupLayout); cdecl;
  TWGPUProcBindGroupLayoutRelease = procedure(bindGroupLayout: TWGPUBindGroupLayout); cdecl;
  TWGPUProcBufferCreateTexelView = function(buffer: TWGPUBuffer; descriptor: PWGPUTexelBufferViewDescriptor): TWGPUTexelBufferView; cdecl;
  TWGPUProcBufferDestroy = procedure(buffer: TWGPUBuffer); cdecl;
  TWGPUProcBufferGetConstMappedRange = function(buffer: TWGPUBuffer; offset: Tsize_t; size: Tsize_t): pointer; cdecl;
  TWGPUProcBufferGetMappedRange = function(buffer: TWGPUBuffer; offset: Tsize_t; size: Tsize_t): pointer; cdecl;
  TWGPUProcBufferGetMapState = function(buffer: TWGPUBuffer): TWGPUBufferMapState; cdecl;
  TWGPUProcBufferGetSize = function(buffer: TWGPUBuffer): Tuint64_t; cdecl;
  TWGPUProcBufferGetUsage = function(buffer: TWGPUBuffer): TWGPUBufferUsage; cdecl;
  TWGPUProcBufferMapAsync = function(buffer: TWGPUBuffer; mode: TWGPUMapMode; offset: Tsize_t; size: Tsize_t; callbackInfo: TWGPUBufferMapCallbackInfo): TWGPUFuture; cdecl;
  TWGPUProcBufferReadMappedRange = function(buffer: TWGPUBuffer; offset: Tsize_t; data: pointer; size: Tsize_t): TWGPUStatus; cdecl;
  TWGPUProcBufferSetLabel = procedure(buffer: TWGPUBuffer; _label: TWGPUStringView); cdecl;
  TWGPUProcBufferUnmap = procedure(buffer: TWGPUBuffer); cdecl;
  TWGPUProcBufferWriteMappedRange = function(buffer: TWGPUBuffer; offset: Tsize_t; data: pointer; size: Tsize_t): TWGPUStatus; cdecl;
  TWGPUProcBufferAddRef = procedure(buffer: TWGPUBuffer); cdecl;
  TWGPUProcBufferRelease = procedure(buffer: TWGPUBuffer); cdecl;
  TWGPUProcCommandBufferSetLabel = procedure(commandBuffer: TWGPUCommandBuffer; _label: TWGPUStringView); cdecl;
  TWGPUProcCommandBufferAddRef = procedure(commandBuffer: TWGPUCommandBuffer); cdecl;
  TWGPUProcCommandBufferRelease = procedure(commandBuffer: TWGPUCommandBuffer); cdecl;
  TWGPUProcCommandEncoderBeginComputePass = function(commandEncoder: TWGPUCommandEncoder; descriptor: PWGPUComputePassDescriptor): TWGPUComputePassEncoder; cdecl;
  TWGPUProcCommandEncoderBeginRenderPass = function(commandEncoder: TWGPUCommandEncoder; descriptor: PWGPURenderPassDescriptor): TWGPURenderPassEncoder; cdecl;
  TWGPUProcCommandEncoderClearBuffer = procedure(commandEncoder: TWGPUCommandEncoder; buffer: TWGPUBuffer; offset: Tuint64_t; size: Tuint64_t); cdecl;
  TWGPUProcCommandEncoderCopyBufferToBuffer = procedure(commandEncoder: TWGPUCommandEncoder; source: TWGPUBuffer; sourceOffset: Tuint64_t; destination: TWGPUBuffer; destinationOffset: Tuint64_t; size: Tuint64_t); cdecl;
  TWGPUProcCommandEncoderCopyBufferToTexture = procedure(commandEncoder: TWGPUCommandEncoder; source: PWGPUTexelCopyBufferInfo; destination: PWGPUTexelCopyTextureInfo; copySize: PWGPUExtent3D); cdecl;
  TWGPUProcCommandEncoderCopyTextureToBuffer = procedure(commandEncoder: TWGPUCommandEncoder; source: PWGPUTexelCopyTextureInfo; destination: PWGPUTexelCopyBufferInfo; copySize: PWGPUExtent3D); cdecl;
  TWGPUProcCommandEncoderCopyTextureToTexture = procedure(commandEncoder: TWGPUCommandEncoder; source: PWGPUTexelCopyTextureInfo; destination: PWGPUTexelCopyTextureInfo; copySize: PWGPUExtent3D); cdecl;
  TWGPUProcCommandEncoderFinish = function(commandEncoder: TWGPUCommandEncoder; descriptor: PWGPUCommandBufferDescriptor): TWGPUCommandBuffer; cdecl;
  TWGPUProcCommandEncoderInjectValidationError = procedure(commandEncoder: TWGPUCommandEncoder; message: TWGPUStringView); cdecl;
  TWGPUProcCommandEncoderInsertDebugMarker = procedure(commandEncoder: TWGPUCommandEncoder; markerLabel: TWGPUStringView); cdecl;
  TWGPUProcCommandEncoderPopDebugGroup = procedure(commandEncoder: TWGPUCommandEncoder); cdecl;
  TWGPUProcCommandEncoderPushDebugGroup = procedure(commandEncoder: TWGPUCommandEncoder; groupLabel: TWGPUStringView); cdecl;
  TWGPUProcCommandEncoderResolveQuerySet = procedure(commandEncoder: TWGPUCommandEncoder; querySet: TWGPUQuerySet; firstQuery: Tuint32_t; queryCount: Tuint32_t; destination: TWGPUBuffer; destinationOffset: Tuint64_t); cdecl;
  TWGPUProcCommandEncoderSetLabel = procedure(commandEncoder: TWGPUCommandEncoder; _label: TWGPUStringView); cdecl;
  TWGPUProcCommandEncoderSetResourceUsage = procedure(commandEncoder: TWGPUCommandEncoder; table: TWGPUResourceTable; resource: PWGPUUsageBindingResource; usage: TWGPUResourceTableUsage); cdecl;
  TWGPUProcCommandEncoderWriteBuffer = procedure(commandEncoder: TWGPUCommandEncoder; buffer: TWGPUBuffer; bufferOffset: Tuint64_t; data: pointer; size: Tsize_t); cdecl;
  TWGPUProcCommandEncoderWriteTimestamp = procedure(commandEncoder: TWGPUCommandEncoder; querySet: TWGPUQuerySet; queryIndex: Tuint32_t); cdecl;
  TWGPUProcCommandEncoderAddRef = procedure(commandEncoder: TWGPUCommandEncoder); cdecl;
  TWGPUProcCommandEncoderRelease = procedure(commandEncoder: TWGPUCommandEncoder); cdecl;
  TWGPUProcComputePassEncoderDispatchWorkgroups = procedure(computePassEncoder: TWGPUComputePassEncoder; workgroupCountX: Tuint32_t; workgroupCountY: Tuint32_t; workgroupCountZ: Tuint32_t); cdecl;
  TWGPUProcComputePassEncoderDispatchWorkgroupsIndirect = procedure(computePassEncoder: TWGPUComputePassEncoder; indirectBuffer: TWGPUBuffer; indirectOffset: Tuint64_t); cdecl;
  TWGPUProcComputePassEncoderEnd = procedure(computePassEncoder: TWGPUComputePassEncoder); cdecl;
  TWGPUProcComputePassEncoderInsertDebugMarker = procedure(computePassEncoder: TWGPUComputePassEncoder; markerLabel: TWGPUStringView); cdecl;
  TWGPUProcComputePassEncoderPopDebugGroup = procedure(computePassEncoder: TWGPUComputePassEncoder); cdecl;
  TWGPUProcComputePassEncoderPushDebugGroup = procedure(computePassEncoder: TWGPUComputePassEncoder; groupLabel: TWGPUStringView); cdecl;
  TWGPUProcComputePassEncoderSetBindGroup = procedure(computePassEncoder: TWGPUComputePassEncoder; groupIndex: Tuint32_t; group: TWGPUBindGroup; dynamicOffsetCount: Tsize_t; dynamicOffsets: Puint32_t); cdecl;
  TWGPUProcComputePassEncoderSetImmediates = procedure(computePassEncoder: TWGPUComputePassEncoder; offset: Tuint32_t; data: pointer; size: Tsize_t); cdecl;
  TWGPUProcComputePassEncoderSetLabel = procedure(computePassEncoder: TWGPUComputePassEncoder; _label: TWGPUStringView); cdecl;
  TWGPUProcComputePassEncoderSetPipeline = procedure(computePassEncoder: TWGPUComputePassEncoder; pipeline: TWGPUComputePipeline); cdecl;
  TWGPUProcComputePassEncoderSetResourceTable = procedure(computePassEncoder: TWGPUComputePassEncoder; table: TWGPUResourceTable); cdecl;
  TWGPUProcComputePassEncoderSetResourceUsage = procedure(computePassEncoder: TWGPUComputePassEncoder; table: TWGPUResourceTable; resource: PWGPUUsageBindingResource; usage: TWGPUResourceTableUsage); cdecl;
  TWGPUProcComputePassEncoderWriteTimestamp = procedure(computePassEncoder: TWGPUComputePassEncoder; querySet: TWGPUQuerySet; queryIndex: Tuint32_t); cdecl;
  TWGPUProcComputePassEncoderAddRef = procedure(computePassEncoder: TWGPUComputePassEncoder); cdecl;
  TWGPUProcComputePassEncoderRelease = procedure(computePassEncoder: TWGPUComputePassEncoder); cdecl;
  TWGPUProcComputePipelineGetBindGroupLayout = function(computePipeline: TWGPUComputePipeline; groupIndex: Tuint32_t): TWGPUBindGroupLayout; cdecl;
  TWGPUProcComputePipelineSetLabel = procedure(computePipeline: TWGPUComputePipeline; _label: TWGPUStringView); cdecl;
  TWGPUProcComputePipelineAddRef = procedure(computePipeline: TWGPUComputePipeline); cdecl;
  TWGPUProcComputePipelineRelease = procedure(computePipeline: TWGPUComputePipeline); cdecl;
  TWGPUProcDawnDrmFormatCapabilitiesFreeMembers = procedure(dawnDrmFormatCapabilities: TWGPUDawnDrmFormatCapabilities); cdecl;
  TWGPUProcDeviceCreateBindGroup = function(device: TWGPUDevice; descriptor: PWGPUBindGroupDescriptor): TWGPUBindGroup; cdecl;
  TWGPUProcDeviceCreateBindGroupLayout = function(device: TWGPUDevice; descriptor: PWGPUBindGroupLayoutDescriptor): TWGPUBindGroupLayout; cdecl;
  TWGPUProcDeviceCreateBuffer = function(device: TWGPUDevice; descriptor: PWGPUBufferDescriptor): TWGPUBuffer; cdecl;
  TWGPUProcDeviceCreateCommandEncoder = function(device: TWGPUDevice; descriptor: PWGPUCommandEncoderDescriptor): TWGPUCommandEncoder; cdecl;
  TWGPUProcDeviceCreateComputePipeline = function(device: TWGPUDevice; descriptor: PWGPUComputePipelineDescriptor): TWGPUComputePipeline; cdecl;
  TWGPUProcDeviceCreateComputePipelineAsync = function(device: TWGPUDevice; descriptor: PWGPUComputePipelineDescriptor; callbackInfo: TWGPUCreateComputePipelineAsyncCallbackInfo): TWGPUFuture; cdecl;
  TWGPUProcDeviceCreateErrorBuffer = function(device: TWGPUDevice; descriptor: PWGPUBufferDescriptor): TWGPUBuffer; cdecl;
  TWGPUProcDeviceCreateErrorComputePipeline = function(device: TWGPUDevice; _label: TWGPUStringView): TWGPUComputePipeline; cdecl;
  TWGPUProcDeviceCreateErrorExternalTexture = function(device: TWGPUDevice): TWGPUExternalTexture; cdecl;
  TWGPUProcDeviceCreateErrorRenderPipeline = function(device: TWGPUDevice; _label: TWGPUStringView): TWGPURenderPipeline; cdecl;
  TWGPUProcDeviceCreateErrorShaderModule = function(device: TWGPUDevice; descriptor: PWGPUShaderModuleDescriptor; errorMessage: TWGPUStringView): TWGPUShaderModule; cdecl;
  TWGPUProcDeviceCreateErrorTexture = function(device: TWGPUDevice; descriptor: PWGPUTextureDescriptor): TWGPUTexture; cdecl;
  TWGPUProcDeviceCreateExternalTexture = function(device: TWGPUDevice; externalTextureDescriptor: PWGPUExternalTextureDescriptor): TWGPUExternalTexture; cdecl;
  TWGPUProcDeviceCreatePipelineLayout = function(device: TWGPUDevice; descriptor: PWGPUPipelineLayoutDescriptor): TWGPUPipelineLayout; cdecl;
  TWGPUProcDeviceCreateQuerySet = function(device: TWGPUDevice; descriptor: PWGPUQuerySetDescriptor): TWGPUQuerySet; cdecl;
  TWGPUProcDeviceCreateRenderBundleEncoder = function(device: TWGPUDevice; descriptor: PWGPURenderBundleEncoderDescriptor): TWGPURenderBundleEncoder; cdecl;
  TWGPUProcDeviceCreateRenderPipeline = function(device: TWGPUDevice; descriptor: PWGPURenderPipelineDescriptor): TWGPURenderPipeline; cdecl;
  TWGPUProcDeviceCreateRenderPipelineAsync = function(device: TWGPUDevice; descriptor: PWGPURenderPipelineDescriptor; callbackInfo: TWGPUCreateRenderPipelineAsyncCallbackInfo): TWGPUFuture; cdecl;
  TWGPUProcDeviceCreateResourceTable = function(device: TWGPUDevice; descriptor: PWGPUResourceTableDescriptor): TWGPUResourceTable; cdecl;
  TWGPUProcDeviceCreateSampler = function(device: TWGPUDevice; descriptor: PWGPUSamplerDescriptor): TWGPUSampler; cdecl;
  TWGPUProcDeviceCreateShaderModule = function(device: TWGPUDevice; descriptor: PWGPUShaderModuleDescriptor): TWGPUShaderModule; cdecl;
  TWGPUProcDeviceCreateTexture = function(device: TWGPUDevice; descriptor: PWGPUTextureDescriptor): TWGPUTexture; cdecl;
  TWGPUProcDeviceDestroy = procedure(device: TWGPUDevice); cdecl;
  TWGPUProcDeviceForceLoss = procedure(device: TWGPUDevice; _type: TWGPUDeviceLostReason; message: TWGPUStringView); cdecl;
  TWGPUProcDeviceGetAdapter = function(device: TWGPUDevice): TWGPUAdapter; cdecl;
  TWGPUProcDeviceGetAdapterInfo = function(device: TWGPUDevice; adapterInfo: PWGPUAdapterInfo): TWGPUStatus; cdecl;
  TWGPUProcDeviceGetAHardwareBufferProperties = function(device: TWGPUDevice; handle: pointer; properties: PWGPUAHardwareBufferProperties): TWGPUStatus; cdecl;
  TWGPUProcDeviceGetFeatures = procedure(device: TWGPUDevice; features: PWGPUSupportedFeatures); cdecl;
  TWGPUProcDeviceGetLimits = function(device: TWGPUDevice; limits: PWGPULimits): TWGPUStatus; cdecl;
  TWGPUProcDeviceGetLostFuture = function(device: TWGPUDevice): TWGPUFuture; cdecl;
  TWGPUProcDeviceGetQueue = function(device: TWGPUDevice): TWGPUQueue; cdecl;
  TWGPUProcDeviceHasFeature = function(device: TWGPUDevice; feature: TWGPUFeatureName): TWGPUBool; cdecl;
  TWGPUProcDeviceImportSharedBufferMemory = function(device: TWGPUDevice; descriptor: PWGPUSharedBufferMemoryDescriptor): TWGPUSharedBufferMemory; cdecl;
  TWGPUProcDeviceImportSharedFence = function(device: TWGPUDevice; descriptor: PWGPUSharedFenceDescriptor): TWGPUSharedFence; cdecl;
  TWGPUProcDeviceImportSharedTextureMemory = function(device: TWGPUDevice; descriptor: PWGPUSharedTextureMemoryDescriptor): TWGPUSharedTextureMemory; cdecl;
  TWGPUProcDeviceInjectError = procedure(device: TWGPUDevice; _type: TWGPUErrorType; message: TWGPUStringView); cdecl;
  TWGPUProcDevicePopErrorScope = function(device: TWGPUDevice; callbackInfo: TWGPUPopErrorScopeCallbackInfo): TWGPUFuture; cdecl;
  TWGPUProcDevicePushErrorScope = procedure(device: TWGPUDevice; filter: TWGPUErrorFilter); cdecl;
  TWGPUProcDeviceSetLabel = procedure(device: TWGPUDevice; _label: TWGPUStringView); cdecl;
  TWGPUProcDeviceSetLoggingCallback = procedure(device: TWGPUDevice; callbackInfo: TWGPULoggingCallbackInfo); cdecl;
  TWGPUProcDeviceTick = procedure(device: TWGPUDevice); cdecl;
  TWGPUProcDeviceValidateTextureDescriptor = procedure(device: TWGPUDevice; descriptor: PWGPUTextureDescriptor); cdecl;
  TWGPUProcDeviceAddRef = procedure(device: TWGPUDevice); cdecl;
  TWGPUProcDeviceRelease = procedure(device: TWGPUDevice); cdecl;
  TWGPUProcExternalTextureDestroy = procedure(externalTexture: TWGPUExternalTexture); cdecl;
  TWGPUProcExternalTextureExpire = procedure(externalTexture: TWGPUExternalTexture); cdecl;
  TWGPUProcExternalTextureRefresh = procedure(externalTexture: TWGPUExternalTexture); cdecl;
  TWGPUProcExternalTextureSetLabel = procedure(externalTexture: TWGPUExternalTexture; _label: TWGPUStringView); cdecl;
  TWGPUProcExternalTextureAddRef = procedure(externalTexture: TWGPUExternalTexture); cdecl;
  TWGPUProcExternalTextureRelease = procedure(externalTexture: TWGPUExternalTexture); cdecl;
  TWGPUProcInstanceCreateSurface = function(instance: TWGPUInstance; descriptor: PWGPUSurfaceDescriptor): TWGPUSurface; cdecl;
  TWGPUProcInstanceGetWGSLLanguageFeatures = procedure(instance: TWGPUInstance; features: PWGPUSupportedWGSLLanguageFeatures); cdecl;
  TWGPUProcInstanceHasWGSLLanguageFeature = function(instance: TWGPUInstance; feature: TWGPUWGSLLanguageFeatureName): TWGPUBool; cdecl;
  TWGPUProcInstanceProcessEvents = procedure(instance: TWGPUInstance); cdecl;
  TWGPUProcInstanceRequestAdapter = function(instance: TWGPUInstance; options: PWGPURequestAdapterOptions; callbackInfo: TWGPURequestAdapterCallbackInfo): TWGPUFuture; cdecl;
  TWGPUProcInstanceWaitAny = function(instance: TWGPUInstance; futureCount: Tsize_t; futures: PWGPUFutureWaitInfo; timeoutNS: Tuint64_t): TWGPUWaitStatus; cdecl;
  TWGPUProcInstanceAddRef = procedure(instance: TWGPUInstance); cdecl;
  TWGPUProcInstanceRelease = procedure(instance: TWGPUInstance); cdecl;
  TWGPUProcPipelineLayoutSetLabel = procedure(pipelineLayout: TWGPUPipelineLayout; _label: TWGPUStringView); cdecl;
  TWGPUProcPipelineLayoutAddRef = procedure(pipelineLayout: TWGPUPipelineLayout); cdecl;
  TWGPUProcPipelineLayoutRelease = procedure(pipelineLayout: TWGPUPipelineLayout); cdecl;
  TWGPUProcQuerySetDestroy = procedure(querySet: TWGPUQuerySet); cdecl;
  TWGPUProcQuerySetGetCount = function(querySet: TWGPUQuerySet): Tuint32_t; cdecl;
  TWGPUProcQuerySetGetType = function(querySet: TWGPUQuerySet): TWGPUQueryType; cdecl;
  TWGPUProcQuerySetSetLabel = procedure(querySet: TWGPUQuerySet; _label: TWGPUStringView); cdecl;
  TWGPUProcQuerySetAddRef = procedure(querySet: TWGPUQuerySet); cdecl;
  TWGPUProcQuerySetRelease = procedure(querySet: TWGPUQuerySet); cdecl;
  TWGPUProcQueueCopyExternalTextureForBrowser = procedure(queue: TWGPUQueue; source: PWGPUImageCopyExternalTexture; destination: PWGPUTexelCopyTextureInfo; copySize: PWGPUExtent3D; options: PWGPUCopyTextureForBrowserOptions); cdecl;
  TWGPUProcQueueCopyTextureForBrowser = procedure(queue: TWGPUQueue; source: PWGPUTexelCopyTextureInfo; destination: PWGPUTexelCopyTextureInfo; copySize: PWGPUExtent3D; options: PWGPUCopyTextureForBrowserOptions); cdecl;
  TWGPUProcQueueOnSubmittedWorkDone = function(queue: TWGPUQueue; callbackInfo: TWGPUQueueWorkDoneCallbackInfo): TWGPUFuture; cdecl;
  TWGPUProcQueueSetLabel = procedure(queue: TWGPUQueue; _label: TWGPUStringView); cdecl;
  TWGPUProcQueueSubmit = procedure(queue: TWGPUQueue; commandCount: Tsize_t; commands: PWGPUCommandBuffer); cdecl;
  TWGPUProcQueueWriteBuffer = procedure(queue: TWGPUQueue; buffer: TWGPUBuffer; bufferOffset: Tuint64_t; data: pointer; size: Tsize_t); cdecl;
  TWGPUProcQueueWriteTexture = procedure(queue: TWGPUQueue; destination: PWGPUTexelCopyTextureInfo; data: pointer; dataSize: Tsize_t; dataLayout: PWGPUTexelCopyBufferLayout; writeSize: PWGPUExtent3D); cdecl;
  TWGPUProcQueueAddRef = procedure(queue: TWGPUQueue); cdecl;
  TWGPUProcQueueRelease = procedure(queue: TWGPUQueue); cdecl;
  TWGPUProcRenderBundleSetLabel = procedure(renderBundle: TWGPURenderBundle; _label: TWGPUStringView); cdecl;
  TWGPUProcRenderBundleAddRef = procedure(renderBundle: TWGPURenderBundle); cdecl;
  TWGPUProcRenderBundleRelease = procedure(renderBundle: TWGPURenderBundle); cdecl;
  TWGPUProcRenderBundleEncoderDraw = procedure(renderBundleEncoder: TWGPURenderBundleEncoder; vertexCount: Tuint32_t; instanceCount: Tuint32_t; firstVertex: Tuint32_t; firstInstance: Tuint32_t); cdecl;
  TWGPUProcRenderBundleEncoderDrawIndexed = procedure(renderBundleEncoder: TWGPURenderBundleEncoder; indexCount: Tuint32_t; instanceCount: Tuint32_t; firstIndex: Tuint32_t; baseVertex: Tint32_t; firstInstance: Tuint32_t); cdecl;
  TWGPUProcRenderBundleEncoderDrawIndexedIndirect = procedure(renderBundleEncoder: TWGPURenderBundleEncoder; indirectBuffer: TWGPUBuffer; indirectOffset: Tuint64_t); cdecl;
  TWGPUProcRenderBundleEncoderDrawIndirect = procedure(renderBundleEncoder: TWGPURenderBundleEncoder; indirectBuffer: TWGPUBuffer; indirectOffset: Tuint64_t); cdecl;
  TWGPUProcRenderBundleEncoderFinish = function(renderBundleEncoder: TWGPURenderBundleEncoder; descriptor: PWGPURenderBundleDescriptor): TWGPURenderBundle; cdecl;
  TWGPUProcRenderBundleEncoderInsertDebugMarker = procedure(renderBundleEncoder: TWGPURenderBundleEncoder; markerLabel: TWGPUStringView); cdecl;
  TWGPUProcRenderBundleEncoderPopDebugGroup = procedure(renderBundleEncoder: TWGPURenderBundleEncoder); cdecl;
  TWGPUProcRenderBundleEncoderPushDebugGroup = procedure(renderBundleEncoder: TWGPURenderBundleEncoder; groupLabel: TWGPUStringView); cdecl;
  TWGPUProcRenderBundleEncoderSetBindGroup = procedure(renderBundleEncoder: TWGPURenderBundleEncoder; groupIndex: Tuint32_t; group: TWGPUBindGroup; dynamicOffsetCount: Tsize_t; dynamicOffsets: Puint32_t); cdecl;
  TWGPUProcRenderBundleEncoderSetImmediates = procedure(renderBundleEncoder: TWGPURenderBundleEncoder; offset: Tuint32_t; data: pointer; size: Tsize_t); cdecl;
  TWGPUProcRenderBundleEncoderSetIndexBuffer = procedure(renderBundleEncoder: TWGPURenderBundleEncoder; buffer: TWGPUBuffer; format: TWGPUIndexFormat; offset: Tuint64_t; size: Tuint64_t); cdecl;
  TWGPUProcRenderBundleEncoderSetLabel = procedure(renderBundleEncoder: TWGPURenderBundleEncoder; _label: TWGPUStringView); cdecl;
  TWGPUProcRenderBundleEncoderSetPipeline = procedure(renderBundleEncoder: TWGPURenderBundleEncoder; pipeline: TWGPURenderPipeline); cdecl;
  TWGPUProcRenderBundleEncoderSetVertexBuffer = procedure(renderBundleEncoder: TWGPURenderBundleEncoder; slot: Tuint32_t; buffer: TWGPUBuffer; offset: Tuint64_t; size: Tuint64_t); cdecl;
  TWGPUProcRenderBundleEncoderAddRef = procedure(renderBundleEncoder: TWGPURenderBundleEncoder); cdecl;
  TWGPUProcRenderBundleEncoderRelease = procedure(renderBundleEncoder: TWGPURenderBundleEncoder); cdecl;
  TWGPUProcRenderPassEncoderBeginOcclusionQuery = procedure(renderPassEncoder: TWGPURenderPassEncoder; queryIndex: Tuint32_t); cdecl;
  TWGPUProcRenderPassEncoderDraw = procedure(renderPassEncoder: TWGPURenderPassEncoder; vertexCount: Tuint32_t; instanceCount: Tuint32_t; firstVertex: Tuint32_t; firstInstance: Tuint32_t); cdecl;
  TWGPUProcRenderPassEncoderDrawIndexed = procedure(renderPassEncoder: TWGPURenderPassEncoder; indexCount: Tuint32_t; instanceCount: Tuint32_t; firstIndex: Tuint32_t; baseVertex: Tint32_t; firstInstance: Tuint32_t); cdecl;
  TWGPUProcRenderPassEncoderDrawIndexedIndirect = procedure(renderPassEncoder: TWGPURenderPassEncoder; indirectBuffer: TWGPUBuffer; indirectOffset: Tuint64_t); cdecl;
  TWGPUProcRenderPassEncoderDrawIndirect = procedure(renderPassEncoder: TWGPURenderPassEncoder; indirectBuffer: TWGPUBuffer; indirectOffset: Tuint64_t); cdecl;
  TWGPUProcRenderPassEncoderEnd = procedure(renderPassEncoder: TWGPURenderPassEncoder); cdecl;
  TWGPUProcRenderPassEncoderEndOcclusionQuery = procedure(renderPassEncoder: TWGPURenderPassEncoder); cdecl;
  TWGPUProcRenderPassEncoderExecuteBundles = procedure(renderPassEncoder: TWGPURenderPassEncoder; bundleCount: Tsize_t; bundles: PWGPURenderBundle); cdecl;
  TWGPUProcRenderPassEncoderInsertDebugMarker = procedure(renderPassEncoder: TWGPURenderPassEncoder; markerLabel: TWGPUStringView); cdecl;
  TWGPUProcRenderPassEncoderMultiDrawIndexedIndirect = procedure(renderPassEncoder: TWGPURenderPassEncoder; indirectBuffer: TWGPUBuffer; indirectOffset: Tuint64_t; maxDrawCount: Tuint32_t; drawCountBuffer: TWGPUBuffer; drawCountBufferOffset: Tuint64_t); cdecl;
  TWGPUProcRenderPassEncoderMultiDrawIndirect = procedure(renderPassEncoder: TWGPURenderPassEncoder; indirectBuffer: TWGPUBuffer; indirectOffset: Tuint64_t; maxDrawCount: Tuint32_t; drawCountBuffer: TWGPUBuffer; drawCountBufferOffset: Tuint64_t); cdecl;
  TWGPUProcRenderPassEncoderPixelLocalStorageBarrier = procedure(renderPassEncoder: TWGPURenderPassEncoder); cdecl;
  TWGPUProcRenderPassEncoderPopDebugGroup = procedure(renderPassEncoder: TWGPURenderPassEncoder); cdecl;
  TWGPUProcRenderPassEncoderPushDebugGroup = procedure(renderPassEncoder: TWGPURenderPassEncoder; groupLabel: TWGPUStringView); cdecl;
  TWGPUProcRenderPassEncoderSetBindGroup = procedure(renderPassEncoder: TWGPURenderPassEncoder; groupIndex: Tuint32_t; group: TWGPUBindGroup; dynamicOffsetCount: Tsize_t; dynamicOffsets: Puint32_t); cdecl;
  TWGPUProcRenderPassEncoderSetBlendConstant = procedure(renderPassEncoder: TWGPURenderPassEncoder; color: PWGPUColor); cdecl;
  TWGPUProcRenderPassEncoderSetImmediates = procedure(renderPassEncoder: TWGPURenderPassEncoder; offset: Tuint32_t; data: pointer; size: Tsize_t); cdecl;
  TWGPUProcRenderPassEncoderSetIndexBuffer = procedure(renderPassEncoder: TWGPURenderPassEncoder; buffer: TWGPUBuffer; format: TWGPUIndexFormat; offset: Tuint64_t; size: Tuint64_t); cdecl;
  TWGPUProcRenderPassEncoderSetLabel = procedure(renderPassEncoder: TWGPURenderPassEncoder; _label: TWGPUStringView); cdecl;
  TWGPUProcRenderPassEncoderSetPipeline = procedure(renderPassEncoder: TWGPURenderPassEncoder; pipeline: TWGPURenderPipeline); cdecl;
  TWGPUProcRenderPassEncoderSetResourceTable = procedure(renderPassEncoder: TWGPURenderPassEncoder; table: TWGPUResourceTable); cdecl;
  TWGPUProcRenderPassEncoderSetScissorRect = procedure(renderPassEncoder: TWGPURenderPassEncoder; x: Tuint32_t; y: Tuint32_t; width: Tuint32_t; height: Tuint32_t); cdecl;
  TWGPUProcRenderPassEncoderSetStencilReference = procedure(renderPassEncoder: TWGPURenderPassEncoder; reference: Tuint32_t); cdecl;
  TWGPUProcRenderPassEncoderSetVertexBuffer = procedure(renderPassEncoder: TWGPURenderPassEncoder; slot: Tuint32_t; buffer: TWGPUBuffer; offset: Tuint64_t; size: Tuint64_t); cdecl;
  TWGPUProcRenderPassEncoderSetViewport = procedure(renderPassEncoder: TWGPURenderPassEncoder; x: single; y: single; width: single; height: single; minDepth: single; maxDepth: single); cdecl;
  TWGPUProcRenderPassEncoderWriteTimestamp = procedure(renderPassEncoder: TWGPURenderPassEncoder; querySet: TWGPUQuerySet; queryIndex: Tuint32_t); cdecl;
  TWGPUProcRenderPassEncoderAddRef = procedure(renderPassEncoder: TWGPURenderPassEncoder); cdecl;
  TWGPUProcRenderPassEncoderRelease = procedure(renderPassEncoder: TWGPURenderPassEncoder); cdecl;
  TWGPUProcRenderPipelineGetBindGroupLayout = function(renderPipeline: TWGPURenderPipeline; groupIndex: Tuint32_t): TWGPUBindGroupLayout; cdecl;
  TWGPUProcRenderPipelineSetLabel = procedure(renderPipeline: TWGPURenderPipeline; _label: TWGPUStringView); cdecl;
  TWGPUProcRenderPipelineAddRef = procedure(renderPipeline: TWGPURenderPipeline); cdecl;
  TWGPUProcRenderPipelineRelease = procedure(renderPipeline: TWGPURenderPipeline); cdecl;
  TWGPUProcResourceTableDestroy = procedure(resourceTable: TWGPUResourceTable); cdecl;
  TWGPUProcResourceTableGetSize = function(resourceTable: TWGPUResourceTable): Tuint32_t; cdecl;
  TWGPUProcResourceTableInsert = function(resourceTable: TWGPUResourceTable; resource: PWGPUBindingResource): Tuint32_t; cdecl;
  TWGPUProcResourceTableRemove = function(resourceTable: TWGPUResourceTable; slot: Tuint32_t): TWGPUStatus; cdecl;
  TWGPUProcResourceTableSetLabel = procedure(resourceTable: TWGPUResourceTable; _label: TWGPUStringView); cdecl;
  TWGPUProcResourceTableSetResourceUsage = procedure(resourceTable: TWGPUResourceTable; resource: PWGPUUsageBindingResource; usage: TWGPUResourceTableUsage); cdecl;
  TWGPUProcResourceTableUpdate = function(resourceTable: TWGPUResourceTable; slot: Tuint32_t; resource: PWGPUBindingResource): TWGPUStatus; cdecl;
  TWGPUProcResourceTableAddRef = procedure(resourceTable: TWGPUResourceTable); cdecl;
  TWGPUProcResourceTableRelease = procedure(resourceTable: TWGPUResourceTable); cdecl;
  TWGPUProcSamplerSetLabel = procedure(sampler: TWGPUSampler; _label: TWGPUStringView); cdecl;
  TWGPUProcSamplerAddRef = procedure(sampler: TWGPUSampler); cdecl;
  TWGPUProcSamplerRelease = procedure(sampler: TWGPUSampler); cdecl;
  TWGPUProcShaderModuleGetCompilationInfo = function(shaderModule: TWGPUShaderModule; callbackInfo: TWGPUCompilationInfoCallbackInfo): TWGPUFuture; cdecl;
  TWGPUProcShaderModuleSetLabel = procedure(shaderModule: TWGPUShaderModule; _label: TWGPUStringView); cdecl;
  TWGPUProcShaderModuleAddRef = procedure(shaderModule: TWGPUShaderModule); cdecl;
  TWGPUProcShaderModuleRelease = procedure(shaderModule: TWGPUShaderModule); cdecl;
  TWGPUProcSharedBufferMemoryBeginAccess = function(sharedBufferMemory: TWGPUSharedBufferMemory; buffer: TWGPUBuffer; descriptor: PWGPUSharedBufferMemoryBeginAccessDescriptor): TWGPUStatus; cdecl;
  TWGPUProcSharedBufferMemoryCreateBuffer = function(sharedBufferMemory: TWGPUSharedBufferMemory; descriptor: PWGPUBufferDescriptor): TWGPUBuffer; cdecl;
  TWGPUProcSharedBufferMemoryEndAccess = function(sharedBufferMemory: TWGPUSharedBufferMemory; buffer: TWGPUBuffer; descriptor: PWGPUSharedBufferMemoryEndAccessState): TWGPUStatus; cdecl;
  TWGPUProcSharedBufferMemoryGetProperties = function(sharedBufferMemory: TWGPUSharedBufferMemory; properties: PWGPUSharedBufferMemoryProperties): TWGPUStatus; cdecl;
  TWGPUProcSharedBufferMemoryIsDeviceLost = function(sharedBufferMemory: TWGPUSharedBufferMemory): TWGPUBool; cdecl;
  TWGPUProcSharedBufferMemorySetLabel = procedure(sharedBufferMemory: TWGPUSharedBufferMemory; _label: TWGPUStringView); cdecl;
  TWGPUProcSharedBufferMemoryAddRef = procedure(sharedBufferMemory: TWGPUSharedBufferMemory); cdecl;
  TWGPUProcSharedBufferMemoryRelease = procedure(sharedBufferMemory: TWGPUSharedBufferMemory); cdecl;
  TWGPUProcSharedBufferMemoryEndAccessStateFreeMembers = procedure(sharedBufferMemoryEndAccessState: TWGPUSharedBufferMemoryEndAccessState); cdecl;
  TWGPUProcSharedFenceExportInfo = procedure(sharedFence: TWGPUSharedFence; info: PWGPUSharedFenceExportInfo); cdecl;
  TWGPUProcSharedFenceSetLabel = procedure(sharedFence: TWGPUSharedFence; _label: TWGPUStringView); cdecl;
  TWGPUProcSharedFenceAddRef = procedure(sharedFence: TWGPUSharedFence); cdecl;
  TWGPUProcSharedFenceRelease = procedure(sharedFence: TWGPUSharedFence); cdecl;
  TWGPUProcSharedTextureMemoryBeginAccess = function(sharedTextureMemory: TWGPUSharedTextureMemory; texture: TWGPUTexture; descriptor: PWGPUSharedTextureMemoryBeginAccessDescriptor): TWGPUStatus; cdecl;
  TWGPUProcSharedTextureMemoryCreateTexture = function(sharedTextureMemory: TWGPUSharedTextureMemory; descriptor: PWGPUTextureDescriptor): TWGPUTexture; cdecl;
  TWGPUProcSharedTextureMemoryEndAccess = function(sharedTextureMemory: TWGPUSharedTextureMemory; texture: TWGPUTexture; descriptor: PWGPUSharedTextureMemoryEndAccessState): TWGPUStatus; cdecl;
  TWGPUProcSharedTextureMemoryGetProperties = function(sharedTextureMemory: TWGPUSharedTextureMemory; properties: PWGPUSharedTextureMemoryProperties): TWGPUStatus; cdecl;
  TWGPUProcSharedTextureMemoryIsDeviceLost = function(sharedTextureMemory: TWGPUSharedTextureMemory): TWGPUBool; cdecl;
  TWGPUProcSharedTextureMemorySetLabel = procedure(sharedTextureMemory: TWGPUSharedTextureMemory; _label: TWGPUStringView); cdecl;
  TWGPUProcSharedTextureMemoryAddRef = procedure(sharedTextureMemory: TWGPUSharedTextureMemory); cdecl;
  TWGPUProcSharedTextureMemoryRelease = procedure(sharedTextureMemory: TWGPUSharedTextureMemory); cdecl;
  TWGPUProcSharedTextureMemoryEndAccessStateFreeMembers = procedure(sharedTextureMemoryEndAccessState: TWGPUSharedTextureMemoryEndAccessState); cdecl;
  TWGPUProcSupportedFeaturesFreeMembers = procedure(supportedFeatures: TWGPUSupportedFeatures); cdecl;
  TWGPUProcSupportedInstanceFeaturesFreeMembers = procedure(supportedInstanceFeatures: TWGPUSupportedInstanceFeatures); cdecl;
  TWGPUProcSupportedWGSLLanguageFeaturesFreeMembers = procedure(supportedWGSLLanguageFeatures: TWGPUSupportedWGSLLanguageFeatures); cdecl;
  TWGPUProcSurfaceConfigure = procedure(surface: TWGPUSurface; config: PWGPUSurfaceConfiguration); cdecl;
  TWGPUProcSurfaceGetCapabilities = function(surface: TWGPUSurface; adapter: TWGPUAdapter; capabilities: PWGPUSurfaceCapabilities): TWGPUStatus; cdecl;
  TWGPUProcSurfaceGetCurrentTexture = procedure(surface: TWGPUSurface; surfaceTexture: PWGPUSurfaceTexture); cdecl;
  TWGPUProcSurfacePresent = function(surface: TWGPUSurface): TWGPUStatus; cdecl;
  TWGPUProcSurfaceSetLabel = procedure(surface: TWGPUSurface; _label: TWGPUStringView); cdecl;
  TWGPUProcSurfaceUnconfigure = procedure(surface: TWGPUSurface); cdecl;
  TWGPUProcSurfaceAddRef = procedure(surface: TWGPUSurface); cdecl;
  TWGPUProcSurfaceRelease = procedure(surface: TWGPUSurface); cdecl;
  TWGPUProcSurfaceCapabilitiesFreeMembers = procedure(surfaceCapabilities: TWGPUSurfaceCapabilities); cdecl;
  TWGPUProcTexelBufferViewSetLabel = procedure(texelBufferView: TWGPUTexelBufferView; _label: TWGPUStringView); cdecl;
  TWGPUProcTexelBufferViewAddRef = procedure(texelBufferView: TWGPUTexelBufferView); cdecl;
  TWGPUProcTexelBufferViewRelease = procedure(texelBufferView: TWGPUTexelBufferView); cdecl;
  TWGPUProcTextureCreateErrorView = function(texture: TWGPUTexture; descriptor: PWGPUTextureViewDescriptor): TWGPUTextureView; cdecl;
  TWGPUProcTextureCreateView = function(texture: TWGPUTexture; descriptor: PWGPUTextureViewDescriptor): TWGPUTextureView; cdecl;
  TWGPUProcTextureDestroy = procedure(texture: TWGPUTexture); cdecl;
  TWGPUProcTextureGetDepthOrArrayLayers = function(texture: TWGPUTexture): Tuint32_t; cdecl;
  TWGPUProcTextureGetDimension = function(texture: TWGPUTexture): TWGPUTextureDimension; cdecl;
  TWGPUProcTextureGetFormat = function(texture: TWGPUTexture): TWGPUTextureFormat; cdecl;
  TWGPUProcTextureGetHeight = function(texture: TWGPUTexture): Tuint32_t; cdecl;
  TWGPUProcTextureGetMipLevelCount = function(texture: TWGPUTexture): Tuint32_t; cdecl;
  TWGPUProcTextureGetSampleCount = function(texture: TWGPUTexture): Tuint32_t; cdecl;
  TWGPUProcTextureGetTextureBindingViewDimension = function(texture: TWGPUTexture): TWGPUTextureViewDimension; cdecl;
  TWGPUProcTextureGetUsage = function(texture: TWGPUTexture): TWGPUTextureUsage; cdecl;
  TWGPUProcTextureGetWidth = function(texture: TWGPUTexture): Tuint32_t; cdecl;
  TWGPUProcTextureSetLabel = procedure(texture: TWGPUTexture; _label: TWGPUStringView); cdecl;
  TWGPUProcTextureSetOwnershipForMemoryDump = procedure(texture: TWGPUTexture; ownerGuid: Tuint64_t); cdecl;
  TWGPUProcTextureAddRef = procedure(texture: TWGPUTexture); cdecl;
  TWGPUProcTextureRelease = procedure(texture: TWGPUTexture); cdecl;
  TWGPUProcTextureViewSetLabel = procedure(textureView: TWGPUTextureView; _label: TWGPUStringView); cdecl;
  TWGPUProcTextureViewAddRef = procedure(textureView: TWGPUTextureView); cdecl;
  TWGPUProcTextureViewRelease = procedure(textureView: TWGPUTextureView); cdecl;

function wgpuCreateInstance(descriptor: PWGPUInstanceDescriptor): TWGPUInstance; cdecl; external libwebgpu_dawn;
procedure wgpuGetInstanceFeatures(features: PWGPUSupportedInstanceFeatures); cdecl; external libwebgpu_dawn;
function wgpuGetInstanceLimits(limits: PWGPUInstanceLimits): TWGPUStatus; cdecl; external libwebgpu_dawn;
function wgpuHasInstanceFeature(feature: TWGPUInstanceFeatureName): TWGPUBool; cdecl; external libwebgpu_dawn;
function wgpuGetProcAddress(procName: TWGPUStringView): TWGPUProc; cdecl; external libwebgpu_dawn;

function wgpuAdapterCreateDevice(adapter: TWGPUAdapter; descriptor: PWGPUDeviceDescriptor): TWGPUDevice; cdecl; external libwebgpu_dawn;
procedure wgpuAdapterGetFeatures(adapter: TWGPUAdapter; features: PWGPUSupportedFeatures); cdecl; external libwebgpu_dawn;
function wgpuAdapterGetFormatCapabilities(adapter: TWGPUAdapter; format: TWGPUTextureFormat; capabilities: PWGPUDawnFormatCapabilities): TWGPUStatus; cdecl; external libwebgpu_dawn;
function wgpuAdapterGetInfo(adapter: TWGPUAdapter; info: PWGPUAdapterInfo): TWGPUStatus; cdecl; external libwebgpu_dawn;
function wgpuAdapterGetInstance(adapter: TWGPUAdapter): TWGPUInstance; cdecl; external libwebgpu_dawn;
function wgpuAdapterGetLimits(adapter: TWGPUAdapter; limits: PWGPULimits): TWGPUStatus; cdecl; external libwebgpu_dawn;
function wgpuAdapterHasFeature(adapter: TWGPUAdapter; feature: TWGPUFeatureName): TWGPUBool; cdecl; external libwebgpu_dawn;
function wgpuAdapterRequestDevice(adapter: TWGPUAdapter; descriptor: PWGPUDeviceDescriptor; callbackInfo: TWGPURequestDeviceCallbackInfo): TWGPUFuture; cdecl; external libwebgpu_dawn;
procedure wgpuAdapterAddRef(adapter: TWGPUAdapter); cdecl; external libwebgpu_dawn;
procedure wgpuAdapterRelease(adapter: TWGPUAdapter); cdecl; external libwebgpu_dawn;

procedure wgpuAdapterInfoFreeMembers(adapterInfo: TWGPUAdapterInfo); cdecl; external libwebgpu_dawn;

procedure wgpuAdapterPropertiesMemoryHeapsFreeMembers(adapterPropertiesMemoryHeaps: TWGPUAdapterPropertiesMemoryHeaps); cdecl; external libwebgpu_dawn;

procedure wgpuAdapterPropertiesSubgroupMatrixConfigsFreeMembers(adapterPropertiesSubgroupMatrixConfigs: TWGPUAdapterPropertiesSubgroupMatrixConfigs); cdecl; external libwebgpu_dawn;

procedure wgpuBindGroupSetLabel(bindGroup: TWGPUBindGroup; _label: TWGPUStringView); cdecl; external libwebgpu_dawn;
procedure wgpuBindGroupAddRef(bindGroup: TWGPUBindGroup); cdecl; external libwebgpu_dawn;
procedure wgpuBindGroupRelease(bindGroup: TWGPUBindGroup); cdecl; external libwebgpu_dawn;

procedure wgpuBindGroupLayoutSetLabel(bindGroupLayout: TWGPUBindGroupLayout; _label: TWGPUStringView); cdecl; external libwebgpu_dawn;
procedure wgpuBindGroupLayoutAddRef(bindGroupLayout: TWGPUBindGroupLayout); cdecl; external libwebgpu_dawn;
procedure wgpuBindGroupLayoutRelease(bindGroupLayout: TWGPUBindGroupLayout); cdecl; external libwebgpu_dawn;

function wgpuBufferCreateTexelView(buffer: TWGPUBuffer; descriptor: PWGPUTexelBufferViewDescriptor): TWGPUTexelBufferView; cdecl; external libwebgpu_dawn;
procedure wgpuBufferDestroy(buffer: TWGPUBuffer); cdecl; external libwebgpu_dawn;
function wgpuBufferGetConstMappedRange(buffer: TWGPUBuffer; offset: Tsize_t; size: Tsize_t): pointer; cdecl; external libwebgpu_dawn;
function wgpuBufferGetMappedRange(buffer: TWGPUBuffer; offset: Tsize_t; size: Tsize_t): pointer; cdecl; external libwebgpu_dawn;
function wgpuBufferGetMapState(buffer: TWGPUBuffer): TWGPUBufferMapState; cdecl; external libwebgpu_dawn;
function wgpuBufferGetSize(buffer: TWGPUBuffer): Tuint64_t; cdecl; external libwebgpu_dawn;
function wgpuBufferGetUsage(buffer: TWGPUBuffer): TWGPUBufferUsage; cdecl; external libwebgpu_dawn;
function wgpuBufferMapAsync(buffer: TWGPUBuffer; mode: TWGPUMapMode; offset: Tsize_t; size: Tsize_t; callbackInfo: TWGPUBufferMapCallbackInfo): TWGPUFuture; cdecl; external libwebgpu_dawn;
function wgpuBufferReadMappedRange(buffer: TWGPUBuffer; offset: Tsize_t; data: pointer; size: Tsize_t): TWGPUStatus; cdecl; external libwebgpu_dawn;
procedure wgpuBufferSetLabel(buffer: TWGPUBuffer; _label: TWGPUStringView); cdecl; external libwebgpu_dawn;
procedure wgpuBufferUnmap(buffer: TWGPUBuffer); cdecl; external libwebgpu_dawn;
function wgpuBufferWriteMappedRange(buffer: TWGPUBuffer; offset: Tsize_t; data: pointer; size: Tsize_t): TWGPUStatus; cdecl; external libwebgpu_dawn;
procedure wgpuBufferAddRef(buffer: TWGPUBuffer); cdecl; external libwebgpu_dawn;
procedure wgpuBufferRelease(buffer: TWGPUBuffer); cdecl; external libwebgpu_dawn;

procedure wgpuCommandBufferSetLabel(commandBuffer: TWGPUCommandBuffer; _label: TWGPUStringView); cdecl; external libwebgpu_dawn;
procedure wgpuCommandBufferAddRef(commandBuffer: TWGPUCommandBuffer); cdecl; external libwebgpu_dawn;
procedure wgpuCommandBufferRelease(commandBuffer: TWGPUCommandBuffer); cdecl; external libwebgpu_dawn;

function wgpuCommandEncoderBeginComputePass(commandEncoder: TWGPUCommandEncoder; descriptor: PWGPUComputePassDescriptor): TWGPUComputePassEncoder; cdecl; external libwebgpu_dawn;
function wgpuCommandEncoderBeginRenderPass(commandEncoder: TWGPUCommandEncoder; descriptor: PWGPURenderPassDescriptor): TWGPURenderPassEncoder; cdecl; external libwebgpu_dawn;
procedure wgpuCommandEncoderClearBuffer(commandEncoder: TWGPUCommandEncoder; buffer: TWGPUBuffer; offset: Tuint64_t; size: Tuint64_t); cdecl; external libwebgpu_dawn;
procedure wgpuCommandEncoderCopyBufferToBuffer(commandEncoder: TWGPUCommandEncoder; source: TWGPUBuffer; sourceOffset: Tuint64_t; destination: TWGPUBuffer; destinationOffset: Tuint64_t;
  size: Tuint64_t); cdecl; external libwebgpu_dawn;
procedure wgpuCommandEncoderCopyBufferToTexture(commandEncoder: TWGPUCommandEncoder; source: PWGPUTexelCopyBufferInfo; destination: PWGPUTexelCopyTextureInfo; copySize: PWGPUExtent3D); cdecl; external libwebgpu_dawn;
procedure wgpuCommandEncoderCopyTextureToBuffer(commandEncoder: TWGPUCommandEncoder; source: PWGPUTexelCopyTextureInfo; destination: PWGPUTexelCopyBufferInfo; copySize: PWGPUExtent3D); cdecl; external libwebgpu_dawn;
procedure wgpuCommandEncoderCopyTextureToTexture(commandEncoder: TWGPUCommandEncoder; source: PWGPUTexelCopyTextureInfo; destination: PWGPUTexelCopyTextureInfo; copySize: PWGPUExtent3D); cdecl; external libwebgpu_dawn;
function wgpuCommandEncoderFinish(commandEncoder: TWGPUCommandEncoder; descriptor: PWGPUCommandBufferDescriptor): TWGPUCommandBuffer; cdecl; external libwebgpu_dawn;
procedure wgpuCommandEncoderInjectValidationError(commandEncoder: TWGPUCommandEncoder; message: TWGPUStringView); cdecl; external libwebgpu_dawn;
procedure wgpuCommandEncoderInsertDebugMarker(commandEncoder: TWGPUCommandEncoder; markerLabel: TWGPUStringView); cdecl; external libwebgpu_dawn;
procedure wgpuCommandEncoderPopDebugGroup(commandEncoder: TWGPUCommandEncoder); cdecl; external libwebgpu_dawn;
procedure wgpuCommandEncoderPushDebugGroup(commandEncoder: TWGPUCommandEncoder; groupLabel: TWGPUStringView); cdecl; external libwebgpu_dawn;
procedure wgpuCommandEncoderResolveQuerySet(commandEncoder: TWGPUCommandEncoder; querySet: TWGPUQuerySet; firstQuery: Tuint32_t; queryCount: Tuint32_t; destination: TWGPUBuffer;
  destinationOffset: Tuint64_t); cdecl; external libwebgpu_dawn;
procedure wgpuCommandEncoderSetLabel(commandEncoder: TWGPUCommandEncoder; _label: TWGPUStringView); cdecl; external libwebgpu_dawn;
procedure wgpuCommandEncoderSetResourceUsage(commandEncoder: TWGPUCommandEncoder; table: TWGPUResourceTable; resource: PWGPUUsageBindingResource; usage: TWGPUResourceTableUsage); cdecl; external libwebgpu_dawn;
procedure wgpuCommandEncoderWriteBuffer(commandEncoder: TWGPUCommandEncoder; buffer: TWGPUBuffer; bufferOffset: Tuint64_t; data: pointer; size: Tsize_t); cdecl; external libwebgpu_dawn;
procedure wgpuCommandEncoderWriteTimestamp(commandEncoder: TWGPUCommandEncoder; querySet: TWGPUQuerySet; queryIndex: Tuint32_t); cdecl; external libwebgpu_dawn;
procedure wgpuCommandEncoderAddRef(commandEncoder: TWGPUCommandEncoder); cdecl; external libwebgpu_dawn;
procedure wgpuCommandEncoderRelease(commandEncoder: TWGPUCommandEncoder); cdecl; external libwebgpu_dawn;

procedure wgpuComputePassEncoderDispatchWorkgroups(computePassEncoder: TWGPUComputePassEncoder; workgroupCountX: Tuint32_t; workgroupCountY: Tuint32_t; workgroupCountZ: Tuint32_t); cdecl; external libwebgpu_dawn;
procedure wgpuComputePassEncoderDispatchWorkgroupsIndirect(computePassEncoder: TWGPUComputePassEncoder; indirectBuffer: TWGPUBuffer; indirectOffset: Tuint64_t); cdecl; external libwebgpu_dawn;
procedure wgpuComputePassEncoderEnd(computePassEncoder: TWGPUComputePassEncoder); cdecl; external libwebgpu_dawn;
procedure wgpuComputePassEncoderInsertDebugMarker(computePassEncoder: TWGPUComputePassEncoder; markerLabel: TWGPUStringView); cdecl; external libwebgpu_dawn;
procedure wgpuComputePassEncoderPopDebugGroup(computePassEncoder: TWGPUComputePassEncoder); cdecl; external libwebgpu_dawn;
procedure wgpuComputePassEncoderPushDebugGroup(computePassEncoder: TWGPUComputePassEncoder; groupLabel: TWGPUStringView); cdecl; external libwebgpu_dawn;
procedure wgpuComputePassEncoderSetBindGroup(computePassEncoder: TWGPUComputePassEncoder; groupIndex: Tuint32_t; group: TWGPUBindGroup; dynamicOffsetCount: Tsize_t; dynamicOffsets: Puint32_t); cdecl; external libwebgpu_dawn;
procedure wgpuComputePassEncoderSetImmediates(computePassEncoder: TWGPUComputePassEncoder; offset: Tuint32_t; data: pointer; size: Tsize_t); cdecl; external libwebgpu_dawn;
procedure wgpuComputePassEncoderSetLabel(computePassEncoder: TWGPUComputePassEncoder; _label: TWGPUStringView); cdecl; external libwebgpu_dawn;
procedure wgpuComputePassEncoderSetPipeline(computePassEncoder: TWGPUComputePassEncoder; pipeline: TWGPUComputePipeline); cdecl; external libwebgpu_dawn;
procedure wgpuComputePassEncoderSetResourceTable(computePassEncoder: TWGPUComputePassEncoder; table: TWGPUResourceTable); cdecl; external libwebgpu_dawn;
procedure wgpuComputePassEncoderSetResourceUsage(computePassEncoder: TWGPUComputePassEncoder; table: TWGPUResourceTable; resource: PWGPUUsageBindingResource; usage: TWGPUResourceTableUsage); cdecl; external libwebgpu_dawn;
procedure wgpuComputePassEncoderWriteTimestamp(computePassEncoder: TWGPUComputePassEncoder; querySet: TWGPUQuerySet; queryIndex: Tuint32_t); cdecl; external libwebgpu_dawn;
procedure wgpuComputePassEncoderAddRef(computePassEncoder: TWGPUComputePassEncoder); cdecl; external libwebgpu_dawn;
procedure wgpuComputePassEncoderRelease(computePassEncoder: TWGPUComputePassEncoder); cdecl; external libwebgpu_dawn;

function wgpuComputePipelineGetBindGroupLayout(computePipeline: TWGPUComputePipeline; groupIndex: Tuint32_t): TWGPUBindGroupLayout; cdecl; external libwebgpu_dawn;
procedure wgpuComputePipelineSetLabel(computePipeline: TWGPUComputePipeline; _label: TWGPUStringView); cdecl; external libwebgpu_dawn;
procedure wgpuComputePipelineAddRef(computePipeline: TWGPUComputePipeline); cdecl; external libwebgpu_dawn;
procedure wgpuComputePipelineRelease(computePipeline: TWGPUComputePipeline); cdecl; external libwebgpu_dawn;

procedure wgpuDawnDrmFormatCapabilitiesFreeMembers(dawnDrmFormatCapabilities: TWGPUDawnDrmFormatCapabilities); cdecl; external libwebgpu_dawn;

function wgpuDeviceCreateBindGroup(device: TWGPUDevice; descriptor: PWGPUBindGroupDescriptor): TWGPUBindGroup; cdecl; external libwebgpu_dawn;
function wgpuDeviceCreateBindGroupLayout(device: TWGPUDevice; descriptor: PWGPUBindGroupLayoutDescriptor): TWGPUBindGroupLayout; cdecl; external libwebgpu_dawn;
function wgpuDeviceCreateBuffer(device: TWGPUDevice; descriptor: PWGPUBufferDescriptor): TWGPUBuffer; cdecl; external libwebgpu_dawn;
function wgpuDeviceCreateCommandEncoder(device: TWGPUDevice; descriptor: PWGPUCommandEncoderDescriptor): TWGPUCommandEncoder; cdecl; external libwebgpu_dawn;
function wgpuDeviceCreateComputePipeline(device: TWGPUDevice; descriptor: PWGPUComputePipelineDescriptor): TWGPUComputePipeline; cdecl; external libwebgpu_dawn;
function wgpuDeviceCreateComputePipelineAsync(device: TWGPUDevice; descriptor: PWGPUComputePipelineDescriptor; callbackInfo: TWGPUCreateComputePipelineAsyncCallbackInfo): TWGPUFuture; cdecl; external libwebgpu_dawn;
function wgpuDeviceCreateErrorBuffer(device: TWGPUDevice; descriptor: PWGPUBufferDescriptor): TWGPUBuffer; cdecl; external libwebgpu_dawn;
function wgpuDeviceCreateErrorComputePipeline(device: TWGPUDevice; _label: TWGPUStringView): TWGPUComputePipeline; cdecl; external libwebgpu_dawn;
function wgpuDeviceCreateErrorExternalTexture(device: TWGPUDevice): TWGPUExternalTexture; cdecl; external libwebgpu_dawn;
function wgpuDeviceCreateErrorRenderPipeline(device: TWGPUDevice; _label: TWGPUStringView): TWGPURenderPipeline; cdecl; external libwebgpu_dawn;
function wgpuDeviceCreateErrorShaderModule(device: TWGPUDevice; descriptor: PWGPUShaderModuleDescriptor; errorMessage: TWGPUStringView): TWGPUShaderModule; cdecl; external libwebgpu_dawn;
function wgpuDeviceCreateErrorTexture(device: TWGPUDevice; descriptor: PWGPUTextureDescriptor): TWGPUTexture; cdecl; external libwebgpu_dawn;
function wgpuDeviceCreateExternalTexture(device: TWGPUDevice; externalTextureDescriptor: PWGPUExternalTextureDescriptor): TWGPUExternalTexture; cdecl; external libwebgpu_dawn;
function wgpuDeviceCreatePipelineLayout(device: TWGPUDevice; descriptor: PWGPUPipelineLayoutDescriptor): TWGPUPipelineLayout; cdecl; external libwebgpu_dawn;
function wgpuDeviceCreateQuerySet(device: TWGPUDevice; descriptor: PWGPUQuerySetDescriptor): TWGPUQuerySet; cdecl; external libwebgpu_dawn;
function wgpuDeviceCreateRenderBundleEncoder(device: TWGPUDevice; descriptor: PWGPURenderBundleEncoderDescriptor): TWGPURenderBundleEncoder; cdecl; external libwebgpu_dawn;
function wgpuDeviceCreateRenderPipeline(device: TWGPUDevice; descriptor: PWGPURenderPipelineDescriptor): TWGPURenderPipeline; cdecl; external libwebgpu_dawn;
function wgpuDeviceCreateRenderPipelineAsync(device: TWGPUDevice; descriptor: PWGPURenderPipelineDescriptor; callbackInfo: TWGPUCreateRenderPipelineAsyncCallbackInfo): TWGPUFuture; cdecl; external libwebgpu_dawn;
function wgpuDeviceCreateResourceTable(device: TWGPUDevice; descriptor: PWGPUResourceTableDescriptor): TWGPUResourceTable; cdecl; external libwebgpu_dawn;
function wgpuDeviceCreateSampler(device: TWGPUDevice; descriptor: PWGPUSamplerDescriptor): TWGPUSampler; cdecl; external libwebgpu_dawn;
function wgpuDeviceCreateShaderModule(device: TWGPUDevice; descriptor: PWGPUShaderModuleDescriptor): TWGPUShaderModule; cdecl; external libwebgpu_dawn;
function wgpuDeviceCreateTexture(device: TWGPUDevice; descriptor: PWGPUTextureDescriptor): TWGPUTexture; cdecl; external libwebgpu_dawn;
procedure wgpuDeviceDestroy(device: TWGPUDevice); cdecl; external libwebgpu_dawn;
procedure wgpuDeviceForceLoss(device: TWGPUDevice; _type: TWGPUDeviceLostReason; message: TWGPUStringView); cdecl; external libwebgpu_dawn;
function wgpuDeviceGetAdapter(device: TWGPUDevice): TWGPUAdapter; cdecl; external libwebgpu_dawn;
function wgpuDeviceGetAdapterInfo(device: TWGPUDevice; adapterInfo: PWGPUAdapterInfo): TWGPUStatus; cdecl; external libwebgpu_dawn;
function wgpuDeviceGetAHardwareBufferProperties(device: TWGPUDevice; handle: pointer; properties: PWGPUAHardwareBufferProperties): TWGPUStatus; cdecl; external libwebgpu_dawn;
procedure wgpuDeviceGetFeatures(device: TWGPUDevice; features: PWGPUSupportedFeatures); cdecl; external libwebgpu_dawn;
function wgpuDeviceGetLimits(device: TWGPUDevice; limits: PWGPULimits): TWGPUStatus; cdecl; external libwebgpu_dawn;
function wgpuDeviceGetLostFuture(device: TWGPUDevice): TWGPUFuture; cdecl; external libwebgpu_dawn;
function wgpuDeviceGetQueue(device: TWGPUDevice): TWGPUQueue; cdecl; external libwebgpu_dawn;
function wgpuDeviceHasFeature(device: TWGPUDevice; feature: TWGPUFeatureName): TWGPUBool; cdecl; external libwebgpu_dawn;
function wgpuDeviceImportSharedBufferMemory(device: TWGPUDevice; descriptor: PWGPUSharedBufferMemoryDescriptor): TWGPUSharedBufferMemory; cdecl; external libwebgpu_dawn;
function wgpuDeviceImportSharedFence(device: TWGPUDevice; descriptor: PWGPUSharedFenceDescriptor): TWGPUSharedFence; cdecl; external libwebgpu_dawn;
function wgpuDeviceImportSharedTextureMemory(device: TWGPUDevice; descriptor: PWGPUSharedTextureMemoryDescriptor): TWGPUSharedTextureMemory; cdecl; external libwebgpu_dawn;
procedure wgpuDeviceInjectError(device: TWGPUDevice; _type: TWGPUErrorType; message: TWGPUStringView); cdecl; external libwebgpu_dawn;
function wgpuDevicePopErrorScope(device: TWGPUDevice; callbackInfo: TWGPUPopErrorScopeCallbackInfo): TWGPUFuture; cdecl; external libwebgpu_dawn;
procedure wgpuDevicePushErrorScope(device: TWGPUDevice; filter: TWGPUErrorFilter); cdecl; external libwebgpu_dawn;
procedure wgpuDeviceSetLabel(device: TWGPUDevice; _label: TWGPUStringView); cdecl; external libwebgpu_dawn;
procedure wgpuDeviceSetLoggingCallback(device: TWGPUDevice; callbackInfo: TWGPULoggingCallbackInfo); cdecl; external libwebgpu_dawn;
procedure wgpuDeviceTick(device: TWGPUDevice); cdecl; external libwebgpu_dawn;
procedure wgpuDeviceValidateTextureDescriptor(device: TWGPUDevice; descriptor: PWGPUTextureDescriptor); cdecl; external libwebgpu_dawn;
procedure wgpuDeviceAddRef(device: TWGPUDevice); cdecl; external libwebgpu_dawn;
procedure wgpuDeviceRelease(device: TWGPUDevice); cdecl; external libwebgpu_dawn;

procedure wgpuExternalTextureDestroy(externalTexture: TWGPUExternalTexture); cdecl; external libwebgpu_dawn;
procedure wgpuExternalTextureExpire(externalTexture: TWGPUExternalTexture); cdecl; external libwebgpu_dawn;
procedure wgpuExternalTextureRefresh(externalTexture: TWGPUExternalTexture); cdecl; external libwebgpu_dawn;
procedure wgpuExternalTextureSetLabel(externalTexture: TWGPUExternalTexture; _label: TWGPUStringView); cdecl; external libwebgpu_dawn;
procedure wgpuExternalTextureAddRef(externalTexture: TWGPUExternalTexture); cdecl; external libwebgpu_dawn;
procedure wgpuExternalTextureRelease(externalTexture: TWGPUExternalTexture); cdecl; external libwebgpu_dawn;

function wgpuInstanceCreateSurface(instance: TWGPUInstance; descriptor: PWGPUSurfaceDescriptor): TWGPUSurface; cdecl; external libwebgpu_dawn;
procedure wgpuInstanceGetWGSLLanguageFeatures(instance: TWGPUInstance; features: PWGPUSupportedWGSLLanguageFeatures); cdecl; external libwebgpu_dawn;
function wgpuInstanceHasWGSLLanguageFeature(instance: TWGPUInstance; feature: TWGPUWGSLLanguageFeatureName): TWGPUBool; cdecl; external libwebgpu_dawn;
procedure wgpuInstanceProcessEvents(instance: TWGPUInstance); cdecl; external libwebgpu_dawn;
function wgpuInstanceRequestAdapter(instance: TWGPUInstance; options: PWGPURequestAdapterOptions; callbackInfo: TWGPURequestAdapterCallbackInfo): TWGPUFuture; cdecl; external libwebgpu_dawn;
function wgpuInstanceWaitAny(instance: TWGPUInstance; futureCount: Tsize_t; futures: PWGPUFutureWaitInfo; timeoutNS: Tuint64_t): TWGPUWaitStatus; cdecl; external libwebgpu_dawn;
procedure wgpuInstanceAddRef(instance: TWGPUInstance); cdecl; external libwebgpu_dawn;
procedure wgpuInstanceRelease(instance: TWGPUInstance); cdecl; external libwebgpu_dawn;

procedure wgpuPipelineLayoutSetLabel(pipelineLayout: TWGPUPipelineLayout; _label: TWGPUStringView); cdecl; external libwebgpu_dawn;
procedure wgpuPipelineLayoutAddRef(pipelineLayout: TWGPUPipelineLayout); cdecl; external libwebgpu_dawn;
procedure wgpuPipelineLayoutRelease(pipelineLayout: TWGPUPipelineLayout); cdecl; external libwebgpu_dawn;

procedure wgpuQuerySetDestroy(querySet: TWGPUQuerySet); cdecl; external libwebgpu_dawn;
function wgpuQuerySetGetCount(querySet: TWGPUQuerySet): Tuint32_t; cdecl; external libwebgpu_dawn;
function wgpuQuerySetGetType(querySet: TWGPUQuerySet): TWGPUQueryType; cdecl; external libwebgpu_dawn;
procedure wgpuQuerySetSetLabel(querySet: TWGPUQuerySet; _label: TWGPUStringView); cdecl; external libwebgpu_dawn;
procedure wgpuQuerySetAddRef(querySet: TWGPUQuerySet); cdecl; external libwebgpu_dawn;
procedure wgpuQuerySetRelease(querySet: TWGPUQuerySet); cdecl; external libwebgpu_dawn;

procedure wgpuQueueCopyExternalTextureForBrowser(queue: TWGPUQueue; source: PWGPUImageCopyExternalTexture; destination: PWGPUTexelCopyTextureInfo; copySize: PWGPUExtent3D; options: PWGPUCopyTextureForBrowserOptions); cdecl; external libwebgpu_dawn;
procedure wgpuQueueCopyTextureForBrowser(queue: TWGPUQueue; source: PWGPUTexelCopyTextureInfo; destination: PWGPUTexelCopyTextureInfo; copySize: PWGPUExtent3D; options: PWGPUCopyTextureForBrowserOptions); cdecl; external libwebgpu_dawn;
function wgpuQueueOnSubmittedWorkDone(queue: TWGPUQueue; callbackInfo: TWGPUQueueWorkDoneCallbackInfo): TWGPUFuture; cdecl; external libwebgpu_dawn;
procedure wgpuQueueSetLabel(queue: TWGPUQueue; _label: TWGPUStringView); cdecl; external libwebgpu_dawn;
procedure wgpuQueueSubmit(queue: TWGPUQueue; commandCount: Tsize_t; commands: PWGPUCommandBuffer); cdecl; external libwebgpu_dawn;
procedure wgpuQueueWriteBuffer(queue: TWGPUQueue; buffer: TWGPUBuffer; bufferOffset: Tuint64_t; data: pointer; size: Tsize_t); cdecl; external libwebgpu_dawn;
procedure wgpuQueueWriteTexture(queue: TWGPUQueue; destination: PWGPUTexelCopyTextureInfo; data: pointer; dataSize: Tsize_t; dataLayout: PWGPUTexelCopyBufferLayout;
  writeSize: PWGPUExtent3D); cdecl; external libwebgpu_dawn;
procedure wgpuQueueAddRef(queue: TWGPUQueue); cdecl; external libwebgpu_dawn;
procedure wgpuQueueRelease(queue: TWGPUQueue); cdecl; external libwebgpu_dawn;

procedure wgpuRenderBundleSetLabel(renderBundle: TWGPURenderBundle; _label: TWGPUStringView); cdecl; external libwebgpu_dawn;
procedure wgpuRenderBundleAddRef(renderBundle: TWGPURenderBundle); cdecl; external libwebgpu_dawn;
procedure wgpuRenderBundleRelease(renderBundle: TWGPURenderBundle); cdecl; external libwebgpu_dawn;

procedure wgpuRenderBundleEncoderDraw(renderBundleEncoder: TWGPURenderBundleEncoder; vertexCount: Tuint32_t; instanceCount: Tuint32_t; firstVertex: Tuint32_t; firstInstance: Tuint32_t); cdecl; external libwebgpu_dawn;
procedure wgpuRenderBundleEncoderDrawIndexed(renderBundleEncoder: TWGPURenderBundleEncoder; indexCount: Tuint32_t; instanceCount: Tuint32_t; firstIndex: Tuint32_t; baseVertex: Tint32_t;
  firstInstance: Tuint32_t); cdecl; external libwebgpu_dawn;
procedure wgpuRenderBundleEncoderDrawIndexedIndirect(renderBundleEncoder: TWGPURenderBundleEncoder; indirectBuffer: TWGPUBuffer; indirectOffset: Tuint64_t); cdecl; external libwebgpu_dawn;
procedure wgpuRenderBundleEncoderDrawIndirect(renderBundleEncoder: TWGPURenderBundleEncoder; indirectBuffer: TWGPUBuffer; indirectOffset: Tuint64_t); cdecl; external libwebgpu_dawn;
function wgpuRenderBundleEncoderFinish(renderBundleEncoder: TWGPURenderBundleEncoder; descriptor: PWGPURenderBundleDescriptor): TWGPURenderBundle; cdecl; external libwebgpu_dawn;
procedure wgpuRenderBundleEncoderInsertDebugMarker(renderBundleEncoder: TWGPURenderBundleEncoder; markerLabel: TWGPUStringView); cdecl; external libwebgpu_dawn;
procedure wgpuRenderBundleEncoderPopDebugGroup(renderBundleEncoder: TWGPURenderBundleEncoder); cdecl; external libwebgpu_dawn;
procedure wgpuRenderBundleEncoderPushDebugGroup(renderBundleEncoder: TWGPURenderBundleEncoder; groupLabel: TWGPUStringView); cdecl; external libwebgpu_dawn;
procedure wgpuRenderBundleEncoderSetBindGroup(renderBundleEncoder: TWGPURenderBundleEncoder; groupIndex: Tuint32_t; group: TWGPUBindGroup; dynamicOffsetCount: Tsize_t; dynamicOffsets: Puint32_t); cdecl; external libwebgpu_dawn;
procedure wgpuRenderBundleEncoderSetImmediates(renderBundleEncoder: TWGPURenderBundleEncoder; offset: Tuint32_t; data: pointer; size: Tsize_t); cdecl; external libwebgpu_dawn;
procedure wgpuRenderBundleEncoderSetIndexBuffer(renderBundleEncoder: TWGPURenderBundleEncoder; buffer: TWGPUBuffer; format: TWGPUIndexFormat; offset: Tuint64_t; size: Tuint64_t); cdecl; external libwebgpu_dawn;
procedure wgpuRenderBundleEncoderSetLabel(renderBundleEncoder: TWGPURenderBundleEncoder; _label: TWGPUStringView); cdecl; external libwebgpu_dawn;
procedure wgpuRenderBundleEncoderSetPipeline(renderBundleEncoder: TWGPURenderBundleEncoder; pipeline: TWGPURenderPipeline); cdecl; external libwebgpu_dawn;
procedure wgpuRenderBundleEncoderSetVertexBuffer(renderBundleEncoder: TWGPURenderBundleEncoder; slot: Tuint32_t; buffer: TWGPUBuffer; offset: Tuint64_t; size: Tuint64_t); cdecl; external libwebgpu_dawn;
procedure wgpuRenderBundleEncoderAddRef(renderBundleEncoder: TWGPURenderBundleEncoder); cdecl; external libwebgpu_dawn;
procedure wgpuRenderBundleEncoderRelease(renderBundleEncoder: TWGPURenderBundleEncoder); cdecl; external libwebgpu_dawn;

procedure wgpuRenderPassEncoderBeginOcclusionQuery(renderPassEncoder: TWGPURenderPassEncoder; queryIndex: Tuint32_t); cdecl; external libwebgpu_dawn;
procedure wgpuRenderPassEncoderDraw(renderPassEncoder: TWGPURenderPassEncoder; vertexCount: Tuint32_t; instanceCount: Tuint32_t; firstVertex: Tuint32_t; firstInstance: Tuint32_t); cdecl; external libwebgpu_dawn;
procedure wgpuRenderPassEncoderDrawIndexed(renderPassEncoder: TWGPURenderPassEncoder; indexCount: Tuint32_t; instanceCount: Tuint32_t; firstIndex: Tuint32_t; baseVertex: Tint32_t;
  firstInstance: Tuint32_t); cdecl; external libwebgpu_dawn;
procedure wgpuRenderPassEncoderDrawIndexedIndirect(renderPassEncoder: TWGPURenderPassEncoder; indirectBuffer: TWGPUBuffer; indirectOffset: Tuint64_t); cdecl; external libwebgpu_dawn;
procedure wgpuRenderPassEncoderDrawIndirect(renderPassEncoder: TWGPURenderPassEncoder; indirectBuffer: TWGPUBuffer; indirectOffset: Tuint64_t); cdecl; external libwebgpu_dawn;
procedure wgpuRenderPassEncoderEnd(renderPassEncoder: TWGPURenderPassEncoder); cdecl; external libwebgpu_dawn;
procedure wgpuRenderPassEncoderEndOcclusionQuery(renderPassEncoder: TWGPURenderPassEncoder); cdecl; external libwebgpu_dawn;
procedure wgpuRenderPassEncoderExecuteBundles(renderPassEncoder: TWGPURenderPassEncoder; bundleCount: Tsize_t; bundles: PWGPURenderBundle); cdecl; external libwebgpu_dawn;
procedure wgpuRenderPassEncoderInsertDebugMarker(renderPassEncoder: TWGPURenderPassEncoder; markerLabel: TWGPUStringView); cdecl; external libwebgpu_dawn;
procedure wgpuRenderPassEncoderMultiDrawIndexedIndirect(renderPassEncoder: TWGPURenderPassEncoder; indirectBuffer: TWGPUBuffer; indirectOffset: Tuint64_t; maxDrawCount: Tuint32_t; drawCountBuffer: TWGPUBuffer;
  drawCountBufferOffset: Tuint64_t); cdecl; external libwebgpu_dawn;
procedure wgpuRenderPassEncoderMultiDrawIndirect(renderPassEncoder: TWGPURenderPassEncoder; indirectBuffer: TWGPUBuffer; indirectOffset: Tuint64_t; maxDrawCount: Tuint32_t; drawCountBuffer: TWGPUBuffer;
  drawCountBufferOffset: Tuint64_t); cdecl; external libwebgpu_dawn;
procedure wgpuRenderPassEncoderPixelLocalStorageBarrier(renderPassEncoder: TWGPURenderPassEncoder); cdecl; external libwebgpu_dawn;
procedure wgpuRenderPassEncoderPopDebugGroup(renderPassEncoder: TWGPURenderPassEncoder); cdecl; external libwebgpu_dawn;
procedure wgpuRenderPassEncoderPushDebugGroup(renderPassEncoder: TWGPURenderPassEncoder; groupLabel: TWGPUStringView); cdecl; external libwebgpu_dawn;
procedure wgpuRenderPassEncoderSetBindGroup(renderPassEncoder: TWGPURenderPassEncoder; groupIndex: Tuint32_t; group: TWGPUBindGroup; dynamicOffsetCount: Tsize_t; dynamicOffsets: Puint32_t); cdecl; external libwebgpu_dawn;
procedure wgpuRenderPassEncoderSetBlendConstant(renderPassEncoder: TWGPURenderPassEncoder; color: PWGPUColor); cdecl; external libwebgpu_dawn;
procedure wgpuRenderPassEncoderSetImmediates(renderPassEncoder: TWGPURenderPassEncoder; offset: Tuint32_t; data: pointer; size: Tsize_t); cdecl; external libwebgpu_dawn;
procedure wgpuRenderPassEncoderSetIndexBuffer(renderPassEncoder: TWGPURenderPassEncoder; buffer: TWGPUBuffer; format: TWGPUIndexFormat; offset: Tuint64_t; size: Tuint64_t); cdecl; external libwebgpu_dawn;
procedure wgpuRenderPassEncoderSetLabel(renderPassEncoder: TWGPURenderPassEncoder; _label: TWGPUStringView); cdecl; external libwebgpu_dawn;
procedure wgpuRenderPassEncoderSetPipeline(renderPassEncoder: TWGPURenderPassEncoder; pipeline: TWGPURenderPipeline); cdecl; external libwebgpu_dawn;
procedure wgpuRenderPassEncoderSetResourceTable(renderPassEncoder: TWGPURenderPassEncoder; table: TWGPUResourceTable); cdecl; external libwebgpu_dawn;
procedure wgpuRenderPassEncoderSetScissorRect(renderPassEncoder: TWGPURenderPassEncoder; x: Tuint32_t; y: Tuint32_t; width: Tuint32_t; height: Tuint32_t); cdecl; external libwebgpu_dawn;
procedure wgpuRenderPassEncoderSetStencilReference(renderPassEncoder: TWGPURenderPassEncoder; reference: Tuint32_t); cdecl; external libwebgpu_dawn;
procedure wgpuRenderPassEncoderSetVertexBuffer(renderPassEncoder: TWGPURenderPassEncoder; slot: Tuint32_t; buffer: TWGPUBuffer; offset: Tuint64_t; size: Tuint64_t); cdecl; external libwebgpu_dawn;
procedure wgpuRenderPassEncoderSetViewport(renderPassEncoder: TWGPURenderPassEncoder; x: single; y: single; width: single; height: single;
  minDepth: single; maxDepth: single); cdecl; external libwebgpu_dawn;
procedure wgpuRenderPassEncoderWriteTimestamp(renderPassEncoder: TWGPURenderPassEncoder; querySet: TWGPUQuerySet; queryIndex: Tuint32_t); cdecl; external libwebgpu_dawn;
procedure wgpuRenderPassEncoderAddRef(renderPassEncoder: TWGPURenderPassEncoder); cdecl; external libwebgpu_dawn;
procedure wgpuRenderPassEncoderRelease(renderPassEncoder: TWGPURenderPassEncoder); cdecl; external libwebgpu_dawn;

function wgpuRenderPipelineGetBindGroupLayout(renderPipeline: TWGPURenderPipeline; groupIndex: Tuint32_t): TWGPUBindGroupLayout; cdecl; external libwebgpu_dawn;
procedure wgpuRenderPipelineSetLabel(renderPipeline: TWGPURenderPipeline; _label: TWGPUStringView); cdecl; external libwebgpu_dawn;
procedure wgpuRenderPipelineAddRef(renderPipeline: TWGPURenderPipeline); cdecl; external libwebgpu_dawn;
procedure wgpuRenderPipelineRelease(renderPipeline: TWGPURenderPipeline); cdecl; external libwebgpu_dawn;

procedure wgpuResourceTableDestroy(resourceTable: TWGPUResourceTable); cdecl; external libwebgpu_dawn;
function wgpuResourceTableGetSize(resourceTable: TWGPUResourceTable): Tuint32_t; cdecl; external libwebgpu_dawn;
function wgpuResourceTableInsert(resourceTable: TWGPUResourceTable; resource: PWGPUBindingResource): Tuint32_t; cdecl; external libwebgpu_dawn;
function wgpuResourceTableRemove(resourceTable: TWGPUResourceTable; slot: Tuint32_t): TWGPUStatus; cdecl; external libwebgpu_dawn;
procedure wgpuResourceTableSetLabel(resourceTable: TWGPUResourceTable; _label: TWGPUStringView); cdecl; external libwebgpu_dawn;
procedure wgpuResourceTableSetResourceUsage(resourceTable: TWGPUResourceTable; resource: PWGPUUsageBindingResource; usage: TWGPUResourceTableUsage); cdecl; external libwebgpu_dawn;
function wgpuResourceTableUpdate(resourceTable: TWGPUResourceTable; slot: Tuint32_t; resource: PWGPUBindingResource): TWGPUStatus; cdecl; external libwebgpu_dawn;
procedure wgpuResourceTableAddRef(resourceTable: TWGPUResourceTable); cdecl; external libwebgpu_dawn;
procedure wgpuResourceTableRelease(resourceTable: TWGPUResourceTable); cdecl; external libwebgpu_dawn;

procedure wgpuSamplerSetLabel(sampler: TWGPUSampler; _label: TWGPUStringView); cdecl; external libwebgpu_dawn;
procedure wgpuSamplerAddRef(sampler: TWGPUSampler); cdecl; external libwebgpu_dawn;
procedure wgpuSamplerRelease(sampler: TWGPUSampler); cdecl; external libwebgpu_dawn;

function wgpuShaderModuleGetCompilationInfo(shaderModule: TWGPUShaderModule; callbackInfo: TWGPUCompilationInfoCallbackInfo): TWGPUFuture; cdecl; external libwebgpu_dawn;
procedure wgpuShaderModuleSetLabel(shaderModule: TWGPUShaderModule; _label: TWGPUStringView); cdecl; external libwebgpu_dawn;
procedure wgpuShaderModuleAddRef(shaderModule: TWGPUShaderModule); cdecl; external libwebgpu_dawn;
procedure wgpuShaderModuleRelease(shaderModule: TWGPUShaderModule); cdecl; external libwebgpu_dawn;

function wgpuSharedBufferMemoryBeginAccess(sharedBufferMemory: TWGPUSharedBufferMemory; buffer: TWGPUBuffer; descriptor: PWGPUSharedBufferMemoryBeginAccessDescriptor): TWGPUStatus; cdecl; external libwebgpu_dawn;
function wgpuSharedBufferMemoryCreateBuffer(sharedBufferMemory: TWGPUSharedBufferMemory; descriptor: PWGPUBufferDescriptor): TWGPUBuffer; cdecl; external libwebgpu_dawn;
function wgpuSharedBufferMemoryEndAccess(sharedBufferMemory: TWGPUSharedBufferMemory; buffer: TWGPUBuffer; descriptor: PWGPUSharedBufferMemoryEndAccessState): TWGPUStatus; cdecl; external libwebgpu_dawn;
function wgpuSharedBufferMemoryGetProperties(sharedBufferMemory: TWGPUSharedBufferMemory; properties: PWGPUSharedBufferMemoryProperties): TWGPUStatus; cdecl; external libwebgpu_dawn;
function wgpuSharedBufferMemoryIsDeviceLost(sharedBufferMemory: TWGPUSharedBufferMemory): TWGPUBool; cdecl; external libwebgpu_dawn;
procedure wgpuSharedBufferMemorySetLabel(sharedBufferMemory: TWGPUSharedBufferMemory; _label: TWGPUStringView); cdecl; external libwebgpu_dawn;
procedure wgpuSharedBufferMemoryAddRef(sharedBufferMemory: TWGPUSharedBufferMemory); cdecl; external libwebgpu_dawn;
procedure wgpuSharedBufferMemoryRelease(sharedBufferMemory: TWGPUSharedBufferMemory); cdecl; external libwebgpu_dawn;

procedure wgpuSharedBufferMemoryEndAccessStateFreeMembers(sharedBufferMemoryEndAccessState: TWGPUSharedBufferMemoryEndAccessState); cdecl; external libwebgpu_dawn;

procedure wgpuSharedFenceExportInfo(sharedFence: TWGPUSharedFence; info: PWGPUSharedFenceExportInfo); cdecl; external libwebgpu_dawn;
procedure wgpuSharedFenceSetLabel(sharedFence: TWGPUSharedFence; _label: TWGPUStringView); cdecl; external libwebgpu_dawn;
procedure wgpuSharedFenceAddRef(sharedFence: TWGPUSharedFence); cdecl; external libwebgpu_dawn;
procedure wgpuSharedFenceRelease(sharedFence: TWGPUSharedFence); cdecl; external libwebgpu_dawn;

function wgpuSharedTextureMemoryBeginAccess(sharedTextureMemory: TWGPUSharedTextureMemory; texture: TWGPUTexture; descriptor: PWGPUSharedTextureMemoryBeginAccessDescriptor): TWGPUStatus; cdecl; external libwebgpu_dawn;
function wgpuSharedTextureMemoryCreateTexture(sharedTextureMemory: TWGPUSharedTextureMemory; descriptor: PWGPUTextureDescriptor): TWGPUTexture; cdecl; external libwebgpu_dawn;
function wgpuSharedTextureMemoryEndAccess(sharedTextureMemory: TWGPUSharedTextureMemory; texture: TWGPUTexture; descriptor: PWGPUSharedTextureMemoryEndAccessState): TWGPUStatus; cdecl; external libwebgpu_dawn;
function wgpuSharedTextureMemoryGetProperties(sharedTextureMemory: TWGPUSharedTextureMemory; properties: PWGPUSharedTextureMemoryProperties): TWGPUStatus; cdecl; external libwebgpu_dawn;
function wgpuSharedTextureMemoryIsDeviceLost(sharedTextureMemory: TWGPUSharedTextureMemory): TWGPUBool; cdecl; external libwebgpu_dawn;
procedure wgpuSharedTextureMemorySetLabel(sharedTextureMemory: TWGPUSharedTextureMemory; _label: TWGPUStringView); cdecl; external libwebgpu_dawn;
procedure wgpuSharedTextureMemoryAddRef(sharedTextureMemory: TWGPUSharedTextureMemory); cdecl; external libwebgpu_dawn;
procedure wgpuSharedTextureMemoryRelease(sharedTextureMemory: TWGPUSharedTextureMemory); cdecl; external libwebgpu_dawn;

procedure wgpuSharedTextureMemoryEndAccessStateFreeMembers(sharedTextureMemoryEndAccessState: TWGPUSharedTextureMemoryEndAccessState); cdecl; external libwebgpu_dawn;

procedure wgpuSupportedFeaturesFreeMembers(supportedFeatures: TWGPUSupportedFeatures); cdecl; external libwebgpu_dawn;

procedure wgpuSupportedInstanceFeaturesFreeMembers(supportedInstanceFeatures: TWGPUSupportedInstanceFeatures); cdecl; external libwebgpu_dawn;

procedure wgpuSupportedWGSLLanguageFeaturesFreeMembers(supportedWGSLLanguageFeatures: TWGPUSupportedWGSLLanguageFeatures); cdecl; external libwebgpu_dawn;

procedure wgpuSurfaceConfigure(surface: TWGPUSurface; config: PWGPUSurfaceConfiguration); cdecl; external libwebgpu_dawn;
function wgpuSurfaceGetCapabilities(surface: TWGPUSurface; adapter: TWGPUAdapter; capabilities: PWGPUSurfaceCapabilities): TWGPUStatus; cdecl; external libwebgpu_dawn;
procedure wgpuSurfaceGetCurrentTexture(surface: TWGPUSurface; surfaceTexture: PWGPUSurfaceTexture); cdecl; external libwebgpu_dawn;
function wgpuSurfacePresent(surface: TWGPUSurface): TWGPUStatus; cdecl; external libwebgpu_dawn;
procedure wgpuSurfaceSetLabel(surface: TWGPUSurface; _label: TWGPUStringView); cdecl; external libwebgpu_dawn;
procedure wgpuSurfaceUnconfigure(surface: TWGPUSurface); cdecl; external libwebgpu_dawn;
procedure wgpuSurfaceAddRef(surface: TWGPUSurface); cdecl; external libwebgpu_dawn;
procedure wgpuSurfaceRelease(surface: TWGPUSurface); cdecl; external libwebgpu_dawn;

procedure wgpuSurfaceCapabilitiesFreeMembers(surfaceCapabilities: TWGPUSurfaceCapabilities); cdecl; external libwebgpu_dawn;

procedure wgpuTexelBufferViewSetLabel(texelBufferView: TWGPUTexelBufferView; _label: TWGPUStringView); cdecl; external libwebgpu_dawn;
procedure wgpuTexelBufferViewAddRef(texelBufferView: TWGPUTexelBufferView); cdecl; external libwebgpu_dawn;
procedure wgpuTexelBufferViewRelease(texelBufferView: TWGPUTexelBufferView); cdecl; external libwebgpu_dawn;

function wgpuTextureCreateErrorView(texture: TWGPUTexture; descriptor: PWGPUTextureViewDescriptor): TWGPUTextureView; cdecl; external libwebgpu_dawn;
function wgpuTextureCreateView(texture: TWGPUTexture; descriptor: PWGPUTextureViewDescriptor): TWGPUTextureView; cdecl; external libwebgpu_dawn;
procedure wgpuTextureDestroy(texture: TWGPUTexture); cdecl; external libwebgpu_dawn;
function wgpuTextureGetDepthOrArrayLayers(texture: TWGPUTexture): Tuint32_t; cdecl; external libwebgpu_dawn;
function wgpuTextureGetDimension(texture: TWGPUTexture): TWGPUTextureDimension; cdecl; external libwebgpu_dawn;
function wgpuTextureGetFormat(texture: TWGPUTexture): TWGPUTextureFormat; cdecl; external libwebgpu_dawn;
function wgpuTextureGetHeight(texture: TWGPUTexture): Tuint32_t; cdecl; external libwebgpu_dawn;
function wgpuTextureGetMipLevelCount(texture: TWGPUTexture): Tuint32_t; cdecl; external libwebgpu_dawn;
function wgpuTextureGetSampleCount(texture: TWGPUTexture): Tuint32_t; cdecl; external libwebgpu_dawn;
function wgpuTextureGetTextureBindingViewDimension(texture: TWGPUTexture): TWGPUTextureViewDimension; cdecl; external libwebgpu_dawn;
function wgpuTextureGetUsage(texture: TWGPUTexture): TWGPUTextureUsage; cdecl; external libwebgpu_dawn;
function wgpuTextureGetWidth(texture: TWGPUTexture): Tuint32_t; cdecl; external libwebgpu_dawn;
procedure wgpuTextureSetLabel(texture: TWGPUTexture; _label: TWGPUStringView); cdecl; external libwebgpu_dawn;
procedure wgpuTextureSetOwnershipForMemoryDump(texture: TWGPUTexture; ownerGuid: Tuint64_t); cdecl; external libwebgpu_dawn;
procedure wgpuTextureAddRef(texture: TWGPUTexture); cdecl; external libwebgpu_dawn;
procedure wgpuTextureRelease(texture: TWGPUTexture); cdecl; external libwebgpu_dawn;

procedure wgpuTextureViewSetLabel(textureView: TWGPUTextureView; _label: TWGPUStringView); cdecl; external libwebgpu_dawn;
procedure wgpuTextureViewAddRef(textureView: TWGPUTextureView); cdecl; external libwebgpu_dawn;
procedure wgpuTextureViewRelease(textureView: TWGPUTextureView); cdecl; external libwebgpu_dawn;

// === Konventiert am: 10-12-26 20:23:48 ===


implementation

constructor TWGPUStringView.Init(Adata: Pchar; Alength: Tsize_t);
begin
  Self.data := Adata;
  Self.length := Alength;
end;

constructor TWGPUChainedStruct.Init(Anext: PWGPUChainedStruct; AsType: TWGPUSType);
begin
  Self.next := Anext;
  Self.sType := AsType;
end;

constructor TWGPUBufferMapCallbackInfo.Init(AnextInChain: PWGPUChainedStruct; Amode: TWGPUCallbackMode; Acallback: TWGPUBufferMapCallback; Auserdata1: pointer; Auserdata2: pointer);
begin
  Self.nextInChain := AnextInChain;
  Self.mode := Amode;
  Self.callback := Acallback;
  Self.userdata1 := Auserdata1;
  Self.userdata2 := Auserdata2;
end;

constructor TWGPUCompilationInfoCallbackInfo.Init(AnextInChain: PWGPUChainedStruct; Amode: TWGPUCallbackMode; Acallback: TWGPUCompilationInfoCallback; Auserdata1: pointer; Auserdata2: pointer);
begin
  Self.nextInChain := AnextInChain;
  Self.mode := Amode;
  Self.callback := Acallback;
  Self.userdata1 := Auserdata1;
  Self.userdata2 := Auserdata2;
end;

constructor TWGPUCreateComputePipelineAsyncCallbackInfo.Init(AnextInChain: PWGPUChainedStruct; Amode: TWGPUCallbackMode; Acallback: TWGPUCreateComputePipelineAsyncCallback; Auserdata1: pointer; Auserdata2: pointer);
begin
  Self.nextInChain := AnextInChain;
  Self.mode := Amode;
  Self.callback := Acallback;
  Self.userdata1 := Auserdata1;
  Self.userdata2 := Auserdata2;
end;

constructor TWGPUCreateRenderPipelineAsyncCallbackInfo.Init(AnextInChain: PWGPUChainedStruct; Amode: TWGPUCallbackMode; Acallback: TWGPUCreateRenderPipelineAsyncCallback; Auserdata1: pointer; Auserdata2: pointer);
begin
  Self.nextInChain := AnextInChain;
  Self.mode := Amode;
  Self.callback := Acallback;
  Self.userdata1 := Auserdata1;
  Self.userdata2 := Auserdata2;
end;

constructor TWGPUDawnLoadCacheDataCallbackInfo.Init(AnextInChain: PWGPUChainedStruct; Acallback: TWGPUDawnLoadCacheDataCallback; Auserdata1: pointer; Auserdata2: pointer);
begin
  Self.nextInChain := AnextInChain;
  Self.callback := Acallback;
  Self.userdata1 := Auserdata1;
  Self.userdata2 := Auserdata2;
end;

constructor TWGPUDawnStoreCacheDataCallbackInfo.Init(AnextInChain: PWGPUChainedStruct; Acallback: TWGPUDawnStoreCacheDataCallback; Auserdata1: pointer; Auserdata2: pointer);
begin
  Self.nextInChain := AnextInChain;
  Self.callback := Acallback;
  Self.userdata1 := Auserdata1;
  Self.userdata2 := Auserdata2;
end;

constructor TWGPUDeviceLostCallbackInfo.Init(AnextInChain: PWGPUChainedStruct; Amode: TWGPUCallbackMode; Acallback: TWGPUDeviceLostCallback; Auserdata1: pointer; Auserdata2: pointer);
begin
  Self.nextInChain := AnextInChain;
  Self.mode := Amode;
  Self.callback := Acallback;
  Self.userdata1 := Auserdata1;
  Self.userdata2 := Auserdata2;
end;

constructor TWGPUDisposeCallbackInfo.Init(AnextInChain: PWGPUChainedStruct; Amode: TWGPUCallbackMode; Acallback: TWGPUDisposeCallback; Auserdata1: pointer; Auserdata2: pointer);
begin
  Self.nextInChain := AnextInChain;
  Self.mode := Amode;
  Self.callback := Acallback;
  Self.userdata1 := Auserdata1;
  Self.userdata2 := Auserdata2;
end;

constructor TWGPULoggingCallbackInfo.Init(AnextInChain: PWGPUChainedStruct; Acallback: TWGPULoggingCallback; Auserdata1: pointer; Auserdata2: pointer);
begin
  Self.nextInChain := AnextInChain;
  Self.callback := Acallback;
  Self.userdata1 := Auserdata1;
  Self.userdata2 := Auserdata2;
end;

constructor TWGPUPopErrorScopeCallbackInfo.Init(AnextInChain: PWGPUChainedStruct; Amode: TWGPUCallbackMode; Acallback: TWGPUPopErrorScopeCallback; Auserdata1: pointer; Auserdata2: pointer);
begin
  Self.nextInChain := AnextInChain;
  Self.mode := Amode;
  Self.callback := Acallback;
  Self.userdata1 := Auserdata1;
  Self.userdata2 := Auserdata2;
end;

constructor TWGPUQueueWorkDoneCallbackInfo.Init(AnextInChain: PWGPUChainedStruct; Amode: TWGPUCallbackMode; Acallback: TWGPUQueueWorkDoneCallback; Auserdata1: pointer; Auserdata2: pointer);
begin
  Self.nextInChain := AnextInChain;
  Self.mode := Amode;
  Self.callback := Acallback;
  Self.userdata1 := Auserdata1;
  Self.userdata2 := Auserdata2;
end;

constructor TWGPURequestAdapterCallbackInfo.Init(AnextInChain: PWGPUChainedStruct; Amode: TWGPUCallbackMode; Acallback: TWGPURequestAdapterCallback; Auserdata1: pointer; Auserdata2: pointer);
begin
  Self.nextInChain := AnextInChain;
  Self.mode := Amode;
  Self.callback := Acallback;
  Self.userdata1 := Auserdata1;
  Self.userdata2 := Auserdata2;
end;

constructor TWGPURequestDeviceCallbackInfo.Init(AnextInChain: PWGPUChainedStruct; Amode: TWGPUCallbackMode; Acallback: TWGPURequestDeviceCallback; Auserdata1: pointer; Auserdata2: pointer);
begin
  Self.nextInChain := AnextInChain;
  Self.mode := Amode;
  Self.callback := Acallback;
  Self.userdata1 := Auserdata1;
  Self.userdata2 := Auserdata2;
end;

constructor TWGPUUncapturedErrorCallbackInfo.Init(AnextInChain: PWGPUChainedStruct; Acallback: TWGPUUncapturedErrorCallback; Auserdata1: pointer; Auserdata2: pointer);
begin
  Self.nextInChain := AnextInChain;
  Self.callback := Acallback;
  Self.userdata1 := Auserdata1;
  Self.userdata2 := Auserdata2;
end;

constructor TWGPUAdapterPropertiesD3D.Init(Achain: TWGPUChainedStruct; AshaderModel: Tuint32_t; AadapterLUIDLowPart: Tuint32_t; AadapterLUIDHighPart: Tuint32_t);
begin
  Self.chain := Achain;
  Self.shaderModel := AshaderModel;
  Self.adapterLUIDLowPart := AadapterLUIDLowPart;
  Self.adapterLUIDHighPart := AadapterLUIDHighPart;
end;

constructor TWGPUAdapterPropertiesDrm.Init(Achain: TWGPUChainedStruct; AhasPrimary: TWGPUBool; AhasRender: TWGPUBool; AprimaryMajor: Tuint64_t; AprimaryMinor: Tuint64_t; ArenderMajor: Tuint64_t; ArenderMinor: Tuint64_t);
begin
  Self.chain := Achain;
  Self.hasPrimary := AhasPrimary;
  Self.hasRender := AhasRender;
  Self.primaryMajor := AprimaryMajor;
  Self.primaryMinor := AprimaryMinor;
  Self.renderMajor := ArenderMajor;
  Self.renderMinor := ArenderMinor;
end;

constructor TWGPUAdapterPropertiesVk.Init(Achain: TWGPUChainedStruct; AdriverVersion: Tuint32_t);
begin
  Self.chain := Achain;
  Self.driverVersion := AdriverVersion;
end;

constructor TWGPUAdapterPropertiesWGPU.Init(Achain: TWGPUChainedStruct; AbackendType: TWGPUBackendType);
begin
  Self.chain := Achain;
  Self.backendType := AbackendType;
end;

constructor TWGPUBindingResource.Init(AnextInChain: PWGPUChainedStruct; Abuffer: TWGPUBuffer; Aoffset: Tuint64_t; Asize: Tuint64_t; Asampler: TWGPUSampler; AtextureView: TWGPUTextureView);
begin
  Self.nextInChain := AnextInChain;
  Self.buffer := Abuffer;
  Self.offset := Aoffset;
  Self.size := Asize;
  Self.sampler := Asampler;
  Self.textureView := AtextureView;
end;

constructor TWGPUBlendComponent.Init(Aoperation: TWGPUBlendOperation; AsrcFactor: TWGPUBlendFactor; AdstFactor: TWGPUBlendFactor);
begin
  Self.operation := Aoperation;
  Self.srcFactor := AsrcFactor;
  Self.dstFactor := AdstFactor;
end;

constructor TWGPUBufferBindingLayout.Init(AnextInChain: PWGPUChainedStruct; Atype: TWGPUBufferBindingType; AhasDynamicOffset: TWGPUBool; AminBindingSize: Tuint64_t);
begin
  Self.nextInChain := AnextInChain;
  Self._type := Atype;
  Self.hasDynamicOffset := AhasDynamicOffset;
  Self.minBindingSize := AminBindingSize;
end;

constructor TWGPUBufferHostMappedPointer.Init(Achain: TWGPUChainedStruct; Apointer: pointer; AdisposeCallback: TWGPUCallback; Auserdata: pointer);
begin
  Self.chain := Achain;
  Self.pointer := Apointer;
  Self.disposeCallback := AdisposeCallback;
  Self.userdata := Auserdata;
end;

constructor TWGPUColor.Init(Ar: double; Ag: double; Ab: double; Aa: double);
begin
  Self.r := Ar;
  Self.g := Ag;
  Self.b := Ab;
  Self.a := Aa;
end;

constructor TWGPUColorSpaceDawn.Init(AnextInChain: PWGPUChainedStruct; Aprimaries: TWGPUColorSpacePrimariesDawn; Atransfer: TWGPUColorSpaceTransferDawn; AyCbCrRange: TWGPUColorSpaceYCbCrRangeDawn; AyCbCrMatrix: TWGPUColorSpaceYCbCrMatrixDawn; AhdrReferenceWhiteLuminance: single);
begin
  Self.nextInChain := AnextInChain;
  Self.primaries := Aprimaries;
  Self.transfer := Atransfer;
  Self.yCbCrRange := AyCbCrRange;
  Self.yCbCrMatrix := AyCbCrMatrix;
  Self.hdrReferenceWhiteLuminance := AhdrReferenceWhiteLuminance;
end;

constructor TWGPUColorTargetStateExpandResolveTextureDawn.Init(Achain: TWGPUChainedStruct; Aenabled: TWGPUBool);
begin
  Self.chain := Achain;
  Self.enabled := Aenabled;
end;

constructor TWGPUCommandBufferDescriptor.Init(AnextInChain: PWGPUChainedStruct; Alabel: TWGPUStringView);
begin
  Self.nextInChain := AnextInChain;
  Self._label := Alabel;
end;

constructor TWGPUCompatibilityModeLimits.Init(Achain: TWGPUChainedStruct; AmaxStorageBuffersInVertexStage: Tuint32_t; AmaxStorageTexturesInVertexStage: Tuint32_t; AmaxStorageBuffersInFragmentStage: Tuint32_t; AmaxStorageTexturesInFragmentStage: Tuint32_t);
begin
  Self.chain := Achain;
  Self.maxStorageBuffersInVertexStage := AmaxStorageBuffersInVertexStage;
  Self.maxStorageTexturesInVertexStage := AmaxStorageTexturesInVertexStage;
  Self.maxStorageBuffersInFragmentStage := AmaxStorageBuffersInFragmentStage;
  Self.maxStorageTexturesInFragmentStage := AmaxStorageTexturesInFragmentStage;
end;

constructor TWGPUConstantEntry.Init(AnextInChain: PWGPUChainedStruct; Akey: TWGPUStringView; Avalue: double);
begin
  Self.nextInChain := AnextInChain;
  Self.key := Akey;
  Self.value := Avalue;
end;

constructor TWGPUCopyTextureForBrowserOptions.Init(AnextInChain: PWGPUChainedStruct; AflipY: TWGPUBool; AneedsColorSpaceConversion: TWGPUBool; AsrcAlphaMode: TWGPUAlphaMode; AsrcTransferFunctionParameters: Psingle; AconversionMatrix: Psingle; AdstTransferFunctionParameters: Psingle; AdstAlphaMode: TWGPUAlphaMode; AinternalUsage: TWGPUBool);
begin
  Self.nextInChain := AnextInChain;
  Self.flipY := AflipY;
  Self.needsColorSpaceConversion := AneedsColorSpaceConversion;
  Self.srcAlphaMode := AsrcAlphaMode;
  Self.srcTransferFunctionParameters := AsrcTransferFunctionParameters;
  Self.conversionMatrix := AconversionMatrix;
  Self.dstTransferFunctionParameters := AdstTransferFunctionParameters;
  Self.dstAlphaMode := AdstAlphaMode;
  Self.internalUsage := AinternalUsage;
end;

constructor TWGPUDawnAdapterPropertiesPowerPreference.Init(Achain: TWGPUChainedStruct; ApowerPreference: TWGPUPowerPreference);
begin
  Self.chain := Achain;
  Self.powerPreference := ApowerPreference;
end;

constructor TWGPUDawnBufferDescriptorErrorInfoFromWireClient.Init(Achain: TWGPUChainedStruct; AoutOfMemory: TWGPUBool);
begin
  Self.chain := Achain;
  Self.outOfMemory := AoutOfMemory;
end;

constructor TWGPUDawnCacheDeviceDescriptor.Init(Achain: TWGPUChainedStruct; AisolationKey: TWGPUStringView; AdawnLoadCacheDataCallbackInfo: TWGPUDawnLoadCacheDataCallbackInfo; AdawnStoreCacheDataCallbackInfo: TWGPUDawnStoreCacheDataCallbackInfo);
begin
  Self.chain := Achain;
  Self.isolationKey := AisolationKey;
  Self.dawnLoadCacheDataCallbackInfo := AdawnLoadCacheDataCallbackInfo;
  Self.dawnStoreCacheDataCallbackInfo := AdawnStoreCacheDataCallbackInfo;
end;

constructor TWGPUDawnCompilationMessageUtf16.Init(Achain: TWGPUChainedStruct; AlinePos: Tuint64_t; Aoffset: Tuint64_t; Alength: Tuint64_t);
begin
  Self.chain := Achain;
  Self.linePos := AlinePos;
  Self.offset := Aoffset;
  Self.length := Alength;
end;

constructor TWGPUDawnConsumeAdapterDescriptor.Init(Achain: TWGPUChainedStruct; AconsumeAdapter: TWGPUBool);
begin
  Self.chain := Achain;
  Self.consumeAdapter := AconsumeAdapter;
end;

constructor TWGPUDawnDeviceAllocatorControl.Init(Achain: TWGPUChainedStruct; AallocatorHeapBlockSize: Tsize_t);
begin
  Self.chain := Achain;
  Self.allocatorHeapBlockSize := AallocatorHeapBlockSize;
end;

constructor TWGPUDawnDrmFormatProperties.Init(Amodifier: Tuint64_t; AmodifierPlaneCount: Tuint32_t);
begin
  Self.modifier := Amodifier;
  Self.modifierPlaneCount := AmodifierPlaneCount;
end;

constructor TWGPUDawnEncoderInternalUsageDescriptor.Init(Achain: TWGPUChainedStruct; AuseInternalUsages: TWGPUBool);
begin
  Self.chain := Achain;
  Self.useInternalUsages := AuseInternalUsages;
end;

constructor TWGPUDawnFakeBufferOOMForTesting.Init(Achain: TWGPUChainedStruct; AfakeOOMAtWireClientMap: TWGPUBool; AfakeOOMAtNativeMap: TWGPUBool; AfakeOOMAtDevice: TWGPUBool);
begin
  Self.chain := Achain;
  Self.fakeOOMAtWireClientMap := AfakeOOMAtWireClientMap;
  Self.fakeOOMAtNativeMap := AfakeOOMAtNativeMap;
  Self.fakeOOMAtDevice := AfakeOOMAtDevice;
end;

constructor TWGPUDawnFakeDeviceInitializeErrorForTesting.Init(Achain: TWGPUChainedStruct);
begin
  Self.chain := Achain;
end;

constructor TWGPUDawnHostMappedPointerLimits.Init(Achain: TWGPUChainedStruct; AhostMappedPointerAlignment: Tuint32_t);
begin
  Self.chain := Achain;
  Self.hostMappedPointerAlignment := AhostMappedPointerAlignment;
end;

constructor TWGPUDawnInjectedInvalidSType.Init(Achain: TWGPUChainedStruct; AinvalidSType: TWGPUSType);
begin
  Self.chain := Achain;
  Self.invalidSType := AinvalidSType;
end;

constructor TWGPUDawnRenderPassSampleCount.Init(Achain: TWGPUChainedStruct; AsampleCount: Tuint32_t);
begin
  Self.chain := Achain;
  Self.sampleCount := AsampleCount;
end;

constructor TWGPUDawnShaderModuleSPIRVOptionsDescriptor.Init(Achain: TWGPUChainedStruct; AallowNonUniformDerivatives: TWGPUBool);
begin
  Self.chain := Achain;
  Self.allowNonUniformDerivatives := AallowNonUniformDerivatives;
end;

constructor TWGPUDawnShaderSourceSPIRV.Init(Achain: TWGPUChainedStruct; AcodeSize: Tsize_t; Acode: Puint32_t);
begin
  Self.chain := Achain;
  Self.codeSize := AcodeSize;
  Self.code := Acode;
end;

constructor TWGPUDawnTexelCopyBufferRowAlignmentLimits.Init(Achain: TWGPUChainedStruct; AminTexelCopyBufferRowAlignment: Tuint32_t);
begin
  Self.chain := Achain;
  Self.minTexelCopyBufferRowAlignment := AminTexelCopyBufferRowAlignment;
end;

constructor TWGPUDawnTextureInternalUsageDescriptor.Init(Achain: TWGPUChainedStruct; AinternalUsage: TWGPUTextureUsage);
begin
  Self.chain := Achain;
  Self.internalUsage := AinternalUsage;
end;

constructor TWGPUDawnTogglesDescriptor.Init(Achain: TWGPUChainedStruct; AenabledToggleCount: Tsize_t; AenabledToggles: PPchar; AdisabledToggleCount: Tsize_t; AdisabledToggles: PPchar);
begin
  Self.chain := Achain;
  Self.enabledToggleCount := AenabledToggleCount;
  Self.enabledToggles := AenabledToggles;
  Self.disabledToggleCount := AdisabledToggleCount;
  Self.disabledToggles := AdisabledToggles;
end;

constructor TWGPUDawnWGSLBlocklist.Init(Achain: TWGPUChainedStruct; AblocklistedFeatureCount: Tsize_t; AblocklistedFeatures: PPchar);
begin
  Self.chain := Achain;
  Self.blocklistedFeatureCount := AblocklistedFeatureCount;
  Self.blocklistedFeatures := AblocklistedFeatures;
end;

constructor TWGPUDawnWireWGSLControl.Init(Achain: TWGPUChainedStruct; AenableExperimental: TWGPUBool; AenableUnsafe: TWGPUBool; AenableTesting: TWGPUBool);
begin
  Self.chain := Achain;
  Self.enableExperimental := AenableExperimental;
  Self.enableUnsafe := AenableUnsafe;
  Self.enableTesting := AenableTesting;
end;

constructor TWGPUEmscriptenSurfaceSourceCanvasHTMLSelector.Init(Achain: TWGPUChainedStruct; Aselector: TWGPUStringView);
begin
  Self.chain := Achain;
  Self.selector := Aselector;
end;

constructor TWGPUExtent2D.Init(Awidth: Tuint32_t; Aheight: Tuint32_t);
begin
  Self.width := Awidth;
  Self.height := Aheight;
end;

constructor TWGPUExtent3D.Init(Awidth: Tuint32_t; Aheight: Tuint32_t; AdepthOrArrayLayers: Tuint32_t);
begin
  Self.width := Awidth;
  Self.height := Aheight;
  Self.depthOrArrayLayers := AdepthOrArrayLayers;
end;

constructor TWGPUExternalTextureBindingEntry.Init(Achain: TWGPUChainedStruct; AexternalTexture: TWGPUExternalTexture);
begin
  Self.chain := Achain;
  Self.externalTexture := AexternalTexture;
end;

constructor TWGPUExternalTextureBindingLayout.Init(Achain: TWGPUChainedStruct);
begin
  Self.chain := Achain;
end;

constructor TWGPUFuture.Init(Aid: Tuint64_t);
begin
  Self.id := Aid;
end;

constructor TWGPUInstanceLimits.Init(AnextInChain: PWGPUChainedStruct; AtimedWaitAnyMaxCount: Tsize_t);
begin
  Self.nextInChain := AnextInChain;
  Self.timedWaitAnyMaxCount := AtimedWaitAnyMaxCount;
end;

constructor TWGPUINTERNAL_HAVE_EMDAWNWEBGPU_HEADER.Init(Aunused: TWGPUBool);
begin
  Self.unused := Aunused;
end;

constructor TWGPUMemoryHeapInfo.Init(Aproperties: TWGPUHeapProperty; Asize: Tuint64_t);
begin
  Self.properties := Aproperties;
  Self.size := Asize;
end;

constructor TWGPUMultisampleState.Init(AnextInChain: PWGPUChainedStruct; Acount: Tuint32_t; Amask: Tuint32_t; AalphaToCoverageEnabled: TWGPUBool);
begin
  Self.nextInChain := AnextInChain;
  Self.count := Acount;
  Self.mask := Amask;
  Self.alphaToCoverageEnabled := AalphaToCoverageEnabled;
end;

constructor TWGPUOrigin2D.Init(Ax: Tuint32_t; Ay: Tuint32_t);
begin
  Self.x := Ax;
  Self.y := Ay;
end;

constructor TWGPUOrigin3D.Init(Ax: Tuint32_t; Ay: Tuint32_t; Az: Tuint32_t);
begin
  Self.x := Ax;
  Self.y := Ay;
  Self.z := Az;
end;

constructor TWGPUPassTimestampWrites.Init(AnextInChain: PWGPUChainedStruct; AquerySet: TWGPUQuerySet; AbeginningOfPassWriteIndex: Tuint32_t; AendOfPassWriteIndex: Tuint32_t);
begin
  Self.nextInChain := AnextInChain;
  Self.querySet := AquerySet;
  Self.beginningOfPassWriteIndex := AbeginningOfPassWriteIndex;
  Self.endOfPassWriteIndex := AendOfPassWriteIndex;
end;

constructor TWGPUPipelineLayoutResourceTable.Init(Achain: TWGPUChainedStruct; AusesResourceTable: TWGPUBool);
begin
  Self.chain := Achain;
  Self.usesResourceTable := AusesResourceTable;
end;

constructor TWGPUPipelineLayoutStorageAttachment.Init(AnextInChain: PWGPUChainedStruct; Aoffset: Tuint64_t; Aformat: TWGPUTextureFormat);
begin
  Self.nextInChain := AnextInChain;
  Self.offset := Aoffset;
  Self.format := Aformat;
end;

constructor TWGPUPrimitiveState.Init(AnextInChain: PWGPUChainedStruct; Atopology: TWGPUPrimitiveTopology; AstripIndexFormat: TWGPUIndexFormat; AfrontFace: TWGPUFrontFace; AcullMode: TWGPUCullMode; AunclippedDepth: TWGPUBool);
begin
  Self.nextInChain := AnextInChain;
  Self.topology := Atopology;
  Self.stripIndexFormat := AstripIndexFormat;
  Self.frontFace := AfrontFace;
  Self.cullMode := AcullMode;
  Self.unclippedDepth := AunclippedDepth;
end;

constructor TWGPUQuerySetDescriptor.Init(AnextInChain: PWGPUChainedStruct; Alabel: TWGPUStringView; Atype: TWGPUQueryType; Acount: Tuint32_t);
begin
  Self.nextInChain := AnextInChain;
  Self._label := Alabel;
  Self._type := Atype;
  Self.count := Acount;
end;

constructor TWGPUQueueDescriptor.Init(AnextInChain: PWGPUChainedStruct; Alabel: TWGPUStringView);
begin
  Self.nextInChain := AnextInChain;
  Self._label := Alabel;
end;

constructor TWGPURenderBundleDescriptor.Init(AnextInChain: PWGPUChainedStruct; Alabel: TWGPUStringView);
begin
  Self.nextInChain := AnextInChain;
  Self._label := Alabel;
end;

constructor TWGPURenderBundleEncoderResourceTable.Init(Achain: TWGPUChainedStruct; AusesResourceTable: TWGPUBool);
begin
  Self.chain := Achain;
  Self.usesResourceTable := AusesResourceTable;
end;

constructor TWGPURenderPassDepthStencilAttachment.Init(AnextInChain: PWGPUChainedStruct; Aview: TWGPUTextureView; AdepthLoadOp: TWGPULoadOp; AdepthStoreOp: TWGPUStoreOp; AdepthClearValue: single; AdepthReadOnly: TWGPUBool; AstencilLoadOp: TWGPULoadOp; AstencilStoreOp: TWGPUStoreOp; AstencilClearValue: Tuint32_t; AstencilReadOnly: TWGPUBool);
begin
  Self.nextInChain := AnextInChain;
  Self.view := Aview;
  Self.depthLoadOp := AdepthLoadOp;
  Self.depthStoreOp := AdepthStoreOp;
  Self.depthClearValue := AdepthClearValue;
  Self.depthReadOnly := AdepthReadOnly;
  Self.stencilLoadOp := AstencilLoadOp;
  Self.stencilStoreOp := AstencilStoreOp;
  Self.stencilClearValue := AstencilClearValue;
  Self.stencilReadOnly := AstencilReadOnly;
end;

constructor TWGPURenderPassDescriptorResolveRect.Init(Achain: TWGPUChainedStruct; AcolorOffsetX: Tuint32_t; AcolorOffsetY: Tuint32_t; AresolveOffsetX: Tuint32_t; AresolveOffsetY: Tuint32_t; Awidth: Tuint32_t; Aheight: Tuint32_t);
begin
  Self.chain := Achain;
  Self.colorOffsetX := AcolorOffsetX;
  Self.colorOffsetY := AcolorOffsetY;
  Self.resolveOffsetX := AresolveOffsetX;
  Self.resolveOffsetY := AresolveOffsetY;
  Self.width := Awidth;
  Self.height := Aheight;
end;

constructor TWGPURenderPassMaxDrawCount.Init(Achain: TWGPUChainedStruct; AmaxDrawCount: Tuint64_t);
begin
  Self.chain := Achain;
  Self.maxDrawCount := AmaxDrawCount;
end;

constructor TWGPURequestAdapterWebGPUBackendOptions.Init(Achain: TWGPUChainedStruct);
begin
  Self.chain := Achain;
end;

constructor TWGPURequestAdapterWebXROptions.Init(Achain: TWGPUChainedStruct; AxrCompatible: TWGPUBool);
begin
  Self.chain := Achain;
  Self.xrCompatible := AxrCompatible;
end;

constructor TWGPUResourceTableDescriptor.Init(AnextInChain: PWGPUChainedStruct; Alabel: TWGPUStringView; Asize: Tuint32_t);
begin
  Self.nextInChain := AnextInChain;
  Self._label := Alabel;
  Self.size := Asize;
end;

constructor TWGPUSamplerBindingLayout.Init(AnextInChain: PWGPUChainedStruct; Atype: TWGPUSamplerBindingType);
begin
  Self.nextInChain := AnextInChain;
  Self._type := Atype;
end;

constructor TWGPUShaderModuleCompilationOptions.Init(Achain: TWGPUChainedStruct; AstrictMath: TWGPUBool);
begin
  Self.chain := Achain;
  Self.strictMath := AstrictMath;
end;

constructor TWGPUShaderSourceSPIRV.Init(Achain: TWGPUChainedStruct; AcodeSize: Tuint32_t; Acode: Puint32_t);
begin
  Self.chain := Achain;
  Self.codeSize := AcodeSize;
  Self.code := Acode;
end;

constructor TWGPUShaderSourceWGSL.Init(Achain: TWGPUChainedStruct; Acode: TWGPUStringView);
begin
  Self.chain := Achain;
  Self.code := Acode;
end;

constructor TWGPUSharedBufferMemoryBeginAccessDescriptor.Init(AnextInChain: PWGPUChainedStruct; Ainitialized: TWGPUBool; AfenceCount: Tsize_t; Afences: PWGPUSharedFence; AsignaledValueCount: Tsize_t; AsignaledValues: Puint64_t);
begin
  Self.nextInChain := AnextInChain;
  Self.initialized := Ainitialized;
  Self.fenceCount := AfenceCount;
  Self.fences := Afences;
  Self.signaledValueCount := AsignaledValueCount;
  Self.signaledValues := AsignaledValues;
end;

constructor TWGPUSharedBufferMemoryEndAccessState.Init(AnextInChain: PWGPUChainedStruct; Ainitialized: TWGPUBool; AfenceCount: Tsize_t; Afences: PWGPUSharedFence; AsignaledValueCount: Tsize_t; AsignaledValues: Puint64_t);
begin
  Self.nextInChain := AnextInChain;
  Self.initialized := Ainitialized;
  Self.fenceCount := AfenceCount;
  Self.fences := Afences;
  Self.signaledValueCount := AsignaledValueCount;
  Self.signaledValues := AsignaledValues;
end;

constructor TWGPUSharedBufferMemoryFromWindowsHandleDescriptor.Init(Achain: TWGPUChainedStruct; Ahandle: pointer; Asize: Tuint64_t);
begin
  Self.chain := Achain;
  Self.handle := Ahandle;
  Self.size := Asize;
end;

constructor TWGPUSharedBufferMemoryHostPointerDescriptor.Init(Achain: TWGPUChainedStruct; Apointer: pointer; Asize: Tuint64_t; AdisposeCallbackInfo: TWGPUDisposeCallbackInfo);
begin
  Self.chain := Achain;
  Self.pointer := Apointer;
  Self.size := Asize;
  Self.disposeCallbackInfo := AdisposeCallbackInfo;
end;

constructor TWGPUSharedBufferMemoryProperties.Init(AnextInChain: PWGPUChainedStruct; Ausage: TWGPUBufferUsage; Asize: Tuint64_t);
begin
  Self.nextInChain := AnextInChain;
  Self.usage := Ausage;
  Self.size := Asize;
end;

constructor TWGPUSharedFenceDXGISharedHandleDescriptor.Init(Achain: TWGPUChainedStruct; Ahandle: pointer);
begin
  Self.chain := Achain;
  Self.handle := Ahandle;
end;

constructor TWGPUSharedFenceDXGISharedHandleExportInfo.Init(Achain: TWGPUChainedStruct; Ahandle: pointer);
begin
  Self.chain := Achain;
  Self.handle := Ahandle;
end;

constructor TWGPUSharedFenceEGLSyncDescriptor.Init(Achain: TWGPUChainedStruct; Async: pointer);
begin
  Self.chain := Achain;
  Self.sync := Async;
end;

constructor TWGPUSharedFenceEGLSyncExportInfo.Init(Achain: TWGPUChainedStruct; Async: pointer);
begin
  Self.chain := Achain;
  Self.sync := Async;
end;

constructor TWGPUSharedFenceMTLSharedEventDescriptor.Init(Achain: TWGPUChainedStruct; AsharedEvent: pointer);
begin
  Self.chain := Achain;
  Self.sharedEvent := AsharedEvent;
end;

constructor TWGPUSharedFenceMTLSharedEventExportInfo.Init(Achain: TWGPUChainedStruct; AsharedEvent: pointer);
begin
  Self.chain := Achain;
  Self.sharedEvent := AsharedEvent;
end;

constructor TWGPUSharedFenceSyncFDDescriptor.Init(Achain: TWGPUChainedStruct; Ahandle: longint);
begin
  Self.chain := Achain;
  Self.handle := Ahandle;
end;

constructor TWGPUSharedFenceSyncFDExportInfo.Init(Achain: TWGPUChainedStruct; Ahandle: longint);
begin
  Self.chain := Achain;
  Self.handle := Ahandle;
end;

constructor TWGPUSharedFenceVkSemaphoreOpaqueFDDescriptor.Init(Achain: TWGPUChainedStruct; Ahandle: longint);
begin
  Self.chain := Achain;
  Self.handle := Ahandle;
end;

constructor TWGPUSharedFenceVkSemaphoreOpaqueFDExportInfo.Init(Achain: TWGPUChainedStruct; Ahandle: longint);
begin
  Self.chain := Achain;
  Self.handle := Ahandle;
end;

constructor TWGPUSharedFenceVkSemaphoreZirconHandleDescriptor.Init(Achain: TWGPUChainedStruct; Ahandle: Tuint32_t);
begin
  Self.chain := Achain;
  Self.handle := Ahandle;
end;

constructor TWGPUSharedFenceVkSemaphoreZirconHandleExportInfo.Init(Achain: TWGPUChainedStruct; Ahandle: Tuint32_t);
begin
  Self.chain := Achain;
  Self.handle := Ahandle;
end;

constructor TWGPUSharedTextureMemoryAHardwareBufferDescriptor.Init(Achain: TWGPUChainedStruct; Ahandle: pointer);
begin
  Self.chain := Achain;
  Self.handle := Ahandle;
end;

constructor TWGPUSharedTextureMemoryD3D11BeginState.Init(Achain: TWGPUChainedStruct; ArequiresEndAccessFence: TWGPUBool);
begin
  Self.chain := Achain;
  Self.requiresEndAccessFence := ArequiresEndAccessFence;
end;

constructor TWGPUSharedTextureMemoryD3DSwapchainBeginState.Init(Achain: TWGPUChainedStruct; AisSwapchain: TWGPUBool);
begin
  Self.chain := Achain;
  Self.isSwapchain := AisSwapchain;
end;

constructor TWGPUSharedTextureMemoryDmaBufPlane.Init(Afd: longint; Aoffset: Tuint64_t; Astride: Tuint32_t);
begin
  Self.fd := Afd;
  Self.offset := Aoffset;
  Self.stride := Astride;
end;

constructor TWGPUSharedTextureMemoryDXGISharedHandleDescriptor.Init(Achain: TWGPUChainedStruct; Ahandle: pointer; AuseKeyedMutex: TWGPUBool);
begin
  Self.chain := Achain;
  Self.handle := Ahandle;
  Self.useKeyedMutex := AuseKeyedMutex;
end;

constructor TWGPUSharedTextureMemoryEGLImageDescriptor.Init(Achain: TWGPUChainedStruct; Aimage: pointer);
begin
  Self.chain := Achain;
  Self.image := Aimage;
end;

constructor TWGPUSharedTextureMemoryIOSurfaceDescriptor.Init(Achain: TWGPUChainedStruct; AioSurface: pointer; AallowStorageBinding: TWGPUBool);
begin
  Self.chain := Achain;
  Self.ioSurface := AioSurface;
  Self.allowStorageBinding := AallowStorageBinding;
end;

constructor TWGPUSharedTextureMemoryOpaqueFDDescriptor.Init(Achain: TWGPUChainedStruct; AvkImageCreateInfo: pointer; AmemoryFD: longint; AmemoryTypeIndex: Tuint32_t; AallocationSize: Tuint64_t; AdedicatedAllocation: TWGPUBool);
begin
  Self.chain := Achain;
  Self.vkImageCreateInfo := AvkImageCreateInfo;
  Self.memoryFD := AmemoryFD;
  Self.memoryTypeIndex := AmemoryTypeIndex;
  Self.allocationSize := AallocationSize;
  Self.dedicatedAllocation := AdedicatedAllocation;
end;

constructor TWGPUSharedTextureMemoryVkDedicatedAllocationDescriptor.Init(Achain: TWGPUChainedStruct; AdedicatedAllocation: TWGPUBool);
begin
  Self.chain := Achain;
  Self.dedicatedAllocation := AdedicatedAllocation;
end;

constructor TWGPUSharedTextureMemoryVkImageLayoutBeginState.Init(Achain: TWGPUChainedStruct; AoldLayout: Tint32_t; AnewLayout: Tint32_t);
begin
  Self.chain := Achain;
  Self.oldLayout := AoldLayout;
  Self.newLayout := AnewLayout;
end;

constructor TWGPUSharedTextureMemoryVkImageLayoutEndState.Init(Achain: TWGPUChainedStruct; AoldLayout: Tint32_t; AnewLayout: Tint32_t);
begin
  Self.chain := Achain;
  Self.oldLayout := AoldLayout;
  Self.newLayout := AnewLayout;
end;

constructor TWGPUSharedTextureMemoryZirconHandleDescriptor.Init(Achain: TWGPUChainedStruct; AmemoryFD: Tuint32_t; AallocationSize: Tuint64_t);
begin
  Self.chain := Achain;
  Self.memoryFD := AmemoryFD;
  Self.allocationSize := AallocationSize;
end;

constructor TWGPUStaticSamplerBindingLayout.Init(Achain: TWGPUChainedStruct; Asampler: TWGPUSampler; AsampledTextureBinding: Tuint32_t);
begin
  Self.chain := Achain;
  Self.sampler := Asampler;
  Self.sampledTextureBinding := AsampledTextureBinding;
end;

constructor TWGPUStencilFaceState.Init(Acompare: TWGPUCompareFunction; AfailOp: TWGPUStencilOperation; AdepthFailOp: TWGPUStencilOperation; ApassOp: TWGPUStencilOperation);
begin
  Self.compare := Acompare;
  Self.failOp := AfailOp;
  Self.depthFailOp := AdepthFailOp;
  Self.passOp := ApassOp;
end;

constructor TWGPUStorageTextureBindingLayout.Init(AnextInChain: PWGPUChainedStruct; Aaccess: TWGPUStorageTextureAccess; Aformat: TWGPUTextureFormat; AviewDimension: TWGPUTextureViewDimension);
begin
  Self.nextInChain := AnextInChain;
  Self.access := Aaccess;
  Self.format := Aformat;
  Self.viewDimension := AviewDimension;
end;

constructor TWGPUSubgroupMatrixConfig.Init(AcomponentType: TWGPUSubgroupMatrixComponentType; AresultComponentType: TWGPUSubgroupMatrixComponentType; AM: Tuint32_t; AN: Tuint32_t; AK: Tuint32_t; AminSubgroupSize: Tuint32_t; AmaxSubgroupSize: Tuint32_t);
begin
  Self.componentType := AcomponentType;
  Self.resultComponentType := AresultComponentType;
  Self.M := AM;
  Self.N := AN;
  Self.K := AK;
  Self.minSubgroupSize := AminSubgroupSize;
  Self.maxSubgroupSize := AmaxSubgroupSize;
end;

constructor TWGPUSupportedFeatures.Init(AfeatureCount: Tsize_t; Afeatures: PWGPUFeatureName);
begin
  Self.featureCount := AfeatureCount;
  Self.features := Afeatures;
end;

constructor TWGPUSupportedInstanceFeatures.Init(AfeatureCount: Tsize_t; Afeatures: PWGPUInstanceFeatureName);
begin
  Self.featureCount := AfeatureCount;
  Self.features := Afeatures;
end;

constructor TWGPUSupportedWGSLLanguageFeatures.Init(AfeatureCount: Tsize_t; Afeatures: PWGPUWGSLLanguageFeatureName);
begin
  Self.featureCount := AfeatureCount;
  Self.features := Afeatures;
end;

constructor TWGPUSurfaceCapabilities.Init(AnextInChain: PWGPUChainedStruct; Ausages: TWGPUTextureUsage; AformatCount: Tsize_t; Aformats: PWGPUTextureFormat; ApresentModeCount: Tsize_t; ApresentModes: PWGPUPresentMode; AalphaModeCount: Tsize_t; AalphaModes: PWGPUCompositeAlphaMode);
begin
  Self.nextInChain := AnextInChain;
  Self.usages := Ausages;
  Self.formatCount := AformatCount;
  Self.formats := Aformats;
  Self.presentModeCount := ApresentModeCount;
  Self.presentModes := ApresentModes;
  Self.alphaModeCount := AalphaModeCount;
  Self.alphaModes := AalphaModes;
end;

constructor TWGPUSurfaceColorManagement.Init(Achain: TWGPUChainedStruct; AcolorSpace: TWGPUPredefinedColorSpace; AtoneMappingMode: TWGPUToneMappingMode);
begin
  Self.chain := Achain;
  Self.colorSpace := AcolorSpace;
  Self.toneMappingMode := AtoneMappingMode;
end;

constructor TWGPUSurfaceConfiguration.Init(AnextInChain: PWGPUChainedStruct; Adevice: TWGPUDevice; Aformat: TWGPUTextureFormat; Ausage: TWGPUTextureUsage; Awidth: Tuint32_t; Aheight: Tuint32_t; AviewFormatCount: Tsize_t; AviewFormats: PWGPUTextureFormat; AalphaMode: TWGPUCompositeAlphaMode; ApresentMode: TWGPUPresentMode);
begin
  Self.nextInChain := AnextInChain;
  Self.device := Adevice;
  Self.format := Aformat;
  Self.usage := Ausage;
  Self.width := Awidth;
  Self.height := Aheight;
  Self.viewFormatCount := AviewFormatCount;
  Self.viewFormats := AviewFormats;
  Self.alphaMode := AalphaMode;
  Self.presentMode := ApresentMode;
end;

constructor TWGPUSurfaceDescriptorFromWindowsCoreWindow.Init(Achain: TWGPUChainedStruct; AcoreWindow: pointer);
begin
  Self.chain := Achain;
  Self.coreWindow := AcoreWindow;
end;

constructor TWGPUSurfaceDescriptorFromWindowsUWPSwapChainPanel.Init(Achain: TWGPUChainedStruct; AswapChainPanel: pointer);
begin
  Self.chain := Achain;
  Self.swapChainPanel := AswapChainPanel;
end;

constructor TWGPUSurfaceDescriptorFromWindowsWinUISwapChainPanel.Init(Achain: TWGPUChainedStruct; AswapChainPanel: pointer);
begin
  Self.chain := Achain;
  Self.swapChainPanel := AswapChainPanel;
end;

constructor TWGPUSurfaceSourceAndroidNativeWindow.Init(Achain: TWGPUChainedStruct; Awindow: pointer);
begin
  Self.chain := Achain;
  Self.window := Awindow;
end;

constructor TWGPUSurfaceSourceMetalLayer.Init(Achain: TWGPUChainedStruct; Alayer: pointer);
begin
  Self.chain := Achain;
  Self.layer := Alayer;
end;

constructor TWGPUSurfaceSourceWaylandSurface.Init(Achain: TWGPUChainedStruct; Adisplay: pointer; Asurface: pointer);
begin
  Self.chain := Achain;
  Self.display := Adisplay;
  Self.surface := Asurface;
end;

constructor TWGPUSurfaceSourceWindowsHWND.Init(Achain: TWGPUChainedStruct; Ahinstance: pointer; Ahwnd: pointer);
begin
  Self.chain := Achain;
  Self.hinstance := Ahinstance;
  Self.hwnd := Ahwnd;
end;

constructor TWGPUSurfaceSourceXCBWindow.Init(Achain: TWGPUChainedStruct; Aconnection: pointer; Awindow: Tuint32_t);
begin
  Self.chain := Achain;
  Self.connection := Aconnection;
  Self.window := Awindow;
end;

constructor TWGPUSurfaceSourceXlibWindow.Init(Achain: TWGPUChainedStruct; Adisplay: pointer; Awindow: Tuint64_t);
begin
  Self.chain := Achain;
  Self.display := Adisplay;
  Self.window := Awindow;
end;

constructor TWGPUSurfaceTexture.Init(AnextInChain: PWGPUChainedStruct; Atexture: TWGPUTexture; Astatus: TWGPUSurfaceGetCurrentTextureStatus);
begin
  Self.nextInChain := AnextInChain;
  Self.texture := Atexture;
  Self.status := Astatus;
end;

constructor TWGPUTexelBufferBindingEntry.Init(Achain: TWGPUChainedStruct; AtexelBufferView: TWGPUTexelBufferView);
begin
  Self.chain := Achain;
  Self.texelBufferView := AtexelBufferView;
end;

constructor TWGPUTexelBufferBindingLayout.Init(Achain: TWGPUChainedStruct; Aaccess: TWGPUTexelBufferAccess; Aformat: TWGPUTextureFormat);
begin
  Self.chain := Achain;
  Self.access := Aaccess;
  Self.format := Aformat;
end;

constructor TWGPUTexelBufferViewDescriptor.Init(AnextInChain: PWGPUChainedStruct; Alabel: TWGPUStringView; Aformat: TWGPUTextureFormat; Aoffset: Tuint64_t; Asize: Tuint64_t);
begin
  Self.nextInChain := AnextInChain;
  Self._label := Alabel;
  Self.format := Aformat;
  Self.offset := Aoffset;
  Self.size := Asize;
end;

constructor TWGPUTexelCopyBufferLayout.Init(Aoffset: Tuint64_t; AbytesPerRow: Tuint32_t; ArowsPerImage: Tuint32_t);
begin
  Self.offset := Aoffset;
  Self.bytesPerRow := AbytesPerRow;
  Self.rowsPerImage := ArowsPerImage;
end;

constructor TWGPUTextureBindingLayout.Init(AnextInChain: PWGPUChainedStruct; AsampleType: TWGPUTextureSampleType; AviewDimension: TWGPUTextureViewDimension; Amultisampled: TWGPUBool);
begin
  Self.nextInChain := AnextInChain;
  Self.sampleType := AsampleType;
  Self.viewDimension := AviewDimension;
  Self.multisampled := Amultisampled;
end;

constructor TWGPUTextureBindingViewDimension.Init(Achain: TWGPUChainedStruct; AtextureBindingViewDimension: TWGPUTextureViewDimension);
begin
  Self.chain := Achain;
  Self.textureBindingViewDimension := AtextureBindingViewDimension;
end;

constructor TWGPUTextureComponentSwizzle.Init(Ar: TWGPUComponentSwizzle; Ag: TWGPUComponentSwizzle; Ab: TWGPUComponentSwizzle; Aa: TWGPUComponentSwizzle);
begin
  Self.r := Ar;
  Self.g := Ag;
  Self.b := Ab;
  Self.a := Aa;
end;

constructor TWGPUUsageBindingResource.Init(AnextInChain: PWGPUChainedStruct; Abuffer: TWGPUBuffer; Atexture: TWGPUTexture);
begin
  Self.nextInChain := AnextInChain;
  Self.buffer := Abuffer;
  Self.texture := Atexture;
end;

constructor TWGPUVertexAttribute.Init(AnextInChain: PWGPUChainedStruct; Aformat: TWGPUVertexFormat; Aoffset: Tuint64_t; AshaderLocation: Tuint32_t);
begin
  Self.nextInChain := AnextInChain;
  Self.format := Aformat;
  Self.offset := Aoffset;
  Self.shaderLocation := AshaderLocation;
end;

constructor TWGPUYCbCrVkDescriptor.Init(Achain: TWGPUChainedStruct; AvkFormat: Tuint32_t; AvkYCbCrModel: Tuint32_t; AvkYCbCrRange: Tuint32_t; AvkComponentSwizzleRed: Tuint32_t; AvkComponentSwizzleGreen: Tuint32_t; AvkComponentSwizzleBlue: Tuint32_t; AvkComponentSwizzleAlpha: Tuint32_t; AvkXChromaOffset: Tuint32_t; AvkYChromaOffset: Tuint32_t; AvkChromaFilter: TWGPUFilterMode; AforceExplicitReconstruction: TWGPUBool; AexternalFormat: Tuint64_t);
begin
  Self.chain := Achain;
  Self.vkFormat := AvkFormat;
  Self.vkYCbCrModel := AvkYCbCrModel;
  Self.vkYCbCrRange := AvkYCbCrRange;
  Self.vkComponentSwizzleRed := AvkComponentSwizzleRed;
  Self.vkComponentSwizzleGreen := AvkComponentSwizzleGreen;
  Self.vkComponentSwizzleBlue := AvkComponentSwizzleBlue;
  Self.vkComponentSwizzleAlpha := AvkComponentSwizzleAlpha;
  Self.vkXChromaOffset := AvkXChromaOffset;
  Self.vkYChromaOffset := AvkYChromaOffset;
  Self.vkChromaFilter := AvkChromaFilter;
  Self.forceExplicitReconstruction := AforceExplicitReconstruction;
  Self.externalFormat := AexternalFormat;
end;

constructor TWGPUAdapterPropertiesMemoryHeaps.Init(Achain: TWGPUChainedStruct; AheapCount: Tsize_t; AheapInfo: PWGPUMemoryHeapInfo);
begin
  Self.chain := Achain;
  Self.heapCount := AheapCount;
  Self.heapInfo := AheapInfo;
end;

constructor TWGPUAdapterPropertiesSubgroupMatrixConfigs.Init(Achain: TWGPUChainedStruct; AconfigCount: Tsize_t; Aconfigs: PWGPUSubgroupMatrixConfig);
begin
  Self.chain := Achain;
  Self.configCount := AconfigCount;
  Self.configs := Aconfigs;
end;

constructor TWGPUAHardwareBufferProperties.Init(AyCbCrInfo: TWGPUYCbCrVkDescriptor);
begin
  Self.yCbCrInfo := AyCbCrInfo;
end;

constructor TWGPUBindGroupEntry.Init(AnextInChain: PWGPUChainedStruct; Abinding: Tuint32_t; Abuffer: TWGPUBuffer; Aoffset: Tuint64_t; Asize: Tuint64_t; Asampler: TWGPUSampler; AtextureView: TWGPUTextureView);
begin
  Self.nextInChain := AnextInChain;
  Self.binding := Abinding;
  Self.buffer := Abuffer;
  Self.offset := Aoffset;
  Self.size := Asize;
  Self.sampler := Asampler;
  Self.textureView := AtextureView;
end;

constructor TWGPUBindGroupLayoutEntry.Init(AnextInChain: PWGPUChainedStruct; Abinding: Tuint32_t; Avisibility: TWGPUShaderStage; AbindingArraySize: Tuint32_t; Abuffer: TWGPUBufferBindingLayout; Asampler: TWGPUSamplerBindingLayout; Atexture: TWGPUTextureBindingLayout; AstorageTexture: TWGPUStorageTextureBindingLayout);
begin
  Self.nextInChain := AnextInChain;
  Self.binding := Abinding;
  Self.visibility := Avisibility;
  Self.bindingArraySize := AbindingArraySize;
  Self.buffer := Abuffer;
  Self.sampler := Asampler;
  Self.texture := Atexture;
  Self.storageTexture := AstorageTexture;
end;

constructor TWGPUBlendState.Init(Acolor: TWGPUBlendComponent; Aalpha: TWGPUBlendComponent);
begin
  Self.color := Acolor;
  Self.alpha := Aalpha;
end;

constructor TWGPUBufferDescriptor.Init(AnextInChain: PWGPUChainedStruct; Alabel: TWGPUStringView; Ausage: TWGPUBufferUsage; Asize: Tuint64_t; AmappedAtCreation: TWGPUBool);
begin
  Self.nextInChain := AnextInChain;
  Self._label := Alabel;
  Self.usage := Ausage;
  Self.size := Asize;
  Self.mappedAtCreation := AmappedAtCreation;
end;

constructor TWGPUCommandEncoderDescriptor.Init(AnextInChain: PWGPUChainedStruct; Alabel: TWGPUStringView);
begin
  Self.nextInChain := AnextInChain;
  Self._label := Alabel;
end;

constructor TWGPUCompilationMessage.Init(AnextInChain: PWGPUChainedStruct; Amessage: TWGPUStringView; Atype: TWGPUCompilationMessageType; AlineNum: Tuint64_t; AlinePos: Tuint64_t; Aoffset: Tuint64_t; Alength: Tuint64_t);
begin
  Self.nextInChain := AnextInChain;
  Self.message := Amessage;
  Self._type := Atype;
  Self.lineNum := AlineNum;
  Self.linePos := AlinePos;
  Self.offset := Aoffset;
  Self.length := Alength;
end;

constructor TWGPUComputePassDescriptor.Init(AnextInChain: PWGPUChainedStruct; Alabel: TWGPUStringView; AtimestampWrites: PWGPUPassTimestampWrites);
begin
  Self.nextInChain := AnextInChain;
  Self._label := Alabel;
  Self.timestampWrites := AtimestampWrites;
end;

constructor TWGPUComputeState.Init(AnextInChain: PWGPUChainedStruct; Amodule: TWGPUShaderModule; AentryPoint: TWGPUStringView; AconstantCount: Tsize_t; Aconstants: PWGPUConstantEntry);
begin
  Self.nextInChain := AnextInChain;
  Self.module := Amodule;
  Self.entryPoint := AentryPoint;
  Self.constantCount := AconstantCount;
  Self.constants := Aconstants;
end;

constructor TWGPUDawnDrmFormatCapabilities.Init(Achain: TWGPUChainedStruct; ApropertiesCount: Tsize_t; Aproperties: PWGPUDawnDrmFormatProperties);
begin
  Self.chain := Achain;
  Self.propertiesCount := ApropertiesCount;
  Self.properties := Aproperties;
end;

constructor TWGPUDepthStencilState.Init(AnextInChain: PWGPUChainedStruct; Aformat: TWGPUTextureFormat; AdepthWriteEnabled: TWGPUOptionalBool; AdepthCompare: TWGPUCompareFunction; AstencilFront: TWGPUStencilFaceState; AstencilBack: TWGPUStencilFaceState; AstencilReadMask: Tuint32_t; AstencilWriteMask: Tuint32_t; AdepthBias: Tint32_t; AdepthBiasSlopeScale: single; AdepthBiasClamp: single);
begin
  Self.nextInChain := AnextInChain;
  Self.format := Aformat;
  Self.depthWriteEnabled := AdepthWriteEnabled;
  Self.depthCompare := AdepthCompare;
  Self.stencilFront := AstencilFront;
  Self.stencilBack := AstencilBack;
  Self.stencilReadMask := AstencilReadMask;
  Self.stencilWriteMask := AstencilWriteMask;
  Self.depthBias := AdepthBias;
  Self.depthBiasSlopeScale := AdepthBiasSlopeScale;
  Self.depthBiasClamp := AdepthBiasClamp;
end;

constructor TWGPUExternalTextureDescriptor.Init(AnextInChain: PWGPUChainedStruct; Alabel: TWGPUStringView; Aplane0: TWGPUTextureView; Aplane1: TWGPUTextureView; AcropOrigin: TWGPUOrigin2D; AcropSize: TWGPUExtent2D; AapparentSize: TWGPUExtent2D; AdoYuvToRgbConversionOnly: TWGPUBool; AyuvToRgbConversionMatrix: Psingle; AsrcTransferFunctionParameters: Psingle; AdstTransferFunctionParameters: Psingle; AgamutConversionMatrix: Psingle; Amirrored: TWGPUBool; Arotation: TWGPUExternalTextureRotation);
begin
  Self.nextInChain := AnextInChain;
  Self._label := Alabel;
  Self.plane0 := Aplane0;
  Self.plane1 := Aplane1;
  Self.cropOrigin := AcropOrigin;
  Self.cropSize := AcropSize;
  Self.apparentSize := AapparentSize;
  Self.doYuvToRgbConversionOnly := AdoYuvToRgbConversionOnly;
  Self.yuvToRgbConversionMatrix := AyuvToRgbConversionMatrix;
  Self.srcTransferFunctionParameters := AsrcTransferFunctionParameters;
  Self.dstTransferFunctionParameters := AdstTransferFunctionParameters;
  Self.gamutConversionMatrix := AgamutConversionMatrix;
  Self.mirrored := Amirrored;
  Self.rotation := Arotation;
end;

constructor TWGPUFutureWaitInfo.Init(Afuture: TWGPUFuture; Acompleted: TWGPUBool);
begin
  Self.future := Afuture;
  Self.completed := Acompleted;
end;

constructor TWGPUImageCopyExternalTexture.Init(AnextInChain: PWGPUChainedStruct; AexternalTexture: TWGPUExternalTexture; Aorigin: TWGPUOrigin3D; AnaturalSize: TWGPUExtent2D);
begin
  Self.nextInChain := AnextInChain;
  Self.externalTexture := AexternalTexture;
  Self.origin := Aorigin;
  Self.naturalSize := AnaturalSize;
end;

constructor TWGPUInstanceDescriptor.Init(AnextInChain: PWGPUChainedStruct; ArequiredFeatureCount: Tsize_t; ArequiredFeatures: PWGPUInstanceFeatureName; ArequiredLimits: PWGPUInstanceLimits);
begin
  Self.nextInChain := AnextInChain;
  Self.requiredFeatureCount := ArequiredFeatureCount;
  Self.requiredFeatures := ArequiredFeatures;
  Self.requiredLimits := ArequiredLimits;
end;

constructor TWGPULimits.Init(AnextInChain: PWGPUChainedStruct; AmaxTextureDimension1D: Tuint32_t; AmaxTextureDimension2D: Tuint32_t; AmaxTextureDimension3D: Tuint32_t; AmaxTextureArrayLayers: Tuint32_t; AmaxBindGroups: Tuint32_t; AmaxBindGroupsPlusVertexBuffers: Tuint32_t; AmaxBindingsPerBindGroup: Tuint32_t; AmaxDynamicUniformBuffersPerPipelineLayout: Tuint32_t; AmaxDynamicStorageBuffersPerPipelineLayout: Tuint32_t; AmaxSampledTexturesPerShaderStage: Tuint32_t; AmaxSamplersPerShaderStage: Tuint32_t; AmaxStorageBuffersPerShaderStage: Tuint32_t; AmaxStorageTexturesPerShaderStage: Tuint32_t; AmaxUniformBuffersPerShaderStage: Tuint32_t; AmaxUniformBufferBindingSize: Tuint64_t; AmaxStorageBufferBindingSize: Tuint64_t; AminUniformBufferOffsetAlignment: Tuint32_t; AminStorageBufferOffsetAlignment: Tuint32_t; AmaxVertexBuffers: Tuint32_t; AmaxBufferSize: Tuint64_t; AmaxVertexAttributes: Tuint32_t; AmaxVertexBufferArrayStride: Tuint32_t; AmaxInterStageShaderVariables: Tuint32_t; AmaxColorAttachments: Tuint32_t; AmaxColorAttachmentBytesPerSample: Tuint32_t; AmaxComputeWorkgroupStorageSize: Tuint32_t; AmaxComputeInvocationsPerWorkgroup: Tuint32_t; AmaxComputeWorkgroupSizeX: Tuint32_t; AmaxComputeWorkgroupSizeY: Tuint32_t; AmaxComputeWorkgroupSizeZ: Tuint32_t; AmaxComputeWorkgroupsPerDimension: Tuint32_t; AmaxImmediateSize: Tuint32_t);
begin
  Self.nextInChain := AnextInChain;
  Self.maxTextureDimension1D := AmaxTextureDimension1D;
  Self.maxTextureDimension2D := AmaxTextureDimension2D;
  Self.maxTextureDimension3D := AmaxTextureDimension3D;
  Self.maxTextureArrayLayers := AmaxTextureArrayLayers;
  Self.maxBindGroups := AmaxBindGroups;
  Self.maxBindGroupsPlusVertexBuffers := AmaxBindGroupsPlusVertexBuffers;
  Self.maxBindingsPerBindGroup := AmaxBindingsPerBindGroup;
  Self.maxDynamicUniformBuffersPerPipelineLayout := AmaxDynamicUniformBuffersPerPipelineLayout;
  Self.maxDynamicStorageBuffersPerPipelineLayout := AmaxDynamicStorageBuffersPerPipelineLayout;
  Self.maxSampledTexturesPerShaderStage := AmaxSampledTexturesPerShaderStage;
  Self.maxSamplersPerShaderStage := AmaxSamplersPerShaderStage;
  Self.maxStorageBuffersPerShaderStage := AmaxStorageBuffersPerShaderStage;
  Self.maxStorageTexturesPerShaderStage := AmaxStorageTexturesPerShaderStage;
  Self.maxUniformBuffersPerShaderStage := AmaxUniformBuffersPerShaderStage;
  Self.maxUniformBufferBindingSize := AmaxUniformBufferBindingSize;
  Self.maxStorageBufferBindingSize := AmaxStorageBufferBindingSize;
  Self.minUniformBufferOffsetAlignment := AminUniformBufferOffsetAlignment;
  Self.minStorageBufferOffsetAlignment := AminStorageBufferOffsetAlignment;
  Self.maxVertexBuffers := AmaxVertexBuffers;
  Self.maxBufferSize := AmaxBufferSize;
  Self.maxVertexAttributes := AmaxVertexAttributes;
  Self.maxVertexBufferArrayStride := AmaxVertexBufferArrayStride;
  Self.maxInterStageShaderVariables := AmaxInterStageShaderVariables;
  Self.maxColorAttachments := AmaxColorAttachments;
  Self.maxColorAttachmentBytesPerSample := AmaxColorAttachmentBytesPerSample;
  Self.maxComputeWorkgroupStorageSize := AmaxComputeWorkgroupStorageSize;
  Self.maxComputeInvocationsPerWorkgroup := AmaxComputeInvocationsPerWorkgroup;
  Self.maxComputeWorkgroupSizeX := AmaxComputeWorkgroupSizeX;
  Self.maxComputeWorkgroupSizeY := AmaxComputeWorkgroupSizeY;
  Self.maxComputeWorkgroupSizeZ := AmaxComputeWorkgroupSizeZ;
  Self.maxComputeWorkgroupsPerDimension := AmaxComputeWorkgroupsPerDimension;
  Self.maxImmediateSize := AmaxImmediateSize;
end;

constructor TWGPUPipelineLayoutPixelLocalStorage.Init(Achain: TWGPUChainedStruct; AtotalPixelLocalStorageSize: Tuint64_t; AstorageAttachmentCount: Tsize_t; AstorageAttachments: PWGPUPipelineLayoutStorageAttachment);
begin
  Self.chain := Achain;
  Self.totalPixelLocalStorageSize := AtotalPixelLocalStorageSize;
  Self.storageAttachmentCount := AstorageAttachmentCount;
  Self.storageAttachments := AstorageAttachments;
end;

constructor TWGPURenderBundleEncoderDescriptor.Init(AnextInChain: PWGPUChainedStruct; Alabel: TWGPUStringView; AcolorFormatCount: Tsize_t; AcolorFormats: PWGPUTextureFormat; AdepthStencilFormat: TWGPUTextureFormat; AsampleCount: Tuint32_t; AdepthReadOnly: TWGPUBool; AstencilReadOnly: TWGPUBool);
begin
  Self.nextInChain := AnextInChain;
  Self._label := Alabel;
  Self.colorFormatCount := AcolorFormatCount;
  Self.colorFormats := AcolorFormats;
  Self.depthStencilFormat := AdepthStencilFormat;
  Self.sampleCount := AsampleCount;
  Self.depthReadOnly := AdepthReadOnly;
  Self.stencilReadOnly := AstencilReadOnly;
end;

constructor TWGPURenderPassColorAttachment.Init(AnextInChain: PWGPUChainedStruct; Aview: TWGPUTextureView; AdepthSlice: Tuint32_t; AresolveTarget: TWGPUTextureView; AloadOp: TWGPULoadOp; AstoreOp: TWGPUStoreOp; AclearValue: TWGPUColor);
begin
  Self.nextInChain := AnextInChain;
  Self.view := Aview;
  Self.depthSlice := AdepthSlice;
  Self.resolveTarget := AresolveTarget;
  Self.loadOp := AloadOp;
  Self.storeOp := AstoreOp;
  Self.clearValue := AclearValue;
end;

constructor TWGPURenderPassRenderAreaRect.Init(Achain: TWGPUChainedStruct; Aorigin: TWGPUOrigin2D; Asize: TWGPUExtent2D);
begin
  Self.chain := Achain;
  Self.origin := Aorigin;
  Self.size := Asize;
end;

constructor TWGPURenderPassStorageAttachment.Init(AnextInChain: PWGPUChainedStruct; Aoffset: Tuint64_t; Astorage: TWGPUTextureView; AloadOp: TWGPULoadOp; AstoreOp: TWGPUStoreOp; AclearValue: TWGPUColor);
begin
  Self.nextInChain := AnextInChain;
  Self.offset := Aoffset;
  Self.storage := Astorage;
  Self.loadOp := AloadOp;
  Self.storeOp := AstoreOp;
  Self.clearValue := AclearValue;
end;

constructor TWGPURequestAdapterOptions.Init(AnextInChain: PWGPUChainedStruct; AfeatureLevel: TWGPUFeatureLevel; ApowerPreference: TWGPUPowerPreference; AforceFallbackAdapter: TWGPUBool; AbackendType: TWGPUBackendType; AcompatibleSurface: TWGPUSurface);
begin
  Self.nextInChain := AnextInChain;
  Self.featureLevel := AfeatureLevel;
  Self.powerPreference := ApowerPreference;
  Self.forceFallbackAdapter := AforceFallbackAdapter;
  Self.backendType := AbackendType;
  Self.compatibleSurface := AcompatibleSurface;
end;

constructor TWGPUSamplerDescriptor.Init(AnextInChain: PWGPUChainedStruct; Alabel: TWGPUStringView; AaddressModeU: TWGPUAddressMode; AaddressModeV: TWGPUAddressMode; AaddressModeW: TWGPUAddressMode; AmagFilter: TWGPUFilterMode; AminFilter: TWGPUFilterMode; AmipmapFilter: TWGPUMipmapFilterMode; AlodMinClamp: single; AlodMaxClamp: single; Acompare: TWGPUCompareFunction; AmaxAnisotropy: Tuint16_t);
begin
  Self.nextInChain := AnextInChain;
  Self._label := Alabel;
  Self.addressModeU := AaddressModeU;
  Self.addressModeV := AaddressModeV;
  Self.addressModeW := AaddressModeW;
  Self.magFilter := AmagFilter;
  Self.minFilter := AminFilter;
  Self.mipmapFilter := AmipmapFilter;
  Self.lodMinClamp := AlodMinClamp;
  Self.lodMaxClamp := AlodMaxClamp;
  Self.compare := Acompare;
  Self.maxAnisotropy := AmaxAnisotropy;
end;

constructor TWGPUShaderModuleDescriptor.Init(AnextInChain: PWGPUChainedStruct; Alabel: TWGPUStringView);
begin
  Self.nextInChain := AnextInChain;
  Self._label := Alabel;
end;

constructor TWGPUSharedBufferMemoryDescriptor.Init(AnextInChain: PWGPUChainedStruct; Alabel: TWGPUStringView);
begin
  Self.nextInChain := AnextInChain;
  Self._label := Alabel;
end;

constructor TWGPUSharedFenceDescriptor.Init(AnextInChain: PWGPUChainedStruct; Alabel: TWGPUStringView);
begin
  Self.nextInChain := AnextInChain;
  Self._label := Alabel;
end;

constructor TWGPUSharedFenceExportInfo.Init(AnextInChain: PWGPUChainedStruct; Atype: TWGPUSharedFenceType);
begin
  Self.nextInChain := AnextInChain;
  Self._type := Atype;
end;

constructor TWGPUSharedTextureMemoryAHardwareBufferProperties.Init(Achain: TWGPUChainedStruct; AyCbCrInfo: TWGPUYCbCrVkDescriptor);
begin
  Self.chain := Achain;
  Self.yCbCrInfo := AyCbCrInfo;
end;

constructor TWGPUSharedTextureMemoryBeginAccessDescriptor.Init(AnextInChain: PWGPUChainedStruct; AconcurrentRead: TWGPUBool; Ainitialized: TWGPUBool; AfenceCount: Tsize_t; Afences: PWGPUSharedFence; AsignaledValueCount: Tsize_t; AsignaledValues: Puint64_t);
begin
  Self.nextInChain := AnextInChain;
  Self.concurrentRead := AconcurrentRead;
  Self.initialized := Ainitialized;
  Self.fenceCount := AfenceCount;
  Self.fences := Afences;
  Self.signaledValueCount := AsignaledValueCount;
  Self.signaledValues := AsignaledValues;
end;

constructor TWGPUSharedTextureMemoryDmaBufDescriptor.Init(Achain: TWGPUChainedStruct; Asize: TWGPUExtent3D; AdrmFormat: Tuint32_t; AdrmModifier: Tuint64_t; AplaneCount: Tsize_t; Aplanes: PWGPUSharedTextureMemoryDmaBufPlane);
begin
  Self.chain := Achain;
  Self.size := Asize;
  Self.drmFormat := AdrmFormat;
  Self.drmModifier := AdrmModifier;
  Self.planeCount := AplaneCount;
  Self.planes := Aplanes;
end;

constructor TWGPUSharedTextureMemoryMetalEndAccessState.Init(Achain: TWGPUChainedStruct; AcommandsScheduledFuture: TWGPUFuture);
begin
  Self.chain := Achain;
  Self.commandsScheduledFuture := AcommandsScheduledFuture;
end;

constructor TWGPUSurfaceDescriptor.Init(AnextInChain: PWGPUChainedStruct; Alabel: TWGPUStringView);
begin
  Self.nextInChain := AnextInChain;
  Self._label := Alabel;
end;

constructor TWGPUTexelCopyBufferInfo.Init(Alayout: TWGPUTexelCopyBufferLayout; Abuffer: TWGPUBuffer);
begin
  Self.layout := Alayout;
  Self.buffer := Abuffer;
end;

constructor TWGPUTexelCopyTextureInfo.Init(Atexture: TWGPUTexture; AmipLevel: Tuint32_t; Aorigin: TWGPUOrigin3D; Aaspect: TWGPUTextureAspect);
begin
  Self.texture := Atexture;
  Self.mipLevel := AmipLevel;
  Self.origin := Aorigin;
  Self.aspect := Aaspect;
end;

constructor TWGPUTextureComponentSwizzleDescriptor.Init(Achain: TWGPUChainedStruct; Aswizzle: TWGPUTextureComponentSwizzle);
begin
  Self.chain := Achain;
  Self.swizzle := Aswizzle;
end;

constructor TWGPUTextureDescriptor.Init(AnextInChain: PWGPUChainedStruct; Alabel: TWGPUStringView; Ausage: TWGPUTextureUsage; Adimension: TWGPUTextureDimension; Asize: TWGPUExtent3D; Aformat: TWGPUTextureFormat; AmipLevelCount: Tuint32_t; AsampleCount: Tuint32_t; AviewFormatCount: Tsize_t; AviewFormats: PWGPUTextureFormat);
begin
  Self.nextInChain := AnextInChain;
  Self._label := Alabel;
  Self.usage := Ausage;
  Self.dimension := Adimension;
  Self.size := Asize;
  Self.format := Aformat;
  Self.mipLevelCount := AmipLevelCount;
  Self.sampleCount := AsampleCount;
  Self.viewFormatCount := AviewFormatCount;
  Self.viewFormats := AviewFormats;
end;

constructor TWGPUVertexBufferLayout.Init(AnextInChain: PWGPUChainedStruct; AstepMode: TWGPUVertexStepMode; AarrayStride: Tuint64_t; AattributeCount: Tsize_t; Aattributes: PWGPUVertexAttribute);
begin
  Self.nextInChain := AnextInChain;
  Self.stepMode := AstepMode;
  Self.arrayStride := AarrayStride;
  Self.attributeCount := AattributeCount;
  Self.attributes := Aattributes;
end;

constructor TWGPUAdapterInfo.Init(AnextInChain: PWGPUChainedStruct; Avendor: TWGPUStringView; Aarchitecture: TWGPUStringView; Adevice: TWGPUStringView; Adescription: TWGPUStringView; AbackendType: TWGPUBackendType; AadapterType: TWGPUAdapterType; AvendorID: Tuint32_t; AdeviceID: Tuint32_t; AsubgroupMinSize: Tuint32_t; AsubgroupMaxSize: Tuint32_t);
begin
  Self.nextInChain := AnextInChain;
  Self.vendor := Avendor;
  Self.architecture := Aarchitecture;
  Self.device := Adevice;
  Self.description := Adescription;
  Self.backendType := AbackendType;
  Self.adapterType := AadapterType;
  Self.vendorID := AvendorID;
  Self.deviceID := AdeviceID;
  Self.subgroupMinSize := AsubgroupMinSize;
  Self.subgroupMaxSize := AsubgroupMaxSize;
end;

constructor TWGPUBindGroupDescriptor.Init(AnextInChain: PWGPUChainedStruct; Alabel: TWGPUStringView; Alayout: TWGPUBindGroupLayout; AentryCount: Tsize_t; Aentries: PWGPUBindGroupEntry);
begin
  Self.nextInChain := AnextInChain;
  Self._label := Alabel;
  Self.layout := Alayout;
  Self.entryCount := AentryCount;
  Self.entries := Aentries;
end;

constructor TWGPUBindGroupLayoutDescriptor.Init(AnextInChain: PWGPUChainedStruct; Alabel: TWGPUStringView; AentryCount: Tsize_t; Aentries: PWGPUBindGroupLayoutEntry);
begin
  Self.nextInChain := AnextInChain;
  Self._label := Alabel;
  Self.entryCount := AentryCount;
  Self.entries := Aentries;
end;

constructor TWGPUColorTargetState.Init(AnextInChain: PWGPUChainedStruct; Aformat: TWGPUTextureFormat; Ablend: PWGPUBlendState; AwriteMask: TWGPUColorWriteMask);
begin
  Self.nextInChain := AnextInChain;
  Self.format := Aformat;
  Self.blend := Ablend;
  Self.writeMask := AwriteMask;
end;

constructor TWGPUCompilationInfo.Init(AnextInChain: PWGPUChainedStruct; AmessageCount: Tsize_t; Amessages: PWGPUCompilationMessage);
begin
  Self.nextInChain := AnextInChain;
  Self.messageCount := AmessageCount;
  Self.messages := Amessages;
end;

constructor TWGPUComputePipelineDescriptor.Init(AnextInChain: PWGPUChainedStruct; Alabel: TWGPUStringView; Alayout: TWGPUPipelineLayout; Acompute: TWGPUComputeState);
begin
  Self.nextInChain := AnextInChain;
  Self._label := Alabel;
  Self.layout := Alayout;
  Self.compute := Acompute;
end;

constructor TWGPUDawnFormatCapabilities.Init(AnextInChain: PWGPUChainedStruct);
begin
  Self.nextInChain := AnextInChain;
end;

constructor TWGPUDeviceDescriptor.Init(AnextInChain: PWGPUChainedStruct; Alabel: TWGPUStringView; ArequiredFeatureCount: Tsize_t; ArequiredFeatures: PWGPUFeatureName; ArequiredLimits: PWGPULimits; AdefaultQueue: TWGPUQueueDescriptor; AdeviceLostCallbackInfo: TWGPUDeviceLostCallbackInfo; AuncapturedErrorCallbackInfo: TWGPUUncapturedErrorCallbackInfo);
begin
  Self.nextInChain := AnextInChain;
  Self._label := Alabel;
  Self.requiredFeatureCount := ArequiredFeatureCount;
  Self.requiredFeatures := ArequiredFeatures;
  Self.requiredLimits := ArequiredLimits;
  Self.defaultQueue := AdefaultQueue;
  Self.deviceLostCallbackInfo := AdeviceLostCallbackInfo;
  Self.uncapturedErrorCallbackInfo := AuncapturedErrorCallbackInfo;
end;

constructor TWGPUPipelineLayoutDescriptor.Init(AnextInChain: PWGPUChainedStruct; Alabel: TWGPUStringView; AbindGroupLayoutCount: Tsize_t; AbindGroupLayouts: PWGPUBindGroupLayout; AimmediateSize: Tuint32_t);
begin
  Self.nextInChain := AnextInChain;
  Self._label := Alabel;
  Self.bindGroupLayoutCount := AbindGroupLayoutCount;
  Self.bindGroupLayouts := AbindGroupLayouts;
  Self.immediateSize := AimmediateSize;
end;

constructor TWGPURenderPassPixelLocalStorage.Init(Achain: TWGPUChainedStruct; AtotalPixelLocalStorageSize: Tuint64_t; AstorageAttachmentCount: Tsize_t; AstorageAttachments: PWGPURenderPassStorageAttachment);
begin
  Self.chain := Achain;
  Self.totalPixelLocalStorageSize := AtotalPixelLocalStorageSize;
  Self.storageAttachmentCount := AstorageAttachmentCount;
  Self.storageAttachments := AstorageAttachments;
end;

constructor TWGPUSharedTextureMemoryDescriptor.Init(AnextInChain: PWGPUChainedStruct; Alabel: TWGPUStringView);
begin
  Self.nextInChain := AnextInChain;
  Self._label := Alabel;
end;

constructor TWGPUSharedTextureMemoryEndAccessState.Init(AnextInChain: PWGPUChainedStruct; Ainitialized: TWGPUBool; AfenceCount: Tsize_t; Afences: PWGPUSharedFence; AsignaledValueCount: Tsize_t; AsignaledValues: Puint64_t);
begin
  Self.nextInChain := AnextInChain;
  Self.initialized := Ainitialized;
  Self.fenceCount := AfenceCount;
  Self.fences := Afences;
  Self.signaledValueCount := AsignaledValueCount;
  Self.signaledValues := AsignaledValues;
end;

constructor TWGPUSharedTextureMemoryProperties.Init(AnextInChain: PWGPUChainedStruct; Ausage: TWGPUTextureUsage; Asize: TWGPUExtent3D; Aformat: TWGPUTextureFormat);
begin
  Self.nextInChain := AnextInChain;
  Self.usage := Ausage;
  Self.size := Asize;
  Self.format := Aformat;
end;

constructor TWGPUTextureViewDescriptor.Init(AnextInChain: PWGPUChainedStruct; Alabel: TWGPUStringView; Aformat: TWGPUTextureFormat; Adimension: TWGPUTextureViewDimension; AbaseMipLevel: Tuint32_t; AmipLevelCount: Tuint32_t; AbaseArrayLayer: Tuint32_t; AarrayLayerCount: Tuint32_t; Aaspect: TWGPUTextureAspect; Ausage: TWGPUTextureUsage);
begin
  Self.nextInChain := AnextInChain;
  Self._label := Alabel;
  Self.format := Aformat;
  Self.dimension := Adimension;
  Self.baseMipLevel := AbaseMipLevel;
  Self.mipLevelCount := AmipLevelCount;
  Self.baseArrayLayer := AbaseArrayLayer;
  Self.arrayLayerCount := AarrayLayerCount;
  Self.aspect := Aaspect;
  Self.usage := Ausage;
end;

constructor TWGPUVertexState.Init(AnextInChain: PWGPUChainedStruct; Amodule: TWGPUShaderModule; AentryPoint: TWGPUStringView; AconstantCount: Tsize_t; Aconstants: PWGPUConstantEntry; AbufferCount: Tsize_t; Abuffers: PWGPUVertexBufferLayout);
begin
  Self.nextInChain := AnextInChain;
  Self.module := Amodule;
  Self.entryPoint := AentryPoint;
  Self.constantCount := AconstantCount;
  Self.constants := Aconstants;
  Self.bufferCount := AbufferCount;
  Self.buffers := Abuffers;
end;

constructor TWGPUFragmentState.Init(AnextInChain: PWGPUChainedStruct; Amodule: TWGPUShaderModule; AentryPoint: TWGPUStringView; AconstantCount: Tsize_t; Aconstants: PWGPUConstantEntry; AtargetCount: Tsize_t; Atargets: PWGPUColorTargetState);
begin
  Self.nextInChain := AnextInChain;
  Self.module := Amodule;
  Self.entryPoint := AentryPoint;
  Self.constantCount := AconstantCount;
  Self.constants := Aconstants;
  Self.targetCount := AtargetCount;
  Self.targets := Atargets;
end;

constructor TWGPURenderPassDescriptor.Init(AnextInChain: PWGPUChainedStruct; Alabel: TWGPUStringView; AcolorAttachmentCount: Tsize_t; AcolorAttachments: PWGPURenderPassColorAttachment; AdepthStencilAttachment: PWGPURenderPassDepthStencilAttachment; AocclusionQuerySet: TWGPUQuerySet; AtimestampWrites: PWGPUPassTimestampWrites);
begin
  Self.nextInChain := AnextInChain;
  Self._label := Alabel;
  Self.colorAttachmentCount := AcolorAttachmentCount;
  Self.colorAttachments := AcolorAttachments;
  Self.depthStencilAttachment := AdepthStencilAttachment;
  Self.occlusionQuerySet := AocclusionQuerySet;
  Self.timestampWrites := AtimestampWrites;
end;

constructor TWGPURenderPipelineDescriptor.Init(AnextInChain: PWGPUChainedStruct; Alabel: TWGPUStringView; Alayout: TWGPUPipelineLayout; Avertex: TWGPUVertexState; Aprimitive: TWGPUPrimitiveState; AdepthStencil: PWGPUDepthStencilState; Amultisample: TWGPUMultisampleState; Afragment: PWGPUFragmentState);
begin
  Self.nextInChain := AnextInChain;
  Self._label := Alabel;
  Self.layout := Alayout;
  Self.vertex := Avertex;
  Self.primitive := Aprimitive;
  Self.depthStencil := AdepthStencil;
  Self.multisample := Amultisample;
  Self.fragment := Afragment;
end;

end.
