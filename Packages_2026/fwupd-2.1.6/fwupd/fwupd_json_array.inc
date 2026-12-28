{$IFDEF read_function}
function fwupd_json_array_new: PFwupdJsonArray; cdecl; external libfwupd;
function fwupd_json_array_ref(self: PFwupdJsonArray): PFwupdJsonArray; cdecl; external libfwupd;
function fwupd_json_array_unref(self: PFwupdJsonArray): PFwupdJsonArray; cdecl; external libfwupd;

function fwupd_json_array_get_size(self: PFwupdJsonArray): Tguint; cdecl; external libfwupd;
function fwupd_json_array_get_node(self: PFwupdJsonArray; idx: Tguint; error: PPGError): PFwupdJsonNode; cdecl; external libfwupd;
function fwupd_json_array_get_string(self: PFwupdJsonArray; idx: Tguint; error: PPGError): PGRefString; cdecl; external libfwupd;
function fwupd_json_array_get_raw(self: PFwupdJsonArray; idx: Tguint; error: PPGError): PGRefString; cdecl; external libfwupd;
function fwupd_json_array_get_object(self: PFwupdJsonArray; idx: Tguint; error: PPGError): PFwupdJsonObject; cdecl; external libfwupd;
function fwupd_json_array_get_array(self: PFwupdJsonArray; idx: Tguint; error: PPGError): PFwupdJsonArray; cdecl; external libfwupd;
procedure fwupd_json_array_add_node(self: PFwupdJsonArray; json_node: PFwupdJsonNode); cdecl; external libfwupd;
procedure fwupd_json_array_add_string(self: PFwupdJsonArray; value: Pgchar); cdecl; external libfwupd;
procedure fwupd_json_array_add_raw(self: PFwupdJsonArray; value: Pgchar); cdecl; external libfwupd;
procedure fwupd_json_array_add_object(self: PFwupdJsonArray; json_obj: PFwupdJsonObject); cdecl; external libfwupd;
procedure fwupd_json_array_add_array(self: PFwupdJsonArray; json_arr: PFwupdJsonArray); cdecl; external libfwupd;
procedure fwupd_json_array_add_bytes(self: PFwupdJsonArray; value: PGBytes); cdecl; external libfwupd;
function fwupd_json_array_to_string(self: PFwupdJsonArray; flags: TFwupdJsonExportFlags): PGString; cdecl; external libfwupd;
{$ENDIF read_function}
