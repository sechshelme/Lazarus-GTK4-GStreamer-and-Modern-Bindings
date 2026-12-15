program Project1;

uses
  fp_glfw3,
  fp_glfw3native,
  fp_webgpu,
  fp_glfw3webgpu;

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

  // === Zentraler Anwendungszustand, der alle WebGPU-Handles und Statusvariablen bündelt
  TApp = record
    // Fenster & Basis-Schnittstellen
    window: PGLFWwindow;                    // Zeiger auf das Betriebssystem-Fenster
    instance: TWGPUInstance;                // Einstiegspunkt in die WebGPU-API
    surface: TWGPUSurface;                  // Zeichenfläche innerhalb des Fensters
    adapter: TWGPUAdapter;                  // Repräsentiert die physische Grafikkarte (GPU)
    device: TWGPUDevice;                    // Logische Verbindung zur GPU (erzeugt Ressourcen)
    queue: TWGPUQueue;                      // Befehlswarteschlange, über die Arbeit an die GPU gesendet wird
    config: TWGPUSurfaceConfiguration;      // Einstellungen der Zeichenfläche (Größe, Format, VSync)
    caps: TWGPUSurfaceCapabilities;         // Fähigkeiten der Zeichenfläche (unterstützte Farbformate etc.)

    // Grafik-Pipeline & GPU-Ressourcen
    vertexBuffer: TWGPUBuffer;             // GPU-Speicher für die Eckpunktdaten (Geometrie)
    vertexBufferSize: uint64;              // Größe des Vertex-Buffers in Bytes
    uniformBuffer: TWGPUBuffer;            // GPU-Speicher für dynamische Parameter (Scale, Angle)
    bindGroupLayout: TWGPUBindGroupLayout; // Bauplan, welche Ressourcen der Shader erwartet
    bindGroup: TWGPUBindGroup;             // Konkrete Verknüpfung der Buffer mit dem Shader-Layout
    shader: TWGPUShaderModule;             // Der kompilierte WGSL-Shader
    layout: TWGPUPipelineLayout;           // Gesamtlayout aller BindGroups für die Pipeline
    pipeline: TWGPURenderPipeline;         // Der komplette Render-Zustand (Shader, Topologie, Blending)

    // Interaktions- und Animationsstatus
    zoom: single;                          // Aktueller Zoomfaktor (gesteuert durch Mausrad)
    currentAngle: single;                  // Aktueller Drehwinkel (gesteuert durch Pfeiltasten)
    lastTime: double;                      // Zeitstempel des letzten Frames für flüssige Bewegung (DeltaTime)
  end;
  PApp = ^TApp;

  // Asynchroner Callback: Wird von WebGPU aufgerufen, sobald ein passender Grafikadapter gefunden wurde
  procedure on_adapter(status: TWGPURequestAdapterStatus; adapter: TWGPUAdapter; message: TWGPUStringView; userdata1: pointer; userdata2: pointer); cdecl;
  begin
    if status = WGPURequestAdapterStatus_Success then begin
      PApp(userdata1)^.adapter := adapter;
    end;
  end;

  // Asynchroner Callback: Wird aufgerufen, sobald das logische GPU-Device einsatzbereit ist
  procedure on_device(status: TWGPURequestDeviceStatus; device: TWGPUDevice; msg: TWGPUStringView; u1: Pointer; u2: Pointer); cdecl;
  begin
    if status = WGPURequestDeviceStatus_Success then begin
      PApp(u1)^.device := device;
    end;
  end;

  // GLFW-Callback: Reagiert auf Größenänderungen des Fensters
  procedure on_resize(window: PGLFWwindow; width: longint; height: longint); cdecl;
  var
    app: PApp;
  begin
    // Minimierte Fenster (0x0 Pixel) ignorieren, da WebGPU keine leeren Surfaces konfigurieren kann
    WriteLn(width, ' x  ', height);
    if (width = 0) or (height = 0) then begin
      Exit;
    end;

    app := PApp(glfwGetWindowUserPointer(window));
    app^.config.width := width;
    app^.config.height := height;
    // Zeichenfläche mit den neuen Dimensionen neu konfigurieren
    wgpuSurfaceConfigure(app^.surface, @app^.config);
  end;

  // GLFW-Callback: Reagiert auf das Drehen des Mausrads zum Zoomen
  procedure on_scroll(window: PGLFWwindow; xoffset: double; yoffset: double); cdecl;
  var
    app: PApp;
  begin
    app := PApp(glfwGetWindowUserPointer(window));
    if app <> nil then begin
      app^.zoom := app^.zoom + single(yoffset * 0.1);
      // Verhindern, dass der Zoom zu klein oder negativ wird (Spiegelung vermeiden)
      if app^.zoom < 0.1 then begin
        app^.zoom := 0.1;
      end;
    end;
  end;

  // Fehler-Callback: Fängt asynchrone Validierungs- oder Laufzeitfehler der GPU ab
  procedure on_device_error(device: PWGPUDevice; _type: TWGPUErrorType; message: TWGPUStringView; userdata1: pointer; userdata2: pointer); cdecl;
  var
    errStr: string;
  const
    ErrorCount: integer = 0;
  begin
    SetString(errStr, message.data, message.length);
    WriteLn('ErrorCount: ', ErrorCount);
    WriteLn('WebGPU Device Error (', Ord(_type), '): ', errStr);
    Inc(ErrorCount);
    if ErrorCount >= 10 then begin
      halt;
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
    WriteLn('Device-ID:    0x', info.deviceID);
    WriteLn('Adapter-Type: ', Ord(info.adapterType), ' (1=Discrete, 2=Integrated, 3=CPU, 4=Unknown)');
    WriteLn('Backend-ID:   ', Ord(info.backendType), ' (Vulkan=', Ord(WGPUBackendType_Vulkan), ', OpenGL=', Ord(WGPUBackendType_OpenGL), ')');
    WriteLn('--------------------');

    wgpuAdapterInfoFreeMembers(info);
  end;


  // Initialisiert GLFW, das Fenster, WebGPU und lädt alle benötigten Grafikressourcen
  function InitApp(var app: TApp): boolean;
  const
    vertices: array[0..14] of single = (
      0.0, 0.5, 1.0, 0.0, 0.0,
      -0.43, -0.25, 0.0, 1.0, 0.0,
      0.43, -0.25, 0.0, 0.0, 1.0
      );
  var
    adapterOpts: TWGPURequestAdapterOptions;
    adapterCbInfo: TWGPURequestAdapterCallbackInfo;
    deviceDesc: TWGPUDeviceDescriptor;
    deviceCbInfo: TWGPURequestDeviceCallbackInfo;
    bufDesc: TWGPUBufferDescriptor;
    bglEntry: TWGPUBindGroupLayoutEntry;
    bglDesc: TWGPUBindGroupLayoutDescriptor;
    bgEntry: TWGPUBindGroupEntry;
    bgDesc: TWGPUBindGroupDescriptor;
    attributes: array[0..1] of TWGPUVertexAttribute;
    bufferLayout: TWGPUVertexBufferLayout;
    wgsl: TWGPUShaderSourceWGSL;
    shaderDesc: TWGPUShaderModuleDescriptor;
    pipelineLayoutDesc: TWGPUPipelineLayoutDescriptor;
    colorTarget: TWGPUColorTargetState;
    fragState: TWGPUFragmentState;
    pipelineDesc: TWGPURenderPipelineDescriptor;
  begin
    Result := False;
    FillChar(app, SizeOf(app), 0); // Gesamte App-Struktur sauber mit Nullen initialisieren
    app.zoom := 1.0;
    app.currentAngle := 0.0;
    app.vertexBufferSize := SizeOf(vertices);

    // 1. GLFW initialisieren
    if glfwInit() = 0 then begin
      Exit;
    end;

    // 2. WebGPU-Instanz erstellen
    app.instance := wgpuCreateInstance(nil);

    // 3. Fenster ohne OpenGL/Vulkan-Kontext erstellen (da WebGPU die Grafik übernimmt)
    glfwWindowHint(GLFW_CLIENT_API, GLFW_NO_API);
    app.window := glfwCreateWindow(800, 600, 'WebGPU Demo', nil, nil);

    glfwSetWindowUserPointer(app.window, @app);
    glfwSetFramebufferSizeCallback(app.window, @on_resize);
    glfwSetScrollCallback(app.window, @on_scroll);

    // 4. WebGPU-Zeichenfläche (Surface) aus dem GLFW-Fenster ableiten
    app.surface := glfwCreateWindowWGPUSurface(app.instance, app.window);

    // 5. Grafikkarte (Adapter) anfordern, die mit unserer Surface kompatibel ist
    FillChar(adapterOpts, SizeOf(adapterOpts), 0);
    adapterOpts.compatibleSurface := app.surface;
    FillChar(adapterCbInfo, SizeOf(adapterCbInfo), 0);
    adapterCbInfo.mode := WGPUCallbackMode_AllowSpontaneous;
    adapterCbInfo.callback := @on_adapter;
    adapterCbInfo.userdata1 := @app;
    wgpuInstanceRequestAdapter(app.instance, @adapterOpts, adapterCbInfo);
    // Warten, bis der asynchrone Callback den Adapter geliefert hat
    while app.adapter = nil do begin
      wgpuInstanceProcessEvents(app.instance);
    end;
    // Informationen über die gefundene GPU und das verwendete Grafik-Backend (z.B. Vulkan/DirectX/Metal) ausgeben
    PrintAdapterInfo(app.adapter);
    // 6. Logisches Device und Befehlswarteschlange (Queue) anfordern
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
    app.queue := wgpuDeviceGetQueue(app.device);
    // 7. Vertex-Buffer auf der GPU anlegen und Eckpunktdaten hochladen
    FillChar(bufDesc, SizeOf(bufDesc), 0);
    bufDesc.usage := WGPUBufferUsage_Vertex or WGPUBufferUsage_CopyDst; // Nutzbar als Vertex-Quelle & Kopierziel
    bufDesc.size := app.vertexBufferSize;
    app.vertexBuffer := wgpuDeviceCreateBuffer(app.device, @bufDesc);
    if app.vertexBuffer = nil then begin
      Exit;
    end;
    wgpuQueueWriteBuffer(app.queue, app.vertexBuffer, 0, @vertices[0], app.vertexBufferSize);
    // 8. Uniform-Buffer (UBO) auf der GPU für Zoom und Rotation anlegen
    FillChar(bufDesc, SizeOf(bufDesc), 0);
    bufDesc.usage := WGPUBufferUsage_Uniform or WGPUBufferUsage_CopyDst;
    bufDesc.size := SizeOf(TUniforms);
    app.uniformBuffer := wgpuDeviceCreateBuffer(app.device, @bufDesc);
    if app.uniformBuffer = nil then begin
      Exit;
    end;
    // 9. Bind Group Layout & Bind Group einrichten (Verbindung zwischen Uniform-Buffer und Shader)
    FillChar(bglEntry, SizeOf(bglEntry), 0);
    bglEntry.binding := 0;                              // Entspricht @binding(0) im Shader
    bglEntry.visibility := WGPUShaderStage_Vertex;      // Nur im Vertex-Shader sichtbar
    bglEntry.buffer._type := WGPUBufferBindingType_Uniform;
    bglEntry.buffer.minBindingSize := SizeOf(TUniforms);
    FillChar(bglDesc, SizeOf(bglDesc), 0);
    bglDesc.entryCount := 1;
    bglDesc.entries := @bglEntry;
    app.bindGroupLayout := wgpuDeviceCreateBindGroupLayout(app.device, @bglDesc);
    FillChar(bgEntry, SizeOf(bgEntry), 0);
    bgEntry.binding := 0;
    bgEntry.buffer := app.uniformBuffer;                // Konkreten Buffer zuweisen
    bgEntry.offset := 0;
    bgEntry.size := SizeOf(TUniforms);
    FillChar(bgDesc, SizeOf(bgDesc), 0);
    bgDesc.layout := app.bindGroupLayout;
    bgDesc.entryCount := 1;
    bgDesc.entries := @bgEntry;
    app.bindGroup := wgpuDeviceCreateBindGroup(app.device, @bgDesc);
    // 10. Vertex-Layout beschreiben (erklärt der GPU, wie die Bytes im Vertex-Buffer zu lesen sind)
    FillChar(attributes, SizeOf(attributes), 0);
    // Attribut 0: Position (2 Floats ab Byte-Offset 0 -> @location(0))
    attributes[0].format := WGPUVertexFormat_Float32x2;
    attributes[0].offset := 0;
    attributes[0].shaderLocation := 0;
    // Attribut 1: Farbe (3 Floats nach den 2 Positions-Floats -> @location(1))
    attributes[1].format := WGPUVertexFormat_Float32x3;
    attributes[1].offset := 2 * SizeOf(single);
    attributes[1].shaderLocation := 1;
    FillChar(bufferLayout, SizeOf(bufferLayout), 0);
    bufferLayout.arrayStride := 5 * SizeOf(single);     // Ein kompletter Eckpunkt ist 5 Floats (20 Bytes) groß
    bufferLayout.stepMode := WGPUVertexStepMode_Vertex; // Pro Eckpunkt weiterrücken
    bufferLayout.attributeCount := 2;
    bufferLayout.attributes := @attributes[0];
    // 11. WGSL-Shader-Modul kompilieren
    FillChar(wgsl, SizeOf(wgsl), 0);
    wgsl.chain.sType := WGPUSType_ShaderSourceWGSL;
    wgsl.code.data := PChar(shader_source);
    wgsl.code.length := WGPU_STRLEN;
    FillChar(shaderDesc, SizeOf(shaderDesc), 0);
    shaderDesc.nextInChain := @wgsl.chain;
    app.shader := wgpuDeviceCreateShaderModule(app.device, @shaderDesc);
    if app.shader = nil then begin
      Exit;
    end;
    // 12. Fähigkeiten der Surface abfragen (z.B. bevorzugtes Pixelformat wie BGRA8Unorm)
    FillChar(app.caps, SizeOf(app.caps), 0);
    wgpuSurfaceGetCapabilities(app.surface, app.adapter, @app.caps);
    // 13. Render-Pipeline zusammenbauen (kombiniert Shader, Vertex-Layout, Uniforms und Zielformat)
    FillChar(pipelineLayoutDesc, SizeOf(pipelineLayoutDesc), 0);
    pipelineLayoutDesc.bindGroupLayoutCount := 1;
    pipelineLayoutDesc.bindGroupLayouts := @app.bindGroupLayout;
    app.layout := wgpuDeviceCreatePipelineLayout(app.device, @pipelineLayoutDesc);
    FillChar(colorTarget, SizeOf(colorTarget), 0);
    colorTarget.format := app.caps.formats[0];          // Natives Format des Bildschirms übernehmen
    colorTarget.writeMask := WGPUColorWriteMask_All;    // Alle Farbkanäle (RGBA) schreiben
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
    pipelineDesc.primitive.topology := WGPUPrimitiveTopology_TriangleList; // Je 3 Vertices bilden ein Dreieck
    pipelineDesc.multisample.count := 1;                // Kein Anti-Aliasing (1 Sample pro Pixel)
    pipelineDesc.multisample.mask := $FFFFFFFF;
    app.pipeline := wgpuDeviceCreateRenderPipeline(app.device, @pipelineDesc);
    if app.pipeline = nil then begin
      Exit;
    end;
    // 14. Swapchain / Surface konfigurieren
    FillChar(app.config, SizeOf(app.config), 0);
    app.config.device := app.device;
    app.config.usage := WGPUTextureUsage_RenderAttachment;
    app.config.format := app.caps.formats[0];
    app.config.presentMode := WGPUPresentMode_Fifo;     // VSync aktiviert (verhindert Tearing)
    app.config.alphaMode := app.caps.alphaModes[0];
    app.config.width := 800;
    app.config.height := 600;
    wgpuSurfaceConfigure(app.surface, @app.config);
    app.lastTime := glfwGetTime();
    Result := True;
  end;

  // Wird in der Hauptschleife kontinuierlich aufgerufen, um ein einzelnes Bild (Frame) zu zeichnen
  procedure RenderFrame(var app: TApp);
  var
    uniforms: TUniforms;
    tex: TWGPUSurfaceTexture;
    view: TWGPUTextureView;
    encoder: TWGPUCommandEncoder;
    colorAttach: TWGPURenderPassColorAttachment;
    passDesc: TWGPURenderPassDescriptor;
    pass: TWGPURenderPassEncoder;
    cmd: TWGPUCommandBuffer;
    currentTime, deltaTime, animatedScale: double;
  begin
    // 1. Zeitmessung (DeltaTime) für bildratenunabhängige Steuerung berechnen
    currentTime := glfwGetTime();
    deltaTime := currentTime - app.lastTime;
    app.lastTime := currentTime;
    // 2. Tastatureingaben abfragen: Pfeiltasten Links/Rechts drehen das Dreieck
    if glfwGetKey(app.window, GLFW_KEY_LEFT) = GLFW_PRESS then begin
      app.currentAngle := app.currentAngle + single(2.5 * deltaTime);
    end;
    if glfwGetKey(app.window, GLFW_KEY_RIGHT) = GLFW_PRESS then begin
      app.currentAngle := app.currentAngle - single(2.5 * deltaTime);
    end;
    // 3. Uniform-Daten aktualisieren (Pulsieren über Sinuswelle + Benutzer-Zoom) und zur GPU kopieren
    FillChar(uniforms, SizeOf(uniforms), 0);
    animatedScale := 1.0 + (0.5 * Sin(currentTime * 3.0));
    uniforms.scale := single(animatedScale) * app.zoom;
    uniforms.angle := app.currentAngle;
    wgpuQueueWriteBuffer(app.queue, app.uniformBuffer, 0, @uniforms, SizeOf(TUniforms));
    // 4. Nächste freie Textur aus der Swapchain des Fensters holen
    FillChar(tex, SizeOf(tex), 0);
    wgpuSurfaceGetCurrentTexture(app.surface, @tex);
    if (tex.status <> WGPUSurfaceGetCurrentTextureStatus_SuccessOptimal) and
      (tex.status <> WGPUSurfaceGetCurrentTextureStatus_SuccessSuboptimal) then begin
      // Falls das Fenster gerade minimiert oder neu skaliert wird, Frame überspringen
      if tex.texture <> nil then begin
        wgpuTextureRelease(tex.texture);
      end;
      Exit;
    end;
    // 5. TextureView und CommandEncoder vorbereiten, um GPU-Befehle aufzuzeichnen
    view := wgpuTextureCreateView(tex.texture, nil);
    encoder := wgpuDeviceCreateCommandEncoder(app.device, nil);
    // 6. Render-Pass konfigurieren: Bildschirm vorher mit dunklem Violett löschen
    FillChar(colorAttach, SizeOf(colorAttach), 0);
    colorAttach.view := view;
    colorAttach.loadOp := WGPULoadOp_Clear;             // Vor dem Zeichnen leeren
    colorAttach.storeOp := WGPUStoreOp_Store;           // Ergebnis im Speicher behalten
    colorAttach.depthSlice := WGPU_DEPTH_SLICE_UNDEFINED;
    colorAttach.clearValue.r := 0.03;
    colorAttach.clearValue.g := 0.00;
    colorAttach.clearValue.b := 0.07;
    colorAttach.clearValue.a := 1.00;
    FillChar(passDesc, SizeOf(passDesc), 0);
    passDesc.colorAttachmentCount := 1;
    passDesc.colorAttachments := @colorAttach;
    // 7. Zeichenbefehle im Render-Pass aufzeichnen
    pass := wgpuCommandEncoderBeginRenderPass(encoder, @passDesc);
    wgpuRenderPassEncoderSetPipeline(pass, app.pipeline);                        // Pipeline aktivieren
    wgpuRenderPassEncoderSetBindGroup(pass, 0, app.bindGroup, 0, nil);           // Uniforms binden
    wgpuRenderPassEncoderSetVertexBuffer(pass, 0, app.vertexBuffer, 0, app.vertexBufferSize); // Geometrie binden
    wgpuRenderPassEncoderDraw(pass, 3, 1, 0, 0);                                 // 3 Eckpunkte (1 Dreieck) zeichnen
    wgpuRenderPassEncoderEnd(pass);
    wgpuRenderPassEncoderRelease(pass);
    // 8. Aufgezeichnete Befehle abschließen, an die GPU-Queue senden und Bild präsentieren
    cmd := wgpuCommandEncoderFinish(encoder, nil);
    wgpuQueueSubmit(app.queue, 1, @cmd);
    wgpuSurfacePresent(app.surface);
    // 9. Temporäre Frame-Ressourcen freigeben, um Speicherlecks (Memory Leaks) zu verhindern
    wgpuCommandBufferRelease(cmd);
    wgpuCommandEncoderRelease(encoder);
    wgpuTextureViewRelease(view);
    wgpuTextureRelease(tex.texture);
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
    wgpuSurfaceCapabilitiesFreeMembers(app.caps);
    wgpuQueueRelease(app.queue);
    wgpuDeviceRelease(app.device);
    wgpuAdapterRelease(app.adapter);
    wgpuSurfaceRelease(app.surface);
    glfwDestroyWindow(app.window);
    wgpuInstanceRelease(app.instance);
    glfwTerminate();
  end;

  procedure main;
  var
    app: TApp;
  begin
    if not InitApp(app) then begin
      WriteLn('Fehler bei der Initialisierung!');
      Halt(1);
    end;
    while glfwWindowShouldClose(app.window) = 0 do begin
      glfwPollEvents();
      RenderFrame(app);
    end;
    CleanupApp(app);
  end;

begin
  main;
end.
