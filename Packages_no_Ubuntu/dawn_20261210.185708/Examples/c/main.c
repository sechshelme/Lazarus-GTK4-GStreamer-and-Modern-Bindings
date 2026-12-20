// Desktop: gcc main.c -o main -lglfw -lwebgpu_dawn
// Web:     emcc -x c main.c -o index.html -sUSE_GLFW=3 --use-port=emdawnwebgpu -sASYNCIFY -sDEFAULT_TO_CXX


#include <stdio.h>
#include <stdlib.h>
#include <assert.h>

#include <webgpu/webgpu.h>
#include <GLFW/glfw3.h>

#ifdef __EMSCRIPTEN__
    #include <emscripten/emscripten.h>
#else
    #define GLFW_EXPOSE_NATIVE_X11
    #define GLFW_EXPOSE_NATIVE_WAYLAND
    #include <GLFW/glfw3native.h>
#endif

static const char *shader_source =
    "struct VertexInput {\n"
    "    @location(0) pos: vec2<f32>,\n"
    "    @location(1) color: vec3<f32>,\n"
    "};\n"
    "struct VertexOutput {\n"
    "    @builtin(position) pos: vec4<f32>,\n"
    "    @location(0) color: vec3<f32>,\n"
    "};\n"
    "@vertex\n"
    "fn vs_main(in: VertexInput) -> VertexOutput {\n"
    "    var out: VertexOutput;\n"
    "    out.pos = vec4<f32>(in.pos, 0.0, 1.0);\n"
    "    out.color = in.color;\n"
    "    return out;\n"
    "}\n"
    "@fragment\n"
    "fn fs_main(in: VertexOutput) -> @location(0) vec4<f32> {\n"
    "    return vec4<f32>(in.color, 1.0);\n"
    "}\n";

struct App {
    GLFWwindow *window;
    WGPUInstance instance;
    WGPUSurface surface;
    WGPUAdapter adapter;
    WGPUDevice device;
    WGPUQueue queue;
    WGPUBuffer vertexBuffer;
    WGPURenderPipeline pipeline;
    WGPUSurfaceConfiguration config;
};

static void on_adapter(WGPURequestAdapterStatus status, WGPUAdapter adapter, WGPUStringView msg, void *u1, void *u2) {
    (void)msg; (void)u2;
    if (status == WGPURequestAdapterStatus_Success) ((struct App *)u1)->adapter = adapter;
}

static void on_device(WGPURequestDeviceStatus status, WGPUDevice device, WGPUStringView msg, void *u1, void *u2) {
    (void)msg; (void)u2;
    if (status == WGPURequestDeviceStatus_Success) ((struct App *)u1)->device = device;
}

static void on_resize(GLFWwindow *window, int width, int height) {
    if (width == 0 || height == 0) return;
    struct App *app = glfwGetWindowUserPointer(window);
    app->config.width = width;
    app->config.height = height;
    wgpuSurfaceConfigure(app->surface, &app->config);
}

// Ausgelagerte Frame-Funktion für Desktop-Schleife und Browser-Callback
static void main_loop(void *userdata) {
    struct App *app = (struct App *)userdata;
    glfwPollEvents();

    WGPUSurfaceTexture tex;
    wgpuSurfaceGetCurrentTexture(app->surface, &tex);
    if (tex.status != WGPUSurfaceGetCurrentTextureStatus_SuccessOptimal &&
        tex.status != WGPUSurfaceGetCurrentTextureStatus_SuccessSuboptimal) {
        if (tex.texture) wgpuTextureRelease(tex.texture);
        return;
    }

    WGPUTextureView view = wgpuTextureCreateView(tex.texture, NULL);
    WGPUCommandEncoder encoder = wgpuDeviceCreateCommandEncoder(app->device, NULL);

    WGPURenderPassEncoder pass = wgpuCommandEncoderBeginRenderPass(encoder, &(WGPURenderPassDescriptor){
        .colorAttachmentCount = 1,
        .colorAttachments = &(WGPURenderPassColorAttachment){
            .view = view,
            .loadOp = WGPULoadOp_Clear,
            .storeOp = WGPUStoreOp_Store,
            .depthSlice = WGPU_DEPTH_SLICE_UNDEFINED,
            .clearValue = { 0.05, 0.00, 0.10, 1.0 },
        },
    });

    wgpuRenderPassEncoderSetPipeline(pass, app->pipeline);
    wgpuRenderPassEncoderSetVertexBuffer(pass, 0, app->vertexBuffer, 0, 15 * sizeof(float));
    wgpuRenderPassEncoderDraw(pass, 3, 1, 0, 0);
    wgpuRenderPassEncoderEnd(pass);
    wgpuRenderPassEncoderRelease(pass);

    WGPUCommandBuffer cmd = wgpuCommandEncoderFinish(encoder, NULL);
    wgpuQueueSubmit(app->queue, 1, &cmd);

#ifndef __EMSCRIPTEN__
    // Im Browser übernimmt requestAnimationFrame automatisch das Präsentieren
    wgpuSurfacePresent(app->surface);
#endif

    wgpuCommandBufferRelease(cmd);
    wgpuCommandEncoderRelease(encoder);
    wgpuTextureViewRelease(view);
    wgpuTextureRelease(tex.texture);
}

