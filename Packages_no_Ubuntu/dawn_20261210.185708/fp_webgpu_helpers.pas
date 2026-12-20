unit fp_webgpu_helpers;

{$mode objfpc}{$H+}
{$modeswitch typehelpers}

interface

uses
  fp_webgpu;

type
  TWGPUStringViewHelper = type helper for TWGPUStringView
    class function Init(Adata: Pchar; Alength: Tsize_t): TWGPUStringView; static;
    class function Init: TWGPUStringView; static;
  end;

  TWGPUChainedStructHelper = type helper for TWGPUChainedStruct
    class function Init(Anext: PWGPUChainedStruct; AsType: TWGPUSType): TWGPUChainedStruct; static;
    class function Init: TWGPUChainedStruct; static;
  end;

  TWGPUBufferMapCallbackInfoHelper = type helper for TWGPUBufferMapCallbackInfo
    class function Init(AnextInChain: PWGPUChainedStruct; Amode: TWGPUCallbackMode; Acallback: TWGPUBufferMapCallback; Auserdata1: pointer; Auserdata2: pointer): TWGPUBufferMapCallbackInfo; static;
    class function Init: TWGPUBufferMapCallbackInfo; static;
  end;

  TWGPUCompilationInfoCallbackInfoHelper = type helper for TWGPUCompilationInfoCallbackInfo
    class function Init(AnextInChain: PWGPUChainedStruct; Amode: TWGPUCallbackMode; Acallback: TWGPUCompilationInfoCallback; Auserdata1: pointer; Auserdata2: pointer): TWGPUCompilationInfoCallbackInfo; static;
    class function Init: TWGPUCompilationInfoCallbackInfo; static;
  end;

  TWGPUCreateComputePipelineAsyncCallbackInfoHelper = type helper for TWGPUCreateComputePipelineAsyncCallbackInfo
    class function Init(AnextInChain: PWGPUChainedStruct; Amode: TWGPUCallbackMode; Acallback: TWGPUCreateComputePipelineAsyncCallback; Auserdata1: pointer; Auserdata2: pointer): TWGPUCreateComputePipelineAsyncCallbackInfo; static;
    class function Init: TWGPUCreateComputePipelineAsyncCallbackInfo; static;
  end;

  TWGPUCreateRenderPipelineAsyncCallbackInfoHelper = type helper for TWGPUCreateRenderPipelineAsyncCallbackInfo
    class function Init(AnextInChain: PWGPUChainedStruct; Amode: TWGPUCallbackMode; Acallback: TWGPUCreateRenderPipelineAsyncCallback; Auserdata1: pointer; Auserdata2: pointer): TWGPUCreateRenderPipelineAsyncCallbackInfo; static;
    class function Init: TWGPUCreateRenderPipelineAsyncCallbackInfo; static;
  end;

  TWGPUDawnLoadCacheDataCallbackInfoHelper = type helper for TWGPUDawnLoadCacheDataCallbackInfo
    class function Init(AnextInChain: PWGPUChainedStruct; Acallback: TWGPUDawnLoadCacheDataCallback; Auserdata1: pointer; Auserdata2: pointer): TWGPUDawnLoadCacheDataCallbackInfo; static;
    class function Init: TWGPUDawnLoadCacheDataCallbackInfo; static;
  end;

  TWGPUDawnStoreCacheDataCallbackInfoHelper = type helper for TWGPUDawnStoreCacheDataCallbackInfo
    class function Init(AnextInChain: PWGPUChainedStruct; Acallback: TWGPUDawnStoreCacheDataCallback; Auserdata1: pointer; Auserdata2: pointer): TWGPUDawnStoreCacheDataCallbackInfo; static;
    class function Init: TWGPUDawnStoreCacheDataCallbackInfo; static;
  end;

  TWGPUDeviceLostCallbackInfoHelper = type helper for TWGPUDeviceLostCallbackInfo
    class function Init(AnextInChain: PWGPUChainedStruct; Amode: TWGPUCallbackMode; Acallback: TWGPUDeviceLostCallback; Auserdata1: pointer; Auserdata2: pointer): TWGPUDeviceLostCallbackInfo; static;
    class function Init: TWGPUDeviceLostCallbackInfo; static;
  end;

  TWGPUDisposeCallbackInfoHelper = type helper for TWGPUDisposeCallbackInfo
    class function Init(AnextInChain: PWGPUChainedStruct; Amode: TWGPUCallbackMode; Acallback: TWGPUDisposeCallback; Auserdata1: pointer; Auserdata2: pointer): TWGPUDisposeCallbackInfo; static;
    class function Init: TWGPUDisposeCallbackInfo; static;
  end;

  TWGPULoggingCallbackInfoHelper = type helper for TWGPULoggingCallbackInfo
    class function Init(AnextInChain: PWGPUChainedStruct; Acallback: TWGPULoggingCallback; Auserdata1: pointer; Auserdata2: pointer): TWGPULoggingCallbackInfo; static;
    class function Init: TWGPULoggingCallbackInfo; static;
  end;

  TWGPUPopErrorScopeCallbackInfoHelper = type helper for TWGPUPopErrorScopeCallbackInfo
    class function Init(AnextInChain: PWGPUChainedStruct; Amode: TWGPUCallbackMode; Acallback: TWGPUPopErrorScopeCallback; Auserdata1: pointer; Auserdata2: pointer): TWGPUPopErrorScopeCallbackInfo; static;
    class function Init: TWGPUPopErrorScopeCallbackInfo; static;
  end;

  TWGPUQueueWorkDoneCallbackInfoHelper = type helper for TWGPUQueueWorkDoneCallbackInfo
    class function Init(AnextInChain: PWGPUChainedStruct; Amode: TWGPUCallbackMode; Acallback: TWGPUQueueWorkDoneCallback; Auserdata1: pointer; Auserdata2: pointer): TWGPUQueueWorkDoneCallbackInfo; static;
    class function Init: TWGPUQueueWorkDoneCallbackInfo; static;
  end;

  TWGPURequestAdapterCallbackInfoHelper = type helper for TWGPURequestAdapterCallbackInfo
    class function Init(AnextInChain: PWGPUChainedStruct; Amode: TWGPUCallbackMode; Acallback: TWGPURequestAdapterCallback; Auserdata1: pointer; Auserdata2: pointer): TWGPURequestAdapterCallbackInfo; static;
    class function Init: TWGPURequestAdapterCallbackInfo; static;
  end;

  TWGPURequestDeviceCallbackInfoHelper = type helper for TWGPURequestDeviceCallbackInfo
    class function Init(AnextInChain: PWGPUChainedStruct; Amode: TWGPUCallbackMode; Acallback: TWGPURequestDeviceCallback; Auserdata1: pointer; Auserdata2: pointer): TWGPURequestDeviceCallbackInfo; static;
    class function Init: TWGPURequestDeviceCallbackInfo; static;
  end;

  TWGPUUncapturedErrorCallbackInfoHelper = type helper for TWGPUUncapturedErrorCallbackInfo
    class function Init(AnextInChain: PWGPUChainedStruct; Acallback: TWGPUUncapturedErrorCallback; Auserdata1: pointer; Auserdata2: pointer): TWGPUUncapturedErrorCallbackInfo; static;
    class function Init: TWGPUUncapturedErrorCallbackInfo; static;
  end;

  TWGPUAdapterPropertiesD3DHelper = type helper for TWGPUAdapterPropertiesD3D
    class function Init(Achain: TWGPUChainedStruct; AshaderModel: Tuint32_t; AadapterLUIDLowPart: Tuint32_t; AadapterLUIDHighPart: Tuint32_t): TWGPUAdapterPropertiesD3D; static;
    class function Init: TWGPUAdapterPropertiesD3D; static;
  end;

  TWGPUAdapterPropertiesDrmHelper = type helper for TWGPUAdapterPropertiesDrm
    class function Init(Achain: TWGPUChainedStruct; AhasPrimary: TWGPUBool; AhasRender: TWGPUBool; AprimaryMajor: Tuint64_t; AprimaryMinor: Tuint64_t; ArenderMajor: Tuint64_t; ArenderMinor: Tuint64_t): TWGPUAdapterPropertiesDrm; static;
    class function Init: TWGPUAdapterPropertiesDrm; static;
  end;

  TWGPUAdapterPropertiesVkHelper = type helper for TWGPUAdapterPropertiesVk
    class function Init(Achain: TWGPUChainedStruct; AdriverVersion: Tuint32_t): TWGPUAdapterPropertiesVk; static;
    class function Init: TWGPUAdapterPropertiesVk; static;
  end;

  TWGPUAdapterPropertiesWGPUHelper = type helper for TWGPUAdapterPropertiesWGPU
    class function Init(Achain: TWGPUChainedStruct; AbackendType: TWGPUBackendType): TWGPUAdapterPropertiesWGPU; static;
    class function Init: TWGPUAdapterPropertiesWGPU; static;
  end;

  TWGPUBindingResourceHelper = type helper for TWGPUBindingResource
    class function Init(AnextInChain: PWGPUChainedStruct; Abuffer: TWGPUBuffer; Aoffset: Tuint64_t; Asize: Tuint64_t; Asampler: TWGPUSampler; AtextureView: TWGPUTextureView): TWGPUBindingResource; static;
    class function Init: TWGPUBindingResource; static;
  end;

  TWGPUBlendComponentHelper = type helper for TWGPUBlendComponent
    class function Init(Aoperation: TWGPUBlendOperation; AsrcFactor: TWGPUBlendFactor; AdstFactor: TWGPUBlendFactor): TWGPUBlendComponent; static;
    class function Init: TWGPUBlendComponent; static;
  end;

  TWGPUBufferBindingLayoutHelper = type helper for TWGPUBufferBindingLayout
    class function Init(AnextInChain: PWGPUChainedStruct; Atype: TWGPUBufferBindingType; AhasDynamicOffset: TWGPUBool; AminBindingSize: Tuint64_t): TWGPUBufferBindingLayout; static;
    class function Init: TWGPUBufferBindingLayout; static;
  end;

  TWGPUBufferHostMappedPointerHelper = type helper for TWGPUBufferHostMappedPointer
    class function Init(Achain: TWGPUChainedStruct; Apointer: pointer; AdisposeCallback: TWGPUCallback; Auserdata: pointer): TWGPUBufferHostMappedPointer; static;
    class function Init: TWGPUBufferHostMappedPointer; static;
  end;

  TWGPUColorHelper = type helper for TWGPUColor
    class function Init(Ar: double; Ag: double; Ab: double; Aa: double): TWGPUColor; static;
    class function Init: TWGPUColor; static;
  end;

  TWGPUColorSpaceDawnHelper = type helper for TWGPUColorSpaceDawn
    class function Init(AnextInChain: PWGPUChainedStruct; Aprimaries: TWGPUColorSpacePrimariesDawn; Atransfer: TWGPUColorSpaceTransferDawn; AyCbCrRange: TWGPUColorSpaceYCbCrRangeDawn; AyCbCrMatrix: TWGPUColorSpaceYCbCrMatrixDawn; AhdrReferenceWhiteLuminance: single): TWGPUColorSpaceDawn; static;
    class function Init: TWGPUColorSpaceDawn; static;
  end;

  TWGPUColorTargetStateExpandResolveTextureDawnHelper = type helper for TWGPUColorTargetStateExpandResolveTextureDawn
    class function Init(Achain: TWGPUChainedStruct; Aenabled: TWGPUBool): TWGPUColorTargetStateExpandResolveTextureDawn; static;
    class function Init: TWGPUColorTargetStateExpandResolveTextureDawn; static;
  end;

  TWGPUCommandBufferDescriptorHelper = type helper for TWGPUCommandBufferDescriptor
    class function Init(AnextInChain: PWGPUChainedStruct; Alabel: TWGPUStringView): TWGPUCommandBufferDescriptor; static;
    class function Init: TWGPUCommandBufferDescriptor; static;
  end;

  TWGPUCompatibilityModeLimitsHelper = type helper for TWGPUCompatibilityModeLimits
    class function Init(Achain: TWGPUChainedStruct; AmaxStorageBuffersInVertexStage: Tuint32_t; AmaxStorageTexturesInVertexStage: Tuint32_t; AmaxStorageBuffersInFragmentStage: Tuint32_t; AmaxStorageTexturesInFragmentStage: Tuint32_t): TWGPUCompatibilityModeLimits; static;
    class function Init: TWGPUCompatibilityModeLimits; static;
  end;

  TWGPUConstantEntryHelper = type helper for TWGPUConstantEntry
    class function Init(AnextInChain: PWGPUChainedStruct; Akey: TWGPUStringView; Avalue: double): TWGPUConstantEntry; static;
    class function Init: TWGPUConstantEntry; static;
  end;

  TWGPUCopyTextureForBrowserOptionsHelper = type helper for TWGPUCopyTextureForBrowserOptions
    class function Init(AnextInChain: PWGPUChainedStruct; AflipY: TWGPUBool; AneedsColorSpaceConversion: TWGPUBool; AsrcAlphaMode: TWGPUAlphaMode; AsrcTransferFunctionParameters: Psingle; AconversionMatrix: Psingle; AdstTransferFunctionParameters: Psingle; AdstAlphaMode: TWGPUAlphaMode; AinternalUsage: TWGPUBool): TWGPUCopyTextureForBrowserOptions; static;
    class function Init: TWGPUCopyTextureForBrowserOptions; static;
  end;

  TWGPUDawnAdapterPropertiesPowerPreferenceHelper = type helper for TWGPUDawnAdapterPropertiesPowerPreference
    class function Init(Achain: TWGPUChainedStruct; ApowerPreference: TWGPUPowerPreference): TWGPUDawnAdapterPropertiesPowerPreference; static;
    class function Init: TWGPUDawnAdapterPropertiesPowerPreference; static;
  end;

  TWGPUDawnBufferDescriptorErrorInfoFromWireClientHelper = type helper for TWGPUDawnBufferDescriptorErrorInfoFromWireClient
    class function Init(Achain: TWGPUChainedStruct; AoutOfMemory: TWGPUBool): TWGPUDawnBufferDescriptorErrorInfoFromWireClient; static;
    class function Init: TWGPUDawnBufferDescriptorErrorInfoFromWireClient; static;
  end;

  TWGPUDawnCacheDeviceDescriptorHelper = type helper for TWGPUDawnCacheDeviceDescriptor
    class function Init(Achain: TWGPUChainedStruct; AisolationKey: TWGPUStringView; AdawnLoadCacheDataCallbackInfo: TWGPUDawnLoadCacheDataCallbackInfo; AdawnStoreCacheDataCallbackInfo: TWGPUDawnStoreCacheDataCallbackInfo): TWGPUDawnCacheDeviceDescriptor; static;
    class function Init: TWGPUDawnCacheDeviceDescriptor; static;
  end;

  TWGPUDawnCompilationMessageUtf16Helper = type helper for TWGPUDawnCompilationMessageUtf16
    class function Init(Achain: TWGPUChainedStruct; AlinePos: Tuint64_t; Aoffset: Tuint64_t; Alength: Tuint64_t): TWGPUDawnCompilationMessageUtf16; static;
    class function Init: TWGPUDawnCompilationMessageUtf16; static;
  end;

  TWGPUDawnConsumeAdapterDescriptorHelper = type helper for TWGPUDawnConsumeAdapterDescriptor
    class function Init(Achain: TWGPUChainedStruct; AconsumeAdapter: TWGPUBool): TWGPUDawnConsumeAdapterDescriptor; static;
    class function Init: TWGPUDawnConsumeAdapterDescriptor; static;
  end;

  TWGPUDawnDeviceAllocatorControlHelper = type helper for TWGPUDawnDeviceAllocatorControl
    class function Init(Achain: TWGPUChainedStruct; AallocatorHeapBlockSize: Tsize_t): TWGPUDawnDeviceAllocatorControl; static;
    class function Init: TWGPUDawnDeviceAllocatorControl; static;
  end;

  TWGPUDawnDrmFormatPropertiesHelper = type helper for TWGPUDawnDrmFormatProperties
    class function Init(Amodifier: Tuint64_t; AmodifierPlaneCount: Tuint32_t): TWGPUDawnDrmFormatProperties; static;
    class function Init: TWGPUDawnDrmFormatProperties; static;
  end;

  TWGPUDawnEncoderInternalUsageDescriptorHelper = type helper for TWGPUDawnEncoderInternalUsageDescriptor
    class function Init(Achain: TWGPUChainedStruct; AuseInternalUsages: TWGPUBool): TWGPUDawnEncoderInternalUsageDescriptor; static;
    class function Init: TWGPUDawnEncoderInternalUsageDescriptor; static;
  end;

  TWGPUDawnFakeBufferOOMForTestingHelper = type helper for TWGPUDawnFakeBufferOOMForTesting
    class function Init(Achain: TWGPUChainedStruct; AfakeOOMAtWireClientMap: TWGPUBool; AfakeOOMAtNativeMap: TWGPUBool; AfakeOOMAtDevice: TWGPUBool): TWGPUDawnFakeBufferOOMForTesting; static;
    class function Init: TWGPUDawnFakeBufferOOMForTesting; static;
  end;

  TWGPUDawnFakeDeviceInitializeErrorForTestingHelper = type helper for TWGPUDawnFakeDeviceInitializeErrorForTesting
    class function Init(Achain: TWGPUChainedStruct): TWGPUDawnFakeDeviceInitializeErrorForTesting; static;
    class function Init: TWGPUDawnFakeDeviceInitializeErrorForTesting; static;
  end;

  TWGPUDawnHostMappedPointerLimitsHelper = type helper for TWGPUDawnHostMappedPointerLimits
    class function Init(Achain: TWGPUChainedStruct; AhostMappedPointerAlignment: Tuint32_t): TWGPUDawnHostMappedPointerLimits; static;
    class function Init: TWGPUDawnHostMappedPointerLimits; static;
  end;

  TWGPUDawnInjectedInvalidSTypeHelper = type helper for TWGPUDawnInjectedInvalidSType
    class function Init(Achain: TWGPUChainedStruct; AinvalidSType: TWGPUSType): TWGPUDawnInjectedInvalidSType; static;
    class function Init: TWGPUDawnInjectedInvalidSType; static;
  end;

  TWGPUDawnRenderPassSampleCountHelper = type helper for TWGPUDawnRenderPassSampleCount
    class function Init(Achain: TWGPUChainedStruct; AsampleCount: Tuint32_t): TWGPUDawnRenderPassSampleCount; static;
    class function Init: TWGPUDawnRenderPassSampleCount; static;
  end;

  TWGPUDawnShaderModuleSPIRVOptionsDescriptorHelper = type helper for TWGPUDawnShaderModuleSPIRVOptionsDescriptor
    class function Init(Achain: TWGPUChainedStruct; AallowNonUniformDerivatives: TWGPUBool): TWGPUDawnShaderModuleSPIRVOptionsDescriptor; static;
    class function Init: TWGPUDawnShaderModuleSPIRVOptionsDescriptor; static;
  end;

  TWGPUDawnShaderSourceSPIRVHelper = type helper for TWGPUDawnShaderSourceSPIRV
    class function Init(Achain: TWGPUChainedStruct; AcodeSize: Tsize_t; Acode: Puint32_t): TWGPUDawnShaderSourceSPIRV; static;
    class function Init: TWGPUDawnShaderSourceSPIRV; static;
  end;

  TWGPUDawnTexelCopyBufferRowAlignmentLimitsHelper = type helper for TWGPUDawnTexelCopyBufferRowAlignmentLimits
    class function Init(Achain: TWGPUChainedStruct; AminTexelCopyBufferRowAlignment: Tuint32_t): TWGPUDawnTexelCopyBufferRowAlignmentLimits; static;
    class function Init: TWGPUDawnTexelCopyBufferRowAlignmentLimits; static;
  end;

  TWGPUDawnTextureInternalUsageDescriptorHelper = type helper for TWGPUDawnTextureInternalUsageDescriptor
    class function Init(Achain: TWGPUChainedStruct; AinternalUsage: TWGPUTextureUsage): TWGPUDawnTextureInternalUsageDescriptor; static;
    class function Init: TWGPUDawnTextureInternalUsageDescriptor; static;
  end;

  TWGPUDawnTogglesDescriptorHelper = type helper for TWGPUDawnTogglesDescriptor
    class function Init(Achain: TWGPUChainedStruct; AenabledToggleCount: Tsize_t; AenabledToggles: PPchar; AdisabledToggleCount: Tsize_t; AdisabledToggles: PPchar): TWGPUDawnTogglesDescriptor; static;
    class function Init: TWGPUDawnTogglesDescriptor; static;
  end;

  TWGPUDawnWGSLBlocklistHelper = type helper for TWGPUDawnWGSLBlocklist
    class function Init(Achain: TWGPUChainedStruct; AblocklistedFeatureCount: Tsize_t; AblocklistedFeatures: PPchar): TWGPUDawnWGSLBlocklist; static;
    class function Init: TWGPUDawnWGSLBlocklist; static;
  end;

  TWGPUDawnWireWGSLControlHelper = type helper for TWGPUDawnWireWGSLControl
    class function Init(Achain: TWGPUChainedStruct; AenableExperimental: TWGPUBool; AenableUnsafe: TWGPUBool; AenableTesting: TWGPUBool): TWGPUDawnWireWGSLControl; static;
    class function Init: TWGPUDawnWireWGSLControl; static;
  end;

  TWGPUEmscriptenSurfaceSourceCanvasHTMLSelectorHelper = type helper for TWGPUEmscriptenSurfaceSourceCanvasHTMLSelector
    class function Init(Achain: TWGPUChainedStruct; Aselector: TWGPUStringView): TWGPUEmscriptenSurfaceSourceCanvasHTMLSelector; static;
    class function Init: TWGPUEmscriptenSurfaceSourceCanvasHTMLSelector; static;
  end;

  TWGPUExtent2DHelper = type helper for TWGPUExtent2D
    class function Init(Awidth: Tuint32_t; Aheight: Tuint32_t): TWGPUExtent2D; static;
    class function Init: TWGPUExtent2D; static;
  end;

  TWGPUExtent3DHelper = type helper for TWGPUExtent3D
    class function Init(Awidth: Tuint32_t; Aheight: Tuint32_t; AdepthOrArrayLayers: Tuint32_t): TWGPUExtent3D; static;
    class function Init: TWGPUExtent3D; static;
  end;

  TWGPUExternalTextureBindingEntryHelper = type helper for TWGPUExternalTextureBindingEntry
    class function Init(Achain: TWGPUChainedStruct; AexternalTexture: TWGPUExternalTexture): TWGPUExternalTextureBindingEntry; static;
    class function Init: TWGPUExternalTextureBindingEntry; static;
  end;

  TWGPUExternalTextureBindingLayoutHelper = type helper for TWGPUExternalTextureBindingLayout
    class function Init(Achain: TWGPUChainedStruct): TWGPUExternalTextureBindingLayout; static;
    class function Init: TWGPUExternalTextureBindingLayout; static;
  end;

  TWGPUFutureHelper = type helper for TWGPUFuture
    class function Init(Aid: Tuint64_t): TWGPUFuture; static;
    class function Init: TWGPUFuture; static;
  end;

  TWGPUInstanceLimitsHelper = type helper for TWGPUInstanceLimits
    class function Init(AnextInChain: PWGPUChainedStruct; AtimedWaitAnyMaxCount: Tsize_t): TWGPUInstanceLimits; static;
    class function Init: TWGPUInstanceLimits; static;
  end;

  TWGPUINTERNAL_HAVE_EMDAWNWEBGPU_HEADERHelper = type helper for TWGPUINTERNAL_HAVE_EMDAWNWEBGPU_HEADER
    class function Init(Aunused: TWGPUBool): TWGPUINTERNAL_HAVE_EMDAWNWEBGPU_HEADER; static;
    class function Init: TWGPUINTERNAL_HAVE_EMDAWNWEBGPU_HEADER; static;
  end;

  TWGPUMemoryHeapInfoHelper = type helper for TWGPUMemoryHeapInfo
    class function Init(Aproperties: TWGPUHeapProperty; Asize: Tuint64_t): TWGPUMemoryHeapInfo; static;
    class function Init: TWGPUMemoryHeapInfo; static;
  end;

  TWGPUMultisampleStateHelper = type helper for TWGPUMultisampleState
    class function Init(AnextInChain: PWGPUChainedStruct; Acount: Tuint32_t; Amask: Tuint32_t; AalphaToCoverageEnabled: TWGPUBool): TWGPUMultisampleState; static;
    class function Init: TWGPUMultisampleState; static;
  end;

  TWGPUOrigin2DHelper = type helper for TWGPUOrigin2D
    class function Init(Ax: Tuint32_t; Ay: Tuint32_t): TWGPUOrigin2D; static;
    class function Init: TWGPUOrigin2D; static;
  end;

  TWGPUOrigin3DHelper = type helper for TWGPUOrigin3D
    class function Init(Ax: Tuint32_t; Ay: Tuint32_t; Az: Tuint32_t): TWGPUOrigin3D; static;
    class function Init: TWGPUOrigin3D; static;
  end;

  TWGPUPassTimestampWritesHelper = type helper for TWGPUPassTimestampWrites
    class function Init(AnextInChain: PWGPUChainedStruct; AquerySet: TWGPUQuerySet; AbeginningOfPassWriteIndex: Tuint32_t; AendOfPassWriteIndex: Tuint32_t): TWGPUPassTimestampWrites; static;
    class function Init: TWGPUPassTimestampWrites; static;
  end;

  TWGPUPipelineLayoutResourceTableHelper = type helper for TWGPUPipelineLayoutResourceTable
    class function Init(Achain: TWGPUChainedStruct; AusesResourceTable: TWGPUBool): TWGPUPipelineLayoutResourceTable; static;
    class function Init: TWGPUPipelineLayoutResourceTable; static;
  end;

  TWGPUPipelineLayoutStorageAttachmentHelper = type helper for TWGPUPipelineLayoutStorageAttachment
    class function Init(AnextInChain: PWGPUChainedStruct; Aoffset: Tuint64_t; Aformat: TWGPUTextureFormat): TWGPUPipelineLayoutStorageAttachment; static;
    class function Init: TWGPUPipelineLayoutStorageAttachment; static;
  end;

  TWGPUPrimitiveStateHelper = type helper for TWGPUPrimitiveState
    class function Init(AnextInChain: PWGPUChainedStruct; Atopology: TWGPUPrimitiveTopology; AstripIndexFormat: TWGPUIndexFormat; AfrontFace: TWGPUFrontFace; AcullMode: TWGPUCullMode; AunclippedDepth: TWGPUBool): TWGPUPrimitiveState; static;
    class function Init: TWGPUPrimitiveState; static;
  end;

  TWGPUQuerySetDescriptorHelper = type helper for TWGPUQuerySetDescriptor
    class function Init(AnextInChain: PWGPUChainedStruct; Alabel: TWGPUStringView; Atype: TWGPUQueryType; Acount: Tuint32_t): TWGPUQuerySetDescriptor; static;
    class function Init: TWGPUQuerySetDescriptor; static;
  end;

  TWGPUQueueDescriptorHelper = type helper for TWGPUQueueDescriptor
    class function Init(AnextInChain: PWGPUChainedStruct; Alabel: TWGPUStringView): TWGPUQueueDescriptor; static;
    class function Init: TWGPUQueueDescriptor; static;
  end;

  TWGPURenderBundleDescriptorHelper = type helper for TWGPURenderBundleDescriptor
    class function Init(AnextInChain: PWGPUChainedStruct; Alabel: TWGPUStringView): TWGPURenderBundleDescriptor; static;
    class function Init: TWGPURenderBundleDescriptor; static;
  end;

  TWGPURenderBundleEncoderResourceTableHelper = type helper for TWGPURenderBundleEncoderResourceTable
    class function Init(Achain: TWGPUChainedStruct; AusesResourceTable: TWGPUBool): TWGPURenderBundleEncoderResourceTable; static;
    class function Init: TWGPURenderBundleEncoderResourceTable; static;
  end;

  TWGPURenderPassDepthStencilAttachmentHelper = type helper for TWGPURenderPassDepthStencilAttachment
    class function Init(AnextInChain: PWGPUChainedStruct; Aview: TWGPUTextureView; AdepthLoadOp: TWGPULoadOp; AdepthStoreOp: TWGPUStoreOp; AdepthClearValue: single; AdepthReadOnly: TWGPUBool; AstencilLoadOp: TWGPULoadOp; AstencilStoreOp: TWGPUStoreOp; AstencilClearValue: Tuint32_t; AstencilReadOnly: TWGPUBool): TWGPURenderPassDepthStencilAttachment; static;
    class function Init: TWGPURenderPassDepthStencilAttachment; static;
  end;

  TWGPURenderPassDescriptorResolveRectHelper = type helper for TWGPURenderPassDescriptorResolveRect
    class function Init(Achain: TWGPUChainedStruct; AcolorOffsetX: Tuint32_t; AcolorOffsetY: Tuint32_t; AresolveOffsetX: Tuint32_t; AresolveOffsetY: Tuint32_t; Awidth: Tuint32_t; Aheight: Tuint32_t): TWGPURenderPassDescriptorResolveRect; static;
    class function Init: TWGPURenderPassDescriptorResolveRect; static;
  end;

  TWGPURenderPassMaxDrawCountHelper = type helper for TWGPURenderPassMaxDrawCount
    class function Init(Achain: TWGPUChainedStruct; AmaxDrawCount: Tuint64_t): TWGPURenderPassMaxDrawCount; static;
    class function Init: TWGPURenderPassMaxDrawCount; static;
  end;

  TWGPURequestAdapterWebGPUBackendOptionsHelper = type helper for TWGPURequestAdapterWebGPUBackendOptions
    class function Init(Achain: TWGPUChainedStruct): TWGPURequestAdapterWebGPUBackendOptions; static;
    class function Init: TWGPURequestAdapterWebGPUBackendOptions; static;
  end;

  TWGPURequestAdapterWebXROptionsHelper = type helper for TWGPURequestAdapterWebXROptions
    class function Init(Achain: TWGPUChainedStruct; AxrCompatible: TWGPUBool): TWGPURequestAdapterWebXROptions; static;
    class function Init: TWGPURequestAdapterWebXROptions; static;
  end;

  TWGPUResourceTableDescriptorHelper = type helper for TWGPUResourceTableDescriptor
    class function Init(AnextInChain: PWGPUChainedStruct; Alabel: TWGPUStringView; Asize: Tuint32_t): TWGPUResourceTableDescriptor; static;
    class function Init: TWGPUResourceTableDescriptor; static;
  end;

  TWGPUSamplerBindingLayoutHelper = type helper for TWGPUSamplerBindingLayout
    class function Init(AnextInChain: PWGPUChainedStruct; Atype: TWGPUSamplerBindingType): TWGPUSamplerBindingLayout; static;
    class function Init: TWGPUSamplerBindingLayout; static;
  end;

  TWGPUShaderModuleCompilationOptionsHelper = type helper for TWGPUShaderModuleCompilationOptions
    class function Init(Achain: TWGPUChainedStruct; AstrictMath: TWGPUBool): TWGPUShaderModuleCompilationOptions; static;
    class function Init: TWGPUShaderModuleCompilationOptions; static;
  end;

  TWGPUShaderSourceSPIRVHelper = type helper for TWGPUShaderSourceSPIRV
    class function Init(Achain: TWGPUChainedStruct; AcodeSize: Tuint32_t; Acode: Puint32_t): TWGPUShaderSourceSPIRV; static;
    class function Init: TWGPUShaderSourceSPIRV; static;
  end;

  TWGPUShaderSourceWGSLHelper = type helper for TWGPUShaderSourceWGSL
    class function Init(Achain: TWGPUChainedStruct; Acode: TWGPUStringView): TWGPUShaderSourceWGSL; static;
    class function Init: TWGPUShaderSourceWGSL; static;
  end;

  TWGPUSharedBufferMemoryBeginAccessDescriptorHelper = type helper for TWGPUSharedBufferMemoryBeginAccessDescriptor
    class function Init(AnextInChain: PWGPUChainedStruct; Ainitialized: TWGPUBool; AfenceCount: Tsize_t; Afences: PWGPUSharedFence; AsignaledValueCount: Tsize_t; AsignaledValues: Puint64_t): TWGPUSharedBufferMemoryBeginAccessDescriptor; static;
    class function Init: TWGPUSharedBufferMemoryBeginAccessDescriptor; static;
  end;

  TWGPUSharedBufferMemoryEndAccessStateHelper = type helper for TWGPUSharedBufferMemoryEndAccessState
    class function Init(AnextInChain: PWGPUChainedStruct; Ainitialized: TWGPUBool; AfenceCount: Tsize_t; Afences: PWGPUSharedFence; AsignaledValueCount: Tsize_t; AsignaledValues: Puint64_t): TWGPUSharedBufferMemoryEndAccessState; static;
    class function Init: TWGPUSharedBufferMemoryEndAccessState; static;
  end;

  TWGPUSharedBufferMemoryFromWindowsHandleDescriptorHelper = type helper for TWGPUSharedBufferMemoryFromWindowsHandleDescriptor
    class function Init(Achain: TWGPUChainedStruct; Ahandle: pointer; Asize: Tuint64_t): TWGPUSharedBufferMemoryFromWindowsHandleDescriptor; static;
    class function Init: TWGPUSharedBufferMemoryFromWindowsHandleDescriptor; static;
  end;

  TWGPUSharedBufferMemoryHostPointerDescriptorHelper = type helper for TWGPUSharedBufferMemoryHostPointerDescriptor
    class function Init(Achain: TWGPUChainedStruct; Apointer: pointer; Asize: Tuint64_t; AdisposeCallbackInfo: TWGPUDisposeCallbackInfo): TWGPUSharedBufferMemoryHostPointerDescriptor; static;
    class function Init: TWGPUSharedBufferMemoryHostPointerDescriptor; static;
  end;

  TWGPUSharedBufferMemoryPropertiesHelper = type helper for TWGPUSharedBufferMemoryProperties
    class function Init(AnextInChain: PWGPUChainedStruct; Ausage: TWGPUBufferUsage; Asize: Tuint64_t): TWGPUSharedBufferMemoryProperties; static;
    class function Init: TWGPUSharedBufferMemoryProperties; static;
  end;

  TWGPUSharedFenceDXGISharedHandleDescriptorHelper = type helper for TWGPUSharedFenceDXGISharedHandleDescriptor
    class function Init(Achain: TWGPUChainedStruct; Ahandle: pointer): TWGPUSharedFenceDXGISharedHandleDescriptor; static;
    class function Init: TWGPUSharedFenceDXGISharedHandleDescriptor; static;
  end;

  TWGPUSharedFenceDXGISharedHandleExportInfoHelper = type helper for TWGPUSharedFenceDXGISharedHandleExportInfo
    class function Init(Achain: TWGPUChainedStruct; Ahandle: pointer): TWGPUSharedFenceDXGISharedHandleExportInfo; static;
    class function Init: TWGPUSharedFenceDXGISharedHandleExportInfo; static;
  end;

  TWGPUSharedFenceEGLSyncDescriptorHelper = type helper for TWGPUSharedFenceEGLSyncDescriptor
    class function Init(Achain: TWGPUChainedStruct; Async: pointer): TWGPUSharedFenceEGLSyncDescriptor; static;
    class function Init: TWGPUSharedFenceEGLSyncDescriptor; static;
  end;

  TWGPUSharedFenceEGLSyncExportInfoHelper = type helper for TWGPUSharedFenceEGLSyncExportInfo
    class function Init(Achain: TWGPUChainedStruct; Async: pointer): TWGPUSharedFenceEGLSyncExportInfo; static;
    class function Init: TWGPUSharedFenceEGLSyncExportInfo; static;
  end;

  TWGPUSharedFenceMTLSharedEventDescriptorHelper = type helper for TWGPUSharedFenceMTLSharedEventDescriptor
    class function Init(Achain: TWGPUChainedStruct; AsharedEvent: pointer): TWGPUSharedFenceMTLSharedEventDescriptor; static;
    class function Init: TWGPUSharedFenceMTLSharedEventDescriptor; static;
  end;

  TWGPUSharedFenceMTLSharedEventExportInfoHelper = type helper for TWGPUSharedFenceMTLSharedEventExportInfo
    class function Init(Achain: TWGPUChainedStruct; AsharedEvent: pointer): TWGPUSharedFenceMTLSharedEventExportInfo; static;
    class function Init: TWGPUSharedFenceMTLSharedEventExportInfo; static;
  end;

  TWGPUSharedFenceSyncFDDescriptorHelper = type helper for TWGPUSharedFenceSyncFDDescriptor
    class function Init(Achain: TWGPUChainedStruct; Ahandle: longint): TWGPUSharedFenceSyncFDDescriptor; static;
    class function Init: TWGPUSharedFenceSyncFDDescriptor; static;
  end;

  TWGPUSharedFenceSyncFDExportInfoHelper = type helper for TWGPUSharedFenceSyncFDExportInfo
    class function Init(Achain: TWGPUChainedStruct; Ahandle: longint): TWGPUSharedFenceSyncFDExportInfo; static;
    class function Init: TWGPUSharedFenceSyncFDExportInfo; static;
  end;

  TWGPUSharedFenceVkSemaphoreOpaqueFDDescriptorHelper = type helper for TWGPUSharedFenceVkSemaphoreOpaqueFDDescriptor
    class function Init(Achain: TWGPUChainedStruct; Ahandle: longint): TWGPUSharedFenceVkSemaphoreOpaqueFDDescriptor; static;
    class function Init: TWGPUSharedFenceVkSemaphoreOpaqueFDDescriptor; static;
  end;

  TWGPUSharedFenceVkSemaphoreOpaqueFDExportInfoHelper = type helper for TWGPUSharedFenceVkSemaphoreOpaqueFDExportInfo
    class function Init(Achain: TWGPUChainedStruct; Ahandle: longint): TWGPUSharedFenceVkSemaphoreOpaqueFDExportInfo; static;
    class function Init: TWGPUSharedFenceVkSemaphoreOpaqueFDExportInfo; static;
  end;

  TWGPUSharedFenceVkSemaphoreZirconHandleDescriptorHelper = type helper for TWGPUSharedFenceVkSemaphoreZirconHandleDescriptor
    class function Init(Achain: TWGPUChainedStruct; Ahandle: Tuint32_t): TWGPUSharedFenceVkSemaphoreZirconHandleDescriptor; static;
    class function Init: TWGPUSharedFenceVkSemaphoreZirconHandleDescriptor; static;
  end;

  TWGPUSharedFenceVkSemaphoreZirconHandleExportInfoHelper = type helper for TWGPUSharedFenceVkSemaphoreZirconHandleExportInfo
    class function Init(Achain: TWGPUChainedStruct; Ahandle: Tuint32_t): TWGPUSharedFenceVkSemaphoreZirconHandleExportInfo; static;
    class function Init: TWGPUSharedFenceVkSemaphoreZirconHandleExportInfo; static;
  end;

  TWGPUSharedTextureMemoryAHardwareBufferDescriptorHelper = type helper for TWGPUSharedTextureMemoryAHardwareBufferDescriptor
    class function Init(Achain: TWGPUChainedStruct; Ahandle: pointer): TWGPUSharedTextureMemoryAHardwareBufferDescriptor; static;
    class function Init: TWGPUSharedTextureMemoryAHardwareBufferDescriptor; static;
  end;

  TWGPUSharedTextureMemoryD3D11BeginStateHelper = type helper for TWGPUSharedTextureMemoryD3D11BeginState
    class function Init(Achain: TWGPUChainedStruct; ArequiresEndAccessFence: TWGPUBool): TWGPUSharedTextureMemoryD3D11BeginState; static;
    class function Init: TWGPUSharedTextureMemoryD3D11BeginState; static;
  end;

  TWGPUSharedTextureMemoryD3DSwapchainBeginStateHelper = type helper for TWGPUSharedTextureMemoryD3DSwapchainBeginState
    class function Init(Achain: TWGPUChainedStruct; AisSwapchain: TWGPUBool): TWGPUSharedTextureMemoryD3DSwapchainBeginState; static;
    class function Init: TWGPUSharedTextureMemoryD3DSwapchainBeginState; static;
  end;

  TWGPUSharedTextureMemoryDmaBufPlaneHelper = type helper for TWGPUSharedTextureMemoryDmaBufPlane
    class function Init(Afd: longint; Aoffset: Tuint64_t; Astride: Tuint32_t): TWGPUSharedTextureMemoryDmaBufPlane; static;
    class function Init: TWGPUSharedTextureMemoryDmaBufPlane; static;
  end;

  TWGPUSharedTextureMemoryDXGISharedHandleDescriptorHelper = type helper for TWGPUSharedTextureMemoryDXGISharedHandleDescriptor
    class function Init(Achain: TWGPUChainedStruct; Ahandle: pointer; AuseKeyedMutex: TWGPUBool): TWGPUSharedTextureMemoryDXGISharedHandleDescriptor; static;
    class function Init: TWGPUSharedTextureMemoryDXGISharedHandleDescriptor; static;
  end;

  TWGPUSharedTextureMemoryEGLImageDescriptorHelper = type helper for TWGPUSharedTextureMemoryEGLImageDescriptor
    class function Init(Achain: TWGPUChainedStruct; Aimage: pointer): TWGPUSharedTextureMemoryEGLImageDescriptor; static;
    class function Init: TWGPUSharedTextureMemoryEGLImageDescriptor; static;
  end;

  TWGPUSharedTextureMemoryIOSurfaceDescriptorHelper = type helper for TWGPUSharedTextureMemoryIOSurfaceDescriptor
    class function Init(Achain: TWGPUChainedStruct; AioSurface: pointer; AallowStorageBinding: TWGPUBool): TWGPUSharedTextureMemoryIOSurfaceDescriptor; static;
    class function Init: TWGPUSharedTextureMemoryIOSurfaceDescriptor; static;
  end;

  TWGPUSharedTextureMemoryOpaqueFDDescriptorHelper = type helper for TWGPUSharedTextureMemoryOpaqueFDDescriptor
    class function Init(Achain: TWGPUChainedStruct; AvkImageCreateInfo: pointer; AmemoryFD: longint; AmemoryTypeIndex: Tuint32_t; AallocationSize: Tuint64_t; AdedicatedAllocation: TWGPUBool): TWGPUSharedTextureMemoryOpaqueFDDescriptor; static;
    class function Init: TWGPUSharedTextureMemoryOpaqueFDDescriptor; static;
  end;

  TWGPUSharedTextureMemoryVkDedicatedAllocationDescriptorHelper = type helper for TWGPUSharedTextureMemoryVkDedicatedAllocationDescriptor
    class function Init(Achain: TWGPUChainedStruct; AdedicatedAllocation: TWGPUBool): TWGPUSharedTextureMemoryVkDedicatedAllocationDescriptor; static;
    class function Init: TWGPUSharedTextureMemoryVkDedicatedAllocationDescriptor; static;
  end;

  TWGPUSharedTextureMemoryVkImageLayoutBeginStateHelper = type helper for TWGPUSharedTextureMemoryVkImageLayoutBeginState
    class function Init(Achain: TWGPUChainedStruct; AoldLayout: Tint32_t; AnewLayout: Tint32_t): TWGPUSharedTextureMemoryVkImageLayoutBeginState; static;
    class function Init: TWGPUSharedTextureMemoryVkImageLayoutBeginState; static;
  end;

  TWGPUSharedTextureMemoryVkImageLayoutEndStateHelper = type helper for TWGPUSharedTextureMemoryVkImageLayoutEndState
    class function Init(Achain: TWGPUChainedStruct; AoldLayout: Tint32_t; AnewLayout: Tint32_t): TWGPUSharedTextureMemoryVkImageLayoutEndState; static;
    class function Init: TWGPUSharedTextureMemoryVkImageLayoutEndState; static;
  end;

  TWGPUSharedTextureMemoryZirconHandleDescriptorHelper = type helper for TWGPUSharedTextureMemoryZirconHandleDescriptor
    class function Init(Achain: TWGPUChainedStruct; AmemoryFD: Tuint32_t; AallocationSize: Tuint64_t): TWGPUSharedTextureMemoryZirconHandleDescriptor; static;
    class function Init: TWGPUSharedTextureMemoryZirconHandleDescriptor; static;
  end;

  TWGPUStaticSamplerBindingLayoutHelper = type helper for TWGPUStaticSamplerBindingLayout
    class function Init(Achain: TWGPUChainedStruct; Asampler: TWGPUSampler; AsampledTextureBinding: Tuint32_t): TWGPUStaticSamplerBindingLayout; static;
    class function Init: TWGPUStaticSamplerBindingLayout; static;
  end;

  TWGPUStencilFaceStateHelper = type helper for TWGPUStencilFaceState
    class function Init(Acompare: TWGPUCompareFunction; AfailOp: TWGPUStencilOperation; AdepthFailOp: TWGPUStencilOperation; ApassOp: TWGPUStencilOperation): TWGPUStencilFaceState; static;
    class function Init: TWGPUStencilFaceState; static;
  end;

  TWGPUStorageTextureBindingLayoutHelper = type helper for TWGPUStorageTextureBindingLayout
    class function Init(AnextInChain: PWGPUChainedStruct; Aaccess: TWGPUStorageTextureAccess; Aformat: TWGPUTextureFormat; AviewDimension: TWGPUTextureViewDimension): TWGPUStorageTextureBindingLayout; static;
    class function Init: TWGPUStorageTextureBindingLayout; static;
  end;

  TWGPUSubgroupMatrixConfigHelper = type helper for TWGPUSubgroupMatrixConfig
    class function Init(AcomponentType: TWGPUSubgroupMatrixComponentType; AresultComponentType: TWGPUSubgroupMatrixComponentType; AM: Tuint32_t; AN: Tuint32_t; AK: Tuint32_t; AminSubgroupSize: Tuint32_t; AmaxSubgroupSize: Tuint32_t): TWGPUSubgroupMatrixConfig; static;
    class function Init: TWGPUSubgroupMatrixConfig; static;
  end;

  TWGPUSupportedFeaturesHelper = type helper for TWGPUSupportedFeatures
    class function Init(AfeatureCount: Tsize_t; Afeatures: PWGPUFeatureName): TWGPUSupportedFeatures; static;
    class function Init: TWGPUSupportedFeatures; static;
  end;

  TWGPUSupportedInstanceFeaturesHelper = type helper for TWGPUSupportedInstanceFeatures
    class function Init(AfeatureCount: Tsize_t; Afeatures: PWGPUInstanceFeatureName): TWGPUSupportedInstanceFeatures; static;
    class function Init: TWGPUSupportedInstanceFeatures; static;
  end;

  TWGPUSupportedWGSLLanguageFeaturesHelper = type helper for TWGPUSupportedWGSLLanguageFeatures
    class function Init(AfeatureCount: Tsize_t; Afeatures: PWGPUWGSLLanguageFeatureName): TWGPUSupportedWGSLLanguageFeatures; static;
    class function Init: TWGPUSupportedWGSLLanguageFeatures; static;
  end;

  TWGPUSurfaceCapabilitiesHelper = type helper for TWGPUSurfaceCapabilities
    class function Init(AnextInChain: PWGPUChainedStruct; Ausages: TWGPUTextureUsage; AformatCount: Tsize_t; Aformats: PWGPUTextureFormat; ApresentModeCount: Tsize_t; ApresentModes: PWGPUPresentMode; AalphaModeCount: Tsize_t; AalphaModes: PWGPUCompositeAlphaMode): TWGPUSurfaceCapabilities; static;
    class function Init: TWGPUSurfaceCapabilities; static;
  end;

  TWGPUSurfaceColorManagementHelper = type helper for TWGPUSurfaceColorManagement
    class function Init(Achain: TWGPUChainedStruct; AcolorSpace: TWGPUPredefinedColorSpace; AtoneMappingMode: TWGPUToneMappingMode): TWGPUSurfaceColorManagement; static;
    class function Init: TWGPUSurfaceColorManagement; static;
  end;

  TWGPUSurfaceConfigurationHelper = type helper for TWGPUSurfaceConfiguration
    class function Init(AnextInChain: PWGPUChainedStruct; Adevice: TWGPUDevice; Aformat: TWGPUTextureFormat; Ausage: TWGPUTextureUsage; Awidth: Tuint32_t; Aheight: Tuint32_t; AviewFormatCount: Tsize_t; AviewFormats: PWGPUTextureFormat; AalphaMode: TWGPUCompositeAlphaMode; ApresentMode: TWGPUPresentMode): TWGPUSurfaceConfiguration; static;
    class function Init: TWGPUSurfaceConfiguration; static;
  end;

  TWGPUSurfaceDescriptorFromWindowsCoreWindowHelper = type helper for TWGPUSurfaceDescriptorFromWindowsCoreWindow
    class function Init(Achain: TWGPUChainedStruct; AcoreWindow: pointer): TWGPUSurfaceDescriptorFromWindowsCoreWindow; static;
    class function Init: TWGPUSurfaceDescriptorFromWindowsCoreWindow; static;
  end;

  TWGPUSurfaceDescriptorFromWindowsUWPSwapChainPanelHelper = type helper for TWGPUSurfaceDescriptorFromWindowsUWPSwapChainPanel
    class function Init(Achain: TWGPUChainedStruct; AswapChainPanel: pointer): TWGPUSurfaceDescriptorFromWindowsUWPSwapChainPanel; static;
    class function Init: TWGPUSurfaceDescriptorFromWindowsUWPSwapChainPanel; static;
  end;

  TWGPUSurfaceDescriptorFromWindowsWinUISwapChainPanelHelper = type helper for TWGPUSurfaceDescriptorFromWindowsWinUISwapChainPanel
    class function Init(Achain: TWGPUChainedStruct; AswapChainPanel: pointer): TWGPUSurfaceDescriptorFromWindowsWinUISwapChainPanel; static;
    class function Init: TWGPUSurfaceDescriptorFromWindowsWinUISwapChainPanel; static;
  end;

  TWGPUSurfaceSourceAndroidNativeWindowHelper = type helper for TWGPUSurfaceSourceAndroidNativeWindow
    class function Init(Achain: TWGPUChainedStruct; Awindow: pointer): TWGPUSurfaceSourceAndroidNativeWindow; static;
    class function Init: TWGPUSurfaceSourceAndroidNativeWindow; static;
  end;

  TWGPUSurfaceSourceMetalLayerHelper = type helper for TWGPUSurfaceSourceMetalLayer
    class function Init(Achain: TWGPUChainedStruct; Alayer: pointer): TWGPUSurfaceSourceMetalLayer; static;
    class function Init: TWGPUSurfaceSourceMetalLayer; static;
  end;

  TWGPUSurfaceSourceWaylandSurfaceHelper = type helper for TWGPUSurfaceSourceWaylandSurface
    class function Init(Achain: TWGPUChainedStruct; Adisplay: pointer; Asurface: pointer): TWGPUSurfaceSourceWaylandSurface; static;
    class function Init: TWGPUSurfaceSourceWaylandSurface; static;
  end;

  TWGPUSurfaceSourceWindowsHWNDHelper = type helper for TWGPUSurfaceSourceWindowsHWND
    class function Init(Achain: TWGPUChainedStruct; Ahinstance: pointer; Ahwnd: pointer): TWGPUSurfaceSourceWindowsHWND; static;
    class function Init: TWGPUSurfaceSourceWindowsHWND; static;
  end;

  TWGPUSurfaceSourceXCBWindowHelper = type helper for TWGPUSurfaceSourceXCBWindow
    class function Init(Achain: TWGPUChainedStruct; Aconnection: pointer; Awindow: Tuint32_t): TWGPUSurfaceSourceXCBWindow; static;
    class function Init: TWGPUSurfaceSourceXCBWindow; static;
  end;

  TWGPUSurfaceSourceXlibWindowHelper = type helper for TWGPUSurfaceSourceXlibWindow
    class function Init(Achain: TWGPUChainedStruct; Adisplay: pointer; Awindow: Tuint64_t): TWGPUSurfaceSourceXlibWindow; static;
    class function Init: TWGPUSurfaceSourceXlibWindow; static;
  end;

  TWGPUSurfaceTextureHelper = type helper for TWGPUSurfaceTexture
    class function Init(AnextInChain: PWGPUChainedStruct; Atexture: TWGPUTexture; Astatus: TWGPUSurfaceGetCurrentTextureStatus): TWGPUSurfaceTexture; static;
    class function Init: TWGPUSurfaceTexture; static;
  end;

  TWGPUTexelBufferBindingEntryHelper = type helper for TWGPUTexelBufferBindingEntry
    class function Init(Achain: TWGPUChainedStruct; AtexelBufferView: TWGPUTexelBufferView): TWGPUTexelBufferBindingEntry; static;
    class function Init: TWGPUTexelBufferBindingEntry; static;
  end;

  TWGPUTexelBufferBindingLayoutHelper = type helper for TWGPUTexelBufferBindingLayout
    class function Init(Achain: TWGPUChainedStruct; Aaccess: TWGPUTexelBufferAccess; Aformat: TWGPUTextureFormat): TWGPUTexelBufferBindingLayout; static;
    class function Init: TWGPUTexelBufferBindingLayout; static;
  end;

  TWGPUTexelBufferViewDescriptorHelper = type helper for TWGPUTexelBufferViewDescriptor
    class function Init(AnextInChain: PWGPUChainedStruct; Alabel: TWGPUStringView; Aformat: TWGPUTextureFormat; Aoffset: Tuint64_t; Asize: Tuint64_t): TWGPUTexelBufferViewDescriptor; static;
    class function Init: TWGPUTexelBufferViewDescriptor; static;
  end;

  TWGPUTexelCopyBufferLayoutHelper = type helper for TWGPUTexelCopyBufferLayout
    class function Init(Aoffset: Tuint64_t; AbytesPerRow: Tuint32_t; ArowsPerImage: Tuint32_t): TWGPUTexelCopyBufferLayout; static;
    class function Init: TWGPUTexelCopyBufferLayout; static;
  end;

  TWGPUTextureBindingLayoutHelper = type helper for TWGPUTextureBindingLayout
    class function Init(AnextInChain: PWGPUChainedStruct; AsampleType: TWGPUTextureSampleType; AviewDimension: TWGPUTextureViewDimension; Amultisampled: TWGPUBool): TWGPUTextureBindingLayout; static;
    class function Init: TWGPUTextureBindingLayout; static;
  end;

  TWGPUTextureBindingViewDimensionHelper = type helper for TWGPUTextureBindingViewDimension
    class function Init(Achain: TWGPUChainedStruct; AtextureBindingViewDimension: TWGPUTextureViewDimension): TWGPUTextureBindingViewDimension; static;
    class function Init: TWGPUTextureBindingViewDimension; static;
  end;

  TWGPUTextureComponentSwizzleHelper = type helper for TWGPUTextureComponentSwizzle
    class function Init(Ar: TWGPUComponentSwizzle; Ag: TWGPUComponentSwizzle; Ab: TWGPUComponentSwizzle; Aa: TWGPUComponentSwizzle): TWGPUTextureComponentSwizzle; static;
    class function Init: TWGPUTextureComponentSwizzle; static;
  end;

  TWGPUUsageBindingResourceHelper = type helper for TWGPUUsageBindingResource
    class function Init(AnextInChain: PWGPUChainedStruct; Abuffer: TWGPUBuffer; Atexture: TWGPUTexture): TWGPUUsageBindingResource; static;
    class function Init: TWGPUUsageBindingResource; static;
  end;

  TWGPUVertexAttributeHelper = type helper for TWGPUVertexAttribute
    class function Init(AnextInChain: PWGPUChainedStruct; Aformat: TWGPUVertexFormat; Aoffset: Tuint64_t; AshaderLocation: Tuint32_t): TWGPUVertexAttribute; static;
    class function Init: TWGPUVertexAttribute; static;
  end;

  TWGPUYCbCrVkDescriptorHelper = type helper for TWGPUYCbCrVkDescriptor
    class function Init(Achain: TWGPUChainedStruct; AvkFormat: Tuint32_t; AvkYCbCrModel: Tuint32_t; AvkYCbCrRange: Tuint32_t; AvkComponentSwizzleRed: Tuint32_t; AvkComponentSwizzleGreen: Tuint32_t; AvkComponentSwizzleBlue: Tuint32_t;
      AvkComponentSwizzleAlpha: Tuint32_t; AvkXChromaOffset: Tuint32_t; AvkYChromaOffset: Tuint32_t; AvkChromaFilter: TWGPUFilterMode; AforceExplicitReconstruction: TWGPUBool; AexternalFormat: Tuint64_t): TWGPUYCbCrVkDescriptor; static;
    class function Init: TWGPUYCbCrVkDescriptor; static;
  end;

  TWGPUAdapterPropertiesMemoryHeapsHelper = type helper for TWGPUAdapterPropertiesMemoryHeaps
    class function Init(Achain: TWGPUChainedStruct; AheapCount: Tsize_t; AheapInfo: PWGPUMemoryHeapInfo): TWGPUAdapterPropertiesMemoryHeaps; static;
    class function Init: TWGPUAdapterPropertiesMemoryHeaps; static;
  end;

  TWGPUAdapterPropertiesSubgroupMatrixConfigsHelper = type helper for TWGPUAdapterPropertiesSubgroupMatrixConfigs
    class function Init(Achain: TWGPUChainedStruct; AconfigCount: Tsize_t; Aconfigs: PWGPUSubgroupMatrixConfig): TWGPUAdapterPropertiesSubgroupMatrixConfigs; static;
    class function Init: TWGPUAdapterPropertiesSubgroupMatrixConfigs; static;
  end;

  TWGPUAHardwareBufferPropertiesHelper = type helper for TWGPUAHardwareBufferProperties
    class function Init(AyCbCrInfo: TWGPUYCbCrVkDescriptor): TWGPUAHardwareBufferProperties; static;
    class function Init: TWGPUAHardwareBufferProperties; static;
  end;

  TWGPUBindGroupEntryHelper = type helper for TWGPUBindGroupEntry
    class function Init(AnextInChain: PWGPUChainedStruct; Abinding: Tuint32_t; Abuffer: TWGPUBuffer; Aoffset: Tuint64_t; Asize: Tuint64_t; Asampler: TWGPUSampler; AtextureView: TWGPUTextureView): TWGPUBindGroupEntry; static;
    class function Init: TWGPUBindGroupEntry; static;
  end;

  TWGPUBindGroupLayoutEntryHelper = type helper for TWGPUBindGroupLayoutEntry
    class function Init(AnextInChain: PWGPUChainedStruct; Abinding: Tuint32_t; Avisibility: TWGPUShaderStage; AbindingArraySize: Tuint32_t; Abuffer: TWGPUBufferBindingLayout; Asampler: TWGPUSamplerBindingLayout; Atexture: TWGPUTextureBindingLayout; AstorageTexture: TWGPUStorageTextureBindingLayout): TWGPUBindGroupLayoutEntry; static;
    class function Init: TWGPUBindGroupLayoutEntry; static;
  end;

  TWGPUBlendStateHelper = type helper for TWGPUBlendState
    class function Init(Acolor: TWGPUBlendComponent; Aalpha: TWGPUBlendComponent): TWGPUBlendState; static;
    class function Init: TWGPUBlendState; static;
  end;

  TWGPUBufferDescriptorHelper = type helper for TWGPUBufferDescriptor
    class function Init(AnextInChain: PWGPUChainedStruct; Alabel: TWGPUStringView; Ausage: TWGPUBufferUsage; Asize: Tuint64_t; AmappedAtCreation: TWGPUBool): TWGPUBufferDescriptor; static;
    class function Init: TWGPUBufferDescriptor; static;
  end;

  TWGPUCommandEncoderDescriptorHelper = type helper for TWGPUCommandEncoderDescriptor
    class function Init(AnextInChain: PWGPUChainedStruct; Alabel: TWGPUStringView): TWGPUCommandEncoderDescriptor; static;
    class function Init: TWGPUCommandEncoderDescriptor; static;
  end;

  TWGPUCompilationMessageHelper = type helper for TWGPUCompilationMessage
    class function Init(AnextInChain: PWGPUChainedStruct; Amessage: TWGPUStringView; Atype: TWGPUCompilationMessageType; AlineNum: Tuint64_t; AlinePos: Tuint64_t; Aoffset: Tuint64_t; Alength: Tuint64_t): TWGPUCompilationMessage; static;
    class function Init: TWGPUCompilationMessage; static;
  end;

  TWGPUComputePassDescriptorHelper = type helper for TWGPUComputePassDescriptor
    class function Init(AnextInChain: PWGPUChainedStruct; Alabel: TWGPUStringView; AtimestampWrites: PWGPUPassTimestampWrites): TWGPUComputePassDescriptor; static;
    class function Init: TWGPUComputePassDescriptor; static;
  end;

  TWGPUComputeStateHelper = type helper for TWGPUComputeState
    class function Init(AnextInChain: PWGPUChainedStruct; Amodule: TWGPUShaderModule; AentryPoint: TWGPUStringView; AconstantCount: Tsize_t; Aconstants: PWGPUConstantEntry): TWGPUComputeState; static;
    class function Init: TWGPUComputeState; static;
  end;

  TWGPUDawnDrmFormatCapabilitiesHelper = type helper for TWGPUDawnDrmFormatCapabilities
    class function Init(Achain: TWGPUChainedStruct; ApropertiesCount: Tsize_t; Aproperties: PWGPUDawnDrmFormatProperties): TWGPUDawnDrmFormatCapabilities; static;
    class function Init: TWGPUDawnDrmFormatCapabilities; static;
  end;

  TWGPUDepthStencilStateHelper = type helper for TWGPUDepthStencilState
    class function Init(AnextInChain: PWGPUChainedStruct; Aformat: TWGPUTextureFormat; AdepthWriteEnabled: TWGPUOptionalBool; AdepthCompare: TWGPUCompareFunction; AstencilFront: TWGPUStencilFaceState; AstencilBack: TWGPUStencilFaceState;
      AstencilReadMask: Tuint32_t; AstencilWriteMask: Tuint32_t; AdepthBias: Tint32_t; AdepthBiasSlopeScale: single; AdepthBiasClamp: single): TWGPUDepthStencilState; static;
    class function Init: TWGPUDepthStencilState; static;
  end;

  TWGPUExternalTextureDescriptorHelper = type helper for TWGPUExternalTextureDescriptor
    class function Init(AnextInChain: PWGPUChainedStruct; Alabel: TWGPUStringView; Aplane0: TWGPUTextureView; Aplane1: TWGPUTextureView; AcropOrigin: TWGPUOrigin2D; AcropSize: TWGPUExtent2D; AapparentSize: TWGPUExtent2D; AdoYuvToRgbConversionOnly: TWGPUBool;
      AyuvToRgbConversionMatrix: Psingle; AsrcTransferFunctionParameters: Psingle; AdstTransferFunctionParameters: Psingle; AgamutConversionMatrix: Psingle; Amirrored: TWGPUBool; Arotation: TWGPUExternalTextureRotation): TWGPUExternalTextureDescriptor; static;
    class function Init: TWGPUExternalTextureDescriptor; static;
  end;

  TWGPUFutureWaitInfoHelper = type helper for TWGPUFutureWaitInfo
    class function Init(Afuture: TWGPUFuture; Acompleted: TWGPUBool): TWGPUFutureWaitInfo; static;
    class function Init: TWGPUFutureWaitInfo; static;
  end;

  TWGPUImageCopyExternalTextureHelper = type helper for TWGPUImageCopyExternalTexture
    class function Init(AnextInChain: PWGPUChainedStruct; AexternalTexture: TWGPUExternalTexture; Aorigin: TWGPUOrigin3D; AnaturalSize: TWGPUExtent2D): TWGPUImageCopyExternalTexture; static;
    class function Init: TWGPUImageCopyExternalTexture; static;
  end;

  TWGPUInstanceDescriptorHelper = type helper for TWGPUInstanceDescriptor
    class function Init(AnextInChain: PWGPUChainedStruct; ArequiredFeatureCount: Tsize_t; ArequiredFeatures: PWGPUInstanceFeatureName; ArequiredLimits: PWGPUInstanceLimits): TWGPUInstanceDescriptor; static;
    class function Init: TWGPUInstanceDescriptor; static;
  end;

  TWGPULimitsHelper = type helper for TWGPULimits
    class function Init(AnextInChain: PWGPUChainedStruct; AmaxTextureDimension1D: Tuint32_t; AmaxTextureDimension2D: Tuint32_t; AmaxTextureDimension3D: Tuint32_t; AmaxTextureArrayLayers: Tuint32_t; AmaxBindGroups: Tuint32_t; AmaxBindGroupsPlusVertexBuffers: Tuint32_t;
      AmaxBindingsPerBindGroup: Tuint32_t; AmaxDynamicUniformBuffersPerPipelineLayout: Tuint32_t; AmaxDynamicStorageBuffersPerPipelineLayout: Tuint32_t; AmaxSampledTexturesPerShaderStage: Tuint32_t; AmaxSamplersPerShaderStage: Tuint32_t;
      AmaxStorageBuffersPerShaderStage: Tuint32_t; AmaxStorageTexturesPerShaderStage: Tuint32_t; AmaxUniformBuffersPerShaderStage: Tuint32_t; AmaxUniformBufferBindingSize: Tuint64_t; AmaxStorageBufferBindingSize: Tuint64_t; AminUniformBufferOffsetAlignment: Tuint32_t;
      AminStorageBufferOffsetAlignment: Tuint32_t; AmaxVertexBuffers: Tuint32_t; AmaxBufferSize: Tuint64_t; AmaxVertexAttributes: Tuint32_t; AmaxVertexBufferArrayStride: Tuint32_t; AmaxInterStageShaderVariables: Tuint32_t; AmaxColorAttachments: Tuint32_t;
      AmaxColorAttachmentBytesPerSample: Tuint32_t; AmaxComputeWorkgroupStorageSize: Tuint32_t; AmaxComputeInvocationsPerWorkgroup: Tuint32_t; AmaxComputeWorkgroupSizeX: Tuint32_t; AmaxComputeWorkgroupSizeY: Tuint32_t; AmaxComputeWorkgroupSizeZ: Tuint32_t;
      AmaxComputeWorkgroupsPerDimension: Tuint32_t; AmaxImmediateSize: Tuint32_t): TWGPULimits; static;
    class function Init: TWGPULimits; static;
  end;

  TWGPUPipelineLayoutPixelLocalStorageHelper = type helper for TWGPUPipelineLayoutPixelLocalStorage
    class function Init(Achain: TWGPUChainedStruct; AtotalPixelLocalStorageSize: Tuint64_t; AstorageAttachmentCount: Tsize_t; AstorageAttachments: PWGPUPipelineLayoutStorageAttachment): TWGPUPipelineLayoutPixelLocalStorage; static;
    class function Init: TWGPUPipelineLayoutPixelLocalStorage; static;
  end;

  TWGPURenderBundleEncoderDescriptorHelper = type helper for TWGPURenderBundleEncoderDescriptor
    class function Init(AnextInChain: PWGPUChainedStruct; Alabel: TWGPUStringView; AcolorFormatCount: Tsize_t; AcolorFormats: PWGPUTextureFormat; AdepthStencilFormat: TWGPUTextureFormat; AsampleCount: Tuint32_t; AdepthReadOnly: TWGPUBool; AstencilReadOnly: TWGPUBool): TWGPURenderBundleEncoderDescriptor; static;
    class function Init: TWGPURenderBundleEncoderDescriptor; static;
  end;

  TWGPURenderPassColorAttachmentHelper = type helper for TWGPURenderPassColorAttachment
    class function Init(AnextInChain: PWGPUChainedStruct; Aview: TWGPUTextureView; AdepthSlice: Tuint32_t; AresolveTarget: TWGPUTextureView; AloadOp: TWGPULoadOp; AstoreOp: TWGPUStoreOp; AclearValue: TWGPUColor): TWGPURenderPassColorAttachment; static;
    class function Init: TWGPURenderPassColorAttachment; static;
  end;

  TWGPURenderPassRenderAreaRectHelper = type helper for TWGPURenderPassRenderAreaRect
    class function Init(Achain: TWGPUChainedStruct; Aorigin: TWGPUOrigin2D; Asize: TWGPUExtent2D): TWGPURenderPassRenderAreaRect; static;
    class function Init: TWGPURenderPassRenderAreaRect; static;
  end;

  TWGPURenderPassStorageAttachmentHelper = type helper for TWGPURenderPassStorageAttachment
    class function Init(AnextInChain: PWGPUChainedStruct; Aoffset: Tuint64_t; Astorage: TWGPUTextureView; AloadOp: TWGPULoadOp; AstoreOp: TWGPUStoreOp; AclearValue: TWGPUColor): TWGPURenderPassStorageAttachment; static;
    class function Init: TWGPURenderPassStorageAttachment; static;
  end;

  TWGPURequestAdapterOptionsHelper = type helper for TWGPURequestAdapterOptions
    class function Init(AnextInChain: PWGPUChainedStruct; AfeatureLevel: TWGPUFeatureLevel; ApowerPreference: TWGPUPowerPreference; AforceFallbackAdapter: TWGPUBool; AbackendType: TWGPUBackendType; AcompatibleSurface: TWGPUSurface): TWGPURequestAdapterOptions; static;
    class function Init: TWGPURequestAdapterOptions; static;
  end;

  TWGPUSamplerDescriptorHelper = type helper for TWGPUSamplerDescriptor
    class function Init(AnextInChain: PWGPUChainedStruct; Alabel: TWGPUStringView; AaddressModeU: TWGPUAddressMode; AaddressModeV: TWGPUAddressMode; AaddressModeW: TWGPUAddressMode; AmagFilter: TWGPUFilterMode; AminFilter: TWGPUFilterMode;
      AmipmapFilter: TWGPUMipmapFilterMode; AlodMinClamp: single; AlodMaxClamp: single; Acompare: TWGPUCompareFunction; AmaxAnisotropy: Tuint16_t): TWGPUSamplerDescriptor; static;
    class function Init: TWGPUSamplerDescriptor; static;
  end;

  TWGPUShaderModuleDescriptorHelper = type helper for TWGPUShaderModuleDescriptor
    class function Init(AnextInChain: PWGPUChainedStruct; Alabel: TWGPUStringView): TWGPUShaderModuleDescriptor; static;
    class function Init: TWGPUShaderModuleDescriptor; static;
  end;

  TWGPUSharedBufferMemoryDescriptorHelper = type helper for TWGPUSharedBufferMemoryDescriptor
    class function Init(AnextInChain: PWGPUChainedStruct; Alabel: TWGPUStringView): TWGPUSharedBufferMemoryDescriptor; static;
    class function Init: TWGPUSharedBufferMemoryDescriptor; static;
  end;

  TWGPUSharedFenceDescriptorHelper = type helper for TWGPUSharedFenceDescriptor
    class function Init(AnextInChain: PWGPUChainedStruct; Alabel: TWGPUStringView): TWGPUSharedFenceDescriptor; static;
    class function Init: TWGPUSharedFenceDescriptor; static;
  end;

  TWGPUSharedFenceExportInfoHelper = type helper for TWGPUSharedFenceExportInfo
    class function Init(AnextInChain: PWGPUChainedStruct; Atype: TWGPUSharedFenceType): TWGPUSharedFenceExportInfo; static;
    class function Init: TWGPUSharedFenceExportInfo; static;
  end;

  TWGPUSharedTextureMemoryAHardwareBufferPropertiesHelper = type helper for TWGPUSharedTextureMemoryAHardwareBufferProperties
    class function Init(Achain: TWGPUChainedStruct; AyCbCrInfo: TWGPUYCbCrVkDescriptor): TWGPUSharedTextureMemoryAHardwareBufferProperties; static;
    class function Init: TWGPUSharedTextureMemoryAHardwareBufferProperties; static;
  end;

  TWGPUSharedTextureMemoryBeginAccessDescriptorHelper = type helper for TWGPUSharedTextureMemoryBeginAccessDescriptor
    class function Init(AnextInChain: PWGPUChainedStruct; AconcurrentRead: TWGPUBool; Ainitialized: TWGPUBool; AfenceCount: Tsize_t; Afences: PWGPUSharedFence; AsignaledValueCount: Tsize_t; AsignaledValues: Puint64_t): TWGPUSharedTextureMemoryBeginAccessDescriptor; static;
    class function Init: TWGPUSharedTextureMemoryBeginAccessDescriptor; static;
  end;

  TWGPUSharedTextureMemoryDmaBufDescriptorHelper = type helper for TWGPUSharedTextureMemoryDmaBufDescriptor
    class function Init(Achain: TWGPUChainedStruct; Asize: TWGPUExtent3D; AdrmFormat: Tuint32_t; AdrmModifier: Tuint64_t; AplaneCount: Tsize_t; Aplanes: PWGPUSharedTextureMemoryDmaBufPlane): TWGPUSharedTextureMemoryDmaBufDescriptor; static;
    class function Init: TWGPUSharedTextureMemoryDmaBufDescriptor; static;
  end;

  TWGPUSharedTextureMemoryMetalEndAccessStateHelper = type helper for TWGPUSharedTextureMemoryMetalEndAccessState
    class function Init(Achain: TWGPUChainedStruct; AcommandsScheduledFuture: TWGPUFuture): TWGPUSharedTextureMemoryMetalEndAccessState; static;
    class function Init: TWGPUSharedTextureMemoryMetalEndAccessState; static;
  end;

  TWGPUSurfaceDescriptorHelper = type helper for TWGPUSurfaceDescriptor
    class function Init(AnextInChain: PWGPUChainedStruct; Alabel: TWGPUStringView): TWGPUSurfaceDescriptor; static;
    class function Init: TWGPUSurfaceDescriptor; static;
  end;

  TWGPUTexelCopyBufferInfoHelper = type helper for TWGPUTexelCopyBufferInfo
    class function Init(Alayout: TWGPUTexelCopyBufferLayout; Abuffer: TWGPUBuffer): TWGPUTexelCopyBufferInfo; static;
    class function Init: TWGPUTexelCopyBufferInfo; static;
  end;

  TWGPUTexelCopyTextureInfoHelper = type helper for TWGPUTexelCopyTextureInfo
    class function Init(Atexture: TWGPUTexture; AmipLevel: Tuint32_t; Aorigin: TWGPUOrigin3D; Aaspect: TWGPUTextureAspect): TWGPUTexelCopyTextureInfo; static;
    class function Init: TWGPUTexelCopyTextureInfo; static;
  end;

  TWGPUTextureComponentSwizzleDescriptorHelper = type helper for TWGPUTextureComponentSwizzleDescriptor
    class function Init(Achain: TWGPUChainedStruct; Aswizzle: TWGPUTextureComponentSwizzle): TWGPUTextureComponentSwizzleDescriptor; static;
    class function Init: TWGPUTextureComponentSwizzleDescriptor; static;
  end;

  TWGPUTextureDescriptorHelper = type helper for TWGPUTextureDescriptor
    class function Init(AnextInChain: PWGPUChainedStruct; Alabel: TWGPUStringView; Ausage: TWGPUTextureUsage; Adimension: TWGPUTextureDimension; Asize: TWGPUExtent3D; Aformat: TWGPUTextureFormat; AmipLevelCount: Tuint32_t; AsampleCount: Tuint32_t; AviewFormatCount: Tsize_t; AviewFormats: PWGPUTextureFormat): TWGPUTextureDescriptor; static;
    class function Init: TWGPUTextureDescriptor; static;
  end;

  TWGPUVertexBufferLayoutHelper = type helper for TWGPUVertexBufferLayout
    class function Init(AnextInChain: PWGPUChainedStruct; AstepMode: TWGPUVertexStepMode; AarrayStride: Tuint64_t; AattributeCount: Tsize_t; Aattributes: PWGPUVertexAttribute): TWGPUVertexBufferLayout; static;
    class function Init: TWGPUVertexBufferLayout; static;
  end;

  TWGPUAdapterInfoHelper = type helper for TWGPUAdapterInfo
    class function Init(AnextInChain: PWGPUChainedStruct; Avendor: TWGPUStringView; Aarchitecture: TWGPUStringView; Adevice: TWGPUStringView; Adescription: TWGPUStringView; AbackendType: TWGPUBackendType; AadapterType: TWGPUAdapterType;
      AvendorID: Tuint32_t; AdeviceID: Tuint32_t; AsubgroupMinSize: Tuint32_t; AsubgroupMaxSize: Tuint32_t): TWGPUAdapterInfo; static;
    class function Init: TWGPUAdapterInfo; static;
  end;

  TWGPUBindGroupDescriptorHelper = type helper for TWGPUBindGroupDescriptor
    class function Init(AnextInChain: PWGPUChainedStruct; Alabel: TWGPUStringView; Alayout: TWGPUBindGroupLayout; AentryCount: Tsize_t; Aentries: PWGPUBindGroupEntry): TWGPUBindGroupDescriptor; static;
    class function Init: TWGPUBindGroupDescriptor; static;
  end;

  TWGPUBindGroupLayoutDescriptorHelper = type helper for TWGPUBindGroupLayoutDescriptor
    class function Init(AnextInChain: PWGPUChainedStruct; Alabel: TWGPUStringView; AentryCount: Tsize_t; Aentries: PWGPUBindGroupLayoutEntry): TWGPUBindGroupLayoutDescriptor; static;
    class function Init: TWGPUBindGroupLayoutDescriptor; static;
  end;

  TWGPUColorTargetStateHelper = type helper for TWGPUColorTargetState
    class function Init(AnextInChain: PWGPUChainedStruct; Aformat: TWGPUTextureFormat; Ablend: PWGPUBlendState; AwriteMask: TWGPUColorWriteMask): TWGPUColorTargetState; static;
    class function Init: TWGPUColorTargetState; static;
  end;

  TWGPUCompilationInfoHelper = type helper for TWGPUCompilationInfo
    class function Init(AnextInChain: PWGPUChainedStruct; AmessageCount: Tsize_t; Amessages: PWGPUCompilationMessage): TWGPUCompilationInfo; static;
    class function Init: TWGPUCompilationInfo; static;
  end;

  TWGPUComputePipelineDescriptorHelper = type helper for TWGPUComputePipelineDescriptor
    class function Init(AnextInChain: PWGPUChainedStruct; Alabel: TWGPUStringView; Alayout: TWGPUPipelineLayout; Acompute: TWGPUComputeState): TWGPUComputePipelineDescriptor; static;
    class function Init: TWGPUComputePipelineDescriptor; static;
  end;

  TWGPUDawnFormatCapabilitiesHelper = type helper for TWGPUDawnFormatCapabilities
    class function Init(AnextInChain: PWGPUChainedStruct): TWGPUDawnFormatCapabilities; static;
    class function Init: TWGPUDawnFormatCapabilities; static;
  end;

  TWGPUDeviceDescriptorHelper = type helper for TWGPUDeviceDescriptor
    class function Init(AnextInChain: PWGPUChainedStruct; Alabel: TWGPUStringView; ArequiredFeatureCount: Tsize_t; ArequiredFeatures: PWGPUFeatureName; ArequiredLimits: PWGPULimits; AdefaultQueue: TWGPUQueueDescriptor; AdeviceLostCallbackInfo: TWGPUDeviceLostCallbackInfo;
      AuncapturedErrorCallbackInfo: TWGPUUncapturedErrorCallbackInfo): TWGPUDeviceDescriptor; static;
    class function Init: TWGPUDeviceDescriptor; static;
  end;

  TWGPUPipelineLayoutDescriptorHelper = type helper for TWGPUPipelineLayoutDescriptor
    class function Init(AnextInChain: PWGPUChainedStruct; Alabel: TWGPUStringView; AbindGroupLayoutCount: Tsize_t; AbindGroupLayouts: PWGPUBindGroupLayout; AimmediateSize: Tuint32_t): TWGPUPipelineLayoutDescriptor; static;
    class function Init: TWGPUPipelineLayoutDescriptor; static;
  end;

  TWGPURenderPassPixelLocalStorageHelper = type helper for TWGPURenderPassPixelLocalStorage
    class function Init(Achain: TWGPUChainedStruct; AtotalPixelLocalStorageSize: Tuint64_t; AstorageAttachmentCount: Tsize_t; AstorageAttachments: PWGPURenderPassStorageAttachment): TWGPURenderPassPixelLocalStorage; static;
    class function Init: TWGPURenderPassPixelLocalStorage; static;
  end;

  TWGPUSharedTextureMemoryDescriptorHelper = type helper for TWGPUSharedTextureMemoryDescriptor
    class function Init(AnextInChain: PWGPUChainedStruct; Alabel: TWGPUStringView): TWGPUSharedTextureMemoryDescriptor; static;
    class function Init: TWGPUSharedTextureMemoryDescriptor; static;
  end;

  TWGPUSharedTextureMemoryEndAccessStateHelper = type helper for TWGPUSharedTextureMemoryEndAccessState
    class function Init(AnextInChain: PWGPUChainedStruct; Ainitialized: TWGPUBool; AfenceCount: Tsize_t; Afences: PWGPUSharedFence; AsignaledValueCount: Tsize_t; AsignaledValues: Puint64_t): TWGPUSharedTextureMemoryEndAccessState; static;
    class function Init: TWGPUSharedTextureMemoryEndAccessState; static;
  end;

  TWGPUSharedTextureMemoryPropertiesHelper = type helper for TWGPUSharedTextureMemoryProperties
    class function Init(AnextInChain: PWGPUChainedStruct; Ausage: TWGPUTextureUsage; Asize: TWGPUExtent3D; Aformat: TWGPUTextureFormat): TWGPUSharedTextureMemoryProperties; static;
    class function Init: TWGPUSharedTextureMemoryProperties; static;
  end;

  TWGPUTextureViewDescriptorHelper = type helper for TWGPUTextureViewDescriptor
    class function Init(AnextInChain: PWGPUChainedStruct; Alabel: TWGPUStringView; Aformat: TWGPUTextureFormat; Adimension: TWGPUTextureViewDimension; AbaseMipLevel: Tuint32_t; AmipLevelCount: Tuint32_t; AbaseArrayLayer: Tuint32_t; AarrayLayerCount: Tuint32_t; Aaspect: TWGPUTextureAspect; Ausage: TWGPUTextureUsage): TWGPUTextureViewDescriptor; static;
    class function Init: TWGPUTextureViewDescriptor; static;
  end;

  TWGPUVertexStateHelper = type helper for TWGPUVertexState
    class function Init(AnextInChain: PWGPUChainedStruct; Amodule: TWGPUShaderModule; AentryPoint: TWGPUStringView; AconstantCount: Tsize_t; Aconstants: PWGPUConstantEntry; AbufferCount: Tsize_t; Abuffers: PWGPUVertexBufferLayout): TWGPUVertexState; static;
    class function Init: TWGPUVertexState; static;
  end;

  TWGPUFragmentStateHelper = type helper for TWGPUFragmentState
    class function Init(AnextInChain: PWGPUChainedStruct; Amodule: TWGPUShaderModule; AentryPoint: TWGPUStringView; AconstantCount: Tsize_t; Aconstants: PWGPUConstantEntry; AtargetCount: Tsize_t; Atargets: PWGPUColorTargetState): TWGPUFragmentState; static;
    class function Init: TWGPUFragmentState; static;
  end;

  TWGPURenderPassDescriptorHelper = type helper for TWGPURenderPassDescriptor
    class function Init(AnextInChain: PWGPUChainedStruct; Alabel: TWGPUStringView; AcolorAttachmentCount: Tsize_t; AcolorAttachments: PWGPURenderPassColorAttachment; AdepthStencilAttachment: PWGPURenderPassDepthStencilAttachment; AocclusionQuerySet: TWGPUQuerySet; AtimestampWrites: PWGPUPassTimestampWrites): TWGPURenderPassDescriptor; static;
    class function Init: TWGPURenderPassDescriptor; static;
  end;

  TWGPURenderPipelineDescriptorHelper = type helper for TWGPURenderPipelineDescriptor
    class function Init(AnextInChain: PWGPUChainedStruct; Alabel: TWGPUStringView; Alayout: TWGPUPipelineLayout; Avertex: TWGPUVertexState; Aprimitive: TWGPUPrimitiveState; AdepthStencil: PWGPUDepthStencilState; Amultisample: TWGPUMultisampleState; Afragment: PWGPUFragmentState): TWGPURenderPipelineDescriptor; static;
    class function Init: TWGPURenderPipelineDescriptor; static;
  end;

