

{$IFDEF read_function}
function fwupd_error_quark: TGQuark; cdecl; external libfwupd;
function fwupd_error_to_string(error: TFwupdError): Pgchar; cdecl; external libfwupd;
function fwupd_error_from_string(error: Pgchar): TFwupdError; cdecl; external libfwupd;
procedure fwupd_error_convert(perror: PPGError); cdecl; external libfwupd;
function fwupd_strerror(errnum: Tgint): Pgchar; cdecl; external libfwupd;

// === Konventiert am: 21-4-26 15:35:42 ===

function FWUPD_ERROR: TGQuark;
{$ENDIF read_function}



{$IFDEF read_implementation}


function FWUPD_ERROR: TGQuark;
begin
  FWUPD_ERROR := fwupd_error_quark;
end;


{$ENDIF read_implementation}
