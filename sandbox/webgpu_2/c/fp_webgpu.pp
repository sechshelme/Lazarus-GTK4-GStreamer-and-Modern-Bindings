
unit fp_webgpu;
interface

{
  Automatically converted by H2Pas 1.0.0 from fp_webgpu.h
  The following command line parameters were used:
    -p
    -T
    -d
    -c
    -e
    fp_webgpu.h
}

{ Pointers to basic pascal types, inserted by h2pas conversion program.}
Type
  PLongint  = ^Longint;
  PSmallInt = ^SmallInt;
  PByte     = ^Byte;
  PWord     = ^Word;
  PDWord    = ^DWord;
  PDouble   = ^Double;

Type
Pchar  = ^char;
Psingle  = ^single;
Puint32_t  = ^uint32_t;
Puint64_t  = ^uint64_t;
Puint8_t  = ^uint8_t;
PWGPUAdapter  = ^WGPUAdapter;
PWGPUAdapterImpl  = ^WGPUAdapterImpl;
PWGPUAdapterInfo  = ^WGPUAdapterInfo;
PWGPUAdapterPropertiesD3D  = ^WGPUAdapterPropertiesD3D;
PWGPUAdapterPropertiesDrm  = ^WGPUAdapterPropertiesDrm;
PWGPUAdapterPropertiesMemoryHeaps  = ^WGPUAdapterPropertiesMemoryHeaps;
PWGPUAdapterPropertiesSubgroupMatrixConfigs  = ^WGPUAdapterPropertiesSubgroupMatrixConfigs;
PWGPUAdapterPropertiesVk  = ^WGPUAdapterPropertiesVk;
PWGPUAdapterPropertiesWGPU  = ^WGPUAdapterPropertiesWGPU;
PWGPUAdapterType  = ^WGPUAdapterType;
PWGPUAddressMode  = ^WGPUAddressMode;
PWGPUAHardwareBufferProperties  = ^WGPUAHardwareBufferProperties;
PWGPUAlphaMode  = ^WGPUAlphaMode;
PWGPUBackendType  = ^WGPUBackendType;
PWGPUBindGroup  = ^WGPUBindGroup;
PWGPUBindGroupDescriptor  = ^WGPUBindGroupDescriptor;
PWGPUBindGroupEntry  = ^WGPUBindGroupEntry;
PWGPUBindGroupImpl  = ^WGPUBindGroupImpl;
PWGPUBindGroupLayout  = ^WGPUBindGroupLayout;
PWGPUBindGroupLayoutDescriptor  = ^WGPUBindGroupLayoutDescriptor;
PWGPUBindGroupLayoutEntry  = ^WGPUBindGroupLayoutEntry;
PWGPUBindGroupLayoutImpl  = ^WGPUBindGroupLayoutImpl;
PWGPUBindingResource  = ^WGPUBindingResource;
PWGPUBlendComponent  = ^WGPUBlendComponent;
PWGPUBlendFactor  = ^WGPUBlendFactor;
PWGPUBlendOperation  = ^WGPUBlendOperation;
PWGPUBlendState  = ^WGPUBlendState;
PWGPUBool  = ^WGPUBool;
PWGPUBuffer  = ^WGPUBuffer;
PWGPUBufferBindingLayout  = ^WGPUBufferBindingLayout;
PWGPUBufferBindingType  = ^WGPUBufferBindingType;
PWGPUBufferDescriptor  = ^WGPUBufferDescriptor;
PWGPUBufferHostMappedPointer  = ^WGPUBufferHostMappedPointer;
PWGPUBufferImpl  = ^WGPUBufferImpl;
PWGPUBufferMapCallbackInfo  = ^WGPUBufferMapCallbackInfo;
PWGPUBufferMapState  = ^WGPUBufferMapState;
PWGPUCallbackMode  = ^WGPUCallbackMode;
PWGPUCallbackStatus  = ^WGPUCallbackStatus;
PWGPUChainedStruct  = ^WGPUChainedStruct;
PWGPUColor  = ^WGPUColor;
PWGPUColorSpaceDawn  = ^WGPUColorSpaceDawn;
PWGPUColorSpacePrimariesDawn  = ^WGPUColorSpacePrimariesDawn;
PWGPUColorSpaceTransferDawn  = ^WGPUColorSpaceTransferDawn;
PWGPUColorSpaceYCbCrMatrixDawn  = ^WGPUColorSpaceYCbCrMatrixDawn;
PWGPUColorSpaceYCbCrRangeDawn  = ^WGPUColorSpaceYCbCrRangeDawn;
PWGPUColorTargetState  = ^WGPUColorTargetState;
PWGPUColorTargetStateExpandResolveTextureDawn  = ^WGPUColorTargetStateExpandResolveTextureDawn;
PWGPUCommandBuffer  = ^WGPUCommandBuffer;
PWGPUCommandBufferDescriptor  = ^WGPUCommandBufferDescriptor;
PWGPUCommandBufferImpl  = ^WGPUCommandBufferImpl;
PWGPUCommandEncoder  = ^WGPUCommandEncoder;
PWGPUCommandEncoderDescriptor  = ^WGPUCommandEncoderDescriptor;
PWGPUCommandEncoderImpl  = ^WGPUCommandEncoderImpl;
PWGPUCompareFunction  = ^WGPUCompareFunction;
PWGPUCompatibilityModeLimits  = ^WGPUCompatibilityModeLimits;
PWGPUCompilationInfo  = ^WGPUCompilationInfo;
PWGPUCompilationInfoCallbackInfo  = ^WGPUCompilationInfoCallbackInfo;
PWGPUCompilationInfoRequestStatus  = ^WGPUCompilationInfoRequestStatus;
PWGPUCompilationMessage  = ^WGPUCompilationMessage;
PWGPUCompilationMessageType  = ^WGPUCompilationMessageType;
PWGPUComponentSwizzle  = ^WGPUComponentSwizzle;
PWGPUCompositeAlphaMode  = ^WGPUCompositeAlphaMode;
PWGPUComputePassDescriptor  = ^WGPUComputePassDescriptor;
PWGPUComputePassEncoder  = ^WGPUComputePassEncoder;
PWGPUComputePassEncoderImpl  = ^WGPUComputePassEncoderImpl;
PWGPUComputePipeline  = ^WGPUComputePipeline;
PWGPUComputePipelineDescriptor  = ^WGPUComputePipelineDescriptor;
PWGPUComputePipelineImpl  = ^WGPUComputePipelineImpl;
PWGPUComputeState  = ^WGPUComputeState;
PWGPUConstantEntry  = ^WGPUConstantEntry;
PWGPUCopyTextureForBrowserOptions  = ^WGPUCopyTextureForBrowserOptions;
PWGPUCreateComputePipelineAsyncCallbackInfo  = ^WGPUCreateComputePipelineAsyncCallbackInfo;
PWGPUCreatePipelineAsyncStatus  = ^WGPUCreatePipelineAsyncStatus;
PWGPUCreateRenderPipelineAsyncCallbackInfo  = ^WGPUCreateRenderPipelineAsyncCallbackInfo;
PWGPUCullMode  = ^WGPUCullMode;
PWGPUDawnAdapterPropertiesPowerPreference  = ^WGPUDawnAdapterPropertiesPowerPreference;
PWGPUDawnBufferDescriptorErrorInfoFromWireClient  = ^WGPUDawnBufferDescriptorErrorInfoFromWireClient;
PWGPUDawnCacheDeviceDescriptor  = ^WGPUDawnCacheDeviceDescriptor;
PWGPUDawnCompilationMessageUtf16  = ^WGPUDawnCompilationMessageUtf16;
PWGPUDawnConsumeAdapterDescriptor  = ^WGPUDawnConsumeAdapterDescriptor;
PWGPUDawnDeviceAllocatorControl  = ^WGPUDawnDeviceAllocatorControl;
PWGPUDawnDrmFormatCapabilities  = ^WGPUDawnDrmFormatCapabilities;
PWGPUDawnDrmFormatProperties  = ^WGPUDawnDrmFormatProperties;
PWGPUDawnEncoderInternalUsageDescriptor  = ^WGPUDawnEncoderInternalUsageDescriptor;
PWGPUDawnFakeBufferOOMForTesting  = ^WGPUDawnFakeBufferOOMForTesting;
PWGPUDawnFakeDeviceInitializeErrorForTesting  = ^WGPUDawnFakeDeviceInitializeErrorForTesting;
PWGPUDawnFormatCapabilities  = ^WGPUDawnFormatCapabilities;
PWGPUDawnHostMappedPointerLimits  = ^WGPUDawnHostMappedPointerLimits;
PWGPUDawnInjectedInvalidSType  = ^WGPUDawnInjectedInvalidSType;
PWGPUDawnLoadCacheDataCallbackInfo  = ^WGPUDawnLoadCacheDataCallbackInfo;
PWGPUDawnRenderPassSampleCount  = ^WGPUDawnRenderPassSampleCount;
PWGPUDawnShaderModuleSPIRVOptionsDescriptor  = ^WGPUDawnShaderModuleSPIRVOptionsDescriptor;
PWGPUDawnShaderSourceSPIRV  = ^WGPUDawnShaderSourceSPIRV;
PWGPUDawnStoreCacheDataCallbackInfo  = ^WGPUDawnStoreCacheDataCallbackInfo;
PWGPUDawnTexelCopyBufferRowAlignmentLimits  = ^WGPUDawnTexelCopyBufferRowAlignmentLimits;
PWGPUDawnTextureInternalUsageDescriptor  = ^WGPUDawnTextureInternalUsageDescriptor;
PWGPUDawnTogglesDescriptor  = ^WGPUDawnTogglesDescriptor;
PWGPUDawnWGSLBlocklist  = ^WGPUDawnWGSLBlocklist;
PWGPUDawnWireWGSLControl  = ^WGPUDawnWireWGSLControl;
PWGPUDepthStencilState  = ^WGPUDepthStencilState;
PWGPUDevice  = ^WGPUDevice;
PWGPUDeviceDescriptor  = ^WGPUDeviceDescriptor;
PWGPUDeviceImpl  = ^WGPUDeviceImpl;
PWGPUDeviceLostCallbackInfo  = ^WGPUDeviceLostCallbackInfo;
PWGPUDeviceLostReason  = ^WGPUDeviceLostReason;
PWGPUDisposeCallbackInfo  = ^WGPUDisposeCallbackInfo;
PWGPUEmscriptenSurfaceSourceCanvasHTMLSelector  = ^WGPUEmscriptenSurfaceSourceCanvasHTMLSelector;
PWGPUErrorFilter  = ^WGPUErrorFilter;
PWGPUErrorType  = ^WGPUErrorType;
PWGPUExtent2D  = ^WGPUExtent2D;
PWGPUExtent3D  = ^WGPUExtent3D;
PWGPUExternalTexture  = ^WGPUExternalTexture;
PWGPUExternalTextureBindingEntry  = ^WGPUExternalTextureBindingEntry;
PWGPUExternalTextureBindingLayout  = ^WGPUExternalTextureBindingLayout;
PWGPUExternalTextureDescriptor  = ^WGPUExternalTextureDescriptor;
PWGPUExternalTextureImpl  = ^WGPUExternalTextureImpl;
PWGPUExternalTextureRotation  = ^WGPUExternalTextureRotation;
PWGPUFeatureLevel  = ^WGPUFeatureLevel;
PWGPUFeatureName  = ^WGPUFeatureName;
PWGPUFilterMode  = ^WGPUFilterMode;
PWGPUFlags  = ^WGPUFlags;
PWGPUFragmentState  = ^WGPUFragmentState;
PWGPUFrontFace  = ^WGPUFrontFace;
PWGPUFuture  = ^WGPUFuture;
PWGPUFutureWaitInfo  = ^WGPUFutureWaitInfo;
PWGPUImageCopyExternalTexture  = ^WGPUImageCopyExternalTexture;
PWGPUIndexFormat  = ^WGPUIndexFormat;
PWGPUInstance  = ^WGPUInstance;
PWGPUInstanceDescriptor  = ^WGPUInstanceDescriptor;
PWGPUInstanceFeatureName  = ^WGPUInstanceFeatureName;
PWGPUInstanceImpl  = ^WGPUInstanceImpl;
PWGPUInstanceLimits  = ^WGPUInstanceLimits;
PWGPUINTERNAL_HAVE_EMDAWNWEBGPU_HEADER  = ^WGPUINTERNAL_HAVE_EMDAWNWEBGPU_HEADER;
PWGPULimits  = ^WGPULimits;
PWGPULoadOp  = ^WGPULoadOp;
PWGPULoggingCallbackInfo  = ^WGPULoggingCallbackInfo;
PWGPULoggingType  = ^WGPULoggingType;
PWGPUMapAsyncStatus  = ^WGPUMapAsyncStatus;
PWGPUMemoryHeapInfo  = ^WGPUMemoryHeapInfo;
PWGPUMipmapFilterMode  = ^WGPUMipmapFilterMode;
PWGPUMultisampleState  = ^WGPUMultisampleState;
PWGPUOptionalBool  = ^WGPUOptionalBool;
PWGPUOrigin2D  = ^WGPUOrigin2D;
PWGPUOrigin3D  = ^WGPUOrigin3D;
PWGPUPassTimestampWrites  = ^WGPUPassTimestampWrites;
PWGPUPipelineLayout  = ^WGPUPipelineLayout;
PWGPUPipelineLayoutDescriptor  = ^WGPUPipelineLayoutDescriptor;
PWGPUPipelineLayoutImpl  = ^WGPUPipelineLayoutImpl;
PWGPUPipelineLayoutPixelLocalStorage  = ^WGPUPipelineLayoutPixelLocalStorage;
PWGPUPipelineLayoutResourceTable  = ^WGPUPipelineLayoutResourceTable;
PWGPUPipelineLayoutStorageAttachment  = ^WGPUPipelineLayoutStorageAttachment;
PWGPUPopErrorScopeCallbackInfo  = ^WGPUPopErrorScopeCallbackInfo;
PWGPUPopErrorScopeStatus  = ^WGPUPopErrorScopeStatus;
PWGPUPowerPreference  = ^WGPUPowerPreference;
PWGPUPredefinedColorSpace  = ^WGPUPredefinedColorSpace;
PWGPUPresentMode  = ^WGPUPresentMode;
PWGPUPrimitiveState  = ^WGPUPrimitiveState;
PWGPUPrimitiveTopology  = ^WGPUPrimitiveTopology;
PWGPUProcBufferGetConstMappedRange  = ^WGPUProcBufferGetConstMappedRange;
PWGPUProcBufferGetMappedRange  = ^WGPUProcBufferGetMappedRange;
PWGPUQuerySet  = ^WGPUQuerySet;
PWGPUQuerySetDescriptor  = ^WGPUQuerySetDescriptor;
PWGPUQuerySetImpl  = ^WGPUQuerySetImpl;
PWGPUQueryType  = ^WGPUQueryType;
PWGPUQueue  = ^WGPUQueue;
PWGPUQueueDescriptor  = ^WGPUQueueDescriptor;
PWGPUQueueImpl  = ^WGPUQueueImpl;
PWGPUQueueWorkDoneCallbackInfo  = ^WGPUQueueWorkDoneCallbackInfo;
PWGPUQueueWorkDoneStatus  = ^WGPUQueueWorkDoneStatus;
PWGPURenderBundle  = ^WGPURenderBundle;
PWGPURenderBundleDescriptor  = ^WGPURenderBundleDescriptor;
PWGPURenderBundleEncoder  = ^WGPURenderBundleEncoder;
PWGPURenderBundleEncoderDescriptor  = ^WGPURenderBundleEncoderDescriptor;
PWGPURenderBundleEncoderImpl  = ^WGPURenderBundleEncoderImpl;
PWGPURenderBundleEncoderResourceTable  = ^WGPURenderBundleEncoderResourceTable;
PWGPURenderBundleImpl  = ^WGPURenderBundleImpl;
PWGPURenderPassColorAttachment  = ^WGPURenderPassColorAttachment;
PWGPURenderPassDepthStencilAttachment  = ^WGPURenderPassDepthStencilAttachment;
PWGPURenderPassDescriptor  = ^WGPURenderPassDescriptor;
PWGPURenderPassDescriptorResolveRect  = ^WGPURenderPassDescriptorResolveRect;
PWGPURenderPassEncoder  = ^WGPURenderPassEncoder;
PWGPURenderPassEncoderImpl  = ^WGPURenderPassEncoderImpl;
PWGPURenderPassMaxDrawCount  = ^WGPURenderPassMaxDrawCount;
PWGPURenderPassPixelLocalStorage  = ^WGPURenderPassPixelLocalStorage;
PWGPURenderPassRenderAreaRect  = ^WGPURenderPassRenderAreaRect;
PWGPURenderPassStorageAttachment  = ^WGPURenderPassStorageAttachment;
PWGPURenderPipeline  = ^WGPURenderPipeline;
PWGPURenderPipelineDescriptor  = ^WGPURenderPipelineDescriptor;
PWGPURenderPipelineImpl  = ^WGPURenderPipelineImpl;
PWGPURequestAdapterCallbackInfo  = ^WGPURequestAdapterCallbackInfo;
PWGPURequestAdapterOptions  = ^WGPURequestAdapterOptions;
PWGPURequestAdapterStatus  = ^WGPURequestAdapterStatus;
PWGPURequestAdapterWebGPUBackendOptions  = ^WGPURequestAdapterWebGPUBackendOptions;
PWGPURequestAdapterWebXROptions  = ^WGPURequestAdapterWebXROptions;
PWGPURequestDeviceCallbackInfo  = ^WGPURequestDeviceCallbackInfo;
PWGPURequestDeviceStatus  = ^WGPURequestDeviceStatus;
PWGPUResourceTable  = ^WGPUResourceTable;
PWGPUResourceTableDescriptor  = ^WGPUResourceTableDescriptor;
PWGPUResourceTableImpl  = ^WGPUResourceTableImpl;
PWGPUResourceTableUsage  = ^WGPUResourceTableUsage;
PWGPUSampler  = ^WGPUSampler;
PWGPUSamplerBindingLayout  = ^WGPUSamplerBindingLayout;
PWGPUSamplerBindingType  = ^WGPUSamplerBindingType;
PWGPUSamplerDescriptor  = ^WGPUSamplerDescriptor;
PWGPUSamplerImpl  = ^WGPUSamplerImpl;
PWGPUShaderModule  = ^WGPUShaderModule;
PWGPUShaderModuleCompilationOptions  = ^WGPUShaderModuleCompilationOptions;
PWGPUShaderModuleDescriptor  = ^WGPUShaderModuleDescriptor;
PWGPUShaderModuleImpl  = ^WGPUShaderModuleImpl;
PWGPUShaderSourceSPIRV  = ^WGPUShaderSourceSPIRV;
PWGPUShaderSourceWGSL  = ^WGPUShaderSourceWGSL;
PWGPUSharedBufferMemory  = ^WGPUSharedBufferMemory;
PWGPUSharedBufferMemoryBeginAccessDescriptor  = ^WGPUSharedBufferMemoryBeginAccessDescriptor;
PWGPUSharedBufferMemoryDescriptor  = ^WGPUSharedBufferMemoryDescriptor;
PWGPUSharedBufferMemoryEndAccessState  = ^WGPUSharedBufferMemoryEndAccessState;
PWGPUSharedBufferMemoryFromWindowsHandleDescriptor  = ^WGPUSharedBufferMemoryFromWindowsHandleDescriptor;
PWGPUSharedBufferMemoryHostPointerDescriptor  = ^WGPUSharedBufferMemoryHostPointerDescriptor;
PWGPUSharedBufferMemoryImpl  = ^WGPUSharedBufferMemoryImpl;
PWGPUSharedBufferMemoryProperties  = ^WGPUSharedBufferMemoryProperties;
PWGPUSharedFence  = ^WGPUSharedFence;
PWGPUSharedFenceDescriptor  = ^WGPUSharedFenceDescriptor;
PWGPUSharedFenceDXGISharedHandleDescriptor  = ^WGPUSharedFenceDXGISharedHandleDescriptor;
PWGPUSharedFenceDXGISharedHandleExportInfo  = ^WGPUSharedFenceDXGISharedHandleExportInfo;
PWGPUSharedFenceEGLSyncDescriptor  = ^WGPUSharedFenceEGLSyncDescriptor;
PWGPUSharedFenceEGLSyncExportInfo  = ^WGPUSharedFenceEGLSyncExportInfo;
PWGPUSharedFenceExportInfo  = ^WGPUSharedFenceExportInfo;
PWGPUSharedFenceImpl  = ^WGPUSharedFenceImpl;
PWGPUSharedFenceMTLSharedEventDescriptor  = ^WGPUSharedFenceMTLSharedEventDescriptor;
PWGPUSharedFenceMTLSharedEventExportInfo  = ^WGPUSharedFenceMTLSharedEventExportInfo;
PWGPUSharedFenceSyncFDDescriptor  = ^WGPUSharedFenceSyncFDDescriptor;
PWGPUSharedFenceSyncFDExportInfo  = ^WGPUSharedFenceSyncFDExportInfo;
PWGPUSharedFenceType  = ^WGPUSharedFenceType;
PWGPUSharedFenceVkSemaphoreOpaqueFDDescriptor  = ^WGPUSharedFenceVkSemaphoreOpaqueFDDescriptor;
PWGPUSharedFenceVkSemaphoreOpaqueFDExportInfo  = ^WGPUSharedFenceVkSemaphoreOpaqueFDExportInfo;
PWGPUSharedFenceVkSemaphoreZirconHandleDescriptor  = ^WGPUSharedFenceVkSemaphoreZirconHandleDescriptor;
PWGPUSharedFenceVkSemaphoreZirconHandleExportInfo  = ^WGPUSharedFenceVkSemaphoreZirconHandleExportInfo;
PWGPUSharedTextureMemory  = ^WGPUSharedTextureMemory;
PWGPUSharedTextureMemoryAHardwareBufferDescriptor  = ^WGPUSharedTextureMemoryAHardwareBufferDescriptor;
PWGPUSharedTextureMemoryAHardwareBufferProperties  = ^WGPUSharedTextureMemoryAHardwareBufferProperties;
PWGPUSharedTextureMemoryBeginAccessDescriptor  = ^WGPUSharedTextureMemoryBeginAccessDescriptor;
PWGPUSharedTextureMemoryD3D11BeginState  = ^WGPUSharedTextureMemoryD3D11BeginState;
PWGPUSharedTextureMemoryD3DSwapchainBeginState  = ^WGPUSharedTextureMemoryD3DSwapchainBeginState;
PWGPUSharedTextureMemoryDescriptor  = ^WGPUSharedTextureMemoryDescriptor;
PWGPUSharedTextureMemoryDmaBufDescriptor  = ^WGPUSharedTextureMemoryDmaBufDescriptor;
PWGPUSharedTextureMemoryDmaBufPlane  = ^WGPUSharedTextureMemoryDmaBufPlane;
PWGPUSharedTextureMemoryDXGISharedHandleDescriptor  = ^WGPUSharedTextureMemoryDXGISharedHandleDescriptor;
PWGPUSharedTextureMemoryEGLImageDescriptor  = ^WGPUSharedTextureMemoryEGLImageDescriptor;
PWGPUSharedTextureMemoryEndAccessState  = ^WGPUSharedTextureMemoryEndAccessState;
PWGPUSharedTextureMemoryImpl  = ^WGPUSharedTextureMemoryImpl;
PWGPUSharedTextureMemoryIOSurfaceDescriptor  = ^WGPUSharedTextureMemoryIOSurfaceDescriptor;
PWGPUSharedTextureMemoryMetalEndAccessState  = ^WGPUSharedTextureMemoryMetalEndAccessState;
PWGPUSharedTextureMemoryOpaqueFDDescriptor  = ^WGPUSharedTextureMemoryOpaqueFDDescriptor;
PWGPUSharedTextureMemoryProperties  = ^WGPUSharedTextureMemoryProperties;
PWGPUSharedTextureMemoryVkDedicatedAllocationDescriptor  = ^WGPUSharedTextureMemoryVkDedicatedAllocationDescriptor;
PWGPUSharedTextureMemoryVkImageLayoutBeginState  = ^WGPUSharedTextureMemoryVkImageLayoutBeginState;
PWGPUSharedTextureMemoryVkImageLayoutEndState  = ^WGPUSharedTextureMemoryVkImageLayoutEndState;
PWGPUSharedTextureMemoryZirconHandleDescriptor  = ^WGPUSharedTextureMemoryZirconHandleDescriptor;
PWGPUStaticSamplerBindingLayout  = ^WGPUStaticSamplerBindingLayout;
PWGPUStatus  = ^WGPUStatus;
PWGPUStencilFaceState  = ^WGPUStencilFaceState;
PWGPUStencilOperation  = ^WGPUStencilOperation;
PWGPUStorageTextureAccess  = ^WGPUStorageTextureAccess;
PWGPUStorageTextureBindingLayout  = ^WGPUStorageTextureBindingLayout;
PWGPUStoreOp  = ^WGPUStoreOp;
PWGPUStringView  = ^WGPUStringView;
PWGPUSType  = ^WGPUSType;
PWGPUSubgroupMatrixComponentType  = ^WGPUSubgroupMatrixComponentType;
PWGPUSubgroupMatrixConfig  = ^WGPUSubgroupMatrixConfig;
PWGPUSupportedFeatures  = ^WGPUSupportedFeatures;
PWGPUSupportedInstanceFeatures  = ^WGPUSupportedInstanceFeatures;
PWGPUSupportedWGSLLanguageFeatures  = ^WGPUSupportedWGSLLanguageFeatures;
PWGPUSurface  = ^WGPUSurface;
PWGPUSurfaceCapabilities  = ^WGPUSurfaceCapabilities;
PWGPUSurfaceColorManagement  = ^WGPUSurfaceColorManagement;
PWGPUSurfaceConfiguration  = ^WGPUSurfaceConfiguration;
PWGPUSurfaceDescriptor  = ^WGPUSurfaceDescriptor;
PWGPUSurfaceDescriptorFromWindowsCoreWindow  = ^WGPUSurfaceDescriptorFromWindowsCoreWindow;
PWGPUSurfaceDescriptorFromWindowsUWPSwapChainPanel  = ^WGPUSurfaceDescriptorFromWindowsUWPSwapChainPanel;
PWGPUSurfaceDescriptorFromWindowsWinUISwapChainPanel  = ^WGPUSurfaceDescriptorFromWindowsWinUISwapChainPanel;
PWGPUSurfaceGetCurrentTextureStatus  = ^WGPUSurfaceGetCurrentTextureStatus;
PWGPUSurfaceImpl  = ^WGPUSurfaceImpl;
PWGPUSurfaceSourceAndroidNativeWindow  = ^WGPUSurfaceSourceAndroidNativeWindow;
PWGPUSurfaceSourceMetalLayer  = ^WGPUSurfaceSourceMetalLayer;
PWGPUSurfaceSourceWaylandSurface  = ^WGPUSurfaceSourceWaylandSurface;
PWGPUSurfaceSourceWindowsHWND  = ^WGPUSurfaceSourceWindowsHWND;
PWGPUSurfaceSourceXCBWindow  = ^WGPUSurfaceSourceXCBWindow;
PWGPUSurfaceSourceXlibWindow  = ^WGPUSurfaceSourceXlibWindow;
PWGPUSurfaceTexture  = ^WGPUSurfaceTexture;
PWGPUTexelBufferAccess  = ^WGPUTexelBufferAccess;
PWGPUTexelBufferBindingEntry  = ^WGPUTexelBufferBindingEntry;
PWGPUTexelBufferBindingLayout  = ^WGPUTexelBufferBindingLayout;
PWGPUTexelBufferView  = ^WGPUTexelBufferView;
PWGPUTexelBufferViewDescriptor  = ^WGPUTexelBufferViewDescriptor;
PWGPUTexelBufferViewImpl  = ^WGPUTexelBufferViewImpl;
PWGPUTexelCopyBufferInfo  = ^WGPUTexelCopyBufferInfo;
PWGPUTexelCopyBufferLayout  = ^WGPUTexelCopyBufferLayout;
PWGPUTexelCopyTextureInfo  = ^WGPUTexelCopyTextureInfo;
PWGPUTexture  = ^WGPUTexture;
PWGPUTextureAspect  = ^WGPUTextureAspect;
PWGPUTextureBindingLayout  = ^WGPUTextureBindingLayout;
PWGPUTextureBindingViewDimension  = ^WGPUTextureBindingViewDimension;
PWGPUTextureComponentSwizzle  = ^WGPUTextureComponentSwizzle;
PWGPUTextureComponentSwizzleDescriptor  = ^WGPUTextureComponentSwizzleDescriptor;
PWGPUTextureDescriptor  = ^WGPUTextureDescriptor;
PWGPUTextureDimension  = ^WGPUTextureDimension;
PWGPUTextureFormat  = ^WGPUTextureFormat;
PWGPUTextureImpl  = ^WGPUTextureImpl;
PWGPUTextureSampleType  = ^WGPUTextureSampleType;
PWGPUTextureView  = ^WGPUTextureView;
PWGPUTextureViewDescriptor  = ^WGPUTextureViewDescriptor;
PWGPUTextureViewDimension  = ^WGPUTextureViewDimension;
PWGPUTextureViewImpl  = ^WGPUTextureViewImpl;
PWGPUToneMappingMode  = ^WGPUToneMappingMode;
PWGPUUncapturedErrorCallbackInfo  = ^WGPUUncapturedErrorCallbackInfo;
PWGPUUsageBindingResource  = ^WGPUUsageBindingResource;
PWGPUVertexAttribute  = ^WGPUVertexAttribute;
PWGPUVertexBufferLayout  = ^WGPUVertexBufferLayout;
PWGPUVertexFormat  = ^WGPUVertexFormat;
PWGPUVertexState  = ^WGPUVertexState;
PWGPUVertexStepMode  = ^WGPUVertexStepMode;
PWGPUWaitStatus  = ^WGPUWaitStatus;
PWGPUWGSLLanguageFeatureName  = ^WGPUWGSLLanguageFeatureName;
PWGPUYCbCrVkDescriptor  = ^WGPUYCbCrVkDescriptor;
{$IFDEF FPC}
{$PACKRECORDS C}
{$ENDIF}


