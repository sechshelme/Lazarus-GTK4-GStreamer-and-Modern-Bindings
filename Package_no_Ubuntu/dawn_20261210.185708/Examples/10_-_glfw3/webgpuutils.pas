unit WebGPUUtils;

{$mode objfpc}{$H+}

interface

uses
  fp_glfw3,
  fp_glfw3native,
  fp_webgpu,
  fp_glfw3webgpu;

type
  TWGPUContext = record
    window: PGLFWwindow;
    instance: TWGPUInstance;
    surface: TWGPUSurface;
    adapter: TWGPUAdapter;
    device: TWGPUDevice;
    queue: TWGPUQueue;
    config: TWGPUSurfaceConfiguration;
    caps: TWGPUSurfaceCapabilities;
    depthTexture: TWGPUTexture;
    depthView: TWGPUTextureView;
    depthState: TWGPUDepthStencilState;
  end;
  PWGPUContext = ^TWGPUContext;

  TWGPUFrame = record
    tex: TWGPUSurfaceTexture;
    view: TWGPUTextureView;
    encoder: TWGPUCommandEncoder;
    pass: TWGPURenderPassEncoder;
  end;
  PWGPUFrame = ^TWGPUFrame;

// Kontext & Fenster-Verwaltung
function InitWGPUContext(ctx: PWGPUContext; width, height: integer; title: PChar): boolean;
procedure ResizeWGPUContext(ctx: PWGPUContext; width, height: integer);
procedure FreeWGPUContext(ctx: PWGPUContext);
procedure PrintAdapterInfo(adapter: TWGPUAdapter);

// Ressourcen-Erstellung (Einzeiler-Wrapper)
function CreateShaderFromWGSL(device: TWGPUDevice; code: PChar): TWGPUShaderModule;
function CreateVertexBuffer(device: TWGPUDevice; queue: TWGPUQueue; data: pointer; size: uint64): TWGPUBuffer;
function CreateIndexBuffer(device: TWGPUDevice; queue: TWGPUQueue; data: pointer; size: uint64): TWGPUBuffer;
function CreateUniformBuffer(device: TWGPUDevice; size: uint64): TWGPUBuffer;
function CreateUniformBindGroup(device: TWGPUDevice; buffer: TWGPUBuffer; size: uint64; stage: TWGPUShaderStage; out layout: TWGPUBindGroupLayout): TWGPUBindGroup;

// Render-Loop Helfer
function BeginFrame(ctx: PWGPUContext; frame: PWGPUFrame; r, g, b, a: double; useDepth: boolean = True): boolean;
procedure EndFrame(ctx: PWGPUContext; frame: PWGPUFrame);

implementation

procedure on_adapter(status: TWGPURequestAdapterStatus; adapter: TWGPUAdapter; message: TWGPUStringView; userdata1, userdata2: pointer); cdecl;
begin
  if status = WGPURequestAdapterStatus_Success then begin
    PWGPUContext(userdata1)^.adapter := adapter;
  end;
end;

procedure on_device(status: TWGPURequestDeviceStatus; device: TWGPUDevice; msg: TWGPUStringView; u1, u2: Pointer); cdecl;
begin
  if status = WGPURequestDeviceStatus_Success then begin
    PWGPUContext(u1)^.device := device;
  end;
end;

procedure on_device_error(device: PWGPUDevice; _type: TWGPUErrorType; message: TWGPUStringView; userdata1, userdata2: pointer); cdecl;
var
  errStr: string;
const
  ErrorCount: integer = 0;
begin
  SetString(errStr, message.data, message.length);
  WriteLn('WebGPU Device Error (', Ord(_type), '): ', errStr);
  Inc(ErrorCount);
  if ErrorCount >= 10 then begin
    Halt(1);
  end;
end;

function StringViewToStr(const sv: TWGPUStringView): string;
begin
  SetString(Result, sv.data, sv.length);
end;

procedure PrintAdapterInfo(adapter: TWGPUAdapter);
var
  info: TWGPUAdapterInfo;
begin
  FillChar(info, SizeOf(info), 0);
  wgpuAdapterGetInfo(adapter, @info);
  WriteLn('--- Adapter Info ---');
  WriteLn('Device:       ', StringViewToStr(info.device));
  WriteLn('Vendor:       ', StringViewToStr(info.vendor), ' (ID: 0x', info.vendorID, ')');
  WriteLn('Architecture: ', StringViewToStr(info.architecture));
  WriteLn('Description:  ', StringViewToStr(info.description));
  WriteLn('Backend-ID:   ', Ord(info.backendType));
  WriteLn('--------------------');
  wgpuAdapterInfoFreeMembers(info);
