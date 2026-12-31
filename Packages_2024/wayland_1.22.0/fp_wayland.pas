unit fp_wayland;

interface

  {$IFDEF Linux}
const
  libwayland_client = 'wayland-client';
  libwayland_server = 'wayland-server';
  libwayland_cursor = 'wayland-cursor';
  libwayland_egl_core = 'wayland-egl';
  {$ENDIF}

  {$IFDEF Windows}
  {$FATAL  no supported}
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

  Tva_list = Pointer; // ????

  {$IFDEF FPC}
  {$PACKRECORDS C}
  {$ENDIF}

type
  Tprocedure = procedure;
  Pprocedure = ^Tprocedure;

  Ppid_t = type Pointer;
  Puid_t = type Pointer;
  Pgid_t = type Pointer;

  Pwl_resource_=type Pointer;
  Pwl_global = type Pointer;

  {$DEFINE read_enum}
  {$include fp_wayland_includes.inc}
  {$UNDEF read_enum}

  {$DEFINE read_struct}
  {$include fp_wayland_includes.inc}
  {$UNDEF read_struct}

  {$DEFINE read_function}
  {$include fp_wayland_includes.inc}
  {$UNDEF read_function}

implementation

{$DEFINE read_implementation}
{$include fp_wayland_includes.inc}
{$UNDEF read_implementation}

end.
