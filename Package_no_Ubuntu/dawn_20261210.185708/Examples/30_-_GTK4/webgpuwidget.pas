unit WebGPUWidget;

interface

uses
  fp_graphene,
  fp_glib2, fp_GTK4, fp_webgpu;

type
  PWebGPUWidget = type Pointer;
  PWebGPUWidgetClass = type Pointer;

function webgpu_widget_get_type: TGType;
function webgpu_widget_new(step: single): PGTKWidget;

implementation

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

  // Klassenweite GPU-Ressourcen (werden von allen 25 Widgets geteilt!)
  TClassPriv = record
    instance: TWGPUInstance;
    adapter: TWGPUAdapter;
    device: TWGPUDevice;
    queue: TWGPUQueue;
    pipeline: TWGPURenderPipeline;
    vertexBuffer: TWGPUBuffer;
    bindGroupLayout: TWGPUBindGroupLayout;
    pipelineLayout: TWGPUPipelineLayout;
    shader: TWGPUShaderModule;
  end;
  PClassPriv = ^TClassPriv;

  // Instanz-spezifische Ressourcen (pro Widget)
  TInstPriv = record
    uniformBuffer: TWGPUBuffer;
    bindGroup: TWGPUBindGroup;
    renderTex: TWGPUTexture;
    renderView: TWGPUTextureView;
    readbackBuffer: TWGPUBuffer;
    texWidth, texHeight: uint32;
    bytesPerRow: uint32;
    ang, step: single;
    mapDone: boolean;
  end;
  PInstPriv = ^TInstPriv;

var
  parent_class: PWebGPUWidgetClass = nil;
  instance_size: integer = 0;
  class_size: integer = 0;

function GetPriv(w: Tgpointer): PInstPriv; inline;
begin
  Result := PInstPriv(w + instance_size);
end;

function GetClassPriv(g_class: Tgpointer): PClassPriv; inline;
begin
  Result := PClassPriv(g_class + class_size);
end;

procedure on_adapter(status: TWGPURequestAdapterStatus; adapter: TWGPUAdapter; message: TWGPUStringView; userdata1: pointer; userdata2: pointer); cdecl;
begin
  if status = WGPURequestAdapterStatus_Success then begin
    PClassPriv(userdata1)^.adapter := adapter;
  end;
end;

procedure on_device(status: TWGPURequestDeviceStatus; device: TWGPUDevice; msg: TWGPUStringView; u1: Pointer; u2: Pointer); cdecl;
begin
  if status = WGPURequestDeviceStatus_Success then begin
    PClassPriv(u1)^.device := device;
  end;
end;

procedure on_buffer_map(status: TWGPUMapAsyncStatus; message: TWGPUStringView; userdata1: pointer; userdata2: pointer); cdecl;
begin
  if status = WGPUMapAsyncStatus_Success then begin
    PInstPriv(userdata1)^.mapDone := True;
  end;
end;

procedure InitSharedWebGPU(cpriv: PClassPriv);
const
  vertices: array[0..14] of single = (
    0.0, 0.5, 1.0, 0.0, 0.0,
    -0.43, -0.25, 0.0, 1.0, 0.0,
    0.43, -0.25, 0.0, 0.0, 1.0);
var
  adapterOpts: TWGPURequestAdapterOptions;
  adapterCbInfo: TWGPURequestAdapterCallbackInfo;
  deviceDesc: TWGPUDeviceDescriptor;
  deviceCbInfo: TWGPURequestDeviceCallbackInfo;
  bufDesc: TWGPUBufferDescriptor;
  bglEntry: TWGPUBindGroupLayoutEntry;
  bglDesc: TWGPUBindGroupLayoutDescriptor;
  attributes: array[0..1] of TWGPUVertexAttribute;
  bufferLayout: TWGPUVertexBufferLayout;
  wgsl: TWGPUShaderSourceWGSL;
  shaderDesc: TWGPUShaderModuleDescriptor;
  pipelineLayoutDesc: TWGPUPipelineLayoutDescriptor;
  colorTarget: TWGPUColorTargetState;
  fragState: TWGPUFragmentState;
  pipelineDesc: TWGPURenderPipelineDescriptor;
