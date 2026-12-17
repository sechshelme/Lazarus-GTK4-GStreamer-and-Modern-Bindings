
// gcc main.c -o main -lbgfx-shared-libRelease -lX11 -lm
// ./demo


// Linux:   gcc main.c -o main -lbgfx-shared-libRelease -lglfw -lm
// Windows: gcc main.c -o main.exe -lbgfx-shared-libRelease -lglfw3 -lgdi32 -lm

#include <math.h>
#include <stdbool.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>


#if defined(_WIN32)
#   define GLFW_EXPOSE_NATIVE_WIN32
#else
#   define GLFW_EXPOSE_NATIVE_X11
#endif
#include <GLFW/glfw3.h>
#include <GLFW/glfw3native.h>

#include <bgfx/c99/bgfx.h>

#if defined(_WIN32)
#   define BGFX_ROOT   "C:/bgfx"
#   define SHADERC_BIN BGFX_ROOT "/.build/win64_mingw-gcc/bin/shadercRelease.exe"
#   define SHADERC_INC BGFX_ROOT "/src"
#   define TMP_DIR     "."
#   define SHADERC_PLATFORM "windows"
#else
#   define BGFX_ROOT   "/home/tux/Schreibtisch/von_Git/bgfx/bgfx"
#   define SHADERC_BIN BGFX_ROOT "/.build/linux64_gcc/bin/shadercRelease"
#   define SHADERC_INC BGFX_ROOT "/src"
#   define TMP_DIR     "/tmp"
#   define SHADERC_PLATFORM "linux"
#endif

static const char* s_shader_all_in_one =
    "/*VARYING\n"
    "vec4 v_color0 : COLOR0 = vec4(1.0, 0.0, 0.0, 1.0);\n"
    "vec3 a_position : POSITION;\n"
    "vec4 a_color0   : COLOR0;\n"
    "END_VARYING*/\n"

    "#if defined(STAGE_VS)\n"
    "$input a_position, a_color0\n"
    "$output v_color0\n"
    "#include <bgfx_shader.sh>\n"
    "void main() {\n"
    "    gl_Position = mul(u_modelViewProj, vec4(a_position, 1.0));\n"
    "    v_color0 = a_color0;\n"
    "}\n"

    "#elif defined(STAGE_FS)\n"
    "$input v_color0\n"
    "#include <bgfx_shader.sh>\n"
    "void main() {\n"
    "    gl_FragColor = v_color0;\n"
    "}\n"
    "#endif\n";


typedef struct {
    float x, y, z;
    uint8_t r, g, b, a;
} Vertex;

static const Vertex s_tri_vertices[3] = {
    {  0.0f,  0.6f, 0.0f, 255,   0,   0, 255 },
    {  0.6f, -0.5f, 0.0f,   0, 255,   0, 255 },
    { -0.6f, -0.5f, 0.0f,   0,   0, 255, 255 },
};

static bool write_text_file(const char* path, const char* text) {
    FILE* f = fopen(path, "wb");
    if (!f) {
        return false;
    }
    bool ok = (fputs(text, f) != EOF);
    fclose(f);
    return ok;
}

static bgfx_shader_handle_t compile_inline_shader(
    const char* stage,
    const char* profile,
    const char* src
) {
    bgfx_shader_handle_t invalid = BGFX_INVALID_HANDLE;
    const char* var_path = TMP_DIR "/bgfx_inline_varying.def.sc";
    const char* src_path = TMP_DIR "/bgfx_inline_shader.sc";
    const char* bin_path = TMP_DIR "/bgfx_inline_shader.bin";

    const char* var_start = strstr(src, "/*VARYING\n");
    const char* var_end = var_start ? strstr(var_start, "END_VARYING*/") : NULL;
    if (!var_start || !var_end) {
        return invalid;
    }
    var_start += strlen("/*VARYING\n");

    FILE* vf = fopen(var_path, "wb");
    if (!vf) {
        return invalid;
    }
    size_t var_len = (size_t)(var_end - var_start);
    bool var_ok = (fwrite(var_start, 1, var_len, vf) == var_len);
    fclose(vf);

    if (!var_ok || !write_text_file(src_path, src)) {
        return invalid;
    }

    const char* stage_define = (stage[0] == 'v') ? "STAGE_VS" : "STAGE_FS";

    char cmd[1024];
    snprintf(
        cmd, sizeof(cmd),
        "\"%s\" -f \"%s\" -o \"%s\" --type %s --define %s --platform %s --profile %s -i \"%s\" --varyingdef \"%s\"",
        SHADERC_BIN, src_path, bin_path, stage, stage_define, SHADERC_PLATFORM, profile, SHADERC_INC, var_path
    );
    if (system(cmd) != 0) {
        return invalid;
    }

    FILE* f = fopen(bin_path, "rb");
    if (!f) {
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
    remove(src_path);
    remove(bin_path);
    remove(var_path);

    if (got != (size_t)sz) {
        return invalid;
    }
    return bgfx_create_shader(mem);
}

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

int main(void) {
    int width = 800;
    int height = 600;

    if (!glfwInit()) {
        return 1;
    }

    glfwWindowHint(GLFW_CLIENT_API, GLFW_NO_API);
    GLFWwindow* window = glfwCreateWindow(width, height, "bgfx C99 + GLFW", NULL, NULL);
    if (!window) {
        glfwTerminate();
        return 1;
    }

    bgfx_init_t init;
    bgfx_init_ctor(&init);
//    init.type = BGFX_RENDERER_TYPE_COUNT;

//init.type = BGFX_RENDERER_TYPE_WEBGPU;
    init.type = BGFX_RENDERER_TYPE_OPENGL;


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

    bgfx_shader_handle_t vsh = compile_inline_shader("v", shader_profile_for(renderer), s_shader_all_in_one);
    bgfx_shader_handle_t fsh = compile_inline_shader("f", shader_profile_for(renderer), s_shader_all_in_one);
    bgfx_program_handle_t prog = bgfx_create_program(vsh, fsh, true);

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

