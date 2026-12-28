{$IFDEF read_struct}
type
  TFwupdJsonParser = record
    parent_instance: TGObject;
  end;
  PFwupdJsonParser = ^TFwupdJsonParser;

  TFwupdJsonParserClass = record
    parent_class: TGObjectClass;
  end;
  PFwupdJsonParserClass = ^TFwupdJsonParserClass;
{$ENDIF read_struct}

{$IFDEF read_function}
function fwupd_json_parser_get_type: TGType; cdecl; external libfwupd;
function fwupd_json_parser_new: PFwupdJsonParser; cdecl; external libfwupd;

procedure fwupd_json_parser_set_max_depth(self: PFwupdJsonParser; max_depth: Tguint); cdecl; external libfwupd;
procedure fwupd_json_parser_set_max_items(self: PFwupdJsonParser; max_items: Tguint); cdecl; external libfwupd;
procedure fwupd_json_parser_set_max_quoted(self: PFwupdJsonParser; max_quoted: Tguint); cdecl; external libfwupd;

function fwupd_json_parser_load_from_stream(self: PFwupdJsonParser; stream: PGInputStream; flags: TFwupdJsonLoadFlags; error: PPGError): PFwupdJsonNode; cdecl; external libfwupd;
function fwupd_json_parser_load_from_bytes(self: PFwupdJsonParser; blob: PGBytes; flags: TFwupdJsonLoadFlags; error: PPGError): PFwupdJsonNode; cdecl; external libfwupd;
function fwupd_json_parser_load_from_data(self: PFwupdJsonParser; text: Pgchar; flags: TFwupdJsonLoadFlags; error: PPGError): PFwupdJsonNode; cdecl; external libfwupd;

function FWUPD_TYPE_JSON_PARSER: TGType;
function FWUPD_JSON_PARSER(obj: Pointer): PFwupdJsonParser;
function FWUPD_IS_JSON_PARSER(obj: Pointer): Tgboolean;
{$ENDIF read_function}

{$IFDEF read_implementation}
function FWUPD_TYPE_JSON_PARSER: TGType;
begin
  Result := fwupd_json_parser_get_type;
end;

function FWUPD_JSON_PARSER(obj: Pointer): PFwupdJsonParser;
begin
  Result := PFwupdJsonParser(g_type_check_instance_cast(obj, FWUPD_TYPE_JSON_PARSER));
end;

function FWUPD_IS_JSON_PARSER(obj: Pointer): Tgboolean;
begin
  Result := g_type_check_instance_is_a(obj, FWUPD_TYPE_JSON_PARSER);
end;
{$ENDIF read_implementation}
