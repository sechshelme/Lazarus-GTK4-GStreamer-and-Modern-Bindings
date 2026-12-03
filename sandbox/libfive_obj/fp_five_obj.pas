unit fp_five_obj;

{$mode ObjFPC}{$H+}

interface

uses
  fp_libfive, fp_libfive_stdlib;

type
  TVertex2f = array[0..1] of single;
  TVertex3f = array[0..2] of single;

  { TFiveClass }

  TFiveClass = class(TObject)
  private
    Fobj: Tlibfive_tree;
    function ToTvec2(const v: TVertex2f): Ttvec2;
    function ToTvec3(const v: TVertex3f): Ttvec3;
    procedure FreeTvec2(var v: Ttvec2);
    procedure FreeTvec3(var v: Ttvec3);
  public
    property obj: Tlibfive_tree read Fobj;
    destructor Destroy; override;

    // --- Kernfunktionen & Eigene Formeln (aus fp_libfive) ---
    constructor five_tree_x;
    constructor five_tree_y;
    constructor five_tree_z;
    constructor five_tree_var;
    constructor five_tree_const(f: single);
    constructor five_tree_nullary(op: longint);
    constructor five_tree_unary(op: longint; a: TFiveClass; clean: boolean);
    constructor five_tree_binary(op: longint; a, b: TFiveClass; cleanA, cleanB: boolean);
    constructor five_tree_load(const filename: string);
    constructor five_tree_remap(p, x, y, z: TFiveClass; cleanP, cleanX, cleanY, cleanZ: boolean);
    constructor five_tree_optimized(t: TFiveClass; clean: boolean);

    // --- Auswertung, Export & Dateioperationen (aus fp_libfive) ---
    function is_var: boolean;
    function get_const(out success: boolean): single;
    function id: Pointer;
    function eval_f(p: Tlibfive_vec3): single;
    function eval_r(r: Tlibfive_region3): Tlibfive_interval;
    function eval_d(p: Tlibfive_vec3): Tlibfive_vec3;
    function save_tree(const filename: string): boolean;
    function print_tree: string;

    function render_slice(R: Tlibfive_region2; z, res: single): Plibfive_contours;
    function render_slice3(R: Tlibfive_region2; z, res: single): Plibfive_contours3;
    procedure save_slice(R: Tlibfive_region2; z, res: single; const filename: string);
    function render_mesh(R: Tlibfive_region3; res: single): Plibfive_mesh;
    function render_mesh_st(R: Tlibfive_region3; res: single): Plibfive_mesh;
    function render_mesh_coords(R: Tlibfive_region3; res: single): Plibfive_mesh_coords;
    function save_mesh(R: Tlibfive_region3; res: single; const filename: string): boolean;
    function render_pixels(R: Tlibfive_region2; z, res: single): Plibfive_pixels;

    // --- CSG & Kombinationen (aus fp_libfive_stdlib) ---
    constructor five_union(a, b: TFiveClass; cleanA, cleanB: boolean);
    constructor five_intersection(a, b: TFiveClass; cleanA, cleanB: boolean);
    constructor five_inverse(a: TFiveClass; clean: boolean);
    constructor five_difference(a, b: TFiveClass; cleanA, cleanB: boolean);
    constructor five_offset(a: TFiveClass; o: single; clean: boolean);
    constructor five_clearance(a, b: TFiveClass; offset: single; cleanA, cleanB: boolean);
    constructor five_shell(a: TFiveClass; offset: single; clean: boolean);
    constructor five_blend_expt(a, b: TFiveClass; m: single; cleanA, cleanB: boolean);
    constructor five_blend_expt_unit(a, b: TFiveClass; m: single; cleanA, cleanB: boolean);
    constructor five_blend_rough(a, b: TFiveClass; m: single; cleanA, cleanB: boolean);
    constructor five_blend_difference(a, b: TFiveClass; m, o__0: single; cleanA, cleanB: boolean);
    constructor five_morph(a, b: TFiveClass; m: single; cleanA, cleanB: boolean);
    constructor five_loft(a, b: TFiveClass; zmin, zmax: single; cleanA, cleanB: boolean);
    constructor five_loft_between(a, b: TFiveClass; lower, upper: TVertex3f; cleanA, cleanB: boolean);

    // --- 2D-Formen ---
    constructor five_circle(r: single; center__0: TVertex2f);
    constructor five_ring(ro, ri: single; center__0: TVertex2f);
    constructor five_polygon(r: single; n: longint; center__0: TVertex2f);
    constructor five_rectangle(a, b: TVertex2f);
    constructor five_rounded_rectangle(a, b: TVertex2f; r: single);
    constructor five_rectangle_exact(a, b: TVertex2f);
    constructor five_rectangle_centered_exact(size, center__0: TVertex2f);
    constructor five_triangle(a, b, c: TVertex2f);

    // --- 3D-Formen & Primitiven ---
    constructor five_box_mitered(a, b: TVertex3f);
    constructor five_box_mitered_centered(size, center__0: TVertex3f);
    constructor five_box_exact_centered(size, center__0: TVertex3f);
    constructor five_box_exact(a, b: TVertex3f);
    constructor five_rounded_box(a, b: TVertex3f; r: single);
    constructor five_sphere(radius: single; center__0: TVertex3f);
    constructor five_half_space(norm, point__0: TVertex3f);
    constructor five_cylinder_z(r, h: single; base__0: TVertex3f);
    constructor five_cone_ang_z(angle, height: single; base__0: TVertex3f);
    constructor five_cone_z(radius, height: single; base__0: TVertex3f);
    constructor five_pyramid_z(a, b: TVertex2f; zmin, height: single);
    constructor five_torus_z(ro, ri: single; center__0: TVertex3f);
    constructor five_gyroid(period: TVertex3f; thickness: single);
    constructor five_emptiness;

    // --- Arrays & Extrusion ---
    constructor five_array_x(shape: TFiveClass; nx: longint; dx: single; clean: boolean);
    constructor five_array_xy(shape: TFiveClass; nx, ny: longint; delta: TVertex2f; clean: boolean);
    constructor five_array_xyz(shape: TFiveClass; nx, ny, nz: longint; delta: TVertex3f; clean: boolean);
    constructor five_array_polar_z(shape: TFiveClass; n: longint; center__0: TVertex2f; clean: boolean);
    constructor five_extrude_z(t: TFiveClass; zmin, zmax: single; clean: boolean);

    // --- Transformationen ---
    constructor five_move(t: TFiveClass; offset: TVertex3f; clean: boolean);
    constructor five_reflect_x(t: TFiveClass; x0__0: single; clean: boolean);
    constructor five_reflect_y(t: TFiveClass; y0__0: single; clean: boolean);
    constructor five_reflect_z(t: TFiveClass; z0__0: single; clean: boolean);
    constructor five_reflect_xy(t: TFiveClass; clean: boolean);
    constructor five_reflect_yz(t: TFiveClass; clean: boolean);
    constructor five_reflect_xz(t: TFiveClass; clean: boolean);
    constructor five_symmetric_x(t: TFiveClass; clean: boolean);
    constructor five_symmetric_y(t: TFiveClass; clean: boolean);
    constructor five_symmetric_z(t: TFiveClass; clean: boolean);
    constructor five_scale_x(t: TFiveClass; sx, x0__0: single; clean: boolean);
    constructor five_scale_y(t: TFiveClass; sy, y0__0: single; clean: boolean);
    constructor five_scale_z(t: TFiveClass; sz, z0__0: single; clean: boolean);
    constructor five_scale_xyz(t: TFiveClass; s, center__0: TVertex3f; clean: boolean);
    constructor five_rotate_x(t: TFiveClass; angle: single; center__0: TVertex3f; clean: boolean);
    constructor five_rotate_y(t: TFiveClass; angle: single; center__0: TVertex3f; clean: boolean);
    constructor five_rotate_z(t: TFiveClass; angle: single; center__0: TVertex3f; clean: boolean);

    // --- Deformationen & Text ---
    constructor five_taper_x_y(shape: TFiveClass; base: TVertex2f; h, scale, base_scale__1: single; clean: boolean);
    constructor five_taper_xy_z(shape: TFiveClass; base: TVertex3f; height, scale, base_scale__1: single; clean: boolean);
    constructor five_shear_x_y(t: TFiveClass; base: TVertex2f; height, offset, base_offset__0: single; clean: boolean);
    constructor five_repel(shape: TFiveClass; locus: TVertex3f; radius, exaggerate__1: single; clean: boolean);
    constructor five_repel_x(shape: TFiveClass; locus: TVertex3f; radius, exaggerate__1: single; clean: boolean);
    constructor five_repel_y(shape: TFiveClass; locus: TVertex3f; radius, exaggerate__1: single; clean: boolean);
    constructor five_repel_z(shape: TFiveClass; locus: TVertex3f; radius, exaggerate__1: single; clean: boolean);
    constructor five_repel_xy(shape: TFiveClass; locus: TVertex3f; radius, exaggerate__1: single; clean: boolean);
    constructor five_repel_yz(shape: TFiveClass; locus: TVertex3f; radius, exaggerate__1: single; clean: boolean);
    constructor five_repel_xz(shape: TFiveClass; locus: TVertex3f; radius, exaggerate__1: single; clean: boolean);
    constructor five_attract(shape: TFiveClass; locus: TVertex3f; radius, exaggerate__1: single; clean: boolean);
    constructor five_attract_x(shape: TFiveClass; locus: TVertex3f; radius, exaggerate__1: single; clean: boolean);
    constructor five_attract_y(shape: TFiveClass; locus: TVertex3f; radius, exaggerate__1: single; clean: boolean);
    constructor five_attract_z(shape: TFiveClass; locus: TVertex3f; radius, exaggerate__1: single; clean: boolean);
    constructor five_attract_xy(shape: TFiveClass; locus: TVertex3f; radius, exaggerate__1: single; clean: boolean);
    constructor five_attract_yz(shape: TFiveClass; locus: TVertex3f; radius, exaggerate__1: single; clean: boolean);
    constructor five_attract_xz(shape: TFiveClass; locus: TVertex3f; radius, exaggerate__1: single; clean: boolean);
    constructor five_revolve_y(shape: TFiveClass; x0__0: single; clean: boolean);
    constructor five_twirl_x(shape: TFiveClass; amount, radius: single; center__0: TVertex3f; clean: boolean);
    constructor five_twirl_axis_x(shape: TFiveClass; amount, radius: single; center__0: TVertex3f; clean: boolean);
    constructor five_twirl_y(shape: TFiveClass; amount, radius: single; center__0: TVertex3f; clean: boolean);
    constructor five_twirl_axis_y(shape: TFiveClass; amount, radius: single; center__0: TVertex3f; clean: boolean);
    constructor five_twirl_z(shape: TFiveClass; amount, radius: single; center__0: TVertex3f; clean: boolean);
    constructor five_twirl_axis_z(shape: TFiveClass; amount, radius: single; center__0: TVertex3f; clean: boolean);
    constructor five_text(txt: PChar; pos__0: TVertex2f);
  end;

