  {$IFDEF read_interface}


type
  PVSIErrorNum = ^TVSIErrorNum;
  TVSIErrorNum = longint;

const
  VSIE_None = 0;
  VSIE_FileError = 1;
  VSIE_HttpError = 2;

  VSIE_ObjectStorageGenericError = 5;
  VSIE_AccessDenied = 6;
  VSIE_BucketNotFound = 7;
  VSIE_ObjectNotFound = 8;
  VSIE_InvalidCredentials = 9;
  VSIE_SignatureDoesNotMatch = 10;

  VSIE_AWSError = VSIE_ObjectStorageGenericError;
  VSIE_AWSAccessDenied = VSIE_AccessDenied;
  VSIE_AWSBucketNotFound = VSIE_BucketNotFound;
  VSIE_AWSObjectNotFound = VSIE_ObjectNotFound;
  VSIE_AWSInvalidCredentials = VSIE_InvalidCredentials;
  VSIE_AWSSignatureDoesNotMatch = VSIE_SignatureDoesNotMatch;

procedure VSIError(err_no: TVSIErrorNum; fmt: pchar); cdecl; varargs; external libgdal;
procedure VSIErrorReset; cdecl; external libgdal;
function VSIGetLastErrorNo: TVSIErrorNum; cdecl; external libgdal;
function VSIGetLastErrorMsg: pchar; cdecl; external libgdal;
function VSIErrorNumToString(eErr: longint): pchar; cdecl; external libgdal;
function VSIToCPLError(eErrClass: TCPLErr; eDefaultErrorNo: TCPLErrorNum): longint; cdecl; external libgdal;
procedure VSIToCPLErrorWithMsg(eErrClass: TCPLErr; eDefaultErrorNo: TCPLErrorNum; pszMsg: pchar); cdecl; external libgdal;

// === Konventiert am: 2-10-26 16:32:48 ===


{$ENDIF read_interface}


{$IFDEF read_implementation}



{$ENDIF read_implementation}
