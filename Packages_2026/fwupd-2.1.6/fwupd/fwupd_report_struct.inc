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

{$IFDEF read_function}
function fwupd_report_flag_to_string(val: TFwupdReportFlags): Pgchar; cdecl; external libfwupd;
function fwupd_report_flag_from_string(val: Pgchar): TFwupdReportFlags; cdecl; external libfwupd;
{$ENDIF read_function}
