

  {$IFDEF read_struct}
type
  PGAsyncInitableIface = ^TGAsyncInitableIface;
  TGAsyncInitableIface = record
    g_iface: TGTypeInterface;
    init_async: procedure(initable: PGAsyncInitable; io_priority: longint; cancellable: PGCancellable; callback: TGAsyncReadyCallback; user_data: Tgpointer); cdecl;
    init_finish: function(initable: PGAsyncInitable; res: PGAsyncResult; error: PPGError): Tgboolean; cdecl;
  end;
  {$ENDIF read_struct}

{$IFDEF read_function}
function g_async_initable_get_type: TGType; cdecl; external libgio2;
procedure g_async_initable_init_async(initable: PGAsyncInitable; io_priority: longint; cancellable: PGCancellable; callback: TGAsyncReadyCallback; user_data: Tgpointer); cdecl; external libgio2;
function g_async_initable_init_finish(initable: PGAsyncInitable; res: PGAsyncResult; error: PPGError): Tgboolean; cdecl; external libgio2;
procedure g_async_initable_new_async(object_type: TGType; io_priority: longint; cancellable: PGCancellable; callback: TGAsyncReadyCallback; user_data: Tgpointer; first_property_name: Pgchar); cdecl; varargs; external libgio2;
procedure g_async_initable_newv_async(object_type: TGType; n_parameters: Tguint; parameters: PGParameter; io_priority: longint; cancellable: PGCancellable;
  callback: TGAsyncReadyCallback; user_data: Tgpointer); cdecl; external libgio2; deprecated;
procedure g_async_initable_new_valist_async(object_type: TGType; first_property_name: Pgchar; var_args: Tva_list; io_priority: longint; cancellable: PGCancellable;
  callback: TGAsyncReadyCallback; user_data: Tgpointer); cdecl; external libgio2;
function g_async_initable_new_finish(initable: PGAsyncInitable; res: PGAsyncResult; error: PPGError): PGObject; cdecl; external libgio2;

function G_TYPE_IS_ASYNC_INITABLE(_type: TGType): boolean;

// === Konventiert am: 26-6-26 16:27:47 ===

function G_TYPE_ASYNC_INITABLE: TGType;
function G_ASYNC_INITABLE(obj: Pointer): PGAsyncInitable;
function G_IS_ASYNC_INITABLE(obj: Pointer): Tgboolean;
function G_ASYNC_INITABLE_GET_IFACE(obj: Pointer): PGAsyncInitableIface;
{$ENDIF read_function}


{$IFDEF read_implementation}

function G_TYPE_ASYNC_INITABLE: TGType;
begin
  G_TYPE_ASYNC_INITABLE := g_async_initable_get_type;
end;

function G_ASYNC_INITABLE(obj: Pointer): PGAsyncInitable;
begin
  Result := PGAsyncInitable(g_type_check_instance_cast(obj, G_TYPE_ASYNC_INITABLE));
end;

function G_IS_ASYNC_INITABLE(obj: Pointer): Tgboolean;
begin
  Result := g_type_check_instance_is_a(obj, G_TYPE_ASYNC_INITABLE);
end;

function G_ASYNC_INITABLE_GET_IFACE(obj: Pointer): PGAsyncInitableIface;
begin
  Result := g_type_interface_peek(obj, G_TYPE_ASYNC_INITABLE);
end;


function G_TYPE_IS_ASYNC_INITABLE(_type: TGType): boolean;
begin
  G_TYPE_IS_ASYNC_INITABLE := g_type_is_a(_type, G_TYPE_ASYNC_INITABLE);
end;


{$ENDIF read_implementation}
