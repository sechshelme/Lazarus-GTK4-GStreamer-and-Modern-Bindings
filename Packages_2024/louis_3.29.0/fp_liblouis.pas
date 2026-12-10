unit fp_liblouis;

interface


const
  {$IFDEF Linux}
  liblouis = 'louis';
  {$ENDIF}

  {$IFDEF Windows}
  liblouis = 'louis.dll';
  {$ENDIF}

  {$IFDEF FPC}
  {$PACKRECORDS C}
  {$ENDIF}


type
  pwidechar = ^Twidechar;
  Twidechar = dword;

  Pformtype = ^Tformtype;
  Tformtype = word;

function lou_getProgramPath: Pchar; cdecl; external liblouis;

type
  Ptypeforms = ^Ttypeforms;
  Ttypeforms = longint;

const
  plain_text = $0000;
  emph_1 = $0001;
  emph_2 = $0002;
  emph_3 = $0004;
  emph_4 = $0008;
  emph_5 = $0010;
  emph_6 = $0020;
  emph_7 = $0040;
  emph_8 = $0080;
  emph_9 = $0100;
  emph_10 = $0200;
  computer_braille = $0400;
  no_translate = $0800;
  no_contract = $1000;

const
  italic = emph_1;
  underline = emph_2;
  bold = emph_3;
  comp_emph_1 = emph_1;
  comp_emph_2 = emph_2;
  comp_emph_3 = emph_3;
  EMPH_NAME_BOLD = 'bold';
  EMPH_NAME_ITALIC = 'italic';
  EMPH_NAME_UNDERLINE = 'underline';

type
  PtranslationModes = ^TtranslationModes;
  TtranslationModes = longint;

const
  noContractions = 1;
  compbrlAtCursor = 2;
  dotsIO = 4;
  compbrlLeftCursor = 32;
  ucBrl = 64;
  noUndefined = 128;
  partialTrans = 256;

const
  noUndefinedDots = noUndefined;

function lou_version: Pchar; cdecl; external liblouis;
function lou_charSize: longint; cdecl; external liblouis;
function lou_translateString(tableList: Pchar; inbuf: pwidechar; inlen: Plongint; outbuf: pwidechar; outlen: Plongint;
  typeform: Pformtype; spacing: Pchar; mode: longint): longint; cdecl; external liblouis;
function lou_translate(tableList: Pchar; inbuf: pwidechar; inlen: Plongint; outbuf: pwidechar; outlen: Plongint;
  typeform: Pformtype; spacing: Pchar; outputPos: Plongint; inputPos: Plongint; cursorPos: Plongint;
  mode: longint): longint; cdecl; external liblouis;
function lou_translatePrehyphenated(tableList: Pchar; inbuf: pwidechar; inlen: Plongint; outbuf: pwidechar; outlen: Plongint;
  typeform: Pformtype; spacing: Pchar; outputPos: Plongint; inputPos: Plongint; cursorPos: Plongint;
  inputHyphens: Pchar; outputHyphens: Pchar; mode: longint): longint; cdecl; external liblouis;
function lou_hyphenate(tableList: Pchar; inbuf: pwidechar; inlen: longint; hyphens: Pchar; mode: longint): longint; cdecl; external liblouis;
function lou_dotsToChar(tableList: Pchar; inbuf: pwidechar; outbuf: pwidechar; length: longint; mode: longint): longint; cdecl; external liblouis;
function lou_charToDots(tableList: Pchar; inbuf: pwidechar; outbuf: pwidechar; length: longint; mode: longint): longint; cdecl; external liblouis;
function lou_backTranslateString(tableList: Pchar; inbuf: pwidechar; inlen: Plongint; outbuf: pwidechar; outlen: Plongint;
  typeform: Pformtype; spacing: Pchar; mode: longint): longint; cdecl; external liblouis;
function lou_backTranslate(tableList: Pchar; inbuf: pwidechar; inlen: Plongint; outbuf: pwidechar; outlen: Plongint;
  typeform: Pformtype; spacing: Pchar; outputPos: Plongint; inputPos: Plongint; cursorPos: Plongint;
  mode: longint): longint; cdecl; external liblouis;
procedure lou_logPrint(format: Pchar); cdecl; varargs; external liblouis;
procedure lou_logFile(filename: Pchar); cdecl; external liblouis;
function lou_readCharFromFile(fileName: Pchar; mode: Plongint): longint; cdecl; external liblouis;
procedure lou_logEnd; cdecl; external liblouis;
function lou_getTable(tableList: Pchar): pointer; cdecl; external liblouis;
function lou_checkTable(tableList: Pchar): longint; cdecl; external liblouis;

type
  Tregister_func = function(table: Pchar; base: Pchar): PPchar; cdecl;

procedure lou_registerTableResolver(resolver: Tregister_func); cdecl; external liblouis;
function lou_compileString(tableList: Pchar; inString: Pchar): longint; cdecl; external liblouis;
function lou_getTypeformForEmphClass(tableList: Pchar; emphClass: Pchar): Tformtype; cdecl; external liblouis;
function lou_getEmphClasses(tableList: Pchar): PPchar; cdecl; external liblouis;
function lou_setDataPath(path: Pchar): Pchar; cdecl; external liblouis;
function lou_getDataPath: Pchar; cdecl; external liblouis;

type
  PlogLevels = ^TlogLevels;
  TlogLevels = longint;

const
  LOU_LOG_ALL = 0;
  LOU_LOG_DEBUG = 10000;
  LOU_LOG_INFO = 20000;
  LOU_LOG_WARN = 30000;
  LOU_LOG_ERROR = 40000;
  LOU_LOG_FATAL = 50000;
  LOU_LOG_OFF = 60000;

type
  Tlogcallback = procedure(level: TlogLevels; message: Pchar); cdecl;

procedure lou_registerLogCallback(callback: Tlogcallback); cdecl; external liblouis;
procedure lou_setLogLevel(level: TlogLevels); cdecl; external liblouis;

type
  PLOU_UnicodeConstants = ^TLOU_UnicodeConstants;
  TLOU_UnicodeConstants = longint;

const
  LOU_ROW_BRAILLE = $2800;

type
  PBrailleDots = ^TBrailleDots;
  TBrailleDots = longint;

const
  LOU_DOT_1 = $01;
  LOU_DOT_2 = $02;
  LOU_DOT_3 = $04;
  LOU_DOT_4 = $08;
  LOU_DOT_5 = $10;
  LOU_DOT_6 = $20;
  LOU_DOT_7 = $40;
  LOU_DOT_8 = $80;
  LOU_DOT_9 = $100;
  LOU_DOT_10 = $200;
  LOU_DOT_11 = $400;
  LOU_DOT_12 = $800;
  LOU_DOT_13 = $1000;
  LOU_DOT_14 = $2000;
  LOU_DOT_15 = $4000;
  LOU_DOTS = $8000;

const
  LOU_ENDSEGMENT = $ffff;

procedure lou_indexTables(tables: PPchar); cdecl; external liblouis;
function lou_findTable(query: Pchar): Pchar; cdecl; external liblouis;
function lou_findTables(query: Pchar): PPchar; cdecl; external liblouis;
function lou_getTableInfo(table: Pchar; key: Pchar): Pchar; cdecl; external liblouis;
function lou_listTables: PPchar; cdecl; external liblouis;
procedure lou_free; cdecl; external liblouis;

// === Konventiert am: 10-12-26 13:24:53 ===


implementation



end.
