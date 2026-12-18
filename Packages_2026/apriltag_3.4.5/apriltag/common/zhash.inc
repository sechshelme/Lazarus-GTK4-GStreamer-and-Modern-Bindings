{$IFDEF read_interface}

type
  Pzhash_t = type Pointer;

  Pzhash_iterator_t = ^Tzhash_iterator_t;
  Tzhash_iterator_t = record
    zh: Pzhash_t;
    czh: Pzhash_t;
    last_entry: longint;
  end;

  Tzhash_hash_func = function(a: Pointer): Tuint32_t; cdecl;
  Tzhash_equals_func = function(a: Pointer; b: Pointer): longint; cdecl;
  Tzhash_map_func = procedure(p: Pointer); cdecl;

function zhash_create(keysz: Tsize_t; valuesz: Tsize_t; hash: Tzhash_hash_func; equals: Tzhash_equals_func): Pzhash_t; cdecl; external libapriltag_utils;
procedure zhash_destroy(zh: Pzhash_t); cdecl; external libapriltag_utils;
function zhash_copy(other: Pzhash_t): Pzhash_t; cdecl; external libapriltag_utils;
function zhash_contains(zh: Pzhash_t; key: Pointer): longint; cdecl; external libapriltag_utils;
function zhash_get(zh: Pzhash_t; key: Pointer; out_value: Pointer): longint; cdecl; external libapriltag_utils;
function zhash_get_volatile(zh: Pzhash_t; key: Pointer; out_p: Pointer): longint; cdecl; external libapriltag_utils;
function zhash_put(zh: Pzhash_t; key: Pointer; value: Pointer; oldkey: Pointer; oldvalue: Pointer): longint; cdecl; external libapriltag_utils;
function zhash_remove(zh: Pzhash_t; key: Pointer; oldkey: Pointer; oldvalue: Pointer): longint; cdecl; external libapriltag_utils;
procedure zhash_clear(zh: Pzhash_t); cdecl; external libapriltag_utils;
function zhash_size(zh: Pzhash_t): longint; cdecl; external libapriltag_utils;

procedure zhash_iterator_init(zh: Pzhash_t; zit: Pzhash_iterator_t); cdecl; external libapriltag_utils;
procedure zhash_iterator_init_const(zh: Pzhash_t; zit: Pzhash_iterator_t); cdecl; external libapriltag_utils;
function zhash_iterator_next(zit: Pzhash_iterator_t; outkey: Pointer; outvalue: Pointer): longint; cdecl; external libapriltag_utils;
function zhash_iterator_next_volatile(zit: Pzhash_iterator_t; outkey: Pointer; outvalue: Pointer): longint; cdecl; external libapriltag_utils;
procedure zhash_iterator_remove(zit: Pzhash_iterator_t); cdecl; external libapriltag_utils;

procedure zhash_map_keys(zh: Pzhash_t; f: Tzhash_map_func); cdecl; external libapriltag_utils;
procedure zhash_map_values(zh: Pzhash_t; f: Tzhash_map_func); cdecl; external libapriltag_utils;
procedure zhash_vmap_keys(vh: Pzhash_t; f: Tzhash_map_func); cdecl; external libapriltag_utils;
procedure zhash_vmap_values(vh: Pzhash_t; f: Tzhash_map_func); cdecl; external libapriltag_utils;

function zhash_keys(zh: Pzhash_t): Pzarray_t; cdecl; external libapriltag_utils;
function zhash_values(zh: Pzhash_t): Pzarray_t; cdecl; external libapriltag_utils;

function zhash_uint32_hash(a: Pointer): Tuint32_t; cdecl; external libapriltag_utils;
function zhash_uint32_equals(a: Pointer; b: Pointer): longint; cdecl; external libapriltag_utils;
function zhash_uint64_hash(a: Pointer): Tuint32_t; cdecl; external libapriltag_utils;
function zhash_uint64_equals(a: Pointer; b: Pointer): longint; cdecl; external libapriltag_utils;
function zhash_ptr_hash(a: Pointer): Tuint32_t; cdecl; external libapriltag_utils;
function zhash_ptr_equals(a: Pointer; b: Pointer): longint; cdecl; external libapriltag_utils;
function zhash_str_hash(a: Pointer): Tuint32_t; cdecl; external libapriltag_utils;
function zhash_str_equals(a: Pointer; b: Pointer): longint; cdecl; external libapriltag_utils;

procedure zhash_debug(zh: Pzhash_t); cdecl; external libapriltag_utils;

function zhash_str_str_create: Pzhash_t;
function zhash_str_str_get(zh: Pzhash_t; key: PAnsiChar): PAnsiChar;
procedure zhash_str_str_put(zh: Pzhash_t; key: PAnsiChar; value: PAnsiChar);
procedure zhash_str_str_destroy(zh: Pzhash_t);
function zhash_int_hash(_a: Pointer): Tuint32_t; cdecl;
function zhash_int_equals(_a: Pointer; _b: Pointer): longint; cdecl;

{$ENDIF read_interface}


{$IFDEF read_implementation}

function zhash_str_str_create: Pzhash_t;
begin
  Result := zhash_create(SizeOf(PAnsiChar), SizeOf(PAnsiChar), @zhash_str_hash, @zhash_str_equals);
end;

function zhash_str_str_get(zh: Pzhash_t; key: PAnsiChar): PAnsiChar;
var
  value: PAnsiChar;
begin
  if zhash_get(zh, @key, @value) <> 0 then begin
    Exit(value);
  end;
  Result := nil;
end;

procedure zhash_str_str_put(zh: Pzhash_t; key: PAnsiChar; value: PAnsiChar);
var
  oldkey, oldval: PAnsiChar;
begin
  if zhash_put(zh, @key, @value, @oldkey, @oldval) <> 0 then begin
    free(oldkey);
    free(oldval);
  end;
end;

procedure zhash_str_str_destroy(zh: Pzhash_t);
var
  zit: Tzhash_iterator_t;
  key, value: PAnsiChar;
begin
  zhash_iterator_init(zh, @zit);

  while zhash_iterator_next(@zit, @key, @value) <> 0 do begin
    free(key);
    free(value);
  end;

  zhash_destroy(zh);
end;

function zhash_int_hash(_a: Pointer): Tuint32_t; cdecl;
var
  a: Tuint32_t;
begin
  if _a = nil then begin Halt(1); end;
  a := Tuint32_t(Plongint(_a)^);
  Result := a;
end;

function zhash_int_equals(_a: Pointer; _b: Pointer): longint; cdecl;
var
  a, b: longint;
begin
  if (_a = nil) or (_b = nil) then begin Halt(1); end;
  a := Plongint(_a)^;
  b := Plongint(_b)^;
  if a = b then begin
    Result := 1;
  end else begin
    Result := 0;
  end;
end;

{$ENDIF read_implementation}

