program Project1;

{$mode objfpc}{$H+}

uses
  sdl3,
  fp_webgpu,
  fp_sdl3webgpu;

const
  shader_source =
    'struct VertexInput {' + #10 +
    '    @location(0) pos: vec2<f32>,' + #10 +
    '    @location(1) color: vec3<f32>,' + #10 +
    '};' + #10 +
    'struct VertexOutput {' + #10 +
    '    @builtin(position) pos: vec4<f32>,' + #10 +
    '    @location(0) color: vec3<f32>,' + #10 +
    '};' + #10 +
    '@vertex' + #10 +
    'fn vs_main(in: VertexInput) -> VertexOutput {' + #10 +
    '    var out: VertexOutput;' + #10 +
    '    out.pos = vec4<f32>(in.pos, 0.0, 1.0);' + #10 +
    '    out.color = in.color;' + #10 +
    '    return out;' + #10 +
    '}' + #10 +
    '@fragment' + #10 +
    'fn fs_main(in: VertexOutput) -> @location(0) vec4<f32> {' + #10 +
    '    return vec4<f32>(in.color, 1.0);' + #10 +
    '}';

type
  TApp = record
    instance: TWGPUInstance;
    surface: TWGPUSurface;
    adapter: TWGPUAdapter;
    device: TWGPUDevice;
    config: TWGPUSurfaceConfiguration;
  end;
  PApp = ^TApp;

  procedure on_adapter(status: TWGPURequestAdapterStatus; adapter: TWGPUAdapter; msg: TWGPUStringView; u1: Pointer; u2: Pointer); cdecl;
  begin
    if status = WGPURequestAdapterStatus_Success then begin
      PApp(u1)^.adapter := adapter;
    end;
  end;

  procedure on_device(status: TWGPURequestDeviceStatus; device: TWGPUDevice; msg: TWGPUStringView; u1: Pointer; u2: Pointer); cdecl;
  begin
    if status = WGPURequestDeviceStatus_Success then begin
      PApp(u1)^.device := device;
    end;
  end;

  procedure main;
  const
    vertices: array[0..14] of single = (
      0.0, 0.5, 1.0, 0.0, 0.0,
      -0.5, -0.5, 0.0, 1.0, 0.0,
      0.5, -0.5, 0.0, 0.0, 1.0);
  var
    app: TApp;
    window: PSDL_Window;
    event: TSDL_Event;
    running: boolean;
    w, h: integer;
    adapterOpts: TWGPURequestAdapterOptions;
    adapterCbInfo: TWGPURequestAdapterCallbackInfo;
    info: TWGPUAdapterInfo;
    deviceCbInfo: TWGPURequestDeviceCallbackInfo;
    queue: TWGPUQueue;
    bufDesc: TWGPUBufferDescriptor;
    vertexBuffer: TWGPUBuffer;
    attributes: array[0..1] of TWGPUVertexAttribute;
    bufferLayout: TWGPUVertexBufferLayout;
    wgsl: TWGPUShaderSourceWGSL;
    shaderDesc: TWGPUShaderModuleDescriptor;
    shader: TWGPUShaderModule;
    caps: TWGPUSurfaceCapabilities;
    pipelineLayoutDesc: TWGPUPipelineLayoutDescriptor;
    layout: TWGPUPipelineLayout;
    colorTarget: TWGPUColorTargetState;
    fragState: TWGPUFragmentState;
    pipelineDesc: TWGPURenderPipelineDescriptor;
    pipeline: TWGPURenderPipeline;
    tex: TWGPUSurfaceTexture;
    view: TWGPUTextureView;
    encoder: TWGPUCommandEncoder;
    colorAttach: TWGPURenderPassColorAttachment;
    passDesc: TWGPURenderPassDescriptor;
    pass: TWGPURenderPassEncoder;
    cmd: TWGPUCommandBuffer;
    deviceName: string;
  begin
    SDL_SetHint('SDL_VIDEO_DRIVER', 'wayland,x11');

    if not SDL_Init(SDL_INIT_VIDEO) then begin
      Halt(1);
    end;

    FillChar(app, SizeOf(app), 0);
    app.instance := wgpuCreateInstance(nil);
    Assert(app.instance <> nil);

    window := SDL_CreateWindow('WebGPU pur in Free Pascal (SDL3) - Vertex Buffer', 800, 600, SDL_WINDOW_RESIZABLE);
    Assert(window <> nil);

    app.surface := SDL_GetWGPUSurface(app.instance, window);
    Assert(app.surface <> nil);

    FillChar(adapterOpts, SizeOf(adapterOpts), 0);
    adapterOpts.compatibleSurface := app.surface;

    FillChar(adapterCbInfo, SizeOf(adapterCbInfo), 0);
    adapterCbInfo.mode := WGPUCallbackMode_AllowSpontaneous;
    adapterCbInfo.callback := @on_adapter;
    adapterCbInfo.userdata1 := @app;

    wgpuInstanceRequestAdapter(app.instance, @adapterOpts, adapterCbInfo);
    while app.adapter = nil do begin
      wgpuInstanceProcessEvents(app.instance);
    end;

    FillChar(info, SizeOf(info), 0);
    wgpuAdapterGetInfo(app.adapter, @info);
    SetString(deviceName, info.device.data, info.device.length);
    WriteLn('GPU: ', deviceName, ' | Backend-ID: ', Ord(info.backendType), ' (Vulkan=', Ord(WGPUBackendType_Vulkan), ', OpenGL=', Ord(WGPUBackendType_OpenGL), ')');
    wgpuAdapterInfoFreeMembers(info);

    FillChar(deviceCbInfo, SizeOf(deviceCbInfo), 0);
    deviceCbInfo.mode := WGPUCallbackMode_AllowSpontaneous;
    deviceCbInfo.callback := @on_device;
    deviceCbInfo.userdata1 := @app;

    wgpuAdapterRequestDevice(app.adapter, nil, deviceCbInfo);
    while app.device = nil do begin
      wgpuInstanceProcessEvents(app.instance);
    end;

    queue := wgpuDeviceGetQueue(app.device);

    FillChar(bufDesc, SizeOf(bufDesc), 0);
    bufDesc.usage := WGPUBufferUsage_Vertex or WGPUBufferUsage_CopyDst;
    bufDesc.size := SizeOf(vertices);
    vertexBuffer := wgpuDeviceCreateBuffer(app.device, @bufDesc);
    Assert(vertexBuffer <> nil);
    wgpuQueueWriteBuffer(queue, vertexBuffer, 0, @vertices[0], SizeOf(vertices));

    FillChar(attributes, SizeOf(attributes), 0);
    attributes[0].format := WGPUVertexFormat_Float32x2;
    attributes[0].offset := 0;
    attributes[0].shaderLocation := 0;

    attributes[1].format := WGPUVertexFormat_Float32x3;
    attributes[1].offset := 2 * SizeOf(single);
    attributes[1].shaderLocation := 1;

    FillChar(bufferLayout, SizeOf(bufferLayout), 0);
    bufferLayout.arrayStride := 5 * SizeOf(single);
    bufferLayout.stepMode := WGPUVertexStepMode_Vertex;
    bufferLayout.attributeCount := 2;
    bufferLayout.attributes := @attributes[0];

    FillChar(wgsl, SizeOf(wgsl), 0);
    wgsl.chain.sType := WGPUSType_ShaderSourceWGSL;
    wgsl.code.data := PChar(shader_source);
    wgsl.code.length := WGPU_STRLEN;

    FillChar(shaderDesc, SizeOf(shaderDesc), 0);
    shaderDesc.nextInChain := @wgsl.chain;
    shader := wgpuDeviceCreateShaderModule(app.device, @shaderDesc);
    Assert(shader <> nil);

    FillChar(caps, SizeOf(caps), 0);
    wgpuSurfaceGetCapabilities(app.surface, app.adapter, @caps);

    FillChar(pipelineLayoutDesc, SizeOf(pipelineLayoutDesc), 0);
    layout := wgpuDeviceCreatePipelineLayout(app.device, @pipelineLayoutDesc);

    FillChar(colorTarget, SizeOf(colorTarget), 0);
    colorTarget.format := caps.formats[0];
    colorTarget.writeMask := WGPUColorWriteMask_All;

    FillChar(fragState, SizeOf(fragState), 0);
    fragState.module := shader;
    fragState.entryPoint.data := 'fs_main';
    fragState.entryPoint.length := WGPU_STRLEN;
    fragState.targetCount := 1;
    fragState.targets := @colorTarget;

    FillChar(pipelineDesc, SizeOf(pipelineDesc), 0);
    pipelineDesc.layout := layout;
    pipelineDesc.vertex.module := shader;
    pipelineDesc.vertex.entryPoint.data := 'vs_main';
    pipelineDesc.vertex.entryPoint.length := WGPU_STRLEN;
    pipelineDesc.vertex.bufferCount := 1;
    pipelineDesc.vertex.buffers := @bufferLayout;
    pipelineDesc.fragment := @fragState;
    pipelineDesc.primitive.topology := WGPUPrimitiveTopology_TriangleList;
    pipelineDesc.multisample.count := 1;
    pipelineDesc.multisample.mask := $FFFFFFFF;

    pipeline := wgpuDeviceCreateRenderPipeline(app.device, @pipelineDesc);
    Assert(pipeline <> nil);

    SDL_GetWindowSizeInPixels(window, @w, @h);
    FillChar(app.config, SizeOf(app.config), 0);
    app.config.device := app.device;
    app.config.usage := WGPUTextureUsage_RenderAttachment;
    app.config.format := caps.formats[0];
    app.config.presentMode := WGPUPresentMode_Fifo;
    app.config.alphaMode := caps.alphaModes[0];
    app.config.width := w;
    app.config.height := h;
    wgpuSurfaceConfigure(app.surface, @app.config);

    running := True;
    while running do begin
      while SDL_PollEvent(@event) do begin
        case event._type of
          SDL_EVENT_QUIT: begin
            running := False;
          end;
          SDL_EVENT_WINDOW_PIXEL_SIZE_CHANGED: begin
            if (event.window.data1 > 0) and (event.window.data2 > 0) then begin
              app.config.width := event.window.data1;
              app.config.height := event.window.data2;
              wgpuSurfaceConfigure(app.surface, @app.config);
            end;
          end;
        end;
      end;

      if not running then begin
        Break;
      end;

      FillChar(tex, SizeOf(tex), 0);
      wgpuSurfaceGetCurrentTexture(app.surface, @tex);
      if (tex.status <> WGPUSurfaceGetCurrentTextureStatus_SuccessOptimal) and
        (tex.status <> WGPUSurfaceGetCurrentTextureStatus_SuccessSuboptimal) then begin
        if tex.texture <> nil then begin
          wgpuTextureRelease(tex.texture);
        end;
        Continue;
      end;

      view := wgpuTextureCreateView(tex.texture, nil);
      encoder := wgpuDeviceCreateCommandEncoder(app.device, nil);

      FillChar(colorAttach, SizeOf(colorAttach), 0);
      colorAttach.view := view;
      colorAttach.loadOp := WGPULoadOp_Clear;
      colorAttach.storeOp := WGPUStoreOp_Store;
      colorAttach.depthSlice := WGPU_DEPTH_SLICE_UNDEFINED;
      colorAttach.clearValue.r := 0.05;
      colorAttach.clearValue.g := 0.00;
      colorAttach.clearValue.b := 0.10;
      colorAttach.clearValue.a := 1.00;

      FillChar(passDesc, SizeOf(passDesc), 0);
      passDesc.colorAttachmentCount := 1;
      passDesc.colorAttachments := @colorAttach;

      pass := wgpuCommandEncoderBeginRenderPass(encoder, @passDesc);

      wgpuRenderPassEncoderSetPipeline(pass, pipeline);
      wgpuRenderPassEncoderSetVertexBuffer(pass, 0, vertexBuffer, 0, SizeOf(vertices));
      wgpuRenderPassEncoderDraw(pass, 3, 1, 0, 0);
      wgpuRenderPassEncoderEnd(pass);
      wgpuRenderPassEncoderRelease(pass);

      cmd := wgpuCommandEncoderFinish(encoder, nil);
      wgpuQueueSubmit(queue, 1, @cmd);
      wgpuSurfacePresent(app.surface);

      wgpuCommandBufferRelease(cmd);
      wgpuCommandEncoderRelease(encoder);
      wgpuTextureViewRelease(view);
      wgpuTextureRelease(tex.texture);
    end;

    wgpuBufferRelease(vertexBuffer);
    wgpuRenderPipelineRelease(pipeline);
    wgpuPipelineLayoutRelease(layout);
    wgpuShaderModuleRelease(shader);
    wgpuSurfaceCapabilitiesFreeMembers(caps);
    wgpuQueueRelease(queue);
    wgpuDeviceRelease(app.device);
    wgpuAdapterRelease(app.adapter);
    wgpuSurfaceRelease(app.surface);
    SDL_DestroyWindow(window);
    wgpuInstanceRelease(app.instance);
    SDL_Quit();
  end;

begin
  main;
end.
end;
