

  {$IFDEF read_enum}
type
  PFwupdBiosSettingKind = ^TFwupdBiosSettingKind;
  TFwupdBiosSettingKind = longint;

const
  FWUPD_BIOS_SETTING_KIND_UNKNOWN = 0;
  FWUPD_BIOS_SETTING_KIND_ENUMERATION = 1;
  FWUPD_BIOS_SETTING_KIND_INTEGER = 2;
  FWUPD_BIOS_SETTING_KIND_STRING = 3;
  FWUPD_BIOS_SETTING_KIND_LAST = 4;
  {$ENDIF read_enum}