begin
  cpriv^.instance := wgpuCreateInstance(nil);

  FillChar(adapterOpts, SizeOf(adapterOpts), 0);
  FillChar(adapterCbInfo, SizeOf(adapterCbInfo), 0);
  adapterCbInfo.mode := WGPUCallbackMode_AllowSpontaneous;
  adapterCbInfo.callback := @on_adapter;
  adapterCbInfo.userdata1 := cpriv;

  wgpuInstanceRequestAdapter(cpriv^.instance, @adapterOpts, adapterCbInfo);
  while cpriv^.adapter = nil do begin
    wgpuInstanceProcessEvents(cpriv^.instance);
  end;

  FillChar(deviceDesc, SizeOf(deviceDesc), 0);
  FillChar(deviceCbInfo, SizeOf(deviceCbInfo), 0);
  deviceCbInfo.mode := WGPUCallbackMode_AllowSpontaneous;
  deviceCbInfo.callback := @on_device;
  deviceCbInfo.userdata1 := cpriv;

  wgpuAdapterRequestDevice(cpriv^.adapter, @deviceDesc, deviceCbInfo);
  while cpriv^.device = nil do begin
    wgpuInstanceProcessEvents(cpriv^.instance);
  end;

  cpriv^.queue := wgpuDeviceGetQueue(cpriv^.device);

  FillChar(bufDesc, SizeOf(bufDesc), 0);
  bufDesc.usage := WGPUBufferUsage_Vertex or WGPUBufferUsage_CopyDst;
  bufDesc.size := SizeOf(vertices);
  cpriv^.vertexBuffer := wgpuDeviceCreateBuffer(cpriv^.device, @bufDesc);
  wgpuQueueWriteBuffer(cpriv^.queue, cpriv^.vertexBuffer, 0, @vertices[0], SizeOf(vertices));

  FillChar(bglEntry, SizeOf(bglEntry), 0);
  bglEntry.binding := 0;
  bglEntry.visibility := WGPUShaderStage_Vertex;
  bglEntry.buffer._type := WGPUBufferBindingType_Uniform;
  bglEntry.buffer.minBindingSize := SizeOf(TUniforms);

  FillChar(bglDesc, SizeOf(bglDesc), 0);
  bglDesc.entryCount := 1;
  bglDesc.entries := @bglEntry;
  cpriv^.bindGroupLayout := wgpuDeviceCreateBindGroupLayout(cpriv^.device, @bglDesc);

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
  cpriv^.shader := wgpuDeviceCreateShaderModule(cpriv^.device, @shaderDesc);

  FillChar(pipelineLayoutDesc, SizeOf(pipelineLayoutDesc), 0);
  pipelineLayoutDesc.bindGroupLayoutCount := 1;
  pipelineLayoutDesc.bindGroupLayouts := @cpriv^.bindGroupLayout;
  cpriv^.pipelineLayout := wgpuDeviceCreatePipelineLayout(cpriv^.device, @pipelineLayoutDesc);

  FillChar(colorTarget, SizeOf(colorTarget), 0);
  colorTarget.format := WGPUTextureFormat_BGRA8Unorm;
  colorTarget.writeMask := WGPUColorWriteMask_All;

  FillChar(fragState, SizeOf(fragState), 0);
  fragState.module := cpriv^.shader;
  fragState.entryPoint.data := 'fs_main';
  fragState.entryPoint.length := WGPU_STRLEN;
  fragState.targetCount := 1;
  fragState.targets := @colorTarget;

  FillChar(pipelineDesc, SizeOf(pipelineDesc), 0);
  pipelineDesc.layout := cpriv^.pipelineLayout;
  pipelineDesc.vertex.module := cpriv^.shader;
  pipelineDesc.vertex.entryPoint.data := 'vs_main';
  pipelineDesc.vertex.entryPoint.length := WGPU_STRLEN;
  pipelineDesc.vertex.bufferCount := 1;
  pipelineDesc.vertex.buffers := @bufferLayout;
  pipelineDesc.fragment := @fragState;
  pipelineDesc.primitive.topology := WGPUPrimitiveTopology_TriangleList;
  pipelineDesc.multisample.count := 1;
  pipelineDesc.multisample.mask := $FFFFFFFF;

  cpriv^.pipeline := wgpuDeviceCreateRenderPipeline(cpriv^.device, @pipelineDesc);
