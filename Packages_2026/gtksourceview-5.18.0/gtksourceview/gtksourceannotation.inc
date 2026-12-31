{$IFDEF read_interface}

type
  PGtkSourceAnnotationStyle = ^TGtkSourceAnnotationStyle;
  TGtkSourceAnnotationStyle = longint;

const
  GTK_SOURCE_ANNOTATION_STYLE_NONE = 0;
  GTK_SOURCE_ANNOTATION_STYLE_WARNING = 1;
  GTK_SOURCE_ANNOTATION_STYLE_ERROR = 2;
  GTK_SOURCE_ANNOTATION_STYLE_ACCENT = 3;

type
  TGtkSourceAnnotationClass = record
    parent_class: TGObjectClass;
  end;
  PGtkSourceAnnotationClass = ^TGtkSourceAnnotationClass;

function gtk_source_annotation_get_type: TGType; cdecl; external libgtksourceview5;
function gtk_source_annotation_new(description: PChar; icon: PGIcon; line: LongInt; style: TGtkSourceAnnotationStyle): PGtkSourceAnnotation; cdecl; external libgtksourceview5;
function gtk_source_annotation_get_description(self: PGtkSourceAnnotation): PChar; cdecl; external libgtksourceview5;
function gtk_source_annotation_get_icon(self: PGtkSourceAnnotation): PGIcon; cdecl; external libgtksourceview5;
function gtk_source_annotation_get_line(self: PGtkSourceAnnotation): LongInt; cdecl; external libgtksourceview5;
function gtk_source_annotation_get_style(self: PGtkSourceAnnotation): TGtkSourceAnnotationStyle; cdecl; external libgtksourceview5;

// === Konventiert am: 31-12-26 20:09:00 ===

function GTK_SOURCE_TYPE_ANNOTATION: TGType;
function GTK_SOURCE_ANNOTATION(obj: Pointer): PGtkSourceAnnotation;
function GTK_SOURCE_IS_ANNOTATION(obj: Pointer): Tgboolean;

{$ENDIF read_interface}


{$IFDEF read_implementation}

function GTK_SOURCE_TYPE_ANNOTATION: TGType;
begin
  GTK_SOURCE_TYPE_ANNOTATION := gtk_source_annotation_get_type;
end;

function GTK_SOURCE_ANNOTATION(obj: Pointer): PGtkSourceAnnotation;
begin
  Result := PGtkSourceAnnotation(g_type_check_instance_cast(obj, GTK_SOURCE_TYPE_ANNOTATION));
end;

function GTK_SOURCE_IS_ANNOTATION(obj: Pointer): Tgboolean;
begin
  Result := g_type_check_instance_is_a(obj, GTK_SOURCE_TYPE_ANNOTATION);
end;

{$ENDIF read_implementation}
