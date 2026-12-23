{$IFDEF read_interface}

type
  Tbson_t = record
    flags: Tuint32_t;
    len: Tuint32_t;
    padding: array[0..119] of Tuint8_t;
  end;
  Pbson_t = ^Tbson_t;
  PPbson_t = ^Pbson_t;

const
  BSON_INITIALIZER: Tbson_t = (
    flags: 3;
    len: 5;
    padding: (5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
              0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
              0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
              0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
              0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
              0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0)
  );


{$ENDIF read_interface}


{$IFDEF read_implementation}


{$ENDIF read_implementation}

