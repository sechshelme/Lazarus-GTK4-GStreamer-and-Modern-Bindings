unit shader;

interface

uses
  fp_shaderc;

const
  ShaderSource =
    '#version 450'#10 +

    '#ifdef VERTEX'#10 +
    'layout(location = 0) out vec3 fragColor;'#10 +
    'layout(push_constant) uniform PushConstants {'#10 +
    '    vec4 pos[3];'#10 +
    '    vec4 col[3];'#10 +
    '    float scale;'#10 +
    '} pc;'#10 +

    'void main() {'#10 +
    '    vec2 position = pc.pos[gl_VertexIndex].xy;'#10 +
    '    vec3 color = pc.col[gl_VertexIndex].rgb;'#10 +

    '    vec2 scaledPos = position * pc.scale;'#10 +

    '    gl_Position = vec4(scaledPos, 0.0, 1.0);'#10 +
    '    fragColor = color;'#10 +
    '}'#10 +
    '#endif'#10 +

    '#ifdef FRAGMENT'#10 +
    'layout(location = 0) in vec3 fragColor;'#10 +
    'layout(location = 0) out vec4 outColor;'#10 +

    'void main() {'#10 +
    '    outColor = vec4(fragColor, 1.0);'#10 +
    '}'#10 +
    '#endif';

function PCharToSpriV(kind: Tshaderc_shader_kind; src: pchar): rawbytestring;

implementation

function PCharToSpriV(kind: Tshaderc_shader_kind; src: pchar): rawbytestring;
var
  compiler: Pshaderc_compiler;
  options: Pshaderc_compile_options;
  res: Pshaderc_compilation_result;
  spirv_size: Tsize_t;
  spirv_data: pansichar;
begin
  compiler := shaderc_compiler_initialize;
  options := shaderc_compile_options_initialize;

  case kind of
    shaderc_vertex_shader: begin
      shaderc_compile_options_add_macro_definition(options, 'VERTEX', 6, nil, 0);
    end;
    shaderc_fragment_shader: begin
      shaderc_compile_options_add_macro_definition(options, 'FRAGMENT', 8, nil, 0);
    end;
    shaderc_geometry_shader: begin
      shaderc_compile_options_add_macro_definition(options, 'GEOMETRY', 8, nil, 0);
    end;
    shaderc_compute_shader: begin
      shaderc_compile_options_add_macro_definition(options, 'COMPUTE', 7, nil, 0);
    end;
    shaderc_tess_control_shader: begin
      shaderc_compile_options_add_macro_definition(options, 'TESS_CTRL', 9, nil, 0);
    end;
    shaderc_tess_evaluation_shader: begin
      shaderc_compile_options_add_macro_definition(options, 'TESS_EVAL', 9, nil, 0);
    end;
  end;

  res := shaderc_compile_into_spv(compiler, src, Length(src), kind, 'shader.glsl', 'main', options);
  if shaderc_result_get_compilation_status(res) <> shaderc_compilation_status_success then begin
    WriteLn('Shaderc error: ', shaderc_result_get_error_message(res));
    shaderc_result_release(res);
    shaderc_compile_options_release(options);
    shaderc_compiler_release(compiler);
    exit('');
  end;

  spirv_size := shaderc_result_get_length(res);
  spirv_data := shaderc_result_get_bytes(res);

  SetLength(Result, spirv_size);
  Move(spirv_data[0], Result[1], spirv_size);

  shaderc_result_release(res);
  shaderc_compile_options_release(options);
  shaderc_compiler_release(compiler);
end;

end.