end;

procedure RecreateDepthTexture(ctx: PWGPUContext);
var
  texDesc: TWGPUTextureDescriptor;
begin
  if ctx^.depthView <> nil then begin
    wgpuTextureViewRelease(ctx^.depthView);
  end;
  if ctx^.depthTexture <> nil then begin
    wgpuTextureRelease(ctx^.depthTexture);
  end;

  FillChar(texDesc, SizeOf(texDesc), 0);
  texDesc.usage := WGPUTextureUsage_RenderAttachment;
  texDesc.dimension := WGPUTextureDimension_2D;
  texDesc.size.width := ctx^.config.width;
  texDesc.size.height := ctx^.config.height;
  texDesc.size.depthOrArrayLayers := 1;
  texDesc.format := WGPUTextureFormat_Depth24Plus;
  texDesc.mipLevelCount := 1;
  texDesc.sampleCount := 1;

  ctx^.depthTexture := wgpuDeviceCreateTexture(ctx^.device, @texDesc);
  ctx^.depthView := wgpuTextureCreateView(ctx^.depthTexture, nil);
end;

function InitWGPUContext(ctx: PWGPUContext; width, height: integer; title: PChar): boolean;
var
  adapterOpts: TWGPURequestAdapterOptions;
  adapterCbInfo: TWGPURequestAdapterCallbackInfo;
  deviceDesc: TWGPUDeviceDescriptor;
  deviceCbInfo: TWGPURequestDeviceCallbackInfo;
begin
  Result := False;
  FillChar(ctx^, SizeOf(TWGPUContext), 0);

  if glfwInit() = 0 then begin
    Exit;
  end;

  glfwWindowHint(GLFW_CLIENT_API, GLFW_NO_API);
  ctx^.window := glfwCreateWindow(width, height, title, nil, nil);
  if ctx^.window = nil then begin
    glfwTerminate();
    Exit;
  end;

  ctx^.instance := wgpuCreateInstance(nil);
  ctx^.surface := glfwCreateWindowWGPUSurface(ctx^.instance, ctx^.window);

  FillChar(adapterOpts, SizeOf(adapterOpts), 0);
  adapterOpts.compatibleSurface := ctx^.surface;

  FillChar(adapterCbInfo, SizeOf(adapterCbInfo), 0);
  adapterCbInfo.mode := WGPUCallbackMode_AllowSpontaneous;
  adapterCbInfo.callback := @on_adapter;
  adapterCbInfo.userdata1 := ctx;
  wgpuInstanceRequestAdapter(ctx^.instance, @adapterOpts, adapterCbInfo);
  while ctx^.adapter = nil do begin
    wgpuInstanceProcessEvents(ctx^.instance);
  end;

  PrintAdapterInfo(ctx^.adapter);

  FillChar(deviceDesc, SizeOf(deviceDesc), 0);
  deviceDesc.uncapturedErrorCallbackInfo.callback := @on_device_error;

  FillChar(deviceCbInfo, SizeOf(deviceCbInfo), 0);
  deviceCbInfo.mode := WGPUCallbackMode_AllowSpontaneous;
  deviceCbInfo.callback := @on_device;
  deviceCbInfo.userdata1 := ctx;
  wgpuAdapterRequestDevice(ctx^.adapter, @deviceDesc, deviceCbInfo);
  while ctx^.device = nil do begin
    wgpuInstanceProcessEvents(ctx^.instance);
  end;

  ctx^.queue := wgpuDeviceGetQueue(ctx^.device);

  FillChar(ctx^.caps, SizeOf(ctx^.caps), 0);
  wgpuSurfaceGetCapabilities(ctx^.surface, ctx^.adapter, @ctx^.caps);

  FillChar(ctx^.config, SizeOf(ctx^.config), 0);
  ctx^.config.device := ctx^.device;
  ctx^.config.usage := WGPUTextureUsage_RenderAttachment;
  ctx^.config.format := ctx^.caps.formats[0];
  ctx^.config.presentMode := WGPUPresentMode_Fifo;
  ctx^.config.alphaMode := ctx^.caps.alphaModes[0];
  ctx^.config.width := width;
  ctx^.config.height := height;
  wgpuSurfaceConfigure(ctx^.surface, @ctx^.config);

  RecreateDepthTexture(ctx);

  FillChar(ctx^.depthState, SizeOf(ctx^.depthState), 0);
  ctx^.depthState.format := WGPUTextureFormat_Depth24Plus;
  ctx^.depthState.depthWriteEnabled := WGPUOptionalBool_True;
  ctx^.depthState.depthCompare := WGPUCompareFunction_Less;

  Result := True;
