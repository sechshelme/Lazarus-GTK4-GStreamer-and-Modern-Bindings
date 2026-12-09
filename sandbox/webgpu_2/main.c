

// gcc main.c -o main -lglfw -lwebgpu_dawn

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

*/

// gcc main.c -o main -lglfw -lwebgpu_dawn

#define GLFW_EXPOSE_NATIVE_X11
#define GLFW_EXPOSE_NATIVE_WAYLAND

#include <stdio.h>
#include <stdlib.h>
#include <assert.h>

#include <webgpu/webgpu.h>
#include <GLFW/glfw3.h>
#include <GLFW/glfw3native.h>

// Vertex-Shader empfängt jetzt echte Attribute über @location(0) und @location(1)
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
    WGPUInstance instance;
    WGPUSurface surface;
    WGPUAdapter adapter;
    WGPUDevice device;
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

int main(void) {
    if (!glfwInit()) return 1;

    struct App app = {0};
    app.instance = wgpuCreateInstance(NULL);
    assert(app.instance);

    glfwWindowHint(GLFW_CLIENT_API, GLFW_NO_API);
    GLFWwindow *window = glfwCreateWindow(800, 600, "WebGPU pur in C - Vertex Buffer", NULL, NULL);
    assert(window);

    glfwSetWindowUserPointer(window, &app);
    glfwSetFramebufferSizeCallback(window, on_resize);

    if (glfwGetX11Display() != NULL) {
        WGPUSurfaceSourceXlibWindow x11 = {
            .chain = { .sType = WGPUSType_SurfaceSourceXlibWindow },
            .display = glfwGetX11Display(),
            .window = glfwGetX11Window(window),
        };
        app.surface = wgpuInstanceCreateSurface(app.instance, &(WGPUSurfaceDescriptor){
            .nextInChain = (WGPUChainedStruct *)&x11,
        });
    }
    assert(app.surface);

    wgpuInstanceRequestAdapter(app.instance,
        &(WGPURequestAdapterOptions){ .compatibleSurface = app.surface },
        (WGPURequestAdapterCallbackInfo){
            .mode = WGPUCallbackMode_AllowSpontaneous,
            .callback = on_adapter,
            .userdata1 = &app
        });
    while (!app.adapter) wgpuInstanceProcessEvents(app.instance);


    // Adapter-Infos (GPU-Name und aktives Backend) abfragen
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
    while (!app.device) wgpuInstanceProcessEvents(app.instance);

    WGPUQueue queue = wgpuDeviceGetQueue(app.device);

    // 1. Vertex-Daten im C-Speicher (X, Y, R, G, B pro Eckpunkt)
    static const float vertices[] = {
         0.0f,  0.5f,   1.0f, 0.0f, 0.0f, // Oben (Rot)
        -0.5f, -0.5f,   0.0f, 1.0f, 0.0f, // Unten links (Grün)
         0.5f, -0.5f,   0.0f, 0.0f, 1.0f, // Unten rechts (Blau)
    };

    // 2. GPU-Vertex-Buffer anlegen und Daten hochladen
    WGPUBuffer vertexBuffer = wgpuDeviceCreateBuffer(app.device, &(WGPUBufferDescriptor){
        .usage = WGPUBufferUsage_Vertex | WGPUBufferUsage_CopyDst,
        .size = sizeof(vertices),
    });
    assert(vertexBuffer);
    wgpuQueueWriteBuffer(queue, vertexBuffer, 0, vertices, sizeof(vertices));

    // 3. Layout der Vertex-Attribute beschreiben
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
    WGPURenderPipeline pipeline = wgpuDeviceCreateRenderPipeline(app.device, &(WGPURenderPipelineDescriptor){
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
    assert(pipeline);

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

    // Render-Schleife
    while (!glfwWindowShouldClose(window)) {
        glfwPollEvents();

        WGPUSurfaceTexture tex;
        wgpuSurfaceGetCurrentTexture(app.surface, &tex);
        if (tex.status != WGPUSurfaceGetCurrentTextureStatus_SuccessOptimal &&
            tex.status != WGPUSurfaceGetCurrentTextureStatus_SuccessSuboptimal) {
            if (tex.texture) wgpuTextureRelease(tex.texture);
            continue;
        }

        WGPUTextureView view = wgpuTextureCreateView(tex.texture, NULL);
        WGPUCommandEncoder encoder = wgpuDeviceCreateCommandEncoder(app.device, NULL);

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

        wgpuRenderPassEncoderSetPipeline(pass, pipeline);
        // 4. Vertex-Buffer an Slot 0 binden
        wgpuRenderPassEncoderSetVertexBuffer(pass, 0, vertexBuffer, 0, sizeof(vertices));
        wgpuRenderPassEncoderDraw(pass, 3, 1, 0, 0);
        wgpuRenderPassEncoderEnd(pass);
        wgpuRenderPassEncoderRelease(pass);

        WGPUCommandBuffer cmd = wgpuCommandEncoderFinish(encoder, NULL);
        wgpuQueueSubmit(queue, 1, &cmd);
        wgpuSurfacePresent(app.surface);

        wgpuCommandBufferRelease(cmd);
        wgpuCommandEncoderRelease(encoder);
        wgpuTextureViewRelease(view);
        wgpuTextureRelease(tex.texture);
    }

    // Aufräumen (inklusive Vertex-Buffer)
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
    return 0;
}

