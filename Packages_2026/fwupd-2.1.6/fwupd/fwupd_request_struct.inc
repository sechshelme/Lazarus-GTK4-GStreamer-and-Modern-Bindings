{$IFDEF read_enum}
type
  PFwupdRequestKind = ^TFwupdRequestKind;
  TFwupdRequestKind = longint;

const
  FWUPD_REQUEST_KIND_UNKNOWN = 0;
  FWUPD_REQUEST_KIND_POST = 1;
  FWUPD_REQUEST_KIND_IMMEDIATE = 2;
  FWUPD_REQUEST_KIND_LAST = 3;

type
  PFwupdRequestFlags = ^TFwupdRequestFlags;
  TFwupdRequestFlags = Tguint64;

const
  FWUPD_REQUEST_FLAG_NONE = Tguint64(0);
  FWUPD_REQUEST_FLAG_ALLOW_GENERIC_MESSAGE = Tguint64(1) shl 0;
  FWUPD_REQUEST_FLAG_ALLOW_GENERIC_IMAGE = Tguint64(1) shl 1;
  FWUPD_REQUEST_FLAG_NON_GENERIC_MESSAGE = Tguint64(1) shl 2;
  FWUPD_REQUEST_FLAG_NON_GENERIC_IMAGE = Tguint64(1) shl 3;
  FWUPD_REQUEST_FLAG_UNKNOWN = High(Tguint64);
{$ENDIF read_enum}

{$IFDEF read_function}
function fwupd_request_kind_to_string(val: TFwupdRequestKind): Pgchar; cdecl; external libfwupd;
function fwupd_request_kind_from_string(val: Pgchar): TFwupdRequestKind; cdecl; external libfwupd;
function fwupd_request_flag_to_string(val: TFwupdRequestFlags): Pgchar; cdecl; external libfwupd;
function fwupd_request_flag_from_string(val: Pgchar): TFwupdRequestFlags; cdecl; external libfwupd;
{$ENDIF read_function}
