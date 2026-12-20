unit fp_libfive;

interface

const
  {$IFDEF Linux}
  libfive = 'five';
  libfive_stdlib = 'five-stdlib';
  {$ENDIF}

  {$IFDEF Windows}
  libfive = 'five.dll';
  libfive_stdlib = 'five-stdlib.dll';
  {$ENDIF}

type
  Tuint32_t = uint32;
  Puint32_t = ^Tuint32_t;

  Tint32_t = int32;
  Pint32_t = ^Tint32_t;

  {$IFDEF FPC}
  {$PACKRECORDS C}
  {$ENDIF}

type
  Plibfive_interval = ^Tlibfive_interval;
  Tlibfive_interval = record
    case byte of
      1: (lower, upper: single);
      2: (items: array [0..1] of single);
  end;

  Plibfive_region2 = ^Tlibfive_region2;
  Tlibfive_region2 = record
    case byte of
      1: (X, Y: Tlibfive_interval);
      2: (items: array [0..1] of Tlibfive_interval);
      3: (items2d: array [0..1, 0..1] of single);
  end;

  Plibfive_region3 = ^Tlibfive_region3;
  Tlibfive_region3 = record
    case byte of
      1: (X, Y, Z: Tlibfive_interval);
      2: (items: array [0..2] of Tlibfive_interval);
      3: (items2d: array [0..2, 0..1] of single);
  end;

  Plibfive_vec2 = ^Tlibfive_vec2;
  Tlibfive_vec2 = record
    case byte of
      1: (x, y: single);
      2: (items: array [0..1] of single);
  end;

  Plibfive_vec3 = ^Tlibfive_vec3;
  Tlibfive_vec3 = record
    case byte of
      1: (x, y, z: single);
      2: (items: array [0..2] of single);
  end;

  Plibfive_vec4 = ^Tlibfive_vec4;
  Tlibfive_vec4 = record
    case byte of
      1: (x, y, z, w: single);
      2: (items: array [0..3] of single);
  end;

  Plibfive_tri = ^Tlibfive_tri;
  Tlibfive_tri = record
    case byte of
      1: (a, b, c: Tuint32_t);
      2: (items: array [0..2] of Tuint32_t);
  end;

  Plibfive_contour = ^Tlibfive_contour;
  Tlibfive_contour = record
    pts: Plibfive_vec2;
    count: Tuint32_t;
  end;

  Plibfive_contours = ^Tlibfive_contours;
  Tlibfive_contours = record
    cs: Plibfive_contour;
    count: Tuint32_t;
  end;

  Plibfive_contour3 = ^Tlibfive_contour3;
  Tlibfive_contour3 = record
    pts: Plibfive_vec3;
    count: Tuint32_t;
  end;

  Plibfive_contours3 = ^Tlibfive_contours3;
  Tlibfive_contours3 = record
    cs: Plibfive_contour3;
    count: Tuint32_t;
  end;

  Plibfive_mesh = ^Tlibfive_mesh;
  Tlibfive_mesh = record
    verts: Plibfive_vec3;
    tris: Plibfive_tri;
    tri_count: Tuint32_t;
    vert_count: Tuint32_t;
  end;

  Plibfive_mesh_coords = ^Tlibfive_mesh_coords;
  Tlibfive_mesh_coords = record
    verts: Plibfive_vec3;
    vert_count: Tuint32_t;
    coord_indices: Pint32_t;
    coord_index_count: Tuint32_t;
  end;

  Plibfive_pixels = ^Tlibfive_pixels;
  Tlibfive_pixels = record
    pixels: PBoolean;
    width: Tuint32_t;
    height: Tuint32_t;
  end;

procedure libfive_contours_delete(cs: Plibfive_contours); cdecl; external libfive;
procedure libfive_contours3_delete(cs: Plibfive_contours3); cdecl; external libfive;
procedure libfive_mesh_delete(m: Plibfive_mesh); cdecl; external libfive;
procedure libfive_mesh_coords_delete(m: Plibfive_mesh_coords); cdecl; external libfive;
procedure libfive_pixels_delete(ps: Plibfive_pixels); cdecl; external libfive;
function libfive_opcode_enum(op: Pchar): longint; cdecl; external libfive;
function libfive_opcode_args(op: longint): longint; cdecl; external libfive;

type
  Plibfive_vars = ^Tlibfive_vars;
  Tlibfive_vars = record
    vars: ^pointer;
    values: Psingle;
    size: Tuint32_t;
  end;

procedure libfive_vars_delete(j: Plibfive_vars); cdecl; external libfive;

type
  Plibfive_tree = ^Tlibfive_tree;
  Tlibfive_tree = type Pointer;

  Plibfive_evaluator = ^Tlibfive_evaluator;
  Tlibfive_evaluator = type Pointer;

