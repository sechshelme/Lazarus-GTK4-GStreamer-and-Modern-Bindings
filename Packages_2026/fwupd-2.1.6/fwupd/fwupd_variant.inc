{$IFDEF read_function}
function fwupd_variant_from_hash_kv(hash: PGHashTable): PGVariant; cdecl; external libfwupd;
function fwupd_variant_to_hash_kv(dict: PGVariant): PGHashTable; cdecl; external libfwupd;
function fwupd_variant_get_uint32(value: PGVariant): Tguint32; cdecl; external libfwupd;
function fwupd_variant_get_uint64(value: PGVariant): Tguint64; cdecl; external libfwupd;
function fwupd_variant_get_string(value: PGVariant): Pgchar; cdecl; external libfwupd;
function fwupd_variant_get_boolean(value: PGVariant): Tgboolean; cdecl; external libfwupd;
function fwupd_variant_get_strv(value: PGVariant): PPgchar; cdecl; external libfwupd;
function fwupd_variant_get_double(value: PGVariant): Tgdouble; cdecl; external libfwupd;
function fwupd_variant_get_int32(value: PGVariant): Tgint32; cdecl; external libfwupd;
{$ENDIF read_function}
