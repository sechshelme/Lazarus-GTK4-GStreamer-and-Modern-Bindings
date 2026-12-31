{$IFDEF read_interface}

type
  TGtkSourceAnnotationsClass = record
    parent_class: TGObjectClass;
  end;
  PGtkSourceAnnotationsClass = ^TGtkSourceAnnotationsClass;

function gtk_source_annotations_get_type: TGType; cdecl; external libgtksourceview5;
procedure gtk_source_annotations_add_provider(self: PGtkSourceAnnotations; provider: PGtkSourceAnnotationProvider); cdecl; external libgtksourceview5;
function gtk_source_annotations_remove_provider(self: PGtkSourceAnnotations; provider: PGtkSourceAnnotationProvider): Tgboolean; cdecl; external libgtksourceview5;

// === Konventiert am: 31-12-26 20:09:00 ===

function GTK_SOURCE_TYPE_ANNOTATIONS: TGType;
function GTK_SOURCE_ANNOTATIONS(obj: Pointer): PGtkSourceAnnotations;
function GTK_SOURCE_IS_ANNOTATIONS(obj: Pointer): Tgboolean;

{$ENDIF read_interface}


{$IFDEF read_implementation}

function GTK_SOURCE_TYPE_ANNOTATIONS: TGType;
begin
  GTK_SOURCE_TYPE_ANNOTATIONS := gtk_source_annotations_get_type;
end;

function GTK_SOURCE_ANNOTATIONS(obj: Pointer): PGtkSourceAnnotations;
begin
  Result := PGtkSourceAnnotations(g_type_check_instance_cast(obj, GTK_SOURCE_TYPE_ANNOTATIONS));
end;

function GTK_SOURCE_IS_ANNOTATIONS(obj: Pointer): Tgboolean;
begin
  Result := g_type_check_instance_is_a(obj, GTK_SOURCE_TYPE_ANNOTATIONS);
end;

{$ENDIF read_implementation}
