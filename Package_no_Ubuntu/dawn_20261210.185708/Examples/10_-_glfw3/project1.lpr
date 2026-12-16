program Project1;

uses
  fp_glfw3,
  fp_webgpu,
  WebGPUUtils;

const
  shader_source =
    'struct Uniforms {' + #10 +
    '    scale: f32,' + #10 +
    '    angle: f32,' + #10 +
    '};' + #10 +
    '@group(0) @binding(0) var<uniform> u: Uniforms;' + #10 +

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
    '    let c = cos(u.angle);' + #10 +
    '    let s = sin(u.angle);' + #10 +
    '    let rotPos = vec2<f32>(' + #10 +
    '        in.pos.x * c - in.pos.y * s,' + #10 +
    '        in.pos.x * s + in.pos.y * c' + #10 +
    '    );' + #10 +
    '    out.pos = vec4<f32>(rotPos * u.scale, 0.0, 1.0);' + #10 +
    '    out.color = in.color;' + #10 +
    '    return out;' + #10 +
    '}' + #10 +

    '@fragment' + #10 +
    'fn fs_main(in: VertexOutput) -> @location(0) vec4<f32> {' + #10 +
    '    return vec4<f32>(in.color, 1.0);' + #10 +
    '}';

type
  TUniforms = record
    scale: single;
    angle: single;
    padding: array[0..1] of single;
  end;

  TApp = record
    gpu: TWGPUContext;

    // App-spezifische GPU-Ressourcen
    shader: TWGPUShaderModule;
    vertexBuffer: TWGPUBuffer;
    vertexBufferSize: uint64;
    uniformBuffer: TWGPUBuffer;
    bindGroupLayout: TWGPUBindGroupLayout;
    bindGroup: TWGPUBindGroup;
    layout: TWGPUPipelineLayout;
    pipeline: TWGPURenderPipeline;

    // Interaktions- und Animationsstatus
    zoom: single;
    currentAngle: single;
    lastTime: double;
  end;
  PApp = ^TApp;

procedure on_resize(window: PGLFWwindow; width, height: longint); cdecl;
var
  app: PApp;
begin
  app := PApp(glfwGetWindowUserPointer(window));
  if app <> nil then
    ResizeWGPUContext(@app^.gpu, width, height);
end;

procedure on_scroll(window: PGLFWwindow; xoffset, yoffset: double); cdecl;
var
  app: PApp;
begin
  app := PApp(glfwGetWindowUserPointer(window));
  if app <> nil then begin
    app^.zoom := app^.zoom + single(yoffset * 0.1);
    if app^.zoom < 0.1 then
      app^.zoom := 0.1;
  end;
end;

function InitApp(var app: TApp): boolean;
const
  vertices: array[0..14] of single = (
     0.00,  0.50, 1.0, 0.0, 0.0,
    -0.43, -0.25, 0.0, 1.0, 0.0,
     0.43, -0.25, 0.0, 0.0, 1.0
  );
var
  attributes: array[0..1] of TWGPUVertexAttribute;
  bufferLayout: TWGPUVertexBufferLayout;
  pipelineLayoutDesc: TWGPUPipelineLayoutDescriptor;
  colorTarget: TWGPUColorTargetState;
  fragState: TWGPUFragmentState;
  pipelineDesc: TWGPURenderPipelineDescriptor;
