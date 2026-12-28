

{$IFDEF read_struct}
type
  TFwupdCodec = record
  end;
  PFwupdCodec = ^TFwupdCodec;

  TFwupdCodecInterface = record
    g_iface: TGTypeInterface;
    add_string: procedure(self: PFwupdCodec; idt: Tguint; str: PGString); cdecl;
    to_string: function(self: PFwupdCodec): Pgchar; cdecl;
    add_json: procedure(self: PFwupdCodec; json_obj: PFwupdJsonObject; flags: TFwupdCodecFlags); cdecl;
    from_json: function(self: PFwupdCodec; json_obj: PFwupdJsonObject; error: PPGError): Tgboolean; cdecl;
    add_variant: procedure(self: PFwupdCodec; builder: PGVariantBuilder; flags: TFwupdCodecFlags); cdecl;
    to_variant: function(self: PFwupdCodec; flags: TFwupdCodecFlags): PGVariant; cdecl;
    from_variant: function(self: PFwupdCodec; value: PGVariant; error: PPGError): Tgboolean; cdecl;
    from_variant_iter: procedure(self: PFwupdCodec; iter: PGVariantIter); cdecl;
    _fwupd_reserved1: procedure; cdecl;
    _fwupd_reserved2: procedure; cdecl;
    _fwupd_reserved3: procedure; cdecl;
    _fwupd_reserved4: procedure; cdecl;
    _fwupd_reserved5: procedure; cdecl;
    _fwupd_reserved6: procedure; cdecl;
    _fwupd_reserved7: procedure; cdecl;
  end;
  PFwupdCodecInterface = ^TFwupdCodecInterface;
{$ENDIF read_struct}

{$IFDEF read_function}
function fwupd_codec_get_type: TGType; cdecl; external libfwupd;
function fwupd_codec_to_string(self: PFwupdCodec): Pgchar; cdecl; external libfwupd;
procedure fwupd_codec_add_string(self: PFwupdCodec; idt: Tguint; str: PGString); cdecl; external libfwupd;
function fwupd_codec_from_json(self: PFwupdCodec; json_obj: PFwupdJsonObject; error: PPGError): Tgboolean; cdecl; external libfwupd;
function fwupd_codec_from_json_string(self: PFwupdCodec; json: Pgchar; error: PPGError): Tgboolean; cdecl; external libfwupd;
procedure fwupd_codec_to_json(self: PFwupdCodec; json_obj: PFwupdJsonObject; flags: TFwupdCodecFlags); cdecl; external libfwupd;
function fwupd_codec_to_json_string(self: PFwupdCodec; flags: TFwupdCodecFlags; error: PPGError): Pgchar; cdecl; external libfwupd;
procedure fwupd_codec_array_to_json(array_: PGPtrArray; member_name: Pgchar; json_obj: PFwupdJsonObject; flags: TFwupdCodecFlags); cdecl; external libfwupd;
function fwupd_codec_to_variant(self: PFwupdCodec; flags: TFwupdCodecFlags): PGVariant; cdecl; external libfwupd;
function fwupd_codec_from_variant(self: PFwupdCodec; value: PGVariant; error: PPGError): Tgboolean; cdecl; external libfwupd;
function fwupd_codec_array_to_variant(array_: PGPtrArray; flags: TFwupdCodecFlags): PGVariant; cdecl; external libfwupd;
function fwupd_codec_array_from_variant(value: PGVariant; gtype: TGType; error: PPGError): PGPtrArray; cdecl; external libfwupd;
procedure fwupd_codec_string_append(str: PGString; idt: Tguint; key: Pgchar; value: Pgchar); cdecl; external libfwupd;
procedure fwupd_codec_string_append_int(str: PGString; idt: Tguint; key: Pgchar; value: Tguint64); cdecl; external libfwupd;
procedure fwupd_codec_string_append_hex(str: PGString; idt: Tguint; key: Pgchar; value: Tguint64); cdecl; external libfwupd;
procedure fwupd_codec_string_append_bool(str: PGString; idt: Tguint; key: Pgchar; value: Tgboolean); cdecl; external libfwupd;
procedure fwupd_codec_string_append_time(str: PGString; idt: Tguint; key: Pgchar; value: Tguint64); cdecl; external libfwupd;
procedure fwupd_codec_string_append_size(str: PGString; idt: Tguint; key: Pgchar; value: Tguint64); cdecl; external libfwupd;
procedure fwupd_codec_json_append(json_obj: PFwupdJsonObject; key: Pgchar; value: Pgchar); cdecl; external libfwupd;
procedure fwupd_codec_json_append_strv(json_obj: PFwupdJsonObject; key: Pgchar; value: PPgchar); cdecl; external libfwupd;
procedure fwupd_codec_json_append_map(json_obj: PFwupdJsonObject; key: Pgchar; value: PGHashTable); cdecl; external libfwupd;
procedure fwupd_codec_json_append_int(json_obj: PFwupdJsonObject; key: Pgchar; value: Tguint64); cdecl; external libfwupd;
procedure fwupd_codec_json_append_bool(json_obj: PFwupdJsonObject; key: Pgchar; value: Tgboolean); cdecl; external libfwupd;

function FWUPD_TYPE_CODEC: TGType;
function FWUPD_CODEC(obj: Pointer): PFwupdCodec;
function FWUPD_IS_CODEC(obj: Pointer): Tgboolean;
function FWUPD_CODEC_GET_IFACE(obj: Pointer): PFwupdCodecInterface;
{$ENDIF read_function}

{$IFDEF read_implementation}

function FWUPD_TYPE_CODEC: TGType;
begin
  Result := fwupd_codec_get_type;
end;

function FWUPD_CODEC(obj: Pointer): PFwupdCodec;
begin
  Result := PFwupdCodec(g_type_check_instance_cast(obj, FWUPD_TYPE_CODEC));
end;

function FWUPD_IS_CODEC(obj: Pointer): Tgboolean;
begin
  Result := g_type_check_instance_is_a(obj, FWUPD_TYPE_CODEC);
end;

function FWUPD_CODEC_GET_IFACE(obj: Pointer): PFwupdCodecInterface;
begin
  Result := PFwupdCodecInterface(g_type_interface_peek(PGTypeInstance(obj)^.g_class, FWUPD_TYPE_CODEC));
end;

{$ENDIF read_implementation}
