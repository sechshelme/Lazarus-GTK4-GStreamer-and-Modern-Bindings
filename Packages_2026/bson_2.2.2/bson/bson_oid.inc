{$IFDEF read_interface}


function bson_oid_compare(oid1: Pbson_oid_t; oid2: Pbson_oid_t): longint; cdecl; external libbson;
procedure bson_oid_copy(src: Pbson_oid_t; dst: Pbson_oid_t); cdecl; external libbson;
function bson_oid_equal(oid1: Pbson_oid_t; oid2: Pbson_oid_t): Boolean; cdecl; external libbson;
function bson_oid_is_valid(str: pchar; length: Tsize_t): Boolean; cdecl; external libbson;
function bson_oid_get_time_t(oid: Pbson_oid_t): Ttime_t; cdecl; external libbson;
function bson_oid_hash(oid: Pbson_oid_t): Tuint32_t; cdecl; external libbson;
procedure bson_oid_init(oid: Pbson_oid_t; context: Pbson_context_t); cdecl; external libbson;
procedure bson_oid_init_from_data(oid: Pbson_oid_t; data: Puint8_t); cdecl; external libbson;
procedure bson_oid_init_from_string(oid: Pbson_oid_t; str: pchar); cdecl; external libbson;
procedure bson_oid_to_string(oid: Pbson_oid_t; str: pchar); cdecl; external libbson;

function bson_oid_compare_unsafe(oid1: Pbson_oid_t; oid2: Pbson_oid_t): longint; inline;
function bson_oid_equal_unsafe(oid1: Pbson_oid_t; oid2: Pbson_oid_t): Boolean; inline;
function bson_oid_hash_unsafe(oid: Pbson_oid_t): Tuint32_t; inline;
procedure bson_oid_copy_unsafe(src: Pbson_oid_t; dst: Pbson_oid_t); inline;
function bson_oid_parse_hex_char(hex: AnsiChar): Tuint8_t; inline;
procedure bson_oid_init_from_string_unsafe(oid: Pbson_oid_t; str: pchar); inline;
function bson_oid_get_time_t_unsafe(oid: Pbson_oid_t): Ttime_t; inline;


// === Konventiert am: 17-5-26 16:53:36 ===


{$ENDIF read_interface}


{$IFDEF read_implementation}

function bson_oid_compare_unsafe(oid1: Pbson_oid_t; oid2: Pbson_oid_t): longint;
begin
  Result := CompareByte(oid1^, oid2^, SizeOf(Tbson_oid_t));
end;

function bson_oid_equal_unsafe(oid1: Pbson_oid_t; oid2: Pbson_oid_t): boolean;
begin
  Result := CompareByte(oid1^, oid2^, SizeOf(Tbson_oid_t)) = 0;
end;

function bson_oid_hash_unsafe(oid: Pbson_oid_t): Tuint32_t;
var
  hash: Tuint32_t;
  i: integer;
begin
  hash := 5381;
  for i := 0 to SizeOf(oid^.bytes) - 1 do begin
    hash := ((hash shl 5) + hash) + oid^.bytes[i];
  end;
  Result := hash;
end;

procedure bson_oid_copy_unsafe(src: Pbson_oid_t; dst: Pbson_oid_t);
begin
  dst^ := src^;
end;

function bson_oid_parse_hex_char(hex: ansichar): Tuint8_t;
begin
  case hex of
    '0'..'9': begin
      Result := Ord(hex) - Ord('0');
    end;
    'a'..'f': begin
      Result := Ord(hex) - Ord('a') + 10;
    end;
    'A'..'F': begin
      Result := Ord(hex) - Ord('A') + 10;
    end;
    else begin
      Result := 0;
    end;
  end;
end;

procedure bson_oid_init_from_string_unsafe(oid: Pbson_oid_t; str: pchar);
var
  i: integer;
begin
  for i := 0 to 11 do begin
    oid^.bytes[i] := (bson_oid_parse_hex_char(str[2 * i]) shl 4) or bson_oid_parse_hex_char(str[2 * i + 1]);
  end;
end;

function bson_oid_get_time_t_unsafe(oid: Pbson_oid_t): Ttime_t;
begin
  Result := Ttime_t(BEtoN(PUint32(oid)^));
end;


{$ENDIF read_implementation}