implementation

class function TWGPUStringViewHelper.Init(Adata: Pchar; Alength: Tsize_t): TWGPUStringView;
begin
  Result.data := Adata;
  Result.length := Alength;
end;

class function TWGPUStringViewHelper.Init: TWGPUStringView;
begin
  Result.data := nil;
  Result.length := 0;
end;

class function TWGPUChainedStructHelper.Init(Anext: PWGPUChainedStruct; AsType: TWGPUSType): TWGPUChainedStruct;
begin
  Result.next := Anext;
  Result.sType := AsType;
end;

class function TWGPUChainedStructHelper.Init: TWGPUChainedStruct;
begin
  Result := Default(TWGPUChainedStruct);
end;

class function TWGPUBufferMapCallbackInfoHelper.Init(AnextInChain: PWGPUChainedStruct; Amode: TWGPUCallbackMode; Acallback: TWGPUBufferMapCallback; Auserdata1: pointer; Auserdata2: pointer): TWGPUBufferMapCallbackInfo;
begin
  Result.nextInChain := AnextInChain;
  Result.mode := Amode;
  Result.callback := Acallback;
  Result.userdata1 := Auserdata1;
  Result.userdata2 := Auserdata2;
end;

class function TWGPUBufferMapCallbackInfoHelper.Init: TWGPUBufferMapCallbackInfo;
begin
  Result := Default(TWGPUBufferMapCallbackInfo);
