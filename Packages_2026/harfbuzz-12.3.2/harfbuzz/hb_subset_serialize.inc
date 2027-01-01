{$IFDEF read_interface}

type
  Thb_subset_serialize_link_t = record
    width: dword;
    position: dword;
    objidx: dword;
  end;
  Phb_subset_serialize_link_t = ^Thb_subset_serialize_link_t;

  Thb_subset_serialize_object_t = record
    head: PChar;
    tail: PChar;
    num_real_links: dword;
    real_links: Phb_subset_serialize_link_t;
    num_virtual_links: dword;
    virtual_links: Phb_subset_serialize_link_t;
  end;
  Phb_subset_serialize_object_t = ^Thb_subset_serialize_object_t;

function hb_subset_serialize_or_fail(table_tag: Thb_tag_t; hb_objects: Phb_subset_serialize_object_t;
  num_hb_objs: dword): Phb_blob_t; cdecl; external libharfbuzzsubset;

{$ENDIF read_interface}


{$IFDEF read_implementation}



{$ENDIF read_implementation}

