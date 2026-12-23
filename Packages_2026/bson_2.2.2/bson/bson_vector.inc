  {$IFDEF read_interface}

const
  BSON_VECTOR_HEADER_LEN = 2;

type
  Tbson_vector_error_code_t = integer;
  Pbson_vector_error_code_t = ^Tbson_vector_error_code_t;

const
  BSON_VECTOR_ERROR_ARRAY_ELEMENT_TYPE = 1;
  BSON_VECTOR_ERROR_ARRAY_ELEMENT_VALUE = 2;
  BSON_VECTOR_ERROR_ARRAY_KEY = 3;
  BSON_VECTOR_ERROR_MAX_SIZE = 4;

type
  Tbson_vector_binary_header_impl_t = record
    bytes: array[0..BSON_VECTOR_HEADER_LEN - 1] of Tuint8_t;
  end;
  Pbson_vector_binary_header_impl_t = ^Tbson_vector_binary_header_impl_t;

  Tbson_vector_binary_const_view_impl_t = record
    data: Puint8_t;
    data_len: Tuint32_t;
    header_copy: Tbson_vector_binary_header_impl_t;
  end;
  Pbson_vector_binary_const_view_impl_t = ^Tbson_vector_binary_const_view_impl_t;

  Tbson_vector_binary_view_impl_t = record
    data: Puint8_t;
    data_len: Tuint32_t;
    header_copy: Tbson_vector_binary_header_impl_t;
  end;
  Pbson_vector_binary_view_impl_t = ^Tbson_vector_binary_view_impl_t;

  Tbson_vector_int8_view_t = record
    binary: Tbson_vector_binary_view_impl_t;
  end;
  Pbson_vector_int8_view_t = ^Tbson_vector_int8_view_t;

  Tbson_vector_int8_const_view_t = record
    binary: Tbson_vector_binary_const_view_impl_t;
  end;
  Pbson_vector_int8_const_view_t = ^Tbson_vector_int8_const_view_t;

  Tbson_vector_float32_view_t = record
    binary: Tbson_vector_binary_view_impl_t;
  end;
  Pbson_vector_float32_view_t = ^Tbson_vector_float32_view_t;

  Tbson_vector_float32_const_view_t = record
    binary: Tbson_vector_binary_const_view_impl_t;
  end;
  Pbson_vector_float32_const_view_t = ^Tbson_vector_float32_const_view_t;

  Tbson_vector_packed_bit_view_t = record
    binary: Tbson_vector_binary_view_impl_t;
  end;
  Pbson_vector_packed_bit_view_t = ^Tbson_vector_packed_bit_view_t;

  Tbson_vector_packed_bit_const_view_t = record
    binary: Tbson_vector_binary_const_view_impl_t;
  end;
  Pbson_vector_packed_bit_const_view_t = ^Tbson_vector_packed_bit_const_view_t;

function bson_vector_int8_view_init(view_out: Pbson_vector_int8_view_t; binary_data: Puint8_t; binary_data_len: Tuint32_t): boolean; cdecl; external libbson;
function bson_vector_int8_const_view_init(view_out: Pbson_vector_int8_const_view_t; binary_data: Puint8_t; binary_data_len: Tuint32_t): boolean; cdecl; external libbson;
function bson_vector_float32_view_init(view_out: Pbson_vector_float32_view_t; binary_data: Puint8_t; binary_data_len: Tuint32_t): boolean; cdecl; external libbson;
function bson_vector_float32_const_view_init(view_out: Pbson_vector_float32_const_view_t; binary_data: Puint8_t; binary_data_len: Tuint32_t): boolean; cdecl; external libbson;
function bson_vector_packed_bit_view_init(view_out: Pbson_vector_packed_bit_view_t; binary_data: Puint8_t; binary_data_len: Tuint32_t): boolean; cdecl; external libbson;
function bson_vector_packed_bit_const_view_init(view_out: Pbson_vector_packed_bit_const_view_t; binary_data: Puint8_t; binary_data_len: Tuint32_t): boolean; cdecl; external libbson;