type
  { Repräsentiert einen einzelnen Parameter-Eintrag (Variable + aktueller Wert) }
  TFiveVarItem = record
    VarTree: Tlibfive_tree;
    Value: single;
  end;

  { Objektorientierter Wrapper für libfive_evaluator und libfive_vars }
  TFiveEvaluator = class
  private
    FEvaluator: Tlibfive_evaluator;
    FsyncVars: Tlibfive_vars;
    FItems: array of TFiveVarItem;
    FTree: Tlibfive_tree;
    function GetCount: integer;
    function GetValue(Index: integer): single;
    procedure SetValue(Index: integer; AValue: single);
    procedure RebuildVarsStruct;
  public
    { Erstellt den Evaluator für einen Baum und eine Liste von Variablen-Bäumen }
    constructor Create(ATree: Tlibfive_tree; const AVars: array of Tlibfive_tree;
      const AInitialValues: array of single);
    destructor Destroy; override;

    { Aktualisiert einen einzelnen Variablenwert und überträgt ihn an libfive }
    function UpdateVar(Index: integer; AValue: single): boolean; overload;
    function UpdateVar(AVarTree: Tlibfive_tree; AValue: single): boolean; overload;

    { Aktualisiert alle Variablenwerte auf einmal }
    function UpdateAllVars(const AValues: array of single): boolean;

    { Rendert und speichert das aktuelle Mesh direkt als STL-Datei }
    function SaveMesh(const ARegion: Tlibfive_region3; const AFileName: string): boolean;

    property Handle: Tlibfive_evaluator read FEvaluator;
    property Count: integer read GetCount;
    property Values[Index: integer]: single read GetValue write SetValue;
  end;

implementation

{ TFiveClass - Hilfsmethoden }

function TFiveClass.ToTvec2(const v: TVertex2f): Ttvec2;
begin
  Result.x := libfive_tree_const(v[0]);
  Result.y := libfive_tree_const(v[1]);
end;

function TFiveClass.ToTvec3(const v: TVertex3f): Ttvec3;
begin
  Result.x := libfive_tree_const(v[0]);
  Result.y := libfive_tree_const(v[1]);
  Result.z := libfive_tree_const(v[2]);
end;

procedure TFiveClass.FreeTvec2(var v: Ttvec2);
begin
  libfive_tree_delete(v.y);
  libfive_tree_delete(v.x);
end;

procedure TFiveClass.FreeTvec3(var v: Ttvec3);
begin
  libfive_tree_delete(v.z);
  libfive_tree_delete(v.y);
  libfive_tree_delete(v.x);
end;

destructor TFiveClass.Destroy;
begin
  libfive_tree_delete(Fobj);
  inherited Destroy;
end;

{ Kernfunktionen & Eigene Formeln }

constructor TFiveClass.five_tree_x;
begin
  Fobj := libfive_tree_x;
end;

constructor TFiveClass.five_tree_y;
begin
  Fobj := libfive_tree_y;
end;

constructor TFiveClass.five_tree_z;
begin
  Fobj := libfive_tree_z;
end;

constructor TFiveClass.five_tree_var;
begin
  Fobj := libfive_tree_var;
end;

constructor TFiveClass.five_tree_const(f: single);
begin
  Fobj := libfive_tree_const(f);
end;

constructor TFiveClass.five_tree_nullary(op: longint);
begin
  Fobj := libfive_tree_nullary(op);
end;

constructor TFiveClass.five_tree_unary(op: longint; a: TFiveClass; clean: boolean);
begin
  Fobj := libfive_tree_unary(op, a.obj);
  if clean then begin
    a.Free;
  end;
end;

constructor TFiveClass.five_tree_binary(op: longint; a, b: TFiveClass; cleanA, cleanB: boolean);
begin
  Fobj := libfive_tree_binary(op, a.obj, b.obj);
  if cleanA then begin
    a.Free;
  end;
  if cleanB then begin
    b.Free;
  end;
end;

constructor TFiveClass.five_tree_load(const filename: string);
begin
  Fobj := libfive_tree_load(PChar(filename));
end;

