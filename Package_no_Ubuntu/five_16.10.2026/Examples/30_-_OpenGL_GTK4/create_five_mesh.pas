unit Create_five_Mesh;

interface

uses
  fp_glib2,
  fp_five_obj, fp_libfive, fp_libfive_stdlib;

function CreateFittingMesh: TFiveClass;
function CreateRodWithHolesMesh: TFiveClass;
function CreateFlangeAdapterMesh: TFiveClass;
function CreateElbowFlangeMesh: TFiveClass;

implementation

// === private

type
  TPipeValue = record
    o, i, l: single;
  end;

  TPipe = record
    inner, outer: TFiveClass;
  end;

function GetPipe(val: TPipeValue; angle, z_offset_o, z_offset_i, len_add_o, overhang: single; center_z: boolean): TPipe;
var
  len_o, len_i, pos_o, pos_i: single;
begin
  len_o := val.l + len_add_o;
  len_i := val.l + overhang;

  if center_z then begin
    pos_o := -len_o / 2.0;
    pos_i := -len_i / 2.0;
  end else begin
    pos_o := z_offset_o;
    pos_i := z_offset_i;
  end;

  Result.outer := TFiveClass.five_cylinder_z(val.o, len_o, [0.0, 0.0, pos_o]);
  Result.outer := TFiveClass.five_rotate_y(Result.outer, angle, [0.0, 0.0, 0.0], True);

  Result.inner := TFiveClass.five_cylinder_z(val.i, len_i, [0.0, 0.0, pos_i]);
  Result.inner := TFiveClass.five_rotate_y(Result.inner, angle, [0.0, 0.0, 0.0], True);
end;

function AddPort(base, port: TPipe; radius: single): TPipe;
begin
  Result.outer := TFiveClass.five_blend_expt_unit(base.outer, port.outer, radius, True, True);
  Result.inner := TFiveClass.five_blend_expt_unit(base.inner, port.inner, radius, True, True);
end;


// === public

function CreateFittingMesh: TFiveClass;
const
  overhang = 4.0;
  blend_radius = 2.0;
  rm: TPipeValue = (o: 19.0; i: 16.0; l: 90.0);
  rb1: TPipeValue = (o: 13.0; i: 10.0; l: 45.0);
  rb2: TPipeValue = (o: 7.0; i: 4.0; l: 45.0);
var
  body: TPipe;
begin
  body := GetPipe(rm, 0.0, 0.0, 0.0, 0.0, overhang, True);
  body := AddPort(body, GetPipe(rb1, pi / 2, -5.0, -2.0, 5.0, overhang, False), blend_radius);
  body := AddPort(body, GetPipe(rb2, -pi / 2, -5.0, -2.0, 5.0, overhang, False), blend_radius);
  Result := TFiveClass.five_difference(body.outer, body.inner, True, True);
end;

function CreateRodWithHolesMesh: TFiveClass;
const
  rod_r = 12.0;
  rod_l = 100.0;

  hole1_r = 4.5;
  hole1_z = -25.0;

  hole2_r = 2.5;
  hole2_z = 25.0;
var
  hole: TFiveClass;
  drill_len: single;
begin
  Result := TFiveClass.five_cylinder_z(rod_r, rod_l, [0.0, 0.0, -rod_l / 2.0]);

  drill_len := rod_r * 3.0;

  hole := TFiveClass.five_cylinder_z(hole1_r, drill_len, [0.0, 0.0, -drill_len / 2.0]);
  hole := TFiveClass.five_rotate_y(hole, pi / 2.0, [0.0, 0.0, 0.0], True);
  hole := TFiveClass.five_move(hole, [0.0, 0.0, hole1_z], True);
  Result := TFiveClass.five_blend_difference(Result, hole, 2.5, 2.5, True, True);

  hole := TFiveClass.five_cylinder_z(hole2_r, drill_len, [0.0, 0.0, -drill_len / 2.0]);
  hole := TFiveClass.five_rotate_x(hole, pi / 2.0, [0.0, 0.0, 0.0], True);
  hole := TFiveClass.five_move(hole, [0.0, 0.0, hole2_z], True);
  Result := TFiveClass.five_blend_difference(Result, hole, 2.5, 2.5, True, True);
end;

function CreateFlangeAdapterMesh: TFiveClass;
const
  pipe_o = 15.0;
  pipe_i = 11.0;
  pipe_l = 65.0;

  flange_r = 34.0;
  flange_h = 8.0;

  bolt_r = 3.2;
  bolt_circle_r = 25.0;
  bolt_count = 7;
var
  flange, pipe_outer, pipe_inner, hole: TFiveClass;
  i: integer;
  angle, bx, by: single;