end;

class function TWGPUCompilationInfoCallbackInfoHelper.Init(AnextInChain: PWGPUChainedStruct; Amode: TWGPUCallbackMode; Acallback: TWGPUCompilationInfoCallback; Auserdata1: pointer; Auserdata2: pointer): TWGPUCompilationInfoCallbackInfo;
begin
  Result.nextInChain := AnextInChain;
  Result.mode := Amode;
  Result.callback := Acallback;
  Result.userdata1 := Auserdata1;
  Result.userdata2 := Auserdata2;
end;

class function TWGPUCompilationInfoCallbackInfoHelper.Init: TWGPUCompilationInfoCallbackInfo;
begin
  Result := Default(TWGPUCompilationInfoCallbackInfo);
end;

class function TWGPUCreateComputePipelineAsyncCallbackInfoHelper.Init(AnextInChain: PWGPUChainedStruct; Amode: TWGPUCallbackMode; Acallback: TWGPUCreateComputePipelineAsyncCallback; Auserdata1: pointer; Auserdata2: pointer): TWGPUCreateComputePipelineAsyncCallbackInfo;
begin
  Result.nextInChain := AnextInChain;
  Result.mode := Amode;
  Result.callback := Acallback;
  Result.userdata1 := Auserdata1;
  Result.userdata2 := Auserdata2;
