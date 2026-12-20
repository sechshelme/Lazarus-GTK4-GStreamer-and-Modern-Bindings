  {$IFDEF read_interface}


const
  SND_ERROR_BEGIN = 500000;
  SND_ERROR_INCOMPATIBLE_VERSION = SND_ERROR_BEGIN + 0;

function snd_strerror(errnum: longint): pchar; cdecl; external libasound;

const
  SND_LOG_ERROR = 1;
  SND_LOG_WARN = 2;
  SND_LOG_INFO = 3;
  SND_LOG_DEBUG = 4;
  SND_LOG_TRACE = 5;
  SND_LOG_LAST = SND_LOG_TRACE;

  SND_ILOG_CORE = 1;
  SND_ILOG_CONFIG = 2;
  SND_ILOG_CONTROL = 3;
  SND_ILOG_HWDEP = 4;
  SND_ILOG_TIMER = 5;
  SND_ILOG_RAWMIDI = 6;
  SND_ILOG_PCM = 7;
  SND_ILOG_MIXER = 8;
  SND_ILOG_SEQUENCER = 9;
  SND_ILOG_UCM = 10;
  SND_ILOG_TOPOLOGY = 11;
  SND_ILOG_ASERVER = 12;
  SND_ILOG_LAST = SND_ILOG_ASERVER;

type
  Tsnd_lib_log_handler_t = procedure(prio: longint; _interface: longint; file_: pchar; line: longint; _function: pchar; errcode: longint; fmt: pchar; arg: Tva_list); cdecl;

var
  snd_lib_vlog: Tsnd_lib_log_handler_t; cvar; external libasound;

function snd_lib_log_filter(prio: longint; _interface: longint; configstr: pchar): longint; cdecl; external libasound;
procedure snd_lib_log(prio: longint; _interface: longint; file_: pchar; line: longint; _function: pchar; errcode: longint; fmt: pchar); varargs; cdecl; external libasound;
procedure snd_lib_check(_interface: longint; file_: pchar; line: longint; _function: pchar; errcode: longint; fmt: pchar); varargs; cdecl; external libasound;
function snd_lib_log_set_handler(handler: Tsnd_lib_log_handler_t): Tsnd_lib_log_handler_t; cdecl; external libasound;
function snd_lib_log_set_local(handler: Tsnd_lib_log_handler_t): Tsnd_lib_log_handler_t; cdecl; external libasound;
function snd_lib_log_priority(prio: longint): pchar; cdecl; external libasound;
function snd_lib_log_interface(_interface: longint): pchar; cdecl; external libasound;

type
  Tsnd_lib_error_handler_t = procedure(file_: pchar; line: longint; _function: pchar; err: longint; fmt: pchar); varargs; cdecl;

var
  snd_lib_error: Tsnd_lib_error_handler_t; cvar; external libasound;

function snd_lib_error_set_handler(handler: Tsnd_lib_error_handler_t): longint; cdecl; external libasound;

type
  Tsnd_local_error_handler_t = procedure(file_: pchar; line: longint; func: pchar; err: longint; fmt: pchar; arg: Tva_list); cdecl;

function snd_lib_error_set_local(func: Tsnd_local_error_handler_t): Tsnd_local_error_handler_t; cdecl; external libasound;

// === Konventiert am: 19-11-25 16:12:29 ===


{$ENDIF read_interface}


{$IFDEF read_implementation}



{$ENDIF read_implementation}
