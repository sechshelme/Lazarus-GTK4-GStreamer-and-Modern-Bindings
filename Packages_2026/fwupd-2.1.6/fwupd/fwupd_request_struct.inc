{$IFDEF read_enum}
type
  PFwupdRequestKind = ^TFwupdRequestKind;
  TFwupdRequestKind = longint;

const
  FWUPD_REQUEST_KIND_UNKNOWN = 0;
  FWUPD_REQUEST_KIND_POST = 1;
  FWUPD_REQUEST_KIND_IMMEDIATE = 2;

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
