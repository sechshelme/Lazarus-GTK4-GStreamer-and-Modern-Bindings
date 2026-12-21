

{$IFDEF read_struct}
const
  ATSPI_DEVICE_A11Y_MANAGER_VIRTUAL_MOD_START = 15;
  ATSPI_DEVICE_A11Y_MANAGER_VIRTUAL_MOD_END = 31;

type
  PAtspiDeviceA11yManager = type Pointer;
  PAtspiDeviceA11yManagerClass = type Pointer;
  {$ENDIF read_struct}

  {$IFDEF read_function}
  function ATSPI_TYPE_DEVICE_A11Y_MANAGER: TGType;
  function atspi_device_a11y_manager_get_type: TGType; cdecl; external libatspi;
  function atspi_device_a11y_manager_try_new: PAtspiDeviceA11yManager; cdecl; external libatspi;
  function atspi_device_a11y_manager_try_new_full(app_id: Pgchar): PAtspiDeviceA11yManager; cdecl; external libatspi;
  {$ENDIF read_function}

  // === Konventiert am: 26-9-26 13:14:34 ===

{$IFDEF read_implementation}

  function ATSPI_TYPE_DEVICE_A11Y_MANAGER: TGType;
  begin
    ATSPI_TYPE_DEVICE_A11Y_MANAGER := atspi_device_a11y_manager_get_type;
  end;

{$ENDIF read_implementation}