constructor TFiveClass.five_tree_remap(p, x, y, z: TFiveClass; cleanP, cleanX, cleanY, cleanZ: boolean);
begin
  Fobj := libfive_tree_remap(p.obj, x.obj, y.obj, z.obj);
  if cleanP then begin
    p.Free;
  end;
  if cleanX then begin
    x.Free;
  end;
  if cleanY then begin
    y.Free;
  end;
  if cleanZ then begin
    z.Free;
  end;
end;

constructor TFiveClass.five_tree_optimized(t: TFiveClass; clean: boolean);
begin
  Fobj := libfive_tree_optimized(t.obj);
  if clean then begin
    t.Free;
  end;
end;

{ Auswertung, Export & Dateioperationen }

function TFiveClass.is_var: boolean;
begin
  Result := libfive_tree_is_var(Fobj);
end;

function TFiveClass.get_const(out success: boolean): single;
begin
  Result := libfive_tree_get_const(Fobj, @success);
end;

function TFiveClass.id: Pointer;
begin
  Result := libfive_tree_id(Fobj);
end;

function TFiveClass.eval_f(p: Tlibfive_vec3): single;
begin
  Result := libfive_tree_eval_f(Fobj, p);
end;

function TFiveClass.eval_r(r: Tlibfive_region3): Tlibfive_interval;
begin
  Result := libfive_tree_eval_r(Fobj, r);
end;

function TFiveClass.eval_d(p: Tlibfive_vec3): Tlibfive_vec3;
begin
  Result := libfive_tree_eval_d(Fobj, p);
end;

function TFiveClass.save_tree(const filename: string): boolean;
begin
  Result := libfive_tree_save(Fobj, PChar(filename));
end;

function TFiveClass.print_tree: string;
var
  pStr: PChar;
begin
  pStr := libfive_tree_print(Fobj);
  if pStr <> nil then begin
    Result := string(pStr);
    libfive_free_str(pStr);
  end else begin
    Result := '';
  end;
end;

function TFiveClass.render_slice(R: Tlibfive_region2; z, res: single): Plibfive_contours;
begin
  Result := libfive_tree_render_slice(Fobj, R, z, res);
end;

function TFiveClass.render_slice3(R: Tlibfive_region2; z, res: single): Plibfive_contours3;
begin
  Result := libfive_tree_render_slice3(Fobj, R, z, res);
end;

procedure TFiveClass.save_slice(R: Tlibfive_region2; z, res: single; const filename: string);
begin
  libfive_tree_save_slice(Fobj, R, z, res, PChar(filename));
end;

function TFiveClass.render_mesh(R: Tlibfive_region3; res: single): Plibfive_mesh;
begin
  Result := libfive_tree_render_mesh(Fobj, R, res);
end;

function TFiveClass.render_mesh_st(R: Tlibfive_region3; res: single): Plibfive_mesh;
begin
  Result := libfive_tree_render_mesh_st(Fobj, R, res);
end;

function TFiveClass.render_mesh_coords(R: Tlibfive_region3; res: single): Plibfive_mesh_coords;
begin
  Result := libfive_tree_render_mesh_coords(Fobj, R, res);
end;

function TFiveClass.save_mesh(R: Tlibfive_region3; res: single; const filename: string): boolean;
begin
  Result := libfive_tree_save_mesh(Fobj, R, res, PChar(filename));
end;

function TFiveClass.render_pixels(R: Tlibfive_region2; z, res: single): Plibfive_pixels;
begin
  Result := libfive_tree_render_pixels(Fobj, R, z, res);
end;

{ CSG & Kombinationen }

constructor TFiveClass.five_union(a, b: TFiveClass; cleanA, cleanB: boolean);
begin
  Fobj := _union(a.obj, b.obj);
  if cleanA then begin
    a.Free;
  end;
  if cleanB then begin
    b.Free;
  end;
end;

constructor TFiveClass.five_intersection(a, b: TFiveClass; cleanA, cleanB: boolean);
begin
  Fobj := intersection(a.obj, b.obj);
  if cleanA then begin
    a.Free;
  end;
  if cleanB then begin
    b.Free;
  end;
end;

constructor TFiveClass.five_inverse(a: TFiveClass; clean: boolean);
begin
  Fobj := inverse(a.obj);
  if clean then begin
    a.Free;
  end;
end;

constructor TFiveClass.five_difference(a, b: TFiveClass; cleanA, cleanB: boolean);
begin
  Fobj := difference(a.obj, b.obj);
  if cleanA then begin
    a.Free;
  end;
  if cleanB then begin
    b.Free;
  end;
end;

constructor TFiveClass.five_offset(a: TFiveClass; o: single; clean: boolean);
var
  to_: Ttfloat;
begin
  to_ := libfive_tree_const(o);
  Fobj := offset(a.obj, to_);
  libfive_tree_delete(to_);
  if clean then begin
    a.Free;
  end;
end;

constructor TFiveClass.five_clearance(a, b: TFiveClass; offset: single; cleanA, cleanB: boolean);
var
  toffset: Ttfloat;
begin
  toffset := libfive_tree_const(offset);
  Fobj := clearance(a.obj, b.obj, toffset);
  libfive_tree_delete(toffset);
  if cleanA then begin
    a.Free;
  end;
  if cleanB then begin
    b.Free;
  end;
end;

constructor TFiveClass.five_shell(a: TFiveClass; offset: single; clean: boolean);
var
  toffset: Ttfloat;
begin
  toffset := libfive_tree_const(offset);
  Fobj := shell(a.obj, toffset);
  libfive_tree_delete(toffset);
  if clean then begin
    a.Free;
  end;
end;

constructor TFiveClass.five_blend_expt(a, b: TFiveClass; m: single; cleanA, cleanB: boolean);
var
  tm: Ttfloat;
begin
  tm := libfive_tree_const(m);
  Fobj := blend_expt(a.obj, b.obj, tm);
  libfive_tree_delete(tm);
  if cleanA then begin
    a.Free;
  end;
  if cleanB then begin
    b.Free;
  end;
end;

constructor TFiveClass.five_blend_expt_unit(a, b: TFiveClass; m: single; cleanA, cleanB: boolean);
var
  tm: Ttfloat;
begin
  tm := libfive_tree_const(m);
  Fobj := blend_expt_unit(a.obj, b.obj, tm);
  libfive_tree_delete(tm);
  if cleanA then begin
    a.Free;
  end;
  if cleanB then begin
    b.Free;
  end;
end;

constructor TFiveClass.five_blend_rough(a, b: TFiveClass; m: single; cleanA, cleanB: boolean);
var
  tm: Ttfloat;
begin
  tm := libfive_tree_const(m);
  Fobj := blend_rough(a.obj, b.obj, tm);
  libfive_tree_delete(tm);
  if cleanA then begin
    a.Free;
  end;
  if cleanB then begin
    b.Free;
  end;
end;

constructor TFiveClass.five_blend_difference(a, b: TFiveClass; m, o__0: single; cleanA, cleanB: boolean);
var
  tm, to__0: Ttfloat;
begin
  tm := libfive_tree_const(m);
  to__0 := libfive_tree_const(o__0);
  Fobj := blend_difference(a.obj, b.obj, tm, to__0);
  libfive_tree_delete(to__0);
  libfive_tree_delete(tm);
  if cleanA then begin
    a.Free;
  end;
  if cleanB then begin
    b.Free;
  end;
end;

constructor TFiveClass.five_morph(a, b: TFiveClass; m: single; cleanA, cleanB: boolean);
var
  tm: Ttfloat;
begin
  tm := libfive_tree_const(m);
  Fobj := morph(a.obj, b.obj, tm);
  libfive_tree_delete(tm);
  if cleanA then begin
    a.Free;
  end;
  if cleanB then begin
    b.Free;
  end;
end;

constructor TFiveClass.five_loft(a, b: TFiveClass; zmin, zmax: single; cleanA, cleanB: boolean);
var
  tzmin, tzmax: Ttfloat;
