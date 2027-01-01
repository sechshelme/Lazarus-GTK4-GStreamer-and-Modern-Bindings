{$IFDEF read_interface}

type
  PAdwLayoutSlot = ^TAdwLayoutSlot;
  TAdwLayoutSlot = record
    parent_instance: TGtkWidget;
  end;

  PAdwLayoutSlotClass = ^TAdwLayoutSlotClass;
  TAdwLayoutSlotClass = record
    parent_class: TGtkWidgetClass;
  end;

function adw_layout_slot_get_type: TGType; cdecl; external libadwaita;
function adw_layout_slot_new(id: Pchar): PGtkWidget; cdecl; external libadwaita;
function adw_layout_slot_get_slot_id(self: PAdwLayoutSlot): Pchar; cdecl; external libadwaita;

// === Konventiert am: 1-1-27 15:56:00 ===

function ADW_TYPE_LAYOUT_SLOT: TGType;
function ADW_LAYOUT_SLOT(obj: Pointer): PAdwLayoutSlot;
function ADW_LAYOUT_SLOT_CLASS(klass: Pointer): PAdwLayoutSlotClass;
function ADW_IS_LAYOUT_SLOT(obj: Pointer): Tgboolean;
function ADW_IS_LAYOUT_SLOT_CLASS(klass: Pointer): Tgboolean;
function ADW_LAYOUT_SLOT_GET_CLASS(obj: Pointer): PAdwLayoutSlotClass;

{$ENDIF read_interface}


{$IFDEF read_implementation}

function ADW_TYPE_LAYOUT_SLOT: TGType;
begin
  ADW_TYPE_LAYOUT_SLOT := adw_layout_slot_get_type;
end;

function ADW_LAYOUT_SLOT(obj: Pointer): PAdwLayoutSlot;
begin
  Result := PAdwLayoutSlot(g_type_check_instance_cast(obj, ADW_TYPE_LAYOUT_SLOT));
end;

function ADW_LAYOUT_SLOT_CLASS(klass: Pointer): PAdwLayoutSlotClass;
begin
  Result := PAdwLayoutSlotClass(g_type_check_class_cast(klass, ADW_TYPE_LAYOUT_SLOT));
end;

function ADW_IS_LAYOUT_SLOT(obj: Pointer): Tgboolean;
begin
  Result := g_type_check_instance_is_a(obj, ADW_TYPE_LAYOUT_SLOT);
end;

function ADW_IS_LAYOUT_SLOT_CLASS(klass: Pointer): Tgboolean;
begin
  Result := g_type_check_class_is_a(klass, ADW_TYPE_LAYOUT_SLOT);
end;

function ADW_LAYOUT_SLOT_GET_CLASS(obj: Pointer): PAdwLayoutSlotClass;
begin
  Result := PAdwLayoutSlotClass(PGTypeInstance(obj)^.g_class);
end;

{$ENDIF read_implementation}
