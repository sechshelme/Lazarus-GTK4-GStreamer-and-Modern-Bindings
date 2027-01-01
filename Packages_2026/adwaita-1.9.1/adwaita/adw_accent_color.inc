
{$IFDEF read_interface}

type
  PAdwAccentColor = ^TAdwAccentColor;
  TAdwAccentColor = longint;

const
  ADW_ACCENT_COLOR_BLUE = 0;
  ADW_ACCENT_COLOR_TEAL = 1;
  ADW_ACCENT_COLOR_GREEN = 2;
  ADW_ACCENT_COLOR_YELLOW = 3;
  ADW_ACCENT_COLOR_ORANGE = 4;
  ADW_ACCENT_COLOR_RED = 5;
  ADW_ACCENT_COLOR_PINK = 6;
  ADW_ACCENT_COLOR_PURPLE = 7;
  ADW_ACCENT_COLOR_SLATE = 8;

procedure adw_accent_color_to_rgba(self: TAdwAccentColor; rgba: PGdkRGBA); cdecl; external libadwaita;
procedure adw_accent_color_to_standalone_rgba(self: TAdwAccentColor; dark: Tgboolean; rgba: PGdkRGBA); cdecl; external libadwaita;
procedure adw_rgba_to_standalone(rgba: PGdkRGBA; dark: Tgboolean; standalone_rgba: PGdkRGBA); cdecl; external libadwaita;

// === Konventiert am: 1-1-27 15:38:00 ===


{$ENDIF read_interface}


{$IFDEF read_implementation}


{$ENDIF read_implementation}