end;

procedure EnsureRenderTarget(cpriv: PClassPriv; priv: PInstPriv; w, h: uint32);
var
  texDesc: TWGPUTextureDescriptor;
  bufDesc: TWGPUBufferDescriptor;
begin
  if (w = 0) or (h = 0) then begin
    Exit;
  end;
  if (priv^.texWidth = w) and (priv^.texHeight = h) and (priv^.renderTex <> nil) then begin
    Exit;
  end;

  if priv^.renderView <> nil then begin
    wgpuTextureViewRelease(priv^.renderView);
  end;
  if priv^.renderTex <> nil then begin
    wgpuTextureRelease(priv^.renderTex);
  end;
  if priv^.readbackBuffer <> nil then begin
    wgpuBufferRelease(priv^.readbackBuffer);
  end;

  priv^.texWidth := w;
  priv^.texHeight := h;
  priv^.bytesPerRow := ((w * 4 + 255) div 256) * 256;

  FillChar(texDesc, SizeOf(texDesc), 0);
  texDesc.usage := WGPUTextureUsage_RenderAttachment or WGPUTextureUsage_CopySrc;
  texDesc.dimension := WGPUTextureDimension_2D;
  texDesc.size.width := w;
  texDesc.size.height := h;
  texDesc.size.depthOrArrayLayers := 1;
  texDesc.format := WGPUTextureFormat_BGRA8Unorm;
  texDesc.mipLevelCount := 1;
  texDesc.sampleCount := 1;

  priv^.renderTex := wgpuDeviceCreateTexture(cpriv^.device, @texDesc);
  priv^.renderView := wgpuTextureCreateView(priv^.renderTex, nil);

  FillChar(bufDesc, SizeOf(bufDesc), 0);
  bufDesc.usage := WGPUBufferUsage_CopyDst or WGPUBufferUsage_MapRead;
  bufDesc.size := priv^.bytesPerRow * h;
  priv^.readbackBuffer := wgpuDeviceCreateBuffer(cpriv^.device, @bufDesc);
end;

procedure snapshot_cp(widget: PGtkWidget; snapshot: PGtkSnapshot); cdecl;
var
  priv: PInstPriv;
  cpriv: PClassPriv;
  width, height: integer;
  uniforms: TUniforms;
  encoder: TWGPUCommandEncoder;
  colorAttach: TWGPURenderPassColorAttachment;
  passDesc: TWGPURenderPassDescriptor;
  pass: TWGPURenderPassEncoder;
  srcTex: TWGPUTexelCopyTextureInfo;
  dstBuf: TWGPUTexelCopyBufferInfo;
  copySize: TWGPUExtent3D;
  cmd: TWGPUCommandBuffer;
  mapCb: TWGPUBufferMapCallbackInfo;
  mappedPtr: Pointer;
  bytes: PGBytes;
  texture: PGdkTexture;
  bounds: Tgraphene_rect_t;