end;

procedure ResizeWGPUContext(ctx: PWGPUContext; width, height: integer);
begin
  if (width = 0) or (height = 0) then begin
    Exit;
  end;
  ctx^.config.width := width;
  ctx^.config.height := height;
  wgpuSurfaceConfigure(ctx^.surface, @ctx^.config);
  RecreateDepthTexture(ctx);
end;

procedure FreeWGPUContext(ctx: PWGPUContext);
begin
  if ctx^.depthView <> nil then begin
    wgpuTextureViewRelease(ctx^.depthView);
  end;
  if ctx^.depthTexture <> nil then begin
    wgpuTextureRelease(ctx^.depthTexture);
  end;
  wgpuSurfaceCapabilitiesFreeMembers(ctx^.caps);
  wgpuQueueRelease(ctx^.queue);
  wgpuDeviceRelease(ctx^.device);
  wgpuAdapterRelease(ctx^.adapter);
  wgpuSurfaceRelease(ctx^.surface);
  glfwDestroyWindow(ctx^.window);
  wgpuInstanceRelease(ctx^.instance);
  glfwTerminate();
end;

function CreateShaderFromWGSL(device: TWGPUDevice; code: PChar): TWGPUShaderModule;
var
  wgsl: TWGPUShaderSourceWGSL;
  shaderDesc: TWGPUShaderModuleDescriptor;
begin
  FillChar(wgsl, SizeOf(wgsl), 0);
  wgsl.chain.sType := WGPUSType_ShaderSourceWGSL;
  wgsl.code.data := PChar(code);
  wgsl.code.length := WGPU_STRLEN;

  FillChar(shaderDesc, SizeOf(shaderDesc), 0);
  shaderDesc.nextInChain := @wgsl.chain;
  Result := wgpuDeviceCreateShaderModule(device, @shaderDesc);
end;

function CreateVertexBuffer(device: TWGPUDevice; queue: TWGPUQueue; data: pointer; size: uint64): TWGPUBuffer;
var
  bufDesc: TWGPUBufferDescriptor;
begin
  FillChar(bufDesc, SizeOf(bufDesc), 0);
  bufDesc.usage := WGPUBufferUsage_Vertex or WGPUBufferUsage_CopyDst;
  bufDesc.size := size;
  Result := wgpuDeviceCreateBuffer(device, @bufDesc);
  if (Result <> nil) and (data <> nil) then begin
    wgpuQueueWriteBuffer(queue, Result, 0, data, size);
  end;
end;

function CreateIndexBuffer(device: TWGPUDevice; queue: TWGPUQueue; data: pointer; size: uint64): TWGPUBuffer;
var
  bufDesc: TWGPUBufferDescriptor;
begin
  FillChar(bufDesc, SizeOf(bufDesc), 0);
  bufDesc.usage := WGPUBufferUsage_Index or WGPUBufferUsage_CopyDst;
  bufDesc.size := size;
  Result := wgpuDeviceCreateBuffer(device, @bufDesc);
  if (Result <> nil) and (data <> nil) then begin
    wgpuQueueWriteBuffer(queue, Result, 0, data, size);
  end;
end;

function CreateUniformBuffer(device: TWGPUDevice; size: uint64): TWGPUBuffer;
var
  bufDesc: TWGPUBufferDescriptor;
begin
  FillChar(bufDesc, SizeOf(bufDesc), 0);
  bufDesc.usage := WGPUBufferUsage_Uniform or WGPUBufferUsage_CopyDst;
  bufDesc.size := size;
  Result := wgpuDeviceCreateBuffer(device, @bufDesc);
end;