begin
  tzmin := libfive_tree_const(zmin);
  tzmax := libfive_tree_const(zmax);
  Fobj := loft(a.obj, b.obj, tzmin, tzmax);
  libfive_tree_delete(tzmax);
  libfive_tree_delete(tzmin);
  if cleanA then begin
    a.Free;
  end;
  if cleanB then begin
    b.Free;
  end;
end;

constructor TFiveClass.five_loft_between(a, b: TFiveClass; lower, upper: TVertex3f; cleanA, cleanB: boolean);
var
  tlower, tupper: Ttvec3;
begin
  tlower := ToTvec3(lower);
  tupper := ToTvec3(upper);
  Fobj := loft_between(a.obj, b.obj, tlower, tupper);
  FreeTvec3(tupper);
  FreeTvec3(tlower);
  if cleanA then begin
    a.Free;
  end;
  if cleanB then begin
    b.Free;
  end;
end;

{ 2D-Formen }

constructor TFiveClass.five_circle(r: single; center__0: TVertex2f);
var
  tr: Ttfloat;
  tcenter__0: Ttvec2;
begin
  tr := libfive_tree_const(r);
  tcenter__0 := ToTvec2(center__0);
  Fobj := circle(tr, tcenter__0);
  FreeTvec2(tcenter__0);
  libfive_tree_delete(tr);
end;

constructor TFiveClass.five_ring(ro, ri: single; center__0: TVertex2f);
var
  tro, tri: Ttfloat;
  tcenter__0: Ttvec2;
begin
  tro := libfive_tree_const(ro);
  tri := libfive_tree_const(ri);
  tcenter__0 := ToTvec2(center__0);
  Fobj := ring(tro, tri, tcenter__0);
  FreeTvec2(tcenter__0);
  libfive_tree_delete(tri);
  libfive_tree_delete(tro);
end;

constructor TFiveClass.five_polygon(r: single; n: longint; center__0: TVertex2f);
var
  tr: Ttfloat;
  tcenter__0: Ttvec2;
begin
  tr := libfive_tree_const(r);
  tcenter__0 := ToTvec2(center__0);
  Fobj := polygon(tr, n, tcenter__0);
  FreeTvec2(tcenter__0);
  libfive_tree_delete(tr);
end;

constructor TFiveClass.five_rectangle(a, b: TVertex2f);
var
  ta, tb: Ttvec2;
begin
  ta := ToTvec2(a);
  tb := ToTvec2(b);
  Fobj := rectangle(ta, tb);
  FreeTvec2(tb);
  FreeTvec2(ta);
end;

constructor TFiveClass.five_rounded_rectangle(a, b: TVertex2f; r: single);
var
  ta, tb: Ttvec2;
  tr: Ttfloat;
begin
  ta := ToTvec2(a);
  tb := ToTvec2(b);
  tr := libfive_tree_const(r);
  Fobj := rounded_rectangle(ta, tb, tr);
  libfive_tree_delete(tr);
  FreeTvec2(tb);
  FreeTvec2(ta);
end;

constructor TFiveClass.five_rectangle_exact(a, b: TVertex2f);
var
  ta, tb: Ttvec2;
begin
  ta := ToTvec2(a);
  tb := ToTvec2(b);
  Fobj := rectangle_exact(ta, tb);
  FreeTvec2(tb);
  FreeTvec2(ta);
end;

constructor TFiveClass.five_rectangle_centered_exact(size, center__0: TVertex2f);
var
  tsize, tcenter__0: Ttvec2;
begin
  tsize := ToTvec2(size);
  tcenter__0 := ToTvec2(center__0);
  Fobj := rectangle_centered_exact(tsize, tcenter__0);
  FreeTvec2(tcenter__0);
  FreeTvec2(tsize);
end;

constructor TFiveClass.five_triangle(a, b, c: TVertex2f);
var
  ta, tb, tc: Ttvec2;
begin
  ta := ToTvec2(a);
  tb := ToTvec2(b);
  tc := ToTvec2(c);
  Fobj := triangle(ta, tb, tc);
  FreeTvec2(tc);
  FreeTvec2(tb);
  FreeTvec2(ta);
end;

{ 3D-Formen & Primitiven }

constructor TFiveClass.five_box_mitered(a, b: TVertex3f);
var
  ta, tb: Ttvec3;
begin
  ta := ToTvec3(a);
  tb := ToTvec3(b);
  Fobj := box_mitered(ta, tb);
  FreeTvec3(tb);
  FreeTvec3(ta);
end;

constructor TFiveClass.five_box_mitered_centered(size, center__0: TVertex3f);
var
  tsize, tcenter__0: Ttvec3;
begin
  tsize := ToTvec3(size);
  tcenter__0 := ToTvec3(center__0);
  Fobj := box_mitered_centered(tsize, tcenter__0);
  FreeTvec3(tcenter__0);
  FreeTvec3(tsize);
end;

constructor TFiveClass.five_box_exact_centered(size, center__0: TVertex3f);
var
  tsize, tcenter__0: Ttvec3;
begin
  tsize := ToTvec3(size);
  tcenter__0 := ToTvec3(center__0);
  Fobj := box_exact_centered(tsize, tcenter__0);
  FreeTvec3(tcenter__0);
  FreeTvec3(tsize);
end;

constructor TFiveClass.five_box_exact(a, b: TVertex3f);
var
  ta, tb: Ttvec3;
begin
  ta := ToTvec3(a);
  tb := ToTvec3(b);
  Fobj := box_exact(ta, tb);
  FreeTvec3(tb);
  FreeTvec3(ta);
end;

constructor TFiveClass.five_rounded_box(a, b: TVertex3f; r: single);
var
  ta, tb: Ttvec3;
  tr: Ttfloat;
begin
  ta := ToTvec3(a);
  tb := ToTvec3(b);
  tr := libfive_tree_const(r);
  Fobj := rounded_box(ta, tb, tr);
  libfive_tree_delete(tr);
  FreeTvec3(tb);
  FreeTvec3(ta);
end;

constructor TFiveClass.five_sphere(radius: single; center__0: TVertex3f);
var
  tradius: Ttfloat;
  tcenter__0: Ttvec3;
begin
  tradius := libfive_tree_const(radius);
  tcenter__0 := ToTvec3(center__0);
  Fobj := sphere(tradius, tcenter__0);
  FreeTvec3(tcenter__0);
  libfive_tree_delete(tradius);
end;

constructor TFiveClass.five_half_space(norm, point__0: TVertex3f);
var
  tnorm, tpoint__0: Ttvec3;
begin
  tnorm := ToTvec3(norm);
  tpoint__0 := ToTvec3(point__0);
  Fobj := half_space(tnorm, tpoint__0);
  FreeTvec3(tpoint__0);
  FreeTvec3(tnorm);
end;

constructor TFiveClass.five_cylinder_z(r, h: single; base__0: TVertex3f);
var
  tr, th: Ttfloat;
  tbase__0: Ttvec3;
begin
  tr := libfive_tree_const(r);
  th := libfive_tree_const(h);
  tbase__0 := ToTvec3(base__0);
  Fobj := cylinder_z(tr, th, tbase__0);
  FreeTvec3(tbase__0);
  libfive_tree_delete(th);
  libfive_tree_delete(tr);
end;

constructor TFiveClass.five_cone_ang_z(angle, height: single; base__0: TVertex3f);
var
  tangle, theight: Ttfloat;
  tbase__0: Ttvec3;