end;

class function TWGPUCreateComputePipelineAsyncCallbackInfoHelper.Init: TWGPUCreateComputePipelineAsyncCallbackInfo;
begin
  Result := Default(TWGPUCreateComputePipelineAsyncCallbackInfo);
end;

class function TWGPUCreateRenderPipelineAsyncCallbackInfoHelper.Init(AnextInChain: PWGPUChainedStruct; Amode: TWGPUCallbackMode; Acallback: TWGPUCreateRenderPipelineAsyncCallback; Auserdata1: pointer; Auserdata2: pointer): TWGPUCreateRenderPipelineAsyncCallbackInfo;
begin
  Result.nextInChain := AnextInChain;
  Result.mode := Amode;
  Result.callback := Acallback;
  Result.userdata1 := Auserdata1;
  Result.userdata2 := Auserdata2;
end;

class function TWGPUCreateRenderPipelineAsyncCallbackInfoHelper.Init: TWGPUCreateRenderPipelineAsyncCallbackInfo;
begin
  Result := Default(TWGPUCreateRenderPipelineAsyncCallbackInfo);
end;

class function TWGPUDawnLoadCacheDataCallbackInfoHelper.Init(AnextInChain: PWGPUChainedStruct; Acallback: TWGPUDawnLoadCacheDataCallback; Auserdata1: pointer; Auserdata2: pointer): TWGPUDawnLoadCacheDataCallbackInfo;
begin
  Result.nextInChain := AnextInChain;
  Result.callback := Acallback;
  Result.userdata1 := Auserdata1;
  Result.userdata2 := Auserdata2;
end;

class function TWGPUDawnLoadCacheDataCallbackInfoHelper.Init: TWGPUDawnLoadCacheDataCallbackInfo;
begin
  Result := Default(TWGPUDawnLoadCacheDataCallbackInfo);
end;

class function TWGPUDawnStoreCacheDataCallbackInfoHelper.Init(AnextInChain: PWGPUChainedStruct; Acallback: TWGPUDawnStoreCacheDataCallback; Auserdata1: pointer; Auserdata2: pointer): TWGPUDawnStoreCacheDataCallbackInfo;
begin
  Result.nextInChain := AnextInChain;
  Result.callback := Acallback;
  Result.userdata1 := Auserdata1;
  Result.userdata2 := Auserdata2;
end;

class function TWGPUDawnStoreCacheDataCallbackInfoHelper.Init: TWGPUDawnStoreCacheDataCallbackInfo;
begin
  Result := Default(TWGPUDawnStoreCacheDataCallbackInfo);
end;

class function TWGPUDeviceLostCallbackInfoHelper.Init(AnextInChain: PWGPUChainedStruct; Amode: TWGPUCallbackMode; Acallback: TWGPUDeviceLostCallback; Auserdata1: pointer; Auserdata2: pointer): TWGPUDeviceLostCallbackInfo;
begin
  Result.nextInChain := AnextInChain;
  Result.mode := Amode;
  Result.callback := Acallback;
  Result.userdata1 := Auserdata1;
  Result.userdata2 := Auserdata2;
end;

class function TWGPUDeviceLostCallbackInfoHelper.Init: TWGPUDeviceLostCallbackInfo;
begin
  Result := Default(TWGPUDeviceLostCallbackInfo);
end;

class function TWGPUDisposeCallbackInfoHelper.Init(AnextInChain: PWGPUChainedStruct; Amode: TWGPUCallbackMode; Acallback: TWGPUDisposeCallback; Auserdata1: pointer; Auserdata2: pointer): TWGPUDisposeCallbackInfo;
begin
  Result.nextInChain := AnextInChain;
  Result.mode := Amode;
  Result.callback := Acallback;
  Result.userdata1 := Auserdata1;
  Result.userdata2 := Auserdata2;
end;

class function TWGPUDisposeCallbackInfoHelper.Init: TWGPUDisposeCallbackInfo;
begin
  Result := Default(TWGPUDisposeCallbackInfo);
end;

class function TWGPULoggingCallbackInfoHelper.Init(AnextInChain: PWGPUChainedStruct; Acallback: TWGPULoggingCallback; Auserdata1: pointer; Auserdata2: pointer): TWGPULoggingCallbackInfo;
begin
  Result.nextInChain := AnextInChain;
  Result.callback := Acallback;
  Result.userdata1 := Auserdata1;
  Result.userdata2 := Auserdata2;
end;

class function TWGPULoggingCallbackInfoHelper.Init: TWGPULoggingCallbackInfo;
begin
  Result := Default(TWGPULoggingCallbackInfo);
end;

class function TWGPUPopErrorScopeCallbackInfoHelper.Init(AnextInChain: PWGPUChainedStruct; Amode: TWGPUCallbackMode; Acallback: TWGPUPopErrorScopeCallback; Auserdata1: pointer; Auserdata2: pointer): TWGPUPopErrorScopeCallbackInfo;
begin
  Result.nextInChain := AnextInChain;
  Result.mode := Amode;
  Result.callback := Acallback;
  Result.userdata1 := Auserdata1;
  Result.userdata2 := Auserdata2;
end;

class function TWGPUPopErrorScopeCallbackInfoHelper.Init: TWGPUPopErrorScopeCallbackInfo;
begin
  Result := Default(TWGPUPopErrorScopeCallbackInfo);
end;

class function TWGPUQueueWorkDoneCallbackInfoHelper.Init(AnextInChain: PWGPUChainedStruct; Amode: TWGPUCallbackMode; Acallback: TWGPUQueueWorkDoneCallback; Auserdata1: pointer; Auserdata2: pointer): TWGPUQueueWorkDoneCallbackInfo;
begin
  Result.nextInChain := AnextInChain;
  Result.mode := Amode;
  Result.callback := Acallback;
  Result.userdata1 := Auserdata1;
  Result.userdata2 := Auserdata2;
end;

class function TWGPUQueueWorkDoneCallbackInfoHelper.Init: TWGPUQueueWorkDoneCallbackInfo;
begin
  Result := Default(TWGPUQueueWorkDoneCallbackInfo);
end;

class function TWGPURequestAdapterCallbackInfoHelper.Init(AnextInChain: PWGPUChainedStruct; Amode: TWGPUCallbackMode; Acallback: TWGPURequestAdapterCallback; Auserdata1: pointer; Auserdata2: pointer): TWGPURequestAdapterCallbackInfo;
begin
  Result.nextInChain := AnextInChain;
  Result.mode := Amode;
  Result.callback := Acallback;
  Result.userdata1 := Auserdata1;
  Result.userdata2 := Auserdata2;
end;

class function TWGPURequestAdapterCallbackInfoHelper.Init: TWGPURequestAdapterCallbackInfo;
begin
  Result := Default(TWGPURequestAdapterCallbackInfo);
end;

class function TWGPURequestDeviceCallbackInfoHelper.Init(AnextInChain: PWGPUChainedStruct; Amode: TWGPUCallbackMode; Acallback: TWGPURequestDeviceCallback; Auserdata1: pointer; Auserdata2: pointer): TWGPURequestDeviceCallbackInfo;
begin
  Result.nextInChain := AnextInChain;
  Result.mode := Amode;
  Result.callback := Acallback;
  Result.userdata1 := Auserdata1;
  Result.userdata2 := Auserdata2;
end;

class function TWGPURequestDeviceCallbackInfoHelper.Init: TWGPURequestDeviceCallbackInfo;
begin
  Result := Default(TWGPURequestDeviceCallbackInfo);
end;

class function TWGPUUncapturedErrorCallbackInfoHelper.Init(AnextInChain: PWGPUChainedStruct; Acallback: TWGPUUncapturedErrorCallback; Auserdata1: pointer; Auserdata2: pointer): TWGPUUncapturedErrorCallbackInfo;
begin
  Result.nextInChain := AnextInChain;
  Result.callback := Acallback;
  Result.userdata1 := Auserdata1;
  Result.userdata2 := Auserdata2;
end;

class function TWGPUUncapturedErrorCallbackInfoHelper.Init: TWGPUUncapturedErrorCallbackInfo;
begin
  Result := Default(TWGPUUncapturedErrorCallbackInfo);
end;

class function TWGPUAdapterPropertiesD3DHelper.Init(Achain: TWGPUChainedStruct; AshaderModel: Tuint32_t; AadapterLUIDLowPart: Tuint32_t; AadapterLUIDHighPart: Tuint32_t): TWGPUAdapterPropertiesD3D;
begin
  Result.chain := Achain;
  Result.shaderModel := AshaderModel;
  Result.adapterLUIDLowPart := AadapterLUIDLowPart;
  Result.adapterLUIDHighPart := AadapterLUIDHighPart;
end;

class function TWGPUAdapterPropertiesD3DHelper.Init: TWGPUAdapterPropertiesD3D;
begin
  Result := Default(TWGPUAdapterPropertiesD3D);
end;

class function TWGPUAdapterPropertiesDrmHelper.Init(Achain: TWGPUChainedStruct; AhasPrimary: TWGPUBool; AhasRender: TWGPUBool; AprimaryMajor: Tuint64_t; AprimaryMinor: Tuint64_t; ArenderMajor: Tuint64_t; ArenderMinor: Tuint64_t): TWGPUAdapterPropertiesDrm;
begin
  Result.chain := Achain;
  Result.hasPrimary := AhasPrimary;
  Result.hasRender := AhasRender;
  Result.primaryMajor := AprimaryMajor;
  Result.primaryMinor := AprimaryMinor;
  Result.renderMajor := ArenderMajor;
  Result.renderMinor := ArenderMinor;
end;

class function TWGPUAdapterPropertiesDrmHelper.Init: TWGPUAdapterPropertiesDrm;
begin
  Result := Default(TWGPUAdapterPropertiesDrm);
end;

class function TWGPUAdapterPropertiesVkHelper.Init(Achain: TWGPUChainedStruct; AdriverVersion: Tuint32_t): TWGPUAdapterPropertiesVk;
begin
  Result.chain := Achain;
  Result.driverVersion := AdriverVersion;
end;

class function TWGPUAdapterPropertiesVkHelper.Init: TWGPUAdapterPropertiesVk;
begin
  Result := Default(TWGPUAdapterPropertiesVk);
end;

class function TWGPUAdapterPropertiesWGPUHelper.Init(Achain: TWGPUChainedStruct; AbackendType: TWGPUBackendType): TWGPUAdapterPropertiesWGPU;
begin
  Result.chain := Achain;
  Result.backendType := AbackendType;
end;

class function TWGPUAdapterPropertiesWGPUHelper.Init: TWGPUAdapterPropertiesWGPU;
begin
  Result := Default(TWGPUAdapterPropertiesWGPU);
end;

class function TWGPUBindingResourceHelper.Init(AnextInChain: PWGPUChainedStruct; Abuffer: TWGPUBuffer; Aoffset: Tuint64_t; Asize: Tuint64_t; Asampler: TWGPUSampler; AtextureView: TWGPUTextureView): TWGPUBindingResource;
begin
  Result.nextInChain := AnextInChain;
  Result.buffer := Abuffer;
  Result.offset := Aoffset;
  Result.size := Asize;
  Result.sampler := Asampler;
  Result.textureView := AtextureView;
end;

class function TWGPUBindingResourceHelper.Init: TWGPUBindingResource;
begin
  Result := Default(TWGPUBindingResource);
end;

class function TWGPUBlendComponentHelper.Init(Aoperation: TWGPUBlendOperation; AsrcFactor: TWGPUBlendFactor; AdstFactor: TWGPUBlendFactor): TWGPUBlendComponent;
begin
  Result.operation := Aoperation;
  Result.srcFactor := AsrcFactor;
  Result.dstFactor := AdstFactor;
end;

class function TWGPUBlendComponentHelper.Init: TWGPUBlendComponent;
begin
  Result := Default(TWGPUBlendComponent);
end;

class function TWGPUBufferBindingLayoutHelper.Init(AnextInChain: PWGPUChainedStruct; Atype: TWGPUBufferBindingType; AhasDynamicOffset: TWGPUBool; AminBindingSize: Tuint64_t): TWGPUBufferBindingLayout;
begin
  Result.nextInChain := AnextInChain;
  Result._type := Atype;
  Result.hasDynamicOffset := AhasDynamicOffset;
  Result.minBindingSize := AminBindingSize;
end;

class function TWGPUBufferBindingLayoutHelper.Init: TWGPUBufferBindingLayout;
begin
  Result := Default(TWGPUBufferBindingLayout);
end;

class function TWGPUBufferHostMappedPointerHelper.Init(Achain: TWGPUChainedStruct; Apointer: pointer; AdisposeCallback: TWGPUCallback; Auserdata: pointer): TWGPUBufferHostMappedPointer;
begin
  Result.chain := Achain;
  Result.pointer := Apointer;
  Result.disposeCallback := AdisposeCallback;
  Result.userdata := Auserdata;
end;

class function TWGPUBufferHostMappedPointerHelper.Init: TWGPUBufferHostMappedPointer;
begin
  Result := Default(TWGPUBufferHostMappedPointer);
end;

class function TWGPUColorHelper.Init(Ar: double; Ag: double; Ab: double; Aa: double): TWGPUColor;
begin
  Result.r := Ar;
  Result.g := Ag;
  Result.b := Ab;
  Result.a := Aa;
end;

class function TWGPUColorHelper.Init: TWGPUColor;
begin
  Result := Default(TWGPUColor);
end;

class function TWGPUColorSpaceDawnHelper.Init(AnextInChain: PWGPUChainedStruct; Aprimaries: TWGPUColorSpacePrimariesDawn; Atransfer: TWGPUColorSpaceTransferDawn; AyCbCrRange: TWGPUColorSpaceYCbCrRangeDawn; AyCbCrMatrix: TWGPUColorSpaceYCbCrMatrixDawn; AhdrReferenceWhiteLuminance: single): TWGPUColorSpaceDawn;
begin
  Result.nextInChain := AnextInChain;
  Result.primaries := Aprimaries;
  Result.transfer := Atransfer;
  Result.yCbCrRange := AyCbCrRange;
  Result.yCbCrMatrix := AyCbCrMatrix;
  Result.hdrReferenceWhiteLuminance := AhdrReferenceWhiteLuminance;
end;

class function TWGPUColorSpaceDawnHelper.Init: TWGPUColorSpaceDawn;
begin
  Result := Default(TWGPUColorSpaceDawn);
end;

class function TWGPUColorTargetStateExpandResolveTextureDawnHelper.Init(Achain: TWGPUChainedStruct; Aenabled: TWGPUBool): TWGPUColorTargetStateExpandResolveTextureDawn;
begin
  Result.chain := Achain;
  Result.enabled := Aenabled;
end;

class function TWGPUColorTargetStateExpandResolveTextureDawnHelper.Init: TWGPUColorTargetStateExpandResolveTextureDawn;
begin
  Result := Default(TWGPUColorTargetStateExpandResolveTextureDawn);
end;

class function TWGPUCommandBufferDescriptorHelper.Init(AnextInChain: PWGPUChainedStruct; Alabel: TWGPUStringView): TWGPUCommandBufferDescriptor;
begin
  Result.nextInChain := AnextInChain;
  Result._label := Alabel;
end;

class function TWGPUCommandBufferDescriptorHelper.Init: TWGPUCommandBufferDescriptor;
begin
  Result := Default(TWGPUCommandBufferDescriptor);
end;

class function TWGPUCompatibilityModeLimitsHelper.Init(Achain: TWGPUChainedStruct; AmaxStorageBuffersInVertexStage: Tuint32_t; AmaxStorageTexturesInVertexStage: Tuint32_t; AmaxStorageBuffersInFragmentStage: Tuint32_t; AmaxStorageTexturesInFragmentStage: Tuint32_t): TWGPUCompatibilityModeLimits;
begin
  Result.chain := Achain;
  Result.maxStorageBuffersInVertexStage := AmaxStorageBuffersInVertexStage;
  Result.maxStorageTexturesInVertexStage := AmaxStorageTexturesInVertexStage;
  Result.maxStorageBuffersInFragmentStage := AmaxStorageBuffersInFragmentStage;
  Result.maxStorageTexturesInFragmentStage := AmaxStorageTexturesInFragmentStage;
end;

class function TWGPUCompatibilityModeLimitsHelper.Init: TWGPUCompatibilityModeLimits;
begin
  Result := Default(TWGPUCompatibilityModeLimits);
end;

class function TWGPUConstantEntryHelper.Init(AnextInChain: PWGPUChainedStruct; Akey: TWGPUStringView; Avalue: double): TWGPUConstantEntry;
begin
  Result.nextInChain := AnextInChain;
  Result.key := Akey;
  Result.value := Avalue;
end;

class function TWGPUConstantEntryHelper.Init: TWGPUConstantEntry;
begin
  Result := Default(TWGPUConstantEntry);
end;

class function TWGPUCopyTextureForBrowserOptionsHelper.Init(AnextInChain: PWGPUChainedStruct; AflipY: TWGPUBool; AneedsColorSpaceConversion: TWGPUBool; AsrcAlphaMode: TWGPUAlphaMode; AsrcTransferFunctionParameters: Psingle; AconversionMatrix: Psingle;
  AdstTransferFunctionParameters: Psingle; AdstAlphaMode: TWGPUAlphaMode; AinternalUsage: TWGPUBool): TWGPUCopyTextureForBrowserOptions;
begin
  Result.nextInChain := AnextInChain;
  Result.flipY := AflipY;
  Result.needsColorSpaceConversion := AneedsColorSpaceConversion;
  Result.srcAlphaMode := AsrcAlphaMode;
  Result.srcTransferFunctionParameters := AsrcTransferFunctionParameters;
  Result.conversionMatrix := AconversionMatrix;
  Result.dstTransferFunctionParameters := AdstTransferFunctionParameters;
  Result.dstAlphaMode := AdstAlphaMode;
  Result.internalUsage := AinternalUsage;
end;

class function TWGPUCopyTextureForBrowserOptionsHelper.Init: TWGPUCopyTextureForBrowserOptions;
begin
  Result := Default(TWGPUCopyTextureForBrowserOptions);
end;

class function TWGPUDawnAdapterPropertiesPowerPreferenceHelper.Init(Achain: TWGPUChainedStruct; ApowerPreference: TWGPUPowerPreference): TWGPUDawnAdapterPropertiesPowerPreference;
begin
  Result.chain := Achain;
  Result.powerPreference := ApowerPreference;
end;

class function TWGPUDawnAdapterPropertiesPowerPreferenceHelper.Init: TWGPUDawnAdapterPropertiesPowerPreference;
begin
  Result := Default(TWGPUDawnAdapterPropertiesPowerPreference);
end;

class function TWGPUDawnBufferDescriptorErrorInfoFromWireClientHelper.Init(Achain: TWGPUChainedStruct; AoutOfMemory: TWGPUBool): TWGPUDawnBufferDescriptorErrorInfoFromWireClient;
begin
  Result.chain := Achain;
  Result.outOfMemory := AoutOfMemory;
end;

class function TWGPUDawnBufferDescriptorErrorInfoFromWireClientHelper.Init: TWGPUDawnBufferDescriptorErrorInfoFromWireClient;
begin
  Result := Default(TWGPUDawnBufferDescriptorErrorInfoFromWireClient);
end;

class function TWGPUDawnCacheDeviceDescriptorHelper.Init(Achain: TWGPUChainedStruct; AisolationKey: TWGPUStringView; AdawnLoadCacheDataCallbackInfo: TWGPUDawnLoadCacheDataCallbackInfo; AdawnStoreCacheDataCallbackInfo: TWGPUDawnStoreCacheDataCallbackInfo): TWGPUDawnCacheDeviceDescriptor;
begin
  Result.chain := Achain;
  Result.isolationKey := AisolationKey;
  Result.dawnLoadCacheDataCallbackInfo := AdawnLoadCacheDataCallbackInfo;
  Result.dawnStoreCacheDataCallbackInfo := AdawnStoreCacheDataCallbackInfo;
end;

class function TWGPUDawnCacheDeviceDescriptorHelper.Init: TWGPUDawnCacheDeviceDescriptor;
begin
  Result := Default(TWGPUDawnCacheDeviceDescriptor);
end;

class function TWGPUDawnCompilationMessageUtf16Helper.Init(Achain: TWGPUChainedStruct; AlinePos: Tuint64_t; Aoffset: Tuint64_t; Alength: Tuint64_t): TWGPUDawnCompilationMessageUtf16;
begin
  Result.chain := Achain;
  Result.linePos := AlinePos;
  Result.offset := Aoffset;
  Result.length := Alength;
end;

class function TWGPUDawnCompilationMessageUtf16Helper.Init: TWGPUDawnCompilationMessageUtf16;
begin
  Result := Default(TWGPUDawnCompilationMessageUtf16);
end;

class function TWGPUDawnConsumeAdapterDescriptorHelper.Init(Achain: TWGPUChainedStruct; AconsumeAdapter: TWGPUBool): TWGPUDawnConsumeAdapterDescriptor;
begin
  Result.chain := Achain;
  Result.consumeAdapter := AconsumeAdapter;
