

{$IFDEF read_enum}
type
  PFwupdClientDownloadFlags = ^TFwupdClientDownloadFlags;
  TFwupdClientDownloadFlags = longint;

const
  FWUPD_CLIENT_DOWNLOAD_FLAG_NONE = 0;
  FWUPD_CLIENT_DOWNLOAD_FLAG_ONLY_P2P = 1 shl 0;

type
  PFwupdClientUploadFlags = ^TFwupdClientUploadFlags;
  TFwupdClientUploadFlags = longint;

const
  FWUPD_CLIENT_UPLOAD_FLAG_NONE = 0;
  FWUPD_CLIENT_UPLOAD_FLAG_ALWAYS_MULTIPART = 1 shl 0;
  {$ENDIF read_enum}
