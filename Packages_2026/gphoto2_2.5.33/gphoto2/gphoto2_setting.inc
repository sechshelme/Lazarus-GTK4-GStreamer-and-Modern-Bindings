{$IFDEF read_interface}


type
  Tgp_settings_func = function(id: PAnsiChar; key: PAnsiChar; value: PAnsiChar; userdata: Pointer): longint; cdecl;

procedure gp_setting_set_get_func(func: Tgp_settings_func; userdata: Pointer); cdecl; external libgphoto2;
procedure gp_setting_set_set_func(func: Tgp_settings_func; userdata: Pointer); cdecl; external libgphoto2;
function gp_setting_set(id: pchar; key: pchar; value: pchar): longint; cdecl; external libgphoto2;
function gp_setting_get(id: pchar; key: pchar; value: pchar): longint; cdecl; external libgphoto2;

// === Konventiert am: 17-11-25 15:47:18 ===


{$ENDIF read_interface}


{$IFDEF read_implementation}



{$ENDIF read_implementation}
