program Project1;

uses
  fp_glfw3,
  fp_webgpu,
  fp_cglm,
  WebGPUUtils;

const
  shader_source =
    'struct Uniforms {' + #10 +
    '    model: mat4x4<f32>,' + #10 +
    '    view: mat4x4<f32>,' + #10 +
    '    projection: mat4x4<f32>,' + #10 +
    '};' + #10 +
    '@group(0) @binding(0) var<uniform> u: Uniforms;' + #10 +

    'struct VertexInput {' + #10 +
    '    @location(0) aPos: vec3<f32>,' + #10 +
    '    @location(1) aNormal: vec3<f32>,' + #10 +
    '    @location(2) aColor: vec3<f32>,' + #10 +
    '};' + #10 +

    'struct VertexOutput {' + #10 +
    '    @builtin(position) pos: vec4<f32>,' + #10 +
    '    @location(0) FragPos: vec3<f32>,' + #10 +
    '    @location(1) Normal: vec3<f32>,' + #10 +
    '    @location(2) MatDiffuse: vec3<f32>,' + #10 +
    '};' + #10 +

    '@vertex' + #10 +
    'fn vs_main(in: VertexInput) -> VertexOutput {' + #10 +
    '    var out: VertexOutput;' + #10 +
    '    let worldPos = u.model * vec4<f32>(in.aPos, 1.0);' + #10 +
    '    let viewPos = u.view * worldPos;' + #10 +
    '    out.FragPos = viewPos.xyz;' + #10 +
    '    out.Normal = (u.view * u.model * vec4<f32>(in.aNormal, 0.0)).xyz;' + #10 +
    '    out.MatDiffuse = in.aColor;' + #10 +
    '    out.pos = u.projection * viewPos;' + #10 +
    '    return out;' + #10 +
    '}' + #10 +

    '@fragment' + #10 +
    'fn fs_main(in: VertexOutput) -> @location(0) vec4<f32> {' + #10 +
    '    let lightDir = vec3<f32>(1.0, 1.0, 1.0);' + #10 +
    '    let lightDiffuse = vec3<f32>(1.0, 1.0, 1.0);' + #10 +
    '    let lightSpecular = vec3<f32>(1.0, 1.0, 1.0);' + #10 +
    '    let matSpecular = vec3<f32>(1.0, 1.0, 1.0);' + #10 +
    '    let matEmission = vec3<f32>(0.05, 0.0, 0.0);' + #10 +
    '    let matShininess = 110.0;' + #10 +

    '    let norm = normalize(in.Normal);' + #10 +
    '    let lDir = normalize(lightDir);' + #10 +
    '    let viewDir = normalize(-in.FragPos);' + #10 +

    '    let diff = max(dot(norm, lDir), 0.0);' + #10 +
    '    let ambient = 0.2 * in.MatDiffuse;' + #10 +
    '    let diffuse = diff * lightDiffuse * in.MatDiffuse;' + #10 +

    '    let reflectDir = reflect(-lDir, norm);' + #10 +
    '    let spec = pow(max(dot(viewDir, reflectDir), 0.0), matShininess);' + #10 +
    '    let specular = spec * lightSpecular * matSpecular;' + #10 +

    '    let result = matEmission + ambient + diffuse + specular;' + #10 +
    '    return vec4<f32>(result, 1.0);' + #10 +
    '}';

