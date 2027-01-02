unit fp_hdf5_serial;

{$SMARTLINK ON}

interface

const
  {$IFDEF Linux}
  libhdf5_serial = 'hdf5_serial';
  libhdf5_serial_hl = 'hdf5_serial_hl';
  libhdf5_openmpi = 'hdf5_openmpi';
  {$ENDIF}

  {$IFDEF Windows}
  libhdf5_serial = 'hdf5_serial.dll';
  libhdf5_serial_hl = 'hdf5_serial_hl.dll';
  libhdf5_openmpi = 'hdf5_openmpi.dll';
  {$ENDIF}

type
  Tuint8_t = uint8;
  Puint8_t = ^Tuint8_t;
  PPuint8_t = ^Puint8_t;
  Tuint16_t = uint16;
  Puint16_t = ^Tuint16_t;
  PPuint16_t = ^Puint16_t;
  Tuint32_t = uint32;
  Puint32_t = ^Tuint32_t;
  PPuint32_t = ^Puint32_t;
  Tuint64_t = uint64;
  Puint64_t = ^Tuint64_t;
  PPuint64_t = ^Puint64_t;

  Tint8_t = int8;
  Pint8_t = ^Tint8_t;
  PPint8_t = ^Pint8_t;
  Tint16_t = int16;
  Pint16_t = ^Tint16_t;
  PPint16_t = ^Pint16_t;
  Tint32_t = int32;
  Pint32_t = ^Tint32_t;
  PPint32_t = ^Pint32_t;
  Tint64_t = int64;
  Pint64_t = ^Tint64_t;
  PPint64_t = ^Pint64_t;

  Tsize_t = SizeUInt;
  Psize_t = ^Tsize_t;

  Tssize_t = SizeInt;
  Pssize_t = ^Tssize_t;

  Thsize_t = SizeUInt;
  Phsize_t = ^Thsize_t;

  Thssize_t = SizeUInt;
  Phssize_t = ^Thssize_t;

  Ttime_t = uint64;

  PFILE = type Pointer;
  Toff_t = type int64;
  Poff_t = ^Toff_t;

  Tdouble = double; // ?????

  Tlong_double = extended;
  T__float128 = array[0..15] of byte;


  // === Externes;
  TMPI_Comm = type Pointer;
  PMPI_Comm = ^TMPI_Comm;
  TMPI_Info = type Pointer;
  PMPI_Info = ^TMPI_Info;

//type
//  TH5O_token_t=Integer;





  {$IFDEF FPC}
  {$PACKRECORDS C}
  {$ENDIF}

  {$DEFINE read_interface}
  {$include fp_hdf5_includes.inc}
  {$UNDEF read_interface}


implementation

{$DEFINE read_implementation}
{$include fp_hdf5_includes.inc}
{$UNDEF read_implementation}

end.
