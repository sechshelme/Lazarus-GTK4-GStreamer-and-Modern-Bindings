program project1;

uses
  fp_glib2,
  fp_harfbuzz,
  fp_cairo,
  fp_GTK4;

type
  TAppData = record
    hb_face: Phb_face_t;
    hb_font: Phb_font_t;
    hb_buffer: Phb_buffer_t;
    draw_funcs: Phb_draw_funcs_t;
  end;
  PAppData = ^TAppData;

const
  font_path = '/usr/share/fonts/truetype/dejavu/DejaVuSans.ttf';
  font_size = 42.0; // Schriftgröße in Pixeln
  SCALE = 64;

  // --- HarfBuzz Draw-Callbacks für Cairo ---

  procedure move_to_cb(dfuncs: Phb_draw_funcs_t; draw_data: Pointer; st: Phb_draw_state_t; to_x, to_y: Single; user_data: Pointer); cdecl;
  var
    cr: Pcairo_t absolute draw_data;
  begin
    cairo_move_to(cr, to_x / SCALE, -to_y / SCALE);
  end;

  procedure line_to_cb(dfuncs: Phb_draw_funcs_t; draw_data: Pointer; st: Phb_draw_state_t; to_x, to_y: Single; user_data: Pointer); cdecl;
  var
    cr: Pcairo_t absolute draw_data;
  begin
    cairo_line_to(cr, to_x / SCALE, -to_y / SCALE);
  end;

  procedure cubic_to_cb(dfuncs: Phb_draw_funcs_t; draw_data: Pointer; st: Phb_draw_state_t; control1_x, control1_y, control2_x, control2_y, to_x, to_y: Single; user_data: Pointer); cdecl;
  var
    cr: Pcairo_t absolute draw_data;
  begin
    cairo_curve_to(cr, control1_x / SCALE, -control1_y / SCALE, control2_x / SCALE, -control2_y / SCALE, to_x / SCALE, -to_y / SCALE);
  end;

  procedure close_path_cb(dfuncs: Phb_draw_funcs_t; draw_data: Pointer; st: Phb_draw_state_t; user_data: Pointer); cdecl;
  var
    cr: Pcairo_t absolute draw_data;
  begin
    cairo_close_path(cr);
  end;

  // --- GTK4 Callbacks ---

  procedure quit_cp(widget: PGtkWidget; Data: Tgpointer); cdecl;
  var
    window: PGtkWindow;
  begin
    window := GTK_WINDOW(gtk_widget_get_ancestor(widget, GTK_TYPE_WINDOW));
    gtk_window_close(window);
  end;

  procedure draw_func(drawing_area: PGtkDrawingArea; cr: Pcairo_t; Width: longint; Height: longint; user_data: Tgpointer); cdecl;
  const
    text = 'Hello World ! 😀  😄  ☺️';
    counter: int64 = 0;
  var
    appData: PAppData absolute user_data;
    hb_info: Phb_glyph_info_t;
    hb_pos: Phb_glyph_position_t;
    hb_len: DWord = 0;
    x, y, text_width: double;
    i: integer;
    s: string;
  begin
    inc(counter);
    WriteStr(s, text, ' (', counter, ')');

    cairo_set_source_rgb(cr, 0.95, 0.55, 0.55);
    cairo_paint(cr);

    // Text mit HarfBuzz formen (Shaping)
    hb_buffer_clear_contents(appData^.hb_buffer);
    hb_buffer_add_utf8(appData^.hb_buffer, PChar(s), -1, 0, -1);
    hb_buffer_guess_segment_properties(appData^.hb_buffer);
    hb_shape(appData^.hb_font, appData^.hb_buffer, nil, 0);

    hb_info := hb_buffer_get_glyph_infos(appData^.hb_buffer, @hb_len);
    hb_pos := hb_buffer_get_glyph_positions(appData^.hb_buffer, @hb_len);

    if hb_len = 0 then
      Exit;

    text_width := 0.0;
    for i := 0 to hb_len - 1 do
      text_width += hb_pos[i].x_advance / SCALE;

    x := (Width - text_width) * 0.5;
    y := Height * 0.70;
    cairo_set_source_rgb(cr, 0.1, 0.2, 0.6);

    for i := 0 to hb_len - 1 do begin
      cairo_save(cr);
      cairo_translate(cr, x + (hb_pos[i].x_offset / SCALE), y - (hb_pos[i].y_offset / SCALE));
      cairo_new_path(cr);

      hb_font_draw_glyph_or_fail(appData^.hb_font, hb_info[i].codepoint, appData^.draw_funcs, cr);

      cairo_fill(cr);
      cairo_restore(cr);

      x += hb_pos[i].x_advance / SCALE;
    end;
  end;

  procedure startup(app: PGtkApplication; user_data: Tgpointer); cdecl;
  var
    appData: PAppData absolute user_data;
    font_scale: Integer;
  begin
    appData^.hb_face := hb_face_create_from_file_or_fail(font_path, 0);
    if appData^.hb_face = nil then begin
      g_printf('[Fehler] Konnte Schrift nicht laden: %s'#10, font_path);
      Exit;
    end;

    appData^.hb_font := hb_font_create(appData^.hb_face);
    font_scale := Round(font_size * SCALE);
    hb_font_set_scale(appData^.hb_font, font_scale, font_scale);

    appData^.hb_buffer := hb_buffer_create;

    appData^.draw_funcs := hb_draw_funcs_create;
    hb_draw_funcs_set_move_to_func(appData^.draw_funcs, @move_to_cb, nil, nil);
    hb_draw_funcs_set_line_to_func(appData^.draw_funcs, @line_to_cb, nil, nil);
    hb_draw_funcs_set_cubic_to_func(appData^.draw_funcs, @cubic_to_cb, nil, nil);
    hb_draw_funcs_set_close_path_func(appData^.draw_funcs, @close_path_cb, nil, nil);
    hb_draw_funcs_make_immutable(appData^.draw_funcs);
  end;

  procedure activate(app: PGtkApplication; user_data: Tgpointer); cdecl;
  var
    appData: PAppData absolute user_data;
    window, box, button, drawing_area: PGtkWidget;
  begin
    window := gtk_application_window_new(app);
    gtk_window_set_title(GTK_WINDOW(window), 'HarfBuzz Pure Vector Example');
    gtk_window_set_default_size(GTK_WINDOW(window), 550, 200);

    box := gtk_box_new(GTK_ORIENTATION_VERTICAL, 5);
    gtk_window_set_child(GTK_WINDOW(window), box);

    drawing_area := gtk_drawing_area_new;
    gtk_widget_set_vexpand(drawing_area, True);
    gtk_widget_set_hexpand(drawing_area, True);
    gtk_drawing_area_set_draw_func(GTK_DRAWING_AREA(drawing_area), @draw_func, appData, nil);

    gtk_widget_set_size_request(drawing_area, 600, 100);
    gtk_box_append(GTK_BOX(box), drawing_area);

    button := gtk_button_new_with_label('Quit');
    g_signal_connect(button, 'clicked', G_CALLBACK(@quit_cp), nil);
    gtk_box_append(GTK_BOX(box), button);

    gtk_window_present(GTK_WINDOW(window));
  end;

  procedure shutdown(app: PGtkApplication; user_data: Tgpointer); cdecl;
  var
    appData: PAppData absolute user_data;
  begin
    hb_draw_funcs_destroy(appData^.draw_funcs);
    hb_buffer_destroy(appData^.hb_buffer);
    hb_font_destroy(appData^.hb_font);
    hb_face_destroy(appData^.hb_face);
  end;

  procedure main;
  var
    app: PGtkApplication;
    appData: TAppData;
  begin
    app := gtk_application_new('org.gtk.example', G_APPLICATION_DEFAULT_FLAGS);
    g_signal_connect(app, 'startup', G_CALLBACK(@startup), @appData);
    g_signal_connect(app, 'activate', G_CALLBACK(@activate), @appData);
    g_signal_connect(app, 'shutdown', G_CALLBACK(@shutdown), @appData);
    g_application_run(G_APPLICATION(app), argc, argv);
    g_object_unref(app);
  end;

begin
  main;
end.