begin
  tangle := libfive_tree_const(angle);
  theight := libfive_tree_const(height);
  tbase__0 := ToTvec3(base__0);
  Fobj := cone_ang_z(tangle, theight, tbase__0);
  FreeTvec3(tbase__0);
  libfive_tree_delete(theight);
  libfive_tree_delete(tangle);
end;

constructor TFiveClass.five_cone_z(radius, height: single; base__0: TVertex3f);
var
  tradius, theight: Ttfloat;
  tbase__0: Ttvec3;
begin
  tradius := libfive_tree_const(radius);
  theight := libfive_tree_const(height);
  tbase__0 := ToTvec3(base__0);
  Fobj := cone_z(tradius, theight, tbase__0);
  FreeTvec3(tbase__0);
  libfive_tree_delete(theight);
  libfive_tree_delete(tradius);
end;

constructor TFiveClass.five_pyramid_z(a, b: TVertex2f; zmin, height: single);
var
  ta, tb: Ttvec2;
  tzmin, theight: Ttfloat;
begin
  ta := ToTvec2(a);
  tb := ToTvec2(b);
  tzmin := libfive_tree_const(zmin);
  theight := libfive_tree_const(height);
  Fobj := pyramid_z(ta, tb, tzmin, theight);
  libfive_tree_delete(theight);
  libfive_tree_delete(tzmin);
  FreeTvec2(tb);
  FreeTvec2(ta);
end;

constructor TFiveClass.five_torus_z(ro, ri: single; center__0: TVertex3f);
var
  tro, tri: Ttfloat;
  tcenter__0: Ttvec3;
begin
  tro := libfive_tree_const(ro);
  tri := libfive_tree_const(ri);
  tcenter__0 := ToTvec3(center__0);
  Fobj := torus_z(tro, tri, tcenter__0);
  FreeTvec3(tcenter__0);
  libfive_tree_delete(tri);
  libfive_tree_delete(tro);
end;

constructor TFiveClass.five_gyroid(period: TVertex3f; thickness: single);
var
  tperiod: Ttvec3;
  tthickness: Ttfloat;
begin
  tperiod := ToTvec3(period);
  tthickness := libfive_tree_const(thickness);
  Fobj := gyroid(tperiod, tthickness);
  libfive_tree_delete(tthickness);
  FreeTvec3(tperiod);
end;

constructor TFiveClass.five_emptiness;
begin
  Fobj := emptiness;
end;

{ Arrays & Extrusion }

constructor TFiveClass.five_array_x(shape: TFiveClass; nx: longint; dx: single; clean: boolean);
var
  tdx: Ttfloat;
begin
  tdx := libfive_tree_const(dx);
  Fobj := array_x(shape.obj, nx, tdx);
  libfive_tree_delete(tdx);
  if clean then begin
    shape.Free;
  end;
end;

constructor TFiveClass.five_array_xy(shape: TFiveClass; nx, ny: longint; delta: TVertex2f; clean: boolean);
var
  tdelta: Ttvec2;
begin
  tdelta := ToTvec2(delta);
  Fobj := array_xy(shape.obj, nx, ny, tdelta);
  FreeTvec2(tdelta);
  if clean then begin
    shape.Free;
  end;
end;

constructor TFiveClass.five_array_xyz(shape: TFiveClass; nx, ny, nz: longint; delta: TVertex3f; clean: boolean);
var
  tdelta: Ttvec3;
begin
  tdelta := ToTvec3(delta);
  Fobj := array_xyz(shape.obj, nx, ny, nz, tdelta);
  FreeTvec3(tdelta);
  if clean then begin
    shape.Free;
  end;
end;

constructor TFiveClass.five_array_polar_z(shape: TFiveClass; n: longint; center__0: TVertex2f; clean: boolean);
var
  tcenter__0: Ttvec2;
begin
  tcenter__0 := ToTvec2(center__0);
  Fobj := array_polar_z(shape.obj, n, tcenter__0);
  FreeTvec2(tcenter__0);
  if clean then begin
    shape.Free;
  end;
end;

constructor TFiveClass.five_extrude_z(t: TFiveClass; zmin, zmax: single; clean: boolean);
var
  tzmin, tzmax: Ttfloat;
begin
  tzmin := libfive_tree_const(zmin);
  tzmax := libfive_tree_const(zmax);
  Fobj := extrude_z(t.obj, tzmin, tzmax);
  libfive_tree_delete(tzmax);
  libfive_tree_delete(tzmin);
  if clean then begin
    t.Free;
  end;
end;

{ Transformationen }

constructor TFiveClass.five_move(t: TFiveClass; offset: TVertex3f; clean: boolean);
var
  toffset: Ttvec3;
begin
  toffset := ToTvec3(offset);
  Fobj := move(t.obj, toffset);
  FreeTvec3(toffset);
  if clean then begin
    t.Free;
  end;
end;

constructor TFiveClass.five_reflect_x(t: TFiveClass; x0__0: single; clean: boolean);
var
  tx0__0: Ttfloat;
begin
  tx0__0 := libfive_tree_const(x0__0);
  Fobj := reflect_x(t.obj, tx0__0);
  libfive_tree_delete(tx0__0);
  if clean then begin
    t.Free;
  end;
end;

constructor TFiveClass.five_reflect_y(t: TFiveClass; y0__0: single; clean: boolean);
var
  ty0__0: Ttfloat;
begin
  ty0__0 := libfive_tree_const(y0__0);
  Fobj := reflect_y(t.obj, ty0__0);
  libfive_tree_delete(ty0__0);
  if clean then begin
    t.Free;
  end;
end;

constructor TFiveClass.five_reflect_z(t: TFiveClass; z0__0: single; clean: boolean);
var
  tz0__0: Ttfloat;
begin
  tz0__0 := libfive_tree_const(z0__0);
  Fobj := reflect_z(t.obj, tz0__0);
  libfive_tree_delete(tz0__0);
  if clean then begin
    t.Free;
  end;
end;

constructor TFiveClass.five_reflect_xy(t: TFiveClass; clean: boolean);
begin
  Fobj := reflect_xy(t.obj);
  if clean then begin
    t.Free;
  end;
end;

constructor TFiveClass.five_reflect_yz(t: TFiveClass; clean: boolean);
begin
  Fobj := reflect_yz(t.obj);
  if clean then begin
    t.Free;
  end;
end;

constructor TFiveClass.five_reflect_xz(t: TFiveClass; clean: boolean);
begin
  Fobj := reflect_xz(t.obj);
  if clean then begin
    t.Free;
  end;
end;

constructor TFiveClass.five_symmetric_x(t: TFiveClass; clean: boolean);
begin
  Fobj := symmetric_x(t.obj);
  if clean then begin
    t.Free;
  end;
end;

constructor TFiveClass.five_symmetric_y(t: TFiveClass; clean: boolean);
begin
  Fobj := symmetric_y(t.obj);
  if clean then begin
    t.Free;
  end;
end;

constructor TFiveClass.five_symmetric_z(t: TFiveClass; clean: boolean);
begin
  Fobj := symmetric_z(t.obj);
  if clean then begin
    t.Free;
  end;
end;

constructor TFiveClass.five_scale_x(t: TFiveClass; sx, x0__0: single; clean: boolean);
var
  tsx, tx0__0: Ttfloat;
begin
  tsx := libfive_tree_const(sx);
  tx0__0 := libfive_tree_const(x0__0);
  Fobj := scale_x(t.obj, tsx, tx0__0);
  libfive_tree_delete(tx0__0);
  libfive_tree_delete(tsx);
  if clean then begin
    t.Free;
  end;
end;

constructor TFiveClass.five_scale_y(t: TFiveClass; sy, y0__0: single; clean: boolean);
var
  tsy, ty0__0: Ttfloat;
