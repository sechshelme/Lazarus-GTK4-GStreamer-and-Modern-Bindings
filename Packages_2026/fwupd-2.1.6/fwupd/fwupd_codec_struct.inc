{$IFDEF read_enum}
type
  PFwupdCodecFlags = ^TFwupdCodecFlags;
  TFwupdCodecFlags = longint;

const
  FWUPD_CODEC_FLAG_NONE = 0;
  FWUPD_CODEC_FLAG_TRUSTED = 1 shl 0;
  FWUPD_CODEC_FLAG_COMPRESSED = 1 shl 1;
  FWUPD_CODEC_FLAG_NO_TIMESTAMP = 1 shl 2;
{$ENDIF read_enum}