end;

class function TWGPUDawnConsumeAdapterDescriptorHelper.Init: TWGPUDawnConsumeAdapterDescriptor;
begin
  Result := Default(TWGPUDawnConsumeAdapterDescriptor);
end;

class function TWGPUDawnDeviceAllocatorControlHelper.Init(Achain: TWGPUChainedStruct; AallocatorHeapBlockSize: Tsize_t): TWGPUDawnDeviceAllocatorControl;
begin
  Result.chain := Achain;
  Result.allocatorHeapBlockSize := AallocatorHeapBlockSize;
end;

class function TWGPUDawnDeviceAllocatorControlHelper.Init: TWGPUDawnDeviceAllocatorControl;
begin
  Result := Default(TWGPUDawnDeviceAllocatorControl);
end;

class function TWGPUDawnDrmFormatPropertiesHelper.Init(Amodifier: Tuint64_t; AmodifierPlaneCount: Tuint32_t): TWGPUDawnDrmFormatProperties;
begin
  Result.modifier := Amodifier;
  Result.modifierPlaneCount := AmodifierPlaneCount;
end;

class function TWGPUDawnDrmFormatPropertiesHelper.Init: TWGPUDawnDrmFormatProperties;
begin
  Result := Default(TWGPUDawnDrmFormatProperties);
end;

class function TWGPUDawnEncoderInternalUsageDescriptorHelper.Init(Achain: TWGPUChainedStruct; AuseInternalUsages: TWGPUBool): TWGPUDawnEncoderInternalUsageDescriptor;
begin
  Result.chain := Achain;
  Result.useInternalUsages := AuseInternalUsages;
end;

class function TWGPUDawnEncoderInternalUsageDescriptorHelper.Init: TWGPUDawnEncoderInternalUsageDescriptor;
begin
  Result := Default(TWGPUDawnEncoderInternalUsageDescriptor);
end;

class function TWGPUDawnFakeBufferOOMForTestingHelper.Init(Achain: TWGPUChainedStruct; AfakeOOMAtWireClientMap: TWGPUBool; AfakeOOMAtNativeMap: TWGPUBool; AfakeOOMAtDevice: TWGPUBool): TWGPUDawnFakeBufferOOMForTesting;
begin
  Result.chain := Achain;
  Result.fakeOOMAtWireClientMap := AfakeOOMAtWireClientMap;
  Result.fakeOOMAtNativeMap := AfakeOOMAtNativeMap;
  Result.fakeOOMAtDevice := AfakeOOMAtDevice;
end;

class function TWGPUDawnFakeBufferOOMForTestingHelper.Init: TWGPUDawnFakeBufferOOMForTesting;
begin
  Result := Default(TWGPUDawnFakeBufferOOMForTesting);
end;

class function TWGPUDawnFakeDeviceInitializeErrorForTestingHelper.Init(Achain: TWGPUChainedStruct): TWGPUDawnFakeDeviceInitializeErrorForTesting;
begin
  Result.chain := Achain;
end;

class function TWGPUDawnFakeDeviceInitializeErrorForTestingHelper.Init: TWGPUDawnFakeDeviceInitializeErrorForTesting;
begin
  Result := Default(TWGPUDawnFakeDeviceInitializeErrorForTesting);
end;

class function TWGPUDawnHostMappedPointerLimitsHelper.Init(Achain: TWGPUChainedStruct; AhostMappedPointerAlignment: Tuint32_t): TWGPUDawnHostMappedPointerLimits;
begin
  Result.chain := Achain;
  Result.hostMappedPointerAlignment := AhostMappedPointerAlignment;
end;

class function TWGPUDawnHostMappedPointerLimitsHelper.Init: TWGPUDawnHostMappedPointerLimits;
begin
  Result := Default(TWGPUDawnHostMappedPointerLimits);
end;

class function TWGPUDawnInjectedInvalidSTypeHelper.Init(Achain: TWGPUChainedStruct; AinvalidSType: TWGPUSType): TWGPUDawnInjectedInvalidSType;
begin
  Result.chain := Achain;
  Result.invalidSType := AinvalidSType;
end;

class function TWGPUDawnInjectedInvalidSTypeHelper.Init: TWGPUDawnInjectedInvalidSType;
begin
  Result := Default(TWGPUDawnInjectedInvalidSType);
end;

class function TWGPUDawnRenderPassSampleCountHelper.Init(Achain: TWGPUChainedStruct; AsampleCount: Tuint32_t): TWGPUDawnRenderPassSampleCount;
begin
  Result.chain := Achain;
  Result.sampleCount := AsampleCount;
end;

class function TWGPUDawnRenderPassSampleCountHelper.Init: TWGPUDawnRenderPassSampleCount;
begin
  Result := Default(TWGPUDawnRenderPassSampleCount);
end;

class function TWGPUDawnShaderModuleSPIRVOptionsDescriptorHelper.Init(Achain: TWGPUChainedStruct; AallowNonUniformDerivatives: TWGPUBool): TWGPUDawnShaderModuleSPIRVOptionsDescriptor;
begin
  Result.chain := Achain;
  Result.allowNonUniformDerivatives := AallowNonUniformDerivatives;
end;

class function TWGPUDawnShaderModuleSPIRVOptionsDescriptorHelper.Init: TWGPUDawnShaderModuleSPIRVOptionsDescriptor;
begin
  Result := Default(TWGPUDawnShaderModuleSPIRVOptionsDescriptor);
end;

class function TWGPUDawnShaderSourceSPIRVHelper.Init(Achain: TWGPUChainedStruct; AcodeSize: Tsize_t; Acode: Puint32_t): TWGPUDawnShaderSourceSPIRV;
begin
  Result.chain := Achain;
  Result.codeSize := AcodeSize;
  Result.code := Acode;
end;

class function TWGPUDawnShaderSourceSPIRVHelper.Init: TWGPUDawnShaderSourceSPIRV;
begin
  Result := Default(TWGPUDawnShaderSourceSPIRV);
end;

class function TWGPUDawnTexelCopyBufferRowAlignmentLimitsHelper.Init(Achain: TWGPUChainedStruct; AminTexelCopyBufferRowAlignment: Tuint32_t): TWGPUDawnTexelCopyBufferRowAlignmentLimits;
begin
  Result.chain := Achain;
  Result.minTexelCopyBufferRowAlignment := AminTexelCopyBufferRowAlignment;
end;

class function TWGPUDawnTexelCopyBufferRowAlignmentLimitsHelper.Init: TWGPUDawnTexelCopyBufferRowAlignmentLimits;
begin
  Result := Default(TWGPUDawnTexelCopyBufferRowAlignmentLimits);
end;

class function TWGPUDawnTextureInternalUsageDescriptorHelper.Init(Achain: TWGPUChainedStruct; AinternalUsage: TWGPUTextureUsage): TWGPUDawnTextureInternalUsageDescriptor;
begin
  Result.chain := Achain;
  Result.internalUsage := AinternalUsage;
end;

class function TWGPUDawnTextureInternalUsageDescriptorHelper.Init: TWGPUDawnTextureInternalUsageDescriptor;
begin
  Result := Default(TWGPUDawnTextureInternalUsageDescriptor);
end;

class function TWGPUDawnTogglesDescriptorHelper.Init(Achain: TWGPUChainedStruct; AenabledToggleCount: Tsize_t; AenabledToggles: PPchar; AdisabledToggleCount: Tsize_t; AdisabledToggles: PPchar): TWGPUDawnTogglesDescriptor;
begin
  Result.chain := Achain;
  Result.enabledToggleCount := AenabledToggleCount;
  Result.enabledToggles := AenabledToggles;
  Result.disabledToggleCount := AdisabledToggleCount;
  Result.disabledToggles := AdisabledToggles;
end;

class function TWGPUDawnTogglesDescriptorHelper.Init: TWGPUDawnTogglesDescriptor;
begin
  Result := Default(TWGPUDawnTogglesDescriptor);
end;

class function TWGPUDawnWGSLBlocklistHelper.Init(Achain: TWGPUChainedStruct; AblocklistedFeatureCount: Tsize_t; AblocklistedFeatures: PPchar): TWGPUDawnWGSLBlocklist;
begin
  Result.chain := Achain;
  Result.blocklistedFeatureCount := AblocklistedFeatureCount;
  Result.blocklistedFeatures := AblocklistedFeatures;
end;

class function TWGPUDawnWGSLBlocklistHelper.Init: TWGPUDawnWGSLBlocklist;
begin
  Result := Default(TWGPUDawnWGSLBlocklist);
end;

class function TWGPUDawnWireWGSLControlHelper.Init(Achain: TWGPUChainedStruct; AenableExperimental: TWGPUBool; AenableUnsafe: TWGPUBool; AenableTesting: TWGPUBool): TWGPUDawnWireWGSLControl;
begin
  Result.chain := Achain;
  Result.enableExperimental := AenableExperimental;
  Result.enableUnsafe := AenableUnsafe;
  Result.enableTesting := AenableTesting;
end;

class function TWGPUDawnWireWGSLControlHelper.Init: TWGPUDawnWireWGSLControl;
begin
  Result := Default(TWGPUDawnWireWGSLControl);
end;

class function TWGPUEmscriptenSurfaceSourceCanvasHTMLSelectorHelper.Init(Achain: TWGPUChainedStruct; Aselector: TWGPUStringView): TWGPUEmscriptenSurfaceSourceCanvasHTMLSelector;
begin
  Result.chain := Achain;
  Result.selector := Aselector;
end;

class function TWGPUEmscriptenSurfaceSourceCanvasHTMLSelectorHelper.Init: TWGPUEmscriptenSurfaceSourceCanvasHTMLSelector;
begin
  Result := Default(TWGPUEmscriptenSurfaceSourceCanvasHTMLSelector);
end;

class function TWGPUExtent2DHelper.Init(Awidth: Tuint32_t; Aheight: Tuint32_t): TWGPUExtent2D;
begin
  Result.width := Awidth;
  Result.height := Aheight;
end;

class function TWGPUExtent2DHelper.Init: TWGPUExtent2D;
begin
  Result := Default(TWGPUExtent2D);
end;

class function TWGPUExtent3DHelper.Init(Awidth: Tuint32_t; Aheight: Tuint32_t; AdepthOrArrayLayers: Tuint32_t): TWGPUExtent3D;
begin
  Result.width := Awidth;
  Result.height := Aheight;
  Result.depthOrArrayLayers := AdepthOrArrayLayers;
end;

class function TWGPUExtent3DHelper.Init: TWGPUExtent3D;
begin
  Result := Default(TWGPUExtent3D);
end;

class function TWGPUExternalTextureBindingEntryHelper.Init(Achain: TWGPUChainedStruct; AexternalTexture: TWGPUExternalTexture): TWGPUExternalTextureBindingEntry;
begin
  Result.chain := Achain;
  Result.externalTexture := AexternalTexture;
end;

class function TWGPUExternalTextureBindingEntryHelper.Init: TWGPUExternalTextureBindingEntry;
begin
  Result := Default(TWGPUExternalTextureBindingEntry);
end;

class function TWGPUExternalTextureBindingLayoutHelper.Init(Achain: TWGPUChainedStruct): TWGPUExternalTextureBindingLayout;
begin
  Result.chain := Achain;
end;

class function TWGPUExternalTextureBindingLayoutHelper.Init: TWGPUExternalTextureBindingLayout;
begin
  Result := Default(TWGPUExternalTextureBindingLayout);
end;

class function TWGPUFutureHelper.Init(Aid: Tuint64_t): TWGPUFuture;
begin
  Result.id := Aid;
end;

class function TWGPUFutureHelper.Init: TWGPUFuture;
begin
  Result := Default(TWGPUFuture);
end;

class function TWGPUInstanceLimitsHelper.Init(AnextInChain: PWGPUChainedStruct; AtimedWaitAnyMaxCount: Tsize_t): TWGPUInstanceLimits;
begin
  Result.nextInChain := AnextInChain;
  Result.timedWaitAnyMaxCount := AtimedWaitAnyMaxCount;
end;

class function TWGPUInstanceLimitsHelper.Init: TWGPUInstanceLimits;
begin
  Result := Default(TWGPUInstanceLimits);
end;

class function TWGPUINTERNAL_HAVE_EMDAWNWEBGPU_HEADERHelper.Init(Aunused: TWGPUBool): TWGPUINTERNAL_HAVE_EMDAWNWEBGPU_HEADER;
begin
  Result.unused := Aunused;
end;

class function TWGPUINTERNAL_HAVE_EMDAWNWEBGPU_HEADERHelper.Init: TWGPUINTERNAL_HAVE_EMDAWNWEBGPU_HEADER;
begin
  Result := Default(TWGPUINTERNAL_HAVE_EMDAWNWEBGPU_HEADER);
end;

class function TWGPUMemoryHeapInfoHelper.Init(Aproperties: TWGPUHeapProperty; Asize: Tuint64_t): TWGPUMemoryHeapInfo;
begin
  Result.properties := Aproperties;
  Result.size := Asize;
end;

class function TWGPUMemoryHeapInfoHelper.Init: TWGPUMemoryHeapInfo;
begin
  Result := Default(TWGPUMemoryHeapInfo);
end;

class function TWGPUMultisampleStateHelper.Init(AnextInChain: PWGPUChainedStruct; Acount: Tuint32_t; Amask: Tuint32_t; AalphaToCoverageEnabled: TWGPUBool): TWGPUMultisampleState;
begin
  Result.nextInChain := AnextInChain;
  Result.count := Acount;
  Result.mask := Amask;
  Result.alphaToCoverageEnabled := AalphaToCoverageEnabled;
end;

class function TWGPUMultisampleStateHelper.Init: TWGPUMultisampleState;
begin
  Result := Default(TWGPUMultisampleState);
end;

class function TWGPUOrigin2DHelper.Init(Ax: Tuint32_t; Ay: Tuint32_t): TWGPUOrigin2D;
begin
  Result.x := Ax;
  Result.y := Ay;
end;

class function TWGPUOrigin2DHelper.Init: TWGPUOrigin2D;
begin
  Result := Default(TWGPUOrigin2D);
end;

class function TWGPUOrigin3DHelper.Init(Ax: Tuint32_t; Ay: Tuint32_t; Az: Tuint32_t): TWGPUOrigin3D;
begin
  Result.x := Ax;
  Result.y := Ay;
  Result.z := Az;
end;

class function TWGPUOrigin3DHelper.Init: TWGPUOrigin3D;
begin
  Result := Default(TWGPUOrigin3D);
end;

class function TWGPUPassTimestampWritesHelper.Init(AnextInChain: PWGPUChainedStruct; AquerySet: TWGPUQuerySet; AbeginningOfPassWriteIndex: Tuint32_t; AendOfPassWriteIndex: Tuint32_t): TWGPUPassTimestampWrites;
begin
  Result.nextInChain := AnextInChain;
  Result.querySet := AquerySet;
  Result.beginningOfPassWriteIndex := AbeginningOfPassWriteIndex;
  Result.endOfPassWriteIndex := AendOfPassWriteIndex;
end;

class function TWGPUPassTimestampWritesHelper.Init: TWGPUPassTimestampWrites;
begin
  Result := Default(TWGPUPassTimestampWrites);
end;

class function TWGPUPipelineLayoutResourceTableHelper.Init(Achain: TWGPUChainedStruct; AusesResourceTable: TWGPUBool): TWGPUPipelineLayoutResourceTable;
begin
  Result.chain := Achain;
  Result.usesResourceTable := AusesResourceTable;
end;

class function TWGPUPipelineLayoutResourceTableHelper.Init: TWGPUPipelineLayoutResourceTable;
begin
  Result := Default(TWGPUPipelineLayoutResourceTable);
end;

class function TWGPUPipelineLayoutStorageAttachmentHelper.Init(AnextInChain: PWGPUChainedStruct; Aoffset: Tuint64_t; Aformat: TWGPUTextureFormat): TWGPUPipelineLayoutStorageAttachment;
begin
  Result.nextInChain := AnextInChain;
  Result.offset := Aoffset;
  Result.format := Aformat;
end;

class function TWGPUPipelineLayoutStorageAttachmentHelper.Init: TWGPUPipelineLayoutStorageAttachment;
begin
  Result := Default(TWGPUPipelineLayoutStorageAttachment);
end;

class function TWGPUPrimitiveStateHelper.Init(AnextInChain: PWGPUChainedStruct; Atopology: TWGPUPrimitiveTopology; AstripIndexFormat: TWGPUIndexFormat; AfrontFace: TWGPUFrontFace; AcullMode: TWGPUCullMode; AunclippedDepth: TWGPUBool): TWGPUPrimitiveState;
begin
  Result.nextInChain := AnextInChain;
  Result.topology := Atopology;
  Result.stripIndexFormat := AstripIndexFormat;
  Result.frontFace := AfrontFace;
  Result.cullMode := AcullMode;
  Result.unclippedDepth := AunclippedDepth;
end;

class function TWGPUPrimitiveStateHelper.Init: TWGPUPrimitiveState;
begin
  Result := Default(TWGPUPrimitiveState);
end;

class function TWGPUQuerySetDescriptorHelper.Init(AnextInChain: PWGPUChainedStruct; Alabel: TWGPUStringView; Atype: TWGPUQueryType; Acount: Tuint32_t): TWGPUQuerySetDescriptor;
begin
  Result.nextInChain := AnextInChain;
  Result._label := Alabel;
  Result._type := Atype;
  Result.count := Acount;
end;

class function TWGPUQuerySetDescriptorHelper.Init: TWGPUQuerySetDescriptor;
begin
  Result := Default(TWGPUQuerySetDescriptor);
end;

class function TWGPUQueueDescriptorHelper.Init(AnextInChain: PWGPUChainedStruct; Alabel: TWGPUStringView): TWGPUQueueDescriptor;
begin
  Result.nextInChain := AnextInChain;
  Result._label := Alabel;
end;

class function TWGPUQueueDescriptorHelper.Init: TWGPUQueueDescriptor;
begin
  Result := Default(TWGPUQueueDescriptor);
end;

class function TWGPURenderBundleDescriptorHelper.Init(AnextInChain: PWGPUChainedStruct; Alabel: TWGPUStringView): TWGPURenderBundleDescriptor;
begin
  Result.nextInChain := AnextInChain;
  Result._label := Alabel;
end;

class function TWGPURenderBundleDescriptorHelper.Init: TWGPURenderBundleDescriptor;
begin
  Result := Default(TWGPURenderBundleDescriptor);
end;

class function TWGPURenderBundleEncoderResourceTableHelper.Init(Achain: TWGPUChainedStruct; AusesResourceTable: TWGPUBool): TWGPURenderBundleEncoderResourceTable;
begin
  Result.chain := Achain;
  Result.usesResourceTable := AusesResourceTable;
end;

class function TWGPURenderBundleEncoderResourceTableHelper.Init: TWGPURenderBundleEncoderResourceTable;
begin
  Result := Default(TWGPURenderBundleEncoderResourceTable);
end;

class function TWGPURenderPassDepthStencilAttachmentHelper.Init(AnextInChain: PWGPUChainedStruct; Aview: TWGPUTextureView; AdepthLoadOp: TWGPULoadOp; AdepthStoreOp: TWGPUStoreOp; AdepthClearValue: single; AdepthReadOnly: TWGPUBool; AstencilLoadOp: TWGPULoadOp;
  AstencilStoreOp: TWGPUStoreOp; AstencilClearValue: Tuint32_t; AstencilReadOnly: TWGPUBool): TWGPURenderPassDepthStencilAttachment;
begin
  Result.nextInChain := AnextInChain;
  Result.view := Aview;
  Result.depthLoadOp := AdepthLoadOp;
  Result.depthStoreOp := AdepthStoreOp;
  Result.depthClearValue := AdepthClearValue;
  Result.depthReadOnly := AdepthReadOnly;
  Result.stencilLoadOp := AstencilLoadOp;
  Result.stencilStoreOp := AstencilStoreOp;
  Result.stencilClearValue := AstencilClearValue;
  Result.stencilReadOnly := AstencilReadOnly;
end;

class function TWGPURenderPassDepthStencilAttachmentHelper.Init: TWGPURenderPassDepthStencilAttachment;
begin
  Result := Default(TWGPURenderPassDepthStencilAttachment);
end;

class function TWGPURenderPassDescriptorResolveRectHelper.Init(Achain: TWGPUChainedStruct; AcolorOffsetX: Tuint32_t; AcolorOffsetY: Tuint32_t; AresolveOffsetX: Tuint32_t; AresolveOffsetY: Tuint32_t; Awidth: Tuint32_t; Aheight: Tuint32_t): TWGPURenderPassDescriptorResolveRect;
begin
  Result.chain := Achain;
  Result.colorOffsetX := AcolorOffsetX;
  Result.colorOffsetY := AcolorOffsetY;
  Result.resolveOffsetX := AresolveOffsetX;
  Result.resolveOffsetY := AresolveOffsetY;
  Result.width := Awidth;
  Result.height := Aheight;
end;

class function TWGPURenderPassDescriptorResolveRectHelper.Init: TWGPURenderPassDescriptorResolveRect;
begin
  Result := Default(TWGPURenderPassDescriptorResolveRect);
end;

class function TWGPURenderPassMaxDrawCountHelper.Init(Achain: TWGPUChainedStruct; AmaxDrawCount: Tuint64_t): TWGPURenderPassMaxDrawCount;
begin
  Result.chain := Achain;
  Result.maxDrawCount := AmaxDrawCount;
end;

class function TWGPURenderPassMaxDrawCountHelper.Init: TWGPURenderPassMaxDrawCount;
begin
  Result := Default(TWGPURenderPassMaxDrawCount);
end;

class function TWGPURequestAdapterWebGPUBackendOptionsHelper.Init(Achain: TWGPUChainedStruct): TWGPURequestAdapterWebGPUBackendOptions;
begin
  Result.chain := Achain;
end;

class function TWGPURequestAdapterWebGPUBackendOptionsHelper.Init: TWGPURequestAdapterWebGPUBackendOptions;
begin
  Result := Default(TWGPURequestAdapterWebGPUBackendOptions);
end;

class function TWGPURequestAdapterWebXROptionsHelper.Init(Achain: TWGPUChainedStruct; AxrCompatible: TWGPUBool): TWGPURequestAdapterWebXROptions;
begin
  Result.chain := Achain;
  Result.xrCompatible := AxrCompatible;
end;

class function TWGPURequestAdapterWebXROptionsHelper.Init: TWGPURequestAdapterWebXROptions;
begin
  Result := Default(TWGPURequestAdapterWebXROptions);
end;

class function TWGPUResourceTableDescriptorHelper.Init(AnextInChain: PWGPUChainedStruct; Alabel: TWGPUStringView; Asize: Tuint32_t): TWGPUResourceTableDescriptor;
begin
  Result.nextInChain := AnextInChain;
  Result._label := Alabel;
  Result.size := Asize;
end;

class function TWGPUResourceTableDescriptorHelper.Init: TWGPUResourceTableDescriptor;
begin
  Result := Default(TWGPUResourceTableDescriptor);
end;

class function TWGPUSamplerBindingLayoutHelper.Init(AnextInChain: PWGPUChainedStruct; Atype: TWGPUSamplerBindingType): TWGPUSamplerBindingLayout;
begin
  Result.nextInChain := AnextInChain;
  Result._type := Atype;
end;

class function TWGPUSamplerBindingLayoutHelper.Init: TWGPUSamplerBindingLayout;
begin
  Result := Default(TWGPUSamplerBindingLayout);
end;

class function TWGPUShaderModuleCompilationOptionsHelper.Init(Achain: TWGPUChainedStruct; AstrictMath: TWGPUBool): TWGPUShaderModuleCompilationOptions;
begin
  Result.chain := Achain;
  Result.strictMath := AstrictMath;
end;

class function TWGPUShaderModuleCompilationOptionsHelper.Init: TWGPUShaderModuleCompilationOptions;
begin
  Result := Default(TWGPUShaderModuleCompilationOptions);
end;

class function TWGPUShaderSourceSPIRVHelper.Init(Achain: TWGPUChainedStruct; AcodeSize: Tuint32_t; Acode: Puint32_t): TWGPUShaderSourceSPIRV;
begin
  Result.chain := Achain;
  Result.codeSize := AcodeSize;
  Result.code := Acode;
end;

class function TWGPUShaderSourceSPIRVHelper.Init: TWGPUShaderSourceSPIRV;
begin
  Result := Default(TWGPUShaderSourceSPIRV);
end;

class function TWGPUShaderSourceWGSLHelper.Init(Achain: TWGPUChainedStruct; Acode: TWGPUStringView): TWGPUShaderSourceWGSL;
begin
  Result.chain := Achain;
  Result.code := Acode;
end;

class function TWGPUShaderSourceWGSLHelper.Init: TWGPUShaderSourceWGSL;
begin
  Result := Default(TWGPUShaderSourceWGSL);
end;

class function TWGPUSharedBufferMemoryBeginAccessDescriptorHelper.Init(AnextInChain: PWGPUChainedStruct; Ainitialized: TWGPUBool; AfenceCount: Tsize_t; Afences: PWGPUSharedFence; AsignaledValueCount: Tsize_t; AsignaledValues: Puint64_t): TWGPUSharedBufferMemoryBeginAccessDescriptor;
begin
  Result.nextInChain := AnextInChain;
  Result.initialized := Ainitialized;
  Result.fenceCount := AfenceCount;
  Result.fences := Afences;
  Result.signaledValueCount := AsignaledValueCount;
  Result.signaledValues := AsignaledValues;
end;

class function TWGPUSharedBufferMemoryBeginAccessDescriptorHelper.Init: TWGPUSharedBufferMemoryBeginAccessDescriptor;
begin
  Result := Default(TWGPUSharedBufferMemoryBeginAccessDescriptor);
end;

class function TWGPUSharedBufferMemoryEndAccessStateHelper.Init(AnextInChain: PWGPUChainedStruct; Ainitialized: TWGPUBool; AfenceCount: Tsize_t; Afences: PWGPUSharedFence; AsignaledValueCount: Tsize_t; AsignaledValues: Puint64_t): TWGPUSharedBufferMemoryEndAccessState;
begin
  Result.nextInChain := AnextInChain;
  Result.initialized := Ainitialized;
  Result.fenceCount := AfenceCount;
  Result.fences := Afences;
  Result.signaledValueCount := AsignaledValueCount;
  Result.signaledValues := AsignaledValues;
end;

class function TWGPUSharedBufferMemoryEndAccessStateHelper.Init: TWGPUSharedBufferMemoryEndAccessState;
begin
  Result := Default(TWGPUSharedBufferMemoryEndAccessState);
end;

class function TWGPUSharedBufferMemoryFromWindowsHandleDescriptorHelper.Init(Achain: TWGPUChainedStruct; Ahandle: pointer; Asize: Tuint64_t): TWGPUSharedBufferMemoryFromWindowsHandleDescriptor;
begin
  Result.chain := Achain;
  Result.handle := Ahandle;
  Result.size := Asize;
end;

