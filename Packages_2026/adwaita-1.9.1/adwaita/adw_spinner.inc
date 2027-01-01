{$IFDEF read_interface}

type
  PAdwSpinner = ^TAdwSpinner;
  TAdwSpinner = record
    parent_instance: TGtkWidget;
  end;

  PAdwSpinnerClass = ^TAdwSpinnerClass;
  TAdwSpinnerClass = record
    parent_class: TGtkWidgetClass;
  end;

function adw_spinner_get_type: TGType; cdecl; external libadwaita;
function adw_spinner_new: PGtkWidget; cdecl; external libadwaita;

// === Konventiert am: 1-1-27 16:00:00 ===

function ADW_TYPE_SPINNER: TGType;
function ADW_SPINNER(obj: Pointer): PAdwSpinner;
function ADW_SPINNER_CLASS(klass: Pointer): PAdwSpinnerClass;
function ADW_IS_SPINNER(obj: Pointer): Tgboolean;
function ADW_IS_SPINNER_CLASS(klass: Pointer): Tgboolean;
function ADW_SPINNER_GET_CLASS(obj: Pointer): PAdwSpinnerClass;

{$ENDIF read_interface}


{$IFDEF read_implementation}

function ADW_TYPE_SPINNER: TGType;
begin
  ADW_TYPE_SPINNER := adw_spinner_get_type;
end;

function ADW_SPINNER(obj: Pointer): PAdwSpinner;
begin
  Result := PAdwSpinner(g_type_check_instance_cast(obj, ADW_TYPE_SPINNER));
end;

function ADW_SPINNER_CLASS(klass: Pointer): PAdwSpinnerClass;
begin
  Result := PAdwSpinnerClass(g_type_check_class_cast(klass, ADW_TYPE_SPINNER));
end;

function ADW_IS_SPINNER(obj: Pointer): Tgboolean;
begin
  Result := g_type_check_instance_is_a(obj, ADW_TYPE_SPINNER);
end;

function ADW_IS_SPINNER_CLASS(klass: Pointer): Tgboolean;
begin
  Result := g_type_check_class_is_a(klass, ADW_TYPE_SPINNER);
end;

function ADW_SPINNER_GET_CLASS(obj: Pointer): PAdwSpinnerClass;
begin
  Result := PAdwSpinnerClass(PGTypeInstance(obj)^.g_class);
end;

{$ENDIF read_implementation}