begin
  Result := False;
  FillChar(app, SizeOf(app), 0);
  app.zoom := 1.0;
  app.vertexBufferSize := SizeOf(vertices);

  // 1. BOILERPLATE
  if not InitWGPUContext(@app.gpu, 800, 600, 'WebGPU Demo') then
    Exit;

  glfwSetWindowUserPointer(app.gpu.window, @app);
  glfwSetFramebufferSizeCallback(app.gpu.window, @on_resize);
  glfwSetScrollCallback(app.gpu.window, @on_scroll);

  // 2. SHADER
  app.shader := CreateShaderFromWGSL(app.gpu.device, shader_source);
  if app.shader = nil then
    Exit;

  // 3. VERTEX-BUFFER & LAYOUT
  app.vertexBuffer := CreateVertexBuffer(app.gpu.device, app.gpu.queue, @vertices[0], app.vertexBufferSize);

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

  // 4. UBO & BIND GROUP
  app.uniformBuffer := CreateUniformBuffer(app.gpu.device, SizeOf(TUniforms));
  app.bindGroup := CreateUniformBindGroup(app.gpu.device, app.uniformBuffer, SizeOf(TUniforms), WGPUShaderStage_Vertex, app.bindGroupLayout);

  // 5. RENDER-PIPELINE
  FillChar(pipelineLayoutDesc, SizeOf(pipelineLayoutDesc), 0);
  pipelineLayoutDesc.bindGroupLayoutCount := 1;
  pipelineLayoutDesc.bindGroupLayouts := @app.bindGroupLayout;
  app.layout := wgpuDeviceCreatePipelineLayout(app.gpu.device, @pipelineLayoutDesc);

  FillChar(colorTarget, SizeOf(colorTarget), 0);
  colorTarget.format := app.gpu.config.format;
  colorTarget.writeMask := WGPUColorWriteMask_All;

  FillChar(fragState, SizeOf(fragState), 0);
  fragState.module := app.shader;
  fragState.entryPoint.data := 'fs_main';
  fragState.entryPoint.length := WGPU_STRLEN;
  fragState.targetCount := 1;
  fragState.targets := @colorTarget;

  FillChar(pipelineDesc, SizeOf(pipelineDesc), 0);
  pipelineDesc.layout := app.layout;
  pipelineDesc.vertex.module := app.shader;
  pipelineDesc.vertex.entryPoint.data := 'vs_main';
  pipelineDesc.vertex.entryPoint.length := WGPU_STRLEN;
  pipelineDesc.vertex.bufferCount := 1;
  pipelineDesc.vertex.buffers := @bufferLayout;
  pipelineDesc.fragment := @fragState;
  pipelineDesc.primitive.topology := WGPUPrimitiveTopology_TriangleList;
  pipelineDesc.multisample.count := 1;
  pipelineDesc.multisample.mask := $FFFFFFFF;
  app.pipeline := wgpuDeviceCreateRenderPipeline(app.gpu.device, @pipelineDesc);

  app.lastTime := glfwGetTime();
  Result := app.pipeline <> nil;
end;

procedure RenderFrame(var app: TApp);
var
  uniforms: TUniforms;
  frame: TWGPUFrame;
  currentTime, deltaTime, animatedScale: double;
begin
  currentTime := glfwGetTime();
  deltaTime := currentTime - app.lastTime;
  app.lastTime := currentTime;

  if glfwGetKey(app.gpu.window, GLFW_KEY_LEFT) = GLFW_PRESS then
    app.currentAngle := app.currentAngle + single(2.5 * deltaTime);
  if glfwGetKey(app.gpu.window, GLFW_KEY_RIGHT) = GLFW_PRESS then
    app.currentAngle := app.currentAngle - single(2.5 * deltaTime);

  FillChar(uniforms, SizeOf(uniforms), 0);
  animatedScale := 1.0 + (0.5 * Sin(currentTime * 3.0));
  uniforms.scale := single(animatedScale) * app.zoom;
  uniforms.angle := app.currentAngle;
  wgpuQueueWriteBuffer(app.gpu.queue, app.uniformBuffer, 0, @uniforms, SizeOf(TUniforms));

  if not BeginFrame(@app.gpu, @frame, 0.03, 0.00, 0.07, 1.00) then
    Exit;

  wgpuRenderPassEncoderSetPipeline(frame.pass, app.pipeline);
  wgpuRenderPassEncoderSetBindGroup(frame.pass, 0, app.bindGroup, 0, nil);
  wgpuRenderPassEncoderSetVertexBuffer(frame.pass, 0, app.vertexBuffer, 0, app.vertexBufferSize);
  wgpuRenderPassEncoderDraw(frame.pass, 3, 1, 0, 0);

  EndFrame(@app.gpu, @frame);
end;

procedure CleanupApp(var app: TApp);
begin
  wgpuBindGroupRelease(app.bindGroup);
  wgpuBindGroupLayoutRelease(app.bindGroupLayout);
  wgpuBufferRelease(app.uniformBuffer);
  wgpuBufferRelease(app.vertexBuffer);
  wgpuRenderPipelineRelease(app.pipeline);
  wgpuPipelineLayoutRelease(app.layout);
  wgpuShaderModuleRelease(app.shader);
  FreeWGPUContext(@app.gpu);
end;

procedure main;
var
  app: TApp;
begin
  if not InitApp(app) then begin
    WriteLn('Fehler bei der Initialisierung!');
    Halt(1);
  end;
  while glfwWindowShouldClose(app.gpu.window) = 0 do begin
    glfwPollEvents();
    RenderFrame(app);
  end;
  CleanupApp(app);
end;

begin
  main;
end.