begin
  width := gtk_widget_get_width(widget);
  height := gtk_widget_get_height(widget);
  if (width <= 0) or (height <= 0) then begin
    Exit;
  end;
  priv := GetPriv(widget);
  cpriv := GetClassPriv(PGTypeInstance(widget)^.g_class);
  EnsureRenderTarget(cpriv, priv, width, height);
  priv^.ang += priv^.step * 0.05;
  FillChar(uniforms, SizeOf(uniforms), 0);
  uniforms.scale := 1.0;
  uniforms.angle := priv^.ang;
  wgpuQueueWriteBuffer(cpriv^.queue, priv^.uniformBuffer, 0, @uniforms, SizeOf(TUniforms));
  encoder := wgpuDeviceCreateCommandEncoder(cpriv^.device, nil);
  FillChar(colorAttach, SizeOf(colorAttach), 0);
  colorAttach.view := priv^.renderView;
  colorAttach.loadOp := WGPULoadOp_Clear;
  colorAttach.storeOp := WGPUStoreOp_Store;
  colorAttach.depthSlice := WGPU_DEPTH_SLICE_UNDEFINED;
  colorAttach.clearValue.r := 0.1;
  colorAttach.clearValue.g := 0.1;
  colorAttach.clearValue.b := 0.1;
  colorAttach.clearValue.a := 1.0;
  FillChar(passDesc, SizeOf(passDesc), 0);
  passDesc.colorAttachmentCount := 1;
  passDesc.colorAttachments := @colorAttach;
  pass := wgpuCommandEncoderBeginRenderPass(encoder, @passDesc);
  wgpuRenderPassEncoderSetPipeline(pass, cpriv^.pipeline);
  wgpuRenderPassEncoderSetBindGroup(pass, 0, priv^.bindGroup, 0, nil);
  wgpuRenderPassEncoderSetVertexBuffer(pass, 0, cpriv^.vertexBuffer, 0, 15 * SizeOf(single));
  wgpuRenderPassEncoderDraw(pass, 3, 1, 0, 0);
  wgpuRenderPassEncoderEnd(pass);
  wgpuRenderPassEncoderRelease(pass);
  FillChar(srcTex, SizeOf(srcTex), 0);
  srcTex.texture := priv^.renderTex;
  FillChar(dstBuf, SizeOf(dstBuf), 0);
  dstBuf.buffer := priv^.readbackBuffer;
  dstBuf.layout.bytesPerRow := priv^.bytesPerRow;
  dstBuf.layout.rowsPerImage := height;
  copySize.width := width;
  copySize.height := height;
  copySize.depthOrArrayLayers := 1;
  wgpuCommandEncoderCopyTextureToBuffer(encoder, @srcTex, @dstBuf, @copySize);
  cmd := wgpuCommandEncoderFinish(encoder, nil);
  wgpuQueueSubmit(cpriv^.queue, 1, @cmd);
  wgpuCommandBufferRelease(cmd);
  wgpuCommandEncoderRelease(encoder);
  priv^.mapDone := False;
  FillChar(mapCb, SizeOf(mapCb), 0);
  mapCb.mode := WGPUCallbackMode_AllowSpontaneous;
  mapCb.callback := @on_buffer_map;
  mapCb.userdata1 := priv;
  wgpuBufferMapAsync(priv^.readbackBuffer, WGPUMapMode_Read, 0, priv^.bytesPerRow * uint32(height), mapCb);
  while not priv^.mapDone do begin
    wgpuInstanceProcessEvents(cpriv^.instance);
  end;
  mappedPtr := wgpuBufferGetConstMappedRange(priv^.readbackBuffer, 0, priv^.bytesPerRow * uint32(height));
  if mappedPtr <> nil then begin
    bytes := g_bytes_new(mappedPtr, priv^.bytesPerRow * uint32(height));
    texture := gdk_memory_texture_new(width, height, GDK_MEMORY_B8G8R8A8_PREMULTIPLIED, bytes, priv^.bytesPerRow);
    graphene_rect_init(@bounds, 0, 0, width, height);
    gtk_snapshot_append_texture(snapshot, texture, @bounds);
    g_object_unref(texture);
    g_bytes_unref(bytes);
  end;
  wgpuBufferUnmap(priv^.readbackBuffer);
end;

function on_tick(widget: PGtkWidget; frame_clock: PGdkFrameClock; user_data: Tgpointer): Tgboolean; cdecl;
begin
  gtk_widget_queue_draw(widget);
  Result := G_SOURCE_CONTINUE;
end;

procedure finalize_cp(obj: PGObject); cdecl;
var
  priv: PInstPriv;
