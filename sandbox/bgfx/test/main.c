// Linux:   gcc main.c -o main -lbgfx-shared-libRelease -lglfw -lm
// Windows: gcc main.c -o main.exe -lbgfx-shared-libRelease -lglfw3 -lgdi32 -lm

#include <math.h>
#include <stdbool.h>
#include <stdint.h>
#include <stdio.h>

#if defined(_WIN32)
#   define GLFW_EXPOSE_NATIVE_WIN32
#else
#   define GLFW_EXPOSE_NATIVE_X11
#endif
#include <GLFW/glfw3.h>
#include <GLFW/glfw3native.h>

#include <bgfx/c99/bgfx.h>

typedef struct {
    float x, y, z;
    uint8_t r, g, b, a;
} Vertex;

static const Vertex s_tri_vertices[3] = {
    {  0.0f,  0.6f, 0.0f, 255,   0,   0, 255 },
    {  0.6f, -0.5f, 0.0f,   0, 255,   0, 255 },
    { -0.6f, -0.5f, 0.0f,   0,   0, 255, 255 },
};

static const char* shader_profile_for(bgfx_renderer_type_t renderer) {
    switch (renderer) {
        case BGFX_RENDERER_TYPE_VULKAN:
            return "spirv";
        case BGFX_RENDERER_TYPE_WEBGPU:
            return "wgsl";
        case BGFX_RENDERER_TYPE_DIRECT3D11:
        case BGFX_RENDERER_TYPE_DIRECT3D12:
            return "s_5_0";
        case BGFX_RENDERER_TYPE_METAL:
            return "metal";
        case BGFX_RENDERER_TYPE_OPENGLES:
            return "300_es";
        case BGFX_RENDERER_TYPE_OPENGL:
        default:
            return "430";
    }
}

static bgfx_shader_handle_t load_shader(const char* path) {
    bgfx_shader_handle_t invalid = BGFX_INVALID_HANDLE;
    FILE* f = fopen(path, "rb");
    if (!f) {
        fprintf(stderr, "Shader nicht gefunden: %s\n", path);
        return invalid;
    }

    fseek(f, 0, SEEK_END);
    long sz = ftell(f);
    fseek(f, 0, SEEK_SET);
    if (sz <= 0) {
        fclose(f);
        return invalid;
    }

    const bgfx_memory_t* mem = bgfx_alloc((uint32_t)sz);
    size_t got = fread(mem->data, 1, (size_t)sz, f);
    fclose(f);

    if (got != (size_t)sz) {
        return invalid;
    }
    return bgfx_create_shader(mem);
}

static bgfx_program_handle_t create_tri_program(bgfx_renderer_type_t renderer) {
    const char* profile = shader_profile_for(renderer);
    char vs_path[128];
    char fs_path[128];
    snprintf(vs_path, sizeof(vs_path), "shaders/vs_%s.bin", profile);
    snprintf(fs_path, sizeof(fs_path), "shaders/fs_%s.bin", profile);

    bgfx_shader_handle_t vsh = load_shader(vs_path);
    bgfx_shader_handle_t fsh = load_shader(fs_path);
    return bgfx_create_program(vsh, fsh, true);
}

int main(void) {
    int width = 800;
    int height = 600;

    if (!glfwInit()) {
        return 1;
    }

    glfwWindowHint(GLFW_CLIENT_API, GLFW_NO_API);
    GLFWwindow* window = glfwCreateWindow(width, height, "bgfx C99 + GLFW (.bin Shader)", NULL, NULL);
    if (!window) {
        glfwTerminate();
        return 1;
    }

    bgfx_init_t init;
    bgfx_init_ctor(&init);
    init.type = BGFX_RENDERER_TYPE_COUNT;

#if defined(_WIN32)
    init.swapChain.ndt = NULL;
    init.swapChain.nwh = glfwGetWin32Window(window);
#else
    init.swapChain.ndt = glfwGetX11Display();
    init.swapChain.nwh = (void*)(uintptr_t)glfwGetX11Window(window);
#endif
    init.swapChain.width = (uint32_t)width;
    init.swapChain.height = (uint32_t)height;

    if (!bgfx_init(&init)) {
        glfwDestroyWindow(window);
        glfwTerminate();
        return 1;
    }

    bgfx_reset(BGFX_RESET_VSYNC, &init.swapChain);

    bgfx_renderer_type_t renderer = bgfx_get_renderer_type();
    printf("Aktives Backend: %s\n", bgfx_get_renderer_name(renderer));

    bgfx_program_handle_t prog = create_tri_program(renderer);

    bgfx_vertex_layout_t layout;
    bgfx_vertex_layout_begin(&layout, renderer);
    bgfx_vertex_layout_add(&layout, BGFX_ATTRIB_POSITION, 3, BGFX_ATTRIB_TYPE_FLOAT, false, false);
    bgfx_vertex_layout_add(&layout, BGFX_ATTRIB_COLOR0,   4, BGFX_ATTRIB_TYPE_UINT8, true,  false);
    bgfx_vertex_layout_end(&layout);

    bgfx_vertex_buffer_handle_t vbh = bgfx_create_vertex_buffer(
        bgfx_make_ref(s_tri_vertices, sizeof(s_tri_vertices)),
        &layout,
        BGFX_BUFFER_NONE
    );

    bgfx_set_view_clear(0, BGFX_CLEAR_COLOR | BGFX_CLEAR_DEPTH, 0x303030ff, 1.0f, 0);

    float angle = 0.0f;

    while (!glfwWindowShouldClose(window)) {
        glfwPollEvents();

        int fb_w = width;
        int fb_h = height;
        glfwGetFramebufferSize(window, &fb_w, &fb_h);
        if (fb_w != width || fb_h != height) {
            width = fb_w;
            height = fb_h;
            init.swapChain.width = (uint32_t)width;
            init.swapChain.height = (uint32_t)height;
            bgfx_reset(BGFX_RESET_VSYNC, &init.swapChain);
        }

        bgfx_set_view_rect(0, 0, 0, (uint16_t)width, (uint16_t)height, 0.0f, 1.0f);

        float c = cosf(angle);
        float s = sinf(angle);
        float rot[16] = {
             c,    s,    0.0f, 0.0f,
            -s,    c,    0.0f, 0.0f,
             0.0f, 0.0f, 1.0f, 0.0f,
             0.0f, 0.0f, 0.0f, 1.0f
        };
        angle += 0.02f;

        bgfx_set_transform(rot, 1);
        bgfx_set_vertex_buffer(0, vbh, 0, 3);
        bgfx_set_state(BGFX_STATE_WRITE_RGB | BGFX_STATE_WRITE_A, 0);
        bgfx_submit(0, prog, 0, BGFX_DISCARD_ALL);

        bgfx_frame(false);
    }

    bgfx_destroy_vertex_buffer(vbh);
    bgfx_destroy_program(prog);
    bgfx_shutdown();
    glfwDestroyWindow(window);
    glfwTerminate();
    return 0;
}
