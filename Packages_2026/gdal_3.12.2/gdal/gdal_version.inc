{$IFDEF read_interface}


const
  GDAL_VERSION_MAJOR = 3;
  GDAL_VERSION_MINOR = 12;
  GDAL_VERSION_REV = 2;
  GDAL_VERSION_BUILD = 0;

function GDAL_COMPUTE_VERSION(maj, min, rev: longint): longint;
function GDAL_VERSION_NUM: longint;

const
  GDAL_RELEASE_DATE = 20260203;
  GDAL_RELEASE_NAME = '3.12.2';

  GDAL_RELEASE_NICKNAME = 'Chicoutimi';

  // === Konventiert am: 2-10-26 16:42:01 ===


{$ENDIF read_interface}


{$IFDEF read_implementation}


function GDAL_COMPUTE_VERSION(maj, min, rev: longint): longint;
begin
  GDAL_COMPUTE_VERSION := ((maj * 1000000) + (min * 10000)) + (rev * 100);
end;

function GDAL_VERSION_NUM: longint;
begin
  GDAL_VERSION_NUM := (GDAL_COMPUTE_VERSION(GDAL_VERSION_MAJOR, GDAL_VERSION_MINOR, GDAL_VERSION_REV)) + GDAL_VERSION_BUILD;
end;


{$ENDIF read_implementation}
