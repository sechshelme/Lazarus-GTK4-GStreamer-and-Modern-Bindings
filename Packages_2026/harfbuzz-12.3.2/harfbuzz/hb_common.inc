{$IFDEF read_interface}

type
  Pint8_t = ^Tint8_t;
  Tint8_t = shortint;

  Puint8_t = ^Tuint8_t;
  Tuint8_t = byte;

  Pint16_t = ^Tint16_t;
  Tint16_t = smallint;

  Puint16_t = ^Tuint16_t;
  Tuint16_t = word;

  Pint32_t = ^Tint32_t;
  Tint32_t = longint;

  Puint32_t = ^Tuint32_t;
  Tuint32_t = dword;

  Pint64_t = ^Tint64_t;
  Tint64_t = int64;

  Puint64_t = ^Tuint64_t;
  Tuint64_t = qword;

  Phb_bool_t = ^Thb_bool_t;
  Thb_bool_t = longint;

  Phb_codepoint_t = ^Thb_codepoint_t;
  Thb_codepoint_t = Tuint32_t;

type
  Phb_font_t = type Pointer;
  // ====

  Phb_position_t = ^Thb_position_t;
  Thb_position_t = Tint32_t;

  Phb_mask_t = ^Thb_mask_t;
  Thb_mask_t = Tuint32_t;

  Thb_var_int_t = record
    case longint of
      0: (u32: Tuint32_t);
      1: (i32: Tint32_t);
      2: (u16: array[0..1] of Tuint16_t);
      3: (i16: array[0..1] of Tint16_t);
      4: (u8: array[0..3] of Tuint8_t);
      5: (i8: array[0..3] of Tint8_t);
  end;
  Phb_var_int_t = ^Thb_var_int_t;

  Thb_var_num_t = record
    case longint of
      0: (f: single);
      1: (u32: Tuint32_t);
      2: (i32: Tint32_t);
      3: (u16: array[0..1] of Tuint16_t);
      4: (i16: array[0..1] of Tint16_t);
      5: (u8: array[0..3] of Tuint8_t);
      6: (i8: array[0..3] of Tint8_t);
  end;
  Phb_var_num_t = ^Thb_var_num_t;

  Phb_tag_t = ^Thb_tag_t;
  Thb_tag_t = Tuint32_t;

const
  HB_TAG_NONE = 0;
  HB_TAG_MAX = (Ord($FF) shl 24) or (Ord($FF) shl 16) or (Ord($FF) shl 8) or Ord($FF);
  HB_TAG_MAX_SIGNED = (Ord($7F) shl 24) or (Ord($FF) shl 16) or (Ord($FF) shl 8) or Ord($FF);


function hb_tag_from_string(str: pchar; len: longint): Thb_tag_t; cdecl; external libharfbuzz;
procedure hb_tag_to_string(tag: Thb_tag_t; buf: pchar); cdecl; external libharfbuzz;

type
  Phb_direction_t = ^Thb_direction_t;
  Thb_direction_t = longint;

const
  HB_DIRECTION_INVALID = 0;
  HB_DIRECTION_LTR = 4;
  HB_DIRECTION_RTL = 5;
  HB_DIRECTION_TTB = 6;
  HB_DIRECTION_BTT = 7;

function hb_direction_from_string(str: pchar; len: longint): Thb_direction_t; cdecl; external libharfbuzz;
function hb_direction_to_string(direction: Thb_direction_t): pchar; cdecl; external libharfbuzz;

type
  Phb_language_impl_t = Pointer;
  Phb_language_t = ^Thb_language_t;
  Thb_language_t = Phb_language_impl_t;

function hb_language_from_string(str: pchar; len: longint): Thb_language_t; cdecl; external libharfbuzz;
function hb_language_to_string(language: Thb_language_t): pchar; cdecl; external libharfbuzz;

function hb_language_get_default: Thb_language_t; cdecl; external libharfbuzz;
function hb_language_matches(language: Thb_language_t; specific: Thb_language_t): Thb_bool_t; cdecl; external libharfbuzz;

type
  Phb_script_t = ^Thb_script_t;
  Thb_script_t = longint;

function hb_script_from_iso15924_tag(tag: Thb_tag_t): Thb_script_t; cdecl; external libharfbuzz;
function hb_script_from_string(str: pchar; len: longint): Thb_script_t; cdecl; external libharfbuzz;
function hb_script_to_iso15924_tag(script: Thb_script_t): Thb_tag_t; cdecl; external libharfbuzz;
function hb_script_get_horizontal_direction(script: Thb_script_t): Thb_direction_t; cdecl; external libharfbuzz;