begin
  tsy := libfive_tree_const(sy);
  ty0__0 := libfive_tree_const(y0__0);
  Fobj := scale_y(t.obj, tsy, ty0__0);
  libfive_tree_delete(ty0__0);
  libfive_tree_delete(tsy);
  if clean then begin
    t.Free;
  end;
end;

constructor TFiveClass.five_scale_z(t: TFiveClass; sz, z0__0: single; clean: boolean);
var
  tsz, tz0__0: Ttfloat;
begin
  tsz := libfive_tree_const(sz);
  tz0__0 := libfive_tree_const(z0__0);
  Fobj := scale_z(t.obj, tsz, tz0__0);
  libfive_tree_delete(tz0__0);
  libfive_tree_delete(tsz);
  if clean then begin
    t.Free;
  end;
end;

constructor TFiveClass.five_scale_xyz(t: TFiveClass; s, center__0: TVertex3f; clean: boolean);
var
  ts, tcenter__0: Ttvec3;
begin
  ts := ToTvec3(s);
  tcenter__0 := ToTvec3(center__0);
  Fobj := scale_xyz(t.obj, ts, tcenter__0);
  FreeTvec3(tcenter__0);
  FreeTvec3(ts);
  if clean then begin
    t.Free;
  end;
end;

constructor TFiveClass.five_rotate_x(t: TFiveClass; angle: single; center__0: TVertex3f; clean: boolean);
var
  tangle: Ttfloat;
  tcenter__0: Ttvec3;
begin
  tangle := libfive_tree_const(angle);
  tcenter__0 := ToTvec3(center__0);
  Fobj := rotate_x(t.obj, tangle, tcenter__0);
  FreeTvec3(tcenter__0);
  libfive_tree_delete(tangle);
  if clean then begin
    t.Free;
  end;
end;

constructor TFiveClass.five_rotate_y(t: TFiveClass; angle: single; center__0: TVertex3f; clean: boolean);
var
  tangle: Ttfloat;
  tcenter__0: Ttvec3;
begin
  tangle := libfive_tree_const(angle);
  tcenter__0 := ToTvec3(center__0);
  Fobj := rotate_y(t.obj, tangle, tcenter__0);
  FreeTvec3(tcenter__0);
  libfive_tree_delete(tangle);
  if clean then begin
    t.Free;
  end;
end;

constructor TFiveClass.five_rotate_z(t: TFiveClass; angle: single; center__0: TVertex3f; clean: boolean);
var
  tangle: Ttfloat;
  tcenter__0: Ttvec3;
begin
  tangle := libfive_tree_const(angle);
  tcenter__0 := ToTvec3(center__0);
  Fobj := rotate_z(t.obj, tangle, tcenter__0);
  FreeTvec3(tcenter__0);
  libfive_tree_delete(tangle);
  if clean then begin
    t.Free;
  end;
end;

{ Deformationen & Text }

constructor TFiveClass.five_taper_x_y(shape: TFiveClass; base: TVertex2f; h, scale, base_scale__1: single; clean: boolean);
var
  tbase: Ttvec2;
  th, tscale, tbase_scale__1: Ttfloat;
begin
  tbase := ToTvec2(base);
  th := libfive_tree_const(h);
  tscale := libfive_tree_const(scale);
  tbase_scale__1 := libfive_tree_const(base_scale__1);
  Fobj := taper_x_y(shape.obj, tbase, th, tscale, tbase_scale__1);
  libfive_tree_delete(tbase_scale__1);
  libfive_tree_delete(tscale);
  libfive_tree_delete(th);
  FreeTvec2(tbase);
  if clean then begin
    shape.Free;
  end;
end;

constructor TFiveClass.five_taper_xy_z(shape: TFiveClass; base: TVertex3f; height, scale, base_scale__1: single; clean: boolean);
var
  tbase: Ttvec3;
  theight, tscale, tbase_scale__1: Ttfloat;
begin
  tbase := ToTvec3(base);
  theight := libfive_tree_const(height);
  tscale := libfive_tree_const(scale);
  tbase_scale__1 := libfive_tree_const(base_scale__1);
  Fobj := taper_xy_z(shape.obj, tbase, theight, tscale, tbase_scale__1);
  libfive_tree_delete(tbase_scale__1);
  libfive_tree_delete(tscale);
  libfive_tree_delete(theight);
  FreeTvec3(tbase);
  if clean then begin
    shape.Free;
  end;
end;

constructor TFiveClass.five_shear_x_y(t: TFiveClass; base: TVertex2f; height, offset, base_offset__0: single; clean: boolean);
var
  tbase: Ttvec2;
  theight, toffset, tbase_offset__0: Ttfloat;
begin
  tbase := ToTvec2(base);
  theight := libfive_tree_const(height);
  toffset := libfive_tree_const(offset);
  tbase_offset__0 := libfive_tree_const(base_offset__0);
  Fobj := shear_x_y(t.obj, tbase, theight, toffset, tbase_offset__0);
  libfive_tree_delete(tbase_offset__0);
  libfive_tree_delete(toffset);
  libfive_tree_delete(theight);
  FreeTvec2(tbase);
  if clean then begin
    t.Free;
  end;
end;

constructor TFiveClass.five_repel(shape: TFiveClass; locus: TVertex3f; radius, exaggerate__1: single; clean: boolean);
var
  tlocus: Ttvec3;
  tradius, texaggerate__1: Ttfloat;
begin
  tlocus := ToTvec3(locus);
  tradius := libfive_tree_const(radius);
  texaggerate__1 := libfive_tree_const(exaggerate__1);
  Fobj := repel(shape.obj, tlocus, tradius, texaggerate__1);
  libfive_tree_delete(texaggerate__1);
  libfive_tree_delete(tradius);
  FreeTvec3(tlocus);
  if clean then begin
    shape.Free;
  end;
end;

constructor TFiveClass.five_repel_x(shape: TFiveClass; locus: TVertex3f; radius, exaggerate__1: single; clean: boolean);
var
  tlocus: Ttvec3;
  tradius, texaggerate__1: Ttfloat;
begin
  tlocus := ToTvec3(locus);
  tradius := libfive_tree_const(radius);
  texaggerate__1 := libfive_tree_const(exaggerate__1);
  Fobj := repel_x(shape.obj, tlocus, tradius, texaggerate__1);
  libfive_tree_delete(texaggerate__1);
  libfive_tree_delete(tradius);
  FreeTvec3(tlocus);
  if clean then begin
    shape.Free;
  end;
end;

constructor TFiveClass.five_repel_y(shape: TFiveClass; locus: TVertex3f; radius, exaggerate__1: single; clean: boolean);
var
  tlocus: Ttvec3;
  tradius, texaggerate__1: Ttfloat;
begin
  tlocus := ToTvec3(locus);
  tradius := libfive_tree_const(radius);
  texaggerate__1 := libfive_tree_const(exaggerate__1);
  Fobj := repel_y(shape.obj, tlocus, tradius, texaggerate__1);
  libfive_tree_delete(texaggerate__1);
  libfive_tree_delete(tradius);
  FreeTvec3(tlocus);
  if clean then begin
    shape.Free;
  end;
end;

constructor TFiveClass.five_repel_z(shape: TFiveClass; locus: TVertex3f; radius, exaggerate__1: single; clean: boolean);
var
  tlocus: Ttvec3;
  tradius, texaggerate__1: Ttfloat;
begin
  tlocus := ToTvec3(locus);
  tradius := libfive_tree_const(radius);
  texaggerate__1 := libfive_tree_const(exaggerate__1);
  Fobj := repel_z(shape.obj, tlocus, tradius, texaggerate__1);
  libfive_tree_delete(texaggerate__1);
  libfive_tree_delete(tradius);
  FreeTvec3(tlocus);
  if clean then begin
    shape.Free;
  end;