{ BSD 3-Clause License }
{ }
{ Copyright (c) 2019, "WebGPU native" developers }
{ All rights reserved. }
{ }
{ Redistribution and use in source and binary forms, with or without }
{ modification, are permitted provided that the following conditions are met: }
{ }
{ 1. Redistributions of source code must retain the above copyright notice, this }
{    list of conditions and the following disclaimer. }
{ }
{ 2. Redistributions in binary form must reproduce the above copyright notice, }
{    this list of conditions and the following disclaimer in the documentation }
{    and/or other materials provided with the distribution. }
{ }
{ 3. Neither the name of the copyright holder nor the names of its }
{    contributors may be used to endorse or promote products derived from }
{    this software without specific prior written permission. }
{ }
{ THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDERS AND CONTRIBUTORS "AS IS" }
{ AND ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE }
{ IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE ARE }
{ DISCLAIMED. IN NO EVENT SHALL THE COPYRIGHT HOLDER OR CONTRIBUTORS BE LIABLE }
{ FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR CONSEQUENTIAL }
{ DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF SUBSTITUTE GOODS OR }
{ SERVICES; LOSS OF USE, DATA, OR PROFITS; OR BUSINESS INTERRUPTION) HOWEVER }
{ CAUSED AND ON ANY THEORY OF LIABILITY, WHETHER IN CONTRACT, STRICT LIABILITY, }
{ OR TORT (INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT OF THE USE }
{ OF THIS SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY OF SUCH DAMAGE. }

{ was #define dname def_expr }
function WGPU_TRUE : longint; { return type might be wrong }

{ was #define dname def_expr }
function WGPU_FALSE : longint; { return type might be wrong }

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
(* Const before declarator ignored *)
type
  PWGPUStringView = ^TWGPUStringView;
  TWGPUStringView = record
      data : Pchar;
      length : Tsize_t;
    end;

  PWGPUFlags = ^TWGPUFlags;
  TWGPUFlags = Tuint64_t;

  PWGPUBool = ^TWGPUBool;
  TWGPUBool = Tuint32_t;

  PWGPUAdapter = ^TWGPUAdapter;
  TWGPUAdapter = PWGPUAdapterImpl;

  PWGPUBindGroup = ^TWGPUBindGroup;
  TWGPUBindGroup = PWGPUBindGroupImpl;

  PWGPUBindGroupLayout = ^TWGPUBindGroupLayout;
  TWGPUBindGroupLayout = PWGPUBindGroupLayoutImpl;

  PWGPUBuffer = ^TWGPUBuffer;
  TWGPUBuffer = PWGPUBufferImpl;

  PWGPUCommandBuffer = ^TWGPUCommandBuffer;
  TWGPUCommandBuffer = PWGPUCommandBufferImpl;

  PWGPUCommandEncoder = ^TWGPUCommandEncoder;
  TWGPUCommandEncoder = PWGPUCommandEncoderImpl;

  PWGPUComputePassEncoder = ^TWGPUComputePassEncoder;
  TWGPUComputePassEncoder = PWGPUComputePassEncoderImpl;

  PWGPUComputePipeline = ^TWGPUComputePipeline;
  TWGPUComputePipeline = PWGPUComputePipelineImpl;

  PWGPUDevice = ^TWGPUDevice;
  TWGPUDevice = PWGPUDeviceImpl;

  PWGPUExternalTexture = ^TWGPUExternalTexture;
  TWGPUExternalTexture = PWGPUExternalTextureImpl;

  PWGPUInstance = ^TWGPUInstance;
  TWGPUInstance = PWGPUInstanceImpl;

  PWGPUPipelineLayout = ^TWGPUPipelineLayout;
  TWGPUPipelineLayout = PWGPUPipelineLayoutImpl;

  PWGPUQuerySet = ^TWGPUQuerySet;
  TWGPUQuerySet = PWGPUQuerySetImpl;

  PWGPUQueue = ^TWGPUQueue;
  TWGPUQueue = PWGPUQueueImpl;

  PWGPURenderBundle = ^TWGPURenderBundle;
  TWGPURenderBundle = PWGPURenderBundleImpl;

  PWGPURenderBundleEncoder = ^TWGPURenderBundleEncoder;
  TWGPURenderBundleEncoder = PWGPURenderBundleEncoderImpl;

  PWGPURenderPassEncoder = ^TWGPURenderPassEncoder;
  TWGPURenderPassEncoder = PWGPURenderPassEncoderImpl;

  PWGPURenderPipeline = ^TWGPURenderPipeline;
  TWGPURenderPipeline = PWGPURenderPipelineImpl;

  PWGPUResourceTable = ^TWGPUResourceTable;
  TWGPUResourceTable = PWGPUResourceTableImpl;

  PWGPUSampler = ^TWGPUSampler;
  TWGPUSampler = PWGPUSamplerImpl;

  PWGPUShaderModule = ^TWGPUShaderModule;
  TWGPUShaderModule = PWGPUShaderModuleImpl;

  PWGPUSharedBufferMemory = ^TWGPUSharedBufferMemory;
  TWGPUSharedBufferMemory = PWGPUSharedBufferMemoryImpl;

  PWGPUSharedFence = ^TWGPUSharedFence;
  TWGPUSharedFence = PWGPUSharedFenceImpl;

  PWGPUSharedTextureMemory = ^TWGPUSharedTextureMemory;
  TWGPUSharedTextureMemory = PWGPUSharedTextureMemoryImpl;

  PWGPUSurface = ^TWGPUSurface;
  TWGPUSurface = PWGPUSurfaceImpl;

  PWGPUTexelBufferView = ^TWGPUTexelBufferView;
  TWGPUTexelBufferView = PWGPUTexelBufferViewImpl;

  PWGPUTexture = ^TWGPUTexture;
  TWGPUTexture = PWGPUTextureImpl;

  PWGPUTextureView = ^TWGPUTextureView;
  TWGPUTextureView = PWGPUTextureViewImpl;
{ Structure forward declarations }
  PWGPUAdapterPropertiesD3D = ^TWGPUAdapterPropertiesD3D;
  TWGPUAdapterPropertiesD3D = record
      {undefined structure}
    end;

  PWGPUAdapterPropertiesDrm = ^TWGPUAdapterPropertiesDrm;
  TWGPUAdapterPropertiesDrm = record
      {undefined structure}
    end;

  PWGPUAdapterPropertiesVk = ^TWGPUAdapterPropertiesVk;
  TWGPUAdapterPropertiesVk = record
      {undefined structure}
    end;

  PWGPUAdapterPropertiesWGPU = ^TWGPUAdapterPropertiesWGPU;
  TWGPUAdapterPropertiesWGPU = record
      {undefined structure}
    end;

  PWGPUBindingResource = ^TWGPUBindingResource;
  TWGPUBindingResource = record
      {undefined structure}
    end;

  PWGPUBlendComponent = ^TWGPUBlendComponent;
  TWGPUBlendComponent = record
      {undefined structure}
    end;

  PWGPUBufferBindingLayout = ^TWGPUBufferBindingLayout;
  TWGPUBufferBindingLayout = record
      {undefined structure}
    end;

  PWGPUBufferHostMappedPointer = ^TWGPUBufferHostMappedPointer;
  TWGPUBufferHostMappedPointer = record
      {undefined structure}
    end;

  PWGPUColor = ^TWGPUColor;
  TWGPUColor = record
      {undefined structure}
    end;

  PWGPUColorSpaceDawn = ^TWGPUColorSpaceDawn;
  TWGPUColorSpaceDawn = record
      {undefined structure}
    end;

  PWGPUColorTargetStateExpandResolveTextureDawn = ^TWGPUColorTargetStateExpandResolveTextureDawn;
  TWGPUColorTargetStateExpandResolveTextureDawn = record
      {undefined structure}
    end;

  PWGPUCommandBufferDescriptor = ^TWGPUCommandBufferDescriptor;
  TWGPUCommandBufferDescriptor = record
      {undefined structure}
    end;

  PWGPUCompatibilityModeLimits = ^TWGPUCompatibilityModeLimits;
  TWGPUCompatibilityModeLimits = record
      {undefined structure}
    end;

  PWGPUConstantEntry = ^TWGPUConstantEntry;
  TWGPUConstantEntry = record
      {undefined structure}
    end;

  PWGPUCopyTextureForBrowserOptions = ^TWGPUCopyTextureForBrowserOptions;
  TWGPUCopyTextureForBrowserOptions = record
      {undefined structure}
    end;

  PWGPUDawnAdapterPropertiesPowerPreference = ^TWGPUDawnAdapterPropertiesPowerPreference;
  TWGPUDawnAdapterPropertiesPowerPreference = record
      {undefined structure}
    end;

  PWGPUDawnBufferDescriptorErrorInfoFromWireClient = ^TWGPUDawnBufferDescriptorErrorInfoFromWireClient;
  TWGPUDawnBufferDescriptorErrorInfoFromWireClient = record
      {undefined structure}
    end;

  PWGPUDawnCacheDeviceDescriptor = ^TWGPUDawnCacheDeviceDescriptor;
  TWGPUDawnCacheDeviceDescriptor = record
      {undefined structure}
    end;

  PWGPUDawnCompilationMessageUtf16 = ^TWGPUDawnCompilationMessageUtf16;
  TWGPUDawnCompilationMessageUtf16 = record
      {undefined structure}
    end;

  PWGPUDawnConsumeAdapterDescriptor = ^TWGPUDawnConsumeAdapterDescriptor;
  TWGPUDawnConsumeAdapterDescriptor = record
      {undefined structure}
    end;

  PWGPUDawnDeviceAllocatorControl = ^TWGPUDawnDeviceAllocatorControl;
  TWGPUDawnDeviceAllocatorControl = record
      {undefined structure}
    end;

  PWGPUDawnDrmFormatProperties = ^TWGPUDawnDrmFormatProperties;
  TWGPUDawnDrmFormatProperties = record
      {undefined structure}
    end;

  PWGPUDawnEncoderInternalUsageDescriptor = ^TWGPUDawnEncoderInternalUsageDescriptor;
  TWGPUDawnEncoderInternalUsageDescriptor = record
      {undefined structure}
    end;

  PWGPUDawnFakeBufferOOMForTesting = ^TWGPUDawnFakeBufferOOMForTesting;
  TWGPUDawnFakeBufferOOMForTesting = record
      {undefined structure}
    end;

  PWGPUDawnFakeDeviceInitializeErrorForTesting = ^TWGPUDawnFakeDeviceInitializeErrorForTesting;
  TWGPUDawnFakeDeviceInitializeErrorForTesting = record
      {undefined structure}
    end;

  PWGPUDawnHostMappedPointerLimits = ^TWGPUDawnHostMappedPointerLimits;
  TWGPUDawnHostMappedPointerLimits = record
      {undefined structure}
    end;

  PWGPUDawnInjectedInvalidSType = ^TWGPUDawnInjectedInvalidSType;
  TWGPUDawnInjectedInvalidSType = record
      {undefined structure}
    end;

  PWGPUDawnRenderPassSampleCount = ^TWGPUDawnRenderPassSampleCount;
  TWGPUDawnRenderPassSampleCount = record
      {undefined structure}
    end;

  PWGPUDawnShaderModuleSPIRVOptionsDescriptor = ^TWGPUDawnShaderModuleSPIRVOptionsDescriptor;
  TWGPUDawnShaderModuleSPIRVOptionsDescriptor = record
      {undefined structure}
    end;

  PWGPUDawnShaderSourceSPIRV = ^TWGPUDawnShaderSourceSPIRV;
  TWGPUDawnShaderSourceSPIRV = record
      {undefined structure}
    end;

  PWGPUDawnTexelCopyBufferRowAlignmentLimits = ^TWGPUDawnTexelCopyBufferRowAlignmentLimits;
  TWGPUDawnTexelCopyBufferRowAlignmentLimits = record
      {undefined structure}
    end;

  PWGPUDawnTextureInternalUsageDescriptor = ^TWGPUDawnTextureInternalUsageDescriptor;
  TWGPUDawnTextureInternalUsageDescriptor = record
      {undefined structure}
    end;

  PWGPUDawnTogglesDescriptor = ^TWGPUDawnTogglesDescriptor;
  TWGPUDawnTogglesDescriptor = record
      {undefined structure}
    end;

  PWGPUDawnWGSLBlocklist = ^TWGPUDawnWGSLBlocklist;
  TWGPUDawnWGSLBlocklist = record
      {undefined structure}
    end;

  PWGPUDawnWireWGSLControl = ^TWGPUDawnWireWGSLControl;
  TWGPUDawnWireWGSLControl = record
      {undefined structure}
    end;

  PWGPUEmscriptenSurfaceSourceCanvasHTMLSelector = ^TWGPUEmscriptenSurfaceSourceCanvasHTMLSelector;
  TWGPUEmscriptenSurfaceSourceCanvasHTMLSelector = record
      {undefined structure}
    end;

  PWGPUExtent2D = ^TWGPUExtent2D;
  TWGPUExtent2D = record
      {undefined structure}
    end;

  PWGPUExtent3D = ^TWGPUExtent3D;
  TWGPUExtent3D = record
      {undefined structure}
    end;

  PWGPUExternalTextureBindingEntry = ^TWGPUExternalTextureBindingEntry;
  TWGPUExternalTextureBindingEntry = record
      {undefined structure}
    end;

  PWGPUExternalTextureBindingLayout = ^TWGPUExternalTextureBindingLayout;
  TWGPUExternalTextureBindingLayout = record
      {undefined structure}
    end;

  PWGPUFuture = ^TWGPUFuture;
  TWGPUFuture = record
      {undefined structure}
    end;

  PWGPUInstanceLimits = ^TWGPUInstanceLimits;
  TWGPUInstanceLimits = record
      {undefined structure}
    end;

  PWGPUINTERNAL_HAVE_EMDAWNWEBGPU_HEADER = ^TWGPUINTERNAL_HAVE_EMDAWNWEBGPU_HEADER;
  TWGPUINTERNAL_HAVE_EMDAWNWEBGPU_HEADER = record
      {undefined structure}
    end;

  PWGPUMemoryHeapInfo = ^TWGPUMemoryHeapInfo;
  TWGPUMemoryHeapInfo = record
      {undefined structure}
    end;

  PWGPUMultisampleState = ^TWGPUMultisampleState;
  TWGPUMultisampleState = record
      {undefined structure}
    end;

  PWGPUOrigin2D = ^TWGPUOrigin2D;
  TWGPUOrigin2D = record
      {undefined structure}
    end;

  PWGPUOrigin3D = ^TWGPUOrigin3D;
  TWGPUOrigin3D = record
      {undefined structure}
    end;

  PWGPUPassTimestampWrites = ^TWGPUPassTimestampWrites;
  TWGPUPassTimestampWrites = record
      {undefined structure}
    end;

  PWGPUPipelineLayoutResourceTable = ^TWGPUPipelineLayoutResourceTable;
  TWGPUPipelineLayoutResourceTable = record
      {undefined structure}
    end;

  PWGPUPipelineLayoutStorageAttachment = ^TWGPUPipelineLayoutStorageAttachment;
  TWGPUPipelineLayoutStorageAttachment = record
      {undefined structure}
    end;

  PWGPUPrimitiveState = ^TWGPUPrimitiveState;
  TWGPUPrimitiveState = record
      {undefined structure}
    end;

  PWGPUQuerySetDescriptor = ^TWGPUQuerySetDescriptor;
  TWGPUQuerySetDescriptor = record
      {undefined structure}
    end;

  PWGPUQueueDescriptor = ^TWGPUQueueDescriptor;
  TWGPUQueueDescriptor = record
      {undefined structure}
    end;

  PWGPURenderBundleDescriptor = ^TWGPURenderBundleDescriptor;
  TWGPURenderBundleDescriptor = record
      {undefined structure}
    end;

  PWGPURenderBundleEncoderResourceTable = ^TWGPURenderBundleEncoderResourceTable;
  TWGPURenderBundleEncoderResourceTable = record
      {undefined structure}
    end;

  PWGPURenderPassDepthStencilAttachment = ^TWGPURenderPassDepthStencilAttachment;
  TWGPURenderPassDepthStencilAttachment = record
      {undefined structure}
    end;

  PWGPURenderPassDescriptorResolveRect = ^TWGPURenderPassDescriptorResolveRect;
  TWGPURenderPassDescriptorResolveRect = record
      {undefined structure}
    end;

  PWGPURenderPassMaxDrawCount = ^TWGPURenderPassMaxDrawCount;
  TWGPURenderPassMaxDrawCount = record
      {undefined structure}
    end;

  PWGPURequestAdapterWebGPUBackendOptions = ^TWGPURequestAdapterWebGPUBackendOptions;
  TWGPURequestAdapterWebGPUBackendOptions = record
      {undefined structure}
    end;

  PWGPURequestAdapterWebXROptions = ^TWGPURequestAdapterWebXROptions;
  TWGPURequestAdapterWebXROptions = record
      {undefined structure}
    end;

  PWGPUResourceTableDescriptor = ^TWGPUResourceTableDescriptor;
  TWGPUResourceTableDescriptor = record
      {undefined structure}
    end;

  PWGPUSamplerBindingLayout = ^TWGPUSamplerBindingLayout;
  TWGPUSamplerBindingLayout = record
      {undefined structure}
    end;

  PWGPUShaderModuleCompilationOptions = ^TWGPUShaderModuleCompilationOptions;
  TWGPUShaderModuleCompilationOptions = record
      {undefined structure}
    end;

  PWGPUShaderSourceSPIRV = ^TWGPUShaderSourceSPIRV;
  TWGPUShaderSourceSPIRV = record
      {undefined structure}
    end;

  PWGPUShaderSourceWGSL = ^TWGPUShaderSourceWGSL;
  TWGPUShaderSourceWGSL = record
      {undefined structure}
    end;

  PWGPUSharedBufferMemoryBeginAccessDescriptor = ^TWGPUSharedBufferMemoryBeginAccessDescriptor;
  TWGPUSharedBufferMemoryBeginAccessDescriptor = record
      {undefined structure}
    end;

  PWGPUSharedBufferMemoryEndAccessState = ^TWGPUSharedBufferMemoryEndAccessState;
  TWGPUSharedBufferMemoryEndAccessState = record
      {undefined structure}
    end;

  PWGPUSharedBufferMemoryFromWindowsHandleDescriptor = ^TWGPUSharedBufferMemoryFromWindowsHandleDescriptor;
  TWGPUSharedBufferMemoryFromWindowsHandleDescriptor = record
      {undefined structure}
    end;

  PWGPUSharedBufferMemoryHostPointerDescriptor = ^TWGPUSharedBufferMemoryHostPointerDescriptor;
  TWGPUSharedBufferMemoryHostPointerDescriptor = record
      {undefined structure}
    end;

  PWGPUSharedBufferMemoryProperties = ^TWGPUSharedBufferMemoryProperties;
  TWGPUSharedBufferMemoryProperties = record
      {undefined structure}
    end;

  PWGPUSharedFenceDXGISharedHandleDescriptor = ^TWGPUSharedFenceDXGISharedHandleDescriptor;
  TWGPUSharedFenceDXGISharedHandleDescriptor = record
      {undefined structure}
    end;

  PWGPUSharedFenceDXGISharedHandleExportInfo = ^TWGPUSharedFenceDXGISharedHandleExportInfo;
  TWGPUSharedFenceDXGISharedHandleExportInfo = record
      {undefined structure}
    end;

  PWGPUSharedFenceEGLSyncDescriptor = ^TWGPUSharedFenceEGLSyncDescriptor;
  TWGPUSharedFenceEGLSyncDescriptor = record
      {undefined structure}
    end;

  PWGPUSharedFenceEGLSyncExportInfo = ^TWGPUSharedFenceEGLSyncExportInfo;
  TWGPUSharedFenceEGLSyncExportInfo = record
      {undefined structure}
    end;

  PWGPUSharedFenceMTLSharedEventDescriptor = ^TWGPUSharedFenceMTLSharedEventDescriptor;
  TWGPUSharedFenceMTLSharedEventDescriptor = record
      {undefined structure}
    end;

  PWGPUSharedFenceMTLSharedEventExportInfo = ^TWGPUSharedFenceMTLSharedEventExportInfo;
  TWGPUSharedFenceMTLSharedEventExportInfo = record
      {undefined structure}
    end;

  PWGPUSharedFenceSyncFDDescriptor = ^TWGPUSharedFenceSyncFDDescriptor;
  TWGPUSharedFenceSyncFDDescriptor = record
      {undefined structure}
    end;

  PWGPUSharedFenceSyncFDExportInfo = ^TWGPUSharedFenceSyncFDExportInfo;
  TWGPUSharedFenceSyncFDExportInfo = record
      {undefined structure}
    end;

  PWGPUSharedFenceVkSemaphoreOpaqueFDDescriptor = ^TWGPUSharedFenceVkSemaphoreOpaqueFDDescriptor;
  TWGPUSharedFenceVkSemaphoreOpaqueFDDescriptor = record
      {undefined structure}
    end;

  PWGPUSharedFenceVkSemaphoreOpaqueFDExportInfo = ^TWGPUSharedFenceVkSemaphoreOpaqueFDExportInfo;
  TWGPUSharedFenceVkSemaphoreOpaqueFDExportInfo = record
      {undefined structure}
    end;

  PWGPUSharedFenceVkSemaphoreZirconHandleDescriptor = ^TWGPUSharedFenceVkSemaphoreZirconHandleDescriptor;
  TWGPUSharedFenceVkSemaphoreZirconHandleDescriptor = record
      {undefined structure}
    end;

  PWGPUSharedFenceVkSemaphoreZirconHandleExportInfo = ^TWGPUSharedFenceVkSemaphoreZirconHandleExportInfo;
  TWGPUSharedFenceVkSemaphoreZirconHandleExportInfo = record
      {undefined structure}
    end;

  PWGPUSharedTextureMemoryAHardwareBufferDescriptor = ^TWGPUSharedTextureMemoryAHardwareBufferDescriptor;
  TWGPUSharedTextureMemoryAHardwareBufferDescriptor = record
      {undefined structure}
    end;

  PWGPUSharedTextureMemoryD3D11BeginState = ^TWGPUSharedTextureMemoryD3D11BeginState;
  TWGPUSharedTextureMemoryD3D11BeginState = record
      {undefined structure}
    end;

  PWGPUSharedTextureMemoryD3DSwapchainBeginState = ^TWGPUSharedTextureMemoryD3DSwapchainBeginState;
  TWGPUSharedTextureMemoryD3DSwapchainBeginState = record
      {undefined structure}
    end;

  PWGPUSharedTextureMemoryDmaBufPlane = ^TWGPUSharedTextureMemoryDmaBufPlane;
  TWGPUSharedTextureMemoryDmaBufPlane = record
      {undefined structure}
    end;

  PWGPUSharedTextureMemoryDXGISharedHandleDescriptor = ^TWGPUSharedTextureMemoryDXGISharedHandleDescriptor;
  TWGPUSharedTextureMemoryDXGISharedHandleDescriptor = record
      {undefined structure}
    end;

  PWGPUSharedTextureMemoryEGLImageDescriptor = ^TWGPUSharedTextureMemoryEGLImageDescriptor;
  TWGPUSharedTextureMemoryEGLImageDescriptor = record
      {undefined structure}
    end;

  PWGPUSharedTextureMemoryIOSurfaceDescriptor = ^TWGPUSharedTextureMemoryIOSurfaceDescriptor;
  TWGPUSharedTextureMemoryIOSurfaceDescriptor = record
      {undefined structure}
    end;

  PWGPUSharedTextureMemoryOpaqueFDDescriptor = ^TWGPUSharedTextureMemoryOpaqueFDDescriptor;
  TWGPUSharedTextureMemoryOpaqueFDDescriptor = record
      {undefined structure}
    end;

  PWGPUSharedTextureMemoryVkDedicatedAllocationDescriptor = ^TWGPUSharedTextureMemoryVkDedicatedAllocationDescriptor;
  TWGPUSharedTextureMemoryVkDedicatedAllocationDescriptor = record
      {undefined structure}
    end;

  PWGPUSharedTextureMemoryVkImageLayoutBeginState = ^TWGPUSharedTextureMemoryVkImageLayoutBeginState;
  TWGPUSharedTextureMemoryVkImageLayoutBeginState = record
      {undefined structure}
    end;

  PWGPUSharedTextureMemoryVkImageLayoutEndState = ^TWGPUSharedTextureMemoryVkImageLayoutEndState;
  TWGPUSharedTextureMemoryVkImageLayoutEndState = record
      {undefined structure}
    end;

  PWGPUSharedTextureMemoryZirconHandleDescriptor = ^TWGPUSharedTextureMemoryZirconHandleDescriptor;
  TWGPUSharedTextureMemoryZirconHandleDescriptor = record
      {undefined structure}
    end;

  PWGPUStaticSamplerBindingLayout = ^TWGPUStaticSamplerBindingLayout;
  TWGPUStaticSamplerBindingLayout = record
      {undefined structure}
    end;

  PWGPUStencilFaceState = ^TWGPUStencilFaceState;
  TWGPUStencilFaceState = record
      {undefined structure}
    end;

  PWGPUStorageTextureBindingLayout = ^TWGPUStorageTextureBindingLayout;
  TWGPUStorageTextureBindingLayout = record
      {undefined structure}
    end;

  PWGPUSubgroupMatrixConfig = ^TWGPUSubgroupMatrixConfig;
  TWGPUSubgroupMatrixConfig = record
      {undefined structure}
    end;

  PWGPUSupportedFeatures = ^TWGPUSupportedFeatures;
  TWGPUSupportedFeatures = record
      {undefined structure}
    end;

  PWGPUSupportedInstanceFeatures = ^TWGPUSupportedInstanceFeatures;
  TWGPUSupportedInstanceFeatures = record
      {undefined structure}
    end;

  PWGPUSupportedWGSLLanguageFeatures = ^TWGPUSupportedWGSLLanguageFeatures;
  TWGPUSupportedWGSLLanguageFeatures = record
      {undefined structure}
    end;

  PWGPUSurfaceCapabilities = ^TWGPUSurfaceCapabilities;
  TWGPUSurfaceCapabilities = record
      {undefined structure}
    end;

  PWGPUSurfaceColorManagement = ^TWGPUSurfaceColorManagement;
  TWGPUSurfaceColorManagement = record
      {undefined structure}
    end;

  PWGPUSurfaceConfiguration = ^TWGPUSurfaceConfiguration;
  TWGPUSurfaceConfiguration = record
      {undefined structure}
    end;

  PWGPUSurfaceDescriptorFromWindowsCoreWindow = ^TWGPUSurfaceDescriptorFromWindowsCoreWindow;
  TWGPUSurfaceDescriptorFromWindowsCoreWindow = record
      {undefined structure}
    end;

  PWGPUSurfaceDescriptorFromWindowsUWPSwapChainPanel = ^TWGPUSurfaceDescriptorFromWindowsUWPSwapChainPanel;
  TWGPUSurfaceDescriptorFromWindowsUWPSwapChainPanel = record
      {undefined structure}
    end;

  PWGPUSurfaceDescriptorFromWindowsWinUISwapChainPanel = ^TWGPUSurfaceDescriptorFromWindowsWinUISwapChainPanel;
  TWGPUSurfaceDescriptorFromWindowsWinUISwapChainPanel = record
      {undefined structure}
    end;

  PWGPUSurfaceSourceAndroidNativeWindow = ^TWGPUSurfaceSourceAndroidNativeWindow;
  TWGPUSurfaceSourceAndroidNativeWindow = record
      {undefined structure}
    end;

  PWGPUSurfaceSourceMetalLayer = ^TWGPUSurfaceSourceMetalLayer;
  TWGPUSurfaceSourceMetalLayer = record
      {undefined structure}
    end;

  PWGPUSurfaceSourceWaylandSurface = ^TWGPUSurfaceSourceWaylandSurface;
  TWGPUSurfaceSourceWaylandSurface = record
      {undefined structure}
    end;

  PWGPUSurfaceSourceWindowsHWND = ^TWGPUSurfaceSourceWindowsHWND;
  TWGPUSurfaceSourceWindowsHWND = record
      {undefined structure}
    end;

  PWGPUSurfaceSourceXCBWindow = ^TWGPUSurfaceSourceXCBWindow;
  TWGPUSurfaceSourceXCBWindow = record
      {undefined structure}
    end;

  PWGPUSurfaceSourceXlibWindow = ^TWGPUSurfaceSourceXlibWindow;
  TWGPUSurfaceSourceXlibWindow = record
      {undefined structure}
    end;

  PWGPUSurfaceTexture = ^TWGPUSurfaceTexture;
  TWGPUSurfaceTexture = record
      {undefined structure}
    end;

  PWGPUTexelBufferBindingEntry = ^TWGPUTexelBufferBindingEntry;
  TWGPUTexelBufferBindingEntry = record
      {undefined structure}
    end;

  PWGPUTexelBufferBindingLayout = ^TWGPUTexelBufferBindingLayout;
  TWGPUTexelBufferBindingLayout = record
      {undefined structure}
    end;

  PWGPUTexelBufferViewDescriptor = ^TWGPUTexelBufferViewDescriptor;
  TWGPUTexelBufferViewDescriptor = record
      {undefined structure}
    end;

  PWGPUTexelCopyBufferLayout = ^TWGPUTexelCopyBufferLayout;
  TWGPUTexelCopyBufferLayout = record
      {undefined structure}
    end;

  PWGPUTextureBindingLayout = ^TWGPUTextureBindingLayout;
  TWGPUTextureBindingLayout = record
      {undefined structure}
    end;

  PWGPUTextureBindingViewDimension = ^TWGPUTextureBindingViewDimension;
  TWGPUTextureBindingViewDimension = record
      {undefined structure}
    end;

  PWGPUTextureComponentSwizzle = ^TWGPUTextureComponentSwizzle;
  TWGPUTextureComponentSwizzle = record
      {undefined structure}
    end;

  PWGPUUsageBindingResource = ^TWGPUUsageBindingResource;
  TWGPUUsageBindingResource = record
      {undefined structure}
    end;

  PWGPUVertexAttribute = ^TWGPUVertexAttribute;
  TWGPUVertexAttribute = record
      {undefined structure}
    end;

  PWGPUYCbCrVkDescriptor = ^TWGPUYCbCrVkDescriptor;
  TWGPUYCbCrVkDescriptor = record
      {undefined structure}
    end;

  PWGPUAdapterPropertiesMemoryHeaps = ^TWGPUAdapterPropertiesMemoryHeaps;
  TWGPUAdapterPropertiesMemoryHeaps = record
      {undefined structure}
    end;

  PWGPUAdapterPropertiesSubgroupMatrixConfigs = ^TWGPUAdapterPropertiesSubgroupMatrixConfigs;
  TWGPUAdapterPropertiesSubgroupMatrixConfigs = record
      {undefined structure}
    end;

  PWGPUAHardwareBufferProperties = ^TWGPUAHardwareBufferProperties;
  TWGPUAHardwareBufferProperties = record
      {undefined structure}
    end;

  PWGPUBindGroupEntry = ^TWGPUBindGroupEntry;
  TWGPUBindGroupEntry = record
      {undefined structure}
    end;

  PWGPUBindGroupLayoutEntry = ^TWGPUBindGroupLayoutEntry;
  TWGPUBindGroupLayoutEntry = record
      {undefined structure}
    end;

  PWGPUBlendState = ^TWGPUBlendState;
  TWGPUBlendState = record
      {undefined structure}
    end;

  PWGPUBufferDescriptor = ^TWGPUBufferDescriptor;
  TWGPUBufferDescriptor = record
      {undefined structure}
    end;

  PWGPUCommandEncoderDescriptor = ^TWGPUCommandEncoderDescriptor;
  TWGPUCommandEncoderDescriptor = record
      {undefined structure}
    end;

  PWGPUCompilationMessage = ^TWGPUCompilationMessage;
  TWGPUCompilationMessage = record
      {undefined structure}
    end;

  PWGPUComputePassDescriptor = ^TWGPUComputePassDescriptor;
  TWGPUComputePassDescriptor = record
      {undefined structure}
    end;

  PWGPUComputeState = ^TWGPUComputeState;
  TWGPUComputeState = record
      {undefined structure}
    end;

  PWGPUDawnDrmFormatCapabilities = ^TWGPUDawnDrmFormatCapabilities;
  TWGPUDawnDrmFormatCapabilities = record
      {undefined structure}
    end;

  PWGPUDepthStencilState = ^TWGPUDepthStencilState;
  TWGPUDepthStencilState = record
      {undefined structure}
    end;

  PWGPUExternalTextureDescriptor = ^TWGPUExternalTextureDescriptor;
  TWGPUExternalTextureDescriptor = record
      {undefined structure}
    end;

  PWGPUFutureWaitInfo = ^TWGPUFutureWaitInfo;
  TWGPUFutureWaitInfo = record
      {undefined structure}
    end;

  PWGPUImageCopyExternalTexture = ^TWGPUImageCopyExternalTexture;
  TWGPUImageCopyExternalTexture = record
      {undefined structure}
    end;

  PWGPUInstanceDescriptor = ^TWGPUInstanceDescriptor;
  TWGPUInstanceDescriptor = record
      {undefined structure}
    end;

  PWGPULimits = ^TWGPULimits;
  TWGPULimits = record
      {undefined structure}
    end;

  PWGPUPipelineLayoutPixelLocalStorage = ^TWGPUPipelineLayoutPixelLocalStorage;
  TWGPUPipelineLayoutPixelLocalStorage = record
      {undefined structure}
    end;

  PWGPURenderBundleEncoderDescriptor = ^TWGPURenderBundleEncoderDescriptor;
  TWGPURenderBundleEncoderDescriptor = record
      {undefined structure}
    end;

  PWGPURenderPassColorAttachment = ^TWGPURenderPassColorAttachment;
  TWGPURenderPassColorAttachment = record
      {undefined structure}
    end;

  PWGPURenderPassRenderAreaRect = ^TWGPURenderPassRenderAreaRect;
  TWGPURenderPassRenderAreaRect = record
      {undefined structure}
    end;

  PWGPURenderPassStorageAttachment = ^TWGPURenderPassStorageAttachment;
  TWGPURenderPassStorageAttachment = record
      {undefined structure}
    end;

  PWGPURequestAdapterOptions = ^TWGPURequestAdapterOptions;
  TWGPURequestAdapterOptions = record
      {undefined structure}
    end;

  PWGPUSamplerDescriptor = ^TWGPUSamplerDescriptor;
  TWGPUSamplerDescriptor = record
      {undefined structure}
    end;

  PWGPUShaderModuleDescriptor = ^TWGPUShaderModuleDescriptor;
  TWGPUShaderModuleDescriptor = record
      {undefined structure}
    end;

  PWGPUSharedBufferMemoryDescriptor = ^TWGPUSharedBufferMemoryDescriptor;
  TWGPUSharedBufferMemoryDescriptor = record
      {undefined structure}
    end;

  PWGPUSharedFenceDescriptor = ^TWGPUSharedFenceDescriptor;
  TWGPUSharedFenceDescriptor = record
      {undefined structure}
    end;

  PWGPUSharedFenceExportInfo = ^TWGPUSharedFenceExportInfo;
  TWGPUSharedFenceExportInfo = record
      {undefined structure}
    end;

  PWGPUSharedTextureMemoryAHardwareBufferProperties = ^TWGPUSharedTextureMemoryAHardwareBufferProperties;
  TWGPUSharedTextureMemoryAHardwareBufferProperties = record
      {undefined structure}
    end;

  PWGPUSharedTextureMemoryBeginAccessDescriptor = ^TWGPUSharedTextureMemoryBeginAccessDescriptor;
  TWGPUSharedTextureMemoryBeginAccessDescriptor = record
      {undefined structure}
    end;

  PWGPUSharedTextureMemoryDmaBufDescriptor = ^TWGPUSharedTextureMemoryDmaBufDescriptor;
  TWGPUSharedTextureMemoryDmaBufDescriptor = record
      {undefined structure}
    end;

  PWGPUSharedTextureMemoryMetalEndAccessState = ^TWGPUSharedTextureMemoryMetalEndAccessState;
  TWGPUSharedTextureMemoryMetalEndAccessState = record
      {undefined structure}
    end;

  PWGPUSurfaceDescriptor = ^TWGPUSurfaceDescriptor;
  TWGPUSurfaceDescriptor = record
      {undefined structure}
    end;

  PWGPUTexelCopyBufferInfo = ^TWGPUTexelCopyBufferInfo;
  TWGPUTexelCopyBufferInfo = record
      {undefined structure}
    end;

  PWGPUTexelCopyTextureInfo = ^TWGPUTexelCopyTextureInfo;
  TWGPUTexelCopyTextureInfo = record
      {undefined structure}
    end;

  PWGPUTextureComponentSwizzleDescriptor = ^TWGPUTextureComponentSwizzleDescriptor;
  TWGPUTextureComponentSwizzleDescriptor = record
      {undefined structure}
    end;

  PWGPUTextureDescriptor = ^TWGPUTextureDescriptor;
  TWGPUTextureDescriptor = record
      {undefined structure}
    end;

  PWGPUVertexBufferLayout = ^TWGPUVertexBufferLayout;
  TWGPUVertexBufferLayout = record
      {undefined structure}
    end;

  PWGPUAdapterInfo = ^TWGPUAdapterInfo;
  TWGPUAdapterInfo = record
      {undefined structure}
    end;

  PWGPUBindGroupDescriptor = ^TWGPUBindGroupDescriptor;
  TWGPUBindGroupDescriptor = record
      {undefined structure}
    end;

  PWGPUBindGroupLayoutDescriptor = ^TWGPUBindGroupLayoutDescriptor;
  TWGPUBindGroupLayoutDescriptor = record
      {undefined structure}
    end;

  PWGPUColorTargetState = ^TWGPUColorTargetState;
  TWGPUColorTargetState = record
      {undefined structure}
    end;

  PWGPUCompilationInfo = ^TWGPUCompilationInfo;
  TWGPUCompilationInfo = record
      {undefined structure}
    end;

  PWGPUComputePipelineDescriptor = ^TWGPUComputePipelineDescriptor;
  TWGPUComputePipelineDescriptor = record
      {undefined structure}
    end;

  PWGPUDawnFormatCapabilities = ^TWGPUDawnFormatCapabilities;
  TWGPUDawnFormatCapabilities = record
      {undefined structure}
    end;

  PWGPUDeviceDescriptor = ^TWGPUDeviceDescriptor;
  TWGPUDeviceDescriptor = record
      {undefined structure}
    end;

  PWGPUPipelineLayoutDescriptor = ^TWGPUPipelineLayoutDescriptor;
  TWGPUPipelineLayoutDescriptor = record
      {undefined structure}
    end;

  PWGPURenderPassPixelLocalStorage = ^TWGPURenderPassPixelLocalStorage;
  TWGPURenderPassPixelLocalStorage = record
      {undefined structure}
    end;

  PWGPUSharedTextureMemoryDescriptor = ^TWGPUSharedTextureMemoryDescriptor;
  TWGPUSharedTextureMemoryDescriptor = record
      {undefined structure}
    end;

  PWGPUSharedTextureMemoryEndAccessState = ^TWGPUSharedTextureMemoryEndAccessState;
  TWGPUSharedTextureMemoryEndAccessState = record
      {undefined structure}
    end;

  PWGPUSharedTextureMemoryProperties = ^TWGPUSharedTextureMemoryProperties;
  TWGPUSharedTextureMemoryProperties = record
      {undefined structure}
    end;

  PWGPUTextureViewDescriptor = ^TWGPUTextureViewDescriptor;
  TWGPUTextureViewDescriptor = record
      {undefined structure}
    end;

  PWGPUVertexState = ^TWGPUVertexState;
  TWGPUVertexState = record
      {undefined structure}
    end;

  PWGPUFragmentState = ^TWGPUFragmentState;
  TWGPUFragmentState = record
      {undefined structure}
    end;

  PWGPURenderPassDescriptor = ^TWGPURenderPassDescriptor;
  TWGPURenderPassDescriptor = record
      {undefined structure}
    end;

  PWGPURenderPipelineDescriptor = ^TWGPURenderPipelineDescriptor;
  TWGPURenderPipelineDescriptor = record
      {undefined structure}
    end;

{ Callback info structure forward declarations. }
  PWGPUBufferMapCallbackInfo = ^TWGPUBufferMapCallbackInfo;
  TWGPUBufferMapCallbackInfo = record
      {undefined structure}
    end;

  PWGPUCompilationInfoCallbackInfo = ^TWGPUCompilationInfoCallbackInfo;
  TWGPUCompilationInfoCallbackInfo = record
      {undefined structure}
    end;

  PWGPUCreateComputePipelineAsyncCallbackInfo = ^TWGPUCreateComputePipelineAsyncCallbackInfo;
  TWGPUCreateComputePipelineAsyncCallbackInfo = record
      {undefined structure}
    end;

  PWGPUCreateRenderPipelineAsyncCallbackInfo = ^TWGPUCreateRenderPipelineAsyncCallbackInfo;
  TWGPUCreateRenderPipelineAsyncCallbackInfo = record
      {undefined structure}
    end;

  PWGPUDawnLoadCacheDataCallbackInfo = ^TWGPUDawnLoadCacheDataCallbackInfo;
  TWGPUDawnLoadCacheDataCallbackInfo = record
      {undefined structure}
    end;

  PWGPUDawnStoreCacheDataCallbackInfo = ^TWGPUDawnStoreCacheDataCallbackInfo;
  TWGPUDawnStoreCacheDataCallbackInfo = record
      {undefined structure}
    end;

  PWGPUDeviceLostCallbackInfo = ^TWGPUDeviceLostCallbackInfo;
  TWGPUDeviceLostCallbackInfo = record
      {undefined structure}
    end;

  PWGPUDisposeCallbackInfo = ^TWGPUDisposeCallbackInfo;
  TWGPUDisposeCallbackInfo = record
      {undefined structure}
    end;

  PWGPULoggingCallbackInfo = ^TWGPULoggingCallbackInfo;
  TWGPULoggingCallbackInfo = record
      {undefined structure}
    end;

  PWGPUPopErrorScopeCallbackInfo = ^TWGPUPopErrorScopeCallbackInfo;
  TWGPUPopErrorScopeCallbackInfo = record
      {undefined structure}
    end;

  PWGPUQueueWorkDoneCallbackInfo = ^TWGPUQueueWorkDoneCallbackInfo;
  TWGPUQueueWorkDoneCallbackInfo = record
      {undefined structure}
    end;

  PWGPURequestAdapterCallbackInfo = ^TWGPURequestAdapterCallbackInfo;
  TWGPURequestAdapterCallbackInfo = record
      {undefined structure}
    end;

  PWGPURequestDeviceCallbackInfo = ^TWGPURequestDeviceCallbackInfo;
  TWGPURequestDeviceCallbackInfo = record
      {undefined structure}
    end;

  PWGPUUncapturedErrorCallbackInfo = ^TWGPUUncapturedErrorCallbackInfo;
  TWGPUUncapturedErrorCallbackInfo = record
      {undefined structure}
    end;

{ NOLINTBEGIN(cppcoreguidelines-use-enum-class) }

  PWGPUAdapterType = ^TWGPUAdapterType;
  TWGPUAdapterType =  Longint;
  Const
    WGPUAdapterType_DiscreteGPU = $00000001;
    WGPUAdapterType_IntegratedGPU = $00000002;
    WGPUAdapterType_CPU = $00000003;
    WGPUAdapterType_Unknown = $00000004;
    WGPUAdapterType_Force32 = $7FFFFFFF;
;
type
  PWGPUAddressMode = ^TWGPUAddressMode;
  TWGPUAddressMode =  Longint;
  Const
    WGPUAddressMode_Undefined = $00000000;
    WGPUAddressMode_ClampToEdge = $00000001;
    WGPUAddressMode_Repeat = $00000002;
    WGPUAddressMode_MirrorRepeat = $00000003;
    WGPUAddressMode_Force32 = $7FFFFFFF;
;
type
  PWGPUAlphaMode = ^TWGPUAlphaMode;
  TWGPUAlphaMode =  Longint;
  Const
    WGPUAlphaMode_Opaque = $00000001;
    WGPUAlphaMode_Premultiplied = $00000002;
    WGPUAlphaMode_Unpremultiplied = $00000003;
    WGPUAlphaMode_Force32 = $7FFFFFFF;
;
type
  PWGPUBackendType = ^TWGPUBackendType;
  TWGPUBackendType =  Longint;
  Const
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
;
type
  PWGPUBlendFactor = ^TWGPUBlendFactor;
  TWGPUBlendFactor =  Longint;
  Const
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
;
type
  PWGPUBlendOperation = ^TWGPUBlendOperation;
  TWGPUBlendOperation =  Longint;
  Const
    WGPUBlendOperation_Undefined = $00000000;
    WGPUBlendOperation_Add = $00000001;
    WGPUBlendOperation_Subtract = $00000002;
    WGPUBlendOperation_ReverseSubtract = $00000003;
    WGPUBlendOperation_Min = $00000004;
    WGPUBlendOperation_Max = $00000005;
    WGPUBlendOperation_Force32 = $7FFFFFFF;
;
type
  PWGPUBufferBindingType = ^TWGPUBufferBindingType;
  TWGPUBufferBindingType =  Longint;
  Const
    WGPUBufferBindingType_BindingNotUsed = $00000000;
    WGPUBufferBindingType_Undefined = $00000001;
    WGPUBufferBindingType_Uniform = $00000002;
    WGPUBufferBindingType_Storage = $00000003;
    WGPUBufferBindingType_ReadOnlyStorage = $00000004;
    WGPUBufferBindingType_Force32 = $7FFFFFFF;
;
type
  PWGPUBufferMapState = ^TWGPUBufferMapState;
  TWGPUBufferMapState =  Longint;
  Const
    WGPUBufferMapState_Unmapped = $00000001;
    WGPUBufferMapState_Pending = $00000002;
    WGPUBufferMapState_Mapped = $00000003;
    WGPUBufferMapState_Force32 = $7FFFFFFF;
;
type
  PWGPUCallbackMode = ^TWGPUCallbackMode;
  TWGPUCallbackMode =  Longint;
  Const
    WGPUCallbackMode_WaitAnyOnly = $00000001;
    WGPUCallbackMode_AllowProcessEvents = $00000002;
    WGPUCallbackMode_AllowSpontaneous = $00000003;
    WGPUCallbackMode_Force32 = $7FFFFFFF;
;
type
  PWGPUCallbackStatus = ^TWGPUCallbackStatus;
  TWGPUCallbackStatus =  Longint;
  Const
    WGPUCallbackStatus_Success = $00000001;
    WGPUCallbackStatus_Error = $00000002;
    WGPUCallbackStatus_Force32 = $7FFFFFFF;
;
type
  PWGPUColorSpacePrimariesDawn = ^TWGPUColorSpacePrimariesDawn;
  TWGPUColorSpacePrimariesDawn =  Longint;
  Const
    WGPUColorSpacePrimariesDawn_SRGB = $00000001;
    WGPUColorSpacePrimariesDawn_Rec709 = $00000001;
    WGPUColorSpacePrimariesDawn_Rec601 = $00000002;
    WGPUColorSpacePrimariesDawn_Rec2020 = $00000003;
    WGPUColorSpacePrimariesDawn_DisplayP3 = $00000004;
    WGPUColorSpacePrimariesDawn_Force32 = $7FFFFFFF;
;
type
  PWGPUColorSpaceTransferDawn = ^TWGPUColorSpaceTransferDawn;
  TWGPUColorSpaceTransferDawn =  Longint;
  Const
    WGPUColorSpaceTransferDawn_Identity = $00000001;
    WGPUColorSpaceTransferDawn_SRGB = $00000002;
    WGPUColorSpaceTransferDawn_DisplayP3 = $00000003;
    WGPUColorSpaceTransferDawn_SMPTE_170M = $00000004;
    WGPUColorSpaceTransferDawn_HLG = $00000005;
    WGPUColorSpaceTransferDawn_PQ = $00000006;
    WGPUColorSpaceTransferDawn_BT_1886 = $00000007;
    WGPUColorSpaceTransferDawn_Force32 = $7FFFFFFF;
;
type
  PWGPUColorSpaceYCbCrMatrixDawn = ^TWGPUColorSpaceYCbCrMatrixDawn;
  TWGPUColorSpaceYCbCrMatrixDawn =  Longint;
  Const
    WGPUColorSpaceYCbCrMatrixDawn_Identity = $00000001;
    WGPUColorSpaceYCbCrMatrixDawn_Rec601 = $00000002;
    WGPUColorSpaceYCbCrMatrixDawn_Rec709 = $00000003;
    WGPUColorSpaceYCbCrMatrixDawn_Rec2020 = $00000004;
    WGPUColorSpaceYCbCrMatrixDawn_Force32 = $7FFFFFFF;
;
type
  PWGPUColorSpaceYCbCrRangeDawn = ^TWGPUColorSpaceYCbCrRangeDawn;
  TWGPUColorSpaceYCbCrRangeDawn =  Longint;
  Const
    WGPUColorSpaceYCbCrRangeDawn_Identity = $00000001;
    WGPUColorSpaceYCbCrRangeDawn_Narrow = $00000002;
    WGPUColorSpaceYCbCrRangeDawn_Full = $00000003;
    WGPUColorSpaceYCbCrRangeDawn_Force32 = $7FFFFFFF;
;
type
  PWGPUCompareFunction = ^TWGPUCompareFunction;
  TWGPUCompareFunction =  Longint;
  Const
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
;
type
  PWGPUCompilationInfoRequestStatus = ^TWGPUCompilationInfoRequestStatus;
  TWGPUCompilationInfoRequestStatus =  Longint;
  Const
    WGPUCompilationInfoRequestStatus_Success = $00000001;
    WGPUCompilationInfoRequestStatus_CallbackCancelled = $00000002;
    WGPUCompilationInfoRequestStatus_Force32 = $7FFFFFFF;
;
type
  PWGPUCompilationMessageType = ^TWGPUCompilationMessageType;
  TWGPUCompilationMessageType =  Longint;
  Const
    WGPUCompilationMessageType_Error = $00000001;
    WGPUCompilationMessageType_Warning = $00000002;
    WGPUCompilationMessageType_Info = $00000003;
    WGPUCompilationMessageType_Force32 = $7FFFFFFF;
;
type
  PWGPUComponentSwizzle = ^TWGPUComponentSwizzle;
  TWGPUComponentSwizzle =  Longint;
  Const
    WGPUComponentSwizzle_Undefined = $00000000;
    WGPUComponentSwizzle_Zero = $00000001;
    WGPUComponentSwizzle_One = $00000002;
    WGPUComponentSwizzle_R = $00000003;
    WGPUComponentSwizzle_G = $00000004;
    WGPUComponentSwizzle_B = $00000005;
    WGPUComponentSwizzle_A = $00000006;
    WGPUComponentSwizzle_Force32 = $7FFFFFFF;
;
type
  PWGPUCompositeAlphaMode = ^TWGPUCompositeAlphaMode;
  TWGPUCompositeAlphaMode =  Longint;
  Const
    WGPUCompositeAlphaMode_Auto = $00000000;
    WGPUCompositeAlphaMode_Opaque = $00000001;
    WGPUCompositeAlphaMode_Premultiplied = $00000002;
    WGPUCompositeAlphaMode_Unpremultiplied = $00000003;
    WGPUCompositeAlphaMode_Inherit = $00000004;
    WGPUCompositeAlphaMode_Force32 = $7FFFFFFF;
;
type
  PWGPUCreatePipelineAsyncStatus = ^TWGPUCreatePipelineAsyncStatus;
  TWGPUCreatePipelineAsyncStatus =  Longint;
  Const
    WGPUCreatePipelineAsyncStatus_Success = $00000001;
    WGPUCreatePipelineAsyncStatus_CallbackCancelled = $00000002;
    WGPUCreatePipelineAsyncStatus_ValidationError = $00000003;
    WGPUCreatePipelineAsyncStatus_InternalError = $00000004;
    WGPUCreatePipelineAsyncStatus_Force32 = $7FFFFFFF;
;
type
  PWGPUCullMode = ^TWGPUCullMode;
  TWGPUCullMode =  Longint;
  Const
    WGPUCullMode_Undefined = $00000000;
    WGPUCullMode_None = $00000001;
    WGPUCullMode_Front = $00000002;
    WGPUCullMode_Back = $00000003;
    WGPUCullMode_Force32 = $7FFFFFFF;
;
type
  PWGPUDeviceLostReason = ^TWGPUDeviceLostReason;
  TWGPUDeviceLostReason =  Longint;
  Const
    WGPUDeviceLostReason_Unknown = $00000001;
    WGPUDeviceLostReason_Destroyed = $00000002;
    WGPUDeviceLostReason_CallbackCancelled = $00000003;
    WGPUDeviceLostReason_FailedCreation = $00000004;
    WGPUDeviceLostReason_Force32 = $7FFFFFFF;
;
type
  PWGPUErrorFilter = ^TWGPUErrorFilter;
  TWGPUErrorFilter =  Longint;
  Const
    WGPUErrorFilter_Validation = $00000001;
    WGPUErrorFilter_OutOfMemory = $00000002;
    WGPUErrorFilter_Internal = $00000003;
    WGPUErrorFilter_Force32 = $7FFFFFFF;
;
type
  PWGPUErrorType = ^TWGPUErrorType;
  TWGPUErrorType =  Longint;
  Const
    WGPUErrorType_NoError = $00000001;
    WGPUErrorType_Validation = $00000002;
    WGPUErrorType_OutOfMemory = $00000003;
    WGPUErrorType_Internal = $00000004;
    WGPUErrorType_Unknown = $00000005;
    WGPUErrorType_Force32 = $7FFFFFFF;
;
type
  PWGPUExternalTextureRotation = ^TWGPUExternalTextureRotation;
  TWGPUExternalTextureRotation =  Longint;
  Const
    WGPUExternalTextureRotation_Rotate0Degrees = $00000001;
    WGPUExternalTextureRotation_Rotate90Degrees = $00000002;
    WGPUExternalTextureRotation_Rotate180Degrees = $00000003;
    WGPUExternalTextureRotation_Rotate270Degrees = $00000004;
    WGPUExternalTextureRotation_Force32 = $7FFFFFFF;
;
type
  PWGPUFeatureLevel = ^TWGPUFeatureLevel;
  TWGPUFeatureLevel =  Longint;
  Const
    WGPUFeatureLevel_Undefined = $00000000;
    WGPUFeatureLevel_Compatibility = $00000001;
    WGPUFeatureLevel_Core = $00000002;
    WGPUFeatureLevel_Force32 = $7FFFFFFF;
;
type
  PWGPUFeatureName = ^TWGPUFeatureName;
  TWGPUFeatureName =  Longint;
  Const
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
;
type
  PWGPUFilterMode = ^TWGPUFilterMode;
  TWGPUFilterMode =  Longint;
  Const
    WGPUFilterMode_Undefined = $00000000;
    WGPUFilterMode_Nearest = $00000001;
    WGPUFilterMode_Linear = $00000002;
    WGPUFilterMode_Force32 = $7FFFFFFF;
;
type
  PWGPUFrontFace = ^TWGPUFrontFace;
  TWGPUFrontFace =  Longint;
  Const
    WGPUFrontFace_Undefined = $00000000;
    WGPUFrontFace_CCW = $00000001;
    WGPUFrontFace_CW = $00000002;
    WGPUFrontFace_Force32 = $7FFFFFFF;
;
type
  PWGPUIndexFormat = ^TWGPUIndexFormat;
  TWGPUIndexFormat =  Longint;
  Const
    WGPUIndexFormat_Undefined = $00000000;
    WGPUIndexFormat_Uint16 = $00000001;
    WGPUIndexFormat_Uint32 = $00000002;
    WGPUIndexFormat_Force32 = $7FFFFFFF;
;
type
  PWGPUInstanceFeatureName = ^TWGPUInstanceFeatureName;
  TWGPUInstanceFeatureName =  Longint;
  Const
    WGPUInstanceFeatureName_TimedWaitAny = $00000001;
    WGPUInstanceFeatureName_ShaderSourceSPIRV = $00000002;
    WGPUInstanceFeatureName_MultipleDevicesPerAdapter = $00000003;
    WGPUInstanceFeatureName_Force32 = $7FFFFFFF;
;
type
  PWGPULoadOp = ^TWGPULoadOp;
  TWGPULoadOp =  Longint;
  Const
    WGPULoadOp_Undefined = $00000000;
    WGPULoadOp_Load = $00000001;
    WGPULoadOp_Clear = $00000002;
    WGPULoadOp_ExpandResolveTexture = $00050003;
    WGPULoadOp_Force32 = $7FFFFFFF;
;
type
  PWGPULoggingType = ^TWGPULoggingType;
  TWGPULoggingType =  Longint;
  Const
    WGPULoggingType_Verbose = $00000001;
    WGPULoggingType_Info = $00000002;
    WGPULoggingType_Warning = $00000003;
    WGPULoggingType_Error = $00000004;
    WGPULoggingType_Force32 = $7FFFFFFF;
;
type
  PWGPUMapAsyncStatus = ^TWGPUMapAsyncStatus;
  TWGPUMapAsyncStatus =  Longint;
  Const
    WGPUMapAsyncStatus_Success = $00000001;
    WGPUMapAsyncStatus_CallbackCancelled = $00000002;
    WGPUMapAsyncStatus_Error = $00000003;
    WGPUMapAsyncStatus_Aborted = $00000004;
    WGPUMapAsyncStatus_Force32 = $7FFFFFFF;
;
type
  PWGPUMipmapFilterMode = ^TWGPUMipmapFilterMode;
  TWGPUMipmapFilterMode =  Longint;
  Const
    WGPUMipmapFilterMode_Undefined = $00000000;
    WGPUMipmapFilterMode_Nearest = $00000001;
    WGPUMipmapFilterMode_Linear = $00000002;
    WGPUMipmapFilterMode_Force32 = $7FFFFFFF;
;
type
  PWGPUOptionalBool = ^TWGPUOptionalBool;
  TWGPUOptionalBool =  Longint;
  Const
    WGPUOptionalBool_False = $00000000;
    WGPUOptionalBool_True = $00000001;
    WGPUOptionalBool_Undefined = $00000002;
    WGPUOptionalBool_Force32 = $7FFFFFFF;
;
type
  PWGPUPopErrorScopeStatus = ^TWGPUPopErrorScopeStatus;
  TWGPUPopErrorScopeStatus =  Longint;
  Const
    WGPUPopErrorScopeStatus_Success = $00000001;
    WGPUPopErrorScopeStatus_CallbackCancelled = $00000002;
    WGPUPopErrorScopeStatus_Error = $00000003;
    WGPUPopErrorScopeStatus_Force32 = $7FFFFFFF;
;
type
  PWGPUPowerPreference = ^TWGPUPowerPreference;
  TWGPUPowerPreference =  Longint;
  Const
    WGPUPowerPreference_Undefined = $00000000;
    WGPUPowerPreference_LowPower = $00000001;
    WGPUPowerPreference_HighPerformance = $00000002;
    WGPUPowerPreference_Force32 = $7FFFFFFF;
;
type
  PWGPUPredefinedColorSpace = ^TWGPUPredefinedColorSpace;
  TWGPUPredefinedColorSpace =  Longint;
  Const
    WGPUPredefinedColorSpace_SRGB = $00000001;
    WGPUPredefinedColorSpace_DisplayP3 = $00000002;
    WGPUPredefinedColorSpace_SRGBLinear = $00050003;
    WGPUPredefinedColorSpace_DisplayP3Linear = $00050004;
    WGPUPredefinedColorSpace_Rec2020Linear = $00050005;
    WGPUPredefinedColorSpace_Force32 = $7FFFFFFF;
;
type
  PWGPUPresentMode = ^TWGPUPresentMode;
  TWGPUPresentMode =  Longint;
  Const
    WGPUPresentMode_Undefined = $00000000;
    WGPUPresentMode_Fifo = $00000001;
    WGPUPresentMode_FifoRelaxed = $00000002;
    WGPUPresentMode_Immediate = $00000003;
    WGPUPresentMode_Mailbox = $00000004;
    WGPUPresentMode_Force32 = $7FFFFFFF;
;
type
  PWGPUPrimitiveTopology = ^TWGPUPrimitiveTopology;
  TWGPUPrimitiveTopology =  Longint;
  Const
    WGPUPrimitiveTopology_Undefined = $00000000;
    WGPUPrimitiveTopology_PointList = $00000001;
    WGPUPrimitiveTopology_LineList = $00000002;
    WGPUPrimitiveTopology_LineStrip = $00000003;
    WGPUPrimitiveTopology_TriangleList = $00000004;
    WGPUPrimitiveTopology_TriangleStrip = $00000005;
    WGPUPrimitiveTopology_Force32 = $7FFFFFFF;
;
type
  PWGPUQueryType = ^TWGPUQueryType;
  TWGPUQueryType =  Longint;
  Const
    WGPUQueryType_Occlusion = $00000001;
    WGPUQueryType_Timestamp = $00000002;
    WGPUQueryType_Force32 = $7FFFFFFF;
;
type
  PWGPUQueueWorkDoneStatus = ^TWGPUQueueWorkDoneStatus;
  TWGPUQueueWorkDoneStatus =  Longint;
  Const
    WGPUQueueWorkDoneStatus_Success = $00000001;
    WGPUQueueWorkDoneStatus_CallbackCancelled = $00000002;
    WGPUQueueWorkDoneStatus_Error = $00000003;
    WGPUQueueWorkDoneStatus_Force32 = $7FFFFFFF;
;
type
  PWGPURequestAdapterStatus = ^TWGPURequestAdapterStatus;
  TWGPURequestAdapterStatus =  Longint;
  Const
    WGPURequestAdapterStatus_Success = $00000001;
    WGPURequestAdapterStatus_CallbackCancelled = $00000002;
    WGPURequestAdapterStatus_Unavailable = $00000003;
    WGPURequestAdapterStatus_Error = $00000004;
    WGPURequestAdapterStatus_Force32 = $7FFFFFFF;
;
type
  PWGPURequestDeviceStatus = ^TWGPURequestDeviceStatus;
  TWGPURequestDeviceStatus =  Longint;
  Const
    WGPURequestDeviceStatus_Success = $00000001;
    WGPURequestDeviceStatus_CallbackCancelled = $00000002;
    WGPURequestDeviceStatus_Error = $00000003;
    WGPURequestDeviceStatus_Force32 = $7FFFFFFF;
;
type
  PWGPUResourceTableUsage = ^TWGPUResourceTableUsage;
  TWGPUResourceTableUsage =  Longint;
  Const
    WGPUResourceTableUsage_None = $00000001;
    WGPUResourceTableUsage_ReadOnly = $00000002;
    WGPUResourceTableUsage_Force32 = $7FFFFFFF;
;
type
  PWGPUSamplerBindingType = ^TWGPUSamplerBindingType;
  TWGPUSamplerBindingType =  Longint;
  Const
    WGPUSamplerBindingType_BindingNotUsed = $00000000;
    WGPUSamplerBindingType_Undefined = $00000001;
    WGPUSamplerBindingType_Filtering = $00000002;
    WGPUSamplerBindingType_NonFiltering = $00000003;
    WGPUSamplerBindingType_Comparison = $00000004;
    WGPUSamplerBindingType_Force32 = $7FFFFFFF;
;
type
  PWGPUSharedFenceType = ^TWGPUSharedFenceType;
  TWGPUSharedFenceType =  Longint;
  Const
    WGPUSharedFenceType_VkSemaphoreOpaqueFD = $00000001;
    WGPUSharedFenceType_SyncFD = $00000002;
    WGPUSharedFenceType_VkSemaphoreZirconHandle = $00000003;
    WGPUSharedFenceType_DXGISharedHandle = $00000004;
    WGPUSharedFenceType_MTLSharedEvent = $00000005;
    WGPUSharedFenceType_EGLSync = $00000006;
    WGPUSharedFenceType_Force32 = $7FFFFFFF;
;
type
  PWGPUStatus = ^TWGPUStatus;
  TWGPUStatus =  Longint;
  Const
    WGPUStatus_Success = $00000001;
    WGPUStatus_Error = $00000002;
    WGPUStatus_Force32 = $7FFFFFFF;
;
type
  PWGPUStencilOperation = ^TWGPUStencilOperation;
  TWGPUStencilOperation =  Longint;
  Const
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
;
type
  PWGPUStorageTextureAccess = ^TWGPUStorageTextureAccess;
  TWGPUStorageTextureAccess =  Longint;
  Const
    WGPUStorageTextureAccess_BindingNotUsed = $00000000;
    WGPUStorageTextureAccess_Undefined = $00000001;
    WGPUStorageTextureAccess_WriteOnly = $00000002;
    WGPUStorageTextureAccess_ReadOnly = $00000003;
    WGPUStorageTextureAccess_ReadWrite = $00000004;
    WGPUStorageTextureAccess_Force32 = $7FFFFFFF;
;
type
  PWGPUStoreOp = ^TWGPUStoreOp;
  TWGPUStoreOp =  Longint;
  Const
    WGPUStoreOp_Undefined = $00000000;
    WGPUStoreOp_Store = $00000001;
    WGPUStoreOp_Discard = $00000002;
    WGPUStoreOp_Force32 = $7FFFFFFF;
;
type
  PWGPUSType = ^TWGPUSType;
  TWGPUSType =  Longint;
  Const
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
;
type
  PWGPUSubgroupMatrixComponentType = ^TWGPUSubgroupMatrixComponentType;
  TWGPUSubgroupMatrixComponentType =  Longint;
  Const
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
;
type
  PWGPUSurfaceGetCurrentTextureStatus = ^TWGPUSurfaceGetCurrentTextureStatus;
  TWGPUSurfaceGetCurrentTextureStatus =  Longint;
  Const
    WGPUSurfaceGetCurrentTextureStatus_SuccessOptimal = $00000001;
    WGPUSurfaceGetCurrentTextureStatus_SuccessSuboptimal = $00000002;
    WGPUSurfaceGetCurrentTextureStatus_Timeout = $00000003;
    WGPUSurfaceGetCurrentTextureStatus_Outdated = $00000004;
    WGPUSurfaceGetCurrentTextureStatus_Lost = $00000005;
    WGPUSurfaceGetCurrentTextureStatus_Error = $00000006;
    WGPUSurfaceGetCurrentTextureStatus_Force32 = $7FFFFFFF;
;
type
  PWGPUTexelBufferAccess = ^TWGPUTexelBufferAccess;
  TWGPUTexelBufferAccess =  Longint;
  Const
    WGPUTexelBufferAccess_Undefined = $00000000;
    WGPUTexelBufferAccess_ReadOnly = $00000001;
    WGPUTexelBufferAccess_ReadWrite = $00000002;
    WGPUTexelBufferAccess_Force32 = $7FFFFFFF;
;
type
  PWGPUTextureAspect = ^TWGPUTextureAspect;
  TWGPUTextureAspect =  Longint;
  Const
    WGPUTextureAspect_Undefined = $00000000;
    WGPUTextureAspect_All = $00000001;
    WGPUTextureAspect_StencilOnly = $00000002;
    WGPUTextureAspect_DepthOnly = $00000003;
    WGPUTextureAspect_Plane0Only = $00050000;
    WGPUTextureAspect_Plane1Only = $00050001;
    WGPUTextureAspect_Plane2Only = $00050002;
    WGPUTextureAspect_Force32 = $7FFFFFFF;
;
type
  PWGPUTextureDimension = ^TWGPUTextureDimension;
  TWGPUTextureDimension =  Longint;
  Const
    WGPUTextureDimension_Undefined = $00000000;
    WGPUTextureDimension_1D = $00000001;
    WGPUTextureDimension_2D = $00000002;
    WGPUTextureDimension_3D = $00000003;
    WGPUTextureDimension_Force32 = $7FFFFFFF;
;
type
  PWGPUTextureFormat = ^TWGPUTextureFormat;
  TWGPUTextureFormat =  Longint;
  Const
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
;
type
  PWGPUTextureSampleType = ^TWGPUTextureSampleType;
  TWGPUTextureSampleType =  Longint;
  Const
    WGPUTextureSampleType_BindingNotUsed = $00000000;
    WGPUTextureSampleType_Undefined = $00000001;
    WGPUTextureSampleType_Float = $00000002;
    WGPUTextureSampleType_UnfilterableFloat = $00000003;
    WGPUTextureSampleType_Depth = $00000004;
    WGPUTextureSampleType_Sint = $00000005;
    WGPUTextureSampleType_Uint = $00000006;
    WGPUTextureSampleType_Force32 = $7FFFFFFF;
;
type
  PWGPUTextureViewDimension = ^TWGPUTextureViewDimension;
  TWGPUTextureViewDimension =  Longint;
  Const
    WGPUTextureViewDimension_Undefined = $00000000;
    WGPUTextureViewDimension_1D = $00000001;
    WGPUTextureViewDimension_2D = $00000002;
    WGPUTextureViewDimension_2DArray = $00000003;
    WGPUTextureViewDimension_Cube = $00000004;
    WGPUTextureViewDimension_CubeArray = $00000005;
    WGPUTextureViewDimension_3D = $00000006;
    WGPUTextureViewDimension_Force32 = $7FFFFFFF;
;
type
  PWGPUToneMappingMode = ^TWGPUToneMappingMode;
  TWGPUToneMappingMode =  Longint;
  Const
    WGPUToneMappingMode_Standard = $00000001;
    WGPUToneMappingMode_Extended = $00000002;
    WGPUToneMappingMode_Force32 = $7FFFFFFF;
;
type
  PWGPUVertexFormat = ^TWGPUVertexFormat;
  TWGPUVertexFormat =  Longint;
  Const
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
;
type
  PWGPUVertexStepMode = ^TWGPUVertexStepMode;
  TWGPUVertexStepMode =  Longint;
  Const
    WGPUVertexStepMode_Undefined = $00000000;
    WGPUVertexStepMode_Vertex = $00000001;
    WGPUVertexStepMode_Instance = $00000002;
    WGPUVertexStepMode_Force32 = $7FFFFFFF;
;
type
  PWGPUWaitStatus = ^TWGPUWaitStatus;
  TWGPUWaitStatus =  Longint;
  Const
    WGPUWaitStatus_Success = $00000001;
    WGPUWaitStatus_TimedOut = $00000002;
    WGPUWaitStatus_Error = $00000003;
    WGPUWaitStatus_Force32 = $7FFFFFFF;
;
type
  PWGPUWGSLLanguageFeatureName = ^TWGPUWGSLLanguageFeatureName;
  TWGPUWGSLLanguageFeatureName =  Longint;
  Const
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
;
{xxxxxxxxxxxxxxxxxxxxxxxxxxx

typedef WGPUFlags WGPUBufferUsage;
static const WGPUBufferUsage WGPUBufferUsage_None = 0x0000000000000000;
static const WGPUBufferUsage WGPUBufferUsage_MapRead = 0x0000000000000001;
static const WGPUBufferUsage WGPUBufferUsage_MapWrite = 0x0000000000000002;
static const WGPUBufferUsage WGPUBufferUsage_CopySrc = 0x0000000000000004;
static const WGPUBufferUsage WGPUBufferUsage_CopyDst = 0x0000000000000008;
static const WGPUBufferUsage WGPUBufferUsage_Index = 0x0000000000000010;
static const WGPUBufferUsage WGPUBufferUsage_Vertex = 0x0000000000000020;
static const WGPUBufferUsage WGPUBufferUsage_Uniform = 0x0000000000000040;
static const WGPUBufferUsage WGPUBufferUsage_Storage = 0x0000000000000080;
static const WGPUBufferUsage WGPUBufferUsage_Indirect = 0x0000000000000100;
static const WGPUBufferUsage WGPUBufferUsage_QueryResolve = 0x0000000000000200;
static const WGPUBufferUsage WGPUBufferUsage_TexelBuffer = 0x0000000000000400;

typedef WGPUFlags WGPUColorWriteMask;
static const WGPUColorWriteMask WGPUColorWriteMask_None = 0x0000000000000000;
static const WGPUColorWriteMask WGPUColorWriteMask_Red = 0x0000000000000001;
static const WGPUColorWriteMask WGPUColorWriteMask_Green = 0x0000000000000002;
static const WGPUColorWriteMask WGPUColorWriteMask_Blue = 0x0000000000000004;
static const WGPUColorWriteMask WGPUColorWriteMask_Alpha = 0x0000000000000008;
static const WGPUColorWriteMask WGPUColorWriteMask_All = 0x000000000000000F;

typedef WGPUFlags WGPUHeapProperty;
static const WGPUHeapProperty WGPUHeapProperty_None = 0x0000000000000000;
static const WGPUHeapProperty WGPUHeapProperty_DeviceLocal = 0x0000000000000001;
static const WGPUHeapProperty WGPUHeapProperty_HostVisible = 0x0000000000000002;
static const WGPUHeapProperty WGPUHeapProperty_HostCoherent = 0x0000000000000004;
static const WGPUHeapProperty WGPUHeapProperty_HostUncached = 0x0000000000000008;
static const WGPUHeapProperty WGPUHeapProperty_HostCached = 0x0000000000000010;

typedef WGPUFlags WGPUMapMode;
static const WGPUMapMode WGPUMapMode_None = 0x0000000000000000;
static const WGPUMapMode WGPUMapMode_Read = 0x0000000000000001;
static const WGPUMapMode WGPUMapMode_Write = 0x0000000000000002;

typedef WGPUFlags WGPUShaderStage;
static const WGPUShaderStage WGPUShaderStage_None = 0x0000000000000000;
static const WGPUShaderStage WGPUShaderStage_Vertex = 0x0000000000000001;
static const WGPUShaderStage WGPUShaderStage_Fragment = 0x0000000000000002;
static const WGPUShaderStage WGPUShaderStage_Compute = 0x0000000000000004;

typedef WGPUFlags WGPUTextureUsage;
static const WGPUTextureUsage WGPUTextureUsage_None = 0x0000000000000000;
static const WGPUTextureUsage WGPUTextureUsage_CopySrc = 0x0000000000000001;
static const WGPUTextureUsage WGPUTextureUsage_CopyDst = 0x0000000000000002;
static const WGPUTextureUsage WGPUTextureUsage_TextureBinding = 0x0000000000000004;
static const WGPUTextureUsage WGPUTextureUsage_StorageBinding = 0x0000000000000008;
static const WGPUTextureUsage WGPUTextureUsage_RenderAttachment = 0x0000000000000010;
static const WGPUTextureUsage WGPUTextureUsage_TransientAttachment = 0x0000000000000020;
static const WGPUTextureUsage WGPUTextureUsage_StorageAttachment = 0x0000000000000040;

 }
type

  TWGPUCallback = procedure (userdata:pointer);cdecl;

  TWGPUProc = procedure (para1:pointer);cdecl;
{ Callback function pointers }

  TWGPUBufferMapCallback = procedure (status:TWGPUMapAsyncStatus; message:TWGPUStringView; userdata1:pointer; userdata2:pointer);cdecl;
(* Const before declarator ignored *)

  TWGPUCompilationInfoCallback = procedure (status:TWGPUCompilationInfoRequestStatus; compilationInfo:PWGPUCompilationInfo; userdata1:pointer; userdata2:pointer);cdecl;

  TWGPUCreateComputePipelineAsyncCallback = procedure (status:TWGPUCreatePipelineAsyncStatus; pipeline:TWGPUComputePipeline; message:TWGPUStringView; userdata1:pointer; userdata2:pointer);cdecl;

  TWGPUCreateRenderPipelineAsyncCallback = procedure (status:TWGPUCreatePipelineAsyncStatus; pipeline:TWGPURenderPipeline; message:TWGPUStringView; userdata1:pointer; userdata2:pointer);cdecl;
(* Const before declarator ignored *)

  TWGPUDawnLoadCacheDataCallback = function (keySize:Tsize_t; key:Puint8_t; valueSize:Tsize_t; value:Puint8_t; userdata1:pointer; 
               userdata2:pointer):Tsize_t;cdecl;
(* Const before declarator ignored *)
(* Const before declarator ignored *)

  TWGPUDawnStoreCacheDataCallback = procedure (keySize:Tsize_t; key:Puint8_t; valueSize:Tsize_t; value:Puint8_t; userdata1:pointer; 
                userdata2:pointer);cdecl;
(* Const before declarator ignored *)

  TWGPUDeviceLostCallback = procedure (device:PWGPUDevice; reason:TWGPUDeviceLostReason; message:TWGPUStringView; userdata1:pointer; userdata2:pointer);cdecl;

  TWGPUDisposeCallback = procedure (status:TWGPUCallbackStatus; userdata1:pointer; userdata2:pointer);cdecl;

  TWGPULoggingCallback = procedure (_type:TWGPULoggingType; message:TWGPUStringView; userdata1:pointer; userdata2:pointer);cdecl;

  TWGPUPopErrorScopeCallback = procedure (status:TWGPUPopErrorScopeStatus; _type:TWGPUErrorType; message:TWGPUStringView; userdata1:pointer; userdata2:pointer);cdecl;

  TWGPUQueueWorkDoneCallback = procedure (status:TWGPUQueueWorkDoneStatus; message:TWGPUStringView; userdata1:pointer; userdata2:pointer);cdecl;

  TWGPURequestAdapterCallback = procedure (status:TWGPURequestAdapterStatus; adapter:TWGPUAdapter; message:TWGPUStringView; userdata1:pointer; userdata2:pointer);cdecl;

  TWGPURequestDeviceCallback = procedure (status:TWGPURequestDeviceStatus; device:TWGPUDevice; message:TWGPUStringView; userdata1:pointer; userdata2:pointer);cdecl;
(* Const before declarator ignored *)

  TWGPUUncapturedErrorCallback = procedure (device:PWGPUDevice; _type:TWGPUErrorType; message:TWGPUStringView; userdata1:pointer; userdata2:pointer);cdecl;

  PWGPUChainedStruct = ^TWGPUChainedStruct;
  TWGPUChainedStruct = record
      next : PWGPUChainedStruct;
      sType : TWGPUSType;
    end;

  PWGPUBufferMapCallbackInfo = ^TWGPUBufferMapCallbackInfo;
  TWGPUBufferMapCallbackInfo = record
      nextInChain : PWGPUChainedStruct;
      mode : TWGPUCallbackMode;
      callback : TWGPUBufferMapCallback;
      userdata1 : pointer;
      userdata2 : pointer;
    end;

  PWGPUCompilationInfoCallbackInfo = ^TWGPUCompilationInfoCallbackInfo;
  TWGPUCompilationInfoCallbackInfo = record
      nextInChain : PWGPUChainedStruct;
      mode : TWGPUCallbackMode;
      callback : TWGPUCompilationInfoCallback;
      userdata1 : pointer;
      userdata2 : pointer;
    end;

  PWGPUCreateComputePipelineAsyncCallbackInfo = ^TWGPUCreateComputePipelineAsyncCallbackInfo;
  TWGPUCreateComputePipelineAsyncCallbackInfo = record
      nextInChain : PWGPUChainedStruct;
      mode : TWGPUCallbackMode;
      callback : TWGPUCreateComputePipelineAsyncCallback;
      userdata1 : pointer;
      userdata2 : pointer;
    end;

  PWGPUCreateRenderPipelineAsyncCallbackInfo = ^TWGPUCreateRenderPipelineAsyncCallbackInfo;
  TWGPUCreateRenderPipelineAsyncCallbackInfo = record
      nextInChain : PWGPUChainedStruct;
      mode : TWGPUCallbackMode;
      callback : TWGPUCreateRenderPipelineAsyncCallback;
      userdata1 : pointer;
      userdata2 : pointer;
    end;

  PWGPUDawnLoadCacheDataCallbackInfo = ^TWGPUDawnLoadCacheDataCallbackInfo;
  TWGPUDawnLoadCacheDataCallbackInfo = record
      nextInChain : PWGPUChainedStruct;
      callback : TWGPUDawnLoadCacheDataCallback;
      userdata1 : pointer;
      userdata2 : pointer;
    end;

  PWGPUDawnStoreCacheDataCallbackInfo = ^TWGPUDawnStoreCacheDataCallbackInfo;
  TWGPUDawnStoreCacheDataCallbackInfo = record
      nextInChain : PWGPUChainedStruct;
      callback : TWGPUDawnStoreCacheDataCallback;
      userdata1 : pointer;
      userdata2 : pointer;
    end;

  PWGPUDeviceLostCallbackInfo = ^TWGPUDeviceLostCallbackInfo;
  TWGPUDeviceLostCallbackInfo = record
      nextInChain : PWGPUChainedStruct;
      mode : TWGPUCallbackMode;
      callback : TWGPUDeviceLostCallback;
      userdata1 : pointer;
      userdata2 : pointer;
    end;

  PWGPUDisposeCallbackInfo = ^TWGPUDisposeCallbackInfo;
  TWGPUDisposeCallbackInfo = record
      nextInChain : PWGPUChainedStruct;
      mode : TWGPUCallbackMode;
      callback : TWGPUDisposeCallback;
      userdata1 : pointer;
      userdata2 : pointer;
    end;

  PWGPULoggingCallbackInfo = ^TWGPULoggingCallbackInfo;
  TWGPULoggingCallbackInfo = record
      nextInChain : PWGPUChainedStruct;
      callback : TWGPULoggingCallback;
      userdata1 : pointer;
      userdata2 : pointer;
    end;

  PWGPUPopErrorScopeCallbackInfo = ^TWGPUPopErrorScopeCallbackInfo;
  TWGPUPopErrorScopeCallbackInfo = record
      nextInChain : PWGPUChainedStruct;
      mode : TWGPUCallbackMode;
      callback : TWGPUPopErrorScopeCallback;
      userdata1 : pointer;
      userdata2 : pointer;
    end;

  PWGPUQueueWorkDoneCallbackInfo = ^TWGPUQueueWorkDoneCallbackInfo;
  TWGPUQueueWorkDoneCallbackInfo = record
      nextInChain : PWGPUChainedStruct;
      mode : TWGPUCallbackMode;
      callback : TWGPUQueueWorkDoneCallback;
      userdata1 : pointer;
      userdata2 : pointer;
    end;

  PWGPURequestAdapterCallbackInfo = ^TWGPURequestAdapterCallbackInfo;
  TWGPURequestAdapterCallbackInfo = record
      nextInChain : PWGPUChainedStruct;
      mode : TWGPUCallbackMode;
      callback : TWGPURequestAdapterCallback;
      userdata1 : pointer;
      userdata2 : pointer;
    end;

  PWGPURequestDeviceCallbackInfo = ^TWGPURequestDeviceCallbackInfo;
  TWGPURequestDeviceCallbackInfo = record
      nextInChain : PWGPUChainedStruct;
      mode : TWGPUCallbackMode;
      callback : TWGPURequestDeviceCallback;
      userdata1 : pointer;
      userdata2 : pointer;
    end;

  PWGPUUncapturedErrorCallbackInfo = ^TWGPUUncapturedErrorCallbackInfo;
  TWGPUUncapturedErrorCallbackInfo = record
      nextInChain : PWGPUChainedStruct;
      callback : TWGPUUncapturedErrorCallback;
      userdata1 : pointer;
      userdata2 : pointer;
    end;
{ Can be chained in WGPUAdapterInfo }

  PWGPUAdapterPropertiesD3D = ^TWGPUAdapterPropertiesD3D;
  TWGPUAdapterPropertiesD3D = record
      chain : TWGPUChainedStruct;
      shaderModel : Tuint32_t;
      adapterLUIDLowPart : Tuint32_t;
      adapterLUIDHighPart : Tuint32_t;
    end;
{ Can be chained in WGPUAdapterInfo }

  PWGPUAdapterPropertiesDrm = ^TWGPUAdapterPropertiesDrm;
  TWGPUAdapterPropertiesDrm = record
      chain : TWGPUChainedStruct;
      hasPrimary : TWGPUBool;
      hasRender : TWGPUBool;
      primaryMajor : Tuint64_t;
      primaryMinor : Tuint64_t;
      renderMajor : Tuint64_t;
      renderMinor : Tuint64_t;
    end;
{ Can be chained in WGPUAdapterInfo }

  PWGPUAdapterPropertiesVk = ^TWGPUAdapterPropertiesVk;
  TWGPUAdapterPropertiesVk = record
      chain : TWGPUChainedStruct;
      driverVersion : Tuint32_t;
    end;
{ Can be chained in WGPUAdapterInfo }

  PWGPUAdapterPropertiesWGPU = ^TWGPUAdapterPropertiesWGPU;
  TWGPUAdapterPropertiesWGPU = record
      chain : TWGPUChainedStruct;
      backendType : TWGPUBackendType;
    end;

  PWGPUBindingResource = ^TWGPUBindingResource;
  TWGPUBindingResource = record
      nextInChain : PWGPUChainedStruct;
      buffer : TWGPUBuffer;
      offset : Tuint64_t;
      size : Tuint64_t;
      sampler : TWGPUSampler;
      textureView : TWGPUTextureView;
    end;

  PWGPUBlendComponent = ^TWGPUBlendComponent;
  TWGPUBlendComponent = record
      operation : TWGPUBlendOperation;
      srcFactor : TWGPUBlendFactor;
      dstFactor : TWGPUBlendFactor;
    end;

  PWGPUBufferBindingLayout = ^TWGPUBufferBindingLayout;
  TWGPUBufferBindingLayout = record
      nextInChain : PWGPUChainedStruct;
      _type : TWGPUBufferBindingType;
      hasDynamicOffset : TWGPUBool;
      minBindingSize : Tuint64_t;
    end;
{ Can be chained in WGPUBufferDescriptor }

  PWGPUBufferHostMappedPointer = ^TWGPUBufferHostMappedPointer;
  TWGPUBufferHostMappedPointer = record
      chain : TWGPUChainedStruct;
      pointer : pointer;
      disposeCallback : TWGPUCallback;
      userdata : pointer;
    end;

  PWGPUColor = ^TWGPUColor;
  TWGPUColor = record
      r : Tdouble;
      g : Tdouble;
      b : Tdouble;
      a : Tdouble;
    end;

  PWGPUColorSpaceDawn = ^TWGPUColorSpaceDawn;
  TWGPUColorSpaceDawn = record
      nextInChain : PWGPUChainedStruct;
      primaries : TWGPUColorSpacePrimariesDawn;
      transfer : TWGPUColorSpaceTransferDawn;
      yCbCrRange : TWGPUColorSpaceYCbCrRangeDawn;
      yCbCrMatrix : TWGPUColorSpaceYCbCrMatrixDawn;
      hdrReferenceWhiteLuminance : single;
    end;
{ Can be chained in WGPUColorTargetState }

  PWGPUColorTargetStateExpandResolveTextureDawn = ^TWGPUColorTargetStateExpandResolveTextureDawn;
  TWGPUColorTargetStateExpandResolveTextureDawn = record
      chain : TWGPUChainedStruct;
      enabled : TWGPUBool;
    end;

  PWGPUCommandBufferDescriptor = ^TWGPUCommandBufferDescriptor;
  TWGPUCommandBufferDescriptor = record
      nextInChain : PWGPUChainedStruct;
      _label : TWGPUStringView;
    end;
{ Can be chained in WGPULimits }

  PWGPUCompatibilityModeLimits = ^TWGPUCompatibilityModeLimits;
  TWGPUCompatibilityModeLimits = record
      chain : TWGPUChainedStruct;
      maxStorageBuffersInVertexStage : Tuint32_t;
      maxStorageTexturesInVertexStage : Tuint32_t;
      maxStorageBuffersInFragmentStage : Tuint32_t;
      maxStorageTexturesInFragmentStage : Tuint32_t;
    end;

  PWGPUConstantEntry = ^TWGPUConstantEntry;
  TWGPUConstantEntry = record
      nextInChain : PWGPUChainedStruct;
      key : TWGPUStringView;
      value : Tdouble;
    end;
(* Const before declarator ignored *)
(* Const before declarator ignored *)
(* Const before declarator ignored *)

  PWGPUCopyTextureForBrowserOptions = ^TWGPUCopyTextureForBrowserOptions;
  TWGPUCopyTextureForBrowserOptions = record
      nextInChain : PWGPUChainedStruct;
      flipY : TWGPUBool;
      needsColorSpaceConversion : TWGPUBool;
      srcAlphaMode : TWGPUAlphaMode;
      srcTransferFunctionParameters : Psingle;
      conversionMatrix : Psingle;
      dstTransferFunctionParameters : Psingle;
      dstAlphaMode : TWGPUAlphaMode;
      internalUsage : TWGPUBool;
    end;
{ Can be chained in WGPUAdapterInfo }

  PWGPUDawnAdapterPropertiesPowerPreference = ^TWGPUDawnAdapterPropertiesPowerPreference;
  TWGPUDawnAdapterPropertiesPowerPreference = record
      chain : TWGPUChainedStruct;
      powerPreference : TWGPUPowerPreference;
    end;
{ Can be chained in WGPUBufferDescriptor }

  PWGPUDawnBufferDescriptorErrorInfoFromWireClient = ^TWGPUDawnBufferDescriptorErrorInfoFromWireClient;
  TWGPUDawnBufferDescriptorErrorInfoFromWireClient = record
      chain : TWGPUChainedStruct;
      outOfMemory : TWGPUBool;
    end;
{ Can be chained in WGPUDeviceDescriptor }

  PWGPUDawnCacheDeviceDescriptor = ^TWGPUDawnCacheDeviceDescriptor;
  TWGPUDawnCacheDeviceDescriptor = record
      chain : TWGPUChainedStruct;
      isolationKey : TWGPUStringView;
      dawnLoadCacheDataCallbackInfo : TWGPUDawnLoadCacheDataCallbackInfo;
      dawnStoreCacheDataCallbackInfo : TWGPUDawnStoreCacheDataCallbackInfo;
    end;
{ Can be chained in WGPUCompilationMessage }

  PWGPUDawnCompilationMessageUtf16 = ^TWGPUDawnCompilationMessageUtf16;
  TWGPUDawnCompilationMessageUtf16 = record
      chain : TWGPUChainedStruct;
      linePos : Tuint64_t;
      offset : Tuint64_t;
      length : Tuint64_t;
    end;
{ Can be chained in WGPUDeviceDescriptor }

  PWGPUDawnConsumeAdapterDescriptor = ^TWGPUDawnConsumeAdapterDescriptor;
  TWGPUDawnConsumeAdapterDescriptor = record
      chain : TWGPUChainedStruct;
      consumeAdapter : TWGPUBool;
    end;
{ Can be chained in WGPUDeviceDescriptor }

  PWGPUDawnDeviceAllocatorControl = ^TWGPUDawnDeviceAllocatorControl;
  TWGPUDawnDeviceAllocatorControl = record
      chain : TWGPUChainedStruct;
      allocatorHeapBlockSize : Tsize_t;
    end;

  PWGPUDawnDrmFormatProperties = ^TWGPUDawnDrmFormatProperties;
  TWGPUDawnDrmFormatProperties = record
      modifier : Tuint64_t;
      modifierPlaneCount : Tuint32_t;
    end;
{ Can be chained in WGPUCommandEncoderDescriptor }

  PWGPUDawnEncoderInternalUsageDescriptor = ^TWGPUDawnEncoderInternalUsageDescriptor;
  TWGPUDawnEncoderInternalUsageDescriptor = record
      chain : TWGPUChainedStruct;
      useInternalUsages : TWGPUBool;
    end;
{ Can be chained in WGPUBufferDescriptor }

  PWGPUDawnFakeBufferOOMForTesting = ^TWGPUDawnFakeBufferOOMForTesting;
  TWGPUDawnFakeBufferOOMForTesting = record
      chain : TWGPUChainedStruct;
      fakeOOMAtWireClientMap : TWGPUBool;
      fakeOOMAtNativeMap : TWGPUBool;
      fakeOOMAtDevice : TWGPUBool;
    end;
{ Can be chained in WGPUDeviceDescriptor }

  PWGPUDawnFakeDeviceInitializeErrorForTesting = ^TWGPUDawnFakeDeviceInitializeErrorForTesting;
  TWGPUDawnFakeDeviceInitializeErrorForTesting = record
      chain : TWGPUChainedStruct;
    end;
{ Can be chained in WGPULimits }

  PWGPUDawnHostMappedPointerLimits = ^TWGPUDawnHostMappedPointerLimits;
  TWGPUDawnHostMappedPointerLimits = record
      chain : TWGPUChainedStruct;
      hostMappedPointerAlignment : Tuint32_t;
    end;

  PWGPUDawnInjectedInvalidSType = ^TWGPUDawnInjectedInvalidSType;
  TWGPUDawnInjectedInvalidSType = record
      chain : TWGPUChainedStruct;
      invalidSType : TWGPUSType;
    end;
{ Can be chained in WGPURenderPassDescriptor }

  PWGPUDawnRenderPassSampleCount = ^TWGPUDawnRenderPassSampleCount;
  TWGPUDawnRenderPassSampleCount = record
      chain : TWGPUChainedStruct;
      sampleCount : Tuint32_t;
    end;
{ Can be chained in WGPUShaderModuleDescriptor }

  PWGPUDawnShaderModuleSPIRVOptionsDescriptor = ^TWGPUDawnShaderModuleSPIRVOptionsDescriptor;
  TWGPUDawnShaderModuleSPIRVOptionsDescriptor = record
      chain : TWGPUChainedStruct;
      allowNonUniformDerivatives : TWGPUBool;
    end;
{ Can be chained in WGPUShaderModuleDescriptor }
(* Const before declarator ignored *)

  PWGPUDawnShaderSourceSPIRV = ^TWGPUDawnShaderSourceSPIRV;
  TWGPUDawnShaderSourceSPIRV = record
      chain : TWGPUChainedStruct;
      codeSize : Tsize_t;
      code : Puint32_t;
    end;
{ Can be chained in WGPULimits }

  PWGPUDawnTexelCopyBufferRowAlignmentLimits = ^TWGPUDawnTexelCopyBufferRowAlignmentLimits;
  TWGPUDawnTexelCopyBufferRowAlignmentLimits = record
      chain : TWGPUChainedStruct;
      minTexelCopyBufferRowAlignment : Tuint32_t;
    end;
{ Can be chained in WGPUTextureDescriptor }

  PWGPUDawnTextureInternalUsageDescriptor = ^TWGPUDawnTextureInternalUsageDescriptor;
  TWGPUDawnTextureInternalUsageDescriptor = record
      chain : TWGPUChainedStruct;
      internalUsage : TWGPUTextureUsage;
    end;
{ Can be chained in WGPUInstanceDescriptor }
{ Can be chained in WGPURequestAdapterOptions }
{ Can be chained in WGPUDeviceDescriptor }
(* Const before type ignored *)
(* Const before declarator ignored *)
(* Const before type ignored *)
(* Const before declarator ignored *)

  PWGPUDawnTogglesDescriptor = ^TWGPUDawnTogglesDescriptor;
  TWGPUDawnTogglesDescriptor = record
      chain : TWGPUChainedStruct;
      enabledToggleCount : Tsize_t;
      enabledToggles : ^Pchar;
      disabledToggleCount : Tsize_t;
      disabledToggles : ^Pchar;
    end;
{ Can be chained in WGPUInstanceDescriptor }
(* Const before type ignored *)
(* Const before declarator ignored *)

  PWGPUDawnWGSLBlocklist = ^TWGPUDawnWGSLBlocklist;
  TWGPUDawnWGSLBlocklist = record
      chain : TWGPUChainedStruct;
      blocklistedFeatureCount : Tsize_t;
      blocklistedFeatures : ^Pchar;
    end;
{ Can be chained in WGPUInstanceDescriptor }

  PWGPUDawnWireWGSLControl = ^TWGPUDawnWireWGSLControl;
  TWGPUDawnWireWGSLControl = record
      chain : TWGPUChainedStruct;
      enableExperimental : TWGPUBool;
      enableUnsafe : TWGPUBool;
      enableTesting : TWGPUBool;
    end;
{ Can be chained in WGPUSurfaceDescriptor }

  PWGPUEmscriptenSurfaceSourceCanvasHTMLSelector = ^TWGPUEmscriptenSurfaceSourceCanvasHTMLSelector;
  TWGPUEmscriptenSurfaceSourceCanvasHTMLSelector = record
      chain : TWGPUChainedStruct;
      selector : TWGPUStringView;
    end;

  PWGPUExtent2D = ^TWGPUExtent2D;
  TWGPUExtent2D = record
      width : Tuint32_t;
      height : Tuint32_t;
    end;

  PWGPUExtent3D = ^TWGPUExtent3D;
  TWGPUExtent3D = record
      width : Tuint32_t;
      height : Tuint32_t;
      depthOrArrayLayers : Tuint32_t;
    end;
{ Can be chained in WGPUBindGroupEntry }

  PWGPUExternalTextureBindingEntry = ^TWGPUExternalTextureBindingEntry;
  TWGPUExternalTextureBindingEntry = record
      chain : TWGPUChainedStruct;
      externalTexture : TWGPUExternalTexture;
    end;
{ Can be chained in WGPUBindGroupLayoutEntry }

  PWGPUExternalTextureBindingLayout = ^TWGPUExternalTextureBindingLayout;
  TWGPUExternalTextureBindingLayout = record
      chain : TWGPUChainedStruct;
    end;

  PWGPUFuture = ^TWGPUFuture;
  TWGPUFuture = record
      id : Tuint64_t;
    end;

  PWGPUInstanceLimits = ^TWGPUInstanceLimits;
  TWGPUInstanceLimits = record
      nextInChain : PWGPUChainedStruct;
      timedWaitAnyMaxCount : Tsize_t;
    end;

  PWGPUINTERNAL_HAVE_EMDAWNWEBGPU_HEADER = ^TWGPUINTERNAL_HAVE_EMDAWNWEBGPU_HEADER;
  TWGPUINTERNAL_HAVE_EMDAWNWEBGPU_HEADER = record
      unused : TWGPUBool;
    end;

  PWGPUMemoryHeapInfo = ^TWGPUMemoryHeapInfo;
  TWGPUMemoryHeapInfo = record
      properties : TWGPUHeapProperty;
      size : Tuint64_t;
    end;

  PWGPUMultisampleState = ^TWGPUMultisampleState;
  TWGPUMultisampleState = record
      nextInChain : PWGPUChainedStruct;
      count : Tuint32_t;
      mask : Tuint32_t;
      alphaToCoverageEnabled : TWGPUBool;
    end;

  PWGPUOrigin2D = ^TWGPUOrigin2D;
  TWGPUOrigin2D = record
      x : Tuint32_t;
      y : Tuint32_t;
    end;

  PWGPUOrigin3D = ^TWGPUOrigin3D;
  TWGPUOrigin3D = record
      x : Tuint32_t;
      y : Tuint32_t;
      z : Tuint32_t;
    end;

  PWGPUPassTimestampWrites = ^TWGPUPassTimestampWrites;
  TWGPUPassTimestampWrites = record
      nextInChain : PWGPUChainedStruct;
      querySet : TWGPUQuerySet;
      beginningOfPassWriteIndex : Tuint32_t;
      endOfPassWriteIndex : Tuint32_t;
    end;
{ Can be chained in WGPUPipelineLayoutDescriptor }

  PWGPUPipelineLayoutResourceTable = ^TWGPUPipelineLayoutResourceTable;
  TWGPUPipelineLayoutResourceTable = record
      chain : TWGPUChainedStruct;
      usesResourceTable : TWGPUBool;
    end;

  PWGPUPipelineLayoutStorageAttachment = ^TWGPUPipelineLayoutStorageAttachment;
  TWGPUPipelineLayoutStorageAttachment = record
      nextInChain : PWGPUChainedStruct;
      offset : Tuint64_t;
      format : TWGPUTextureFormat;
    end;

  PWGPUPrimitiveState = ^TWGPUPrimitiveState;
  TWGPUPrimitiveState = record
      nextInChain : PWGPUChainedStruct;
      topology : TWGPUPrimitiveTopology;
      stripIndexFormat : TWGPUIndexFormat;
      frontFace : TWGPUFrontFace;
      cullMode : TWGPUCullMode;
      unclippedDepth : TWGPUBool;
    end;

  PWGPUQuerySetDescriptor = ^TWGPUQuerySetDescriptor;
  TWGPUQuerySetDescriptor = record
      nextInChain : PWGPUChainedStruct;
      _label : TWGPUStringView;
      _type : TWGPUQueryType;
      count : Tuint32_t;
    end;

  PWGPUQueueDescriptor = ^TWGPUQueueDescriptor;
  TWGPUQueueDescriptor = record
      nextInChain : PWGPUChainedStruct;
      _label : TWGPUStringView;
    end;

  PWGPURenderBundleDescriptor = ^TWGPURenderBundleDescriptor;
  TWGPURenderBundleDescriptor = record
      nextInChain : PWGPUChainedStruct;
      _label : TWGPUStringView;
    end;
{ Can be chained in WGPURenderBundleEncoderDescriptor }

  PWGPURenderBundleEncoderResourceTable = ^TWGPURenderBundleEncoderResourceTable;
  TWGPURenderBundleEncoderResourceTable = record
      chain : TWGPUChainedStruct;
      usesResourceTable : TWGPUBool;
    end;

  PWGPURenderPassDepthStencilAttachment = ^TWGPURenderPassDepthStencilAttachment;
  TWGPURenderPassDepthStencilAttachment = record
      nextInChain : PWGPUChainedStruct;
      view : TWGPUTextureView;
      depthLoadOp : TWGPULoadOp;
      depthStoreOp : TWGPUStoreOp;
      depthClearValue : single;
      depthReadOnly : TWGPUBool;
      stencilLoadOp : TWGPULoadOp;
      stencilStoreOp : TWGPUStoreOp;
      stencilClearValue : Tuint32_t;
      stencilReadOnly : TWGPUBool;
    end;
{ Can be chained in WGPURenderPassDescriptor }

  PWGPURenderPassDescriptorResolveRect = ^TWGPURenderPassDescriptorResolveRect;
  TWGPURenderPassDescriptorResolveRect = record
      chain : TWGPUChainedStruct;
      colorOffsetX : Tuint32_t;
      colorOffsetY : Tuint32_t;
      resolveOffsetX : Tuint32_t;
      resolveOffsetY : Tuint32_t;
      width : Tuint32_t;
      height : Tuint32_t;
    end;
{ Can be chained in WGPURenderPassDescriptor }

  PWGPURenderPassMaxDrawCount = ^TWGPURenderPassMaxDrawCount;
  TWGPURenderPassMaxDrawCount = record
      chain : TWGPUChainedStruct;
      maxDrawCount : Tuint64_t;
    end;
{ Can be chained in WGPURequestAdapterOptions }

  PWGPURequestAdapterWebGPUBackendOptions = ^TWGPURequestAdapterWebGPUBackendOptions;
  TWGPURequestAdapterWebGPUBackendOptions = record
      chain : TWGPUChainedStruct;
    end;
{ Can be chained in WGPURequestAdapterOptions }

  PWGPURequestAdapterWebXROptions = ^TWGPURequestAdapterWebXROptions;
  TWGPURequestAdapterWebXROptions = record
      chain : TWGPUChainedStruct;
      xrCompatible : TWGPUBool;
    end;

  PWGPUResourceTableDescriptor = ^TWGPUResourceTableDescriptor;
  TWGPUResourceTableDescriptor = record
      nextInChain : PWGPUChainedStruct;
      _label : TWGPUStringView;
      size : Tuint32_t;
    end;

  PWGPUSamplerBindingLayout = ^TWGPUSamplerBindingLayout;
  TWGPUSamplerBindingLayout = record
      nextInChain : PWGPUChainedStruct;
      _type : TWGPUSamplerBindingType;
    end;
{ Can be chained in WGPUShaderModuleDescriptor }

  PWGPUShaderModuleCompilationOptions = ^TWGPUShaderModuleCompilationOptions;
  TWGPUShaderModuleCompilationOptions = record
      chain : TWGPUChainedStruct;
      strictMath : TWGPUBool;
    end;
{ Can be chained in WGPUShaderModuleDescriptor }
(* Const before declarator ignored *)

  PWGPUShaderSourceSPIRV = ^TWGPUShaderSourceSPIRV;
  TWGPUShaderSourceSPIRV = record
      chain : TWGPUChainedStruct;
      codeSize : Tuint32_t;
      code : Puint32_t;
    end;
{ Can be chained in WGPUShaderModuleDescriptor }

  PWGPUShaderSourceWGSL = ^TWGPUShaderSourceWGSL;
  TWGPUShaderSourceWGSL = record
      chain : TWGPUChainedStruct;
      code : TWGPUStringView;
    end;
(* Const before declarator ignored *)
(* Const before declarator ignored *)

  PWGPUSharedBufferMemoryBeginAccessDescriptor = ^TWGPUSharedBufferMemoryBeginAccessDescriptor;
  TWGPUSharedBufferMemoryBeginAccessDescriptor = record
      nextInChain : PWGPUChainedStruct;
      initialized : TWGPUBool;
      fenceCount : Tsize_t;
      fences : PWGPUSharedFence;
      signaledValueCount : Tsize_t;
      signaledValues : Puint64_t;
    end;
(* Const before declarator ignored *)
(* Const before declarator ignored *)

  PWGPUSharedBufferMemoryEndAccessState = ^TWGPUSharedBufferMemoryEndAccessState;
  TWGPUSharedBufferMemoryEndAccessState = record
      nextInChain : PWGPUChainedStruct;
      initialized : TWGPUBool;
      fenceCount : Tsize_t;
      fences : PWGPUSharedFence;
      signaledValueCount : Tsize_t;
      signaledValues : Puint64_t;
    end;
{ Can be chained in WGPUSharedBufferMemoryDescriptor }

  PWGPUSharedBufferMemoryFromWindowsHandleDescriptor = ^TWGPUSharedBufferMemoryFromWindowsHandleDescriptor;
  TWGPUSharedBufferMemoryFromWindowsHandleDescriptor = record
      chain : TWGPUChainedStruct;
      handle : pointer;
      size : Tuint64_t;
    end;
{ Can be chained in WGPUSharedBufferMemoryDescriptor }

  PWGPUSharedBufferMemoryHostPointerDescriptor = ^TWGPUSharedBufferMemoryHostPointerDescriptor;
  TWGPUSharedBufferMemoryHostPointerDescriptor = record
      chain : TWGPUChainedStruct;
      pointer : pointer;
      size : Tuint64_t;
      disposeCallbackInfo : TWGPUDisposeCallbackInfo;
    end;

  PWGPUSharedBufferMemoryProperties = ^TWGPUSharedBufferMemoryProperties;
  TWGPUSharedBufferMemoryProperties = record
      nextInChain : PWGPUChainedStruct;
      usage : TWGPUBufferUsage;
      size : Tuint64_t;
    end;
{ Can be chained in WGPUSharedFenceDescriptor }

  PWGPUSharedFenceDXGISharedHandleDescriptor = ^TWGPUSharedFenceDXGISharedHandleDescriptor;
  TWGPUSharedFenceDXGISharedHandleDescriptor = record
      chain : TWGPUChainedStruct;
      handle : pointer;
    end;
{ Can be chained in WGPUSharedFenceExportInfo }

  PWGPUSharedFenceDXGISharedHandleExportInfo = ^TWGPUSharedFenceDXGISharedHandleExportInfo;
  TWGPUSharedFenceDXGISharedHandleExportInfo = record
      chain : TWGPUChainedStruct;
      handle : pointer;
    end;
{ Can be chained in WGPUSharedFenceDescriptor }

  PWGPUSharedFenceEGLSyncDescriptor = ^TWGPUSharedFenceEGLSyncDescriptor;
  TWGPUSharedFenceEGLSyncDescriptor = record
      chain : TWGPUChainedStruct;
      sync : pointer;
    end;
{ Can be chained in WGPUSharedFenceExportInfo }

  PWGPUSharedFenceEGLSyncExportInfo = ^TWGPUSharedFenceEGLSyncExportInfo;
  TWGPUSharedFenceEGLSyncExportInfo = record
      chain : TWGPUChainedStruct;
      sync : pointer;
    end;
{ Can be chained in WGPUSharedFenceDescriptor }

  PWGPUSharedFenceMTLSharedEventDescriptor = ^TWGPUSharedFenceMTLSharedEventDescriptor;
  TWGPUSharedFenceMTLSharedEventDescriptor = record
      chain : TWGPUChainedStruct;
      sharedEvent : pointer;
    end;
{ Can be chained in WGPUSharedFenceExportInfo }

  PWGPUSharedFenceMTLSharedEventExportInfo = ^TWGPUSharedFenceMTLSharedEventExportInfo;
  TWGPUSharedFenceMTLSharedEventExportInfo = record
      chain : TWGPUChainedStruct;
      sharedEvent : pointer;
    end;
{ Can be chained in WGPUSharedFenceDescriptor }

  PWGPUSharedFenceSyncFDDescriptor = ^TWGPUSharedFenceSyncFDDescriptor;
  TWGPUSharedFenceSyncFDDescriptor = record
      chain : TWGPUChainedStruct;
      handle : longint;
    end;
{ Can be chained in WGPUSharedFenceExportInfo }

  PWGPUSharedFenceSyncFDExportInfo = ^TWGPUSharedFenceSyncFDExportInfo;
  TWGPUSharedFenceSyncFDExportInfo = record
      chain : TWGPUChainedStruct;
      handle : longint;
    end;
{ Can be chained in WGPUSharedFenceDescriptor }

  PWGPUSharedFenceVkSemaphoreOpaqueFDDescriptor = ^TWGPUSharedFenceVkSemaphoreOpaqueFDDescriptor;
  TWGPUSharedFenceVkSemaphoreOpaqueFDDescriptor = record
      chain : TWGPUChainedStruct;
      handle : longint;
    end;
{ Can be chained in WGPUSharedFenceExportInfo }

  PWGPUSharedFenceVkSemaphoreOpaqueFDExportInfo = ^TWGPUSharedFenceVkSemaphoreOpaqueFDExportInfo;
  TWGPUSharedFenceVkSemaphoreOpaqueFDExportInfo = record
      chain : TWGPUChainedStruct;
      handle : longint;
    end;
{ Can be chained in WGPUSharedFenceDescriptor }

  PWGPUSharedFenceVkSemaphoreZirconHandleDescriptor = ^TWGPUSharedFenceVkSemaphoreZirconHandleDescriptor;
  TWGPUSharedFenceVkSemaphoreZirconHandleDescriptor = record
      chain : TWGPUChainedStruct;
      handle : Tuint32_t;
    end;
{ Can be chained in WGPUSharedFenceExportInfo }

  PWGPUSharedFenceVkSemaphoreZirconHandleExportInfo = ^TWGPUSharedFenceVkSemaphoreZirconHandleExportInfo;
  TWGPUSharedFenceVkSemaphoreZirconHandleExportInfo = record
      chain : TWGPUChainedStruct;
      handle : Tuint32_t;
    end;
{ Can be chained in WGPUSharedTextureMemoryDescriptor }

  PWGPUSharedTextureMemoryAHardwareBufferDescriptor = ^TWGPUSharedTextureMemoryAHardwareBufferDescriptor;
  TWGPUSharedTextureMemoryAHardwareBufferDescriptor = record
      chain : TWGPUChainedStruct;
      handle : pointer;
    end;
{ Can be chained in WGPUSharedTextureMemoryBeginAccessDescriptor }

  PWGPUSharedTextureMemoryD3D11BeginState = ^TWGPUSharedTextureMemoryD3D11BeginState;
  TWGPUSharedTextureMemoryD3D11BeginState = record
      chain : TWGPUChainedStruct;
      requiresEndAccessFence : TWGPUBool;
    end;
{ Can be chained in WGPUSharedTextureMemoryBeginAccessDescriptor }

  PWGPUSharedTextureMemoryD3DSwapchainBeginState = ^TWGPUSharedTextureMemoryD3DSwapchainBeginState;
  TWGPUSharedTextureMemoryD3DSwapchainBeginState = record
      chain : TWGPUChainedStruct;
      isSwapchain : TWGPUBool;
    end;

  PWGPUSharedTextureMemoryDmaBufPlane = ^TWGPUSharedTextureMemoryDmaBufPlane;
  TWGPUSharedTextureMemoryDmaBufPlane = record
      fd : longint;
      offset : Tuint64_t;
      stride : Tuint32_t;
    end;
{ Can be chained in WGPUSharedTextureMemoryDescriptor }

  PWGPUSharedTextureMemoryDXGISharedHandleDescriptor = ^TWGPUSharedTextureMemoryDXGISharedHandleDescriptor;
  TWGPUSharedTextureMemoryDXGISharedHandleDescriptor = record
      chain : TWGPUChainedStruct;
      handle : pointer;
      useKeyedMutex : TWGPUBool;
    end;
{ Can be chained in WGPUSharedTextureMemoryDescriptor }

  PWGPUSharedTextureMemoryEGLImageDescriptor = ^TWGPUSharedTextureMemoryEGLImageDescriptor;
  TWGPUSharedTextureMemoryEGLImageDescriptor = record
      chain : TWGPUChainedStruct;
      image : pointer;
    end;
{ Can be chained in WGPUSharedTextureMemoryDescriptor }

  PWGPUSharedTextureMemoryIOSurfaceDescriptor = ^TWGPUSharedTextureMemoryIOSurfaceDescriptor;
  TWGPUSharedTextureMemoryIOSurfaceDescriptor = record
      chain : TWGPUChainedStruct;
      ioSurface : pointer;
      allowStorageBinding : TWGPUBool;
    end;
{ Can be chained in WGPUSharedTextureMemoryDescriptor }
(* Const before declarator ignored *)

  PWGPUSharedTextureMemoryOpaqueFDDescriptor = ^TWGPUSharedTextureMemoryOpaqueFDDescriptor;
  TWGPUSharedTextureMemoryOpaqueFDDescriptor = record
      chain : TWGPUChainedStruct;
      vkImageCreateInfo : pointer;
      memoryFD : longint;
      memoryTypeIndex : Tuint32_t;
      allocationSize : Tuint64_t;
      dedicatedAllocation : TWGPUBool;
    end;
{ Can be chained in WGPUSharedTextureMemoryDescriptor }

  PWGPUSharedTextureMemoryVkDedicatedAllocationDescriptor = ^TWGPUSharedTextureMemoryVkDedicatedAllocationDescriptor;
  TWGPUSharedTextureMemoryVkDedicatedAllocationDescriptor = record
      chain : TWGPUChainedStruct;
      dedicatedAllocation : TWGPUBool;
    end;
{ Can be chained in WGPUSharedTextureMemoryBeginAccessDescriptor }

  PWGPUSharedTextureMemoryVkImageLayoutBeginState = ^TWGPUSharedTextureMemoryVkImageLayoutBeginState;
  TWGPUSharedTextureMemoryVkImageLayoutBeginState = record
      chain : TWGPUChainedStruct;
      oldLayout : Tint32_t;
      newLayout : Tint32_t;
    end;
{ Can be chained in WGPUSharedTextureMemoryEndAccessState }

  PWGPUSharedTextureMemoryVkImageLayoutEndState = ^TWGPUSharedTextureMemoryVkImageLayoutEndState;
  TWGPUSharedTextureMemoryVkImageLayoutEndState = record
      chain : TWGPUChainedStruct;
      oldLayout : Tint32_t;
      newLayout : Tint32_t;
    end;
{ Can be chained in WGPUSharedTextureMemoryDescriptor }

  PWGPUSharedTextureMemoryZirconHandleDescriptor = ^TWGPUSharedTextureMemoryZirconHandleDescriptor;
  TWGPUSharedTextureMemoryZirconHandleDescriptor = record
      chain : TWGPUChainedStruct;
      memoryFD : Tuint32_t;
      allocationSize : Tuint64_t;
    end;
{ Can be chained in WGPUBindGroupLayoutEntry }

  PWGPUStaticSamplerBindingLayout = ^TWGPUStaticSamplerBindingLayout;
  TWGPUStaticSamplerBindingLayout = record
      chain : TWGPUChainedStruct;
      sampler : TWGPUSampler;
      sampledTextureBinding : Tuint32_t;
    end;

  PWGPUStencilFaceState = ^TWGPUStencilFaceState;
  TWGPUStencilFaceState = record
      compare : TWGPUCompareFunction;
      failOp : TWGPUStencilOperation;
      depthFailOp : TWGPUStencilOperation;
      passOp : TWGPUStencilOperation;
    end;

  PWGPUStorageTextureBindingLayout = ^TWGPUStorageTextureBindingLayout;
  TWGPUStorageTextureBindingLayout = record
      nextInChain : PWGPUChainedStruct;
      access : TWGPUStorageTextureAccess;
      format : TWGPUTextureFormat;
      viewDimension : TWGPUTextureViewDimension;
    end;

  PWGPUSubgroupMatrixConfig = ^TWGPUSubgroupMatrixConfig;
  TWGPUSubgroupMatrixConfig = record
      componentType : TWGPUSubgroupMatrixComponentType;
      resultComponentType : TWGPUSubgroupMatrixComponentType;
      M : Tuint32_t;
      N : Tuint32_t;
      K : Tuint32_t;
      minSubgroupSize : Tuint32_t;
      maxSubgroupSize : Tuint32_t;
    end;
(* Const before declarator ignored *)

  PWGPUSupportedFeatures = ^TWGPUSupportedFeatures;
  TWGPUSupportedFeatures = record
      featureCount : Tsize_t;
      features : PWGPUFeatureName;
    end;
(* Const before declarator ignored *)

  PWGPUSupportedInstanceFeatures = ^TWGPUSupportedInstanceFeatures;
  TWGPUSupportedInstanceFeatures = record
      featureCount : Tsize_t;
      features : PWGPUInstanceFeatureName;
    end;
(* Const before declarator ignored *)

  PWGPUSupportedWGSLLanguageFeatures = ^TWGPUSupportedWGSLLanguageFeatures;
  TWGPUSupportedWGSLLanguageFeatures = record
      featureCount : Tsize_t;
      features : PWGPUWGSLLanguageFeatureName;
    end;
(* Const before declarator ignored *)
(* Const before declarator ignored *)
(* Const before declarator ignored *)

  PWGPUSurfaceCapabilities = ^TWGPUSurfaceCapabilities;
  TWGPUSurfaceCapabilities = record
      nextInChain : PWGPUChainedStruct;
      usages : TWGPUTextureUsage;
      formatCount : Tsize_t;
      formats : PWGPUTextureFormat;
      presentModeCount : Tsize_t;
      presentModes : PWGPUPresentMode;
      alphaModeCount : Tsize_t;
      alphaModes : PWGPUCompositeAlphaMode;
    end;
{ Can be chained in WGPUSurfaceDescriptor }

  PWGPUSurfaceColorManagement = ^TWGPUSurfaceColorManagement;
  TWGPUSurfaceColorManagement = record
      chain : TWGPUChainedStruct;
      colorSpace : TWGPUPredefinedColorSpace;
      toneMappingMode : TWGPUToneMappingMode;
    end;
(* Const before declarator ignored *)

  PWGPUSurfaceConfiguration = ^TWGPUSurfaceConfiguration;
  TWGPUSurfaceConfiguration = record
      nextInChain : PWGPUChainedStruct;
      device : TWGPUDevice;
      format : TWGPUTextureFormat;
      usage : TWGPUTextureUsage;
      width : Tuint32_t;
      height : Tuint32_t;
      viewFormatCount : Tsize_t;
      viewFormats : PWGPUTextureFormat;
      alphaMode : TWGPUCompositeAlphaMode;
      presentMode : TWGPUPresentMode;
    end;
{ Can be chained in WGPUSurfaceDescriptor }

  PWGPUSurfaceDescriptorFromWindowsCoreWindow = ^TWGPUSurfaceDescriptorFromWindowsCoreWindow;
  TWGPUSurfaceDescriptorFromWindowsCoreWindow = record
      chain : TWGPUChainedStruct;
      coreWindow : pointer;
    end;
{ Can be chained in WGPUSurfaceDescriptor }

  PWGPUSurfaceDescriptorFromWindowsUWPSwapChainPanel = ^TWGPUSurfaceDescriptorFromWindowsUWPSwapChainPanel;
  TWGPUSurfaceDescriptorFromWindowsUWPSwapChainPanel = record
      chain : TWGPUChainedStruct;
      swapChainPanel : pointer;
    end;
{ Can be chained in WGPUSurfaceDescriptor }

  PWGPUSurfaceDescriptorFromWindowsWinUISwapChainPanel = ^TWGPUSurfaceDescriptorFromWindowsWinUISwapChainPanel;
  TWGPUSurfaceDescriptorFromWindowsWinUISwapChainPanel = record
      chain : TWGPUChainedStruct;
      swapChainPanel : pointer;
    end;
{ Can be chained in WGPUSurfaceDescriptor }

  PWGPUSurfaceSourceAndroidNativeWindow = ^TWGPUSurfaceSourceAndroidNativeWindow;
  TWGPUSurfaceSourceAndroidNativeWindow = record
      chain : TWGPUChainedStruct;
      window : pointer;
    end;
{ Can be chained in WGPUSurfaceDescriptor }

  PWGPUSurfaceSourceMetalLayer = ^TWGPUSurfaceSourceMetalLayer;
  TWGPUSurfaceSourceMetalLayer = record
      chain : TWGPUChainedStruct;
      layer : pointer;
    end;
{ Can be chained in WGPUSurfaceDescriptor }

  PWGPUSurfaceSourceWaylandSurface = ^TWGPUSurfaceSourceWaylandSurface;
  TWGPUSurfaceSourceWaylandSurface = record
      chain : TWGPUChainedStruct;
      display : pointer;
      surface : pointer;
    end;
{ Can be chained in WGPUSurfaceDescriptor }

  PWGPUSurfaceSourceWindowsHWND = ^TWGPUSurfaceSourceWindowsHWND;
  TWGPUSurfaceSourceWindowsHWND = record
      chain : TWGPUChainedStruct;
      hinstance : pointer;
      hwnd : pointer;
    end;
{ Can be chained in WGPUSurfaceDescriptor }

  PWGPUSurfaceSourceXCBWindow = ^TWGPUSurfaceSourceXCBWindow;
  TWGPUSurfaceSourceXCBWindow = record
      chain : TWGPUChainedStruct;
      connection : pointer;
      window : Tuint32_t;
    end;
{ Can be chained in WGPUSurfaceDescriptor }

  PWGPUSurfaceSourceXlibWindow = ^TWGPUSurfaceSourceXlibWindow;
  TWGPUSurfaceSourceXlibWindow = record
      chain : TWGPUChainedStruct;
      display : pointer;
      window : Tuint64_t;
    end;

  PWGPUSurfaceTexture = ^TWGPUSurfaceTexture;
  TWGPUSurfaceTexture = record
      nextInChain : PWGPUChainedStruct;
      texture : TWGPUTexture;
      status : TWGPUSurfaceGetCurrentTextureStatus;
    end;
{ Can be chained in WGPUBindGroupEntry }

  PWGPUTexelBufferBindingEntry = ^TWGPUTexelBufferBindingEntry;
  TWGPUTexelBufferBindingEntry = record
      chain : TWGPUChainedStruct;
      texelBufferView : TWGPUTexelBufferView;
    end;
{ Can be chained in WGPUBindGroupLayoutEntry }

  PWGPUTexelBufferBindingLayout = ^TWGPUTexelBufferBindingLayout;
  TWGPUTexelBufferBindingLayout = record
      chain : TWGPUChainedStruct;
      access : TWGPUTexelBufferAccess;
      format : TWGPUTextureFormat;
    end;

  PWGPUTexelBufferViewDescriptor = ^TWGPUTexelBufferViewDescriptor;
  TWGPUTexelBufferViewDescriptor = record
      nextInChain : PWGPUChainedStruct;
      _label : TWGPUStringView;
      format : TWGPUTextureFormat;
      offset : Tuint64_t;
      size : Tuint64_t;
    end;

  PWGPUTexelCopyBufferLayout = ^TWGPUTexelCopyBufferLayout;
  TWGPUTexelCopyBufferLayout = record
      offset : Tuint64_t;
      bytesPerRow : Tuint32_t;
      rowsPerImage : Tuint32_t;
    end;

  PWGPUTextureBindingLayout = ^TWGPUTextureBindingLayout;
  TWGPUTextureBindingLayout = record
      nextInChain : PWGPUChainedStruct;
      sampleType : TWGPUTextureSampleType;
      viewDimension : TWGPUTextureViewDimension;
      multisampled : TWGPUBool;
    end;
{ Can be chained in WGPUTextureDescriptor }

  PWGPUTextureBindingViewDimension = ^TWGPUTextureBindingViewDimension;
  TWGPUTextureBindingViewDimension = record
      chain : TWGPUChainedStruct;
      textureBindingViewDimension : TWGPUTextureViewDimension;
    end;

  PWGPUTextureComponentSwizzle = ^TWGPUTextureComponentSwizzle;
  TWGPUTextureComponentSwizzle = record
      r : TWGPUComponentSwizzle;
      g : TWGPUComponentSwizzle;
      b : TWGPUComponentSwizzle;
      a : TWGPUComponentSwizzle;
    end;

  PWGPUUsageBindingResource = ^TWGPUUsageBindingResource;
  TWGPUUsageBindingResource = record
      nextInChain : PWGPUChainedStruct;
      buffer : TWGPUBuffer;
      texture : TWGPUTexture;
    end;

  PWGPUVertexAttribute = ^TWGPUVertexAttribute;
  TWGPUVertexAttribute = record
      nextInChain : PWGPUChainedStruct;
      format : TWGPUVertexFormat;
      offset : Tuint64_t;
      shaderLocation : Tuint32_t;
    end;
{ Can be chained in WGPUSamplerDescriptor }
{ Can be chained in WGPUTextureViewDescriptor }

  PWGPUYCbCrVkDescriptor = ^TWGPUYCbCrVkDescriptor;
  TWGPUYCbCrVkDescriptor = record
      chain : TWGPUChainedStruct;
      vkFormat : Tuint32_t;
      vkYCbCrModel : Tuint32_t;
      vkYCbCrRange : Tuint32_t;
      vkComponentSwizzleRed : Tuint32_t;
      vkComponentSwizzleGreen : Tuint32_t;
      vkComponentSwizzleBlue : Tuint32_t;
      vkComponentSwizzleAlpha : Tuint32_t;
      vkXChromaOffset : Tuint32_t;
      vkYChromaOffset : Tuint32_t;
      vkChromaFilter : TWGPUFilterMode;
      forceExplicitReconstruction : TWGPUBool;
      externalFormat : Tuint64_t;
    end;
{ Can be chained in WGPUAdapterInfo }
(* Const before declarator ignored *)

  PWGPUAdapterPropertiesMemoryHeaps = ^TWGPUAdapterPropertiesMemoryHeaps;
  TWGPUAdapterPropertiesMemoryHeaps = record
      chain : TWGPUChainedStruct;
      heapCount : Tsize_t;
      heapInfo : PWGPUMemoryHeapInfo;
    end;
{ Can be chained in WGPUAdapterInfo }
(* Const before declarator ignored *)

  PWGPUAdapterPropertiesSubgroupMatrixConfigs = ^TWGPUAdapterPropertiesSubgroupMatrixConfigs;
  TWGPUAdapterPropertiesSubgroupMatrixConfigs = record
      chain : TWGPUChainedStruct;
      configCount : Tsize_t;
      configs : PWGPUSubgroupMatrixConfig;
    end;

  PWGPUAHardwareBufferProperties = ^TWGPUAHardwareBufferProperties;
  TWGPUAHardwareBufferProperties = record
      yCbCrInfo : TWGPUYCbCrVkDescriptor;
    end;

  PWGPUBindGroupEntry = ^TWGPUBindGroupEntry;
  TWGPUBindGroupEntry = record
      nextInChain : PWGPUChainedStruct;
      binding : Tuint32_t;
      buffer : TWGPUBuffer;
      offset : Tuint64_t;
      size : Tuint64_t;
      sampler : TWGPUSampler;
      textureView : TWGPUTextureView;
    end;

  PWGPUBindGroupLayoutEntry = ^TWGPUBindGroupLayoutEntry;
  TWGPUBindGroupLayoutEntry = record
      nextInChain : PWGPUChainedStruct;
      binding : Tuint32_t;
      visibility : TWGPUShaderStage;
      bindingArraySize : Tuint32_t;
      buffer : TWGPUBufferBindingLayout;
      sampler : TWGPUSamplerBindingLayout;
      texture : TWGPUTextureBindingLayout;
      storageTexture : TWGPUStorageTextureBindingLayout;
    end;

  PWGPUBlendState = ^TWGPUBlendState;
  TWGPUBlendState = record
      color : TWGPUBlendComponent;
      alpha : TWGPUBlendComponent;
    end;

  PWGPUBufferDescriptor = ^TWGPUBufferDescriptor;
  TWGPUBufferDescriptor = record
      nextInChain : PWGPUChainedStruct;
      _label : TWGPUStringView;
      usage : TWGPUBufferUsage;
      size : Tuint64_t;
      mappedAtCreation : TWGPUBool;
    end;

  PWGPUCommandEncoderDescriptor = ^TWGPUCommandEncoderDescriptor;
  TWGPUCommandEncoderDescriptor = record
      nextInChain : PWGPUChainedStruct;
      _label : TWGPUStringView;
    end;

  PWGPUCompilationMessage = ^TWGPUCompilationMessage;
  TWGPUCompilationMessage = record
      nextInChain : PWGPUChainedStruct;
      message : TWGPUStringView;
      _type : TWGPUCompilationMessageType;
      lineNum : Tuint64_t;
      linePos : Tuint64_t;
      offset : Tuint64_t;
      length : Tuint64_t;
    end;
(* Const before declarator ignored *)

  PWGPUComputePassDescriptor = ^TWGPUComputePassDescriptor;
  TWGPUComputePassDescriptor = record
      nextInChain : PWGPUChainedStruct;
      _label : TWGPUStringView;
      timestampWrites : PWGPUPassTimestampWrites;
    end;
(* Const before declarator ignored *)

  PWGPUComputeState = ^TWGPUComputeState;
  TWGPUComputeState = record
      nextInChain : PWGPUChainedStruct;
      module : TWGPUShaderModule;
      entryPoint : TWGPUStringView;
      constantCount : Tsize_t;
      constants : PWGPUConstantEntry;
    end;
{ Can be chained in WGPUDawnFormatCapabilities }
(* Const before declarator ignored *)

  PWGPUDawnDrmFormatCapabilities = ^TWGPUDawnDrmFormatCapabilities;
  TWGPUDawnDrmFormatCapabilities = record
      chain : TWGPUChainedStruct;
      propertiesCount : Tsize_t;
      properties : PWGPUDawnDrmFormatProperties;
    end;

  PWGPUDepthStencilState = ^TWGPUDepthStencilState;
  TWGPUDepthStencilState = record
      nextInChain : PWGPUChainedStruct;
      format : TWGPUTextureFormat;
      depthWriteEnabled : TWGPUOptionalBool;
      depthCompare : TWGPUCompareFunction;
      stencilFront : TWGPUStencilFaceState;
      stencilBack : TWGPUStencilFaceState;
      stencilReadMask : Tuint32_t;
      stencilWriteMask : Tuint32_t;
      depthBias : Tint32_t;
      depthBiasSlopeScale : single;
      depthBiasClamp : single;
    end;
(* Const before declarator ignored *)
(* Const before declarator ignored *)
(* Const before declarator ignored *)
(* Const before declarator ignored *)

  PWGPUExternalTextureDescriptor = ^TWGPUExternalTextureDescriptor;
  TWGPUExternalTextureDescriptor = record
      nextInChain : PWGPUChainedStruct;
      _label : TWGPUStringView;
      plane0 : TWGPUTextureView;
      plane1 : TWGPUTextureView;
      cropOrigin : TWGPUOrigin2D;
      cropSize : TWGPUExtent2D;
      apparentSize : TWGPUExtent2D;
      doYuvToRgbConversionOnly : TWGPUBool;
      yuvToRgbConversionMatrix : Psingle;
      srcTransferFunctionParameters : Psingle;
      dstTransferFunctionParameters : Psingle;
      gamutConversionMatrix : Psingle;
      mirrored : TWGPUBool;
      rotation : TWGPUExternalTextureRotation;
    end;

  PWGPUFutureWaitInfo = ^TWGPUFutureWaitInfo;
  TWGPUFutureWaitInfo = record
      future : TWGPUFuture;
      completed : TWGPUBool;
    end;

  PWGPUImageCopyExternalTexture = ^TWGPUImageCopyExternalTexture;
  TWGPUImageCopyExternalTexture = record
      nextInChain : PWGPUChainedStruct;
      externalTexture : TWGPUExternalTexture;
      origin : TWGPUOrigin3D;
      naturalSize : TWGPUExtent2D;
    end;
(* Const before declarator ignored *)
(* Const before declarator ignored *)

  PWGPUInstanceDescriptor = ^TWGPUInstanceDescriptor;
  TWGPUInstanceDescriptor = record
      nextInChain : PWGPUChainedStruct;
      requiredFeatureCount : Tsize_t;
      requiredFeatures : PWGPUInstanceFeatureName;
      requiredLimits : PWGPUInstanceLimits;
    end;

  PWGPULimits = ^TWGPULimits;
  TWGPULimits = record
      nextInChain : PWGPUChainedStruct;
      maxTextureDimension1D : Tuint32_t;
      maxTextureDimension2D : Tuint32_t;
      maxTextureDimension3D : Tuint32_t;
      maxTextureArrayLayers : Tuint32_t;
      maxBindGroups : Tuint32_t;
      maxBindGroupsPlusVertexBuffers : Tuint32_t;
      maxBindingsPerBindGroup : Tuint32_t;
      maxDynamicUniformBuffersPerPipelineLayout : Tuint32_t;
      maxDynamicStorageBuffersPerPipelineLayout : Tuint32_t;
      maxSampledTexturesPerShaderStage : Tuint32_t;
      maxSamplersPerShaderStage : Tuint32_t;
      maxStorageBuffersPerShaderStage : Tuint32_t;
      maxStorageTexturesPerShaderStage : Tuint32_t;
      maxUniformBuffersPerShaderStage : Tuint32_t;
      maxUniformBufferBindingSize : Tuint64_t;
      maxStorageBufferBindingSize : Tuint64_t;
      minUniformBufferOffsetAlignment : Tuint32_t;
      minStorageBufferOffsetAlignment : Tuint32_t;
      maxVertexBuffers : Tuint32_t;
      maxBufferSize : Tuint64_t;
      maxVertexAttributes : Tuint32_t;
      maxVertexBufferArrayStride : Tuint32_t;
      maxInterStageShaderVariables : Tuint32_t;
      maxColorAttachments : Tuint32_t;
      maxColorAttachmentBytesPerSample : Tuint32_t;
      maxComputeWorkgroupStorageSize : Tuint32_t;
      maxComputeInvocationsPerWorkgroup : Tuint32_t;
      maxComputeWorkgroupSizeX : Tuint32_t;
      maxComputeWorkgroupSizeY : Tuint32_t;
      maxComputeWorkgroupSizeZ : Tuint32_t;
      maxComputeWorkgroupsPerDimension : Tuint32_t;
      maxImmediateSize : Tuint32_t;
    end;
{ Can be chained in WGPUPipelineLayoutDescriptor }
(* Const before declarator ignored *)

  PWGPUPipelineLayoutPixelLocalStorage = ^TWGPUPipelineLayoutPixelLocalStorage;
  TWGPUPipelineLayoutPixelLocalStorage = record
      chain : TWGPUChainedStruct;
      totalPixelLocalStorageSize : Tuint64_t;
      storageAttachmentCount : Tsize_t;
      storageAttachments : PWGPUPipelineLayoutStorageAttachment;
    end;
(* Const before declarator ignored *)

  PWGPURenderBundleEncoderDescriptor = ^TWGPURenderBundleEncoderDescriptor;
  TWGPURenderBundleEncoderDescriptor = record
      nextInChain : PWGPUChainedStruct;
      _label : TWGPUStringView;
      colorFormatCount : Tsize_t;
      colorFormats : PWGPUTextureFormat;
      depthStencilFormat : TWGPUTextureFormat;
      sampleCount : Tuint32_t;
      depthReadOnly : TWGPUBool;
      stencilReadOnly : TWGPUBool;
    end;

  PWGPURenderPassColorAttachment = ^TWGPURenderPassColorAttachment;
  TWGPURenderPassColorAttachment = record
      nextInChain : PWGPUChainedStruct;
      view : TWGPUTextureView;
      depthSlice : Tuint32_t;
      resolveTarget : TWGPUTextureView;
      loadOp : TWGPULoadOp;
      storeOp : TWGPUStoreOp;
      clearValue : TWGPUColor;
    end;
{ Can be chained in WGPURenderPassDescriptor }

  PWGPURenderPassRenderAreaRect = ^TWGPURenderPassRenderAreaRect;
  TWGPURenderPassRenderAreaRect = record
      chain : TWGPUChainedStruct;
      origin : TWGPUOrigin2D;
      size : TWGPUExtent2D;
    end;

  PWGPURenderPassStorageAttachment = ^TWGPURenderPassStorageAttachment;
  TWGPURenderPassStorageAttachment = record
      nextInChain : PWGPUChainedStruct;
      offset : Tuint64_t;
      storage : TWGPUTextureView;
      loadOp : TWGPULoadOp;
      storeOp : TWGPUStoreOp;
      clearValue : TWGPUColor;
    end;

  PWGPURequestAdapterOptions = ^TWGPURequestAdapterOptions;
  TWGPURequestAdapterOptions = record
      nextInChain : PWGPUChainedStruct;
      featureLevel : TWGPUFeatureLevel;
      powerPreference : TWGPUPowerPreference;
      forceFallbackAdapter : TWGPUBool;
      backendType : TWGPUBackendType;
      compatibleSurface : TWGPUSurface;
    end;

  PWGPUSamplerDescriptor = ^TWGPUSamplerDescriptor;
  TWGPUSamplerDescriptor = record
      nextInChain : PWGPUChainedStruct;
      _label : TWGPUStringView;
      addressModeU : TWGPUAddressMode;
      addressModeV : TWGPUAddressMode;
      addressModeW : TWGPUAddressMode;
      magFilter : TWGPUFilterMode;
      minFilter : TWGPUFilterMode;
      mipmapFilter : TWGPUMipmapFilterMode;
      lodMinClamp : single;
      lodMaxClamp : single;
      compare : TWGPUCompareFunction;
      maxAnisotropy : Tuint16_t;
    end;

  PWGPUShaderModuleDescriptor = ^TWGPUShaderModuleDescriptor;
  TWGPUShaderModuleDescriptor = record
      nextInChain : PWGPUChainedStruct;
      _label : TWGPUStringView;
    end;

  PWGPUSharedBufferMemoryDescriptor = ^TWGPUSharedBufferMemoryDescriptor;
  TWGPUSharedBufferMemoryDescriptor = record
      nextInChain : PWGPUChainedStruct;
      _label : TWGPUStringView;
    end;

  PWGPUSharedFenceDescriptor = ^TWGPUSharedFenceDescriptor;
  TWGPUSharedFenceDescriptor = record
      nextInChain : PWGPUChainedStruct;
      _label : TWGPUStringView;
    end;

  PWGPUSharedFenceExportInfo = ^TWGPUSharedFenceExportInfo;
  TWGPUSharedFenceExportInfo = record
      nextInChain : PWGPUChainedStruct;
      _type : TWGPUSharedFenceType;
    end;
{ Can be chained in WGPUSharedTextureMemoryProperties }

  PWGPUSharedTextureMemoryAHardwareBufferProperties = ^TWGPUSharedTextureMemoryAHardwareBufferProperties;
  TWGPUSharedTextureMemoryAHardwareBufferProperties = record
      chain : TWGPUChainedStruct;
      yCbCrInfo : TWGPUYCbCrVkDescriptor;
    end;
(* Const before declarator ignored *)
(* Const before declarator ignored *)

  PWGPUSharedTextureMemoryBeginAccessDescriptor = ^TWGPUSharedTextureMemoryBeginAccessDescriptor;
  TWGPUSharedTextureMemoryBeginAccessDescriptor = record
      nextInChain : PWGPUChainedStruct;
      concurrentRead : TWGPUBool;
      initialized : TWGPUBool;
      fenceCount : Tsize_t;
      fences : PWGPUSharedFence;
      signaledValueCount : Tsize_t;
      signaledValues : Puint64_t;
    end;
{ Can be chained in WGPUSharedTextureMemoryDescriptor }
(* Const before declarator ignored *)

  PWGPUSharedTextureMemoryDmaBufDescriptor = ^TWGPUSharedTextureMemoryDmaBufDescriptor;
  TWGPUSharedTextureMemoryDmaBufDescriptor = record
      chain : TWGPUChainedStruct;
      size : TWGPUExtent3D;
      drmFormat : Tuint32_t;
      drmModifier : Tuint64_t;
      planeCount : Tsize_t;
      planes : PWGPUSharedTextureMemoryDmaBufPlane;
    end;
{ Can be chained in WGPUSharedTextureMemoryEndAccessState }

  PWGPUSharedTextureMemoryMetalEndAccessState = ^TWGPUSharedTextureMemoryMetalEndAccessState;
  TWGPUSharedTextureMemoryMetalEndAccessState = record
      chain : TWGPUChainedStruct;
      commandsScheduledFuture : TWGPUFuture;
    end;

  PWGPUSurfaceDescriptor = ^TWGPUSurfaceDescriptor;
  TWGPUSurfaceDescriptor = record
      nextInChain : PWGPUChainedStruct;
      _label : TWGPUStringView;
    end;

  PWGPUTexelCopyBufferInfo = ^TWGPUTexelCopyBufferInfo;
  TWGPUTexelCopyBufferInfo = record
      layout : TWGPUTexelCopyBufferLayout;
      buffer : TWGPUBuffer;
    end;

  PWGPUTexelCopyTextureInfo = ^TWGPUTexelCopyTextureInfo;
  TWGPUTexelCopyTextureInfo = record
      texture : TWGPUTexture;
      mipLevel : Tuint32_t;
      origin : TWGPUOrigin3D;
      aspect : TWGPUTextureAspect;
    end;
{ Can be chained in WGPUTextureViewDescriptor }

  PWGPUTextureComponentSwizzleDescriptor = ^TWGPUTextureComponentSwizzleDescriptor;
  TWGPUTextureComponentSwizzleDescriptor = record
      chain : TWGPUChainedStruct;
      swizzle : TWGPUTextureComponentSwizzle;
    end;
(* Const before declarator ignored *)

  PWGPUTextureDescriptor = ^TWGPUTextureDescriptor;
  TWGPUTextureDescriptor = record
      nextInChain : PWGPUChainedStruct;
      _label : TWGPUStringView;
      usage : TWGPUTextureUsage;
      dimension : TWGPUTextureDimension;
      size : TWGPUExtent3D;
      format : TWGPUTextureFormat;
      mipLevelCount : Tuint32_t;
      sampleCount : Tuint32_t;
      viewFormatCount : Tsize_t;
      viewFormats : PWGPUTextureFormat;
    end;
(* Const before declarator ignored *)

  PWGPUVertexBufferLayout = ^TWGPUVertexBufferLayout;
  TWGPUVertexBufferLayout = record
      nextInChain : PWGPUChainedStruct;
      stepMode : TWGPUVertexStepMode;
      arrayStride : Tuint64_t;
      attributeCount : Tsize_t;
      attributes : PWGPUVertexAttribute;
    end;

  PWGPUAdapterInfo = ^TWGPUAdapterInfo;
  TWGPUAdapterInfo = record
      nextInChain : PWGPUChainedStruct;
      vendor : TWGPUStringView;
      architecture : TWGPUStringView;
      device : TWGPUStringView;
      description : TWGPUStringView;
      backendType : TWGPUBackendType;
      adapterType : TWGPUAdapterType;
      vendorID : Tuint32_t;
      deviceID : Tuint32_t;
      subgroupMinSize : Tuint32_t;
      subgroupMaxSize : Tuint32_t;
    end;
(* Const before declarator ignored *)

  PWGPUBindGroupDescriptor = ^TWGPUBindGroupDescriptor;
  TWGPUBindGroupDescriptor = record
      nextInChain : PWGPUChainedStruct;
      _label : TWGPUStringView;
      layout : TWGPUBindGroupLayout;
      entryCount : Tsize_t;
      entries : PWGPUBindGroupEntry;
    end;
(* Const before declarator ignored *)

  PWGPUBindGroupLayoutDescriptor = ^TWGPUBindGroupLayoutDescriptor;
  TWGPUBindGroupLayoutDescriptor = record
      nextInChain : PWGPUChainedStruct;
      _label : TWGPUStringView;
      entryCount : Tsize_t;
      entries : PWGPUBindGroupLayoutEntry;
    end;
(* Const before declarator ignored *)

  PWGPUColorTargetState = ^TWGPUColorTargetState;
  TWGPUColorTargetState = record
      nextInChain : PWGPUChainedStruct;
      format : TWGPUTextureFormat;
      blend : PWGPUBlendState;
      writeMask : TWGPUColorWriteMask;
    end;
(* Const before declarator ignored *)

  PWGPUCompilationInfo = ^TWGPUCompilationInfo;
  TWGPUCompilationInfo = record
      nextInChain : PWGPUChainedStruct;
      messageCount : Tsize_t;
      messages : PWGPUCompilationMessage;
    end;

  PWGPUComputePipelineDescriptor = ^TWGPUComputePipelineDescriptor;
  TWGPUComputePipelineDescriptor = record
      nextInChain : PWGPUChainedStruct;
      _label : TWGPUStringView;
      layout : TWGPUPipelineLayout;
      compute : TWGPUComputeState;
    end;

  PWGPUDawnFormatCapabilities = ^TWGPUDawnFormatCapabilities;
  TWGPUDawnFormatCapabilities = record
      nextInChain : PWGPUChainedStruct;
    end;
(* Const before declarator ignored *)
(* Const before declarator ignored *)

  PWGPUDeviceDescriptor = ^TWGPUDeviceDescriptor;
  TWGPUDeviceDescriptor = record
      nextInChain : PWGPUChainedStruct;
      _label : TWGPUStringView;
      requiredFeatureCount : Tsize_t;
      requiredFeatures : PWGPUFeatureName;
      requiredLimits : PWGPULimits;
      defaultQueue : TWGPUQueueDescriptor;
      deviceLostCallbackInfo : TWGPUDeviceLostCallbackInfo;
      uncapturedErrorCallbackInfo : TWGPUUncapturedErrorCallbackInfo;
    end;
(* Const before declarator ignored *)

  PWGPUPipelineLayoutDescriptor = ^TWGPUPipelineLayoutDescriptor;
  TWGPUPipelineLayoutDescriptor = record
      nextInChain : PWGPUChainedStruct;
      _label : TWGPUStringView;
      bindGroupLayoutCount : Tsize_t;
      bindGroupLayouts : PWGPUBindGroupLayout;
      immediateSize : Tuint32_t;
    end;
{ Can be chained in WGPURenderPassDescriptor }
(* Const before declarator ignored *)

  PWGPURenderPassPixelLocalStorage = ^TWGPURenderPassPixelLocalStorage;
  TWGPURenderPassPixelLocalStorage = record
      chain : TWGPUChainedStruct;
      totalPixelLocalStorageSize : Tuint64_t;
      storageAttachmentCount : Tsize_t;
      storageAttachments : PWGPURenderPassStorageAttachment;
    end;

  PWGPUSharedTextureMemoryDescriptor = ^TWGPUSharedTextureMemoryDescriptor;
  TWGPUSharedTextureMemoryDescriptor = record
      nextInChain : PWGPUChainedStruct;
      _label : TWGPUStringView;
    end;
(* Const before declarator ignored *)
(* Const before declarator ignored *)

  PWGPUSharedTextureMemoryEndAccessState = ^TWGPUSharedTextureMemoryEndAccessState;
  TWGPUSharedTextureMemoryEndAccessState = record
      nextInChain : PWGPUChainedStruct;
      initialized : TWGPUBool;
      fenceCount : Tsize_t;
      fences : PWGPUSharedFence;
      signaledValueCount : Tsize_t;
      signaledValues : Puint64_t;
    end;

  PWGPUSharedTextureMemoryProperties = ^TWGPUSharedTextureMemoryProperties;
  TWGPUSharedTextureMemoryProperties = record
      nextInChain : PWGPUChainedStruct;
      usage : TWGPUTextureUsage;
      size : TWGPUExtent3D;
      format : TWGPUTextureFormat;
    end;

  PWGPUTextureViewDescriptor = ^TWGPUTextureViewDescriptor;
  TWGPUTextureViewDescriptor = record
      nextInChain : PWGPUChainedStruct;
      _label : TWGPUStringView;
      format : TWGPUTextureFormat;
      dimension : TWGPUTextureViewDimension;
      baseMipLevel : Tuint32_t;
      mipLevelCount : Tuint32_t;
      baseArrayLayer : Tuint32_t;
      arrayLayerCount : Tuint32_t;
      aspect : TWGPUTextureAspect;
      usage : TWGPUTextureUsage;
    end;
(* Const before declarator ignored *)
(* Const before declarator ignored *)

  PWGPUVertexState = ^TWGPUVertexState;
  TWGPUVertexState = record
      nextInChain : PWGPUChainedStruct;
      module : TWGPUShaderModule;
      entryPoint : TWGPUStringView;
      constantCount : Tsize_t;
      constants : PWGPUConstantEntry;
      bufferCount : Tsize_t;
      buffers : PWGPUVertexBufferLayout;
    end;
(* Const before declarator ignored *)
(* Const before declarator ignored *)

  PWGPUFragmentState = ^TWGPUFragmentState;
  TWGPUFragmentState = record
      nextInChain : PWGPUChainedStruct;
      module : TWGPUShaderModule;
      entryPoint : TWGPUStringView;
      constantCount : Tsize_t;
      constants : PWGPUConstantEntry;
      targetCount : Tsize_t;
      targets : PWGPUColorTargetState;
    end;
(* Const before declarator ignored *)
(* Const before declarator ignored *)
(* Const before declarator ignored *)

  PWGPURenderPassDescriptor = ^TWGPURenderPassDescriptor;
  TWGPURenderPassDescriptor = record
      nextInChain : PWGPUChainedStruct;
      _label : TWGPUStringView;
      colorAttachmentCount : Tsize_t;
      colorAttachments : PWGPURenderPassColorAttachment;
      depthStencilAttachment : PWGPURenderPassDepthStencilAttachment;
      occlusionQuerySet : TWGPUQuerySet;
      timestampWrites : PWGPUPassTimestampWrites;
    end;
(* Const before declarator ignored *)
(* Const before declarator ignored *)

  PWGPURenderPipelineDescriptor = ^TWGPURenderPipelineDescriptor;
  TWGPURenderPipelineDescriptor = record
      nextInChain : PWGPUChainedStruct;
      _label : TWGPUStringView;
      layout : TWGPUPipelineLayout;
      vertex : TWGPUVertexState;
      primitive : TWGPUPrimitiveState;
      depthStencil : PWGPUDepthStencilState;
      multisample : TWGPUMultisampleState;
      fragment : PWGPUFragmentState;
    end;
{ TODO(374150686): Remove these Emscripten specific declarations from the }
{ header once they are fully deprecated. }

function emscripten_webgpu_get_device:TWGPUDevice;cdecl;external;
{ Global procs }
(* Const before declarator ignored *)
type

  TWGPUProcCreateInstance = function (descriptor:PWGPUInstanceDescriptor):TWGPUInstance;cdecl;

  TWGPUProcGetInstanceFeatures = procedure (features:PWGPUSupportedInstanceFeatures);cdecl;

  TWGPUProcGetInstanceLimits = function (limits:PWGPUInstanceLimits):TWGPUStatus;cdecl;

  TWGPUProcHasInstanceFeature = function (feature:TWGPUInstanceFeatureName):TWGPUBool;cdecl;

  TWGPUProcGetProcAddress = function (procName:TWGPUStringView):TWGPUProc;cdecl;
{ Procs of Adapter }
(* Const before declarator ignored *)

  TWGPUProcAdapterCreateDevice = function (adapter:TWGPUAdapter; descriptor:PWGPUDeviceDescriptor):TWGPUDevice;cdecl;

  TWGPUProcAdapterGetFeatures = procedure (adapter:TWGPUAdapter; features:PWGPUSupportedFeatures);cdecl;

  TWGPUProcAdapterGetFormatCapabilities = function (adapter:TWGPUAdapter; format:TWGPUTextureFormat; capabilities:PWGPUDawnFormatCapabilities):TWGPUStatus;cdecl;

  TWGPUProcAdapterGetInfo = function (adapter:TWGPUAdapter; info:PWGPUAdapterInfo):TWGPUStatus;cdecl;

  TWGPUProcAdapterGetInstance = function (adapter:TWGPUAdapter):TWGPUInstance;cdecl;

  TWGPUProcAdapterGetLimits = function (adapter:TWGPUAdapter; limits:PWGPULimits):TWGPUStatus;cdecl;

  TWGPUProcAdapterHasFeature = function (adapter:TWGPUAdapter; feature:TWGPUFeatureName):TWGPUBool;cdecl;
(* Const before declarator ignored *)

  TWGPUProcAdapterRequestDevice = function (adapter:TWGPUAdapter; descriptor:PWGPUDeviceDescriptor; callbackInfo:TWGPURequestDeviceCallbackInfo):TWGPUFuture;cdecl;

  TWGPUProcAdapterAddRef = procedure (adapter:TWGPUAdapter);cdecl;

  TWGPUProcAdapterRelease = procedure (adapter:TWGPUAdapter);cdecl;
{ Procs of AdapterInfo }

  TWGPUProcAdapterInfoFreeMembers = procedure (adapterInfo:TWGPUAdapterInfo);cdecl;
{ Procs of AdapterPropertiesMemoryHeaps }

  TWGPUProcAdapterPropertiesMemoryHeapsFreeMembers = procedure (adapterPropertiesMemoryHeaps:TWGPUAdapterPropertiesMemoryHeaps);cdecl;
{ Procs of AdapterPropertiesSubgroupMatrixConfigs }

  TWGPUProcAdapterPropertiesSubgroupMatrixConfigsFreeMembers = procedure (adapterPropertiesSubgroupMatrixConfigs:TWGPUAdapterPropertiesSubgroupMatrixConfigs);cdecl;
{ Procs of BindGroup }

  TWGPUProcBindGroupSetLabel = procedure (bindGroup:TWGPUBindGroup; _label:TWGPUStringView);cdecl;

  TWGPUProcBindGroupAddRef = procedure (bindGroup:TWGPUBindGroup);cdecl;

  TWGPUProcBindGroupRelease = procedure (bindGroup:TWGPUBindGroup);cdecl;
{ Procs of BindGroupLayout }

  TWGPUProcBindGroupLayoutSetLabel = procedure (bindGroupLayout:TWGPUBindGroupLayout; _label:TWGPUStringView);cdecl;

  TWGPUProcBindGroupLayoutAddRef = procedure (bindGroupLayout:TWGPUBindGroupLayout);cdecl;

  TWGPUProcBindGroupLayoutRelease = procedure (bindGroupLayout:TWGPUBindGroupLayout);cdecl;
{ Procs of Buffer }
(* Const before declarator ignored *)

  TWGPUProcBufferCreateTexelView = function (buffer:TWGPUBuffer; descriptor:PWGPUTexelBufferViewDescriptor):TWGPUTexelBufferView;cdecl;

  TWGPUProcBufferDestroy = procedure (buffer:TWGPUBuffer);cdecl;
(* Const before declarator ignored *)

  PWGPUProcBufferGetConstMappedRange = ^TWGPUProcBufferGetConstMappedRange;
  TWGPUProcBufferGetConstMappedRange = function (buffer:TWGPUBuffer; offset:Tsize_t; size:Tsize_t):pointer;cdecl;

  PWGPUProcBufferGetMappedRange = ^TWGPUProcBufferGetMappedRange;
  TWGPUProcBufferGetMappedRange = function (buffer:TWGPUBuffer; offset:Tsize_t; size:Tsize_t):pointer;cdecl;

  TWGPUProcBufferGetMapState = function (buffer:TWGPUBuffer):TWGPUBufferMapState;cdecl;

  TWGPUProcBufferGetSize = function (buffer:TWGPUBuffer):Tuint64_t;cdecl;

  TWGPUProcBufferGetUsage = function (buffer:TWGPUBuffer):TWGPUBufferUsage;cdecl;

  TWGPUProcBufferMapAsync = function (buffer:TWGPUBuffer; mode:TWGPUMapMode; offset:Tsize_t; size:Tsize_t; callbackInfo:TWGPUBufferMapCallbackInfo):TWGPUFuture;cdecl;

  TWGPUProcBufferReadMappedRange = function (buffer:TWGPUBuffer; offset:Tsize_t; data:pointer; size:Tsize_t):TWGPUStatus;cdecl;

  TWGPUProcBufferSetLabel = procedure (buffer:TWGPUBuffer; _label:TWGPUStringView);cdecl;

  TWGPUProcBufferUnmap = procedure (buffer:TWGPUBuffer);cdecl;
(* Const before declarator ignored *)

  TWGPUProcBufferWriteMappedRange = function (buffer:TWGPUBuffer; offset:Tsize_t; data:pointer; size:Tsize_t):TWGPUStatus;cdecl;

  TWGPUProcBufferAddRef = procedure (buffer:TWGPUBuffer);cdecl;

  TWGPUProcBufferRelease = procedure (buffer:TWGPUBuffer);cdecl;
{ Procs of CommandBuffer }

  TWGPUProcCommandBufferSetLabel = procedure (commandBuffer:TWGPUCommandBuffer; _label:TWGPUStringView);cdecl;

  TWGPUProcCommandBufferAddRef = procedure (commandBuffer:TWGPUCommandBuffer);cdecl;

  TWGPUProcCommandBufferRelease = procedure (commandBuffer:TWGPUCommandBuffer);cdecl;
{ Procs of CommandEncoder }
(* Const before declarator ignored *)

  TWGPUProcCommandEncoderBeginComputePass = function (commandEncoder:TWGPUCommandEncoder; descriptor:PWGPUComputePassDescriptor):TWGPUComputePassEncoder;cdecl;
(* Const before declarator ignored *)

  TWGPUProcCommandEncoderBeginRenderPass = function (commandEncoder:TWGPUCommandEncoder; descriptor:PWGPURenderPassDescriptor):TWGPURenderPassEncoder;cdecl;

  TWGPUProcCommandEncoderClearBuffer = procedure (commandEncoder:TWGPUCommandEncoder; buffer:TWGPUBuffer; offset:Tuint64_t; size:Tuint64_t);cdecl;

  TWGPUProcCommandEncoderCopyBufferToBuffer = procedure (commandEncoder:TWGPUCommandEncoder; source:TWGPUBuffer; sourceOffset:Tuint64_t; destination:TWGPUBuffer; destinationOffset:Tuint64_t; 
                size:Tuint64_t);cdecl;
(* Const before declarator ignored *)
(* Const before declarator ignored *)
(* Const before declarator ignored *)

  TWGPUProcCommandEncoderCopyBufferToTexture = procedure (commandEncoder:TWGPUCommandEncoder; source:PWGPUTexelCopyBufferInfo; destination:PWGPUTexelCopyTextureInfo; copySize:PWGPUExtent3D);cdecl;
(* Const before declarator ignored *)
(* Const before declarator ignored *)
(* Const before declarator ignored *)

  TWGPUProcCommandEncoderCopyTextureToBuffer = procedure (commandEncoder:TWGPUCommandEncoder; source:PWGPUTexelCopyTextureInfo; destination:PWGPUTexelCopyBufferInfo; copySize:PWGPUExtent3D);cdecl;
(* Const before declarator ignored *)
(* Const before declarator ignored *)
(* Const before declarator ignored *)

  TWGPUProcCommandEncoderCopyTextureToTexture = procedure (commandEncoder:TWGPUCommandEncoder; source:PWGPUTexelCopyTextureInfo; destination:PWGPUTexelCopyTextureInfo; copySize:PWGPUExtent3D);cdecl;
(* Const before declarator ignored *)

  TWGPUProcCommandEncoderFinish = function (commandEncoder:TWGPUCommandEncoder; descriptor:PWGPUCommandBufferDescriptor):TWGPUCommandBuffer;cdecl;

  TWGPUProcCommandEncoderInjectValidationError = procedure (commandEncoder:TWGPUCommandEncoder; message:TWGPUStringView);cdecl;

  TWGPUProcCommandEncoderInsertDebugMarker = procedure (commandEncoder:TWGPUCommandEncoder; markerLabel:TWGPUStringView);cdecl;

  TWGPUProcCommandEncoderPopDebugGroup = procedure (commandEncoder:TWGPUCommandEncoder);cdecl;

  TWGPUProcCommandEncoderPushDebugGroup = procedure (commandEncoder:TWGPUCommandEncoder; groupLabel:TWGPUStringView);cdecl;

  TWGPUProcCommandEncoderResolveQuerySet = procedure (commandEncoder:TWGPUCommandEncoder; querySet:TWGPUQuerySet; firstQuery:Tuint32_t; queryCount:Tuint32_t; destination:TWGPUBuffer; 
                destinationOffset:Tuint64_t);cdecl;

  TWGPUProcCommandEncoderSetLabel = procedure (commandEncoder:TWGPUCommandEncoder; _label:TWGPUStringView);cdecl;
(* Const before declarator ignored *)

  TWGPUProcCommandEncoderSetResourceUsage = procedure (commandEncoder:TWGPUCommandEncoder; table:TWGPUResourceTable; resource:PWGPUUsageBindingResource; usage:TWGPUResourceTableUsage);cdecl;
(* Const before declarator ignored *)

  TWGPUProcCommandEncoderWriteBuffer = procedure (commandEncoder:TWGPUCommandEncoder; buffer:TWGPUBuffer; bufferOffset:Tuint64_t; data:pointer; size:Tsize_t);cdecl;

  TWGPUProcCommandEncoderWriteTimestamp = procedure (commandEncoder:TWGPUCommandEncoder; querySet:TWGPUQuerySet; queryIndex:Tuint32_t);cdecl;

  TWGPUProcCommandEncoderAddRef = procedure (commandEncoder:TWGPUCommandEncoder);cdecl;

  TWGPUProcCommandEncoderRelease = procedure (commandEncoder:TWGPUCommandEncoder);cdecl;
{ Procs of ComputePassEncoder }

  TWGPUProcComputePassEncoderDispatchWorkgroups = procedure (computePassEncoder:TWGPUComputePassEncoder; workgroupCountX:Tuint32_t; workgroupCountY:Tuint32_t; workgroupCountZ:Tuint32_t);cdecl;

  TWGPUProcComputePassEncoderDispatchWorkgroupsIndirect = procedure (computePassEncoder:TWGPUComputePassEncoder; indirectBuffer:TWGPUBuffer; indirectOffset:Tuint64_t);cdecl;

  TWGPUProcComputePassEncoderEnd = procedure (computePassEncoder:TWGPUComputePassEncoder);cdecl;

  TWGPUProcComputePassEncoderInsertDebugMarker = procedure (computePassEncoder:TWGPUComputePassEncoder; markerLabel:TWGPUStringView);cdecl;

  TWGPUProcComputePassEncoderPopDebugGroup = procedure (computePassEncoder:TWGPUComputePassEncoder);cdecl;

  TWGPUProcComputePassEncoderPushDebugGroup = procedure (computePassEncoder:TWGPUComputePassEncoder; groupLabel:TWGPUStringView);cdecl;
(* Const before declarator ignored *)

  TWGPUProcComputePassEncoderSetBindGroup = procedure (computePassEncoder:TWGPUComputePassEncoder; groupIndex:Tuint32_t; group:TWGPUBindGroup; dynamicOffsetCount:Tsize_t; dynamicOffsets:Puint32_t);cdecl;
(* Const before declarator ignored *)

  TWGPUProcComputePassEncoderSetImmediates = procedure (computePassEncoder:TWGPUComputePassEncoder; offset:Tuint32_t; data:pointer; size:Tsize_t);cdecl;

  TWGPUProcComputePassEncoderSetLabel = procedure (computePassEncoder:TWGPUComputePassEncoder; _label:TWGPUStringView);cdecl;

  TWGPUProcComputePassEncoderSetPipeline = procedure (computePassEncoder:TWGPUComputePassEncoder; pipeline:TWGPUComputePipeline);cdecl;

  TWGPUProcComputePassEncoderSetResourceTable = procedure (computePassEncoder:TWGPUComputePassEncoder; table:TWGPUResourceTable);cdecl;
(* Const before declarator ignored *)

  TWGPUProcComputePassEncoderSetResourceUsage = procedure (computePassEncoder:TWGPUComputePassEncoder; table:TWGPUResourceTable; resource:PWGPUUsageBindingResource; usage:TWGPUResourceTableUsage);cdecl;

  TWGPUProcComputePassEncoderWriteTimestamp = procedure (computePassEncoder:TWGPUComputePassEncoder; querySet:TWGPUQuerySet; queryIndex:Tuint32_t);cdecl;

  TWGPUProcComputePassEncoderAddRef = procedure (computePassEncoder:TWGPUComputePassEncoder);cdecl;

  TWGPUProcComputePassEncoderRelease = procedure (computePassEncoder:TWGPUComputePassEncoder);cdecl;
{ Procs of ComputePipeline }

  TWGPUProcComputePipelineGetBindGroupLayout = function (computePipeline:TWGPUComputePipeline; groupIndex:Tuint32_t):TWGPUBindGroupLayout;cdecl;

  TWGPUProcComputePipelineSetLabel = procedure (computePipeline:TWGPUComputePipeline; _label:TWGPUStringView);cdecl;

  TWGPUProcComputePipelineAddRef = procedure (computePipeline:TWGPUComputePipeline);cdecl;

  TWGPUProcComputePipelineRelease = procedure (computePipeline:TWGPUComputePipeline);cdecl;
{ Procs of DawnDrmFormatCapabilities }

  TWGPUProcDawnDrmFormatCapabilitiesFreeMembers = procedure (dawnDrmFormatCapabilities:TWGPUDawnDrmFormatCapabilities);cdecl;
{ Procs of Device }
(* Const before declarator ignored *)

  TWGPUProcDeviceCreateBindGroup = function (device:TWGPUDevice; descriptor:PWGPUBindGroupDescriptor):TWGPUBindGroup;cdecl;
(* Const before declarator ignored *)

  TWGPUProcDeviceCreateBindGroupLayout = function (device:TWGPUDevice; descriptor:PWGPUBindGroupLayoutDescriptor):TWGPUBindGroupLayout;cdecl;
(* Const before declarator ignored *)

  TWGPUProcDeviceCreateBuffer = function (device:TWGPUDevice; descriptor:PWGPUBufferDescriptor):TWGPUBuffer;cdecl;
(* Const before declarator ignored *)

  TWGPUProcDeviceCreateCommandEncoder = function (device:TWGPUDevice; descriptor:PWGPUCommandEncoderDescriptor):TWGPUCommandEncoder;cdecl;
(* Const before declarator ignored *)

  TWGPUProcDeviceCreateComputePipeline = function (device:TWGPUDevice; descriptor:PWGPUComputePipelineDescriptor):TWGPUComputePipeline;cdecl;
(* Const before declarator ignored *)

  TWGPUProcDeviceCreateComputePipelineAsync = function (device:TWGPUDevice; descriptor:PWGPUComputePipelineDescriptor; callbackInfo:TWGPUCreateComputePipelineAsyncCallbackInfo):TWGPUFuture;cdecl;
(* Const before declarator ignored *)

  TWGPUProcDeviceCreateErrorBuffer = function (device:TWGPUDevice; descriptor:PWGPUBufferDescriptor):TWGPUBuffer;cdecl;

  TWGPUProcDeviceCreateErrorComputePipeline = function (device:TWGPUDevice; _label:TWGPUStringView):TWGPUComputePipeline;cdecl;

  TWGPUProcDeviceCreateErrorExternalTexture = function (device:TWGPUDevice):TWGPUExternalTexture;cdecl;

  TWGPUProcDeviceCreateErrorRenderPipeline = function (device:TWGPUDevice; _label:TWGPUStringView):TWGPURenderPipeline;cdecl;
(* Const before declarator ignored *)

  TWGPUProcDeviceCreateErrorShaderModule = function (device:TWGPUDevice; descriptor:PWGPUShaderModuleDescriptor; errorMessage:TWGPUStringView):TWGPUShaderModule;cdecl;
(* Const before declarator ignored *)

  TWGPUProcDeviceCreateErrorTexture = function (device:TWGPUDevice; descriptor:PWGPUTextureDescriptor):TWGPUTexture;cdecl;
(* Const before declarator ignored *)

  TWGPUProcDeviceCreateExternalTexture = function (device:TWGPUDevice; externalTextureDescriptor:PWGPUExternalTextureDescriptor):TWGPUExternalTexture;cdecl;
(* Const before declarator ignored *)

  TWGPUProcDeviceCreatePipelineLayout = function (device:TWGPUDevice; descriptor:PWGPUPipelineLayoutDescriptor):TWGPUPipelineLayout;cdecl;
(* Const before declarator ignored *)

  TWGPUProcDeviceCreateQuerySet = function (device:TWGPUDevice; descriptor:PWGPUQuerySetDescriptor):TWGPUQuerySet;cdecl;
(* Const before declarator ignored *)

  TWGPUProcDeviceCreateRenderBundleEncoder = function (device:TWGPUDevice; descriptor:PWGPURenderBundleEncoderDescriptor):TWGPURenderBundleEncoder;cdecl;
(* Const before declarator ignored *)

  TWGPUProcDeviceCreateRenderPipeline = function (device:TWGPUDevice; descriptor:PWGPURenderPipelineDescriptor):TWGPURenderPipeline;cdecl;
(* Const before declarator ignored *)

  TWGPUProcDeviceCreateRenderPipelineAsync = function (device:TWGPUDevice; descriptor:PWGPURenderPipelineDescriptor; callbackInfo:TWGPUCreateRenderPipelineAsyncCallbackInfo):TWGPUFuture;cdecl;
(* Const before declarator ignored *)

  TWGPUProcDeviceCreateResourceTable = function (device:TWGPUDevice; descriptor:PWGPUResourceTableDescriptor):TWGPUResourceTable;cdecl;
(* Const before declarator ignored *)

  TWGPUProcDeviceCreateSampler = function (device:TWGPUDevice; descriptor:PWGPUSamplerDescriptor):TWGPUSampler;cdecl;
(* Const before declarator ignored *)

  TWGPUProcDeviceCreateShaderModule = function (device:TWGPUDevice; descriptor:PWGPUShaderModuleDescriptor):TWGPUShaderModule;cdecl;
(* Const before declarator ignored *)

  TWGPUProcDeviceCreateTexture = function (device:TWGPUDevice; descriptor:PWGPUTextureDescriptor):TWGPUTexture;cdecl;

  TWGPUProcDeviceDestroy = procedure (device:TWGPUDevice);cdecl;

  TWGPUProcDeviceForceLoss = procedure (device:TWGPUDevice; _type:TWGPUDeviceLostReason; message:TWGPUStringView);cdecl;

  TWGPUProcDeviceGetAdapter = function (device:TWGPUDevice):TWGPUAdapter;cdecl;

  TWGPUProcDeviceGetAdapterInfo = function (device:TWGPUDevice; adapterInfo:PWGPUAdapterInfo):TWGPUStatus;cdecl;

  TWGPUProcDeviceGetAHardwareBufferProperties = function (device:TWGPUDevice; handle:pointer; properties:PWGPUAHardwareBufferProperties):TWGPUStatus;cdecl;

  TWGPUProcDeviceGetFeatures = procedure (device:TWGPUDevice; features:PWGPUSupportedFeatures);cdecl;

  TWGPUProcDeviceGetLimits = function (device:TWGPUDevice; limits:PWGPULimits):TWGPUStatus;cdecl;

  TWGPUProcDeviceGetLostFuture = function (device:TWGPUDevice):TWGPUFuture;cdecl;

  TWGPUProcDeviceGetQueue = function (device:TWGPUDevice):TWGPUQueue;cdecl;

  TWGPUProcDeviceHasFeature = function (device:TWGPUDevice; feature:TWGPUFeatureName):TWGPUBool;cdecl;
(* Const before declarator ignored *)

  TWGPUProcDeviceImportSharedBufferMemory = function (device:TWGPUDevice; descriptor:PWGPUSharedBufferMemoryDescriptor):TWGPUSharedBufferMemory;cdecl;
(* Const before declarator ignored *)

  TWGPUProcDeviceImportSharedFence = function (device:TWGPUDevice; descriptor:PWGPUSharedFenceDescriptor):TWGPUSharedFence;cdecl;
(* Const before declarator ignored *)

  TWGPUProcDeviceImportSharedTextureMemory = function (device:TWGPUDevice; descriptor:PWGPUSharedTextureMemoryDescriptor):TWGPUSharedTextureMemory;cdecl;

  TWGPUProcDeviceInjectError = procedure (device:TWGPUDevice; _type:TWGPUErrorType; message:TWGPUStringView);cdecl;

  TWGPUProcDevicePopErrorScope = function (device:TWGPUDevice; callbackInfo:TWGPUPopErrorScopeCallbackInfo):TWGPUFuture;cdecl;

  TWGPUProcDevicePushErrorScope = procedure (device:TWGPUDevice; filter:TWGPUErrorFilter);cdecl;

  TWGPUProcDeviceSetLabel = procedure (device:TWGPUDevice; _label:TWGPUStringView);cdecl;

  TWGPUProcDeviceSetLoggingCallback = procedure (device:TWGPUDevice; callbackInfo:TWGPULoggingCallbackInfo);cdecl;

  TWGPUProcDeviceTick = procedure (device:TWGPUDevice);cdecl;
(* Const before declarator ignored *)

  TWGPUProcDeviceValidateTextureDescriptor = procedure (device:TWGPUDevice; descriptor:PWGPUTextureDescriptor);cdecl;

  TWGPUProcDeviceAddRef = procedure (device:TWGPUDevice);cdecl;

  TWGPUProcDeviceRelease = procedure (device:TWGPUDevice);cdecl;
{ Procs of ExternalTexture }

  TWGPUProcExternalTextureDestroy = procedure (externalTexture:TWGPUExternalTexture);cdecl;

  TWGPUProcExternalTextureExpire = procedure (externalTexture:TWGPUExternalTexture);cdecl;

  TWGPUProcExternalTextureRefresh = procedure (externalTexture:TWGPUExternalTexture);cdecl;

  TWGPUProcExternalTextureSetLabel = procedure (externalTexture:TWGPUExternalTexture; _label:TWGPUStringView);cdecl;

  TWGPUProcExternalTextureAddRef = procedure (externalTexture:TWGPUExternalTexture);cdecl;

  TWGPUProcExternalTextureRelease = procedure (externalTexture:TWGPUExternalTexture);cdecl;
{ Procs of Instance }
(* Const before declarator ignored *)

  TWGPUProcInstanceCreateSurface = function (instance:TWGPUInstance; descriptor:PWGPUSurfaceDescriptor):TWGPUSurface;cdecl;

  TWGPUProcInstanceGetWGSLLanguageFeatures = procedure (instance:TWGPUInstance; features:PWGPUSupportedWGSLLanguageFeatures);cdecl;

  TWGPUProcInstanceHasWGSLLanguageFeature = function (instance:TWGPUInstance; feature:TWGPUWGSLLanguageFeatureName):TWGPUBool;cdecl;

  TWGPUProcInstanceProcessEvents = procedure (instance:TWGPUInstance);cdecl;
(* Const before declarator ignored *)

  TWGPUProcInstanceRequestAdapter = function (instance:TWGPUInstance; options:PWGPURequestAdapterOptions; callbackInfo:TWGPURequestAdapterCallbackInfo):TWGPUFuture;cdecl;

  TWGPUProcInstanceWaitAny = function (instance:TWGPUInstance; futureCount:Tsize_t; futures:PWGPUFutureWaitInfo; timeoutNS:Tuint64_t):TWGPUWaitStatus;cdecl;

  TWGPUProcInstanceAddRef = procedure (instance:TWGPUInstance);cdecl;

  TWGPUProcInstanceRelease = procedure (instance:TWGPUInstance);cdecl;
{ Procs of PipelineLayout }

  TWGPUProcPipelineLayoutSetLabel = procedure (pipelineLayout:TWGPUPipelineLayout; _label:TWGPUStringView);cdecl;

  TWGPUProcPipelineLayoutAddRef = procedure (pipelineLayout:TWGPUPipelineLayout);cdecl;

  TWGPUProcPipelineLayoutRelease = procedure (pipelineLayout:TWGPUPipelineLayout);cdecl;
{ Procs of QuerySet }

  TWGPUProcQuerySetDestroy = procedure (querySet:TWGPUQuerySet);cdecl;

  TWGPUProcQuerySetGetCount = function (querySet:TWGPUQuerySet):Tuint32_t;cdecl;

  TWGPUProcQuerySetGetType = function (querySet:TWGPUQuerySet):TWGPUQueryType;cdecl;

  TWGPUProcQuerySetSetLabel = procedure (querySet:TWGPUQuerySet; _label:TWGPUStringView);cdecl;

  TWGPUProcQuerySetAddRef = procedure (querySet:TWGPUQuerySet);cdecl;

  TWGPUProcQuerySetRelease = procedure (querySet:TWGPUQuerySet);cdecl;
{ Procs of Queue }
(* Const before declarator ignored *)
(* Const before declarator ignored *)
(* Const before declarator ignored *)
(* Const before declarator ignored *)

  TWGPUProcQueueCopyExternalTextureForBrowser = procedure (queue:TWGPUQueue; source:PWGPUImageCopyExternalTexture; destination:PWGPUTexelCopyTextureInfo; copySize:PWGPUExtent3D; options:PWGPUCopyTextureForBrowserOptions);cdecl;
(* Const before declarator ignored *)
(* Const before declarator ignored *)
(* Const before declarator ignored *)
(* Const before declarator ignored *)

  TWGPUProcQueueCopyTextureForBrowser = procedure (queue:TWGPUQueue; source:PWGPUTexelCopyTextureInfo; destination:PWGPUTexelCopyTextureInfo; copySize:PWGPUExtent3D; options:PWGPUCopyTextureForBrowserOptions);cdecl;

  TWGPUProcQueueOnSubmittedWorkDone = function (queue:TWGPUQueue; callbackInfo:TWGPUQueueWorkDoneCallbackInfo):TWGPUFuture;cdecl;

  TWGPUProcQueueSetLabel = procedure (queue:TWGPUQueue; _label:TWGPUStringView);cdecl;
(* Const before declarator ignored *)

  TWGPUProcQueueSubmit = procedure (queue:TWGPUQueue; commandCount:Tsize_t; commands:PWGPUCommandBuffer);cdecl;
(* Const before declarator ignored *)

  TWGPUProcQueueWriteBuffer = procedure (queue:TWGPUQueue; buffer:TWGPUBuffer; bufferOffset:Tuint64_t; data:pointer; size:Tsize_t);cdecl;
(* Const before declarator ignored *)
(* Const before declarator ignored *)
(* Const before declarator ignored *)
(* Const before declarator ignored *)

  TWGPUProcQueueWriteTexture = procedure (queue:TWGPUQueue; destination:PWGPUTexelCopyTextureInfo; data:pointer; dataSize:Tsize_t; dataLayout:PWGPUTexelCopyBufferLayout; 
                writeSize:PWGPUExtent3D);cdecl;

  TWGPUProcQueueAddRef = procedure (queue:TWGPUQueue);cdecl;

  TWGPUProcQueueRelease = procedure (queue:TWGPUQueue);cdecl;
{ Procs of RenderBundle }

  TWGPUProcRenderBundleSetLabel = procedure (renderBundle:TWGPURenderBundle; _label:TWGPUStringView);cdecl;

  TWGPUProcRenderBundleAddRef = procedure (renderBundle:TWGPURenderBundle);cdecl;

  TWGPUProcRenderBundleRelease = procedure (renderBundle:TWGPURenderBundle);cdecl;
{ Procs of RenderBundleEncoder }

  TWGPUProcRenderBundleEncoderDraw = procedure (renderBundleEncoder:TWGPURenderBundleEncoder; vertexCount:Tuint32_t; instanceCount:Tuint32_t; firstVertex:Tuint32_t; firstInstance:Tuint32_t);cdecl;

  TWGPUProcRenderBundleEncoderDrawIndexed = procedure (renderBundleEncoder:TWGPURenderBundleEncoder; indexCount:Tuint32_t; instanceCount:Tuint32_t; firstIndex:Tuint32_t; baseVertex:Tint32_t; 
                firstInstance:Tuint32_t);cdecl;

  TWGPUProcRenderBundleEncoderDrawIndexedIndirect = procedure (renderBundleEncoder:TWGPURenderBundleEncoder; indirectBuffer:TWGPUBuffer; indirectOffset:Tuint64_t);cdecl;

  TWGPUProcRenderBundleEncoderDrawIndirect = procedure (renderBundleEncoder:TWGPURenderBundleEncoder; indirectBuffer:TWGPUBuffer; indirectOffset:Tuint64_t);cdecl;
(* Const before declarator ignored *)

  TWGPUProcRenderBundleEncoderFinish = function (renderBundleEncoder:TWGPURenderBundleEncoder; descriptor:PWGPURenderBundleDescriptor):TWGPURenderBundle;cdecl;

  TWGPUProcRenderBundleEncoderInsertDebugMarker = procedure (renderBundleEncoder:TWGPURenderBundleEncoder; markerLabel:TWGPUStringView);cdecl;

  TWGPUProcRenderBundleEncoderPopDebugGroup = procedure (renderBundleEncoder:TWGPURenderBundleEncoder);cdecl;

  TWGPUProcRenderBundleEncoderPushDebugGroup = procedure (renderBundleEncoder:TWGPURenderBundleEncoder; groupLabel:TWGPUStringView);cdecl;
(* Const before declarator ignored *)

  TWGPUProcRenderBundleEncoderSetBindGroup = procedure (renderBundleEncoder:TWGPURenderBundleEncoder; groupIndex:Tuint32_t; group:TWGPUBindGroup; dynamicOffsetCount:Tsize_t; dynamicOffsets:Puint32_t);cdecl;
(* Const before declarator ignored *)

  TWGPUProcRenderBundleEncoderSetImmediates = procedure (renderBundleEncoder:TWGPURenderBundleEncoder; offset:Tuint32_t; data:pointer; size:Tsize_t);cdecl;

  TWGPUProcRenderBundleEncoderSetIndexBuffer = procedure (renderBundleEncoder:TWGPURenderBundleEncoder; buffer:TWGPUBuffer; format:TWGPUIndexFormat; offset:Tuint64_t; size:Tuint64_t);cdecl;

  TWGPUProcRenderBundleEncoderSetLabel = procedure (renderBundleEncoder:TWGPURenderBundleEncoder; _label:TWGPUStringView);cdecl;

  TWGPUProcRenderBundleEncoderSetPipeline = procedure (renderBundleEncoder:TWGPURenderBundleEncoder; pipeline:TWGPURenderPipeline);cdecl;

  TWGPUProcRenderBundleEncoderSetVertexBuffer = procedure (renderBundleEncoder:TWGPURenderBundleEncoder; slot:Tuint32_t; buffer:TWGPUBuffer; offset:Tuint64_t; size:Tuint64_t);cdecl;

  TWGPUProcRenderBundleEncoderAddRef = procedure (renderBundleEncoder:TWGPURenderBundleEncoder);cdecl;

  TWGPUProcRenderBundleEncoderRelease = procedure (renderBundleEncoder:TWGPURenderBundleEncoder);cdecl;
{ Procs of RenderPassEncoder }

  TWGPUProcRenderPassEncoderBeginOcclusionQuery = procedure (renderPassEncoder:TWGPURenderPassEncoder; queryIndex:Tuint32_t);cdecl;

  TWGPUProcRenderPassEncoderDraw = procedure (renderPassEncoder:TWGPURenderPassEncoder; vertexCount:Tuint32_t; instanceCount:Tuint32_t; firstVertex:Tuint32_t; firstInstance:Tuint32_t);cdecl;

  TWGPUProcRenderPassEncoderDrawIndexed = procedure (renderPassEncoder:TWGPURenderPassEncoder; indexCount:Tuint32_t; instanceCount:Tuint32_t; firstIndex:Tuint32_t; baseVertex:Tint32_t; 
                firstInstance:Tuint32_t);cdecl;

  TWGPUProcRenderPassEncoderDrawIndexedIndirect = procedure (renderPassEncoder:TWGPURenderPassEncoder; indirectBuffer:TWGPUBuffer; indirectOffset:Tuint64_t);cdecl;

  TWGPUProcRenderPassEncoderDrawIndirect = procedure (renderPassEncoder:TWGPURenderPassEncoder; indirectBuffer:TWGPUBuffer; indirectOffset:Tuint64_t);cdecl;

  TWGPUProcRenderPassEncoderEnd = procedure (renderPassEncoder:TWGPURenderPassEncoder);cdecl;

  TWGPUProcRenderPassEncoderEndOcclusionQuery = procedure (renderPassEncoder:TWGPURenderPassEncoder);cdecl;
(* Const before declarator ignored *)

  TWGPUProcRenderPassEncoderExecuteBundles = procedure (renderPassEncoder:TWGPURenderPassEncoder; bundleCount:Tsize_t; bundles:PWGPURenderBundle);cdecl;

  TWGPUProcRenderPassEncoderInsertDebugMarker = procedure (renderPassEncoder:TWGPURenderPassEncoder; markerLabel:TWGPUStringView);cdecl;

  TWGPUProcRenderPassEncoderMultiDrawIndexedIndirect = procedure (renderPassEncoder:TWGPURenderPassEncoder; indirectBuffer:TWGPUBuffer; indirectOffset:Tuint64_t; maxDrawCount:Tuint32_t; drawCountBuffer:TWGPUBuffer; 
                drawCountBufferOffset:Tuint64_t);cdecl;

  TWGPUProcRenderPassEncoderMultiDrawIndirect = procedure (renderPassEncoder:TWGPURenderPassEncoder; indirectBuffer:TWGPUBuffer; indirectOffset:Tuint64_t; maxDrawCount:Tuint32_t; drawCountBuffer:TWGPUBuffer; 
                drawCountBufferOffset:Tuint64_t);cdecl;

  TWGPUProcRenderPassEncoderPixelLocalStorageBarrier = procedure (renderPassEncoder:TWGPURenderPassEncoder);cdecl;

  TWGPUProcRenderPassEncoderPopDebugGroup = procedure (renderPassEncoder:TWGPURenderPassEncoder);cdecl;

  TWGPUProcRenderPassEncoderPushDebugGroup = procedure (renderPassEncoder:TWGPURenderPassEncoder; groupLabel:TWGPUStringView);cdecl;
(* Const before declarator ignored *)

  TWGPUProcRenderPassEncoderSetBindGroup = procedure (renderPassEncoder:TWGPURenderPassEncoder; groupIndex:Tuint32_t; group:TWGPUBindGroup; dynamicOffsetCount:Tsize_t; dynamicOffsets:Puint32_t);cdecl;
(* Const before declarator ignored *)

  TWGPUProcRenderPassEncoderSetBlendConstant = procedure (renderPassEncoder:TWGPURenderPassEncoder; color:PWGPUColor);cdecl;
(* Const before declarator ignored *)

  TWGPUProcRenderPassEncoderSetImmediates = procedure (renderPassEncoder:TWGPURenderPassEncoder; offset:Tuint32_t; data:pointer; size:Tsize_t);cdecl;

  TWGPUProcRenderPassEncoderSetIndexBuffer = procedure (renderPassEncoder:TWGPURenderPassEncoder; buffer:TWGPUBuffer; format:TWGPUIndexFormat; offset:Tuint64_t; size:Tuint64_t);cdecl;

  TWGPUProcRenderPassEncoderSetLabel = procedure (renderPassEncoder:TWGPURenderPassEncoder; _label:TWGPUStringView);cdecl;

  TWGPUProcRenderPassEncoderSetPipeline = procedure (renderPassEncoder:TWGPURenderPassEncoder; pipeline:TWGPURenderPipeline);cdecl;

  TWGPUProcRenderPassEncoderSetResourceTable = procedure (renderPassEncoder:TWGPURenderPassEncoder; table:TWGPUResourceTable);cdecl;

  TWGPUProcRenderPassEncoderSetScissorRect = procedure (renderPassEncoder:TWGPURenderPassEncoder; x:Tuint32_t; y:Tuint32_t; width:Tuint32_t; height:Tuint32_t);cdecl;

  TWGPUProcRenderPassEncoderSetStencilReference = procedure (renderPassEncoder:TWGPURenderPassEncoder; reference:Tuint32_t);cdecl;

  TWGPUProcRenderPassEncoderSetVertexBuffer = procedure (renderPassEncoder:TWGPURenderPassEncoder; slot:Tuint32_t; buffer:TWGPUBuffer; offset:Tuint64_t; size:Tuint64_t);cdecl;

  TWGPUProcRenderPassEncoderSetViewport = procedure (renderPassEncoder:TWGPURenderPassEncoder; x:single; y:single; width:single; height:single; 
                minDepth:single; maxDepth:single);cdecl;

  TWGPUProcRenderPassEncoderWriteTimestamp = procedure (renderPassEncoder:TWGPURenderPassEncoder; querySet:TWGPUQuerySet; queryIndex:Tuint32_t);cdecl;

  TWGPUProcRenderPassEncoderAddRef = procedure (renderPassEncoder:TWGPURenderPassEncoder);cdecl;

  TWGPUProcRenderPassEncoderRelease = procedure (renderPassEncoder:TWGPURenderPassEncoder);cdecl;
{ Procs of RenderPipeline }

  TWGPUProcRenderPipelineGetBindGroupLayout = function (renderPipeline:TWGPURenderPipeline; groupIndex:Tuint32_t):TWGPUBindGroupLayout;cdecl;

  TWGPUProcRenderPipelineSetLabel = procedure (renderPipeline:TWGPURenderPipeline; _label:TWGPUStringView);cdecl;

  TWGPUProcRenderPipelineAddRef = procedure (renderPipeline:TWGPURenderPipeline);cdecl;

  TWGPUProcRenderPipelineRelease = procedure (renderPipeline:TWGPURenderPipeline);cdecl;
{ Procs of ResourceTable }

  TWGPUProcResourceTableDestroy = procedure (resourceTable:TWGPUResourceTable);cdecl;

  TWGPUProcResourceTableGetSize = function (resourceTable:TWGPUResourceTable):Tuint32_t;cdecl;
(* Const before declarator ignored *)

  TWGPUProcResourceTableInsert = function (resourceTable:TWGPUResourceTable; resource:PWGPUBindingResource):Tuint32_t;cdecl;

  TWGPUProcResourceTableRemove = function (resourceTable:TWGPUResourceTable; slot:Tuint32_t):TWGPUStatus;cdecl;

  TWGPUProcResourceTableSetLabel = procedure (resourceTable:TWGPUResourceTable; _label:TWGPUStringView);cdecl;
(* Const before declarator ignored *)

  TWGPUProcResourceTableSetResourceUsage = procedure (resourceTable:TWGPUResourceTable; resource:PWGPUUsageBindingResource; usage:TWGPUResourceTableUsage);cdecl;
(* Const before declarator ignored *)

  TWGPUProcResourceTableUpdate = function (resourceTable:TWGPUResourceTable; slot:Tuint32_t; resource:PWGPUBindingResource):TWGPUStatus;cdecl;

  TWGPUProcResourceTableAddRef = procedure (resourceTable:TWGPUResourceTable);cdecl;

  TWGPUProcResourceTableRelease = procedure (resourceTable:TWGPUResourceTable);cdecl;
{ Procs of Sampler }

  TWGPUProcSamplerSetLabel = procedure (sampler:TWGPUSampler; _label:TWGPUStringView);cdecl;

  TWGPUProcSamplerAddRef = procedure (sampler:TWGPUSampler);cdecl;

  TWGPUProcSamplerRelease = procedure (sampler:TWGPUSampler);cdecl;
{ Procs of ShaderModule }

  TWGPUProcShaderModuleGetCompilationInfo = function (shaderModule:TWGPUShaderModule; callbackInfo:TWGPUCompilationInfoCallbackInfo):TWGPUFuture;cdecl;

  TWGPUProcShaderModuleSetLabel = procedure (shaderModule:TWGPUShaderModule; _label:TWGPUStringView);cdecl;

  TWGPUProcShaderModuleAddRef = procedure (shaderModule:TWGPUShaderModule);cdecl;

  TWGPUProcShaderModuleRelease = procedure (shaderModule:TWGPUShaderModule);cdecl;
{ Procs of SharedBufferMemory }
(* Const before declarator ignored *)

  TWGPUProcSharedBufferMemoryBeginAccess = function (sharedBufferMemory:TWGPUSharedBufferMemory; buffer:TWGPUBuffer; descriptor:PWGPUSharedBufferMemoryBeginAccessDescriptor):TWGPUStatus;cdecl;
(* Const before declarator ignored *)

  TWGPUProcSharedBufferMemoryCreateBuffer = function (sharedBufferMemory:TWGPUSharedBufferMemory; descriptor:PWGPUBufferDescriptor):TWGPUBuffer;cdecl;

  TWGPUProcSharedBufferMemoryEndAccess = function (sharedBufferMemory:TWGPUSharedBufferMemory; buffer:TWGPUBuffer; descriptor:PWGPUSharedBufferMemoryEndAccessState):TWGPUStatus;cdecl;

  TWGPUProcSharedBufferMemoryGetProperties = function (sharedBufferMemory:TWGPUSharedBufferMemory; properties:PWGPUSharedBufferMemoryProperties):TWGPUStatus;cdecl;

  TWGPUProcSharedBufferMemoryIsDeviceLost = function (sharedBufferMemory:TWGPUSharedBufferMemory):TWGPUBool;cdecl;

  TWGPUProcSharedBufferMemorySetLabel = procedure (sharedBufferMemory:TWGPUSharedBufferMemory; _label:TWGPUStringView);cdecl;

  TWGPUProcSharedBufferMemoryAddRef = procedure (sharedBufferMemory:TWGPUSharedBufferMemory);cdecl;

  TWGPUProcSharedBufferMemoryRelease = procedure (sharedBufferMemory:TWGPUSharedBufferMemory);cdecl;
{ Procs of SharedBufferMemoryEndAccessState }

  TWGPUProcSharedBufferMemoryEndAccessStateFreeMembers = procedure (sharedBufferMemoryEndAccessState:TWGPUSharedBufferMemoryEndAccessState);cdecl;
{ Procs of SharedFence }

  TWGPUProcSharedFenceExportInfo = procedure (sharedFence:TWGPUSharedFence; info:PWGPUSharedFenceExportInfo);cdecl;

  TWGPUProcSharedFenceSetLabel = procedure (sharedFence:TWGPUSharedFence; _label:TWGPUStringView);cdecl;

  TWGPUProcSharedFenceAddRef = procedure (sharedFence:TWGPUSharedFence);cdecl;

  TWGPUProcSharedFenceRelease = procedure (sharedFence:TWGPUSharedFence);cdecl;
{ Procs of SharedTextureMemory }
(* Const before declarator ignored *)

  TWGPUProcSharedTextureMemoryBeginAccess = function (sharedTextureMemory:TWGPUSharedTextureMemory; texture:TWGPUTexture; descriptor:PWGPUSharedTextureMemoryBeginAccessDescriptor):TWGPUStatus;cdecl;
(* Const before declarator ignored *)

  TWGPUProcSharedTextureMemoryCreateTexture = function (sharedTextureMemory:TWGPUSharedTextureMemory; descriptor:PWGPUTextureDescriptor):TWGPUTexture;cdecl;

  TWGPUProcSharedTextureMemoryEndAccess = function (sharedTextureMemory:TWGPUSharedTextureMemory; texture:TWGPUTexture; descriptor:PWGPUSharedTextureMemoryEndAccessState):TWGPUStatus;cdecl;

  TWGPUProcSharedTextureMemoryGetProperties = function (sharedTextureMemory:TWGPUSharedTextureMemory; properties:PWGPUSharedTextureMemoryProperties):TWGPUStatus;cdecl;

  TWGPUProcSharedTextureMemoryIsDeviceLost = function (sharedTextureMemory:TWGPUSharedTextureMemory):TWGPUBool;cdecl;

  TWGPUProcSharedTextureMemorySetLabel = procedure (sharedTextureMemory:TWGPUSharedTextureMemory; _label:TWGPUStringView);cdecl;

  TWGPUProcSharedTextureMemoryAddRef = procedure (sharedTextureMemory:TWGPUSharedTextureMemory);cdecl;

  TWGPUProcSharedTextureMemoryRelease = procedure (sharedTextureMemory:TWGPUSharedTextureMemory);cdecl;
{ Procs of SharedTextureMemoryEndAccessState }

  TWGPUProcSharedTextureMemoryEndAccessStateFreeMembers = procedure (sharedTextureMemoryEndAccessState:TWGPUSharedTextureMemoryEndAccessState);cdecl;
{ Procs of SupportedFeatures }

  TWGPUProcSupportedFeaturesFreeMembers = procedure (supportedFeatures:TWGPUSupportedFeatures);cdecl;
{ Procs of SupportedInstanceFeatures }

  TWGPUProcSupportedInstanceFeaturesFreeMembers = procedure (supportedInstanceFeatures:TWGPUSupportedInstanceFeatures);cdecl;
{ Procs of SupportedWGSLLanguageFeatures }

  TWGPUProcSupportedWGSLLanguageFeaturesFreeMembers = procedure (supportedWGSLLanguageFeatures:TWGPUSupportedWGSLLanguageFeatures);cdecl;
{ Procs of Surface }
(* Const before declarator ignored *)

  TWGPUProcSurfaceConfigure = procedure (surface:TWGPUSurface; config:PWGPUSurfaceConfiguration);cdecl;

  TWGPUProcSurfaceGetCapabilities = function (surface:TWGPUSurface; adapter:TWGPUAdapter; capabilities:PWGPUSurfaceCapabilities):TWGPUStatus;cdecl;

  TWGPUProcSurfaceGetCurrentTexture = procedure (surface:TWGPUSurface; surfaceTexture:PWGPUSurfaceTexture);cdecl;

  TWGPUProcSurfacePresent = function (surface:TWGPUSurface):TWGPUStatus;cdecl;

  TWGPUProcSurfaceSetLabel = procedure (surface:TWGPUSurface; _label:TWGPUStringView);cdecl;

  TWGPUProcSurfaceUnconfigure = procedure (surface:TWGPUSurface);cdecl;

  TWGPUProcSurfaceAddRef = procedure (surface:TWGPUSurface);cdecl;

  TWGPUProcSurfaceRelease = procedure (surface:TWGPUSurface);cdecl;
{ Procs of SurfaceCapabilities }

  TWGPUProcSurfaceCapabilitiesFreeMembers = procedure (surfaceCapabilities:TWGPUSurfaceCapabilities);cdecl;
{ Procs of TexelBufferView }

  TWGPUProcTexelBufferViewSetLabel = procedure (texelBufferView:TWGPUTexelBufferView; _label:TWGPUStringView);cdecl;

  TWGPUProcTexelBufferViewAddRef = procedure (texelBufferView:TWGPUTexelBufferView);cdecl;

  TWGPUProcTexelBufferViewRelease = procedure (texelBufferView:TWGPUTexelBufferView);cdecl;
{ Procs of Texture }
(* Const before declarator ignored *)

  TWGPUProcTextureCreateErrorView = function (texture:TWGPUTexture; descriptor:PWGPUTextureViewDescriptor):TWGPUTextureView;cdecl;
(* Const before declarator ignored *)

  TWGPUProcTextureCreateView = function (texture:TWGPUTexture; descriptor:PWGPUTextureViewDescriptor):TWGPUTextureView;cdecl;

  TWGPUProcTextureDestroy = procedure (texture:TWGPUTexture);cdecl;

  TWGPUProcTextureGetDepthOrArrayLayers = function (texture:TWGPUTexture):Tuint32_t;cdecl;

  TWGPUProcTextureGetDimension = function (texture:TWGPUTexture):TWGPUTextureDimension;cdecl;

  TWGPUProcTextureGetFormat = function (texture:TWGPUTexture):TWGPUTextureFormat;cdecl;

  TWGPUProcTextureGetHeight = function (texture:TWGPUTexture):Tuint32_t;cdecl;

  TWGPUProcTextureGetMipLevelCount = function (texture:TWGPUTexture):Tuint32_t;cdecl;

  TWGPUProcTextureGetSampleCount = function (texture:TWGPUTexture):Tuint32_t;cdecl;

  TWGPUProcTextureGetTextureBindingViewDimension = function (texture:TWGPUTexture):TWGPUTextureViewDimension;cdecl;

  TWGPUProcTextureGetUsage = function (texture:TWGPUTexture):TWGPUTextureUsage;cdecl;

  TWGPUProcTextureGetWidth = function (texture:TWGPUTexture):Tuint32_t;cdecl;

  TWGPUProcTextureSetLabel = procedure (texture:TWGPUTexture; _label:TWGPUStringView);cdecl;

  TWGPUProcTextureSetOwnershipForMemoryDump = procedure (texture:TWGPUTexture; ownerGuid:Tuint64_t);cdecl;

  TWGPUProcTextureAddRef = procedure (texture:TWGPUTexture);cdecl;

  TWGPUProcTextureRelease = procedure (texture:TWGPUTexture);cdecl;
{ Procs of TextureView }

  TWGPUProcTextureViewSetLabel = procedure (textureView:TWGPUTextureView; _label:TWGPUStringView);cdecl;

  TWGPUProcTextureViewAddRef = procedure (textureView:TWGPUTextureView);cdecl;

  TWGPUProcTextureViewRelease = procedure (textureView:TWGPUTextureView);cdecl;
{$endif}
{ !defined(WGPU_SKIP_PROCS) }
{$if !defined(WGPU_SKIP_DECLARATIONS)}
(* Const before declarator ignored *)

function wgpuCreateInstance(descriptor:PWGPUInstanceDescriptor):TWGPUInstance;cdecl;external;
procedure wgpuGetInstanceFeatures(features:PWGPUSupportedInstanceFeatures);cdecl;external;
function wgpuGetInstanceLimits(limits:PWGPUInstanceLimits):TWGPUStatus;cdecl;external;
function wgpuHasInstanceFeature(feature:TWGPUInstanceFeatureName):TWGPUBool;cdecl;external;
function wgpuGetProcAddress(procName:TWGPUStringView):TWGPUProc;cdecl;external;
{ Methods of Adapter }
(* Const before declarator ignored *)
function wgpuAdapterCreateDevice(adapter:TWGPUAdapter; descriptor:PWGPUDeviceDescriptor):TWGPUDevice;cdecl;external;
procedure wgpuAdapterGetFeatures(adapter:TWGPUAdapter; features:PWGPUSupportedFeatures);cdecl;external;
function wgpuAdapterGetFormatCapabilities(adapter:TWGPUAdapter; format:TWGPUTextureFormat; capabilities:PWGPUDawnFormatCapabilities):TWGPUStatus;cdecl;external;
function wgpuAdapterGetInfo(adapter:TWGPUAdapter; info:PWGPUAdapterInfo):TWGPUStatus;cdecl;external;
function wgpuAdapterGetInstance(adapter:TWGPUAdapter):TWGPUInstance;cdecl;external;
function wgpuAdapterGetLimits(adapter:TWGPUAdapter; limits:PWGPULimits):TWGPUStatus;cdecl;external;
function wgpuAdapterHasFeature(adapter:TWGPUAdapter; feature:TWGPUFeatureName):TWGPUBool;cdecl;external;
(* Const before declarator ignored *)
function wgpuAdapterRequestDevice(adapter:TWGPUAdapter; descriptor:PWGPUDeviceDescriptor; callbackInfo:TWGPURequestDeviceCallbackInfo):TWGPUFuture;cdecl;external;
procedure wgpuAdapterAddRef(adapter:TWGPUAdapter);cdecl;external;
procedure wgpuAdapterRelease(adapter:TWGPUAdapter);cdecl;external;
{ Methods of AdapterInfo }
procedure wgpuAdapterInfoFreeMembers(adapterInfo:TWGPUAdapterInfo);cdecl;external;
{ Methods of AdapterPropertiesMemoryHeaps }
procedure wgpuAdapterPropertiesMemoryHeapsFreeMembers(adapterPropertiesMemoryHeaps:TWGPUAdapterPropertiesMemoryHeaps);cdecl;external;
{ Methods of AdapterPropertiesSubgroupMatrixConfigs }
procedure wgpuAdapterPropertiesSubgroupMatrixConfigsFreeMembers(adapterPropertiesSubgroupMatrixConfigs:TWGPUAdapterPropertiesSubgroupMatrixConfigs);cdecl;external;
{ Methods of BindGroup }
procedure wgpuBindGroupSetLabel(bindGroup:TWGPUBindGroup; _label:TWGPUStringView);cdecl;external;
procedure wgpuBindGroupAddRef(bindGroup:TWGPUBindGroup);cdecl;external;
procedure wgpuBindGroupRelease(bindGroup:TWGPUBindGroup);cdecl;external;
{ Methods of BindGroupLayout }
procedure wgpuBindGroupLayoutSetLabel(bindGroupLayout:TWGPUBindGroupLayout; _label:TWGPUStringView);cdecl;external;
procedure wgpuBindGroupLayoutAddRef(bindGroupLayout:TWGPUBindGroupLayout);cdecl;external;
procedure wgpuBindGroupLayoutRelease(bindGroupLayout:TWGPUBindGroupLayout);cdecl;external;
{ Methods of Buffer }
(* Const before declarator ignored *)
function wgpuBufferCreateTexelView(buffer:TWGPUBuffer; descriptor:PWGPUTexelBufferViewDescriptor):TWGPUTexelBufferView;cdecl;external;
procedure wgpuBufferDestroy(buffer:TWGPUBuffer);cdecl;external;
(* Const before declarator ignored *)
function wgpuBufferGetConstMappedRange(buffer:TWGPUBuffer; offset:Tsize_t; size:Tsize_t):pointer;cdecl;external;
function wgpuBufferGetMappedRange(buffer:TWGPUBuffer; offset:Tsize_t; size:Tsize_t):pointer;cdecl;external;
function wgpuBufferGetMapState(buffer:TWGPUBuffer):TWGPUBufferMapState;cdecl;external;
function wgpuBufferGetSize(buffer:TWGPUBuffer):Tuint64_t;cdecl;external;
function wgpuBufferGetUsage(buffer:TWGPUBuffer):TWGPUBufferUsage;cdecl;external;
function wgpuBufferMapAsync(buffer:TWGPUBuffer; mode:TWGPUMapMode; offset:Tsize_t; size:Tsize_t; callbackInfo:TWGPUBufferMapCallbackInfo):TWGPUFuture;cdecl;external;
function wgpuBufferReadMappedRange(buffer:TWGPUBuffer; offset:Tsize_t; data:pointer; size:Tsize_t):TWGPUStatus;cdecl;external;
procedure wgpuBufferSetLabel(buffer:TWGPUBuffer; _label:TWGPUStringView);cdecl;external;
procedure wgpuBufferUnmap(buffer:TWGPUBuffer);cdecl;external;
(* Const before declarator ignored *)
function wgpuBufferWriteMappedRange(buffer:TWGPUBuffer; offset:Tsize_t; data:pointer; size:Tsize_t):TWGPUStatus;cdecl;external;
procedure wgpuBufferAddRef(buffer:TWGPUBuffer);cdecl;external;
procedure wgpuBufferRelease(buffer:TWGPUBuffer);cdecl;external;
{ Methods of CommandBuffer }
procedure wgpuCommandBufferSetLabel(commandBuffer:TWGPUCommandBuffer; _label:TWGPUStringView);cdecl;external;
procedure wgpuCommandBufferAddRef(commandBuffer:TWGPUCommandBuffer);cdecl;external;
procedure wgpuCommandBufferRelease(commandBuffer:TWGPUCommandBuffer);cdecl;external;
{ Methods of CommandEncoder }
(* Const before declarator ignored *)
function wgpuCommandEncoderBeginComputePass(commandEncoder:TWGPUCommandEncoder; descriptor:PWGPUComputePassDescriptor):TWGPUComputePassEncoder;cdecl;external;
(* Const before declarator ignored *)
function wgpuCommandEncoderBeginRenderPass(commandEncoder:TWGPUCommandEncoder; descriptor:PWGPURenderPassDescriptor):TWGPURenderPassEncoder;cdecl;external;
procedure wgpuCommandEncoderClearBuffer(commandEncoder:TWGPUCommandEncoder; buffer:TWGPUBuffer; offset:Tuint64_t; size:Tuint64_t);cdecl;external;
procedure wgpuCommandEncoderCopyBufferToBuffer(commandEncoder:TWGPUCommandEncoder; source:TWGPUBuffer; sourceOffset:Tuint64_t; destination:TWGPUBuffer; destinationOffset:Tuint64_t; 
            size:Tuint64_t);cdecl;external;
(* Const before declarator ignored *)
(* Const before declarator ignored *)
(* Const before declarator ignored *)
procedure wgpuCommandEncoderCopyBufferToTexture(commandEncoder:TWGPUCommandEncoder; source:PWGPUTexelCopyBufferInfo; destination:PWGPUTexelCopyTextureInfo; copySize:PWGPUExtent3D);cdecl;external;
(* Const before declarator ignored *)
(* Const before declarator ignored *)
(* Const before declarator ignored *)
procedure wgpuCommandEncoderCopyTextureToBuffer(commandEncoder:TWGPUCommandEncoder; source:PWGPUTexelCopyTextureInfo; destination:PWGPUTexelCopyBufferInfo; copySize:PWGPUExtent3D);cdecl;external;
(* Const before declarator ignored *)
(* Const before declarator ignored *)
(* Const before declarator ignored *)
procedure wgpuCommandEncoderCopyTextureToTexture(commandEncoder:TWGPUCommandEncoder; source:PWGPUTexelCopyTextureInfo; destination:PWGPUTexelCopyTextureInfo; copySize:PWGPUExtent3D);cdecl;external;
(* Const before declarator ignored *)
function wgpuCommandEncoderFinish(commandEncoder:TWGPUCommandEncoder; descriptor:PWGPUCommandBufferDescriptor):TWGPUCommandBuffer;cdecl;external;
procedure wgpuCommandEncoderInjectValidationError(commandEncoder:TWGPUCommandEncoder; message:TWGPUStringView);cdecl;external;
procedure wgpuCommandEncoderInsertDebugMarker(commandEncoder:TWGPUCommandEncoder; markerLabel:TWGPUStringView);cdecl;external;
procedure wgpuCommandEncoderPopDebugGroup(commandEncoder:TWGPUCommandEncoder);cdecl;external;
procedure wgpuCommandEncoderPushDebugGroup(commandEncoder:TWGPUCommandEncoder; groupLabel:TWGPUStringView);cdecl;external;
procedure wgpuCommandEncoderResolveQuerySet(commandEncoder:TWGPUCommandEncoder; querySet:TWGPUQuerySet; firstQuery:Tuint32_t; queryCount:Tuint32_t; destination:TWGPUBuffer; 
            destinationOffset:Tuint64_t);cdecl;external;
procedure wgpuCommandEncoderSetLabel(commandEncoder:TWGPUCommandEncoder; _label:TWGPUStringView);cdecl;external;
(* Const before declarator ignored *)
procedure wgpuCommandEncoderSetResourceUsage(commandEncoder:TWGPUCommandEncoder; table:TWGPUResourceTable; resource:PWGPUUsageBindingResource; usage:TWGPUResourceTableUsage);cdecl;external;
(* Const before declarator ignored *)
procedure wgpuCommandEncoderWriteBuffer(commandEncoder:TWGPUCommandEncoder; buffer:TWGPUBuffer; bufferOffset:Tuint64_t; data:pointer; size:Tsize_t);cdecl;external;
procedure wgpuCommandEncoderWriteTimestamp(commandEncoder:TWGPUCommandEncoder; querySet:TWGPUQuerySet; queryIndex:Tuint32_t);cdecl;external;
procedure wgpuCommandEncoderAddRef(commandEncoder:TWGPUCommandEncoder);cdecl;external;
procedure wgpuCommandEncoderRelease(commandEncoder:TWGPUCommandEncoder);cdecl;external;
{ Methods of ComputePassEncoder }
procedure wgpuComputePassEncoderDispatchWorkgroups(computePassEncoder:TWGPUComputePassEncoder; workgroupCountX:Tuint32_t; workgroupCountY:Tuint32_t; workgroupCountZ:Tuint32_t);cdecl;external;
procedure wgpuComputePassEncoderDispatchWorkgroupsIndirect(computePassEncoder:TWGPUComputePassEncoder; indirectBuffer:TWGPUBuffer; indirectOffset:Tuint64_t);cdecl;external;
procedure wgpuComputePassEncoderEnd(computePassEncoder:TWGPUComputePassEncoder);cdecl;external;
procedure wgpuComputePassEncoderInsertDebugMarker(computePassEncoder:TWGPUComputePassEncoder; markerLabel:TWGPUStringView);cdecl;external;
procedure wgpuComputePassEncoderPopDebugGroup(computePassEncoder:TWGPUComputePassEncoder);cdecl;external;
procedure wgpuComputePassEncoderPushDebugGroup(computePassEncoder:TWGPUComputePassEncoder; groupLabel:TWGPUStringView);cdecl;external;
(* Const before declarator ignored *)
procedure wgpuComputePassEncoderSetBindGroup(computePassEncoder:TWGPUComputePassEncoder; groupIndex:Tuint32_t; group:TWGPUBindGroup; dynamicOffsetCount:Tsize_t; dynamicOffsets:Puint32_t);cdecl;external;
(* Const before declarator ignored *)
procedure wgpuComputePassEncoderSetImmediates(computePassEncoder:TWGPUComputePassEncoder; offset:Tuint32_t; data:pointer; size:Tsize_t);cdecl;external;
procedure wgpuComputePassEncoderSetLabel(computePassEncoder:TWGPUComputePassEncoder; _label:TWGPUStringView);cdecl;external;
procedure wgpuComputePassEncoderSetPipeline(computePassEncoder:TWGPUComputePassEncoder; pipeline:TWGPUComputePipeline);cdecl;external;
procedure wgpuComputePassEncoderSetResourceTable(computePassEncoder:TWGPUComputePassEncoder; table:TWGPUResourceTable);cdecl;external;
(* Const before declarator ignored *)
procedure wgpuComputePassEncoderSetResourceUsage(computePassEncoder:TWGPUComputePassEncoder; table:TWGPUResourceTable; resource:PWGPUUsageBindingResource; usage:TWGPUResourceTableUsage);cdecl;external;
procedure wgpuComputePassEncoderWriteTimestamp(computePassEncoder:TWGPUComputePassEncoder; querySet:TWGPUQuerySet; queryIndex:Tuint32_t);cdecl;external;
procedure wgpuComputePassEncoderAddRef(computePassEncoder:TWGPUComputePassEncoder);cdecl;external;
procedure wgpuComputePassEncoderRelease(computePassEncoder:TWGPUComputePassEncoder);cdecl;external;
{ Methods of ComputePipeline }
function wgpuComputePipelineGetBindGroupLayout(computePipeline:TWGPUComputePipeline; groupIndex:Tuint32_t):TWGPUBindGroupLayout;cdecl;external;
procedure wgpuComputePipelineSetLabel(computePipeline:TWGPUComputePipeline; _label:TWGPUStringView);cdecl;external;
procedure wgpuComputePipelineAddRef(computePipeline:TWGPUComputePipeline);cdecl;external;
procedure wgpuComputePipelineRelease(computePipeline:TWGPUComputePipeline);cdecl;external;
{ Methods of DawnDrmFormatCapabilities }
procedure wgpuDawnDrmFormatCapabilitiesFreeMembers(dawnDrmFormatCapabilities:TWGPUDawnDrmFormatCapabilities);cdecl;external;
{ Methods of Device }
(* Const before declarator ignored *)
function wgpuDeviceCreateBindGroup(device:TWGPUDevice; descriptor:PWGPUBindGroupDescriptor):TWGPUBindGroup;cdecl;external;
(* Const before declarator ignored *)
function wgpuDeviceCreateBindGroupLayout(device:TWGPUDevice; descriptor:PWGPUBindGroupLayoutDescriptor):TWGPUBindGroupLayout;cdecl;external;
(* Const before declarator ignored *)
function wgpuDeviceCreateBuffer(device:TWGPUDevice; descriptor:PWGPUBufferDescriptor):TWGPUBuffer;cdecl;external;
(* Const before declarator ignored *)
function wgpuDeviceCreateCommandEncoder(device:TWGPUDevice; descriptor:PWGPUCommandEncoderDescriptor):TWGPUCommandEncoder;cdecl;external;
(* Const before declarator ignored *)
function wgpuDeviceCreateComputePipeline(device:TWGPUDevice; descriptor:PWGPUComputePipelineDescriptor):TWGPUComputePipeline;cdecl;external;
(* Const before declarator ignored *)
function wgpuDeviceCreateComputePipelineAsync(device:TWGPUDevice; descriptor:PWGPUComputePipelineDescriptor; callbackInfo:TWGPUCreateComputePipelineAsyncCallbackInfo):TWGPUFuture;cdecl;external;
(* Const before declarator ignored *)
function wgpuDeviceCreateErrorBuffer(device:TWGPUDevice; descriptor:PWGPUBufferDescriptor):TWGPUBuffer;cdecl;external;
function wgpuDeviceCreateErrorComputePipeline(device:TWGPUDevice; _label:TWGPUStringView):TWGPUComputePipeline;cdecl;external;
function wgpuDeviceCreateErrorExternalTexture(device:TWGPUDevice):TWGPUExternalTexture;cdecl;external;
function wgpuDeviceCreateErrorRenderPipeline(device:TWGPUDevice; _label:TWGPUStringView):TWGPURenderPipeline;cdecl;external;
(* Const before declarator ignored *)
function wgpuDeviceCreateErrorShaderModule(device:TWGPUDevice; descriptor:PWGPUShaderModuleDescriptor; errorMessage:TWGPUStringView):TWGPUShaderModule;cdecl;external;
(* Const before declarator ignored *)
function wgpuDeviceCreateErrorTexture(device:TWGPUDevice; descriptor:PWGPUTextureDescriptor):TWGPUTexture;cdecl;external;
(* Const before declarator ignored *)
function wgpuDeviceCreateExternalTexture(device:TWGPUDevice; externalTextureDescriptor:PWGPUExternalTextureDescriptor):TWGPUExternalTexture;cdecl;external;
(* Const before declarator ignored *)
function wgpuDeviceCreatePipelineLayout(device:TWGPUDevice; descriptor:PWGPUPipelineLayoutDescriptor):TWGPUPipelineLayout;cdecl;external;
(* Const before declarator ignored *)
function wgpuDeviceCreateQuerySet(device:TWGPUDevice; descriptor:PWGPUQuerySetDescriptor):TWGPUQuerySet;cdecl;external;
(* Const before declarator ignored *)
function wgpuDeviceCreateRenderBundleEncoder(device:TWGPUDevice; descriptor:PWGPURenderBundleEncoderDescriptor):TWGPURenderBundleEncoder;cdecl;external;
(* Const before declarator ignored *)
function wgpuDeviceCreateRenderPipeline(device:TWGPUDevice; descriptor:PWGPURenderPipelineDescriptor):TWGPURenderPipeline;cdecl;external;
(* Const before declarator ignored *)
function wgpuDeviceCreateRenderPipelineAsync(device:TWGPUDevice; descriptor:PWGPURenderPipelineDescriptor; callbackInfo:TWGPUCreateRenderPipelineAsyncCallbackInfo):TWGPUFuture;cdecl;external;
(* Const before declarator ignored *)
function wgpuDeviceCreateResourceTable(device:TWGPUDevice; descriptor:PWGPUResourceTableDescriptor):TWGPUResourceTable;cdecl;external;
(* Const before declarator ignored *)
function wgpuDeviceCreateSampler(device:TWGPUDevice; descriptor:PWGPUSamplerDescriptor):TWGPUSampler;cdecl;external;
(* Const before declarator ignored *)
function wgpuDeviceCreateShaderModule(device:TWGPUDevice; descriptor:PWGPUShaderModuleDescriptor):TWGPUShaderModule;cdecl;external;
(* Const before declarator ignored *)
function wgpuDeviceCreateTexture(device:TWGPUDevice; descriptor:PWGPUTextureDescriptor):TWGPUTexture;cdecl;external;
procedure wgpuDeviceDestroy(device:TWGPUDevice);cdecl;external;
procedure wgpuDeviceForceLoss(device:TWGPUDevice; _type:TWGPUDeviceLostReason; message:TWGPUStringView);cdecl;external;
function wgpuDeviceGetAdapter(device:TWGPUDevice):TWGPUAdapter;cdecl;external;
function wgpuDeviceGetAdapterInfo(device:TWGPUDevice; adapterInfo:PWGPUAdapterInfo):TWGPUStatus;cdecl;external;
function wgpuDeviceGetAHardwareBufferProperties(device:TWGPUDevice; handle:pointer; properties:PWGPUAHardwareBufferProperties):TWGPUStatus;cdecl;external;
procedure wgpuDeviceGetFeatures(device:TWGPUDevice; features:PWGPUSupportedFeatures);cdecl;external;
function wgpuDeviceGetLimits(device:TWGPUDevice; limits:PWGPULimits):TWGPUStatus;cdecl;external;
function wgpuDeviceGetLostFuture(device:TWGPUDevice):TWGPUFuture;cdecl;external;
function wgpuDeviceGetQueue(device:TWGPUDevice):TWGPUQueue;cdecl;external;
function wgpuDeviceHasFeature(device:TWGPUDevice; feature:TWGPUFeatureName):TWGPUBool;cdecl;external;
(* Const before declarator ignored *)
function wgpuDeviceImportSharedBufferMemory(device:TWGPUDevice; descriptor:PWGPUSharedBufferMemoryDescriptor):TWGPUSharedBufferMemory;cdecl;external;
(* Const before declarator ignored *)
function wgpuDeviceImportSharedFence(device:TWGPUDevice; descriptor:PWGPUSharedFenceDescriptor):TWGPUSharedFence;cdecl;external;
(* Const before declarator ignored *)
function wgpuDeviceImportSharedTextureMemory(device:TWGPUDevice; descriptor:PWGPUSharedTextureMemoryDescriptor):TWGPUSharedTextureMemory;cdecl;external;
procedure wgpuDeviceInjectError(device:TWGPUDevice; _type:TWGPUErrorType; message:TWGPUStringView);cdecl;external;
function wgpuDevicePopErrorScope(device:TWGPUDevice; callbackInfo:TWGPUPopErrorScopeCallbackInfo):TWGPUFuture;cdecl;external;
procedure wgpuDevicePushErrorScope(device:TWGPUDevice; filter:TWGPUErrorFilter);cdecl;external;
procedure wgpuDeviceSetLabel(device:TWGPUDevice; _label:TWGPUStringView);cdecl;external;
procedure wgpuDeviceSetLoggingCallback(device:TWGPUDevice; callbackInfo:TWGPULoggingCallbackInfo);cdecl;external;
procedure wgpuDeviceTick(device:TWGPUDevice);cdecl;external;
(* Const before declarator ignored *)
procedure wgpuDeviceValidateTextureDescriptor(device:TWGPUDevice; descriptor:PWGPUTextureDescriptor);cdecl;external;
procedure wgpuDeviceAddRef(device:TWGPUDevice);cdecl;external;
procedure wgpuDeviceRelease(device:TWGPUDevice);cdecl;external;
{ Methods of ExternalTexture }
procedure wgpuExternalTextureDestroy(externalTexture:TWGPUExternalTexture);cdecl;external;
procedure wgpuExternalTextureExpire(externalTexture:TWGPUExternalTexture);cdecl;external;
procedure wgpuExternalTextureRefresh(externalTexture:TWGPUExternalTexture);cdecl;external;
procedure wgpuExternalTextureSetLabel(externalTexture:TWGPUExternalTexture; _label:TWGPUStringView);cdecl;external;
procedure wgpuExternalTextureAddRef(externalTexture:TWGPUExternalTexture);cdecl;external;
procedure wgpuExternalTextureRelease(externalTexture:TWGPUExternalTexture);cdecl;external;
{ Methods of Instance }
(* Const before declarator ignored *)
function wgpuInstanceCreateSurface(instance:TWGPUInstance; descriptor:PWGPUSurfaceDescriptor):TWGPUSurface;cdecl;external;
procedure wgpuInstanceGetWGSLLanguageFeatures(instance:TWGPUInstance; features:PWGPUSupportedWGSLLanguageFeatures);cdecl;external;
function wgpuInstanceHasWGSLLanguageFeature(instance:TWGPUInstance; feature:TWGPUWGSLLanguageFeatureName):TWGPUBool;cdecl;external;
procedure wgpuInstanceProcessEvents(instance:TWGPUInstance);cdecl;external;
(* Const before declarator ignored *)
function wgpuInstanceRequestAdapter(instance:TWGPUInstance; options:PWGPURequestAdapterOptions; callbackInfo:TWGPURequestAdapterCallbackInfo):TWGPUFuture;cdecl;external;
function wgpuInstanceWaitAny(instance:TWGPUInstance; futureCount:Tsize_t; futures:PWGPUFutureWaitInfo; timeoutNS:Tuint64_t):TWGPUWaitStatus;cdecl;external;
procedure wgpuInstanceAddRef(instance:TWGPUInstance);cdecl;external;
procedure wgpuInstanceRelease(instance:TWGPUInstance);cdecl;external;
{ Methods of PipelineLayout }
procedure wgpuPipelineLayoutSetLabel(pipelineLayout:TWGPUPipelineLayout; _label:TWGPUStringView);cdecl;external;
procedure wgpuPipelineLayoutAddRef(pipelineLayout:TWGPUPipelineLayout);cdecl;external;
procedure wgpuPipelineLayoutRelease(pipelineLayout:TWGPUPipelineLayout);cdecl;external;
{ Methods of QuerySet }
procedure wgpuQuerySetDestroy(querySet:TWGPUQuerySet);cdecl;external;
function wgpuQuerySetGetCount(querySet:TWGPUQuerySet):Tuint32_t;cdecl;external;
function wgpuQuerySetGetType(querySet:TWGPUQuerySet):TWGPUQueryType;cdecl;external;
procedure wgpuQuerySetSetLabel(querySet:TWGPUQuerySet; _label:TWGPUStringView);cdecl;external;
procedure wgpuQuerySetAddRef(querySet:TWGPUQuerySet);cdecl;external;
procedure wgpuQuerySetRelease(querySet:TWGPUQuerySet);cdecl;external;
{ Methods of Queue }
(* Const before declarator ignored *)
(* Const before declarator ignored *)
(* Const before declarator ignored *)
(* Const before declarator ignored *)
procedure wgpuQueueCopyExternalTextureForBrowser(queue:TWGPUQueue; source:PWGPUImageCopyExternalTexture; destination:PWGPUTexelCopyTextureInfo; copySize:PWGPUExtent3D; options:PWGPUCopyTextureForBrowserOptions);cdecl;external;
(* Const before declarator ignored *)
(* Const before declarator ignored *)
(* Const before declarator ignored *)
(* Const before declarator ignored *)
procedure wgpuQueueCopyTextureForBrowser(queue:TWGPUQueue; source:PWGPUTexelCopyTextureInfo; destination:PWGPUTexelCopyTextureInfo; copySize:PWGPUExtent3D; options:PWGPUCopyTextureForBrowserOptions);cdecl;external;
function wgpuQueueOnSubmittedWorkDone(queue:TWGPUQueue; callbackInfo:TWGPUQueueWorkDoneCallbackInfo):TWGPUFuture;cdecl;external;
procedure wgpuQueueSetLabel(queue:TWGPUQueue; _label:TWGPUStringView);cdecl;external;
(* Const before declarator ignored *)
procedure wgpuQueueSubmit(queue:TWGPUQueue; commandCount:Tsize_t; commands:PWGPUCommandBuffer);cdecl;external;
(* Const before declarator ignored *)
procedure wgpuQueueWriteBuffer(queue:TWGPUQueue; buffer:TWGPUBuffer; bufferOffset:Tuint64_t; data:pointer; size:Tsize_t);cdecl;external;
(* Const before declarator ignored *)
(* Const before declarator ignored *)
(* Const before declarator ignored *)
(* Const before declarator ignored *)
procedure wgpuQueueWriteTexture(queue:TWGPUQueue; destination:PWGPUTexelCopyTextureInfo; data:pointer; dataSize:Tsize_t; dataLayout:PWGPUTexelCopyBufferLayout; 
            writeSize:PWGPUExtent3D);cdecl;external;
procedure wgpuQueueAddRef(queue:TWGPUQueue);cdecl;external;
procedure wgpuQueueRelease(queue:TWGPUQueue);cdecl;external;
{ Methods of RenderBundle }
procedure wgpuRenderBundleSetLabel(renderBundle:TWGPURenderBundle; _label:TWGPUStringView);cdecl;external;
procedure wgpuRenderBundleAddRef(renderBundle:TWGPURenderBundle);cdecl;external;
procedure wgpuRenderBundleRelease(renderBundle:TWGPURenderBundle);cdecl;external;
{ Methods of RenderBundleEncoder }
procedure wgpuRenderBundleEncoderDraw(renderBundleEncoder:TWGPURenderBundleEncoder; vertexCount:Tuint32_t; instanceCount:Tuint32_t; firstVertex:Tuint32_t; firstInstance:Tuint32_t);cdecl;external;
procedure wgpuRenderBundleEncoderDrawIndexed(renderBundleEncoder:TWGPURenderBundleEncoder; indexCount:Tuint32_t; instanceCount:Tuint32_t; firstIndex:Tuint32_t; baseVertex:Tint32_t; 
            firstInstance:Tuint32_t);cdecl;external;
procedure wgpuRenderBundleEncoderDrawIndexedIndirect(renderBundleEncoder:TWGPURenderBundleEncoder; indirectBuffer:TWGPUBuffer; indirectOffset:Tuint64_t);cdecl;external;
procedure wgpuRenderBundleEncoderDrawIndirect(renderBundleEncoder:TWGPURenderBundleEncoder; indirectBuffer:TWGPUBuffer; indirectOffset:Tuint64_t);cdecl;external;
(* Const before declarator ignored *)
function wgpuRenderBundleEncoderFinish(renderBundleEncoder:TWGPURenderBundleEncoder; descriptor:PWGPURenderBundleDescriptor):TWGPURenderBundle;cdecl;external;
procedure wgpuRenderBundleEncoderInsertDebugMarker(renderBundleEncoder:TWGPURenderBundleEncoder; markerLabel:TWGPUStringView);cdecl;external;
procedure wgpuRenderBundleEncoderPopDebugGroup(renderBundleEncoder:TWGPURenderBundleEncoder);cdecl;external;
procedure wgpuRenderBundleEncoderPushDebugGroup(renderBundleEncoder:TWGPURenderBundleEncoder; groupLabel:TWGPUStringView);cdecl;external;
(* Const before declarator ignored *)
procedure wgpuRenderBundleEncoderSetBindGroup(renderBundleEncoder:TWGPURenderBundleEncoder; groupIndex:Tuint32_t; group:TWGPUBindGroup; dynamicOffsetCount:Tsize_t; dynamicOffsets:Puint32_t);cdecl;external;
(* Const before declarator ignored *)
procedure wgpuRenderBundleEncoderSetImmediates(renderBundleEncoder:TWGPURenderBundleEncoder; offset:Tuint32_t; data:pointer; size:Tsize_t);cdecl;external;
procedure wgpuRenderBundleEncoderSetIndexBuffer(renderBundleEncoder:TWGPURenderBundleEncoder; buffer:TWGPUBuffer; format:TWGPUIndexFormat; offset:Tuint64_t; size:Tuint64_t);cdecl;external;
procedure wgpuRenderBundleEncoderSetLabel(renderBundleEncoder:TWGPURenderBundleEncoder; _label:TWGPUStringView);cdecl;external;
procedure wgpuRenderBundleEncoderSetPipeline(renderBundleEncoder:TWGPURenderBundleEncoder; pipeline:TWGPURenderPipeline);cdecl;external;
procedure wgpuRenderBundleEncoderSetVertexBuffer(renderBundleEncoder:TWGPURenderBundleEncoder; slot:Tuint32_t; buffer:TWGPUBuffer; offset:Tuint64_t; size:Tuint64_t);cdecl;external;
procedure wgpuRenderBundleEncoderAddRef(renderBundleEncoder:TWGPURenderBundleEncoder);cdecl;external;
procedure wgpuRenderBundleEncoderRelease(renderBundleEncoder:TWGPURenderBundleEncoder);cdecl;external;
{ Methods of RenderPassEncoder }
procedure wgpuRenderPassEncoderBeginOcclusionQuery(renderPassEncoder:TWGPURenderPassEncoder; queryIndex:Tuint32_t);cdecl;external;
procedure wgpuRenderPassEncoderDraw(renderPassEncoder:TWGPURenderPassEncoder; vertexCount:Tuint32_t; instanceCount:Tuint32_t; firstVertex:Tuint32_t; firstInstance:Tuint32_t);cdecl;external;
procedure wgpuRenderPassEncoderDrawIndexed(renderPassEncoder:TWGPURenderPassEncoder; indexCount:Tuint32_t; instanceCount:Tuint32_t; firstIndex:Tuint32_t; baseVertex:Tint32_t; 
            firstInstance:Tuint32_t);cdecl;external;
procedure wgpuRenderPassEncoderDrawIndexedIndirect(renderPassEncoder:TWGPURenderPassEncoder; indirectBuffer:TWGPUBuffer; indirectOffset:Tuint64_t);cdecl;external;
procedure wgpuRenderPassEncoderDrawIndirect(renderPassEncoder:TWGPURenderPassEncoder; indirectBuffer:TWGPUBuffer; indirectOffset:Tuint64_t);cdecl;external;
procedure wgpuRenderPassEncoderEnd(renderPassEncoder:TWGPURenderPassEncoder);cdecl;external;
procedure wgpuRenderPassEncoderEndOcclusionQuery(renderPassEncoder:TWGPURenderPassEncoder);cdecl;external;
(* Const before declarator ignored *)
procedure wgpuRenderPassEncoderExecuteBundles(renderPassEncoder:TWGPURenderPassEncoder; bundleCount:Tsize_t; bundles:PWGPURenderBundle);cdecl;external;
procedure wgpuRenderPassEncoderInsertDebugMarker(renderPassEncoder:TWGPURenderPassEncoder; markerLabel:TWGPUStringView);cdecl;external;
procedure wgpuRenderPassEncoderMultiDrawIndexedIndirect(renderPassEncoder:TWGPURenderPassEncoder; indirectBuffer:TWGPUBuffer; indirectOffset:Tuint64_t; maxDrawCount:Tuint32_t; drawCountBuffer:TWGPUBuffer; 
            drawCountBufferOffset:Tuint64_t);cdecl;external;
procedure wgpuRenderPassEncoderMultiDrawIndirect(renderPassEncoder:TWGPURenderPassEncoder; indirectBuffer:TWGPUBuffer; indirectOffset:Tuint64_t; maxDrawCount:Tuint32_t; drawCountBuffer:TWGPUBuffer; 
            drawCountBufferOffset:Tuint64_t);cdecl;external;
procedure wgpuRenderPassEncoderPixelLocalStorageBarrier(renderPassEncoder:TWGPURenderPassEncoder);cdecl;external;
procedure wgpuRenderPassEncoderPopDebugGroup(renderPassEncoder:TWGPURenderPassEncoder);cdecl;external;
procedure wgpuRenderPassEncoderPushDebugGroup(renderPassEncoder:TWGPURenderPassEncoder; groupLabel:TWGPUStringView);cdecl;external;
(* Const before declarator ignored *)
procedure wgpuRenderPassEncoderSetBindGroup(renderPassEncoder:TWGPURenderPassEncoder; groupIndex:Tuint32_t; group:TWGPUBindGroup; dynamicOffsetCount:Tsize_t; dynamicOffsets:Puint32_t);cdecl;external;
(* Const before declarator ignored *)
procedure wgpuRenderPassEncoderSetBlendConstant(renderPassEncoder:TWGPURenderPassEncoder; color:PWGPUColor);cdecl;external;
(* Const before declarator ignored *)
procedure wgpuRenderPassEncoderSetImmediates(renderPassEncoder:TWGPURenderPassEncoder; offset:Tuint32_t; data:pointer; size:Tsize_t);cdecl;external;
procedure wgpuRenderPassEncoderSetIndexBuffer(renderPassEncoder:TWGPURenderPassEncoder; buffer:TWGPUBuffer; format:TWGPUIndexFormat; offset:Tuint64_t; size:Tuint64_t);cdecl;external;
procedure wgpuRenderPassEncoderSetLabel(renderPassEncoder:TWGPURenderPassEncoder; _label:TWGPUStringView);cdecl;external;
procedure wgpuRenderPassEncoderSetPipeline(renderPassEncoder:TWGPURenderPassEncoder; pipeline:TWGPURenderPipeline);cdecl;external;
procedure wgpuRenderPassEncoderSetResourceTable(renderPassEncoder:TWGPURenderPassEncoder; table:TWGPUResourceTable);cdecl;external;
procedure wgpuRenderPassEncoderSetScissorRect(renderPassEncoder:TWGPURenderPassEncoder; x:Tuint32_t; y:Tuint32_t; width:Tuint32_t; height:Tuint32_t);cdecl;external;
procedure wgpuRenderPassEncoderSetStencilReference(renderPassEncoder:TWGPURenderPassEncoder; reference:Tuint32_t);cdecl;external;
procedure wgpuRenderPassEncoderSetVertexBuffer(renderPassEncoder:TWGPURenderPassEncoder; slot:Tuint32_t; buffer:TWGPUBuffer; offset:Tuint64_t; size:Tuint64_t);cdecl;external;
procedure wgpuRenderPassEncoderSetViewport(renderPassEncoder:TWGPURenderPassEncoder; x:single; y:single; width:single; height:single; 
            minDepth:single; maxDepth:single);cdecl;external;
procedure wgpuRenderPassEncoderWriteTimestamp(renderPassEncoder:TWGPURenderPassEncoder; querySet:TWGPUQuerySet; queryIndex:Tuint32_t);cdecl;external;
procedure wgpuRenderPassEncoderAddRef(renderPassEncoder:TWGPURenderPassEncoder);cdecl;external;
procedure wgpuRenderPassEncoderRelease(renderPassEncoder:TWGPURenderPassEncoder);cdecl;external;
{ Methods of RenderPipeline }
function wgpuRenderPipelineGetBindGroupLayout(renderPipeline:TWGPURenderPipeline; groupIndex:Tuint32_t):TWGPUBindGroupLayout;cdecl;external;
procedure wgpuRenderPipelineSetLabel(renderPipeline:TWGPURenderPipeline; _label:TWGPUStringView);cdecl;external;
procedure wgpuRenderPipelineAddRef(renderPipeline:TWGPURenderPipeline);cdecl;external;
procedure wgpuRenderPipelineRelease(renderPipeline:TWGPURenderPipeline);cdecl;external;
{ Methods of ResourceTable }
procedure wgpuResourceTableDestroy(resourceTable:TWGPUResourceTable);cdecl;external;
function wgpuResourceTableGetSize(resourceTable:TWGPUResourceTable):Tuint32_t;cdecl;external;
(* Const before declarator ignored *)
function wgpuResourceTableInsert(resourceTable:TWGPUResourceTable; resource:PWGPUBindingResource):Tuint32_t;cdecl;external;
function wgpuResourceTableRemove(resourceTable:TWGPUResourceTable; slot:Tuint32_t):TWGPUStatus;cdecl;external;
procedure wgpuResourceTableSetLabel(resourceTable:TWGPUResourceTable; _label:TWGPUStringView);cdecl;external;
(* Const before declarator ignored *)
procedure wgpuResourceTableSetResourceUsage(resourceTable:TWGPUResourceTable; resource:PWGPUUsageBindingResource; usage:TWGPUResourceTableUsage);cdecl;external;
(* Const before declarator ignored *)
function wgpuResourceTableUpdate(resourceTable:TWGPUResourceTable; slot:Tuint32_t; resource:PWGPUBindingResource):TWGPUStatus;cdecl;external;
procedure wgpuResourceTableAddRef(resourceTable:TWGPUResourceTable);cdecl;external;
procedure wgpuResourceTableRelease(resourceTable:TWGPUResourceTable);cdecl;external;
{ Methods of Sampler }
procedure wgpuSamplerSetLabel(sampler:TWGPUSampler; _label:TWGPUStringView);cdecl;external;
procedure wgpuSamplerAddRef(sampler:TWGPUSampler);cdecl;external;
procedure wgpuSamplerRelease(sampler:TWGPUSampler);cdecl;external;
{ Methods of ShaderModule }
function wgpuShaderModuleGetCompilationInfo(shaderModule:TWGPUShaderModule; callbackInfo:TWGPUCompilationInfoCallbackInfo):TWGPUFuture;cdecl;external;
procedure wgpuShaderModuleSetLabel(shaderModule:TWGPUShaderModule; _label:TWGPUStringView);cdecl;external;
procedure wgpuShaderModuleAddRef(shaderModule:TWGPUShaderModule);cdecl;external;
procedure wgpuShaderModuleRelease(shaderModule:TWGPUShaderModule);cdecl;external;
{ Methods of SharedBufferMemory }
(* Const before declarator ignored *)
function wgpuSharedBufferMemoryBeginAccess(sharedBufferMemory:TWGPUSharedBufferMemory; buffer:TWGPUBuffer; descriptor:PWGPUSharedBufferMemoryBeginAccessDescriptor):TWGPUStatus;cdecl;external;
(* Const before declarator ignored *)
function wgpuSharedBufferMemoryCreateBuffer(sharedBufferMemory:TWGPUSharedBufferMemory; descriptor:PWGPUBufferDescriptor):TWGPUBuffer;cdecl;external;
function wgpuSharedBufferMemoryEndAccess(sharedBufferMemory:TWGPUSharedBufferMemory; buffer:TWGPUBuffer; descriptor:PWGPUSharedBufferMemoryEndAccessState):TWGPUStatus;cdecl;external;
function wgpuSharedBufferMemoryGetProperties(sharedBufferMemory:TWGPUSharedBufferMemory; properties:PWGPUSharedBufferMemoryProperties):TWGPUStatus;cdecl;external;
function wgpuSharedBufferMemoryIsDeviceLost(sharedBufferMemory:TWGPUSharedBufferMemory):TWGPUBool;cdecl;external;
procedure wgpuSharedBufferMemorySetLabel(sharedBufferMemory:TWGPUSharedBufferMemory; _label:TWGPUStringView);cdecl;external;
procedure wgpuSharedBufferMemoryAddRef(sharedBufferMemory:TWGPUSharedBufferMemory);cdecl;external;
procedure wgpuSharedBufferMemoryRelease(sharedBufferMemory:TWGPUSharedBufferMemory);cdecl;external;
{ Methods of SharedBufferMemoryEndAccessState }
procedure wgpuSharedBufferMemoryEndAccessStateFreeMembers(sharedBufferMemoryEndAccessState:TWGPUSharedBufferMemoryEndAccessState);cdecl;external;
{ Methods of SharedFence }
procedure wgpuSharedFenceExportInfo(sharedFence:TWGPUSharedFence; info:PWGPUSharedFenceExportInfo);cdecl;external;
procedure wgpuSharedFenceSetLabel(sharedFence:TWGPUSharedFence; _label:TWGPUStringView);cdecl;external;
procedure wgpuSharedFenceAddRef(sharedFence:TWGPUSharedFence);cdecl;external;
procedure wgpuSharedFenceRelease(sharedFence:TWGPUSharedFence);cdecl;external;
{ Methods of SharedTextureMemory }
(* Const before declarator ignored *)
function wgpuSharedTextureMemoryBeginAccess(sharedTextureMemory:TWGPUSharedTextureMemory; texture:TWGPUTexture; descriptor:PWGPUSharedTextureMemoryBeginAccessDescriptor):TWGPUStatus;cdecl;external;
(* Const before declarator ignored *)
function wgpuSharedTextureMemoryCreateTexture(sharedTextureMemory:TWGPUSharedTextureMemory; descriptor:PWGPUTextureDescriptor):TWGPUTexture;cdecl;external;
function wgpuSharedTextureMemoryEndAccess(sharedTextureMemory:TWGPUSharedTextureMemory; texture:TWGPUTexture; descriptor:PWGPUSharedTextureMemoryEndAccessState):TWGPUStatus;cdecl;external;
function wgpuSharedTextureMemoryGetProperties(sharedTextureMemory:TWGPUSharedTextureMemory; properties:PWGPUSharedTextureMemoryProperties):TWGPUStatus;cdecl;external;
function wgpuSharedTextureMemoryIsDeviceLost(sharedTextureMemory:TWGPUSharedTextureMemory):TWGPUBool;cdecl;external;
procedure wgpuSharedTextureMemorySetLabel(sharedTextureMemory:TWGPUSharedTextureMemory; _label:TWGPUStringView);cdecl;external;
procedure wgpuSharedTextureMemoryAddRef(sharedTextureMemory:TWGPUSharedTextureMemory);cdecl;external;
procedure wgpuSharedTextureMemoryRelease(sharedTextureMemory:TWGPUSharedTextureMemory);cdecl;external;
{ Methods of SharedTextureMemoryEndAccessState }
procedure wgpuSharedTextureMemoryEndAccessStateFreeMembers(sharedTextureMemoryEndAccessState:TWGPUSharedTextureMemoryEndAccessState);cdecl;external;
{ Methods of SupportedFeatures }
procedure wgpuSupportedFeaturesFreeMembers(supportedFeatures:TWGPUSupportedFeatures);cdecl;external;
{ Methods of SupportedInstanceFeatures }
procedure wgpuSupportedInstanceFeaturesFreeMembers(supportedInstanceFeatures:TWGPUSupportedInstanceFeatures);cdecl;external;
{ Methods of SupportedWGSLLanguageFeatures }
procedure wgpuSupportedWGSLLanguageFeaturesFreeMembers(supportedWGSLLanguageFeatures:TWGPUSupportedWGSLLanguageFeatures);cdecl;external;
{ Methods of Surface }
(* Const before declarator ignored *)
procedure wgpuSurfaceConfigure(surface:TWGPUSurface; config:PWGPUSurfaceConfiguration);cdecl;external;
function wgpuSurfaceGetCapabilities(surface:TWGPUSurface; adapter:TWGPUAdapter; capabilities:PWGPUSurfaceCapabilities):TWGPUStatus;cdecl;external;
procedure wgpuSurfaceGetCurrentTexture(surface:TWGPUSurface; surfaceTexture:PWGPUSurfaceTexture);cdecl;external;
function wgpuSurfacePresent(surface:TWGPUSurface):TWGPUStatus;cdecl;external;
procedure wgpuSurfaceSetLabel(surface:TWGPUSurface; _label:TWGPUStringView);cdecl;external;
procedure wgpuSurfaceUnconfigure(surface:TWGPUSurface);cdecl;external;
procedure wgpuSurfaceAddRef(surface:TWGPUSurface);cdecl;external;
procedure wgpuSurfaceRelease(surface:TWGPUSurface);cdecl;external;
{ Methods of SurfaceCapabilities }
procedure wgpuSurfaceCapabilitiesFreeMembers(surfaceCapabilities:TWGPUSurfaceCapabilities);cdecl;external;
{ Methods of TexelBufferView }
procedure wgpuTexelBufferViewSetLabel(texelBufferView:TWGPUTexelBufferView; _label:TWGPUStringView);cdecl;external;
procedure wgpuTexelBufferViewAddRef(texelBufferView:TWGPUTexelBufferView);cdecl;external;
procedure wgpuTexelBufferViewRelease(texelBufferView:TWGPUTexelBufferView);cdecl;external;
{ Methods of Texture }
(* Const before declarator ignored *)
function wgpuTextureCreateErrorView(texture:TWGPUTexture; descriptor:PWGPUTextureViewDescriptor):TWGPUTextureView;cdecl;external;
(* Const before declarator ignored *)
function wgpuTextureCreateView(texture:TWGPUTexture; descriptor:PWGPUTextureViewDescriptor):TWGPUTextureView;cdecl;external;
procedure wgpuTextureDestroy(texture:TWGPUTexture);cdecl;external;
function wgpuTextureGetDepthOrArrayLayers(texture:TWGPUTexture):Tuint32_t;cdecl;external;
function wgpuTextureGetDimension(texture:TWGPUTexture):TWGPUTextureDimension;cdecl;external;
function wgpuTextureGetFormat(texture:TWGPUTexture):TWGPUTextureFormat;cdecl;external;
function wgpuTextureGetHeight(texture:TWGPUTexture):Tuint32_t;cdecl;external;
function wgpuTextureGetMipLevelCount(texture:TWGPUTexture):Tuint32_t;cdecl;external;
function wgpuTextureGetSampleCount(texture:TWGPUTexture):Tuint32_t;cdecl;external;
function wgpuTextureGetTextureBindingViewDimension(texture:TWGPUTexture):TWGPUTextureViewDimension;cdecl;external;
function wgpuTextureGetUsage(texture:TWGPUTexture):TWGPUTextureUsage;cdecl;external;
function wgpuTextureGetWidth(texture:TWGPUTexture):Tuint32_t;cdecl;external;
procedure wgpuTextureSetLabel(texture:TWGPUTexture; _label:TWGPUStringView);cdecl;external;
procedure wgpuTextureSetOwnershipForMemoryDump(texture:TWGPUTexture; ownerGuid:Tuint64_t);cdecl;external;
procedure wgpuTextureAddRef(texture:TWGPUTexture);cdecl;external;
procedure wgpuTextureRelease(texture:TWGPUTexture);cdecl;external;
{ Methods of TextureView }
procedure wgpuTextureViewSetLabel(textureView:TWGPUTextureView; _label:TWGPUStringView);cdecl;external;
procedure wgpuTextureViewAddRef(textureView:TWGPUTextureView);cdecl;external;
procedure wgpuTextureViewRelease(textureView:TWGPUTextureView);cdecl;external;
{$endif}
{ !defined(WGPU_SKIP_DECLARATIONS) }
{$endif}
{ WEBGPU_H_ }

implementation

{ was #define dname def_expr }
function WGPU_TRUE : longint; { return type might be wrong }
  begin
    WGPU_TRUE:=UINT32_C(1);
  end;

{ was #define dname def_expr }
function WGPU_FALSE : longint; { return type might be wrong }
  begin
    WGPU_FALSE:=UINT32_C(0);
  end;


end.
