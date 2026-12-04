program project1;

uses
  fp_libfive,
  fp_libfive_stdlib,
  fp_five_obj;

  function c_system(command: pansichar): integer; cdecl; external 'c' name 'system';

  procedure main;
  const
    path = '/tmp/test.stl';

    // Alle Maße direkt in Millimetern
    r_main_out = 19.0;
    r_main_in = 16.0;
    r_main_l = 90.0;

    r_branch_out = 13.0;
    r_branch_in = 10.0;
    r_branch_l = 45.0;

    hole_main_len = r_main_l + 4.0;
    blend_radius = 1.5; // Hohlkehle direkt in mm

    bnd = 60.0; // Etwas größer als halbe Rohrlänge (45 mm) reicht völlig
    bounds: Tlibfive_region3 = (
      X: (lower: -bnd; upper: bnd);
      Y: (lower: -bnd; upper: bnd);
      Z: (lower: -bnd; upper: bnd));

  var
    main_z, main_out, branch_out, hole_main_z, hole_main,
    hole_branch, inner_holes, outer_body, fitting: TFiveClass;
  begin
    // 1. Hauptrohr (entlang X-Achse)
    main_z := TFiveClass.five_cylinder_z(r_main_out, r_main_l, [0.0, 0.0, -r_main_l / 2.0]);
    main_out := TFiveClass.five_rotate_y(main_z, pi / 2, [0.0, 0.0, 0.0], True);

    // 2. Abzweigrohr (entlang Z-Achse)
    branch_out := TFiveClass.five_cylinder_z(r_branch_out, r_branch_l + 5.0, [0.0, 0.0, -5.0]);

    // 3. Innenbohrungen
    hole_main_z := TFiveClass.five_cylinder_z(r_main_in, hole_main_len, [0.0, 0.0, -hole_main_len / 2.0]);
    hole_main := TFiveClass.five_rotate_y(hole_main_z, pi / 2, [0.0, 0.0, 0.0], True);
    hole_branch := TFiveClass.five_cylinder_z(r_branch_in, r_branch_l + 4.0, [0.0, 0.0, -2.0]);
    inner_holes := TFiveClass.five_blend_expt_unit(hole_main, hole_branch, blend_radius, True, True);

    // 4. Außenkörper mit Hohlkehle verbinden
    outer_body := TFiveClass.five_blend_expt_unit(main_out, branch_out, blend_radius, True, True);

    // 5. Innenraum abziehen (fertiges Teil in mm)
    fitting := TFiveClass.five_difference(outer_body, inner_holes, True, True);

    // 6. Mesh speichern (res = 1.5 mm für glatte Rundungen)
    WriteLn('Berechne Mesh...');
    if fitting.save_mesh(bounds, 1.5, path) then begin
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
