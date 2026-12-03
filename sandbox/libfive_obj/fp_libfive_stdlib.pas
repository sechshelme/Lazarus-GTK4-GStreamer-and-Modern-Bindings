unit fp_libfive_stdlib;

interface

uses
  fp_libfive;

  {$IFDEF FPC}
  {$PACKRECORDS C}
  {$ENDIF}


type
  Ptvec2 = ^Ttvec2;
  Ttvec2 = record
    x: Tlibfive_tree;
    y: Tlibfive_tree;
  end;

  Ptvec3 = ^Ttvec3;
  Ttvec3 = record
    x: Tlibfive_tree;
    y: Tlibfive_tree;
    z: Tlibfive_tree;
  end;

  Ptfloat = ^Ttfloat;
  Ttfloat = Tlibfive_tree;

function _union(a: Tlibfive_tree; b: Tlibfive_tree): Tlibfive_tree; cdecl; external libfive_stdlib;
function intersection(a: Tlibfive_tree; b: Tlibfive_tree): Tlibfive_tree; cdecl; external libfive_stdlib;
function inverse(a: Tlibfive_tree): Tlibfive_tree; cdecl; external libfive_stdlib;
function difference(a: Tlibfive_tree; b: Tlibfive_tree): Tlibfive_tree; cdecl; external libfive_stdlib;
function offset(a: Tlibfive_tree; o: Ttfloat): Tlibfive_tree; cdecl; external libfive_stdlib;
function clearance(a: Tlibfive_tree; b: Tlibfive_tree; offset: Ttfloat): Tlibfive_tree; cdecl; external libfive_stdlib;
function shell(a: Tlibfive_tree; offset: Ttfloat): Tlibfive_tree; cdecl; external libfive_stdlib;
function blend_expt(a: Tlibfive_tree; b: Tlibfive_tree; m: Ttfloat): Tlibfive_tree; cdecl; external libfive_stdlib;
function blend_expt_unit(a: Tlibfive_tree; b: Tlibfive_tree; m: Ttfloat): Tlibfive_tree; cdecl; external libfive_stdlib;
function blend_rough(a: Tlibfive_tree; b: Tlibfive_tree; m: Ttfloat): Tlibfive_tree; cdecl; external libfive_stdlib;
function blend_difference(a: Tlibfive_tree; b: Tlibfive_tree; m: Ttfloat; o__0: Ttfloat): Tlibfive_tree; cdecl; external libfive_stdlib;
function morph(a: Tlibfive_tree; b: Tlibfive_tree; m: Ttfloat): Tlibfive_tree; cdecl; external libfive_stdlib;
function loft(a: Tlibfive_tree; b: Tlibfive_tree; zmin: Ttfloat; zmax: Ttfloat): Tlibfive_tree; cdecl; external libfive_stdlib;
function loft_between(a: Tlibfive_tree; b: Tlibfive_tree; lower: Ttvec3; upper: Ttvec3): Tlibfive_tree; cdecl; external libfive_stdlib;

function circle(r: Ttfloat; center__0: Ttvec2): Tlibfive_tree; cdecl; external libfive_stdlib;
function ring(ro: Ttfloat; ri: Ttfloat; center__0: Ttvec2): Tlibfive_tree; cdecl; external libfive_stdlib;
function polygon(r: Ttfloat; n: longint; center__0: Ttvec2): Tlibfive_tree; cdecl; external libfive_stdlib;
function rectangle(a: Ttvec2; b: Ttvec2): Tlibfive_tree; cdecl; external libfive_stdlib;
function rounded_rectangle(a: Ttvec2; b: Ttvec2; r: Ttfloat): Tlibfive_tree; cdecl; external libfive_stdlib;
function rectangle_exact(a: Ttvec2; b: Ttvec2): Tlibfive_tree; cdecl; external libfive_stdlib;
function rectangle_centered_exact(size: Ttvec2; center__0: Ttvec2): Tlibfive_tree; cdecl; external libfive_stdlib;
function triangle(a: Ttvec2; b: Ttvec2; c: Ttvec2): Tlibfive_tree; cdecl; external libfive_stdlib;
function box_mitered(a: Ttvec3; b: Ttvec3): Tlibfive_tree; cdecl; external libfive_stdlib;
function box_mitered_centered(size: Ttvec3; center__0: Ttvec3): Tlibfive_tree; cdecl; external libfive_stdlib;
function box_exact_centered(size: Ttvec3; center__0: Ttvec3): Tlibfive_tree; cdecl; external libfive_stdlib;
function box_exact(a: Ttvec3; b: Ttvec3): Tlibfive_tree; cdecl; external libfive_stdlib;
function rounded_box(a: Ttvec3; b: Ttvec3; r: Ttfloat): Tlibfive_tree; cdecl; external libfive_stdlib;
function sphere(radius: Ttfloat; center__0: Ttvec3): Tlibfive_tree; cdecl; external libfive_stdlib;
function half_space(norm: Ttvec3; point__0: Ttvec3): Tlibfive_tree; cdecl; external libfive_stdlib;
(**)  function cylinder_z(r: Ttfloat; h: Ttfloat; base__0: Ttvec3): Tlibfive_tree; cdecl; external libfive_stdlib;
function cone_ang_z(angle: Ttfloat; height: Ttfloat; base__0: Ttvec3): Tlibfive_tree; cdecl; external libfive_stdlib;
function cone_z(radius: Ttfloat; height: Ttfloat; base__0: Ttvec3): Tlibfive_tree; cdecl; external libfive_stdlib;
function pyramid_z(a: Ttvec2; b: Ttvec2; zmin: Ttfloat; height: Ttfloat): Tlibfive_tree; cdecl; external libfive_stdlib;
function torus_z(ro: Ttfloat; ri: Ttfloat; center__0: Ttvec3): Tlibfive_tree; cdecl; external libfive_stdlib;
function gyroid(period: Ttvec3; thickness: Ttfloat): Tlibfive_tree; cdecl; external libfive_stdlib;
function emptiness: Tlibfive_tree; cdecl; external libfive_stdlib;
function array_x(shape: Tlibfive_tree; nx: longint; dx: Ttfloat): Tlibfive_tree; cdecl; external libfive_stdlib;
function array_xy(shape: Tlibfive_tree; nx: longint; ny: longint; delta: Ttvec2): Tlibfive_tree; cdecl; external libfive_stdlib;
function array_xyz(shape: Tlibfive_tree; nx: longint; ny: longint; nz: longint; delta: Ttvec3): Tlibfive_tree; cdecl; external libfive_stdlib;
function array_polar_z(shape: Tlibfive_tree; n: longint; center__0: Ttvec2): Tlibfive_tree; cdecl; external libfive_stdlib;
function extrude_z(t: Tlibfive_tree; zmin: Ttfloat; zmax: Ttfloat): Tlibfive_tree; cdecl; external libfive_stdlib;