function libfive_tree_x: Tlibfive_tree; cdecl; external libfive;
function libfive_tree_y: Tlibfive_tree; cdecl; external libfive;
function libfive_tree_z: Tlibfive_tree; cdecl; external libfive;
function libfive_tree_var: Tlibfive_tree; cdecl; external libfive;
function libfive_tree_is_var(t: Tlibfive_tree): Boolean; cdecl; external libfive;
function libfive_tree_const(f: single): Tlibfive_tree; cdecl; external libfive;
function libfive_tree_get_const(t: Tlibfive_tree; success: PBoolean): single; cdecl; external libfive;
function libfive_tree_nullary(op: longint): Tlibfive_tree; cdecl; external libfive;
function libfive_tree_unary(op: longint; a: Tlibfive_tree): Tlibfive_tree; cdecl; external libfive;
function libfive_tree_binary(op: longint; a: Tlibfive_tree; b: Tlibfive_tree): Tlibfive_tree; cdecl; external libfive;
function libfive_tree_id(t: Tlibfive_tree): pointer; cdecl; external libfive;
function libfive_tree_eval_f(t: Tlibfive_tree; p: Tlibfive_vec3): single; cdecl; external libfive;
function libfive_tree_eval_r(t: Tlibfive_tree; r: Tlibfive_region3): Tlibfive_interval; cdecl; external libfive;
function libfive_tree_eval_d(t: Tlibfive_tree; p: Tlibfive_vec3): Tlibfive_vec3; cdecl; external libfive;
procedure libfive_tree_delete(ptr: Tlibfive_tree); cdecl; external libfive;
function libfive_tree_save(ptr: Tlibfive_tree; filename: Pchar): Boolean; cdecl; external libfive;
function libfive_tree_load(filename: Pchar): Tlibfive_tree; cdecl; external libfive;
function libfive_tree_remap(p: Tlibfive_tree; x: Tlibfive_tree; y: Tlibfive_tree; z: Tlibfive_tree): Tlibfive_tree; cdecl; external libfive;
function libfive_tree_optimized(t: Tlibfive_tree): Tlibfive_tree; cdecl; external libfive;
function libfive_tree_print(t: Tlibfive_tree): Pchar; cdecl; external libfive;
procedure libfive_free_str(ptr: Pchar); cdecl; external libfive;

function libfive_tree_render_slice(tree: Tlibfive_tree; R: Tlibfive_region2; z: single; res: single): Plibfive_contours; cdecl; external libfive;
function libfive_tree_render_slice3(tree: Tlibfive_tree; R: Tlibfive_region2; z: single; res: single): Plibfive_contours3; cdecl; external libfive;
procedure libfive_tree_save_slice(tree: Tlibfive_tree; R: Tlibfive_region2; z: single; res: single; f: Pchar); cdecl; external libfive;
function libfive_tree_render_mesh(tree: Tlibfive_tree; R: Tlibfive_region3; res: single): Plibfive_mesh; cdecl; external libfive;
function libfive_tree_render_mesh_st(tree: Tlibfive_tree; R: Tlibfive_region3; res: single): Plibfive_mesh; cdecl; external libfive;
function libfive_tree_render_mesh_coords(tree: Tlibfive_tree; R: Tlibfive_region3; res: single): Plibfive_mesh_coords; cdecl; external libfive;
function libfive_tree_save_mesh(tree: Tlibfive_tree; R: Tlibfive_region3; res: single; f: Pchar): Boolean; cdecl; external libfive;
function libfive_evaluator_save_mesh(evaluator: Tlibfive_evaluator; R: Tlibfive_region3; f: Pchar): Boolean; cdecl; external libfive;
function libfive_tree_save_meshes(trees: Plibfive_tree; R: Tlibfive_region3; res: single; quality: single; f: Pchar): Boolean; cdecl; external libfive;
function libfive_tree_render_pixels(tree: Tlibfive_tree; R: Tlibfive_region2; z: single; res: single): Plibfive_pixels; cdecl; external libfive;
function libfive_tree_evaluator(tree: Tlibfive_tree; vars: Tlibfive_vars): Tlibfive_evaluator; cdecl; external libfive;
function libfive_evaluator_update_vars(eval_tree: Tlibfive_evaluator; vars: Tlibfive_vars): Boolean; cdecl; external libfive;
procedure libfive_evaluator_delete(ptr: Tlibfive_evaluator); cdecl; external libfive;
function libfive_git_version: Pchar; cdecl; external libfive;
function libfive_git_revision: Pchar; cdecl; external libfive;
function libfive_git_branch: Pchar; cdecl; external libfive;

// === Konventiert am: 28-11-26 15:53:35 ===

implementation


// wegen "division_by_zero" in den clibs
{$IF defined(CPUX86) or defined(CPUX64)}
{$asmmode intel}
procedure SetMXCSR;
var
  w2: word = 8064;
begin
  asm
           Ldmxcsr w2
  end;
end;
{$ENDIF}

begin
  {$IF defined(CPUX86) or defined(CPUX64)}
  SetMXCSR;
  {$ENDIF}
end.

end.
