{$IFDEF read_enum}
type
  PFwupdJsonNodeKind = ^TFwupdJsonNodeKind;
  TFwupdJsonNodeKind = longint;

const
  FWUPD_JSON_NODE_KIND_NULL = 0;
  FWUPD_JSON_NODE_KIND_RAW = 1;
  FWUPD_JSON_NODE_KIND_STRING = 2;
  FWUPD_JSON_NODE_KIND_ARRAY = 3;
  FWUPD_JSON_NODE_KIND_OBJECT = 4;
  FWUPD_JSON_NODE_KIND_LAST = 5;

type
  PFwupdJsonExportFlags = ^TFwupdJsonExportFlags;
  TFwupdJsonExportFlags = longint;

const
  FWUPD_JSON_EXPORT_FLAG_NONE = 0;
  FWUPD_JSON_EXPORT_FLAG_INDENT = 1 shl 0;
  FWUPD_JSON_EXPORT_FLAG_TRAILING_NEWLINE = 1 shl 1;

type
  PFwupdJsonLoadFlags = ^TFwupdJsonLoadFlags;
  TFwupdJsonLoadFlags = longint;

const
  FWUPD_JSON_LOAD_FLAG_NONE = 0;
  FWUPD_JSON_LOAD_FLAG_TRUSTED = 1 shl 0;
  FWUPD_JSON_LOAD_FLAG_STATIC_KEYS = 1 shl 1;
{$ENDIF read_enum}

{$IFDEF read_interface}
function fwupd_json_node_kind_to_string(val: TFwupdJsonNodeKind): Pgchar; cdecl; external libfwupd;
{$ENDIF read_interface}