class function TWGPUSharedBufferMemoryFromWindowsHandleDescriptorHelper.Init: TWGPUSharedBufferMemoryFromWindowsHandleDescriptor;
begin
  Result := Default(TWGPUSharedBufferMemoryFromWindowsHandleDescriptor);
end;

class function TWGPUSharedBufferMemoryHostPointerDescriptorHelper.Init(Achain: TWGPUChainedStruct; Apointer: pointer; Asize: Tuint64_t; AdisposeCallbackInfo: TWGPUDisposeCallbackInfo): TWGPUSharedBufferMemoryHostPointerDescriptor;
begin
  Result.chain := Achain;
  Result.pointer := Apointer;
  Result.size := Asize;
  Result.disposeCallbackInfo := AdisposeCallbackInfo;
end;

class function TWGPUSharedBufferMemoryHostPointerDescriptorHelper.Init: TWGPUSharedBufferMemoryHostPointerDescriptor;
begin
  Result := Default(TWGPUSharedBufferMemoryHostPointerDescriptor);
end;

class function TWGPUSharedBufferMemoryPropertiesHelper.Init(AnextInChain: PWGPUChainedStruct; Ausage: TWGPUBufferUsage; Asize: Tuint64_t): TWGPUSharedBufferMemoryProperties;
begin
  Result.nextInChain := AnextInChain;
  Result.usage := Ausage;
  Result.size := Asize;
end;

class function TWGPUSharedBufferMemoryPropertiesHelper.Init: TWGPUSharedBufferMemoryProperties;
begin
  Result := Default(TWGPUSharedBufferMemoryProperties);
end;

class function TWGPUSharedFenceDXGISharedHandleDescriptorHelper.Init(Achain: TWGPUChainedStruct; Ahandle: pointer): TWGPUSharedFenceDXGISharedHandleDescriptor;
begin
  Result.chain := Achain;
  Result.handle := Ahandle;
end;

class function TWGPUSharedFenceDXGISharedHandleDescriptorHelper.Init: TWGPUSharedFenceDXGISharedHandleDescriptor;
begin
  Result := Default(TWGPUSharedFenceDXGISharedHandleDescriptor);
end;

class function TWGPUSharedFenceDXGISharedHandleExportInfoHelper.Init(Achain: TWGPUChainedStruct; Ahandle: pointer): TWGPUSharedFenceDXGISharedHandleExportInfo;
begin
  Result.chain := Achain;
  Result.handle := Ahandle;
end;

class function TWGPUSharedFenceDXGISharedHandleExportInfoHelper.Init: TWGPUSharedFenceDXGISharedHandleExportInfo;
begin
  Result := Default(TWGPUSharedFenceDXGISharedHandleExportInfo);
end;

class function TWGPUSharedFenceEGLSyncDescriptorHelper.Init(Achain: TWGPUChainedStruct; Async: pointer): TWGPUSharedFenceEGLSyncDescriptor;
begin
  Result.chain := Achain;
  Result.sync := Async;
end;

class function TWGPUSharedFenceEGLSyncDescriptorHelper.Init: TWGPUSharedFenceEGLSyncDescriptor;
begin
  Result := Default(TWGPUSharedFenceEGLSyncDescriptor);
end;

class function TWGPUSharedFenceEGLSyncExportInfoHelper.Init(Achain: TWGPUChainedStruct; Async: pointer): TWGPUSharedFenceEGLSyncExportInfo;
begin
  Result.chain := Achain;
  Result.sync := Async;
end;

class function TWGPUSharedFenceEGLSyncExportInfoHelper.Init: TWGPUSharedFenceEGLSyncExportInfo;
begin
  Result := Default(TWGPUSharedFenceEGLSyncExportInfo);
end;

class function TWGPUSharedFenceMTLSharedEventDescriptorHelper.Init(Achain: TWGPUChainedStruct; AsharedEvent: pointer): TWGPUSharedFenceMTLSharedEventDescriptor;
begin
  Result.chain := Achain;
  Result.sharedEvent := AsharedEvent;
end;

class function TWGPUSharedFenceMTLSharedEventDescriptorHelper.Init: TWGPUSharedFenceMTLSharedEventDescriptor;
begin
  Result := Default(TWGPUSharedFenceMTLSharedEventDescriptor);
end;

class function TWGPUSharedFenceMTLSharedEventExportInfoHelper.Init(Achain: TWGPUChainedStruct; AsharedEvent: pointer): TWGPUSharedFenceMTLSharedEventExportInfo;
begin
  Result.chain := Achain;
  Result.sharedEvent := AsharedEvent;
end;

class function TWGPUSharedFenceMTLSharedEventExportInfoHelper.Init: TWGPUSharedFenceMTLSharedEventExportInfo;
begin
  Result := Default(TWGPUSharedFenceMTLSharedEventExportInfo);
end;

class function TWGPUSharedFenceSyncFDDescriptorHelper.Init(Achain: TWGPUChainedStruct; Ahandle: longint): TWGPUSharedFenceSyncFDDescriptor;
begin
  Result.chain := Achain;
  Result.handle := Ahandle;
end;

class function TWGPUSharedFenceSyncFDDescriptorHelper.Init: TWGPUSharedFenceSyncFDDescriptor;
begin
  Result := Default(TWGPUSharedFenceSyncFDDescriptor);
end;

class function TWGPUSharedFenceSyncFDExportInfoHelper.Init(Achain: TWGPUChainedStruct; Ahandle: longint): TWGPUSharedFenceSyncFDExportInfo;
begin
  Result.chain := Achain;
  Result.handle := Ahandle;
end;

class function TWGPUSharedFenceSyncFDExportInfoHelper.Init: TWGPUSharedFenceSyncFDExportInfo;
begin
  Result := Default(TWGPUSharedFenceSyncFDExportInfo);
end;

class function TWGPUSharedFenceVkSemaphoreOpaqueFDDescriptorHelper.Init(Achain: TWGPUChainedStruct; Ahandle: longint): TWGPUSharedFenceVkSemaphoreOpaqueFDDescriptor;
begin
  Result.chain := Achain;
  Result.handle := Ahandle;
end;

class function TWGPUSharedFenceVkSemaphoreOpaqueFDDescriptorHelper.Init: TWGPUSharedFenceVkSemaphoreOpaqueFDDescriptor;
begin
  Result := Default(TWGPUSharedFenceVkSemaphoreOpaqueFDDescriptor);
end;

class function TWGPUSharedFenceVkSemaphoreOpaqueFDExportInfoHelper.Init(Achain: TWGPUChainedStruct; Ahandle: longint): TWGPUSharedFenceVkSemaphoreOpaqueFDExportInfo;
begin
  Result.chain := Achain;
  Result.handle := Ahandle;
end;

class function TWGPUSharedFenceVkSemaphoreOpaqueFDExportInfoHelper.Init: TWGPUSharedFenceVkSemaphoreOpaqueFDExportInfo;
begin
  Result := Default(TWGPUSharedFenceVkSemaphoreOpaqueFDExportInfo);
end;

class function TWGPUSharedFenceVkSemaphoreZirconHandleDescriptorHelper.Init(Achain: TWGPUChainedStruct; Ahandle: Tuint32_t): TWGPUSharedFenceVkSemaphoreZirconHandleDescriptor;
begin
  Result.chain := Achain;
  Result.handle := Ahandle;
end;

class function TWGPUSharedFenceVkSemaphoreZirconHandleDescriptorHelper.Init: TWGPUSharedFenceVkSemaphoreZirconHandleDescriptor;
begin
  Result := Default(TWGPUSharedFenceVkSemaphoreZirconHandleDescriptor);
end;

class function TWGPUSharedFenceVkSemaphoreZirconHandleExportInfoHelper.Init(Achain: TWGPUChainedStruct; Ahandle: Tuint32_t): TWGPUSharedFenceVkSemaphoreZirconHandleExportInfo;
begin
  Result.chain := Achain;
  Result.handle := Ahandle;
end;

class function TWGPUSharedFenceVkSemaphoreZirconHandleExportInfoHelper.Init: TWGPUSharedFenceVkSemaphoreZirconHandleExportInfo;
begin
  Result := Default(TWGPUSharedFenceVkSemaphoreZirconHandleExportInfo);
end;

class function TWGPUSharedTextureMemoryAHardwareBufferDescriptorHelper.Init(Achain: TWGPUChainedStruct; Ahandle: pointer): TWGPUSharedTextureMemoryAHardwareBufferDescriptor;
begin
  Result.chain := Achain;
  Result.handle := Ahandle;
end;

class function TWGPUSharedTextureMemoryAHardwareBufferDescriptorHelper.Init: TWGPUSharedTextureMemoryAHardwareBufferDescriptor;
begin
  Result := Default(TWGPUSharedTextureMemoryAHardwareBufferDescriptor);
end;

class function TWGPUSharedTextureMemoryD3D11BeginStateHelper.Init(Achain: TWGPUChainedStruct; ArequiresEndAccessFence: TWGPUBool): TWGPUSharedTextureMemoryD3D11BeginState;
begin
  Result.chain := Achain;
  Result.requiresEndAccessFence := ArequiresEndAccessFence;
end;

class function TWGPUSharedTextureMemoryD3D11BeginStateHelper.Init: TWGPUSharedTextureMemoryD3D11BeginState;
begin
  Result := Default(TWGPUSharedTextureMemoryD3D11BeginState);
end;

class function TWGPUSharedTextureMemoryD3DSwapchainBeginStateHelper.Init(Achain: TWGPUChainedStruct; AisSwapchain: TWGPUBool): TWGPUSharedTextureMemoryD3DSwapchainBeginState;
begin
  Result.chain := Achain;
  Result.isSwapchain := AisSwapchain;
end;

class function TWGPUSharedTextureMemoryD3DSwapchainBeginStateHelper.Init: TWGPUSharedTextureMemoryD3DSwapchainBeginState;
begin
  Result := Default(TWGPUSharedTextureMemoryD3DSwapchainBeginState);
end;

class function TWGPUSharedTextureMemoryDmaBufPlaneHelper.Init(Afd: longint; Aoffset: Tuint64_t; Astride: Tuint32_t): TWGPUSharedTextureMemoryDmaBufPlane;
begin
  Result.fd := Afd;
  Result.offset := Aoffset;
  Result.stride := Astride;
end;

class function TWGPUSharedTextureMemoryDmaBufPlaneHelper.Init: TWGPUSharedTextureMemoryDmaBufPlane;
begin
  Result := Default(TWGPUSharedTextureMemoryDmaBufPlane);
end;

class function TWGPUSharedTextureMemoryDXGISharedHandleDescriptorHelper.Init(Achain: TWGPUChainedStruct; Ahandle: pointer; AuseKeyedMutex: TWGPUBool): TWGPUSharedTextureMemoryDXGISharedHandleDescriptor;
begin
  Result.chain := Achain;
  Result.handle := Ahandle;
  Result.useKeyedMutex := AuseKeyedMutex;
end;

class function TWGPUSharedTextureMemoryDXGISharedHandleDescriptorHelper.Init: TWGPUSharedTextureMemoryDXGISharedHandleDescriptor;
begin
  Result := Default(TWGPUSharedTextureMemoryDXGISharedHandleDescriptor);
end;

class function TWGPUSharedTextureMemoryEGLImageDescriptorHelper.Init(Achain: TWGPUChainedStruct; Aimage: pointer): TWGPUSharedTextureMemoryEGLImageDescriptor;
begin
  Result.chain := Achain;
  Result.image := Aimage;
end;

class function TWGPUSharedTextureMemoryEGLImageDescriptorHelper.Init: TWGPUSharedTextureMemoryEGLImageDescriptor;
begin
  Result := Default(TWGPUSharedTextureMemoryEGLImageDescriptor);
end;

class function TWGPUSharedTextureMemoryIOSurfaceDescriptorHelper.Init(Achain: TWGPUChainedStruct; AioSurface: pointer; AallowStorageBinding: TWGPUBool): TWGPUSharedTextureMemoryIOSurfaceDescriptor;
begin
  Result.chain := Achain;
  Result.ioSurface := AioSurface;
  Result.allowStorageBinding := AallowStorageBinding;
end;

class function TWGPUSharedTextureMemoryIOSurfaceDescriptorHelper.Init: TWGPUSharedTextureMemoryIOSurfaceDescriptor;
begin
  Result := Default(TWGPUSharedTextureMemoryIOSurfaceDescriptor);
end;

class function TWGPUSharedTextureMemoryOpaqueFDDescriptorHelper.Init(Achain: TWGPUChainedStruct; AvkImageCreateInfo: pointer; AmemoryFD: longint; AmemoryTypeIndex: Tuint32_t; AallocationSize: Tuint64_t; AdedicatedAllocation: TWGPUBool): TWGPUSharedTextureMemoryOpaqueFDDescriptor;
begin
  Result.chain := Achain;
  Result.vkImageCreateInfo := AvkImageCreateInfo;
  Result.memoryFD := AmemoryFD;
  Result.memoryTypeIndex := AmemoryTypeIndex;
  Result.allocationSize := AallocationSize;
  Result.dedicatedAllocation := AdedicatedAllocation;
end;

class function TWGPUSharedTextureMemoryOpaqueFDDescriptorHelper.Init: TWGPUSharedTextureMemoryOpaqueFDDescriptor;
begin
  Result := Default(TWGPUSharedTextureMemoryOpaqueFDDescriptor);
end;

class function TWGPUSharedTextureMemoryVkDedicatedAllocationDescriptorHelper.Init(Achain: TWGPUChainedStruct; AdedicatedAllocation: TWGPUBool): TWGPUSharedTextureMemoryVkDedicatedAllocationDescriptor;
begin
  Result.chain := Achain;
  Result.dedicatedAllocation := AdedicatedAllocation;
end;

class function TWGPUSharedTextureMemoryVkDedicatedAllocationDescriptorHelper.Init: TWGPUSharedTextureMemoryVkDedicatedAllocationDescriptor;
begin
  Result := Default(TWGPUSharedTextureMemoryVkDedicatedAllocationDescriptor);
end;

class function TWGPUSharedTextureMemoryVkImageLayoutBeginStateHelper.Init(Achain: TWGPUChainedStruct; AoldLayout: Tint32_t; AnewLayout: Tint32_t): TWGPUSharedTextureMemoryVkImageLayoutBeginState;
begin
  Result.chain := Achain;
  Result.oldLayout := AoldLayout;
  Result.newLayout := AnewLayout;
end;

class function TWGPUSharedTextureMemoryVkImageLayoutBeginStateHelper.Init: TWGPUSharedTextureMemoryVkImageLayoutBeginState;
begin
  Result := Default(TWGPUSharedTextureMemoryVkImageLayoutBeginState);
end;

class function TWGPUSharedTextureMemoryVkImageLayoutEndStateHelper.Init(Achain: TWGPUChainedStruct; AoldLayout: Tint32_t; AnewLayout: Tint32_t): TWGPUSharedTextureMemoryVkImageLayoutEndState;
begin
  Result.chain := Achain;
  Result.oldLayout := AoldLayout;
  Result.newLayout := AnewLayout;
end;

class function TWGPUSharedTextureMemoryVkImageLayoutEndStateHelper.Init: TWGPUSharedTextureMemoryVkImageLayoutEndState;
begin
  Result := Default(TWGPUSharedTextureMemoryVkImageLayoutEndState);
end;

class function TWGPUSharedTextureMemoryZirconHandleDescriptorHelper.Init(Achain: TWGPUChainedStruct; AmemoryFD: Tuint32_t; AallocationSize: Tuint64_t): TWGPUSharedTextureMemoryZirconHandleDescriptor;
begin
  Result.chain := Achain;
  Result.memoryFD := AmemoryFD;
  Result.allocationSize := AallocationSize;
end;

class function TWGPUSharedTextureMemoryZirconHandleDescriptorHelper.Init: TWGPUSharedTextureMemoryZirconHandleDescriptor;
begin
  Result := Default(TWGPUSharedTextureMemoryZirconHandleDescriptor);
end;

class function TWGPUStaticSamplerBindingLayoutHelper.Init(Achain: TWGPUChainedStruct; Asampler: TWGPUSampler; AsampledTextureBinding: Tuint32_t): TWGPUStaticSamplerBindingLayout;
begin
  Result.chain := Achain;
  Result.sampler := Asampler;
  Result.sampledTextureBinding := AsampledTextureBinding;
end;

class function TWGPUStaticSamplerBindingLayoutHelper.Init: TWGPUStaticSamplerBindingLayout;
begin
  Result := Default(TWGPUStaticSamplerBindingLayout);
end;

class function TWGPUStencilFaceStateHelper.Init(Acompare: TWGPUCompareFunction; AfailOp: TWGPUStencilOperation; AdepthFailOp: TWGPUStencilOperation; ApassOp: TWGPUStencilOperation): TWGPUStencilFaceState;
begin
  Result.compare := Acompare;
  Result.failOp := AfailOp;
  Result.depthFailOp := AdepthFailOp;
  Result.passOp := ApassOp;
end;

class function TWGPUStencilFaceStateHelper.Init: TWGPUStencilFaceState;
begin
  Result := Default(TWGPUStencilFaceState);
end;

class function TWGPUStorageTextureBindingLayoutHelper.Init(AnextInChain: PWGPUChainedStruct; Aaccess: TWGPUStorageTextureAccess; Aformat: TWGPUTextureFormat; AviewDimension: TWGPUTextureViewDimension): TWGPUStorageTextureBindingLayout;
begin
  Result.nextInChain := AnextInChain;
  Result.access := Aaccess;
  Result.format := Aformat;
  Result.viewDimension := AviewDimension;
end;

class function TWGPUStorageTextureBindingLayoutHelper.Init: TWGPUStorageTextureBindingLayout;
begin
  Result := Default(TWGPUStorageTextureBindingLayout);
end;

class function TWGPUSubgroupMatrixConfigHelper.Init(AcomponentType: TWGPUSubgroupMatrixComponentType; AresultComponentType: TWGPUSubgroupMatrixComponentType; AM: Tuint32_t; AN: Tuint32_t; AK: Tuint32_t; AminSubgroupSize: Tuint32_t; AmaxSubgroupSize: Tuint32_t): TWGPUSubgroupMatrixConfig;
begin
  Result.componentType := AcomponentType;
  Result.resultComponentType := AresultComponentType;
  Result.M := AM;
  Result.N := AN;
  Result.K := AK;
  Result.minSubgroupSize := AminSubgroupSize;
  Result.maxSubgroupSize := AmaxSubgroupSize;
end;

class function TWGPUSubgroupMatrixConfigHelper.Init: TWGPUSubgroupMatrixConfig;
begin
  Result := Default(TWGPUSubgroupMatrixConfig);
end;

class function TWGPUSupportedFeaturesHelper.Init(AfeatureCount: Tsize_t; Afeatures: PWGPUFeatureName): TWGPUSupportedFeatures;
begin
  Result.featureCount := AfeatureCount;
  Result.features := Afeatures;
end;

class function TWGPUSupportedFeaturesHelper.Init: TWGPUSupportedFeatures;
begin
  Result := Default(TWGPUSupportedFeatures);
end;

class function TWGPUSupportedInstanceFeaturesHelper.Init(AfeatureCount: Tsize_t; Afeatures: PWGPUInstanceFeatureName): TWGPUSupportedInstanceFeatures;
begin
  Result.featureCount := AfeatureCount;
  Result.features := Afeatures;
end;

class function TWGPUSupportedInstanceFeaturesHelper.Init: TWGPUSupportedInstanceFeatures;
begin
  Result := Default(TWGPUSupportedInstanceFeatures);
end;

class function TWGPUSupportedWGSLLanguageFeaturesHelper.Init(AfeatureCount: Tsize_t; Afeatures: PWGPUWGSLLanguageFeatureName): TWGPUSupportedWGSLLanguageFeatures;
begin
  Result.featureCount := AfeatureCount;
  Result.features := Afeatures;
end;

class function TWGPUSupportedWGSLLanguageFeaturesHelper.Init: TWGPUSupportedWGSLLanguageFeatures;
begin
  Result := Default(TWGPUSupportedWGSLLanguageFeatures);
end;

class function TWGPUSurfaceCapabilitiesHelper.Init(AnextInChain: PWGPUChainedStruct; Ausages: TWGPUTextureUsage; AformatCount: Tsize_t; Aformats: PWGPUTextureFormat; ApresentModeCount: Tsize_t; ApresentModes: PWGPUPresentMode; AalphaModeCount: Tsize_t; AalphaModes: PWGPUCompositeAlphaMode): TWGPUSurfaceCapabilities;
begin
  Result.nextInChain := AnextInChain;
  Result.usages := Ausages;
  Result.formatCount := AformatCount;
  Result.formats := Aformats;
  Result.presentModeCount := ApresentModeCount;
  Result.presentModes := ApresentModes;
  Result.alphaModeCount := AalphaModeCount;
  Result.alphaModes := AalphaModes;
end;

class function TWGPUSurfaceCapabilitiesHelper.Init: TWGPUSurfaceCapabilities;
begin
  Result := Default(TWGPUSurfaceCapabilities);
end;

class function TWGPUSurfaceColorManagementHelper.Init(Achain: TWGPUChainedStruct; AcolorSpace: TWGPUPredefinedColorSpace; AtoneMappingMode: TWGPUToneMappingMode): TWGPUSurfaceColorManagement;
begin
  Result.chain := Achain;
  Result.colorSpace := AcolorSpace;
  Result.toneMappingMode := AtoneMappingMode;
end;

class function TWGPUSurfaceColorManagementHelper.Init: TWGPUSurfaceColorManagement;
begin
  Result := Default(TWGPUSurfaceColorManagement);
end;

class function TWGPUSurfaceConfigurationHelper.Init(AnextInChain: PWGPUChainedStruct; Adevice: TWGPUDevice; Aformat: TWGPUTextureFormat; Ausage: TWGPUTextureUsage; Awidth: Tuint32_t; Aheight: Tuint32_t; AviewFormatCount: Tsize_t; AviewFormats: PWGPUTextureFormat;
  AalphaMode: TWGPUCompositeAlphaMode; ApresentMode: TWGPUPresentMode): TWGPUSurfaceConfiguration;
begin
  Result.nextInChain := AnextInChain;
  Result.device := Adevice;
  Result.format := Aformat;
  Result.usage := Ausage;
  Result.width := Awidth;
  Result.height := Aheight;
  Result.viewFormatCount := AviewFormatCount;
  Result.viewFormats := AviewFormats;
  Result.alphaMode := AalphaMode;
  Result.presentMode := ApresentMode;
end;

class function TWGPUSurfaceConfigurationHelper.Init: TWGPUSurfaceConfiguration;
begin
  Result := Default(TWGPUSurfaceConfiguration);
end;

class function TWGPUSurfaceDescriptorFromWindowsCoreWindowHelper.Init(Achain: TWGPUChainedStruct; AcoreWindow: pointer): TWGPUSurfaceDescriptorFromWindowsCoreWindow;
begin
  Result.chain := Achain;
  Result.coreWindow := AcoreWindow;
end;

class function TWGPUSurfaceDescriptorFromWindowsCoreWindowHelper.Init: TWGPUSurfaceDescriptorFromWindowsCoreWindow;
begin
  Result := Default(TWGPUSurfaceDescriptorFromWindowsCoreWindow);
end;

class function TWGPUSurfaceDescriptorFromWindowsUWPSwapChainPanelHelper.Init(Achain: TWGPUChainedStruct; AswapChainPanel: pointer): TWGPUSurfaceDescriptorFromWindowsUWPSwapChainPanel;
begin
  Result.chain := Achain;
  Result.swapChainPanel := AswapChainPanel;
end;

class function TWGPUSurfaceDescriptorFromWindowsUWPSwapChainPanelHelper.Init: TWGPUSurfaceDescriptorFromWindowsUWPSwapChainPanel;
begin
  Result := Default(TWGPUSurfaceDescriptorFromWindowsUWPSwapChainPanel);
end;

class function TWGPUSurfaceDescriptorFromWindowsWinUISwapChainPanelHelper.Init(Achain: TWGPUChainedStruct; AswapChainPanel: pointer): TWGPUSurfaceDescriptorFromWindowsWinUISwapChainPanel;
begin
  Result.chain := Achain;
  Result.swapChainPanel := AswapChainPanel;
end;

class function TWGPUSurfaceDescriptorFromWindowsWinUISwapChainPanelHelper.Init: TWGPUSurfaceDescriptorFromWindowsWinUISwapChainPanel;
begin
  Result := Default(TWGPUSurfaceDescriptorFromWindowsWinUISwapChainPanel);
end;

class function TWGPUSurfaceSourceAndroidNativeWindowHelper.Init(Achain: TWGPUChainedStruct; Awindow: pointer): TWGPUSurfaceSourceAndroidNativeWindow;
begin
  Result.chain := Achain;
  Result.window := Awindow;
end;

class function TWGPUSurfaceSourceAndroidNativeWindowHelper.Init: TWGPUSurfaceSourceAndroidNativeWindow;
begin
  Result := Default(TWGPUSurfaceSourceAndroidNativeWindow);
end;

class function TWGPUSurfaceSourceMetalLayerHelper.Init(Achain: TWGPUChainedStruct; Alayer: pointer): TWGPUSurfaceSourceMetalLayer;
begin
  Result.chain := Achain;
  Result.layer := Alayer;
end;

class function TWGPUSurfaceSourceMetalLayerHelper.Init: TWGPUSurfaceSourceMetalLayer;
begin
  Result := Default(TWGPUSurfaceSourceMetalLayer);
end;

class function TWGPUSurfaceSourceWaylandSurfaceHelper.Init(Achain: TWGPUChainedStruct; Adisplay: pointer; Asurface: pointer): TWGPUSurfaceSourceWaylandSurface;
begin
  Result.chain := Achain;
  Result.display := Adisplay;
  Result.surface := Asurface;
end;

class function TWGPUSurfaceSourceWaylandSurfaceHelper.Init: TWGPUSurfaceSourceWaylandSurface;
begin
  Result := Default(TWGPUSurfaceSourceWaylandSurface);
end;

class function TWGPUSurfaceSourceWindowsHWNDHelper.Init(Achain: TWGPUChainedStruct; Ahinstance: pointer; Ahwnd: pointer): TWGPUSurfaceSourceWindowsHWND;
begin
  Result.chain := Achain;
  Result.hinstance := Ahinstance;
  Result.hwnd := Ahwnd;
end;

class function TWGPUSurfaceSourceWindowsHWNDHelper.Init: TWGPUSurfaceSourceWindowsHWND;
begin
  Result := Default(TWGPUSurfaceSourceWindowsHWND);
end;

class function TWGPUSurfaceSourceXCBWindowHelper.Init(Achain: TWGPUChainedStruct; Aconnection: pointer; Awindow: Tuint32_t): TWGPUSurfaceSourceXCBWindow;
begin
  Result.chain := Achain;
  Result.connection := Aconnection;
  Result.window := Awindow;
end;

class function TWGPUSurfaceSourceXCBWindowHelper.Init: TWGPUSurfaceSourceXCBWindow;
begin
  Result := Default(TWGPUSurfaceSourceXCBWindow);