begin
  pipe_outer := TFiveClass.five_cylinder_z(pipe_o, pipe_l, [0.0, 0.0, -pipe_l / 2.0]);
  pipe_inner := TFiveClass.five_cylinder_z(pipe_i, pipe_l + 6.0, [0.0, 0.0, -(pipe_l + 6.0) / 2.0]);

  flange := TFiveClass.five_cylinder_z(flange_r, flange_h, [0.0, 0.0, -pipe_l / 2.0]);

  Result := TFiveClass.five_blend_expt_unit(pipe_outer, flange, 3.5, True, True);
  Result := TFiveClass.five_blend_difference(Result, pipe_inner, 1.0, 1.0, True, True);

  for i := 0 to bolt_count - 1 do begin
    angle := (2.0 * pi * i) / bolt_count;
    bx := cos(angle) * bolt_circle_r;
    by := sin(angle) * bolt_circle_r;

    hole := TFiveClass.five_cylinder_z(bolt_r, flange_h + 6.0, [bx, by, -pipe_l / 2.0 - 3.0]);
    Result := TFiveClass.five_blend_difference(Result, hole, 0.8, 0.8, True, True);
  end;
end;

function CreateElbowFlangeMesh: TFiveClass;
const
  pipe_o = 14.0;
  pipe_i = 10.5;
  bend_r = 30.0;

  flange_size = 56.0;
  flange_h = 7.0;
  hole_offset = 21.0;
  hole_r = 3.2;
var
  torus_o, torus_i, cut_box: TFiveClass;
  elbow_o, elbow_i: TFiveClass;
  flange, rib, collar, hole: TFiveClass;
  x, y: single;
begin
  torus_o := TFiveClass.five_torus_z(bend_r, pipe_o, [0.0, 0.0, 0.0]);
  torus_i := TFiveClass.five_torus_z(bend_r, pipe_i, [0.0, 0.0, 0.0]);

  cut_box := TFiveClass.five_box_exact([0.0, 0.0, -50.0], [100.0, 100.0, 50.0]);
  elbow_o := TFiveClass.five_intersection(torus_o, cut_box, True, False);

  cut_box := TFiveClass.five_box_exact([-4.0, -4.0, -50.0], [100.0, 100.0, 50.0]);
  elbow_i := TFiveClass.five_intersection(torus_i, cut_box, True, True);

  elbow_o := TFiveClass.five_rotate_x(elbow_o, pi / 2.0, [0.0, 0.0, 0.0], True);
  elbow_o := TFiveClass.five_move(elbow_o, [-bend_r, 0.0, flange_h - 0.5], True);

  elbow_i := TFiveClass.five_rotate_x(elbow_i, pi / 2.0, [0.0, 0.0, 0.0], True);
  elbow_i := TFiveClass.five_move(elbow_i, [-bend_r, 0.0, flange_h - 0.5], True);

  collar := TFiveClass.five_torus_z((pipe_o + pipe_i) * 0.5, (pipe_o - pipe_i) * 0.65, [0.0, 0.0, 0.0]);
  collar := TFiveClass.five_rotate_y(collar, pi / 2.0, [0.0, 0.0, 0.0], True);
  collar := TFiveClass.five_move(collar, [-bend_r, 0.0, bend_r + flange_h - 0.5], True);

  flange := TFiveClass.five_rounded_box([-flange_size / 2.0, -flange_size / 2.0, 0.0], [flange_size / 2.0, flange_size / 2.0, flange_h], 0.25);

  rib := TFiveClass.five_box_exact([-24.0, -2.5, flange_h - 1.0], [-pipe_o + 1.5, 2.5, 24.0]);
  rib := TFiveClass.five_intersection(rib, TFiveClass.five_cylinder_z(24.0, 30.0, [-24.0, 0.0, 0.0]), True, True);

  Result := TFiveClass.five_blend_expt_unit(flange, elbow_o, 2.5, True, True);
  Result := TFiveClass.five_blend_expt_unit(Result, collar, 1.2, True, True);
  Result := TFiveClass.five_blend_expt_unit(Result, rib, 1.8, True, True);

  Result := TFiveClass.five_difference(Result, elbow_i, True, True);

  hole := TFiveClass.five_cylinder_z(pipe_i, flange_h + 4.0, [0.0, 0.0, -2.0]);
  Result := TFiveClass.five_difference(Result, hole, True, True);

  for x in [-hole_offset, hole_offset] do begin
    for y in [-hole_offset, hole_offset] do begin
      hole := TFiveClass.five_cylinder_z(hole_r, flange_h + 6.0, [x, y, -3.0]);
      Result := TFiveClass.five_blend_difference(Result, hole, 0.8, 0.8, True, True);
    end;
  end;
end;

end.
