program Project1;

{$mode objfpc}{$H+}

(*

// https://github.com/eliemichel/sdl3webgpu

// sudo apt install libwebgpu-dawn-dev libglfw3-dev

// https://dawn.googlesource.com/dawn.git/+/0da52f2/README.md

/*

git clone https://github.com/google/dawn
cd dawn
python3 tools/fetch_dawn_dependencies.py
mkdir build
cd build
cmake .. -DCMAKE_BUILD_TYPE=Release -DDAWN_ENABLE_INSTALL=ON -DBUILD_SHARED_LIBS=OFF -DDAWN_BUILD_MONOLITHIC_LIBRARY=SHARED -DDAWN_ENABLE_ASSERTS=OFF -DCMAKE_CXX_FLAGS_RELEASE="-O3 -DNDEBUG" -DCMAKE_C_FLAGS_RELEASE="-O3 -DNDEBUG"

make -j20
sudo make install
sudo ldconfig

Windows:
https://github.com/mmozeiko/build-dawn/releases


https://github.com/eliemichel/glfw3webgpu
https://github.com/eliemichel/sdl3webgpu



*/

*)

uses
  {$IFDEF WINDOWS}
  windows,
  {$ENDIF}
  fp_glfw3,
  fp_glfw3native,
  fp_webgpu,
  fp_glfw3webgpu;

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

  procedure on_adapter(status: TWGPURequestAdapterStatus; adapter: TWGPUAdapter; message: TWGPUStringView; userdata1: pointer; userdata2: pointer); cdecl;
  begin
    if status = WGPURequestAdapterStatus_Success then begin
      PApp(userdata1)^.adapter := adapter;
    end;
  end;

  procedure on_device(status: TWGPURequestDeviceStatus; device: TWGPUDevice; msg: TWGPUStringView; u1: Pointer; u2: Pointer); cdecl;
  begin
    if status = WGPURequestDeviceStatus_Success then begin
      PApp(u1)^.device := device;
    end;
  end;

  procedure on_resize(window: PGLFWwindow; width: longint; height: longint); cdecl;
  var
    app: PApp;
  begin
    if (width = 0) or (height = 0) then begin
      Exit;
    end;
    app := PApp(glfwGetWindowUserPointer(window));
    app^.config.width := width;
    app^.config.height := height;
    wgpuSurfaceConfigure(app^.surface, @app^.config);
  end;

  procedure on_device_error(device: PWGPUDevice; _type: TWGPUErrorType; message: TWGPUStringView; userdata1: pointer; userdata2: pointer); cdecl;
  var
    errStr: string;
  begin
    SetString(errStr, message.data, message.length);
    WriteLn('WebGPU Device Error (', Ord(_type), '): ', errStr);
    halt;
  end;

  procedure main;
  const
    vertices: array[0..14] of single = (
      0.0, 0.5, 1.0, 0.0, 0.0,
      -0.5, -0.5, 0.0, 1.0, 0.0,
      0.5, -0.5, 0.0, 0.0, 1.0);
  var
    app: TApp;
    window: PGLFWwindow;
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
    deviceDesc: TWGPUDeviceDescriptor;
  begin
    if glfwInit() = 0 then begin
      Halt(1);
    end;

    FillChar(app, SizeOf(app), 0);
    app.instance := wgpuCreateInstance(nil);
    Assert(app.instance <> nil);

    glfwWindowHint(GLFW_CLIENT_API, GLFW_NO_API);
    window := glfwCreateWindow(800, 600, 'WebGPU pur in Free Pascal - Vertex Buffer', nil, nil);
    Assert(window <> nil);

    glfwSetWindowUserPointer(window, @app);
    glfwSetFramebufferSizeCallback(window, @on_resize);

    app.surface := glfwCreateWindowWGPUSurface(app.instance, window);
    if app.surface = nil then begin
      Exit;
    end;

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

    FillChar(deviceDesc, SizeOf(deviceDesc), 0);
    deviceDesc.uncapturedErrorCallbackInfo.callback := @on_device_error;

    FillChar(deviceCbInfo, SizeOf(deviceCbInfo), 0);
    deviceCbInfo.mode := WGPUCallbackMode_AllowSpontaneous;
    deviceCbInfo.callback := @on_device;
    deviceCbInfo.userdata1 := @app;

    wgpuAdapterRequestDevice(app.adapter, @deviceDesc, deviceCbInfo);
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

    if shader = nil then begin
      Exit;
    end;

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

    FillChar(app.config, SizeOf(app.config), 0);
    app.config.device := app.device;
    app.config.usage := WGPUTextureUsage_RenderAttachment;
    app.config.format := caps.formats[0];
    app.config.presentMode := WGPUPresentMode_Fifo;
    app.config.alphaMode := caps.alphaModes[0];
    app.config.width := 800;
    app.config.height := 600;
    wgpuSurfaceConfigure(app.surface, @app.config);

    while glfwWindowShouldClose(window) = 0 do begin
      glfwPollEvents();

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
    glfwDestroyWindow(window);
    wgpuInstanceRelease(app.instance);
    glfwTerminate();
  end;

begin
  main;
end.