function bson_vector_int8_view_from_iter(view_out: Pbson_vector_int8_view_t; iter: Pbson_iter_t): boolean; cdecl; external libbson;
function bson_vector_int8_const_view_from_iter(view_out: Pbson_vector_int8_const_view_t; iter: Pbson_iter_t): boolean; cdecl; external libbson;
function bson_vector_float32_view_from_iter(view_out: Pbson_vector_float32_view_t; iter: Pbson_iter_t): boolean; cdecl; external libbson;
function bson_vector_float32_const_view_from_iter(view_out: Pbson_vector_float32_const_view_t; iter: Pbson_iter_t): boolean; cdecl; external libbson;
function bson_vector_packed_bit_view_from_iter(view_out: Pbson_vector_packed_bit_view_t; iter: Pbson_iter_t): boolean; cdecl; external libbson;
function bson_vector_packed_bit_const_view_from_iter(view_out: Pbson_vector_packed_bit_const_view_t; iter: Pbson_iter_t): boolean; cdecl; external libbson;

function bson_array_builder_append_vector_int8_elements(builder: Pbson_array_builder_t; view: Tbson_vector_int8_const_view_t): boolean; cdecl; external libbson;
function bson_array_builder_append_vector_float32_elements(builder: Pbson_array_builder_t; view: Tbson_vector_float32_const_view_t): boolean; cdecl; external libbson;
function bson_array_builder_append_vector_packed_bit_elements(builder: Pbson_array_builder_t; view: Tbson_vector_packed_bit_const_view_t): boolean; cdecl; external libbson;
function bson_array_builder_append_vector_elements(builder: Pbson_array_builder_t; iter: Pbson_iter_t): boolean; cdecl; external libbson;

function bson_append_vector_int8_uninit(bson: Pbson_t; key: pchar; key_length: longint; element_count: Tsize_t; view_out: Pbson_vector_int8_view_t): boolean; cdecl; external libbson;
function bson_append_vector_float32_uninit(bson: Pbson_t; key: pchar; key_length: longint; element_count: Tsize_t; view_out: Pbson_vector_float32_view_t): boolean; cdecl; external libbson;
function bson_append_vector_packed_bit_uninit(bson: Pbson_t; key: pchar; key_length: longint; element_count: Tsize_t; view_out: Pbson_vector_packed_bit_view_t): boolean; cdecl; external libbson;

function bson_append_vector_int8_from_array(bson: Pbson_t; key: pchar; key_length: longint; iter: Pbson_iter_t; error: Pbson_error_t): boolean; cdecl; external libbson;
function bson_append_vector_float32_from_array(bson: Pbson_t; key: pchar; key_length: longint; iter: Pbson_iter_t; error: Pbson_error_t): boolean; cdecl; external libbson;
function bson_append_vector_packed_bit_from_array(bson: Pbson_t; key: pchar; key_length: longint; iter: Pbson_iter_t; error: Pbson_error_t): boolean; cdecl; external libbson;

function bson_append_array_from_vector_int8(bson: Pbson_t; key: pchar; key_length: longint; view: Tbson_vector_int8_const_view_t): boolean; cdecl; external libbson;
function bson_append_array_from_vector_float32(bson: Pbson_t; key: pchar; key_length: longint; view: Tbson_vector_float32_const_view_t): boolean; cdecl; external libbson;
function bson_append_array_from_vector_packed_bit(bson: Pbson_t; key: pchar; key_length: longint; view: Tbson_vector_packed_bit_const_view_t): boolean; cdecl; external libbson;


function bson_vector_int8_const_view_pointer(view: Tbson_vector_int8_const_view_t): Pint8_t; inline;
function bson_vector_int8_view_pointer(view: Tbson_vector_int8_view_t): Pint8_t; inline;
function bson_vector_int8_const_view_length(view: Tbson_vector_int8_const_view_t): Tsize_t; inline;
function bson_vector_int8_view_length(view: Tbson_vector_int8_view_t): Tsize_t; inline;

function bson_vector_float32_const_view_pointer(view: Tbson_vector_float32_const_view_t): PSingle; inline;
function bson_vector_float32_view_pointer(view: Tbson_vector_float32_view_t): PSingle; inline;
function bson_vector_float32_const_view_length(view: Tbson_vector_float32_const_view_t): Tsize_t; inline;
function bson_vector_float32_view_length(view: Tbson_vector_float32_view_t): Tsize_t; inline;

