{$IFDEF read_enum}
type
  PFwupdStatus = ^TFwupdStatus;
  TFwupdStatus = longint;

const
  FWUPD_STATUS_UNKNOWN = 0;
  FWUPD_STATUS_IDLE = 1;
  FWUPD_STATUS_LOADING = 2;
  FWUPD_STATUS_DECOMPRESSING = 3;
  FWUPD_STATUS_DEVICE_RESTART = 4;
  FWUPD_STATUS_DEVICE_WRITE = 5;
  FWUPD_STATUS_DEVICE_VERIFY = 6;
  FWUPD_STATUS_SCHEDULING = 7;
  FWUPD_STATUS_DOWNLOADING = 8;
  FWUPD_STATUS_DEVICE_READ = 9;
  FWUPD_STATUS_DEVICE_ERASE = 10;
  FWUPD_STATUS_WAITING_FOR_AUTH = 11;
  FWUPD_STATUS_DEVICE_BUSY = 12;
  FWUPD_STATUS_SHUTDOWN = 13;
  FWUPD_STATUS_WAITING_FOR_USER = 14;
  FWUPD_STATUS_LAST = 15;

type
  PFwupdFeatureFlags = ^TFwupdFeatureFlags;
  TFwupdFeatureFlags = Tguint64;

const
  FWUPD_FEATURE_FLAG_NONE = Tguint64(0);
  FWUPD_FEATURE_FLAG_CAN_REPORT = Tguint64(1) shl 0;
  FWUPD_FEATURE_FLAG_DETACH_ACTION = Tguint64(1) shl 1;
  FWUPD_FEATURE_FLAG_UPDATE_ACTION = Tguint64(1) shl 2;
  FWUPD_FEATURE_FLAG_SWITCH_BRANCH = Tguint64(1) shl 3;
  FWUPD_FEATURE_FLAG_REQUESTS = Tguint64(1) shl 4;
  FWUPD_FEATURE_FLAG_FDE_WARNING = Tguint64(1) shl 5;
  FWUPD_FEATURE_FLAG_COMMUNITY_TEXT = Tguint64(1) shl 6;
  FWUPD_FEATURE_FLAG_SHOW_PROBLEMS = Tguint64(1) shl 7;
  FWUPD_FEATURE_FLAG_ALLOW_AUTHENTICATION = Tguint64(1) shl 8;
  FWUPD_FEATURE_FLAG_REQUESTS_NON_GENERIC = Tguint64(1) shl 9;
  FWUPD_FEATURE_FLAG_UNKNOWN = High(Tguint64);

type
  PFwupdInstallFlags = ^TFwupdInstallFlags;
  TFwupdInstallFlags = Tguint64;

const
  FWUPD_INSTALL_FLAG_NONE = Tguint64(0);
  FWUPD_INSTALL_FLAG_ALLOW_REINSTALL = Tguint64(1) shl 1;
  FWUPD_INSTALL_FLAG_ALLOW_OLDER = Tguint64(1) shl 2;
  FWUPD_INSTALL_FLAG_FORCE = Tguint64(1) shl 3;
  FWUPD_INSTALL_FLAG_NO_HISTORY = Tguint64(1) shl 4;
  FWUPD_INSTALL_FLAG_ALLOW_BRANCH_SWITCH = Tguint64(1) shl 5;
  FWUPD_INSTALL_FLAG_IGNORE_CHECKSUM = Tguint64(1) shl 6;
  FWUPD_INSTALL_FLAG_IGNORE_VID_PID = Tguint64(1) shl 7;
  FWUPD_INSTALL_FLAG_NO_SEARCH = Tguint64(1) shl 8;
  FWUPD_INSTALL_FLAG_IGNORE_REQUIREMENTS = Tguint64(1) shl 9;
  FWUPD_INSTALL_FLAG_ONLY_EMULATED = Tguint64(1) shl 10;
  FWUPD_INSTALL_FLAG_UNKNOWN = High(Tguint64);