begin
  priv := GetPriv(obj);
  if priv^.readbackBuffer <> nil then begin
    wgpuBufferRelease(priv^.readbackBuffer);
  end;
  if priv^.renderView <> nil then begin
    wgpuTextureViewRelease(priv^.renderView);
  end;
  if priv^.renderTex <> nil then begin
    wgpuTextureRelease(priv^.renderTex);
  end;
  if priv^.bindGroup <> nil then begin
    wgpuBindGroupRelease(priv^.bindGroup);
  end;
  if priv^.uniformBuffer <> nil then begin
    wgpuBufferRelease(priv^.uniformBuffer);
  end;
  G_OBJECT_CLASS(parent_class)^.finalize(obj);
end;

procedure class_init_cp(g_class: Tgpointer; class_data: Tgpointer); cdecl;
var
  cpriv: PClassPriv;
begin
  G_OBJECT_CLASS(g_class)^.finalize := @finalize_cp;
  GTK_WIDGET_CLASS(g_class)^.snapshot := @snapshot_cp;
  parent_class := g_type_class_peek_parent(g_class);
  cpriv := GetClassPriv(g_class);
  FillChar(cpriv^, SizeOf(TClassPriv), 0);
  InitSharedWebGPU(cpriv);
end;

procedure init_cp(instance: PGTypeInstance; g_class: Tgpointer); cdecl;
var
  priv: PInstPriv;
  cpriv: PClassPriv;
  bufDesc: TWGPUBufferDescriptor;
  bgEntry: TWGPUBindGroupEntry;
  bgDesc: TWGPUBindGroupDescriptor;
begin
  priv := GetPriv(instance);
  cpriv := GetClassPriv(g_class);
  FillChar(priv^, SizeOf(TInstPriv), 0);
  priv^.step := 0.5;
  // Jedes Widget bekommt nur seinen eigenen Uniform-Buffer + BindGroup
  FillChar(bufDesc, SizeOf(bufDesc), 0);
  bufDesc.usage := WGPUBufferUsage_Uniform or WGPUBufferUsage_CopyDst;
  bufDesc.size := SizeOf(TUniforms);
  priv^.uniformBuffer := wgpuDeviceCreateBuffer(cpriv^.device, @bufDesc);
  FillChar(bgEntry, SizeOf(bgEntry), 0);
  bgEntry.binding := 0;
  bgEntry.buffer := priv^.uniformBuffer;
  bgEntry.offset := 0;
  bgEntry.size := SizeOf(TUniforms);
  FillChar(bgDesc, SizeOf(bgDesc), 0);
  bgDesc.layout := cpriv^.bindGroupLayout;
  bgDesc.entryCount := 1;
  bgDesc.entries := @bgEntry;
  priv^.bindGroup := wgpuDeviceCreateBindGroup(cpriv^.device, @bgDesc);
  gtk_widget_set_hexpand(GTK_WIDGET(instance), True);
  gtk_widget_set_vexpand(GTK_WIDGET(instance), True);
  gtk_widget_add_tick_callback(GTK_WIDGET(instance), @on_tick, nil, nil);
end;

function webgpu_widget_get_type: TGType;
const
  type_id: TGType = 0;
var
  id: TGType;
  query: TGTypeQuery;
begin
  if g_once_init_enter(@type_id) then begin
    g_type_query(GTK_TYPE_WIDGET, @query);
    instance_size := query.instance_size;
    class_size := query.class_size;
    id := g_type_register_static_simple(GTK_TYPE_WIDGET, 'WebGPUWidget',
      query.class_size + SizeOf(TClassPriv), @class_init_cp,
      query.instance_size + SizeOf(TInstPriv), @init_cp, G_TYPE_FLAG_NONE);
    g_once_init_leave(@type_id, id);
  end;
  Result := type_id;
end;

function webgpu_widget_new(step: single): PGTKWidget;
var
  priv: PInstPriv;
begin
  Result := g_object_new(webgpu_widget_get_type, nil);
  priv := GetPriv(Result);
  priv^.step := step;
end;

end.
