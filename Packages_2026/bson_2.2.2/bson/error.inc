{$IFDEF read_interface}


const
  BSON_ERROR_BUFFER_SIZE = 503;

  BSON_ERROR_JSON = 1;
  BSON_ERROR_READER = 2;
  BSON_ERROR_INVALID = 3;
  BSON_ERROR_VECTOR = 4;

type
  Tbson_error_t = record
    domain: Tuint32_t;
    code: Tuint32_t;
    message: array[0..BSON_ERROR_BUFFER_SIZE - 1] of Char;
    reserved: Tuint8_t;
  end;
  Pbson_error_t = ^Tbson_error_t;

procedure bson_set_error(error: Pbson_error_t; domain: Tuint32_t; code: Tuint32_t; format: pchar); cdecl; varargs; external libbson;
function bson_strerror_r(err_code: longint; buf: pchar; buflen: Tsize_t): pchar; cdecl; external libbson;

// === Konventiert am: 17-5-26 16:53:50 ===


{$ENDIF read_interface}


{$IFDEF read_implementation}



{$ENDIF read_implementation}
