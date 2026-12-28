{$IFDEF read_struct}
type
  TFwupdJcatItem = record
    parent_instance: TGObject;
  end;
  PFwupdJcatItem = ^TFwupdJcatItem;

  TFwupdJcatItemClass = record
    parent_class: TGObjectClass;
  end;
  PFwupdJcatItemClass = ^TFwupdJcatItemClass;
{$ENDIF read_struct}

{$IFDEF read_function}
function fwupd_jcat_item_get_type: TGType; cdecl; external libfwupd;
function fwupd_jcat_item_new(id: Pgchar): PFwupdJcatItem; cdecl; external libfwupd;
function fwupd_jcat_item_get_blobs(self: PFwupdJcatItem): PGPtrArray; cdecl; external libfwupd;
function fwupd_jcat_item_get_blobs_by_kind(self: PFwupdJcatItem; kind: TFwupdJcatBlobKind): PGPtrArray; cdecl; external libfwupd;
function fwupd_jcat_item_get_blob_by_kind(self: PFwupdJcatItem; kind: TFwupdJcatBlobKind; error: PPGError): PFwupdJcatBlob; cdecl; external libfwupd;
procedure fwupd_jcat_item_add_blob(self: PFwupdJcatItem; blob: PFwupdJcatBlob); cdecl; external libfwupd;
function fwupd_jcat_item_get_id(self: PFwupdJcatItem): Pgchar; cdecl; external libfwupd;
function fwupd_jcat_item_get_id_safe(self: PFwupdJcatItem; error: PPGError): Pgchar; cdecl; external libfwupd;
procedure fwupd_jcat_item_add_alias_id(self: PFwupdJcatItem; id: Pgchar); cdecl; external libfwupd;
procedure fwupd_jcat_item_remove_alias_id(self: PFwupdJcatItem; id: Pgchar); cdecl; external libfwupd;
function fwupd_jcat_item_get_alias_ids(self: PFwupdJcatItem): PGPtrArray; cdecl; external libfwupd;
function fwupd_jcat_item_has_target(self: PFwupdJcatItem): Tgboolean; cdecl; external libfwupd;

function FWUPD_TYPE_JCAT_ITEM: TGType;
function FWUPD_JCAT_ITEM(obj: Pointer): PFwupdJcatItem;
function FWUPD_IS_JCAT_ITEM(obj: Pointer): Tgboolean;
{$ENDIF read_function}

{$IFDEF read_implementation}
function FWUPD_TYPE_JCAT_ITEM: TGType;
begin
  Result := fwupd_jcat_item_get_type;
end;

function FWUPD_JCAT_ITEM(obj: Pointer): PFwupdJcatItem;
begin
  Result := PFwupdJcatItem(g_type_check_instance_cast(obj, FWUPD_TYPE_JCAT_ITEM));
end;

function FWUPD_IS_JCAT_ITEM(obj: Pointer): Tgboolean;
begin
  Result := g_type_check_instance_is_a(obj, FWUPD_TYPE_JCAT_ITEM);
end;
{$ENDIF read_implementation}