type
  PFwupdSelfSignFlags = ^TFwupdSelfSignFlags;
  TFwupdSelfSignFlags = Tguint64;

const
  FWUPD_SELF_SIGN_FLAG_NONE = Tguint64(0);
  FWUPD_SELF_SIGN_FLAG_ADD_TIMESTAMP = Tguint64(1) shl 0;
  FWUPD_SELF_SIGN_FLAG_ADD_CERT = Tguint64(1) shl 1;
  FWUPD_SELF_SIGN_FLAG_UNKNOWN = High(Tguint64);

type
  PFwupdUpdateState = ^TFwupdUpdateState;
  TFwupdUpdateState = longint;

const
  FWUPD_UPDATE_STATE_UNKNOWN = 0;
  FWUPD_UPDATE_STATE_PENDING = 1;
  FWUPD_UPDATE_STATE_SUCCESS = 2;
  FWUPD_UPDATE_STATE_FAILED = 3;
  FWUPD_UPDATE_STATE_NEEDS_REBOOT = 4;
  FWUPD_UPDATE_STATE_FAILED_TRANSIENT = 5;
  FWUPD_UPDATE_STATE_LAST = 6;

type
  PFwupdVersionFormat = ^TFwupdVersionFormat;
  TFwupdVersionFormat = longint;

const
  FWUPD_VERSION_FORMAT_UNKNOWN = 0;
  FWUPD_VERSION_FORMAT_PLAIN = 1;
  FWUPD_VERSION_FORMAT_NUMBER = 2;
  FWUPD_VERSION_FORMAT_PAIR = 3;
  FWUPD_VERSION_FORMAT_TRIPLET = 4;
  FWUPD_VERSION_FORMAT_QUAD = 5;
  FWUPD_VERSION_FORMAT_BCD = 6;
  FWUPD_VERSION_FORMAT_INTEL_ME = 7;
  FWUPD_VERSION_FORMAT_INTEL_ME2 = 8;
  FWUPD_VERSION_FORMAT_SURFACE_LEGACY = 9;
  FWUPD_VERSION_FORMAT_SURFACE = 10;
  FWUPD_VERSION_FORMAT_DELL_BIOS = 11;
  FWUPD_VERSION_FORMAT_HEX = 12;
  FWUPD_VERSION_FORMAT_DELL_BIOS_MSB = 13;
  FWUPD_VERSION_FORMAT_INTEL_CSME19 = 14;
  FWUPD_VERSION_FORMAT_COMPAL_BIOS = 15;
  FWUPD_VERSION_FORMAT_LAST = 16;
{$ENDIF read_enum}

{$IFDEF read_function}
function fwupd_status_to_string(val: TFwupdStatus): Pgchar; cdecl; external libfwupd;
function fwupd_status_from_string(val: Pgchar): TFwupdStatus; cdecl; external libfwupd;
function fwupd_feature_flag_to_string(val: TFwupdFeatureFlags): Pgchar; cdecl; external libfwupd;
function fwupd_feature_flag_from_string(val: Pgchar): TFwupdFeatureFlags; cdecl; external libfwupd;
function fwupd_install_flags_to_string(val: TFwupdInstallFlags): Pgchar; cdecl; external libfwupd;
function fwupd_install_flags_from_string(val: Pgchar): TFwupdInstallFlags; cdecl; external libfwupd;
function fwupd_update_state_to_string(val: TFwupdUpdateState): Pgchar; cdecl; external libfwupd;
function fwupd_update_state_from_string(val: Pgchar): TFwupdUpdateState; cdecl; external libfwupd;
function fwupd_version_format_to_string(val: TFwupdVersionFormat): Pgchar; cdecl; external libfwupd;
function fwupd_version_format_from_string(val: Pgchar): TFwupdVersionFormat; cdecl; external libfwupd;
{$ENDIF read_function}
