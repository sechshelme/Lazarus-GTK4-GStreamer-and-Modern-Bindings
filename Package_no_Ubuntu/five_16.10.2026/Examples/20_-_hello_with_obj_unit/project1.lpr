program project1;

uses
  fp_libfive,
  fp_libfive_stdlib,
  fp_five_obj;

  function c_system(command: pansichar): integer; cdecl; external 'c' name 'system';

type
  TPipeValue = record
    o, i, l: single;
  end;

  TPipe = record
    inner, outer: TFiveClass;
  end;

  function GetBound(bnd: single): Tlibfive_region3;
  begin
    Result.items2d := [[-bnd, bnd], [-bnd, bnd], [-bnd, bnd]];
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

  function AddPort(base, port: TPipe; radius: Single): TPipe;
  begin
    Result.outer := TFiveClass.five_blend_expt_unit(base.outer, port.outer, radius, True, True);
    Result.inner := TFiveClass.five_blend_expt_unit(base.inner, port.inner, radius, True, True);
  end;

  procedure main;
  const
    path = '/tmp/test.stl';
    overhang = 4.0;
    blend_radius = 2.0;

    rm: TPipeValue = (o: 19.0; i: 16.0; l: 90.0);
    rb1: TPipeValue = (o: 13.0; i: 10.0; l: 45.0);
    rb2: TPipeValue = (o: 7.0; i: 4.0; l: 45.0);

  var
    body: TPipe;
    fitting: TFiveClass;
  begin
    WriteLn(libfive_git_version);
    WriteLn(libfive_git_branch);
    WriteLn(libfive_git_revision);

    body := GetPipe(rm, 0.0, 0.0, 0.0, 0.0, overhang, True);
    body := AddPort(body, GetPipe(rb1, pi / 2, -5.0, -2.0, 5.0, overhang, False), blend_radius);
    body := AddPort(body, GetPipe(rb2, -pi / 2, -5.0, -2.0, 5.0, overhang, False), blend_radius);

    fitting := TFiveClass.five_difference(body.outer, body.inner, True, True);
    if fitting.save_mesh(GetBound(60.0), 3.0, path) then begin
      WriteLn('Erfolgreich gespeichert als ', path);
      c_system('xdg-open ' + path);
    end else begin
      WriteLn('Fehler beim Speichern!');
    end;
    fitting.Free;
  end;

begin
  main;
end.
