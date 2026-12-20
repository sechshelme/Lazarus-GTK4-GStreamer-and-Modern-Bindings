
/*
Linux: 
gcc main.c -o main -lglfw -lGLESv2


Emscripten:
emcc main.c -o index.html -Oz -sUSE_GLFW=3 -sUSE_WEBGL2=1 -sSINGLE_FILE=1

Emscripten ohne Rahmen:
emcc main.c -o index.html -Oz -sUSE_GLFW=3 -sUSE_WEBGL2=1 -sSINGLE_FILE=1 --shell-file shell.html

*/


// python3 -m http.server 8000

#include <stdio.h>
#include <stdlib.h>

#ifdef __EMSCRIPTEN__
    #include <emscripten/emscripten.h>
    #include <GLES3/gl3.h>
#else
    #define GLFW_INCLUDE_ES3
#endif

#include <GLFW/glfw3.h>

// GLSL ES 3.00 Shader (funktioniert 1:1 auf Desktop-Linux und in WebGL 2)
static const char *vs_source =
    "#version 300 es\n"
    "layout(location = 0) in vec2 pos;\n"
    "layout(location = 1) in vec3 color;\n"
    "out vec3 v_color;\n"
    "void main() {\n"
    "    gl_Position = vec4(pos, 0.0, 1.0);\n"
    "    v_color = color;\n"
    "}\n";

static const char *fs_source =
    "#version 300 es\n"
    "precision mediump float;\n"
    "in vec3 v_color;\n"
    "out vec4 fragColor;\n"
    "void main() {\n"
    "    fragColor = vec4(v_color, 1.0);\n"
    "}\n";

struct App {
    GLFWwindow *window;
    GLuint program;
    GLuint vao;
};

static GLuint compile_shader(GLenum type, const char *src) {
    GLuint shader = glCreateShader(type);
    glShaderSource(shader, 1, &src, NULL);
    glCompileShader(shader);

    GLint ok = 0;
    glGetShaderiv(shader, GL_COMPILE_STATUS, &ok);
    if (!ok) {
        char log[512];
        glGetShaderInfoLog(shader, sizeof(log), NULL, log);
        fprintf(stderr, "Shader-Fehler: %s\n", log);
    }
    return shader;
}

static void on_resize(GLFWwindow *window, int width, int height) {
    (void)window;
    glViewport(0, 0, width, height);
}

static void main_loop(void *userdata) {
    struct App *app = (struct App *)userdata;
    glfwPollEvents();

    // Dunkelvioletter Hintergrund wie in deinem WebGPU-Beispiel
    glClearColor(0.05f, 0.00f, 0.10f, 1.0f);
    glClear(GL_COLOR_BUFFER_BIT);

    glUseProgram(app->program);
    glBindVertexArray(app->vao);
    glDrawArrays(GL_TRIANGLES, 0, 3);

    glfwSwapBuffers(app->window);
}

int main(void) {
    if (!glfwInit()) return 1;

    // OpenGL ES 3.0 Kontext anfordern (entspricht exakt WebGL 2)
    glfwWindowHint(GLFW_CLIENT_API, GLFW_OPENGL_ES_API);
    glfwWindowHint(GLFW_CONTEXT_VERSION_MAJOR, 3);
    glfwWindowHint(GLFW_CONTEXT_VERSION_MINOR, 0);

    struct App app = {0};
    app.window = glfwCreateWindow(800, 600, "OpenGL ES 3.0 / WebGL 2 in C", NULL, NULL);
    if (!app.window) {
        glfwTerminate();
        return 1;
    }

    glfwMakeContextCurrent(app.window);
    glfwSetFramebufferSizeCallback(app.window, on_resize);

    printf("GPU: %s | Version: %s\n", glGetString(GL_RENDERER), glGetString(GL_VERSION));

    // Shader bauen und linken
    GLuint vs = compile_shader(GL_VERTEX_SHADER, vs_source);
    GLuint fs = compile_shader(GL_FRAGMENT_SHADER, fs_source);
    app.program = glCreateProgram();
    glAttachShader(app.program, vs);
    glAttachShader(app.program, fs);
    glLinkProgram(app.program);
    glDeleteShader(vs);
    glDeleteShader(fs);

    // Exakt dieselben Vertex-Daten wie in deinem WebGPU-Programm
    static const float vertices[] = {
         0.0f,  0.5f,   1.0f, 0.0f, 0.0f,
        -0.5f, -0.5f,   0.0f, 1.0f, 0.0f,
         0.5f, -0.5f,   0.0f, 0.0f, 1.0f,
    };

    GLuint vbo;
    glGenVertexArrays(1, &app.vao);
    glGenBuffers(1, &vbo);

    glBindVertexArray(app.vao);
    glBindBuffer(GL_ARRAY_BUFFER, vbo);
    glBufferData(GL_ARRAY_BUFFER, sizeof(vertices), vertices, GL_STATIC_DRAW);

    // Position (Location 0)
    glVertexAttribPointer(0, 2, GL_FLOAT, GL_FALSE, 5 * sizeof(float), (void *)0);
    glEnableVertexAttribArray(0);

    // Farbe (Location 1)
    glVertexAttribPointer(1, 3, GL_FLOAT, GL_FALSE, 5 * sizeof(float), (void *)(2 * sizeof(float)));
    glEnableVertexAttribArray(1);

#ifdef __EMSCRIPTEN__
    emscripten_set_main_loop_arg(main_loop, &app, 0, 1);
#else
    while (!glfwWindowShouldClose(app.window)) {
        main_loop(&app);
    }

    glDeleteVertexArrays(1, &app.vao);
    glDeleteBuffers(1, &vbo);
    glDeleteProgram(app.program);
    glfwDestroyWindow(app.window);
    glfwTerminate();
#endif
    return 0;
}

