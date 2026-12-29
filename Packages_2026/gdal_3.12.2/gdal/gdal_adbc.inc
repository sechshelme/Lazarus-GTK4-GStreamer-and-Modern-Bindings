{$IFDEF read_interface}


type
  TGDALAdbcLoadDriverFunc = function(driver_name: pchar; entrypoint: pchar; version: longint; driver: pointer; error: pointer): Tuint8_t; cdecl;

procedure GDALSetAdbcLoadDriverOverride(init_func: TGDALAdbcLoadDriverFunc); cdecl; external libgdal;
function GDALGetAdbcLoadDriverOverride: TGDALAdbcLoadDriverFunc; cdecl; external libgdal;

// === Konvertiert am: 29-12-26 ===


{$ENDIF read_interface}


{$IFDEF read_implementation}



{$ENDIF read_implementation}
