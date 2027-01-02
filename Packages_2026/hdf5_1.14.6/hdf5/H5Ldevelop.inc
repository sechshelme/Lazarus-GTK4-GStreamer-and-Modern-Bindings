{$IFDEF read_interface}

const
  H5L_LINK_CLASS_T_VERS = 1;
  H5L_EXT_VERSION = 0;
  H5L_EXT_FLAGS_ALL = 0;

type
  TH5L_create_func_t = function(link_name: PChar; loc_group: Thid_t; lnkdata: Pointer;
    lnkdata_size: Tsize_t; lcpl_id: Thid_t): Therr_t; cdecl;
  TH5L_move_func_t = function(new_name: PChar; new_loc: Thid_t; lnkdata: Pointer;
    lnkdata_size: Tsize_t): Therr_t; cdecl;
  TH5L_copy_func_t = function(new_name: PChar; new_loc: Thid_t; lnkdata: Pointer;
    lnkdata_size: Tsize_t): Therr_t; cdecl;
  TH5L_traverse_func_t = function(link_name: PChar; cur_group: Thid_t; lnkdata: Pointer;
    lnkdata_size: Tsize_t; lapl_id: Thid_t; dxpl_id: Thid_t): Thid_t; cdecl;
  TH5L_delete_func_t = function(link_name: PChar; &file: Thid_t; lnkdata: Pointer;
    lnkdata_size: Tsize_t): Therr_t; cdecl;
  TH5L_query_func_t = function(link_name: PChar; lnkdata: Pointer; lnkdata_size: Tsize_t;
    buf: Pointer; buf_size: Tsize_t): Tssize_t; cdecl;

  PH5L_class_t = ^TH5L_class_t;
  TH5L_class_t = record
    version: LongInt;
    id: TH5L_type_t;
    comment: PChar;
    create_func: TH5L_create_func_t;
    move_func: TH5L_move_func_t;
    copy_func: TH5L_copy_func_t;
    trav_func: TH5L_traverse_func_t;
    del_func: TH5L_delete_func_t;
    query_func: TH5L_query_func_t;
  end;

function H5Lregister(cls: PH5L_class_t): Therr_t; cdecl; external libhdf5_serial;
function H5Lunregister(id: TH5L_type_t): Therr_t; cdecl; external libhdf5_serial;

// Deprecated / Kompatibilität
const
  H5L_LINK_CLASS_T_VERS_0 = 0;

type
  TH5L_traverse_0_func_t = function(link_name: PChar; cur_group: Thid_t; lnkdata: Pointer;
    lnkdata_size: Tsize_t; lapl_id: Thid_t): Thid_t; cdecl;

  PH5L_class_0_t = ^TH5L_class_0_t;
  TH5L_class_0_t = record
    version: LongInt;
    id: TH5L_type_t;
    comment: PChar;
    create_func: TH5L_create_func_t;
    move_func: TH5L_move_func_t;
    copy_func: TH5L_copy_func_t;
    trav_func: TH5L_traverse_0_func_t;
    del_func: TH5L_delete_func_t;
    query_func: TH5L_query_func_t;
  end;

{$ENDIF read_interface}

{$IFDEF read_implementation}

{$ENDIF read_implementation}
