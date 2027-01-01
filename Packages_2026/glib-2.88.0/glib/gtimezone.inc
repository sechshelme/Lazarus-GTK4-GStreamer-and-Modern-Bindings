{$IFDEF read_interface}

type
  PGTimeZone = type Pointer;
  PPGTimeZone = ^PGTimeZone;

type
  PGTimeType = ^TGTimeType;
  TGTimeType = longint;
const
  G_TIME_TYPE_STANDARD = 0;
  G_TIME_TYPE_DAYLIGHT = 1;
  G_TIME_TYPE_UNIVERSAL = 2;

function g_time_zone_new(identifier: Pgchar): PGTimeZone; cdecl; external libglib2; deprecated;
function g_time_zone_new_identifier(identifier: Pgchar): PGTimeZone; cdecl; external libglib2;
function g_time_zone_new_utc: PGTimeZone; cdecl; external libglib2;
function g_time_zone_new_local: PGTimeZone; cdecl; external libglib2;
function g_time_zone_new_offset(seconds: Tgint32): PGTimeZone; cdecl; external libglib2;
function g_time_zone_ref(tz: PGTimeZone): PGTimeZone; cdecl; external libglib2;
procedure g_time_zone_unref(tz: PGTimeZone); cdecl; external libglib2;
function g_time_zone_find_interval(tz: PGTimeZone; _type: TGTimeType; time_: Tgint64): Tgint; cdecl; external libglib2;
function g_time_zone_adjust_time(tz: PGTimeZone; _type: TGTimeType; time_: Pgint64): Tgint; cdecl; external libglib2;
function g_time_zone_get_abbreviation(tz: PGTimeZone; interval: Tgint): Pgchar; cdecl; external libglib2;
function g_time_zone_get_offset(tz: PGTimeZone; interval: Tgint): Tgint32; cdecl; external libglib2;
function g_time_zone_is_dst(tz: PGTimeZone; interval: Tgint): Tgboolean; cdecl; external libglib2;
function g_time_zone_get_identifier(tz: PGTimeZone): Pgchar; cdecl; external libglib2;

// === Konventiert am: 22-6-26 19:40:29 ===


{$ENDIF read_interface}


{$IFDEF read_implementation}



{$ENDIF read_implementation}
