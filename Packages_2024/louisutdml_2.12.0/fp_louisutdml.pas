unit fp_louisutdml;

interface

uses
  fp_louis;

const
  {$IFDEF Linux}
  liblouisutdml = 'louisutdml';
  {$ENDIF}

  {$IFDEF Windows}
  liblouisutdml = 'louisutdml.dll';
  {$ENDIF}

  {$IFDEF FPC}
  {$PACKRECORDS C}
  {$ENDIF}

function lou_getProgramPath: Pchar; cdecl; external liblouisutdml;

function lbu_version: Pchar; cdecl; external liblouisutdml;
procedure lbu_loadXMLCatalog(fiilename: Pchar); cdecl; external liblouisutdml;
function lbu_initialize(configFileList: Pchar; logFileName: Pchar; settingsString: Pchar): pointer; cdecl; external liblouisutdml;

type
  PProcessingModes = ^TProcessingModes;
  TProcessingModes = longint;

const
  doInit = 1 shl 30;
  htmlDoc = 1 shl 29;
  notUC = 1 shl 28;
  notSync = 1 shl 27;
  utdInput = 1 shl 26;
  convertOnly = 1 shl 25;
  louisDots = 1 shl 24;

function lbu_translateString(configFileList: Pchar; inbuf: Pchar; inlen: longint; outbuf: pwidechar; outlen: Plongint;
  logFileName: Pchar; settingsString: Pchar; mode: dword): longint; cdecl; external liblouisutdml;
function lbu_backTranslateString(configFileList: Pchar; inbuf: Pchar; inlen: longint; outbuf: pwidechar; outlen: Plongint;
  logFileName: Pchar; settingsString: Pchar; mode: dword): longint; cdecl; external liblouisutdml;
function lbu_translateFile(configFileList: Pchar; inputFileName: Pchar; outputFileName: Pchar; logFileName: Pchar; settingsString: Pchar;
  mode: dword): longint; cdecl; external liblouisutdml;
function lbu_translateTextFile(configFileList: Pchar; inputFileName: Pchar; outputFileName: Pchar; logFileName: Pchar; settingsString: Pchar;
  mode: dword): longint; cdecl; external liblouisutdml;
function lbu_backTranslateFile(configFileList: Pchar; inputFileName: Pchar; outputFileName: Pchar; logFileName: Pchar; settingsString: Pchar;
  mode: dword): longint; cdecl; external liblouisutdml;
function lbu_charToDots(tableList: Pchar; inbuf: pbyte; outbuf: pbyte; length: longint; logFile: Pchar;
  mode: dword): longint; cdecl; external liblouisutdml;
function lbu_dotsToChar(tableList: Pchar; inbuf: pbyte; outbuf: pbyte; length: longint; logFile: Pchar;
  mode: dword): longint; cdecl; external liblouisutdml;
function lbu_checkTable(tableList: Pchar; logFile: Pchar; mode: dword): longint; cdecl; external liblouisutdml;
function lbu_setWriteablePath(path: Pchar): Pchar; cdecl; external liblouisutdml;
function lbu_getWriteablePath: Pchar; cdecl; external liblouisutdml;
procedure lbu_registerLogCallback(callback: Tlogcallback); cdecl; external liblouisutdml;
procedure lbu_setLogLevel(level: TlogLevels); cdecl; external liblouisutdml;
procedure lbu_logFile(fileName: Pchar); cdecl; external liblouisutdml;
procedure lbu_logEnd; cdecl; external liblouisutdml;
procedure logMessage(level: TlogLevels; format: Pchar; args: array of const); cdecl; external liblouisutdml;
procedure logMessage(level: TlogLevels; format: Pchar); cdecl; external liblouisutdml;
procedure lbu_free; cdecl; external liblouisutdml;

// === Konventiert am: 10-12-26 15:30:38 ===




implementation

end.
