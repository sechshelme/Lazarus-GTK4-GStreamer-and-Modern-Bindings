unit Create_five_Mesh;

interface

uses
  fp_glib2,
  fp_five_obj, fp_libfive, fp_libfive_stdlib;

function CreateFittingMesh: TFiveClass;
function CreateRodWithHolesMesh: TFiveClass;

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

end.
