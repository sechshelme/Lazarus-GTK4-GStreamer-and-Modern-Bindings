

  {$IFDEF read_struct}
type
  PAtspiDevice = ^TAtspiDevice;
  TAtspiDevice = record
    parent: TGObject;
  end;

  PAtspiDeviceClass = ^TAtspiDeviceClass;
  TAtspiDeviceClass = record
    parent_class: TGObjectClass;
    add_key_grab: function(device: PAtspiDevice; kd: PAtspiKeyDefinition): Tgboolean; cdecl;
    remove_key_grab: procedure(device: PAtspiDevice; id: Tguint); cdecl;
    map_modifier: function(device: PAtspiDevice; keycode: Tgint): Tguint; cdecl;
    unmap_modifier: procedure(device: PAtspiDevice; keycode: Tgint); cdecl;
    get_modifier: function(device: PAtspiDevice; keycode: Tgint): Tguint; cdecl;
    grab_keyboard: function(device: PAtspiDevice): Tgboolean; cdecl;
    ungrab_keyboard: procedure(device: PAtspiDevice); cdecl;
    get_locked_modifiers: function(device: PAtspiDevice): Tguint; cdecl;
    generate_mouse_event: procedure(device: PAtspiDevice; obj: Pointer; {PAtspiAccessible;} x: Tgint; y: Tgint; name: Pgchar; error: PPGError); cdecl;
    map_keysym_modifier: function(device: PAtspiDevice; keysym: Tguint): Tguint; cdecl;
    unmap_keysym_modifier: procedure(device: PAtspiDevice; keysym: Tguint); cdecl;
    get_keysym_modifier: function(device: PAtspiDevice; keysym: Tguint): Tguint; cdecl;
    get_capabilities: function(device: PAtspiDevice): TAtspiDeviceCapability; cdecl;
    set_capabilities: function(device: PAtspiDevice; capabilities: TAtspiDeviceCapability): TAtspiDeviceCapability; cdecl;
  end;

type
  TAtspiKeyCallback = procedure(device: PAtspiDevice; pressed: Tgboolean; keycode: Tguint; keysym: Tguint; modifiers: Tguint; keystring: Pgchar; user_data: pointer); cdecl;
  {$ENDIF read_struct}

{$IFDEF read_function}
function atspi_device_get_type: TGType; cdecl; external libatspi;
function atspi_device_new: PAtspiDevice; cdecl; external libatspi;
function atspi_device_notify_key(device: PAtspiDevice; pressed: Tgboolean; keycode: longint; keysym: longint; state: Tgint;
  text: Pgchar): Tgboolean; cdecl; external libatspi;
function atspi_device_add_key_grab(device: PAtspiDevice; kd: PAtspiKeyDefinition; callback: TAtspiKeyCallback; user_data: pointer; callback_destroyed: TGDestroyNotify): Tguint; cdecl; external libatspi;
procedure atspi_device_remove_key_grab(device: PAtspiDevice; id: Tguint); cdecl; external libatspi;
procedure atspi_device_add_key_watcher(device: PAtspiDevice; callback: TAtspiKeyCallback; user_data: pointer; callback_destroyed: TGDestroyNotify); cdecl; external libatspi;
function atspi_device_get_grab_by_id(device: PAtspiDevice; id: Tguint): PAtspiKeyDefinition; cdecl; external libatspi;
function atspi_device_map_modifier(device: PAtspiDevice; keycode: Tgint): Tguint; cdecl; external libatspi;
procedure atspi_device_unmap_modifier(device: PAtspiDevice; keycode: Tgint); cdecl; external libatspi;
function atspi_device_get_modifier(device: PAtspiDevice; keycode: Tgint): Tguint; cdecl; external libatspi;
function atspi_device_get_locked_modifiers(device: PAtspiDevice): Tguint; cdecl; external libatspi;
function atspi_device_grab_keyboard(device: PAtspiDevice): Tgboolean; cdecl; external libatspi;
procedure atspi_device_ungrab_keyboard(device: PAtspiDevice); cdecl; external libatspi;
procedure atspi_device_generate_mouse_event(device: PAtspiDevice; obj: PAtspiAccessible; x: Tgint; y: Tgint; name: Pgchar; error: PPGError); cdecl; external libatspi;
function atspi_device_map_keysym_modifier(device: PAtspiDevice; keysym: Tguint): Tguint; cdecl; external libatspi;
procedure atspi_device_unmap_keysym_modifier(device: PAtspiDevice; keysym: Tguint); cdecl; external libatspi;
function atspi_device_get_keysym_modifier(device: PAtspiDevice; keysym: Tguint): Tguint; cdecl; external libatspi;
function atspi_device_get_app_id(device: PAtspiDevice): Pgchar; cdecl; external libatspi;
procedure atspi_device_set_app_id(device: PAtspiDevice; app_id: Pgchar); cdecl; external libatspi;
function atspi_device_new_full(app_id: Pgchar): PAtspiDevice; cdecl; external libatspi;
procedure atspi_device_clear_key_grabs(device: PAtspiDevice); cdecl; external libatspi;
function atspi_device_get_capabilities(device: PAtspiDevice): TAtspiDeviceCapability; cdecl; external libatspi;
function atspi_device_set_capabilities(device: PAtspiDevice; capabilities: TAtspiDeviceCapability): TAtspiDeviceCapability; cdecl; external libatspi;

// === Konventiert am: 26-9-26 12:52:30 ===

function ATSPI_TYPE_DEVICE: TGType;
function ATSPI_DEVICE(obj: Pointer): PAtspiDevice;
function ATSPI_DEVICE_CLASS(klass: Pointer): PAtspiDeviceClass;
function ATSPI_IS_DEVICE(obj: Pointer): Tgboolean;
function ATSPI_IS_DEVICE_CLASS(klass: Pointer): Tgboolean;
function ATSPI_DEVICE_GET_CLASS(obj: Pointer): PAtspiDeviceClass;
{$ENDIF read_function}


{$IFDEF read_implementation}

function ATSPI_TYPE_DEVICE: TGType;
begin
  ATSPI_TYPE_DEVICE := atspi_device_get_type;
end;

function ATSPI_DEVICE(obj: Pointer): PAtspiDevice;
begin
  Result := PAtspiDevice(g_type_check_instance_cast(obj, ATSPI_TYPE_DEVICE));
end;

function ATSPI_DEVICE_CLASS(klass: Pointer): PAtspiDeviceClass;
begin
  Result := PAtspiDeviceClass(g_type_check_class_cast(klass, ATSPI_TYPE_DEVICE));
end;

function ATSPI_IS_DEVICE(obj: Pointer): Tgboolean;
begin
  Result := g_type_check_instance_is_a(obj, ATSPI_TYPE_DEVICE);
end;

function ATSPI_IS_DEVICE_CLASS(klass: Pointer): Tgboolean;
begin
  Result := g_type_check_class_is_a(klass, ATSPI_TYPE_DEVICE);
end;

function ATSPI_DEVICE_GET_CLASS(obj: Pointer): PAtspiDeviceClass;
begin
  Result := PAtspiDeviceClass(PGTypeInstance(obj)^.g_class);
end;



{$ENDIF read_implementation}
