program project1;

uses
  fp_libfive,
  fp_libfive_stdlib;

  function Tvec3(x, y, z: Tlibfive_tree): Ttvec3;
  begin
    Result.x := x;
    Result.y := y;
    Result.z := z;
  end;

  procedure main;
  const
    r_main_out = 1.9;
    r_main_in = 1.6;
    len_main = 9.0;

    r_branch_out = 1.3;
    r_branch_in = 1.0;
    len_branch = 4.5;
  var
    main_z, main_out, branch_out, outer_body, hole_main_z,
    hole_main, hole_branch, inner_holes, fitting_small, fitting: Tlibfive_tree;
    hole_main_len: single;

    bounds: Tlibfive_region3 = (X: (lower: -55.0; upper: 55.0); Y: (lower: -55.0; upper: 55.0); Z: (lower: -55.0; upper: 55.0));

  begin

    // 1. Hauptrohr (entlang X-Achse)
    main_z := cylinder_z(
      libfive_tree_const(r_main_out),
      libfive_tree_const(len_main),
      tvec3(libfive_tree_const(0.0), libfive_tree_const(0.0), libfive_tree_const(-len_main / 2.0)));
    main_out := rotate_y(
      main_z,
      libfive_tree_const(pi/2),
      tvec3(libfive_tree_const(0.0), libfive_tree_const(0.0), libfive_tree_const(0.0)));

    // 2. Abzweigrohr (entlang Z-Achse)
    branch_out := cylinder_z(
      libfive_tree_const(r_branch_out),
      libfive_tree_const(len_branch + 0.5),
      tvec3(libfive_tree_const(0.0), libfive_tree_const(0.0), libfive_tree_const(-0.5)));


    // 4. Innenbohrungen
    hole_main_len := len_main + 0.4;
    hole_main_z := cylinder_z(
      libfive_tree_const(r_main_in),
      libfive_tree_const(hole_main_len),
      tvec3(libfive_tree_const(0.0), libfive_tree_const(0.0), libfive_tree_const(-hole_main_len / 2.0)));
    hole_main := rotate_y(
      hole_main_z,
      libfive_tree_const(pi/2),
      tvec3(libfive_tree_const(0.0), libfive_tree_const(0.0), libfive_tree_const(0.0)));
    hole_branch := cylinder_z(
      libfive_tree_const(r_branch_in),
      libfive_tree_const(len_branch + 0.4),
      tvec3(libfive_tree_const(0.0), libfive_tree_const(0.0), libfive_tree_const(-0.2)));

//    inner_holes := _union(hole_main, hole_branch);
    inner_holes := blend_expt_unit(hole_main, hole_branch, libfive_tree_const(0.75));

    // 3. Sauberes Blending im optimalen Wertebereich (0.35f entspricht ~3.5 mm Hohlkehle)
    outer_body := blend_expt_unit(main_out, branch_out, libfive_tree_const(0.75));

    // 5. Innenraum abziehen
    fitting_small := difference(outer_body, inner_holes);

    // 6. Wieder auf exakte Millimeter (Faktor 10) skalieren
    fitting := scale_xyz(
      fitting_small,
      tvec3(libfive_tree_const(10.0), libfive_tree_const(10.0), libfive_tree_const(10.0)),
      tvec3(libfive_tree_const(0.0), libfive_tree_const(0.0), libfive_tree_const(0.0)));

    // 7. Kubische Bounding Box in Millimetern

    WriteLn('Berechne Mesh...');
    if (libfive_tree_save_mesh(fitting, bounds, 0.30, 't_fitting_d32_20.stl')) then begin
      WriteLn('Erfolgreich gespeichert als t_fitting_d32_20.stl');
    end else begin
      WriteLn('Fehler beim Speichern!');
    end;

    libfive_tree_delete(fitting);
  end;

begin
  main;
end.
