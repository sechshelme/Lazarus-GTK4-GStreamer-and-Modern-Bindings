{$IFDEF read_enum}
type
  PFwupdPluginFlags = ^TFwupdPluginFlags;
  TFwupdPluginFlags = Tguint64;

const
  FWUPD_PLUGIN_FLAG_NONE = Tguint64(0);
  FWUPD_PLUGIN_FLAG_DISABLED = Tguint64(1) shl 0;
  FWUPD_PLUGIN_FLAG_USER_WARNING = Tguint64(1) shl 1;
  FWUPD_PLUGIN_FLAG_CLEAR_UPDATABLE = Tguint64(1) shl 2;
  FWUPD_PLUGIN_FLAG_NO_HARDWARE = Tguint64(1) shl 3;
  FWUPD_PLUGIN_FLAG_CAPSULES_UNSUPPORTED = Tguint64(1) shl 4;
  FWUPD_PLUGIN_FLAG_UNLOCK_REQUIRED = Tguint64(1) shl 5;
  FWUPD_PLUGIN_FLAG_EFIVAR_NOT_MOUNTED = Tguint64(1) shl 6;
  FWUPD_PLUGIN_FLAG_ESP_NOT_FOUND = Tguint64(1) shl 7;
  FWUPD_PLUGIN_FLAG_LEGACY_BIOS = Tguint64(1) shl 8;
  FWUPD_PLUGIN_FLAG_FAILED_OPEN = Tguint64(1) shl 9;
  FWUPD_PLUGIN_FLAG_REQUIRE_HWID = Tguint64(1) shl 10;
  FWUPD_PLUGIN_FLAG_KERNEL_TOO_OLD = Tguint64(1) shl 11;
  FWUPD_PLUGIN_FLAG_AUTH_REQUIRED = Tguint64(1) shl 12;
  FWUPD_PLUGIN_FLAG_SECURE_CONFIG = Tguint64(1) shl 13;
  FWUPD_PLUGIN_FLAG_MODULAR = Tguint64(1) shl 14;
  FWUPD_PLUGIN_FLAG_MEASURE_SYSTEM_INTEGRITY = Tguint64(1) shl 15;
  FWUPD_PLUGIN_FLAG_ESP_NOT_VALID = Tguint64(1) shl 16;
  FWUPD_PLUGIN_FLAG_READY = Tguint64(1) shl 17;
  FWUPD_PLUGIN_FLAG_TEST_ONLY = Tguint64(1) shl 18;
  FWUPD_PLUGIN_FLAG_MUTABLE_ENUMERATION = Tguint64(1) shl 19;
  FWUPD_PLUGIN_FLAG_UNKNOWN = High(Tguint64);
{$ENDIF read_enum}

{$IFDEF read_interface}
function fwupd_plugin_flag_to_string(val: TFwupdPluginFlags): Pgchar; cdecl; external libfwupd;
function fwupd_plugin_flag_from_string(val: Pgchar): TFwupdPluginFlags; cdecl; external libfwupd;
{$ENDIF read_interface}
