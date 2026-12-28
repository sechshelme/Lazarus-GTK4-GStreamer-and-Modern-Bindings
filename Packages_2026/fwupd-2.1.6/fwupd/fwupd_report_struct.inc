{$IFDEF read_enum}
type
  PFwupdReportFlags = ^TFwupdReportFlags;
  TFwupdReportFlags = Tguint64;

const
  FWUPD_REPORT_FLAG_NONE = Tguint64(0);
  FWUPD_REPORT_FLAG_FROM_OEM = Tguint64(1) shl 0;
  FWUPD_REPORT_FLAG_IS_UPGRADE = Tguint64(1) shl 1;
  FWUPD_REPORT_FLAG_UNKNOWN = High(Tguint64);
{$ENDIF read_enum}