function move(t: Tlibfive_tree; offset: Ttvec3): Tlibfive_tree; cdecl; external libfive_stdlib;
function reflect_x(t: Tlibfive_tree; x0__0: Ttfloat): Tlibfive_tree; cdecl; external libfive_stdlib;
function reflect_y(t: Tlibfive_tree; y0__0: Ttfloat): Tlibfive_tree; cdecl; external libfive_stdlib;
function reflect_z(t: Tlibfive_tree; z0__0: Ttfloat): Tlibfive_tree; cdecl; external libfive_stdlib;
function reflect_xy(t: Tlibfive_tree): Tlibfive_tree; cdecl; external libfive_stdlib;
function reflect_yz(t: Tlibfive_tree): Tlibfive_tree; cdecl; external libfive_stdlib;
function reflect_xz(t: Tlibfive_tree): Tlibfive_tree; cdecl; external libfive_stdlib;
function symmetric_x(t: Tlibfive_tree): Tlibfive_tree; cdecl; external libfive_stdlib;
function symmetric_y(t: Tlibfive_tree): Tlibfive_tree; cdecl; external libfive_stdlib;
function symmetric_z(t: Tlibfive_tree): Tlibfive_tree; cdecl; external libfive_stdlib;
function scale_x(t: Tlibfive_tree; sx: Ttfloat; x0__0: Ttfloat): Tlibfive_tree; cdecl; external libfive_stdlib;
function scale_y(t: Tlibfive_tree; sy: Ttfloat; y0__0: Ttfloat): Tlibfive_tree; cdecl; external libfive_stdlib;
function scale_z(t: Tlibfive_tree; sz: Ttfloat; z0__0: Ttfloat): Tlibfive_tree; cdecl; external libfive_stdlib;
function scale_xyz(t: Tlibfive_tree; s: Ttvec3; center__0: Ttvec3): Tlibfive_tree; cdecl; external libfive_stdlib;
function rotate_x(t: Tlibfive_tree; angle: Ttfloat; center__0: Ttvec3): Tlibfive_tree; cdecl; external libfive_stdlib;
(**)function rotate_y(t: Tlibfive_tree; angle: Ttfloat; center__0: Ttvec3): Tlibfive_tree; cdecl; external libfive_stdlib;
function rotate_z(t: Tlibfive_tree; angle: Ttfloat; center__0: Ttvec3): Tlibfive_tree; cdecl; external libfive_stdlib;
function taper_x_y(shape: Tlibfive_tree; base: Ttvec2; h: Ttfloat; scale: Ttfloat; base_scale__1: Ttfloat): Tlibfive_tree; cdecl; external libfive_stdlib;
function taper_xy_z(shape: Tlibfive_tree; base: Ttvec3; height: Ttfloat; scale: Ttfloat; base_scale__1: Ttfloat): Tlibfive_tree; cdecl; external libfive_stdlib;
function shear_x_y(t: Tlibfive_tree; base: Ttvec2; height: Ttfloat; offset: Ttfloat; base_offset__0: Ttfloat): Tlibfive_tree; cdecl; external libfive_stdlib;
function repel(shape: Tlibfive_tree; locus: Ttvec3; radius: Ttfloat; exaggerate__1: Ttfloat): Tlibfive_tree; cdecl; external libfive_stdlib;
function repel_x(shape: Tlibfive_tree; locus: Ttvec3; radius: Ttfloat; exaggerate__1: Ttfloat): Tlibfive_tree; cdecl; external libfive_stdlib;
function repel_y(shape: Tlibfive_tree; locus: Ttvec3; radius: Ttfloat; exaggerate__1: Ttfloat): Tlibfive_tree; cdecl; external libfive_stdlib;
function repel_z(shape: Tlibfive_tree; locus: Ttvec3; radius: Ttfloat; exaggerate__1: Ttfloat): Tlibfive_tree; cdecl; external libfive_stdlib;
function repel_xy(shape: Tlibfive_tree; locus: Ttvec3; radius: Ttfloat; exaggerate__1: Ttfloat): Tlibfive_tree; cdecl; external libfive_stdlib;
function repel_yz(shape: Tlibfive_tree; locus: Ttvec3; radius: Ttfloat; exaggerate__1: Ttfloat): Tlibfive_tree; cdecl; external libfive_stdlib;
function repel_xz(shape: Tlibfive_tree; locus: Ttvec3; radius: Ttfloat; exaggerate__1: Ttfloat): Tlibfive_tree; cdecl; external libfive_stdlib;
function attract(shape: Tlibfive_tree; locus: Ttvec3; radius: Ttfloat; exaggerate__1: Ttfloat): Tlibfive_tree; cdecl; external libfive_stdlib;
function attract_x(shape: Tlibfive_tree; locus: Ttvec3; radius: Ttfloat; exaggerate__1: Ttfloat): Tlibfive_tree; cdecl; external libfive_stdlib;
function attract_y(shape: Tlibfive_tree; locus: Ttvec3; radius: Ttfloat; exaggerate__1: Ttfloat): Tlibfive_tree; cdecl; external libfive_stdlib;
function attract_z(shape: Tlibfive_tree; locus: Ttvec3; radius: Ttfloat; exaggerate__1: Ttfloat): Tlibfive_tree; cdecl; external libfive_stdlib;
function attract_xy(shape: Tlibfive_tree; locus: Ttvec3; radius: Ttfloat; exaggerate__1: Ttfloat): Tlibfive_tree; cdecl; external libfive_stdlib;
function attract_yz(shape: Tlibfive_tree; locus: Ttvec3; radius: Ttfloat; exaggerate__1: Ttfloat): Tlibfive_tree; cdecl; external libfive_stdlib;
function attract_xz(shape: Tlibfive_tree; locus: Ttvec3; radius: Ttfloat; exaggerate__1: Ttfloat): Tlibfive_tree; cdecl; external libfive_stdlib;
function revolve_y(shape: Tlibfive_tree; x0__0: Ttfloat): Tlibfive_tree; cdecl; external libfive_stdlib;
function twirl_x(shape: Tlibfive_tree; amount: Ttfloat; radius: Ttfloat; center__0: Ttvec3): Tlibfive_tree; cdecl; external libfive_stdlib;
function twirl_axis_x(shape: Tlibfive_tree; amount: Ttfloat; radius: Ttfloat; center__0: Ttvec3): Tlibfive_tree; cdecl; external libfive_stdlib;
function twirl_y(shape: Tlibfive_tree; amount: Ttfloat; radius: Ttfloat; center__0: Ttvec3): Tlibfive_tree; cdecl; external libfive_stdlib;
function twirl_axis_y(shape: Tlibfive_tree; amount: Ttfloat; radius: Ttfloat; center__0: Ttvec3): Tlibfive_tree; cdecl; external libfive_stdlib;
function twirl_z(shape: Tlibfive_tree; amount: Ttfloat; radius: Ttfloat; center__0: Ttvec3): Tlibfive_tree; cdecl; external libfive_stdlib;
function twirl_axis_z(shape: Tlibfive_tree; amount: Ttfloat; radius: Ttfloat; center__0: Ttvec3): Tlibfive_tree; cdecl; external libfive_stdlib;

function text(txt: Pchar; pos__0: Ttvec2): Tlibfive_tree; cdecl; external libfive_stdlib;

// === Konventiert am: 28-11-26 15:53:38 ===


function v1(x: single): Tlibfive_tree;
function v2(x, y: single): Ttvec2;
function v3(x, y, z: single): Ttvec3;

implementation

function v1(x: single): Tlibfive_tree;
begin
  Result := libfive_tree_const(x);
end;

function v2(x, y: single): Ttvec2;
begin
  Result.x := libfive_tree_const(x);
  Result.y := libfive_tree_const(y);
end;

function v3(x, y, z: single): Ttvec3;
begin
  Result.x := libfive_tree_const(x);
  Result.y := libfive_tree_const(y);
  Result.z := libfive_tree_const(z);
end;

end.