function bson_vector_packed_bit_const_view_length_bytes(view: Tbson_vector_packed_bit_const_view_t): Tsize_t; inline;
function bson_vector_packed_bit_view_length_bytes(view: Tbson_vector_packed_bit_view_t): Tsize_t; inline;
function bson_vector_packed_bit_const_view_padding(view: Tbson_vector_packed_bit_const_view_t): Tsize_t; inline;
function bson_vector_packed_bit_view_padding(view: Tbson_vector_packed_bit_view_t): Tsize_t; inline;
function bson_vector_packed_bit_const_view_length(view: Tbson_vector_packed_bit_const_view_t): Tsize_t; inline;
function bson_vector_packed_bit_view_length(view: Tbson_vector_packed_bit_view_t): Tsize_t; inline;

{$ENDIF read_interface}


{$IFDEF read_implementation}

function bson_vector_int8_const_view_pointer(view: Tbson_vector_int8_const_view_t): Pint8_t;
begin
  Result := Pint8_t(view.binary.data + BSON_VECTOR_HEADER_LEN);
end;

function bson_vector_int8_view_pointer(view: Tbson_vector_int8_view_t): Pint8_t;
begin
  Result := Pint8_t(view.binary.data + BSON_VECTOR_HEADER_LEN);
end;

function bson_vector_int8_const_view_length(view: Tbson_vector_int8_const_view_t): Tsize_t;
begin
  Result := view.binary.data_len - BSON_VECTOR_HEADER_LEN;
end;

function bson_vector_int8_view_length(view: Tbson_vector_int8_view_t): Tsize_t;
begin
  Result := view.binary.data_len - BSON_VECTOR_HEADER_LEN;
end;

function bson_vector_float32_const_view_pointer(view: Tbson_vector_float32_const_view_t): PSingle;
begin
  Result := PSingle(view.binary.data + BSON_VECTOR_HEADER_LEN);
end;

function bson_vector_float32_view_pointer(view: Tbson_vector_float32_view_t): PSingle;
begin
  Result := PSingle(view.binary.data + BSON_VECTOR_HEADER_LEN);
end;

function bson_vector_float32_const_view_length(view: Tbson_vector_float32_const_view_t): Tsize_t;
begin
  Result := (view.binary.data_len - BSON_VECTOR_HEADER_LEN) div SizeOf(Single);
end;

function bson_vector_float32_view_length(view: Tbson_vector_float32_view_t): Tsize_t;
begin
  Result := (view.binary.data_len - BSON_VECTOR_HEADER_LEN) div SizeOf(Single);
end;

function bson_vector_packed_bit_const_view_length_bytes(view: Tbson_vector_packed_bit_const_view_t): Tsize_t;
begin
  Result := view.binary.data_len - BSON_VECTOR_HEADER_LEN;
end;

function bson_vector_packed_bit_view_length_bytes(view: Tbson_vector_packed_bit_view_t): Tsize_t;
begin
  Result := view.binary.data_len - BSON_VECTOR_HEADER_LEN;
end;

function bson_vector_packed_bit_const_view_padding(view: Tbson_vector_packed_bit_const_view_t): Tsize_t;
begin
  Result := view.binary.header_copy.bytes[1] and 7;
end;

function bson_vector_packed_bit_view_padding(view: Tbson_vector_packed_bit_view_t): Tsize_t;
begin
  Result := view.binary.header_copy.bytes[1] and 7;
end;

function bson_vector_packed_bit_const_view_length(view: Tbson_vector_packed_bit_const_view_t): Tsize_t;
begin
  Result := bson_vector_packed_bit_const_view_length_bytes(view) * 8 - bson_vector_packed_bit_const_view_padding(view);
end;

function bson_vector_packed_bit_view_length(view: Tbson_vector_packed_bit_view_t): Tsize_t;
begin
  Result := bson_vector_packed_bit_view_length_bytes(view) * 8 - bson_vector_packed_bit_view_padding(view);
end;

{$ENDIF read_implementation}
