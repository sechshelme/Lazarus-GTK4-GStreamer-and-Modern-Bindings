

  {$IFDEF read_enum}
const
  ATSPI_MAJOR_VERSION = 2;
  ATSPI_MINOR_VERSION = 60;
  ATSPI_MICRO_VERSION = 4;
  {$ENDIF read_enum}

  {$IFDEF read_function}
  function ATSPI_CHECK_VERSION(major, minor, micro: longint): Boolean;
  {$ENDIF read_function}

  // === Konventiert am: 26-9-26 13:14:34 ===

{$IFDEF read_implementation}


function ATSPI_CHECK_VERSION(major, minor, micro: longint): boolean;
begin
  Result :=
    (ATSPI_MAJOR_VERSION > major) or
    ((ATSPI_MAJOR_VERSION = major) and (ATSPI_MINOR_VERSION > minor)) or
    ((ATSPI_MAJOR_VERSION = major) and (ATSPI_MINOR_VERSION = minor) and
    (ATSPI_MICRO_VERSION >= micro));
end;


{$ENDIF read_implementation}
