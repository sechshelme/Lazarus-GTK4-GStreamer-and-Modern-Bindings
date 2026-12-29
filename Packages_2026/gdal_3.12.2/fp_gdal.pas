unit fp_gdal;

interface

const
  {$IFDEF Linux}
  libgdal = 'gdal';
  {$ENDIF}

  {$IFDEF Windows}
  libgdal = 'gdal.dll';
  {$ENDIF}

type
  Tuint8_t = uint8;

  Tint64_t = int64;
  Pint64_t = ^Tint64_t;
  Tuint64_t = uint64;
  Puint64_t = ^Tuint64_t;

  Tsize_t = SizeUInt;
  Psize_t = ^Tsize_t;

  PFILE = type Pointer;
  Ptime_t = type Pointer;
  Ptm = type Pointer;

  Pwchar_t = type Pointer;
  Tva_list = type Pointer; // ????

type
  {$IFDEF Linux}
  Tclong = int64;
  Tculong = uint64;
  {$ENDIF}

  {$IFDEF Windows}
  Tclong = int32;
  Tculong = uint32;
  {$ENDIF}
  Pclong = ^Tclong;
  Pculong = ^Tculong;

  {$IFDEF FPC}
  {$PACKRECORDS C}
  {$ENDIF}


  PVSIVirtualHandle = type Pointer; // von C++

  {$DEFINE read_interface}
  {$include fp_gdal_includes.inc}
  {$UNDEF read_interface}

implementation

{$DEFINE read_implementation}
{$include fp_gdal_includes.inc}
{$UNDEF read_implementation}

end.
