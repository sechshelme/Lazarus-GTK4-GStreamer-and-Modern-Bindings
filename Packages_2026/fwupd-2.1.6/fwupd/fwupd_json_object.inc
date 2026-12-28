{$IFDEF read_function}
function fwupd_json_object_new: PFwupdJsonObject; cdecl; external libfwupd;
function fwupd_json_object_ref(self: PFwupdJsonObject): PFwupdJsonObject; cdecl; external libfwupd;
function fwupd_json_object_unref(self: PFwupdJsonObject): PFwupdJsonObject; cdecl; external libfwupd;
procedure fwupd_json_object_clear(self: PFwupdJsonObject); cdecl; external libfwupd;
function fwupd_json_object_get_size(self: PFwupdJsonObject): Tguint; cdecl; external libfwupd;
function fwupd_json_object_get_key_for_index(self: PFwupdJsonObject; idx: Tguint; error: PPGError): PGRefString; cdecl; external libfwupd;
function fwupd_json_object_get_keys(self: PFwupdJsonObject): PGPtrArray; cdecl; external libfwupd;
function fwupd_json_object_get_node_for_index(self: PFwupdJsonObject; idx: Tguint; error: PPGError): PFwupdJsonNode; cdecl; external libfwupd;
function fwupd_json_object_get_nodes(self: PFwupdJsonObject): PGPtrArray; cdecl; external libfwupd;
function fwupd_json_object_get_string(self: PFwupdJsonObject; key: Pgchar; error: PPGError): PGRefString; cdecl; external libfwupd;
function fwupd_json_object_get_string_with_default(self: PFwupdJsonObject; key: Pgchar; value_default: Pgchar; error: PPGError): Pgchar; cdecl; external libfwupd;
function fwupd_json_object_get_integer(self: PFwupdJsonObject; key: Pgchar; value: Pgint64; error: PPGError): Tgboolean; cdecl; external libfwupd;
function fwupd_json_object_get_integer_with_default(self: PFwupdJsonObject; key: Pgchar; value: Pgint64; value_default: Tgint64; error: PPGError): Tgboolean; cdecl; external libfwupd;
function fwupd_json_object_get_boolean(self: PFwupdJsonObject; key: Pgchar; value: Pgboolean; error: PPGError): Tgboolean; cdecl; external libfwupd;
function fwupd_json_object_get_boolean_with_default(self: PFwupdJsonObject; key: Pgchar; value: Pgboolean; value_default: Tgboolean; error: PPGError): Tgboolean; cdecl; external libfwupd;
function fwupd_json_object_has_node(self: PFwupdJsonObject; key: Pgchar): Tgboolean; cdecl; external libfwupd;
function fwupd_json_object_get_node(self: PFwupdJsonObject; key: Pgchar; error: PPGError): PFwupdJsonNode; cdecl; external libfwupd;
function fwupd_json_object_get_object(self: PFwupdJsonObject; key: Pgchar; error: PPGError): PFwupdJsonObject; cdecl; external libfwupd;
function fwupd_json_object_get_array(self: PFwupdJsonObject; key: Pgchar; error: PPGError): PFwupdJsonArray; cdecl; external libfwupd;
procedure fwupd_json_object_add_node(self: PFwupdJsonObject; key: Pgchar; json_node: PFwupdJsonNode); cdecl; external libfwupd;
procedure fwupd_json_object_add_raw(self: PFwupdJsonObject; key: Pgchar; value: Pgchar); cdecl; external libfwupd;
procedure fwupd_json_object_add_string(self: PFwupdJsonObject; key: Pgchar; value: Pgchar); cdecl; external libfwupd;
procedure fwupd_json_object_add_bytes(self: PFwupdJsonObject; key: Pgchar; value: PGBytes); cdecl; external libfwupd;
procedure fwupd_json_object_add_array_strv(self: PFwupdJsonObject; key: Pgchar; value: PPgchar); cdecl; external libfwupd;
procedure fwupd_json_object_add_integer(self: PFwupdJsonObject; key: Pgchar; value: Tgint64); cdecl; external libfwupd;
procedure fwupd_json_object_add_boolean(self: PFwupdJsonObject; key: Pgchar; value: Tgboolean); cdecl; external libfwupd;
procedure fwupd_json_object_add_object(self: PFwupdJsonObject; key: Pgchar; json_obj: PFwupdJsonObject); cdecl; external libfwupd;
procedure fwupd_json_object_add_object_map(self: PFwupdJsonObject; key: Pgchar; value: PGHashTable); cdecl; external libfwupd;
procedure fwupd_json_object_add_array(self: PFwupdJsonObject; key: Pgchar; json_arr: PFwupdJsonArray); cdecl; external libfwupd;

function fwupd_json_object_to_string(self: PFwupdJsonObject; flags: TFwupdJsonExportFlags): PGString; cdecl; external libfwupd;
function fwupd_json_object_to_bytes(self: PFwupdJsonObject; flags: TFwupdJsonExportFlags): PGBytes; cdecl; external libfwupd;
{$ENDIF read_function}
