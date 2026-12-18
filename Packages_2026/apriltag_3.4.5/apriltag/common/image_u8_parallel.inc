{$IFDEF read_interface}

procedure image_u8_convolve_2D_parallel(wp: Pworkerpool_t; im: Pimage_u8_t; k: Puint8_t; ksz: longint); cdecl; external libapriltag_utils;
procedure image_u8_gaussian_blur_parallel(wp: Pworkerpool_t; im: Pimage_u8_t; sigma: double; ksz: longint); cdecl; external libapriltag_utils;

{$ENDIF read_interface}


{$IFDEF read_implementation}



{$ENDIF read_implementation}