end;

constructor TFiveClass.five_repel_xy(shape: TFiveClass; locus: TVertex3f; radius, exaggerate__1: single; clean: boolean);
var
  tlocus: Ttvec3;
  tradius, texaggerate__1: Ttfloat;
begin
  tlocus := ToTvec3(locus);
  tradius := libfive_tree_const(radius);
  texaggerate__1 := libfive_tree_const(exaggerate__1);
  Fobj := repel_xy(shape.obj, tlocus, tradius, texaggerate__1);
  libfive_tree_delete(texaggerate__1);
  libfive_tree_delete(tradius);
  FreeTvec3(tlocus);
  if clean then begin
    shape.Free;
  end;
end;

constructor TFiveClass.five_repel_yz(shape: TFiveClass; locus: TVertex3f; radius, exaggerate__1: single; clean: boolean);
var
  tlocus: Ttvec3;
  tradius, texaggerate__1: Ttfloat;
begin
  tlocus := ToTvec3(locus);
  tradius := libfive_tree_const(radius);
  texaggerate__1 := libfive_tree_const(exaggerate__1);
  Fobj := repel_yz(shape.obj, tlocus, tradius, texaggerate__1);
  libfive_tree_delete(texaggerate__1);
  libfive_tree_delete(tradius);
  FreeTvec3(tlocus);
  if clean then begin
    shape.Free;
  end;
end;

constructor TFiveClass.five_repel_xz(shape: TFiveClass; locus: TVertex3f; radius, exaggerate__1: single; clean: boolean);
var
  tlocus: Ttvec3;
  tradius, texaggerate__1: Ttfloat;
begin
  tlocus := ToTvec3(locus);
  tradius := libfive_tree_const(radius);
  texaggerate__1 := libfive_tree_const(exaggerate__1);
  Fobj := repel_xz(shape.obj, tlocus, tradius, texaggerate__1);
  libfive_tree_delete(texaggerate__1);
  libfive_tree_delete(tradius);
  FreeTvec3(tlocus);
  if clean then begin
    shape.Free;
  end;
end;

constructor TFiveClass.five_attract(shape: TFiveClass; locus: TVertex3f; radius, exaggerate__1: single; clean: boolean);
var
  tlocus: Ttvec3;
  tradius, texaggerate__1: Ttfloat;
begin
  tlocus := ToTvec3(locus);
  tradius := libfive_tree_const(radius);
  texaggerate__1 := libfive_tree_const(exaggerate__1);
  Fobj := attract(shape.obj, tlocus, tradius, texaggerate__1);
  libfive_tree_delete(texaggerate__1);
  libfive_tree_delete(tradius);
  FreeTvec3(tlocus);
  if clean then begin
    shape.Free;
  end;
end;

constructor TFiveClass.five_attract_x(shape: TFiveClass; locus: TVertex3f; radius, exaggerate__1: single; clean: boolean);
var
  tlocus: Ttvec3;
  tradius, texaggerate__1: Ttfloat;
begin
  tlocus := ToTvec3(locus);
  tradius := libfive_tree_const(radius);
  texaggerate__1 := libfive_tree_const(exaggerate__1);
  Fobj := attract_x(shape.obj, tlocus, tradius, texaggerate__1);
  libfive_tree_delete(texaggerate__1);
  libfive_tree_delete(tradius);
  FreeTvec3(tlocus);
  if clean then begin
    shape.Free;
  end;
end;

constructor TFiveClass.five_attract_y(shape: TFiveClass; locus: TVertex3f; radius, exaggerate__1: single; clean: boolean);
var
  tlocus: Ttvec3;
  tradius, texaggerate__1: Ttfloat;
begin
  tlocus := ToTvec3(locus);
  tradius := libfive_tree_const(radius);
  texaggerate__1 := libfive_tree_const(exaggerate__1);
  Fobj := attract_y(shape.obj, tlocus, tradius, texaggerate__1);
  libfive_tree_delete(texaggerate__1);
  libfive_tree_delete(tradius);
  FreeTvec3(tlocus);
  if clean then begin
    shape.Free;
  end;
end;

constructor TFiveClass.five_attract_z(shape: TFiveClass; locus: TVertex3f; radius, exaggerate__1: single; clean: boolean);
var
  tlocus: Ttvec3;
  tradius, texaggerate__1: Ttfloat;
begin
  tlocus := ToTvec3(locus);
  tradius := libfive_tree_const(radius);
  texaggerate__1 := libfive_tree_const(exaggerate__1);
  Fobj := attract_z(shape.obj, tlocus, tradius, texaggerate__1);
  libfive_tree_delete(texaggerate__1);
  libfive_tree_delete(tradius);
  FreeTvec3(tlocus);
  if clean then begin
    shape.Free;
  end;
end;

constructor TFiveClass.five_attract_xy(shape: TFiveClass; locus: TVertex3f; radius, exaggerate__1: single; clean: boolean);
var
  tlocus: Ttvec3;
  tradius, texaggerate__1: Ttfloat;
begin
  tlocus := ToTvec3(locus);
  tradius := libfive_tree_const(radius);
  texaggerate__1 := libfive_tree_const(exaggerate__1);
  Fobj := attract_xy(shape.obj, tlocus, tradius, texaggerate__1);
  libfive_tree_delete(texaggerate__1);
  libfive_tree_delete(tradius);
  FreeTvec3(tlocus);
  if clean then begin
    shape.Free;
  end;
end;

constructor TFiveClass.five_attract_yz(shape: TFiveClass; locus: TVertex3f; radius, exaggerate__1: single; clean: boolean);
var
  tlocus: Ttvec3;
  tradius, texaggerate__1: Ttfloat;
begin
  tlocus := ToTvec3(locus);
  tradius := libfive_tree_const(radius);
  texaggerate__1 := libfive_tree_const(exaggerate__1);
  Fobj := attract_yz(shape.obj, tlocus, tradius, texaggerate__1);
  libfive_tree_delete(texaggerate__1);
  libfive_tree_delete(tradius);
  FreeTvec3(tlocus);
  if clean then begin
    shape.Free;
  end;
end;

constructor TFiveClass.five_attract_xz(shape: TFiveClass; locus: TVertex3f; radius, exaggerate__1: single; clean: boolean);
var
  tlocus: Ttvec3;
  tradius, texaggerate__1: Ttfloat;
begin
  tlocus := ToTvec3(locus);
  tradius := libfive_tree_const(radius);
  texaggerate__1 := libfive_tree_const(exaggerate__1);
  Fobj := attract_xz(shape.obj, tlocus, tradius, texaggerate__1);
  libfive_tree_delete(texaggerate__1);
  libfive_tree_delete(tradius);
  FreeTvec3(tlocus);
  if clean then begin
    shape.Free;
  end;
end;

constructor TFiveClass.five_revolve_y(shape: TFiveClass; x0__0: single; clean: boolean);
var
  tx0__0: Ttfloat;
begin
  tx0__0 := libfive_tree_const(x0__0);
  Fobj := revolve_y(shape.obj, tx0__0);
  libfive_tree_delete(tx0__0);
  if clean then begin
    shape.Free;
  end;
end;

constructor TFiveClass.five_twirl_x(shape: TFiveClass; amount, radius: single; center__0: TVertex3f; clean: boolean);
var
  tamount, tradius: Ttfloat;
  tcenter__0: Ttvec3;
begin
  tamount := libfive_tree_const(amount);
  tradius := libfive_tree_const(radius);
  tcenter__0 := ToTvec3(center__0);
  Fobj := twirl_x(shape.obj, tamount, tradius, tcenter__0);
  FreeTvec3(tcenter__0);
  libfive_tree_delete(tradius);
  libfive_tree_delete(tamount);
  if clean then begin
    shape.Free;
  end;
