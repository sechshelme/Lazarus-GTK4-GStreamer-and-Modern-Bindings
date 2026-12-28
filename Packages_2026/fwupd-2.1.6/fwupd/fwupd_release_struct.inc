
  {$IFDEF read_enum}
type
  PFwupdReleaseFlags = ^TFwupdReleaseFlags;
  TFwupdReleaseFlags = Tguint64;

const
  FWUPD_RELEASE_FLAG_NONE = Tguint64(0);
  FWUPD_RELEASE_FLAG_TRUSTED_PAYLOAD = Tguint64(1) shl 0;
  FWUPD_RELEASE_FLAG_TRUSTED_METADATA = Tguint64(1) shl 1;
  FWUPD_RELEASE_FLAG_IS_UPGRADE = Tguint64(1) shl 2;
  FWUPD_RELEASE_FLAG_IS_DOWNGRADE = Tguint64(1) shl 3;
  FWUPD_RELEASE_FLAG_BLOCKED_VERSION = Tguint64(1) shl 4;
  FWUPD_RELEASE_FLAG_BLOCKED_APPROVAL = Tguint64(1) shl 5;
  FWUPD_RELEASE_FLAG_IS_ALTERNATE_BRANCH = Tguint64(1) shl 6;
  FWUPD_RELEASE_FLAG_IS_COMMUNITY = Tguint64(1) shl 7;
  FWUPD_RELEASE_FLAG_TRUSTED_REPORT = Tguint64(1) shl 8;
  FWUPD_RELEASE_FLAG_UNKNOWN = High(Tguint64);

type
  PFwupdReleaseUrgency = ^TFwupdReleaseUrgency;
  TFwupdReleaseUrgency = longint;

const
  FWUPD_RELEASE_URGENCY_UNKNOWN = 0;
  FWUPD_RELEASE_URGENCY_LOW = 1;
  FWUPD_RELEASE_URGENCY_MEDIUM = 2;
  FWUPD_RELEASE_URGENCY_HIGH = 3;
  FWUPD_RELEASE_URGENCY_CRITICAL = 4;
  FWUPD_RELEASE_URGENCY_LAST = 5;
  {$ENDIF read_enum}

{$IFDEF read_function}
function fwupd_release_flag_to_string(val: TFwupdReleaseFlags): Pgchar; cdecl; external libfwupd;
function fwupd_release_flag_from_string(val: Pgchar): TFwupdReleaseFlags; cdecl; external libfwupd;
function fwupd_release_urgency_to_string(val: TFwupdReleaseUrgency): Pgchar; cdecl; external libfwupd;
function fwupd_release_urgency_from_string(val: Pgchar): TFwupdReleaseUrgency; cdecl; external libfwupd;
{$ENDIF read_function}