type
  Thb_user_data_key_t = record
    unused: char;
  end;
  Phb_user_data_key_t = ^Thb_user_data_key_t;

  Thb_destroy_func_t = procedure(user_data: pointer); cdecl;

const
  HB_FEATURE_GLOBAL_START = 0;

type
  Phb_feature_t = ^Thb_feature_t;

  Thb_feature_t = record
    tag: Thb_tag_t;
    Value: Tuint32_t;
    start: dword;
    end_: dword;
  end;

function hb_feature_from_string(str: pchar; len: longint; feature: Phb_feature_t): Thb_bool_t; cdecl; external libharfbuzz;
procedure hb_feature_to_string(feature: Phb_feature_t; buf: pchar; size: dword); cdecl; external libharfbuzz;

type
  Thb_variation_t = record
    tag: Thb_tag_t;
    Value: single;
  end;
  Phb_variation_t = ^Thb_variation_t;

function hb_variation_from_string(str: pchar; len: longint; variation: Phb_variation_t): Thb_bool_t; cdecl; external libharfbuzz;
procedure hb_variation_to_string(variation: Phb_variation_t; buf: pchar; size: dword); cdecl; external libharfbuzz;

type
  Phb_color_t = ^Thb_color_t;
  Thb_color_t = Tuint32_t;

function hb_color_get_alpha(color: Thb_color_t): Tuint8_t; cdecl; external libharfbuzz;
function hb_color_get_red(color: Thb_color_t): Tuint8_t; cdecl; external libharfbuzz;
function hb_color_get_green(color: Thb_color_t): Tuint8_t; cdecl; external libharfbuzz;
function hb_color_get_blue(color: Thb_color_t): Tuint8_t; cdecl; external libharfbuzz;

type
  Thb_glyph_extents_t = record
    x_bearing: Thb_position_t;
    y_bearing: Thb_position_t;
    Width: Thb_position_t;
    Height: Thb_position_t;
  end;
  Phb_glyph_extents_t = ^Thb_glyph_extents_t;

function HB_DIRECTION_IS_VALID(dir: UInt32): boolean;
function HB_DIRECTION_IS_HORIZONTAL(dir: UInt32): boolean;
function HB_DIRECTION_IS_VERTICAL(dir: UInt32): boolean;
function HB_DIRECTION_IS_FORWARD(dir: UInt32): boolean;
function HB_DIRECTION_IS_BACKWARD(dir: UInt32): boolean;

function HB_DIRECTION_REVERSE(direction: UInt32): Thb_direction_t;
function HB_COLOR(b, g, r, a: byte): Thb_color_t;

const
  HB_CODEPOINT_INVALID = Thb_codepoint_t(-1);
  HB_LANGUAGE_INVALID = Thb_language_t(0);
  HB_FEATURE_GLOBAL_END = UInt32(-1);

function hb_malloc(size: Tsize_t): Pointer; cdecl; external libharfbuzz;
function hb_calloc(nmemb: Tsize_t; size: Tsize_t): Pointer; cdecl; external libharfbuzz;
function hb_realloc(ptr: Pointer; size: Tsize_t): Pointer; cdecl; external libharfbuzz;
procedure hb_free(ptr: Pointer); cdecl; external libharfbuzz;


  // === Konventiert am: 25-12-24 16:53:42 ===


{$ENDIF read_interface}


{$IFDEF read_implementation}


function HB_DIRECTION_IS_VALID(dir: UInt32): boolean;
begin
  HB_DIRECTION_IS_VALID := ((dword(dir)) and (not (3))) = 4;
end;

function HB_DIRECTION_IS_HORIZONTAL(dir: UInt32): boolean;
begin
  HB_DIRECTION_IS_HORIZONTAL := ((dword(dir)) and (not (1))) = 4;
end;

function HB_DIRECTION_IS_VERTICAL(dir: UInt32): boolean;
begin
  HB_DIRECTION_IS_VERTICAL := ((dword(dir)) and (not (1))) = 6;
end;

function HB_DIRECTION_IS_FORWARD(dir: UInt32): boolean;
begin
  HB_DIRECTION_IS_FORWARD := ((dword(dir)) and (not (2))) = 4;
end;

function HB_DIRECTION_IS_BACKWARD(dir: UInt32): boolean;
begin
  HB_DIRECTION_IS_BACKWARD := ((dword(dir)) and (not (2))) = 5;
end;

function HB_DIRECTION_REVERSE(direction: UInt32): Thb_direction_t;
begin
  HB_DIRECTION_REVERSE := Thb_direction_t(uint32(direction) xor 1);
end;

function HB_COLOR(b, g, r, a: byte): Thb_color_t;
begin
  HB_COLOR := Thb_color_t((b shl 24) or (g shl 16) or (r shl 8) or a);
end;


{$ENDIF read_implementation}
