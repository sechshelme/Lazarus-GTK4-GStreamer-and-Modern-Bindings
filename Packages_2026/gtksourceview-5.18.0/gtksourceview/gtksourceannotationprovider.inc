{$IFDEF read_interface}

type
  TGtkSourceAnnotationProviderClass = record
    parent_class: TGObjectClass;
    populate_hover_async: procedure(self: PGtkSourceAnnotationProvider; annotation: PGtkSourceAnnotation; display: PGtkSourceHoverDisplay; cancellable: PGCancellable; callback: TGAsyncReadyCallback; user_data: Tgpointer); cdecl;
    populate_hover_finish: function(self: PGtkSourceAnnotationProvider; result: PGAsyncResult; error: PPGError): Tgboolean; cdecl;
  end;
  PGtkSourceAnnotationProviderClass = ^TGtkSourceAnnotationProviderClass;

function gtk_source_annotation_provider_get_type: TGType; cdecl; external libgtksourceview5;
function gtk_source_annotation_provider_new: PGtkSourceAnnotationProvider; cdecl; external libgtksourceview5;
procedure gtk_source_annotation_provider_populate_hover_async(self: PGtkSourceAnnotationProvider; annotation: PGtkSourceAnnotation; display: PGtkSourceHoverDisplay; cancellable: PGCancellable; callback: TGAsyncReadyCallback; user_data: Tgpointer); cdecl; external libgtksourceview5;
function gtk_source_annotation_provider_populate_hover_finish(self: PGtkSourceAnnotationProvider; result: PGAsyncResult; error: PPGError): Tgboolean; cdecl; external libgtksourceview5;
procedure gtk_source_annotation_provider_add_annotation(self: PGtkSourceAnnotationProvider; annotation: PGtkSourceAnnotation); cdecl; external libgtksourceview5;
function gtk_source_annotation_provider_remove_annotation(self: PGtkSourceAnnotationProvider; annotation: PGtkSourceAnnotation): Tgboolean; cdecl; external libgtksourceview5;
procedure gtk_source_annotation_provider_remove_all(self: PGtkSourceAnnotationProvider); cdecl; external libgtksourceview5;

// === Konventiert am: 31-12-26 20:09:00 ===

function GTK_SOURCE_TYPE_ANNOTATION_PROVIDER: TGType;
function GTK_SOURCE_ANNOTATION_PROVIDER(obj: Pointer): PGtkSourceAnnotationProvider;
function GTK_SOURCE_ANNOTATION_PROVIDER_CLASS(klass: Pointer): PGtkSourceAnnotationProviderClass;
function GTK_SOURCE_IS_ANNOTATION_PROVIDER(obj: Pointer): Tgboolean;
function GTK_SOURCE_IS_ANNOTATION_PROVIDER_CLASS(klass: Pointer): Tgboolean;
function GTK_SOURCE_ANNOTATION_PROVIDER_GET_CLASS(obj: Pointer): PGtkSourceAnnotationProviderClass;

{$ENDIF read_interface}


{$IFDEF read_implementation}

function GTK_SOURCE_TYPE_ANNOTATION_PROVIDER: TGType;
begin
  GTK_SOURCE_TYPE_ANNOTATION_PROVIDER := gtk_source_annotation_provider_get_type;
end;

function GTK_SOURCE_ANNOTATION_PROVIDER(obj: Pointer): PGtkSourceAnnotationProvider;
begin
  Result := PGtkSourceAnnotationProvider(g_type_check_instance_cast(obj, GTK_SOURCE_TYPE_ANNOTATION_PROVIDER));
end;

function GTK_SOURCE_ANNOTATION_PROVIDER_CLASS(klass: Pointer): PGtkSourceAnnotationProviderClass;
begin
  Result := PGtkSourceAnnotationProviderClass(g_type_check_class_cast(klass, GTK_SOURCE_TYPE_ANNOTATION_PROVIDER));
end;

function GTK_SOURCE_IS_ANNOTATION_PROVIDER(obj: Pointer): Tgboolean;
begin
  Result := g_type_check_instance_is_a(obj, GTK_SOURCE_TYPE_ANNOTATION_PROVIDER);
end;

function GTK_SOURCE_IS_ANNOTATION_PROVIDER_CLASS(klass: Pointer): Tgboolean;
begin
  Result := g_type_check_class_is_a(klass, GTK_SOURCE_TYPE_ANNOTATION_PROVIDER);
end;

function GTK_SOURCE_ANNOTATION_PROVIDER_GET_CLASS(obj: Pointer): PGtkSourceAnnotationProviderClass;
begin
  Result := PGtkSourceAnnotationProviderClass(PGTypeInstance(obj)^.g_class);
end;

{$ENDIF read_implementation}