int main(void) {
    if (!glfwInit()) return 1;

    struct App app = {0};
    app.instance = wgpuCreateInstance(NULL);
    assert(app.instance);

    glfwWindowHint(GLFW_CLIENT_API, GLFW_NO_API);
    app.window = glfwCreateWindow(800, 600, "WebGPU pur in C - Vertex Buffer", NULL, NULL);
    assert(app.window);

    glfwSetWindowUserPointer(app.window, &app);
    glfwSetFramebufferSizeCallback(app.window, on_resize);

#ifdef __EMSCRIPTEN__
    // Browser: HTML-Canvas mit der ID "canvas" verknüpfen
    WGPUEmscriptenSurfaceSourceCanvasHTMLSelector canvasDesc = {
        .chain = { .sType = WGPUSType_EmscriptenSurfaceSourceCanvasHTMLSelector },
        .selector = { "#canvas", WGPU_STRLEN },
    };
    app.surface = wgpuInstanceCreateSurface(app.instance, &(WGPUSurfaceDescriptor){
        .nextInChain = (WGPUChainedStruct *)&canvasDesc,
    });
#else
    // Desktop: X11-Fenster verknüpfen
    if (glfwGetX11Display() != NULL) {
        WGPUSurfaceSourceXlibWindow x11 = {
            .chain = { .sType = WGPUSType_SurfaceSourceXlibWindow },
            .display = glfwGetX11Display(),
            .window = glfwGetX11Window(app.window),
        };
        app.surface = wgpuInstanceCreateSurface(app.instance, &(WGPUSurfaceDescriptor){
            .nextInChain = (WGPUChainedStruct *)&x11,
        });
    }
#endif
    assert(app.surface);

    wgpuInstanceRequestAdapter(app.instance,
        &(WGPURequestAdapterOptions){ .compatibleSurface = app.surface },
        (WGPURequestAdapterCallbackInfo){
            .mode = WGPUCallbackMode_AllowSpontaneous,
            .callback = on_adapter,
            .userdata1 = &app
        });
    while (!app.adapter) {
        wgpuInstanceProcessEvents(app.instance);
#ifdef __EMSCRIPTEN__
        emscripten_sleep(10); // Gibt dem Browser kurz Luft für das asynchrone Callback
#endif
    }

    WGPUAdapterInfo info = {0};
    wgpuAdapterGetInfo(app.adapter, &info);
    printf("GPU: %.*s | Backend-ID: %d (Vulkan=%d, OpenGL=%d)\n",
           (int)info.device.length, info.device.data,
           info.backendType, WGPUBackendType_Vulkan, WGPUBackendType_OpenGL);
    wgpuAdapterInfoFreeMembers(info);

    wgpuAdapterRequestDevice(app.adapter, NULL,
        (WGPURequestDeviceCallbackInfo){
            .mode = WGPUCallbackMode_AllowSpontaneous,
            .callback = on_device,
            .userdata1 = &app
        });
    while (!app.device) {
        wgpuInstanceProcessEvents(app.instance);
#ifdef __EMSCRIPTEN__
        emscripten_sleep(10);
#endif
    }

    app.queue = wgpuDeviceGetQueue(app.device);

    static const float vertices[] = {
         0.0f,  0.5f,   1.0f, 0.0f, 0.0f,
        -0.5f, -0.5f,   0.0f, 1.0f, 0.0f,
         0.5f, -0.5f,   0.0f, 0.0f, 1.0f,
    };

    app.vertexBuffer = wgpuDeviceCreateBuffer(app.device, &(WGPUBufferDescriptor){
        .usage = WGPUBufferUsage_Vertex | WGPUBufferUsage_CopyDst,
        .size = sizeof(vertices),
    });
    assert(app.vertexBuffer);
    wgpuQueueWriteBuffer(app.queue, app.vertexBuffer, 0, vertices, sizeof(vertices));

    WGPUVertexAttribute attributes[2] = {
        { .format = WGPUVertexFormat_Float32x2, .offset = 0,                 .shaderLocation = 0 },
        { .format = WGPUVertexFormat_Float32x3, .offset = 2 * sizeof(float), .shaderLocation = 1 },
    };
    WGPUVertexBufferLayout bufferLayout = {
        .arrayStride = 5 * sizeof(float),
        .stepMode = WGPUVertexStepMode_Vertex,
        .attributeCount = 2,
        .attributes = attributes,
    };

    WGPUShaderSourceWGSL wgsl = {
        .chain = { .sType = WGPUSType_ShaderSourceWGSL },
        .code = { shader_source, WGPU_STRLEN },
    };
    WGPUShaderModule shader = wgpuDeviceCreateShaderModule(app.device, &(WGPUShaderModuleDescriptor){
        .nextInChain = (WGPUChainedStruct *)&wgsl,
    });
    assert(shader);

    WGPUSurfaceCapabilities caps = {0};
    wgpuSurfaceGetCapabilities(app.surface, app.adapter, &caps);

    WGPUPipelineLayout layout = wgpuDeviceCreatePipelineLayout(app.device, &(WGPUPipelineLayoutDescriptor){0});
    app.pipeline = wgpuDeviceCreateRenderPipeline(app.device, &(WGPURenderPipelineDescriptor){
        .layout = layout,
        .vertex = {
            .module = shader,
            .entryPoint = { "vs_main", WGPU_STRLEN },
            .bufferCount = 1,
            .buffers = &bufferLayout,
        },
        .fragment = &(WGPUFragmentState){
            .module = shader,
            .entryPoint = { "fs_main", WGPU_STRLEN },
            .targetCount = 1,
            .targets = &(WGPUColorTargetState){
                .format = caps.formats[0],
                .writeMask = WGPUColorWriteMask_All,
            },
        },
        .primitive = { .topology = WGPUPrimitiveTopology_TriangleList },
        .multisample = { .count = 1, .mask = 0xFFFFFFFF },
    });
    assert(app.pipeline);

    app.config = (WGPUSurfaceConfiguration){
        .device = app.device,
        .usage = WGPUTextureUsage_RenderAttachment,
        .format = caps.formats[0],
        .presentMode = WGPUPresentMode_Fifo,
        .alphaMode = caps.alphaModes[0],
        .width = 800,
        .height = 600,
    };
    wgpuSurfaceConfigure(app.surface, &app.config);

#ifdef __EMSCRIPTEN__
    // Browser-Hauptschleife starten (0 = Browser-Framerate nutzen, 1 = endlos simulieren)
    emscripten_set_main_loop_arg(main_loop, &app, 0, 1);
#else
    while (!glfwWindowShouldClose(app.window)) {
        main_loop(&app);
    }

    wgpuBufferRelease(app.vertexBuffer);
    wgpuRenderPipelineRelease(app.pipeline);
    wgpuPipelineLayoutRelease(layout);
    wgpuShaderModuleRelease(shader);
    wgpuSurfaceCapabilitiesFreeMembers(caps);
    wgpuQueueRelease(app.queue);
    wgpuDeviceRelease(app.device);
    wgpuAdapterRelease(app.adapter);
    wgpuSurfaceRelease(app.surface);
    glfwDestroyWindow(app.window);
    wgpuInstanceRelease(app.instance);
    glfwTerminate();
#endif
    return 0;
}