end;

class function TWGPUSurfaceSourceXlibWindowHelper.Init(Achain: TWGPUChainedStruct; Adisplay: pointer; Awindow: Tuint64_t): TWGPUSurfaceSourceXlibWindow;
begin
  Result.chain := Achain;
  Result.display := Adisplay;
  Result.window := Awindow;
end;

class function TWGPUSurfaceSourceXlibWindowHelper.Init: TWGPUSurfaceSourceXlibWindow;
begin
  Result := Default(TWGPUSurfaceSourceXlibWindow);
end;

class function TWGPUSurfaceTextureHelper.Init(AnextInChain: PWGPUChainedStruct; Atexture: TWGPUTexture; Astatus: TWGPUSurfaceGetCurrentTextureStatus): TWGPUSurfaceTexture;
begin
  Result.nextInChain := AnextInChain;
  Result.texture := Atexture;
  Result.status := Astatus;
end;

class function TWGPUSurfaceTextureHelper.Init: TWGPUSurfaceTexture;
begin
  Result := Default(TWGPUSurfaceTexture);
end;

class function TWGPUTexelBufferBindingEntryHelper.Init(Achain: TWGPUChainedStruct; AtexelBufferView: TWGPUTexelBufferView): TWGPUTexelBufferBindingEntry;
begin
  Result.chain := Achain;
  Result.texelBufferView := AtexelBufferView;
end;

class function TWGPUTexelBufferBindingEntryHelper.Init: TWGPUTexelBufferBindingEntry;
begin
  Result := Default(TWGPUTexelBufferBindingEntry);
end;

class function TWGPUTexelBufferBindingLayoutHelper.Init(Achain: TWGPUChainedStruct; Aaccess: TWGPUTexelBufferAccess; Aformat: TWGPUTextureFormat): TWGPUTexelBufferBindingLayout;
begin
  Result.chain := Achain;
  Result.access := Aaccess;
  Result.format := Aformat;
end;

class function TWGPUTexelBufferBindingLayoutHelper.Init: TWGPUTexelBufferBindingLayout;
begin
  Result := Default(TWGPUTexelBufferBindingLayout);
end;

class function TWGPUTexelBufferViewDescriptorHelper.Init(AnextInChain: PWGPUChainedStruct; Alabel: TWGPUStringView; Aformat: TWGPUTextureFormat; Aoffset: Tuint64_t; Asize: Tuint64_t): TWGPUTexelBufferViewDescriptor;
begin
  Result.nextInChain := AnextInChain;
  Result._label := Alabel;
  Result.format := Aformat;
  Result.offset := Aoffset;
  Result.size := Asize;
end;

class function TWGPUTexelBufferViewDescriptorHelper.Init: TWGPUTexelBufferViewDescriptor;
begin
  Result := Default(TWGPUTexelBufferViewDescriptor);
end;

class function TWGPUTexelCopyBufferLayoutHelper.Init(Aoffset: Tuint64_t; AbytesPerRow: Tuint32_t; ArowsPerImage: Tuint32_t): TWGPUTexelCopyBufferLayout;
begin
  Result.offset := Aoffset;
  Result.bytesPerRow := AbytesPerRow;
  Result.rowsPerImage := ArowsPerImage;
end;

class function TWGPUTexelCopyBufferLayoutHelper.Init: TWGPUTexelCopyBufferLayout;
begin
  Result := Default(TWGPUTexelCopyBufferLayout);
end;

class function TWGPUTextureBindingLayoutHelper.Init(AnextInChain: PWGPUChainedStruct; AsampleType: TWGPUTextureSampleType; AviewDimension: TWGPUTextureViewDimension; Amultisampled: TWGPUBool): TWGPUTextureBindingLayout;
begin
  Result.nextInChain := AnextInChain;
  Result.sampleType := AsampleType;
  Result.viewDimension := AviewDimension;
  Result.multisampled := Amultisampled;
end;

class function TWGPUTextureBindingLayoutHelper.Init: TWGPUTextureBindingLayout;
begin
  Result := Default(TWGPUTextureBindingLayout);
end;

class function TWGPUTextureBindingViewDimensionHelper.Init(Achain: TWGPUChainedStruct; AtextureBindingViewDimension: TWGPUTextureViewDimension): TWGPUTextureBindingViewDimension;
begin
  Result.chain := Achain;
  Result.textureBindingViewDimension := AtextureBindingViewDimension;
end;

class function TWGPUTextureBindingViewDimensionHelper.Init: TWGPUTextureBindingViewDimension;
begin
  Result := Default(TWGPUTextureBindingViewDimension);
end;

class function TWGPUTextureComponentSwizzleHelper.Init(Ar: TWGPUComponentSwizzle; Ag: TWGPUComponentSwizzle; Ab: TWGPUComponentSwizzle; Aa: TWGPUComponentSwizzle): TWGPUTextureComponentSwizzle;
begin
  Result.r := Ar;
  Result.g := Ag;
  Result.b := Ab;
  Result.a := Aa;
end;

class function TWGPUTextureComponentSwizzleHelper.Init: TWGPUTextureComponentSwizzle;
begin
  Result := Default(TWGPUTextureComponentSwizzle);
end;

class function TWGPUUsageBindingResourceHelper.Init(AnextInChain: PWGPUChainedStruct; Abuffer: TWGPUBuffer; Atexture: TWGPUTexture): TWGPUUsageBindingResource;
begin
  Result.nextInChain := AnextInChain;
  Result.buffer := Abuffer;
  Result.texture := Atexture;
end;

class function TWGPUUsageBindingResourceHelper.Init: TWGPUUsageBindingResource;
begin
  Result := Default(TWGPUUsageBindingResource);
end;

class function TWGPUVertexAttributeHelper.Init(AnextInChain: PWGPUChainedStruct; Aformat: TWGPUVertexFormat; Aoffset: Tuint64_t; AshaderLocation: Tuint32_t): TWGPUVertexAttribute;
begin
  Result.nextInChain := AnextInChain;
  Result.format := Aformat;
  Result.offset := Aoffset;
  Result.shaderLocation := AshaderLocation;
end;

class function TWGPUVertexAttributeHelper.Init: TWGPUVertexAttribute;
begin
  Result := Default(TWGPUVertexAttribute);
end;

class function TWGPUYCbCrVkDescriptorHelper.Init(Achain: TWGPUChainedStruct; AvkFormat: Tuint32_t; AvkYCbCrModel: Tuint32_t; AvkYCbCrRange: Tuint32_t; AvkComponentSwizzleRed: Tuint32_t; AvkComponentSwizzleGreen: Tuint32_t; AvkComponentSwizzleBlue: Tuint32_t;
  AvkComponentSwizzleAlpha: Tuint32_t; AvkXChromaOffset: Tuint32_t; AvkYChromaOffset: Tuint32_t; AvkChromaFilter: TWGPUFilterMode; AforceExplicitReconstruction: TWGPUBool; AexternalFormat: Tuint64_t): TWGPUYCbCrVkDescriptor;
begin
  Result.chain := Achain;
  Result.vkFormat := AvkFormat;
  Result.vkYCbCrModel := AvkYCbCrModel;
  Result.vkYCbCrRange := AvkYCbCrRange;
  Result.vkComponentSwizzleRed := AvkComponentSwizzleRed;
  Result.vkComponentSwizzleGreen := AvkComponentSwizzleGreen;
  Result.vkComponentSwizzleBlue := AvkComponentSwizzleBlue;
  Result.vkComponentSwizzleAlpha := AvkComponentSwizzleAlpha;
  Result.vkXChromaOffset := AvkXChromaOffset;
  Result.vkYChromaOffset := AvkYChromaOffset;
  Result.vkChromaFilter := AvkChromaFilter;
  Result.forceExplicitReconstruction := AforceExplicitReconstruction;
  Result.externalFormat := AexternalFormat;
end;

class function TWGPUYCbCrVkDescriptorHelper.Init: TWGPUYCbCrVkDescriptor;
begin
  Result := Default(TWGPUYCbCrVkDescriptor);
end;

class function TWGPUAdapterPropertiesMemoryHeapsHelper.Init(Achain: TWGPUChainedStruct; AheapCount: Tsize_t; AheapInfo: PWGPUMemoryHeapInfo): TWGPUAdapterPropertiesMemoryHeaps;
begin
  Result.chain := Achain;
  Result.heapCount := AheapCount;
  Result.heapInfo := AheapInfo;
end;

class function TWGPUAdapterPropertiesMemoryHeapsHelper.Init: TWGPUAdapterPropertiesMemoryHeaps;
begin
  Result := Default(TWGPUAdapterPropertiesMemoryHeaps);
end;

class function TWGPUAdapterPropertiesSubgroupMatrixConfigsHelper.Init(Achain: TWGPUChainedStruct; AconfigCount: Tsize_t; Aconfigs: PWGPUSubgroupMatrixConfig): TWGPUAdapterPropertiesSubgroupMatrixConfigs;
begin
  Result.chain := Achain;
  Result.configCount := AconfigCount;
  Result.configs := Aconfigs;
end;

class function TWGPUAdapterPropertiesSubgroupMatrixConfigsHelper.Init: TWGPUAdapterPropertiesSubgroupMatrixConfigs;
begin
  Result := Default(TWGPUAdapterPropertiesSubgroupMatrixConfigs);
end;

class function TWGPUAHardwareBufferPropertiesHelper.Init(AyCbCrInfo: TWGPUYCbCrVkDescriptor): TWGPUAHardwareBufferProperties;
begin
  Result.yCbCrInfo := AyCbCrInfo;
end;

class function TWGPUAHardwareBufferPropertiesHelper.Init: TWGPUAHardwareBufferProperties;
begin
  Result := Default(TWGPUAHardwareBufferProperties);
end;

class function TWGPUBindGroupEntryHelper.Init(AnextInChain: PWGPUChainedStruct; Abinding: Tuint32_t; Abuffer: TWGPUBuffer; Aoffset: Tuint64_t; Asize: Tuint64_t; Asampler: TWGPUSampler; AtextureView: TWGPUTextureView): TWGPUBindGroupEntry;
begin
  Result.nextInChain := AnextInChain;
  Result.binding := Abinding;
  Result.buffer := Abuffer;
  Result.offset := Aoffset;
  Result.size := Asize;
  Result.sampler := Asampler;
  Result.textureView := AtextureView;
end;

class function TWGPUBindGroupEntryHelper.Init: TWGPUBindGroupEntry;
begin
  Result := Default(TWGPUBindGroupEntry);
end;

class function TWGPUBindGroupLayoutEntryHelper.Init(AnextInChain: PWGPUChainedStruct; Abinding: Tuint32_t; Avisibility: TWGPUShaderStage; AbindingArraySize: Tuint32_t; Abuffer: TWGPUBufferBindingLayout; Asampler: TWGPUSamplerBindingLayout;
  Atexture: TWGPUTextureBindingLayout; AstorageTexture: TWGPUStorageTextureBindingLayout): TWGPUBindGroupLayoutEntry;
begin
  Result.nextInChain := AnextInChain;
  Result.binding := Abinding;
  Result.visibility := Avisibility;
  Result.bindingArraySize := AbindingArraySize;
  Result.buffer := Abuffer;
  Result.sampler := Asampler;
  Result.texture := Atexture;
  Result.storageTexture := AstorageTexture;
end;

class function TWGPUBindGroupLayoutEntryHelper.Init: TWGPUBindGroupLayoutEntry;
begin
  Result := Default(TWGPUBindGroupLayoutEntry);
end;

class function TWGPUBlendStateHelper.Init(Acolor: TWGPUBlendComponent; Aalpha: TWGPUBlendComponent): TWGPUBlendState;
begin
  Result.color := Acolor;
  Result.alpha := Aalpha;
end;

class function TWGPUBlendStateHelper.Init: TWGPUBlendState;
begin
  Result := Default(TWGPUBlendState);
end;

class function TWGPUBufferDescriptorHelper.Init(AnextInChain: PWGPUChainedStruct; Alabel: TWGPUStringView; Ausage: TWGPUBufferUsage; Asize: Tuint64_t; AmappedAtCreation: TWGPUBool): TWGPUBufferDescriptor;
begin
  Result.nextInChain := AnextInChain;
  Result._label := Alabel;
  Result.usage := Ausage;
  Result.size := Asize;
  Result.mappedAtCreation := AmappedAtCreation;
end;

class function TWGPUBufferDescriptorHelper.Init: TWGPUBufferDescriptor;
begin
  Result := Default(TWGPUBufferDescriptor);
end;

class function TWGPUCommandEncoderDescriptorHelper.Init(AnextInChain: PWGPUChainedStruct; Alabel: TWGPUStringView): TWGPUCommandEncoderDescriptor;
begin
  Result.nextInChain := AnextInChain;
  Result._label := Alabel;
end;

class function TWGPUCommandEncoderDescriptorHelper.Init: TWGPUCommandEncoderDescriptor;
begin
  Result := Default(TWGPUCommandEncoderDescriptor);
end;

class function TWGPUCompilationMessageHelper.Init(AnextInChain: PWGPUChainedStruct; Amessage: TWGPUStringView; Atype: TWGPUCompilationMessageType; AlineNum: Tuint64_t; AlinePos: Tuint64_t; Aoffset: Tuint64_t; Alength: Tuint64_t): TWGPUCompilationMessage;
begin
  Result.nextInChain := AnextInChain;
  Result.message := Amessage;
  Result._type := Atype;
  Result.lineNum := AlineNum;
  Result.linePos := AlinePos;
  Result.offset := Aoffset;
  Result.length := Alength;
end;

class function TWGPUCompilationMessageHelper.Init: TWGPUCompilationMessage;
begin
  Result := Default(TWGPUCompilationMessage);
end;

class function TWGPUComputePassDescriptorHelper.Init(AnextInChain: PWGPUChainedStruct; Alabel: TWGPUStringView; AtimestampWrites: PWGPUPassTimestampWrites): TWGPUComputePassDescriptor;
begin
  Result.nextInChain := AnextInChain;
  Result._label := Alabel;
  Result.timestampWrites := AtimestampWrites;
end;

class function TWGPUComputePassDescriptorHelper.Init: TWGPUComputePassDescriptor;
begin
  Result := Default(TWGPUComputePassDescriptor);
end;

class function TWGPUComputeStateHelper.Init(AnextInChain: PWGPUChainedStruct; Amodule: TWGPUShaderModule; AentryPoint: TWGPUStringView; AconstantCount: Tsize_t; Aconstants: PWGPUConstantEntry): TWGPUComputeState;
begin
  Result.nextInChain := AnextInChain;
  Result.module := Amodule;
  Result.entryPoint := AentryPoint;
  Result.constantCount := AconstantCount;
  Result.constants := Aconstants;
end;

class function TWGPUComputeStateHelper.Init: TWGPUComputeState;
begin
  Result := Default(TWGPUComputeState);
end;

class function TWGPUDawnDrmFormatCapabilitiesHelper.Init(Achain: TWGPUChainedStruct; ApropertiesCount: Tsize_t; Aproperties: PWGPUDawnDrmFormatProperties): TWGPUDawnDrmFormatCapabilities;
begin
  Result.chain := Achain;
  Result.propertiesCount := ApropertiesCount;
  Result.properties := Aproperties;
end;

class function TWGPUDawnDrmFormatCapabilitiesHelper.Init: TWGPUDawnDrmFormatCapabilities;
begin
  Result := Default(TWGPUDawnDrmFormatCapabilities);
end;

class function TWGPUDepthStencilStateHelper.Init(AnextInChain: PWGPUChainedStruct; Aformat: TWGPUTextureFormat; AdepthWriteEnabled: TWGPUOptionalBool; AdepthCompare: TWGPUCompareFunction; AstencilFront: TWGPUStencilFaceState; AstencilBack: TWGPUStencilFaceState;
  AstencilReadMask: Tuint32_t; AstencilWriteMask: Tuint32_t; AdepthBias: Tint32_t; AdepthBiasSlopeScale: single; AdepthBiasClamp: single): TWGPUDepthStencilState;
begin
  Result.nextInChain := AnextInChain;
  Result.format := Aformat;
  Result.depthWriteEnabled := AdepthWriteEnabled;
  Result.depthCompare := AdepthCompare;
  Result.stencilFront := AstencilFront;
  Result.stencilBack := AstencilBack;
  Result.stencilReadMask := AstencilReadMask;
  Result.stencilWriteMask := AstencilWriteMask;
  Result.depthBias := AdepthBias;
  Result.depthBiasSlopeScale := AdepthBiasSlopeScale;
  Result.depthBiasClamp := AdepthBiasClamp;
end;

class function TWGPUDepthStencilStateHelper.Init: TWGPUDepthStencilState;
begin
  Result := Default(TWGPUDepthStencilState);
end;

class function TWGPUExternalTextureDescriptorHelper.Init(AnextInChain: PWGPUChainedStruct; Alabel: TWGPUStringView; Aplane0: TWGPUTextureView; Aplane1: TWGPUTextureView; AcropOrigin: TWGPUOrigin2D; AcropSize: TWGPUExtent2D; AapparentSize: TWGPUExtent2D;
  AdoYuvToRgbConversionOnly: TWGPUBool; AyuvToRgbConversionMatrix: Psingle; AsrcTransferFunctionParameters: Psingle; AdstTransferFunctionParameters: Psingle; AgamutConversionMatrix: Psingle; Amirrored: TWGPUBool; Arotation: TWGPUExternalTextureRotation): TWGPUExternalTextureDescriptor;
begin
  Result.nextInChain := AnextInChain;
  Result._label := Alabel;
  Result.plane0 := Aplane0;
  Result.plane1 := Aplane1;
  Result.cropOrigin := AcropOrigin;
  Result.cropSize := AcropSize;
  Result.apparentSize := AapparentSize;
  Result.doYuvToRgbConversionOnly := AdoYuvToRgbConversionOnly;
  Result.yuvToRgbConversionMatrix := AyuvToRgbConversionMatrix;
  Result.srcTransferFunctionParameters := AsrcTransferFunctionParameters;
  Result.dstTransferFunctionParameters := AdstTransferFunctionParameters;
  Result.gamutConversionMatrix := AgamutConversionMatrix;
  Result.mirrored := Amirrored;
  Result.rotation := Arotation;
end;

class function TWGPUExternalTextureDescriptorHelper.Init: TWGPUExternalTextureDescriptor;
begin
  Result := Default(TWGPUExternalTextureDescriptor);
end;

class function TWGPUFutureWaitInfoHelper.Init(Afuture: TWGPUFuture; Acompleted: TWGPUBool): TWGPUFutureWaitInfo;
begin
  Result.future := Afuture;
  Result.completed := Acompleted;
end;

class function TWGPUFutureWaitInfoHelper.Init: TWGPUFutureWaitInfo;
begin
  Result := Default(TWGPUFutureWaitInfo);
end;

class function TWGPUImageCopyExternalTextureHelper.Init(AnextInChain: PWGPUChainedStruct; AexternalTexture: TWGPUExternalTexture; Aorigin: TWGPUOrigin3D; AnaturalSize: TWGPUExtent2D): TWGPUImageCopyExternalTexture;
begin
  Result.nextInChain := AnextInChain;
  Result.externalTexture := AexternalTexture;
  Result.origin := Aorigin;
  Result.naturalSize := AnaturalSize;
end;

class function TWGPUImageCopyExternalTextureHelper.Init: TWGPUImageCopyExternalTexture;
begin
  Result := Default(TWGPUImageCopyExternalTexture);
end;

class function TWGPUInstanceDescriptorHelper.Init(AnextInChain: PWGPUChainedStruct; ArequiredFeatureCount: Tsize_t; ArequiredFeatures: PWGPUInstanceFeatureName; ArequiredLimits: PWGPUInstanceLimits): TWGPUInstanceDescriptor;
begin
  Result.nextInChain := AnextInChain;
  Result.requiredFeatureCount := ArequiredFeatureCount;
  Result.requiredFeatures := ArequiredFeatures;
  Result.requiredLimits := ArequiredLimits;
end;

class function TWGPUInstanceDescriptorHelper.Init: TWGPUInstanceDescriptor;
begin
  Result := Default(TWGPUInstanceDescriptor);
end;

class function TWGPULimitsHelper.Init(AnextInChain: PWGPUChainedStruct; AmaxTextureDimension1D: Tuint32_t; AmaxTextureDimension2D: Tuint32_t; AmaxTextureDimension3D: Tuint32_t; AmaxTextureArrayLayers: Tuint32_t; AmaxBindGroups: Tuint32_t;
  AmaxBindGroupsPlusVertexBuffers: Tuint32_t; AmaxBindingsPerBindGroup: Tuint32_t; AmaxDynamicUniformBuffersPerPipelineLayout: Tuint32_t; AmaxDynamicStorageBuffersPerPipelineLayout: Tuint32_t; AmaxSampledTexturesPerShaderStage: Tuint32_t;
  AmaxSamplersPerShaderStage: Tuint32_t; AmaxStorageBuffersPerShaderStage: Tuint32_t; AmaxStorageTexturesPerShaderStage: Tuint32_t; AmaxUniformBuffersPerShaderStage: Tuint32_t; AmaxUniformBufferBindingSize: Tuint64_t; AmaxStorageBufferBindingSize: Tuint64_t;
  AminUniformBufferOffsetAlignment: Tuint32_t; AminStorageBufferOffsetAlignment: Tuint32_t; AmaxVertexBuffers: Tuint32_t; AmaxBufferSize: Tuint64_t; AmaxVertexAttributes: Tuint32_t; AmaxVertexBufferArrayStride: Tuint32_t; AmaxInterStageShaderVariables: Tuint32_t;
  AmaxColorAttachments: Tuint32_t; AmaxColorAttachmentBytesPerSample: Tuint32_t; AmaxComputeWorkgroupStorageSize: Tuint32_t; AmaxComputeInvocationsPerWorkgroup: Tuint32_t; AmaxComputeWorkgroupSizeX: Tuint32_t; AmaxComputeWorkgroupSizeY: Tuint32_t;
  AmaxComputeWorkgroupSizeZ: Tuint32_t; AmaxComputeWorkgroupsPerDimension: Tuint32_t; AmaxImmediateSize: Tuint32_t): TWGPULimits;
begin
  Result.nextInChain := AnextInChain;
  Result.maxTextureDimension1D := AmaxTextureDimension1D;
  Result.maxTextureDimension2D := AmaxTextureDimension2D;
  Result.maxTextureDimension3D := AmaxTextureDimension3D;
  Result.maxTextureArrayLayers := AmaxTextureArrayLayers;
  Result.maxBindGroups := AmaxBindGroups;
  Result.maxBindGroupsPlusVertexBuffers := AmaxBindGroupsPlusVertexBuffers;
  Result.maxBindingsPerBindGroup := AmaxBindingsPerBindGroup;
  Result.maxDynamicUniformBuffersPerPipelineLayout := AmaxDynamicUniformBuffersPerPipelineLayout;
  Result.maxDynamicStorageBuffersPerPipelineLayout := AmaxDynamicStorageBuffersPerPipelineLayout;
  Result.maxSampledTexturesPerShaderStage := AmaxSampledTexturesPerShaderStage;
  Result.maxSamplersPerShaderStage := AmaxSamplersPerShaderStage;
  Result.maxStorageBuffersPerShaderStage := AmaxStorageBuffersPerShaderStage;
  Result.maxStorageTexturesPerShaderStage := AmaxStorageTexturesPerShaderStage;
  Result.maxUniformBuffersPerShaderStage := AmaxUniformBuffersPerShaderStage;
  Result.maxUniformBufferBindingSize := AmaxUniformBufferBindingSize;
  Result.maxStorageBufferBindingSize := AmaxStorageBufferBindingSize;
  Result.minUniformBufferOffsetAlignment := AminUniformBufferOffsetAlignment;
  Result.minStorageBufferOffsetAlignment := AminStorageBufferOffsetAlignment;
  Result.maxVertexBuffers := AmaxVertexBuffers;
  Result.maxBufferSize := AmaxBufferSize;
  Result.maxVertexAttributes := AmaxVertexAttributes;
  Result.maxVertexBufferArrayStride := AmaxVertexBufferArrayStride;
  Result.maxInterStageShaderVariables := AmaxInterStageShaderVariables;
  Result.maxColorAttachments := AmaxColorAttachments;
  Result.maxColorAttachmentBytesPerSample := AmaxColorAttachmentBytesPerSample;
  Result.maxComputeWorkgroupStorageSize := AmaxComputeWorkgroupStorageSize;
  Result.maxComputeInvocationsPerWorkgroup := AmaxComputeInvocationsPerWorkgroup;
  Result.maxComputeWorkgroupSizeX := AmaxComputeWorkgroupSizeX;
  Result.maxComputeWorkgroupSizeY := AmaxComputeWorkgroupSizeY;
  Result.maxComputeWorkgroupSizeZ := AmaxComputeWorkgroupSizeZ;
  Result.maxComputeWorkgroupsPerDimension := AmaxComputeWorkgroupsPerDimension;
  Result.maxImmediateSize := AmaxImmediateSize;
end;

class function TWGPULimitsHelper.Init: TWGPULimits;
begin
  Result := Default(TWGPULimits);
end;

class function TWGPUPipelineLayoutPixelLocalStorageHelper.Init(Achain: TWGPUChainedStruct; AtotalPixelLocalStorageSize: Tuint64_t; AstorageAttachmentCount: Tsize_t; AstorageAttachments: PWGPUPipelineLayoutStorageAttachment): TWGPUPipelineLayoutPixelLocalStorage;
begin
  Result.chain := Achain;
  Result.totalPixelLocalStorageSize := AtotalPixelLocalStorageSize;
  Result.storageAttachmentCount := AstorageAttachmentCount;
  Result.storageAttachments := AstorageAttachments;
end;

class function TWGPUPipelineLayoutPixelLocalStorageHelper.Init: TWGPUPipelineLayoutPixelLocalStorage;
begin
  Result := Default(TWGPUPipelineLayoutPixelLocalStorage);
end;

class function TWGPURenderBundleEncoderDescriptorHelper.Init(AnextInChain: PWGPUChainedStruct; Alabel: TWGPUStringView; AcolorFormatCount: Tsize_t; AcolorFormats: PWGPUTextureFormat; AdepthStencilFormat: TWGPUTextureFormat; AsampleCount: Tuint32_t; AdepthReadOnly: TWGPUBool; AstencilReadOnly: TWGPUBool): TWGPURenderBundleEncoderDescriptor;
begin
  Result.nextInChain := AnextInChain;
  Result._label := Alabel;
  Result.colorFormatCount := AcolorFormatCount;
  Result.colorFormats := AcolorFormats;
  Result.depthStencilFormat := AdepthStencilFormat;
  Result.sampleCount := AsampleCount;
  Result.depthReadOnly := AdepthReadOnly;
  Result.stencilReadOnly := AstencilReadOnly;
end;

class function TWGPURenderBundleEncoderDescriptorHelper.Init: TWGPURenderBundleEncoderDescriptor;
begin
  Result := Default(TWGPURenderBundleEncoderDescriptor);
end;

