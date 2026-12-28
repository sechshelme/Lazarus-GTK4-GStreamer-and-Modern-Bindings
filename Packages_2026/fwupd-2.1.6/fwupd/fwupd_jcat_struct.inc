{$IFDEF read_enum}
type
  PFwupdJcatBlobKind = ^TFwupdJcatBlobKind;
  TFwupdJcatBlobKind = longint;

const
  FWUPD_JCAT_BLOB_KIND_UNKNOWN = 0;
  FWUPD_JCAT_BLOB_KIND_SHA256 = 1;
  FWUPD_JCAT_BLOB_KIND_GPG = 2;
  FWUPD_JCAT_BLOB_KIND_PKCS7 = 3;
  FWUPD_JCAT_BLOB_KIND_SHA1 = 4;
  FWUPD_JCAT_BLOB_KIND_BT_MANIFEST = 5;
  FWUPD_JCAT_BLOB_KIND_BT_CHECKPOINT = 6;
  FWUPD_JCAT_BLOB_KIND_BT_INCLUSION_PROOF = 7;
  FWUPD_JCAT_BLOB_KIND_BT_VERIFIER = 8;
  FWUPD_JCAT_BLOB_KIND_ED25519 = 9;
  FWUPD_JCAT_BLOB_KIND_SHA512 = 10;
  FWUPD_JCAT_BLOB_KIND_BT_LOGINDEX = 11;
  FWUPD_JCAT_BLOB_KIND_LAST = 12;

type
  PFwupdJcatBlobMethod = ^TFwupdJcatBlobMethod;
  TFwupdJcatBlobMethod = longint;

const
  FWUPD_JCAT_BLOB_METHOD_UNKNOWN = 0;
  FWUPD_JCAT_BLOB_METHOD_CHECKSUM = 1;
  FWUPD_JCAT_BLOB_METHOD_SIGNATURE = 2;
  FWUPD_JCAT_BLOB_METHOD_LAST = 3;

type
  PFwupdJcatBlobFlags = ^TFwupdJcatBlobFlags;
  TFwupdJcatBlobFlags = longint;

const
  FWUPD_JCAT_BLOB_FLAG_NONE = 0;
  FWUPD_JCAT_BLOB_FLAG_IS_UTF8 = 1 shl 0;
{$ENDIF read_enum}

{$IFDEF read_interface}
function fwupd_jcat_blob_kind_to_string(val: TFwupdJcatBlobKind): Pgchar; cdecl; external libfwupd;
function fwupd_jcat_blob_kind_from_string(val: Pgchar): TFwupdJcatBlobKind; cdecl; external libfwupd;
function fwupd_jcat_blob_method_to_string(val: TFwupdJcatBlobMethod): Pgchar; cdecl; external libfwupd;
function fwupd_jcat_blob_flags_to_string(val: TFwupdJcatBlobFlags): Pgchar; cdecl; external libfwupd;
{$ENDIF read_interface}
