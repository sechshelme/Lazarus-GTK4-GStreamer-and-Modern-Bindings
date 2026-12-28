

{$IFDEF read_enum}
type
  PFwupdRemoteKind = ^TFwupdRemoteKind;
  TFwupdRemoteKind = longint;

const
  FWUPD_REMOTE_KIND_UNKNOWN = 0;
  FWUPD_REMOTE_KIND_DOWNLOAD = 1;
  FWUPD_REMOTE_KIND_LOCAL = 2;
  FWUPD_REMOTE_KIND_DIRECTORY = 3;
  FWUPD_REMOTE_KIND_LAST = 4;

type
  PFwupdRemoteFlags = ^TFwupdRemoteFlags;
  TFwupdRemoteFlags = longint;

const
  FWUPD_REMOTE_FLAG_NONE = 0;
  FWUPD_REMOTE_FLAG_ENABLED = 1 shl 0;
  FWUPD_REMOTE_FLAG_APPROVAL_REQUIRED = 1 shl 1;
  FWUPD_REMOTE_FLAG_AUTOMATIC_REPORTS = 1 shl 2;
  FWUPD_REMOTE_FLAG_AUTOMATIC_SECURITY_REPORTS = 1 shl 3;
  FWUPD_REMOTE_FLAG_ALLOW_P2P_METADATA = 1 shl 4;
  FWUPD_REMOTE_FLAG_ALLOW_P2P_FIRMWARE = 1 shl 5;
  FWUPD_REMOTE_FLAG_NO_PHASED_UPDATES = 1 shl 6;
  FWUPD_REMOTE_FLAG_REQUIRES_AUTH = 1 shl 7;
{$ENDIF read_enum}

{$IFDEF read_function}
function fwupd_remote_kind_to_string(val: TFwupdRemoteKind): Pgchar; cdecl; external libfwupd;
function fwupd_remote_kind_from_string(val: Pgchar): TFwupdRemoteKind; cdecl; external libfwupd;
function fwupd_remote_flag_to_string(val: TFwupdRemoteFlags): Pgchar; cdecl; external libfwupd;
function fwupd_remote_flag_from_string(val: Pgchar): TFwupdRemoteFlags; cdecl; external libfwupd;
{$ENDIF read_function}