function CreateUniformBindGroup(device: TWGPUDevice; buffer: TWGPUBuffer; size: uint64; stage: TWGPUShaderStage; out layout: TWGPUBindGroupLayout): TWGPUBindGroup;
var
  bglEntry: TWGPUBindGroupLayoutEntry;
  bglDesc: TWGPUBindGroupLayoutDescriptor;
  bgEntry: TWGPUBindGroupEntry;
  bgDesc: TWGPUBindGroupDescriptor;
begin
  FillChar(bglEntry, SizeOf(bglEntry), 0);
  bglEntry.binding := 0;
  bglEntry.visibility := stage;
  bglEntry.buffer._type := WGPUBufferBindingType_Uniform;
  bglEntry.buffer.minBindingSize := size;

  FillChar(bglDesc, SizeOf(bglDesc), 0);
  bglDesc.entryCount := 1;
  bglDesc.entries := @bglEntry;
  layout := wgpuDeviceCreateBindGroupLayout(device, @bglDesc);

  FillChar(bgEntry, SizeOf(bgEntry), 0);
  bgEntry.binding := 0;
  bgEntry.buffer := buffer;
  bgEntry.offset := 0;
  bgEntry.size := size;

  FillChar(bgDesc, SizeOf(bgDesc), 0);
  bgDesc.layout := layout;
  bgDesc.entryCount := 1;
  bgDesc.entries := @bgEntry;
  Result := wgpuDeviceCreateBindGroup(device, @bgDesc);
end;

function BeginFrame(ctx: PWGPUContext; frame: PWGPUFrame; r, g, b, a: double; useDepth: boolean = True): boolean;
var
  colorAttach: TWGPURenderPassColorAttachment;
  depthAttach: TWGPURenderPassDepthStencilAttachment;
  passDesc: TWGPURenderPassDescriptor;
begin
  Result := False;
  FillChar(frame^, SizeOf(TWGPUFrame), 0);

  wgpuSurfaceGetCurrentTexture(ctx^.surface, @frame^.tex);
  if (frame^.tex.status <> WGPUSurfaceGetCurrentTextureStatus_SuccessOptimal) and
    (frame^.tex.status <> WGPUSurfaceGetCurrentTextureStatus_SuccessSuboptimal) then begin
    if frame^.tex.texture <> nil then begin
      wgpuTextureRelease(frame^.tex.texture);
    end;
    Exit;
  end;

  frame^.view := wgpuTextureCreateView(frame^.tex.texture, nil);
  frame^.encoder := wgpuDeviceCreateCommandEncoder(ctx^.device, nil);

  FillChar(colorAttach, SizeOf(colorAttach), 0);
  colorAttach.view := frame^.view;
  colorAttach.loadOp := WGPULoadOp_Clear;
  colorAttach.storeOp := WGPUStoreOp_Store;
  colorAttach.depthSlice := WGPU_DEPTH_SLICE_UNDEFINED;
  colorAttach.clearValue.r := r;
  colorAttach.clearValue.g := g;
  colorAttach.clearValue.b := b;
  colorAttach.clearValue.a := a;

  FillChar(passDesc, SizeOf(passDesc), 0);
  passDesc.colorAttachmentCount := 1;
  passDesc.colorAttachments := @colorAttach;

  if useDepth then begin
    FillChar(depthAttach, SizeOf(depthAttach), 0);
    depthAttach.view := ctx^.depthView;
    depthAttach.depthLoadOp := WGPULoadOp_Clear;
    depthAttach.depthStoreOp := WGPUStoreOp_Store;
    depthAttach.depthClearValue := 1.0;
    passDesc.depthStencilAttachment := @depthAttach;
  end;

  frame^.pass := wgpuCommandEncoderBeginRenderPass(frame^.encoder, @passDesc);
  Result := True;
end;

procedure EndFrame(ctx: PWGPUContext; frame: PWGPUFrame);
var
  cmd: TWGPUCommandBuffer;
begin
  wgpuRenderPassEncoderEnd(frame^.pass);
  wgpuRenderPassEncoderRelease(frame^.pass);

  cmd := wgpuCommandEncoderFinish(frame^.encoder, nil);
  wgpuQueueSubmit(ctx^.queue, 1, @cmd);
  wgpuSurfacePresent(ctx^.surface);

  wgpuCommandBufferRelease(cmd);
  wgpuCommandEncoderRelease(frame^.encoder);
  wgpuTextureViewRelease(frame^.view);
  wgpuTextureRelease(frame^.tex.texture);
end;

end.
