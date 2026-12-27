{$IFDEF read_interface}


const
  LIBCURL_COPYRIGHT = 'Daniel Stenberg, <daniel@haxx.se>.';
  LIBCURL_VERSION = '8.18.0';
  LIBCURL_VERSION_MAJOR = 8;
  LIBCURL_VERSION_MINOR = 18;
  LIBCURL_VERSION_PATCH = 0;
  LIBCURL_VERSION_NUM = $081200;
  LIBCURL_TIMESTAMP = '2026-01-07';

function CURL_VERSION_BITS(x, y, z: longint): longint;
function CURL_AT_LEAST_VERSION(x, y, z: longint): Boolean;


// === Konventiert am: 12-7-25 13:49:57 ===


{$ENDIF read_interface}


{$IFDEF read_implementation}


function CURL_VERSION_BITS(x, y, z: longint): longint;
begin
  CURL_VERSION_BITS := ((x shl 16) or (y shl 8)) or z;
end;

function CURL_AT_LEAST_VERSION(x, y, z: longint): Boolean;
begin
  CURL_AT_LEAST_VERSION := LIBCURL_VERSION_NUM >= (CURL_VERSION_BITS(x, y, z));
end;


{$ENDIF read_implementation}