class function TWGPURenderPassColorAttachmentHelper.Init(AnextInChain: PWGPUChainedStruct; Aview: TWGPUTextureView; AdepthSlice: Tuint32_t; AresolveTarget: TWGPUTextureView; AloadOp: TWGPULoadOp; AstoreOp: TWGPUStoreOp; AclearValue: TWGPUColor): TWGPURenderPassColorAttachment;
begin
  Result.nextInChain := AnextInChain;
  Result.view := Aview;
  Result.depthSlice := AdepthSlice;
  Result.resolveTarget := AresolveTarget;
  Result.loadOp := AloadOp;
  Result.storeOp := AstoreOp;
  Result.clearValue := AclearValue;
end;

class function TWGPURenderPassColorAttachmentHelper.Init: TWGPURenderPassColorAttachment;
begin
  Result := Default(TWGPURenderPassColorAttachment);
end;

class function TWGPURenderPassRenderAreaRectHelper.Init(Achain: TWGPUChainedStruct; Aorigin: TWGPUOrigin2D; Asize: TWGPUExtent2D): TWGPURenderPassRenderAreaRect;
begin
  Result.chain := Achain;
  Result.origin := Aorigin;
  Result.size := Asize;
end;

class function TWGPURenderPassRenderAreaRectHelper.Init: TWGPURenderPassRenderAreaRect;
begin
  Result := Default(TWGPURenderPassRenderAreaRect);
end;

class function TWGPURenderPassStorageAttachmentHelper.Init(AnextInChain: PWGPUChainedStruct; Aoffset: Tuint64_t; Astorage: TWGPUTextureView; AloadOp: TWGPULoadOp; AstoreOp: TWGPUStoreOp; AclearValue: TWGPUColor): TWGPURenderPassStorageAttachment;
begin
  Result.nextInChain := AnextInChain;
  Result.offset := Aoffset;
  Result.storage := Astorage;
  Result.loadOp := AloadOp;
  Result.storeOp := AstoreOp;
  Result.clearValue := AclearValue;
end;

class function TWGPURenderPassStorageAttachmentHelper.Init: TWGPURenderPassStorageAttachment;
begin
  Result := Default(TWGPURenderPassStorageAttachment);
end;

class function TWGPURequestAdapterOptionsHelper.Init(AnextInChain: PWGPUChainedStruct; AfeatureLevel: TWGPUFeatureLevel; ApowerPreference: TWGPUPowerPreference; AforceFallbackAdapter: TWGPUBool; AbackendType: TWGPUBackendType; AcompatibleSurface: TWGPUSurface): TWGPURequestAdapterOptions;
begin
  Result.nextInChain := AnextInChain;
  Result.featureLevel := AfeatureLevel;
  Result.powerPreference := ApowerPreference;
  Result.forceFallbackAdapter := AforceFallbackAdapter;
  Result.backendType := AbackendType;
  Result.compatibleSurface := AcompatibleSurface;
end;

class function TWGPURequestAdapterOptionsHelper.Init: TWGPURequestAdapterOptions;
begin
  Result := Default(TWGPURequestAdapterOptions);
end;

class function TWGPUSamplerDescriptorHelper.Init(AnextInChain: PWGPUChainedStruct; Alabel: TWGPUStringView; AaddressModeU: TWGPUAddressMode; AaddressModeV: TWGPUAddressMode; AaddressModeW: TWGPUAddressMode; AmagFilter: TWGPUFilterMode;
  AminFilter: TWGPUFilterMode; AmipmapFilter: TWGPUMipmapFilterMode; AlodMinClamp: single; AlodMaxClamp: single; Acompare: TWGPUCompareFunction; AmaxAnisotropy: Tuint16_t): TWGPUSamplerDescriptor;
begin
  Result.nextInChain := AnextInChain;
  Result._label := Alabel;
  Result.addressModeU := AaddressModeU;
  Result.addressModeV := AaddressModeV;
  Result.addressModeW := AaddressModeW;
  Result.magFilter := AmagFilter;
  Result.minFilter := AminFilter;
  Result.mipmapFilter := AmipmapFilter;
  Result.lodMinClamp := AlodMinClamp;
  Result.lodMaxClamp := AlodMaxClamp;
  Result.compare := Acompare;
  Result.maxAnisotropy := AmaxAnisotropy;
end;

class function TWGPUSamplerDescriptorHelper.Init: TWGPUSamplerDescriptor;
begin
  Result := Default(TWGPUSamplerDescriptor);
end;

class function TWGPUShaderModuleDescriptorHelper.Init(AnextInChain: PWGPUChainedStruct; Alabel: TWGPUStringView): TWGPUShaderModuleDescriptor;
begin
  Result.nextInChain := AnextInChain;
  Result._label := Alabel;
end;

class function TWGPUShaderModuleDescriptorHelper.Init: TWGPUShaderModuleDescriptor;
begin
  Result := Default(TWGPUShaderModuleDescriptor);
end;

class function TWGPUSharedBufferMemoryDescriptorHelper.Init(AnextInChain: PWGPUChainedStruct; Alabel: TWGPUStringView): TWGPUSharedBufferMemoryDescriptor;
begin
  Result.nextInChain := AnextInChain;
  Result._label := Alabel;
end;

class function TWGPUSharedBufferMemoryDescriptorHelper.Init: TWGPUSharedBufferMemoryDescriptor;
begin
  Result := Default(TWGPUSharedBufferMemoryDescriptor);
end;

class function TWGPUSharedFenceDescriptorHelper.Init(AnextInChain: PWGPUChainedStruct; Alabel: TWGPUStringView): TWGPUSharedFenceDescriptor;
begin
  Result.nextInChain := AnextInChain;
  Result._label := Alabel;
end;

class function TWGPUSharedFenceDescriptorHelper.Init: TWGPUSharedFenceDescriptor;
begin
  Result := Default(TWGPUSharedFenceDescriptor);
end;

class function TWGPUSharedFenceExportInfoHelper.Init(AnextInChain: PWGPUChainedStruct; Atype: TWGPUSharedFenceType): TWGPUSharedFenceExportInfo;
begin
  Result.nextInChain := AnextInChain;
  Result._type := Atype;
end;

class function TWGPUSharedFenceExportInfoHelper.Init: TWGPUSharedFenceExportInfo;
begin
  Result := Default(TWGPUSharedFenceExportInfo);
end;

class function TWGPUSharedTextureMemoryAHardwareBufferPropertiesHelper.Init(Achain: TWGPUChainedStruct; AyCbCrInfo: TWGPUYCbCrVkDescriptor): TWGPUSharedTextureMemoryAHardwareBufferProperties;
begin
  Result.chain := Achain;
  Result.yCbCrInfo := AyCbCrInfo;
end;

class function TWGPUSharedTextureMemoryAHardwareBufferPropertiesHelper.Init: TWGPUSharedTextureMemoryAHardwareBufferProperties;
begin
  Result := Default(TWGPUSharedTextureMemoryAHardwareBufferProperties);
end;

class function TWGPUSharedTextureMemoryBeginAccessDescriptorHelper.Init(AnextInChain: PWGPUChainedStruct; AconcurrentRead: TWGPUBool; Ainitialized: TWGPUBool; AfenceCount: Tsize_t; Afences: PWGPUSharedFence; AsignaledValueCount: Tsize_t; AsignaledValues: Puint64_t): TWGPUSharedTextureMemoryBeginAccessDescriptor;
begin
  Result.nextInChain := AnextInChain;
  Result.concurrentRead := AconcurrentRead;
  Result.initialized := Ainitialized;
  Result.fenceCount := AfenceCount;
  Result.fences := Afences;
  Result.signaledValueCount := AsignaledValueCount;
  Result.signaledValues := AsignaledValues;
end;

class function TWGPUSharedTextureMemoryBeginAccessDescriptorHelper.Init: TWGPUSharedTextureMemoryBeginAccessDescriptor;
begin
  Result := Default(TWGPUSharedTextureMemoryBeginAccessDescriptor);
end;

class function TWGPUSharedTextureMemoryDmaBufDescriptorHelper.Init(Achain: TWGPUChainedStruct; Asize: TWGPUExtent3D; AdrmFormat: Tuint32_t; AdrmModifier: Tuint64_t; AplaneCount: Tsize_t; Aplanes: PWGPUSharedTextureMemoryDmaBufPlane): TWGPUSharedTextureMemoryDmaBufDescriptor;
begin
  Result.chain := Achain;
  Result.size := Asize;
  Result.drmFormat := AdrmFormat;
  Result.drmModifier := AdrmModifier;
  Result.planeCount := AplaneCount;
  Result.planes := Aplanes;
end;

class function TWGPUSharedTextureMemoryDmaBufDescriptorHelper.Init: TWGPUSharedTextureMemoryDmaBufDescriptor;
begin
  Result := Default(TWGPUSharedTextureMemoryDmaBufDescriptor);
end;

class function TWGPUSharedTextureMemoryMetalEndAccessStateHelper.Init(Achain: TWGPUChainedStruct; AcommandsScheduledFuture: TWGPUFuture): TWGPUSharedTextureMemoryMetalEndAccessState;
begin
  Result.chain := Achain;
  Result.commandsScheduledFuture := AcommandsScheduledFuture;
end;

class function TWGPUSharedTextureMemoryMetalEndAccessStateHelper.Init: TWGPUSharedTextureMemoryMetalEndAccessState;
begin
  Result := Default(TWGPUSharedTextureMemoryMetalEndAccessState);
end;

class function TWGPUSurfaceDescriptorHelper.Init(AnextInChain: PWGPUChainedStruct; Alabel: TWGPUStringView): TWGPUSurfaceDescriptor;
begin
  Result.nextInChain := AnextInChain;
  Result._label := Alabel;
end;

class function TWGPUSurfaceDescriptorHelper.Init: TWGPUSurfaceDescriptor;
begin
  Result := Default(TWGPUSurfaceDescriptor);
end;

class function TWGPUTexelCopyBufferInfoHelper.Init(Alayout: TWGPUTexelCopyBufferLayout; Abuffer: TWGPUBuffer): TWGPUTexelCopyBufferInfo;
begin
  Result.layout := Alayout;
  Result.buffer := Abuffer;
end;

class function TWGPUTexelCopyBufferInfoHelper.Init: TWGPUTexelCopyBufferInfo;
begin
  Result := Default(TWGPUTexelCopyBufferInfo);
end;

class function TWGPUTexelCopyTextureInfoHelper.Init(Atexture: TWGPUTexture; AmipLevel: Tuint32_t; Aorigin: TWGPUOrigin3D; Aaspect: TWGPUTextureAspect): TWGPUTexelCopyTextureInfo;
begin
  Result.texture := Atexture;
  Result.mipLevel := AmipLevel;
  Result.origin := Aorigin;
  Result.aspect := Aaspect;
end;

class function TWGPUTexelCopyTextureInfoHelper.Init: TWGPUTexelCopyTextureInfo;
begin
  Result := Default(TWGPUTexelCopyTextureInfo);
end;

class function TWGPUTextureComponentSwizzleDescriptorHelper.Init(Achain: TWGPUChainedStruct; Aswizzle: TWGPUTextureComponentSwizzle): TWGPUTextureComponentSwizzleDescriptor;
begin
  Result.chain := Achain;
  Result.swizzle := Aswizzle;
end;

class function TWGPUTextureComponentSwizzleDescriptorHelper.Init: TWGPUTextureComponentSwizzleDescriptor;
begin
  Result := Default(TWGPUTextureComponentSwizzleDescriptor);
end;

class function TWGPUTextureDescriptorHelper.Init(AnextInChain: PWGPUChainedStruct; Alabel: TWGPUStringView; Ausage: TWGPUTextureUsage; Adimension: TWGPUTextureDimension; Asize: TWGPUExtent3D; Aformat: TWGPUTextureFormat; AmipLevelCount: Tuint32_t;
  AsampleCount: Tuint32_t; AviewFormatCount: Tsize_t; AviewFormats: PWGPUTextureFormat): TWGPUTextureDescriptor;
begin
  Result.nextInChain := AnextInChain;
  Result._label := Alabel;
  Result.usage := Ausage;
  Result.dimension := Adimension;
  Result.size := Asize;
  Result.format := Aformat;
  Result.mipLevelCount := AmipLevelCount;
  Result.sampleCount := AsampleCount;
  Result.viewFormatCount := AviewFormatCount;
  Result.viewFormats := AviewFormats;
end;

class function TWGPUTextureDescriptorHelper.Init: TWGPUTextureDescriptor;
begin
  Result := Default(TWGPUTextureDescriptor);
end;

class function TWGPUVertexBufferLayoutHelper.Init(AnextInChain: PWGPUChainedStruct; AstepMode: TWGPUVertexStepMode; AarrayStride: Tuint64_t; AattributeCount: Tsize_t; Aattributes: PWGPUVertexAttribute): TWGPUVertexBufferLayout;
begin
  Result.nextInChain := AnextInChain;
  Result.stepMode := AstepMode;
  Result.arrayStride := AarrayStride;
  Result.attributeCount := AattributeCount;
  Result.attributes := Aattributes;
end;

class function TWGPUVertexBufferLayoutHelper.Init: TWGPUVertexBufferLayout;
begin
  Result := Default(TWGPUVertexBufferLayout);
end;

class function TWGPUAdapterInfoHelper.Init(AnextInChain: PWGPUChainedStruct; Avendor: TWGPUStringView; Aarchitecture: TWGPUStringView; Adevice: TWGPUStringView; Adescription: TWGPUStringView; AbackendType: TWGPUBackendType; AadapterType: TWGPUAdapterType;
  AvendorID: Tuint32_t; AdeviceID: Tuint32_t; AsubgroupMinSize: Tuint32_t; AsubgroupMaxSize: Tuint32_t): TWGPUAdapterInfo;
begin
  Result.nextInChain := AnextInChain;
  Result.vendor := Avendor;
  Result.architecture := Aarchitecture;
  Result.device := Adevice;
  Result.description := Adescription;
  Result.backendType := AbackendType;
  Result.adapterType := AadapterType;
  Result.vendorID := AvendorID;
  Result.deviceID := AdeviceID;
  Result.subgroupMinSize := AsubgroupMinSize;
  Result.subgroupMaxSize := AsubgroupMaxSize;
end;

class function TWGPUAdapterInfoHelper.Init: TWGPUAdapterInfo;
begin
  Result := Default(TWGPUAdapterInfo);
end;

class function TWGPUBindGroupDescriptorHelper.Init(AnextInChain: PWGPUChainedStruct; Alabel: TWGPUStringView; Alayout: TWGPUBindGroupLayout; AentryCount: Tsize_t; Aentries: PWGPUBindGroupEntry): TWGPUBindGroupDescriptor;
begin
  Result.nextInChain := AnextInChain;
  Result._label := Alabel;
  Result.layout := Alayout;
  Result.entryCount := AentryCount;
  Result.entries := Aentries;
end;

class function TWGPUBindGroupDescriptorHelper.Init: TWGPUBindGroupDescriptor;
begin
  Result := Default(TWGPUBindGroupDescriptor);
end;

class function TWGPUBindGroupLayoutDescriptorHelper.Init(AnextInChain: PWGPUChainedStruct; Alabel: TWGPUStringView; AentryCount: Tsize_t; Aentries: PWGPUBindGroupLayoutEntry): TWGPUBindGroupLayoutDescriptor;
begin
  Result.nextInChain := AnextInChain;
  Result._label := Alabel;
  Result.entryCount := AentryCount;
  Result.entries := Aentries;
end;

class function TWGPUBindGroupLayoutDescriptorHelper.Init: TWGPUBindGroupLayoutDescriptor;
begin
  Result := Default(TWGPUBindGroupLayoutDescriptor);
end;

class function TWGPUColorTargetStateHelper.Init(AnextInChain: PWGPUChainedStruct; Aformat: TWGPUTextureFormat; Ablend: PWGPUBlendState; AwriteMask: TWGPUColorWriteMask): TWGPUColorTargetState;
begin
  Result.nextInChain := AnextInChain;
  Result.format := Aformat;
  Result.blend := Ablend;
  Result.writeMask := AwriteMask;
end;

class function TWGPUColorTargetStateHelper.Init: TWGPUColorTargetState;
begin
  Result := Default(TWGPUColorTargetState);
end;

class function TWGPUCompilationInfoHelper.Init(AnextInChain: PWGPUChainedStruct; AmessageCount: Tsize_t; Amessages: PWGPUCompilationMessage): TWGPUCompilationInfo;
begin
  Result.nextInChain := AnextInChain;
  Result.messageCount := AmessageCount;
  Result.messages := Amessages;
end;

class function TWGPUCompilationInfoHelper.Init: TWGPUCompilationInfo;
begin
  Result := Default(TWGPUCompilationInfo);
end;

class function TWGPUComputePipelineDescriptorHelper.Init(AnextInChain: PWGPUChainedStruct; Alabel: TWGPUStringView; Alayout: TWGPUPipelineLayout; Acompute: TWGPUComputeState): TWGPUComputePipelineDescriptor;
begin
  Result.nextInChain := AnextInChain;
  Result._label := Alabel;
  Result.layout := Alayout;
  Result.compute := Acompute;
end;

class function TWGPUComputePipelineDescriptorHelper.Init: TWGPUComputePipelineDescriptor;
begin
  Result := Default(TWGPUComputePipelineDescriptor);
end;

class function TWGPUDawnFormatCapabilitiesHelper.Init(AnextInChain: PWGPUChainedStruct): TWGPUDawnFormatCapabilities;
begin
  Result.nextInChain := AnextInChain;
end;

class function TWGPUDawnFormatCapabilitiesHelper.Init: TWGPUDawnFormatCapabilities;
begin
  Result := Default(TWGPUDawnFormatCapabilities);
end;

class function TWGPUDeviceDescriptorHelper.Init(AnextInChain: PWGPUChainedStruct; Alabel: TWGPUStringView; ArequiredFeatureCount: Tsize_t; ArequiredFeatures: PWGPUFeatureName; ArequiredLimits: PWGPULimits; AdefaultQueue: TWGPUQueueDescriptor;
  AdeviceLostCallbackInfo: TWGPUDeviceLostCallbackInfo; AuncapturedErrorCallbackInfo: TWGPUUncapturedErrorCallbackInfo): TWGPUDeviceDescriptor;
begin
  Result.nextInChain := AnextInChain;
  Result._label := Alabel;
  Result.requiredFeatureCount := ArequiredFeatureCount;
  Result.requiredFeatures := ArequiredFeatures;
  Result.requiredLimits := ArequiredLimits;
  Result.defaultQueue := AdefaultQueue;
  Result.deviceLostCallbackInfo := AdeviceLostCallbackInfo;
  Result.uncapturedErrorCallbackInfo := AuncapturedErrorCallbackInfo;
end;

class function TWGPUDeviceDescriptorHelper.Init: TWGPUDeviceDescriptor;
begin
  Result := Default(TWGPUDeviceDescriptor);
end;

class function TWGPUPipelineLayoutDescriptorHelper.Init(AnextInChain: PWGPUChainedStruct; Alabel: TWGPUStringView; AbindGroupLayoutCount: Tsize_t; AbindGroupLayouts: PWGPUBindGroupLayout; AimmediateSize: Tuint32_t): TWGPUPipelineLayoutDescriptor;
begin
  Result.nextInChain := AnextInChain;
  Result._label := Alabel;
  Result.bindGroupLayoutCount := AbindGroupLayoutCount;
  Result.bindGroupLayouts := AbindGroupLayouts;
  Result.immediateSize := AimmediateSize;
end;

class function TWGPUPipelineLayoutDescriptorHelper.Init: TWGPUPipelineLayoutDescriptor;
begin
  Result := Default(TWGPUPipelineLayoutDescriptor);
end;

class function TWGPURenderPassPixelLocalStorageHelper.Init(Achain: TWGPUChainedStruct; AtotalPixelLocalStorageSize: Tuint64_t; AstorageAttachmentCount: Tsize_t; AstorageAttachments: PWGPURenderPassStorageAttachment): TWGPURenderPassPixelLocalStorage;
begin
  Result.chain := Achain;
  Result.totalPixelLocalStorageSize := AtotalPixelLocalStorageSize;
  Result.storageAttachmentCount := AstorageAttachmentCount;
  Result.storageAttachments := AstorageAttachments;
end;

class function TWGPURenderPassPixelLocalStorageHelper.Init: TWGPURenderPassPixelLocalStorage;
begin
  Result := Default(TWGPURenderPassPixelLocalStorage);
end;

class function TWGPUSharedTextureMemoryDescriptorHelper.Init(AnextInChain: PWGPUChainedStruct; Alabel: TWGPUStringView): TWGPUSharedTextureMemoryDescriptor;
begin
  Result.nextInChain := AnextInChain;
  Result._label := Alabel;
end;

class function TWGPUSharedTextureMemoryDescriptorHelper.Init: TWGPUSharedTextureMemoryDescriptor;
begin
  Result := Default(TWGPUSharedTextureMemoryDescriptor);
end;

class function TWGPUSharedTextureMemoryEndAccessStateHelper.Init(AnextInChain: PWGPUChainedStruct; Ainitialized: TWGPUBool; AfenceCount: Tsize_t; Afences: PWGPUSharedFence; AsignaledValueCount: Tsize_t; AsignaledValues: Puint64_t): TWGPUSharedTextureMemoryEndAccessState;
begin
  Result.nextInChain := AnextInChain;
  Result.initialized := Ainitialized;
  Result.fenceCount := AfenceCount;
  Result.fences := Afences;
  Result.signaledValueCount := AsignaledValueCount;
  Result.signaledValues := AsignaledValues;
end;

class function TWGPUSharedTextureMemoryEndAccessStateHelper.Init: TWGPUSharedTextureMemoryEndAccessState;
begin
  Result := Default(TWGPUSharedTextureMemoryEndAccessState);
end;

class function TWGPUSharedTextureMemoryPropertiesHelper.Init(AnextInChain: PWGPUChainedStruct; Ausage: TWGPUTextureUsage; Asize: TWGPUExtent3D; Aformat: TWGPUTextureFormat): TWGPUSharedTextureMemoryProperties;
begin
  Result.nextInChain := AnextInChain;
  Result.usage := Ausage;
  Result.size := Asize;
  Result.format := Aformat;
end;

class function TWGPUSharedTextureMemoryPropertiesHelper.Init: TWGPUSharedTextureMemoryProperties;
begin
  Result := Default(TWGPUSharedTextureMemoryProperties);
end;

class function TWGPUTextureViewDescriptorHelper.Init(AnextInChain: PWGPUChainedStruct; Alabel: TWGPUStringView; Aformat: TWGPUTextureFormat; Adimension: TWGPUTextureViewDimension; AbaseMipLevel: Tuint32_t; AmipLevelCount: Tuint32_t;
  AbaseArrayLayer: Tuint32_t; AarrayLayerCount: Tuint32_t; Aaspect: TWGPUTextureAspect; Ausage: TWGPUTextureUsage): TWGPUTextureViewDescriptor;
begin
  Result.nextInChain := AnextInChain;
  Result._label := Alabel;
  Result.format := Aformat;
  Result.dimension := Adimension;
  Result.baseMipLevel := AbaseMipLevel;
  Result.mipLevelCount := AmipLevelCount;
  Result.baseArrayLayer := AbaseArrayLayer;
  Result.arrayLayerCount := AarrayLayerCount;
  Result.aspect := Aaspect;
  Result.usage := Ausage;
end;

class function TWGPUTextureViewDescriptorHelper.Init: TWGPUTextureViewDescriptor;
begin
  Result := Default(TWGPUTextureViewDescriptor);
end;

class function TWGPUVertexStateHelper.Init(AnextInChain: PWGPUChainedStruct; Amodule: TWGPUShaderModule; AentryPoint: TWGPUStringView; AconstantCount: Tsize_t; Aconstants: PWGPUConstantEntry; AbufferCount: Tsize_t; Abuffers: PWGPUVertexBufferLayout): TWGPUVertexState;
begin
  Result.nextInChain := AnextInChain;
  Result.module := Amodule;
  Result.entryPoint := AentryPoint;
  Result.constantCount := AconstantCount;
  Result.constants := Aconstants;
  Result.bufferCount := AbufferCount;
  Result.buffers := Abuffers;
end;

class function TWGPUVertexStateHelper.Init: TWGPUVertexState;
begin
  Result := Default(TWGPUVertexState);
end;

class function TWGPUFragmentStateHelper.Init(AnextInChain: PWGPUChainedStruct; Amodule: TWGPUShaderModule; AentryPoint: TWGPUStringView; AconstantCount: Tsize_t; Aconstants: PWGPUConstantEntry; AtargetCount: Tsize_t; Atargets: PWGPUColorTargetState): TWGPUFragmentState;
begin
  Result.nextInChain := AnextInChain;
  Result.module := Amodule;
  Result.entryPoint := AentryPoint;
  Result.constantCount := AconstantCount;
  Result.constants := Aconstants;
  Result.targetCount := AtargetCount;
  Result.targets := Atargets;
end;

class function TWGPUFragmentStateHelper.Init: TWGPUFragmentState;
begin
  Result := Default(TWGPUFragmentState);
end;

class function TWGPURenderPassDescriptorHelper.Init(AnextInChain: PWGPUChainedStruct; Alabel: TWGPUStringView; AcolorAttachmentCount: Tsize_t; AcolorAttachments: PWGPURenderPassColorAttachment; AdepthStencilAttachment: PWGPURenderPassDepthStencilAttachment;
  AocclusionQuerySet: TWGPUQuerySet; AtimestampWrites: PWGPUPassTimestampWrites): TWGPURenderPassDescriptor;
begin
  Result.nextInChain := AnextInChain;
  Result._label := Alabel;
  Result.colorAttachmentCount := AcolorAttachmentCount;
  Result.colorAttachments := AcolorAttachments;
  Result.depthStencilAttachment := AdepthStencilAttachment;
  Result.occlusionQuerySet := AocclusionQuerySet;
  Result.timestampWrites := AtimestampWrites;
end;

class function TWGPURenderPassDescriptorHelper.Init: TWGPURenderPassDescriptor;
begin
  Result := Default(TWGPURenderPassDescriptor);
end;

class function TWGPURenderPipelineDescriptorHelper.Init(AnextInChain: PWGPUChainedStruct; Alabel: TWGPUStringView; Alayout: TWGPUPipelineLayout; Avertex: TWGPUVertexState; Aprimitive: TWGPUPrimitiveState; AdepthStencil: PWGPUDepthStencilState; Amultisample: TWGPUMultisampleState; Afragment: PWGPUFragmentState): TWGPURenderPipelineDescriptor;
begin
  Result.nextInChain := AnextInChain;
  Result._label := Alabel;
  Result.layout := Alayout;
  Result.vertex := Avertex;
  Result.primitive := Aprimitive;
  Result.depthStencil := AdepthStencil;
  Result.multisample := Amultisample;
  Result.fragment := Afragment;
end;

class function TWGPURenderPipelineDescriptorHelper.Init: TWGPURenderPipelineDescriptor;
begin
  Result := Default(TWGPURenderPipelineDescriptor);
end;

end.
