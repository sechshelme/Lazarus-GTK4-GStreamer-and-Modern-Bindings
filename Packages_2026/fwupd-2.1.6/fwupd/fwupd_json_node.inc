{$IFDEF read_function}
function fwupd_json_node_get_kind(self: PFwupdJsonNode): TFwupdJsonNodeKind; cdecl; external libfwupd;
function fwupd_json_node_ref(self: PFwupdJsonNode): PFwupdJsonNode; cdecl; external libfwupd;
function fwupd_json_node_unref(self: PFwupdJsonNode): PFwupdJsonNode; cdecl; external libfwupd;

function fwupd_json_node_new_raw(value: Pgchar): PFwupdJsonNode; cdecl; external libfwupd;
function fwupd_json_node_new_string(value: Pgchar): PFwupdJsonNode; cdecl; external libfwupd;
function fwupd_json_node_new_object(json_obj: PFwupdJsonObject): PFwupdJsonNode; cdecl; external libfwupd;
function fwupd_json_node_new_array(json_arr: PFwupdJsonArray): PFwupdJsonNode; cdecl; external libfwupd;

function fwupd_json_node_get_object(self: PFwupdJsonNode; error: PPGError): PFwupdJsonObject; cdecl; external libfwupd;
function fwupd_json_node_get_array(self: PFwupdJsonNode; error: PPGError): PFwupdJsonArray; cdecl; external libfwupd;
function fwupd_json_node_get_raw(self: PFwupdJsonNode; error: PPGError): PGRefString; cdecl; external libfwupd;
function fwupd_json_node_get_string(self: PFwupdJsonNode; error: PPGError): PGRefString; cdecl; external libfwupd;

function fwupd_json_node_to_string(self: PFwupdJsonNode; flags: TFwupdJsonExportFlags): PGString; cdecl; external libfwupd;
{$ENDIF read_function}