end;

constructor TFiveClass.five_twirl_axis_x(shape: TFiveClass; amount, radius: single; center__0: TVertex3f; clean: boolean);
var
  tamount, tradius: Ttfloat;
  tcenter__0: Ttvec3;
begin
  tamount := libfive_tree_const(amount);
  tradius := libfive_tree_const(radius);
  tcenter__0 := ToTvec3(center__0);
  Fobj := twirl_axis_x(shape.obj, tamount, tradius, tcenter__0);
  FreeTvec3(tcenter__0);
  libfive_tree_delete(tradius);
  libfive_tree_delete(tamount);
  if clean then begin
    shape.Free;
  end;
end;

constructor TFiveClass.five_twirl_y(shape: TFiveClass; amount, radius: single; center__0: TVertex3f; clean: boolean);
var
  tamount, tradius: Ttfloat;
  tcenter__0: Ttvec3;
begin
  tamount := libfive_tree_const(amount);
  tradius := libfive_tree_const(radius);
  tcenter__0 := ToTvec3(center__0);
  Fobj := twirl_y(shape.obj, tamount, tradius, tcenter__0);
  FreeTvec3(tcenter__0);
  libfive_tree_delete(tradius);
  libfive_tree_delete(tamount);
  if clean then begin
    shape.Free;
  end;
end;

constructor TFiveClass.five_twirl_axis_y(shape: TFiveClass; amount, radius: single; center__0: TVertex3f; clean: boolean);
var
  tamount, tradius: Ttfloat;
  tcenter__0: Ttvec3;
begin
  tamount := libfive_tree_const(amount);
  tradius := libfive_tree_const(radius);
  tcenter__0 := ToTvec3(center__0);
  Fobj := twirl_axis_y(shape.obj, tamount, tradius, tcenter__0);
  FreeTvec3(tcenter__0);
  libfive_tree_delete(tradius);
  libfive_tree_delete(tamount);
  if clean then begin
    shape.Free;
  end;
end;

constructor TFiveClass.five_twirl_z(shape: TFiveClass; amount, radius: single; center__0: TVertex3f; clean: boolean);
var
  tamount, tradius: Ttfloat;
  tcenter__0: Ttvec3;
begin
  tamount := libfive_tree_const(amount);
  tradius := libfive_tree_const(radius);
  tcenter__0 := ToTvec3(center__0);
  Fobj := twirl_z(shape.obj, tamount, tradius, tcenter__0);
  FreeTvec3(tcenter__0);
  libfive_tree_delete(tradius);
  libfive_tree_delete(tamount);
  if clean then begin
    shape.Free;
  end;
end;

constructor TFiveClass.five_twirl_axis_z(shape: TFiveClass; amount, radius: single; center__0: TVertex3f; clean: boolean);
var
  tamount, tradius: Ttfloat;
  tcenter__0: Ttvec3;
begin
  tamount := libfive_tree_const(amount);
  tradius := libfive_tree_const(radius);
  tcenter__0 := ToTvec3(center__0);
  Fobj := twirl_axis_z(shape.obj, tamount, tradius, tcenter__0);
  FreeTvec3(tcenter__0);
  libfive_tree_delete(tradius);
  libfive_tree_delete(tamount);
  if clean then begin
    shape.Free;
  end;
end;

constructor TFiveClass.five_text(txt: PChar; pos__0: TVertex2f);
var
  tpos__0: Ttvec2;
begin
  tpos__0 := ToTvec2(pos__0);
  Fobj := text(txt, tpos__0);
  FreeTvec2(tpos__0);
end;

// ========================
{ TFiveEvaluator }

constructor TFiveEvaluator.Create(ATree: Tlibfive_tree;
  const AVars: array of Tlibfive_tree; const AInitialValues: array of single);
var
  i, Len: integer;
begin
  inherited Create;
  FTree := ATree;
  Len := Length(AVars);

  //  if Len <> Length(AInitialValues) then
  //    raise Exception.Create('Anzahl der Variablen und Startwerte stimmt nicht überein.');

  SetLength(FItems, Len);
  for i := 0 to Len - 1 do begin
    FItems[i].VarTree := AVars[i];
    FItems[i].Value := AInitialValues[i];
  end;

  RebuildVarsStruct;
  FEvaluator := libfive_tree_evaluator(FTree, FsyncVars);
  //  if FEvaluator = nil then
  //    raise Exception.Create('Konnte libfive_evaluator nicht initialisieren.');
end;

destructor TFiveEvaluator.Destroy;
begin
  if FEvaluator <> nil then begin
    libfive_evaluator_delete(FEvaluator);
  end;

  if FsyncVars.vars <> nil then begin
    FreeMem(FsyncVars.vars);
  end;
  if FsyncVars.values <> nil then begin
    FreeMem(FsyncVars.values);
  end;

  SetLength(FItems, 0);
  inherited Destroy;
end;

procedure TFiveEvaluator.RebuildVarsStruct;
var
  i, Len: integer;
begin
  Len := Length(FItems);
  FsyncVars.size := Len;

  if Len = 0 then begin
    FsyncVars.vars := nil;
    FsyncVars.values := nil;
    Exit;
  end;

  GetMem(FsyncVars.vars, Len * SizeOf(Tlibfive_tree));
  GetMem(FsyncVars.values, Len * SizeOf(single));

  for i := 0 to Len - 1 do begin
    FsyncVars.vars[i] := FItems[i].VarTree;
    FsyncVars.values[i] := FItems[i].Value;
  end;
end;

function TFiveEvaluator.GetCount: integer;
begin
  Result := Length(FItems);
end;

function TFiveEvaluator.GetValue(Index: integer): single;
begin
  //  if (Index < 0) or (Index >= Length(FItems)) then
  //    raise ERangeError.CreateFmt('Variablen-Index %d außerhalb des Bereichs.', [Index]);
  Result := FItems[Index].Value;
end;

procedure TFiveEvaluator.SetValue(Index: integer; AValue: single);
begin
  UpdateVar(Index, AValue);
end;

function TFiveEvaluator.UpdateVar(Index: integer; AValue: single): boolean;
begin
  //  if (Index < 0) or (Index >= Length(FItems)) then
  //    raise ERangeError.CreateFmt('Variablen-Index %d außerhalb des Bereichs.', [Index]);

  FItems[Index].Value := AValue;
  FsyncVars.values[Index] := AValue;
  Result := libfive_evaluator_update_vars(FEvaluator, FsyncVars);
end;

function TFiveEvaluator.UpdateVar(AVarTree: Tlibfive_tree; AValue: single): boolean;
var
  i: integer;
begin
  Result := False;
  for i := 0 to High(FItems) do begin
    if FItems[i].VarTree = AVarTree then begin
      Result := UpdateVar(i, AValue);
      Exit;
    end;
  end;
end;

function TFiveEvaluator.UpdateAllVars(const AValues: array of single): boolean;
var
  i: integer;
begin
  //  if Length(AValues) <> Length(FItems) then
  //    raise Exception.Create('Anzahl der übergebenen Werte stimmt nicht mit der Variablenanzahl überein.');

  for i := 0 to High(FItems) do begin
    FItems[i].Value := AValues[i];
    FsyncVars.values[i] := AValues[i];
  end;

  Result := libfive_evaluator_update_vars(FEvaluator, FsyncVars);
end;

function TFiveEvaluator.SaveMesh(const ARegion: Tlibfive_region3;
  const AFileName: string): boolean;
begin
  Result := libfive_evaluator_save_mesh(FEvaluator, ARegion, PChar(AFileName));
end;

end.
end.