type
  {$CODEALIGN RECORDMIN=16}
  {$CODEALIGN LOCALMIN=16}
  TUniforms = record
    model: Tmat4;
    view: Tmat4;
    projection: Tmat4;
  end;

  TApp = record
    gpu: TWGPUContext;
    shader: TWGPUShaderModule;
    vertexBuffer: TWGPUBuffer;
    vertexBufferSize: uint64;
    indexBuffer: TWGPUBuffer;
    indexBufferSize: uint64;
    uniformBuffer: TWGPUBuffer;
    bindGroupLayout: TWGPUBindGroupLayout;
    bindGroup: TWGPUBindGroup;
    layout: TWGPUPipelineLayout;
    pipeline: TWGPURenderPipeline;

    zoom: single;
    rotX, rotY: single;
    lastTime: double;
  end;
  PApp = ^TApp;

  procedure on_resize(window: PGLFWwindow; width, height: longint); cdecl;
  var
    app: PApp;
  begin
    app := PApp(glfwGetWindowUserPointer(window));
    if app <> nil then begin
      ResizeWGPUContext(@app^.gpu, width, height);
    end;
  end;

  procedure on_scroll(window: PGLFWwindow; xoffset, yoffset: double); cdecl;
  var
    app: PApp;
  begin
    app := PApp(glfwGetWindowUserPointer(window));
    if app <> nil then begin
      app^.zoom := app^.zoom - single(yoffset * 0.3);
      if app^.zoom < 2.6 then begin
        app^.zoom := 2.6;
      end;
      if app^.zoom > 15.0 then begin
        app^.zoom := 15.0;
      end;
    end;
  end;

  function InitApp(var app: TApp): boolean;
  const
    // 6 Seiten x 4 Vertices: Pos(3), Normal(3), Farbe(3)
    vertices: array[0..215] of single = (
      // Vorne (Rot)
      -0.5, -0.5, 0.5, 0.0, 0.0, 1.0, 1.0, 0.2, 0.2,
      0.5, -0.5, 0.5, 0.0, 0.0, 1.0, 1.0, 0.2, 0.2,
      0.5, 0.5, 0.5, 0.0, 0.0, 1.0, 1.0, 0.2, 0.2,
      -0.5, 0.5, 0.5, 0.0, 0.0, 1.0, 1.0, 0.2, 0.2,

      // Rechts (Grün)
      0.5, -0.5, 0.5, 1.0, 0.0, 0.0, 0.2, 0.9, 0.3,
      0.5, -0.5, -0.5, 1.0, 0.0, 0.0, 0.2, 0.9, 0.3,
      0.5, 0.5, -0.5, 1.0, 0.0, 0.0, 0.2, 0.9, 0.3,
      0.5, 0.5, 0.5, 1.0, 0.0, 0.0, 0.2, 0.9, 0.3,

      // Hinten (Blau)
      0.5, -0.5, -0.5, 0.0, 0.0, -1.0, 0.2, 0.5, 1.0,
      -0.5, -0.5, -0.5, 0.0, 0.0, -1.0, 0.2, 0.5, 1.0,
      -0.5, 0.5, -0.5, 0.0, 0.0, -1.0, 0.2, 0.5, 1.0,
      0.5, 0.5, -0.5, 0.0, 0.0, -1.0, 0.2, 0.5, 1.0,

      // Links (Gelb)
      -0.5, -0.5, -0.5, -1.0, 0.0, 0.0, 1.0, 0.85, 0.1,
      -0.5, -0.5, 0.5, -1.0, 0.0, 0.0, 1.0, 0.85, 0.1,
      -0.5, 0.5, 0.5, -1.0, 0.0, 0.0, 1.0, 0.85, 0.1,
      -0.5, 0.5, -0.5, -1.0, 0.0, 0.0, 1.0, 0.85, 0.1,

      // Oben (Cyan)
      -0.5, 0.5, 0.5, 0.0, 1.0, 0.0, 0.1, 0.9, 0.9,
      0.5, 0.5, 0.5, 0.0, 1.0, 0.0, 0.1, 0.9, 0.9,
      0.5, 0.5, -0.5, 0.0, 1.0, 0.0, 0.1, 0.9, 0.9,
      -0.5, 0.5, -0.5, 0.0, 1.0, 0.0, 0.1, 0.9, 0.9,

      // Unten (Magenta)
      -0.5, -0.5, -0.5, 0.0, -1.0, 0.0, 0.9, 0.2, 0.9,
      0.5, -0.5, -0.5, 0.0, -1.0, 0.0, 0.9, 0.2, 0.9,
      0.5, -0.5, 0.5, 0.0, -1.0, 0.0, 0.9, 0.2, 0.9,
      -0.5, -0.5, 0.5, 0.0, -1.0, 0.0, 0.9, 0.2, 0.9
      );
    indices: array[0..35] of uint16 = (
      0, 1, 2, 2, 3, 0,
      4, 5, 6, 6, 7, 4,
      8, 9, 10, 10, 11, 8,
      12, 13, 14, 14, 15, 12,
      16, 17, 18, 18, 19, 16,
      20, 21, 22, 22, 23, 20
      );
  var
    attributes: array[0..2] of TWGPUVertexAttribute;
    bufferLayout: TWGPUVertexBufferLayout;
    pipelineLayoutDesc: TWGPUPipelineLayoutDescriptor;
    colorTarget: TWGPUColorTargetState;
    fragState: TWGPUFragmentState;
    pipelineDesc: TWGPURenderPipelineDescriptor;
  begin
    Result := False;
    FillChar(app, SizeOf(app), 0);
    app.zoom := 3.0;
    app.vertexBufferSize := SizeOf(vertices);
    app.indexBufferSize := SizeOf(indices);

    if not InitWGPUContext(@app.gpu, 800, 600, 'WebGPU + cglm Phong-Beleuchtung') then begin
      Exit;
    end;

    glfwSetWindowUserPointer(app.gpu.window, @app);
    glfwSetFramebufferSizeCallback(app.gpu.window, @on_resize);
    glfwSetScrollCallback(app.gpu.window, @on_scroll);

    app.shader := CreateShaderFromWGSL(app.gpu.device, shader_source);
    if app.shader = nil then begin
      Exit;
    end;

    app.vertexBuffer := CreateVertexBuffer(app.gpu.device, app.gpu.queue, @vertices[0], app.vertexBufferSize);
    app.indexBuffer := CreateIndexBuffer(app.gpu.device, app.gpu.queue, @indices[0], app.indexBufferSize);

    FillChar(attributes, SizeOf(attributes), 0);
    attributes[0].format := WGPUVertexFormat_Float32x3;
    attributes[0].offset := 0;
    attributes[0].shaderLocation := 0;

    attributes[1].format := WGPUVertexFormat_Float32x3;
    attributes[1].offset := 3 * SizeOf(single);
    attributes[1].shaderLocation := 1;

    attributes[2].format := WGPUVertexFormat_Float32x3;
    attributes[2].offset := 6 * SizeOf(single);
    attributes[2].shaderLocation := 2;

    FillChar(bufferLayout, SizeOf(bufferLayout), 0);
    bufferLayout.arrayStride := 9 * SizeOf(single);
    bufferLayout.stepMode := WGPUVertexStepMode_Vertex;
    bufferLayout.attributeCount := 3;
    bufferLayout.attributes := @attributes;

    app.uniformBuffer := CreateUniformBuffer(app.gpu.device, SizeOf(TUniforms));
    app.bindGroup := CreateUniformBindGroup(app.gpu.device, app.uniformBuffer, SizeOf(TUniforms), WGPUShaderStage_Vertex, app.bindGroupLayout);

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
    pipelineDesc.primitive.cullMode := WGPUCullMode_Back;
    pipelineDesc.primitive.frontFace := WGPUFrontFace_CCW;
    pipelineDesc.multisample.count := 1;
    pipelineDesc.multisample.mask := $FFFFFFFF;
    pipelineDesc.depthStencil := @app.gpu.depthState;
    app.pipeline := wgpuDeviceCreateRenderPipeline(app.gpu.device, @pipelineDesc);

    app.lastTime := glfwGetTime();
    Result := app.pipeline <> nil;
  end;

  procedure RenderFrame(var app: TApp);
  var
    uniforms: TUniforms;
    frame: TWGPUFrame;
    currentTime, deltaTime: double;
    w, h: single;
  begin
    currentTime := glfwGetTime();
    deltaTime := currentTime - app.lastTime;
    app.lastTime := currentTime;

    app.rotY := app.rotY + single(0.8 * deltaTime);
    app.rotX := app.rotX + single(0.4 * deltaTime);

    if glfwGetKey(app.gpu.window, GLFW_KEY_LEFT) = GLFW_PRESS then begin
      app.rotY := app.rotY - single(2.5 * deltaTime);
    end;
    if glfwGetKey(app.gpu.window, GLFW_KEY_RIGHT) = GLFW_PRESS then begin
      app.rotY := app.rotY + single(2.5 * deltaTime);
    end;
    if glfwGetKey(app.gpu.window, GLFW_KEY_UP) = GLFW_PRESS then begin
      app.rotX := app.rotX - single(2.5 * deltaTime);
    end;
    if glfwGetKey(app.gpu.window, GLFW_KEY_DOWN) = GLFW_PRESS then begin
      app.rotX := app.rotX + single(2.5 * deltaTime);
    end;

    w := app.gpu.config.width;
    h := app.gpu.config.height;
    if w > h then begin
      glmc_frustum_rh_zo(-w / h, w / h, -1.0, 1.0, 1.5, 100.0, uniforms.projection);
    end else begin
      glmc_frustum_rh_zo(-1.0, 1.0, -h / w, h / w, 1.5, 100.0, uniforms.projection);
    end;

    glmc_mat4_identity(uniforms.view);
    glmc_translate(uniforms.view, [0.0, 0.0, -app.zoom]);

    glmc_mat4_identity(uniforms.model);
    glmc_rotate_y(uniforms.model, app.rotY, uniforms.model);
    glmc_rotate_x(uniforms.model, app.rotX, uniforms.model);

    wgpuQueueWriteBuffer(app.gpu.queue, app.uniformBuffer, 0, @uniforms, SizeOf(TUniforms));

    if not BeginFrame(@app.gpu, @frame, 0.02, 0.01, 0.03, 1.00) then begin
      Exit;
    end;

    wgpuRenderPassEncoderSetPipeline(frame.pass, app.pipeline);
    wgpuRenderPassEncoderSetBindGroup(frame.pass, 0, app.bindGroup, 0, nil);
    wgpuRenderPassEncoderSetVertexBuffer(frame.pass, 0, app.vertexBuffer, 0, app.vertexBufferSize);
    wgpuRenderPassEncoderSetIndexBuffer(frame.pass, app.indexBuffer, WGPUIndexFormat_Uint16, 0, app.indexBufferSize);
    wgpuRenderPassEncoderDrawIndexed(frame.pass, 36, 1, 0, 0, 0);

    EndFrame(@app.gpu, @frame);
  end;

  procedure CleanupApp(var app: TApp);
  begin
    wgpuBindGroupRelease(app.bindGroup);
    wgpuBindGroupLayoutRelease(app.bindGroupLayout);
    wgpuBufferRelease(app.uniformBuffer);
    wgpuBufferRelease(app.indexBuffer);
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
