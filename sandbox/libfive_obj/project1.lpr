program project1;

uses
  fp_libfive,
  fp_libfive_stdlib,
  fp_five_obj;

  function c_system(command: pansichar): integer; cdecl; external 'c' name 'system';

  procedure main;
  const
    path = '/tmp/test.stl';

    r_main_out = 1.9;
    r_main_in = 1.6;
    r_main_l = 9.0;

    r_branch_out = 1.3;
    r_branch_in = 1.0;
    r_branch_l = 4.5;

    bnd = 50;
    bounds: Tlibfive_region3 = (X: (lower: -bnd; upper: bnd); Y: (lower: -bnd; upper: bnd); Z: (lower: -bnd; upper: bnd));

  var
    //    main_out,
    //    branch_out,
    //    outer_body,
    //    hole_main_z,
    //    hole_main,
    //    hole_branch,
    //    inner_holes,
    //    fitting_small,
    //      fitting: Tlibfive_tree;
    hole_main_len: single;

    omain_z, omain_out, obranch_out, ohole_main_z, ohole_main,
    ohole_branch, oinner_holes, oouter_body, ofitting_small,
    ofitting: TFiveClass;

  begin

    // 1. Hauptrohr (entlang X-Achse)
    omain_z := TFiveClass.five_cylinder_z(r_main_out, r_main_l, [0.0, 0.0, -r_main_l / 2.0]);
    omain_out := TFiveClass.five_rotate_y(omain_z, pi / 2, [0.0, 0.0, 0.0], True);

    //    main_out := omain_out.obj;

    // 2. Abzweigrohr (entlang Z-Achse)
    obranch_out := TFiveClass.five_cylinder_z(r_branch_out, r_branch_l + 0.5, [0.0, 0.0, -0.5]);

    // 4. Innenbohrungen
    hole_main_len := r_main_l + 0.4;
    ohole_main_z := TFiveClass.five_cylinder_z(r_main_in, hole_main_len, [0.0, 0.0, -hole_main_len / 2.0]);
    ohole_main := TFiveClass.five_rotate_y(ohole_main_z, pi / 2, [0.0, 0.0, 0.0], True);
    ohole_branch := TFiveClass.five_cylinder_z(r_branch_in, r_branch_l + 0.4, [0.0, 0.0, -0.2]);
    oinner_holes := TFiveClass.five_blend_expt_unit(ohole_main, ohole_branch, 0.75, True, True);

    // 3. Sauberes Blending im optimalen Wertebereich (0.35f entspricht ~3.5 mm Hohlkehle)
    oouter_body := TFiveClass.five_blend_expt_unit(omain_out, obranch_out, 0.75, True, True);

    // 5. Innenraum abziehen
    ofitting_small := TFiveClass.five_difference(oouter_body, oinner_holes, True, True);

    // 6. Wieder auf exakte Millimeter (Faktor 10) skalieren
    //    fitting := scale_xyz(ofitting_small.obj, v3(10.0, 10.0, 10.0), v3(0.0, 0.0, 0.0));
    ofitting := TFiveClass.five_scale_xyz(ofitting_small, [10.0, 10.0, 10.0], [0.0, 0.0, 0.0], True);

    // 7. Kubische Bounding Box in Millimetern
    WriteLn('Berechne Mesh...');
    //    if (libfive_tree_save_mesh(ofitting.obj, bounds, 1.30, path)) then begin
    if ofitting.save_mesh( bounds, 1.30, path) then begin
      WriteLn('Erfolgreich gespeichert als ', path);
      c_system('xdg-open ' + path);
    end else begin
      WriteLn('Fehler beim Speichern!');
    end;

    WriteLn('========================================');
    WriteLn(libfive_tree_print(ofitting.obj));
    WriteLn('========================================');
    WriteLn(libfive_tree_print(v1(1.1)));
    WriteLn('========================================');
    WriteLn(libfive_tree_print(inverse(v1(1.1))));
    WriteLn('========================================');
    WriteLn(libfive_tree_print(omain_z.obj));
    WriteLn('========================================');
    WriteLn(libfive_tree_print(rectangle(v2(2, 3), v2(4, 5))));

    //    libfive_tree_delete(fitting);
  end;

begin
  main;
end.
