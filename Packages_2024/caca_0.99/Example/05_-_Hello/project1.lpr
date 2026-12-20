program project1;

uses
  fp_caca;

procedure main;
var
  dp: Pcaca_display_t;
  cv: Pcaca_canvas_t;
  ev: Tcaca_event_t;
  evType: Tcaca_event_type;
  keyCh: LongInt;
begin
  dp := caca_create_display(nil);
  if dp = nil then
    Exit;

  cv := caca_get_canvas(dp);
  caca_disable_dirty_rect(cv);
  caca_clear_canvas(cv);

  caca_set_color_ansi(cv, CACA_BLACK, CACA_GREEN);
  caca_put_str(cv, 5, 5, 'GRUEN = OK');

  caca_set_color_ansi(cv, CACA_BLACK, CACA_RED);
  caca_put_str(cv, 5, 7, 'ROT = OK');

  caca_set_color_ansi(cv, CACA_BLACK, CACA_BLUE);
  caca_put_str(cv, 5, 9, 'BLAU = OK');

  caca_set_color_ansi(cv, CACA_BLACK, CACA_CYAN);
  caca_put_str(cv, 5, 11, 'CYAN = OK');

  caca_refresh_display(dp);

  if caca_get_event(dp, CACA_EVENT_KEY_PRESS, @ev, -1) <> 0 then
  begin
    evType := caca_get_event_type(@ev);
    if evType = CACA_EVENT_KEY_PRESS then
      keyCh := caca_get_event_key_ch(@ev);
  end;

  caca_free_display(dp);
end;

begin
  main;
end.

