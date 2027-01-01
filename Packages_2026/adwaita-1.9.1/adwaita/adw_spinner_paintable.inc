{$IFDEF read_interface}

type
  PAdwSpinnerPaintable = ^TAdwSpinnerPaintable;
  TAdwSpinnerPaintable = record
    parent_instance: TGObject;
  end;

  PAdwSpinnerPaintableClass = ^TAdwSpinnerPaintableClass;
  TAdwSpinnerPaintableClass = record
    parent_class: TGObjectClass;
  end;

function adw_spinner_paintable_get_type: TGType; cdecl; external libadwaita;
function adw_spinner_paintable_new(widget: PGtkWidget): PAdwSpinnerPaintable; cdecl; external libadwaita;
function adw_spinner_paintable_get_widget(self: PAdwSpinnerPaintable): PGtkWidget; cdecl; external libadwaita;
procedure adw_spinner_paintable_set_widget(self: PAdwSpinnerPaintable; widget: PGtkWidget); cdecl; external libadwaita;

// === Konventiert am: 1-1-27 16:00:00 ===

function ADW_TYPE_SPINNER_PAINTABLE: TGType;
function ADW_SPINNER_PAINTABLE(obj: Pointer): PAdwSpinnerPaintable;
function ADW_SPINNER_PAINTABLE_CLASS(klass: Pointer): PAdwSpinnerPaintableClass;
function ADW_IS_SPINNER_PAINTABLE(obj: Pointer): Tgboolean;
function ADW_IS_SPINNER_PAINTABLE_CLASS(klass: Pointer): Tgboolean;
function ADW_SPINNER_PAINTABLE_GET_CLASS(obj: Pointer): PAdwSpinnerPaintableClass;

{$ENDIF read_interface}


{$IFDEF read_implementation}

function ADW_TYPE_SPINNER_PAINTABLE: TGType;
begin
  ADW_TYPE_SPINNER_PAINTABLE := adw_spinner_paintable_get_type;
end;

function ADW_SPINNER_PAINTABLE(obj: Pointer): PAdwSpinnerPaintable;
begin
  Result := PAdwSpinnerPaintable(g_type_check_instance_cast(obj, ADW_TYPE_SPINNER_PAINTABLE));
end;

function ADW_SPINNER_PAINTABLE_CLASS(klass: Pointer): PAdwSpinnerPaintableClass;
begin
  Result := PAdwSpinnerPaintableClass(g_type_check_class_cast(klass, ADW_TYPE_SPINNER_PAINTABLE));
end;

function ADW_IS_SPINNER_PAINTABLE(obj: Pointer): Tgboolean;
begin
  Result := g_type_check_instance_is_a(obj, ADW_TYPE_SPINNER_PAINTABLE);
end;

function ADW_IS_SPINNER_PAINTABLE_CLASS(klass: Pointer): Tgboolean;
begin
  Result := g_type_check_class_is_a(klass, ADW_TYPE_SPINNER_PAINTABLE);
end;

function ADW_SPINNER_PAINTABLE_GET_CLASS(obj: Pointer): PAdwSpinnerPaintableClass;
begin
  Result := PAdwSpinnerPaintableClass(PGTypeInstance(obj)^.g_class);
end;

{$ENDIF read_implementation}
