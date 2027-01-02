{$IFDEF read_interface}

function H5VLcmp_connector_cls(cmp: PLongInt; connector_id1: Thid_t; connector_id2: Thid_t): Therr_t; cdecl; external libhdf5_serial;
function H5VLwrap_register(obj: Pointer; &type: TH5I_type_t): Thid_t; cdecl; external libhdf5_serial;
function H5VLretrieve_lib_state(state: PPointer): Therr_t; cdecl; external libhdf5_serial;
function H5VLstart_lib_state: Therr_t; cdecl; external libhdf5_serial;
function H5VLrestore_lib_state(state: Pointer): Therr_t; cdecl; external libhdf5_serial;
function H5VLfinish_lib_state: Therr_t; cdecl; external libhdf5_serial;
function H5VLfree_lib_state(state: Pointer): Therr_t; cdecl; external libhdf5_serial;

// Pass-through callbacks
function H5VLget_object(obj: Pointer; connector_id: Thid_t): Pointer; cdecl; external libhdf5_serial;
function H5VLget_wrap_ctx(obj: Pointer; connector_id: Thid_t; wrap_ctx: PPointer): Therr_t; cdecl; external libhdf5_serial;
function H5VLwrap_object(obj: Pointer; obj_type: TH5I_type_t; connector_id: Thid_t; wrap_ctx: Pointer): Pointer; cdecl; external libhdf5_serial;
function H5VLunwrap_object(obj: Pointer; connector_id: Thid_t): Pointer; cdecl; external libhdf5_serial;
function H5VLfree_wrap_ctx(wrap_ctx: Pointer; connector_id: Thid_t): Therr_t; cdecl; external libhdf5_serial;

// Public wrappers for generic callbacks
function H5VLinitialize(connector_id: Thid_t; vipl_id: Thid_t): Therr_t; cdecl; external libhdf5_serial;
function H5VLterminate(connector_id: Thid_t): Therr_t; cdecl; external libhdf5_serial;
function H5VLget_cap_flags(connector_id: Thid_t; cap_flags: PQWord): Therr_t; cdecl; external libhdf5_serial;
function H5VLget_value(connector_id: Thid_t; conn_value: PH5VL_class_value_t): Therr_t; cdecl; external libhdf5_serial;

// Public wrappers for info fields and callbacks
function H5VLcopy_connector_info(connector_id: Thid_t; dst_vol_info: PPointer; src_vol_info: Pointer): Therr_t; cdecl; external libhdf5_serial;
function H5VLcmp_connector_info(cmp: PLongInt; connector_id: Thid_t; info1: Pointer; info2: Pointer): Therr_t; cdecl; external libhdf5_serial;
function H5VLfree_connector_info(connector_id: Thid_t; vol_info: Pointer): Therr_t; cdecl; external libhdf5_serial;
function H5VLconnector_info_to_str(info: Pointer; connector_id: Thid_t; str: PPChar): Therr_t; cdecl; external libhdf5_serial;
function H5VLconnector_str_to_info(str: PChar; connector_id: Thid_t; info: PPointer): Therr_t; cdecl; external libhdf5_serial;

// Public wrappers for attribute callbacks
function H5VLattr_create(obj: Pointer; loc_params: PH5VL_loc_params_t; connector_id: Thid_t;
  attr_name: PChar; type_id: Thid_t; space_id: Thid_t; acpl_id: Thid_t;
  aapl_id: Thid_t; dxpl_id: Thid_t; req: PPointer): Pointer; cdecl; external libhdf5_serial;
function H5VLattr_open(obj: Pointer; loc_params: PH5VL_loc_params_t; connector_id: Thid_t;
  name: PChar; aapl_id: Thid_t; dxpl_id: Thid_t; req: PPointer): Pointer; cdecl; external libhdf5_serial;
function H5VLattr_read(attr: Pointer; connector_id: Thid_t; dtype_id: Thid_t; buf: Pointer; dxpl_id: Thid_t;
  req: PPointer): Therr_t; cdecl; external libhdf5_serial;
function H5VLattr_write(attr: Pointer; connector_id: Thid_t; dtype_id: Thid_t; buf: Pointer; dxpl_id: Thid_t;
  req: PPointer): Therr_t; cdecl; external libhdf5_serial;
function H5VLattr_get(obj: Pointer; connector_id: Thid_t; args: PH5VL_attr_get_args_t; dxpl_id: Thid_t;
  req: PPointer): Therr_t; cdecl; external libhdf5_serial;
function H5VLattr_specific(obj: Pointer; loc_params: PH5VL_loc_params_t; connector_id: Thid_t;
  args: PH5VL_attr_specific_args_t; dxpl_id: Thid_t; req: PPointer): Therr_t; cdecl; external libhdf5_serial;
function H5VLattr_optional(obj: Pointer; connector_id: Thid_t; args: PH5VL_optional_args_t; dxpl_id: Thid_t;
  req: PPointer): Therr_t; cdecl; external libhdf5_serial;
function H5VLattr_close(attr: Pointer; connector_id: Thid_t; dxpl_id: Thid_t; req: PPointer): Therr_t; cdecl; external libhdf5_serial;

// Public wrappers for dataset callbacks
function H5VLdataset_create(obj: Pointer; loc_params: PH5VL_loc_params_t; connector_id: Thid_t;
  name: PChar; lcpl_id: Thid_t; type_id: Thid_t; space_id: Thid_t; dcpl_id: Thid_t;
  dapl_id: Thid_t; dxpl_id: Thid_t; req: PPointer): Pointer; cdecl; external libhdf5_serial;
function H5VLdataset_open(obj: Pointer; loc_params: PH5VL_loc_params_t; connector_id: Thid_t;
  name: PChar; dapl_id: Thid_t; dxpl_id: Thid_t; req: PPointer): Pointer; cdecl; external libhdf5_serial;
function H5VLdataset_read(count: Tsize_t; dset: PPointer; connector_id: Thid_t; mem_type_id: Phid_t;
  mem_space_id: Phid_t; file_space_id: Phid_t; plist_id: Thid_t; buf: PPointer;
  req: PPointer): Therr_t; cdecl; external libhdf5_serial;
function H5VLdataset_write(count: Tsize_t; dset: PPointer; connector_id: Thid_t; mem_type_id: Phid_t;
  mem_space_id: Phid_t; file_space_id: Phid_t; plist_id: Thid_t;
  buf: PPointer; req: PPointer): Therr_t; cdecl; external libhdf5_serial;
function H5VLdataset_get(dset: Pointer; connector_id: Thid_t; args: PH5VL_dataset_get_args_t; dxpl_id: Thid_t;
  req: PPointer): Therr_t; cdecl; external libhdf5_serial;
function H5VLdataset_specific(obj: Pointer; connector_id: Thid_t; args: PH5VL_dataset_specific_args_t;
  dxpl_id: Thid_t; req: PPointer): Therr_t; cdecl; external libhdf5_serial;
function H5VLdataset_optional(obj: Pointer; connector_id: Thid_t; args: PH5VL_optional_args_t; dxpl_id: Thid_t;
  req: PPointer): Therr_t; cdecl; external libhdf5_serial;
function H5VLdataset_close(dset: Pointer; connector_id: Thid_t; dxpl_id: Thid_t; req: PPointer): Therr_t; cdecl; external libhdf5_serial;

// Public wrappers for named datatype callbacks
function H5VLdatatype_commit(obj: Pointer; loc_params: PH5VL_loc_params_t; connector_id: Thid_t;
  name: PChar; type_id: Thid_t; lcpl_id: Thid_t; tcpl_id: Thid_t; tapl_id: Thid_t;
  dxpl_id: Thid_t; req: PPointer): Pointer; cdecl; external libhdf5_serial;
function H5VLdatatype_open(obj: Pointer; loc_params: PH5VL_loc_params_t; connector_id: Thid_t;
  name: PChar; tapl_id: Thid_t; dxpl_id: Thid_t; req: PPointer): Pointer; cdecl; external libhdf5_serial;
function H5VLdatatype_get(dt: Pointer; connector_id: Thid_t; args: PH5VL_datatype_get_args_t; dxpl_id: Thid_t;
  req: PPointer): Therr_t; cdecl; external libhdf5_serial;
function H5VLdatatype_specific(obj: Pointer; connector_id: Thid_t; args: PH5VL_datatype_specific_args_t;
  dxpl_id: Thid_t; req: PPointer): Therr_t; cdecl; external libhdf5_serial;
function H5VLdatatype_optional(obj: Pointer; connector_id: Thid_t; args: PH5VL_optional_args_t; dxpl_id: Thid_t;
  req: PPointer): Therr_t; cdecl; external libhdf5_serial;
function H5VLdatatype_close(dt: Pointer; connector_id: Thid_t; dxpl_id: Thid_t; req: PPointer): Therr_t; cdecl; external libhdf5_serial;

// Public wrappers for file callbacks
function H5VLfile_create(name: PChar; flags: DWord; fcpl_id: Thid_t; fapl_id: Thid_t; dxpl_id: Thid_t;
  req: PPointer): Pointer; cdecl; external libhdf5_serial;
function H5VLfile_open(name: PChar; flags: DWord; fapl_id: Thid_t; dxpl_id: Thid_t; req: PPointer): Pointer; cdecl; external libhdf5_serial;
function H5VLfile_get(file_: Pointer; connector_id: Thid_t; args: PH5VL_file_get_args_t; dxpl_id: Thid_t;
  req: PPointer): Therr_t; cdecl; external libhdf5_serial;
function H5VLfile_specific(obj: Pointer; connector_id: Thid_t; args: PH5VL_file_specific_args_t; dxpl_id: Thid_t;
  req: PPointer): Therr_t; cdecl; external libhdf5_serial;
function H5VLfile_optional(obj: Pointer; connector_id: Thid_t; args: PH5VL_optional_args_t; dxpl_id: Thid_t;
  req: PPointer): Therr_t; cdecl; external libhdf5_serial;
function H5VLfile_close(file_: Pointer; connector_id: Thid_t; dxpl_id: Thid_t; req: PPointer): Therr_t; cdecl; external libhdf5_serial;

// Public wrappers for group callbacks
function H5VLgroup_create(obj: Pointer; loc_params: PH5VL_loc_params_t; connector_id: Thid_t;
  name: PChar; lcpl_id: Thid_t; gcpl_id: Thid_t; gapl_id: Thid_t; dxpl_id: Thid_t;
  req: PPointer): Pointer; cdecl; external libhdf5_serial;
function H5VLgroup_open(obj: Pointer; loc_params: PH5VL_loc_params_t; connector_id: Thid_t;
  name: PChar; gapl_id: Thid_t; dxpl_id: Thid_t; req: PPointer): Pointer; cdecl; external libhdf5_serial;
function H5VLgroup_get(obj: Pointer; connector_id: Thid_t; args: PH5VL_group_get_args_t; dxpl_id: Thid_t;
  req: PPointer): Therr_t; cdecl; external libhdf5_serial;
function H5VLgroup_specific(obj: Pointer; connector_id: Thid_t; args: PH5VL_group_specific_args_t;
  dxpl_id: Thid_t; req: PPointer): Therr_t; cdecl; external libhdf5_serial;
function H5VLgroup_optional(obj: Pointer; connector_id: Thid_t; args: PH5VL_optional_args_t; dxpl_id: Thid_t;
  req: PPointer): Therr_t; cdecl; external libhdf5_serial;
function H5VLgroup_close(grp: Pointer; connector_id: Thid_t; dxpl_id: Thid_t; req: PPointer): Therr_t; cdecl; external libhdf5_serial;

// Public wrappers for link callbacks
function H5VLlink_create(args: PH5VL_link_create_args_t; obj: Pointer; loc_params: PH5VL_loc_params_t;
  connector_id: Thid_t; lcpl_id: Thid_t; lapl_id: Thid_t; dxpl_id: Thid_t; req: PPointer): Therr_t; cdecl; external libhdf5_serial;
function H5VLlink_copy(src_obj: Pointer; loc_params1: PH5VL_loc_params_t; dst_obj: Pointer;
  loc_params2: PH5VL_loc_params_t; connector_id: Thid_t; lcpl_id: Thid_t;
  lapl_id: Thid_t; dxpl_id: Thid_t; req: PPointer): Therr_t; cdecl; external libhdf5_serial;
function H5VLlink_move(src_obj: Pointer; loc_params1: PH5VL_loc_params_t; dst_obj: Pointer;
  loc_params2: PH5VL_loc_params_t; connector_id: Thid_t; lcpl_id: Thid_t;
  lapl_id: Thid_t; dxpl_id: Thid_t; req: PPointer): Therr_t; cdecl; external libhdf5_serial;
function H5VLlink_get(obj: Pointer; loc_params: PH5VL_loc_params_t; connector_id: Thid_t;
  args: PH5VL_link_get_args_t; dxpl_id: Thid_t; req: PPointer): Therr_t; cdecl; external libhdf5_serial;
function H5VLlink_specific(obj: Pointer; loc_params: PH5VL_loc_params_t; connector_id: Thid_t;
  args: PH5VL_link_specific_args_t; dxpl_id: Thid_t; req: PPointer): Therr_t; cdecl; external libhdf5_serial;
function H5VLlink_optional(obj: Pointer; loc_params: PH5VL_loc_params_t; connector_id: Thid_t;
  args: PH5VL_optional_args_t; dxpl_id: Thid_t; req: PPointer): Therr_t; cdecl; external libhdf5_serial;

// Public wrappers for object callbacks
function H5VLobject_open(obj: Pointer; loc_params: PH5VL_loc_params_t; connector_id: Thid_t;
  opened_type: PH5I_type_t; dxpl_id: Thid_t; req: PPointer): Pointer; cdecl; external libhdf5_serial;
function H5VLobject_copy(src_obj: Pointer; loc_params1: PH5VL_loc_params_t; src_name: PChar;
  dst_obj: Pointer; loc_params2: PH5VL_loc_params_t; dst_name: PChar;
  connector_id: Thid_t; ocpypl_id: Thid_t; lcpl_id: Thid_t; dxpl_id: Thid_t; req: PPointer): Therr_t; cdecl; external libhdf5_serial;
function H5VLobject_get(obj: Pointer; loc_params: PH5VL_loc_params_t; connector_id: Thid_t;
  args: PH5VL_object_get_args_t; dxpl_id: Thid_t; req: PPointer): Therr_t; cdecl; external libhdf5_serial;
function H5VLobject_specific(obj: Pointer; loc_params: PH5VL_loc_params_t; connector_id: Thid_t;
  args: PH5VL_object_specific_args_t; dxpl_id: Thid_t; req: PPointer): Therr_t; cdecl; external libhdf5_serial;
function H5VLobject_optional(obj: Pointer; loc_params: PH5VL_loc_params_t; connector_id: Thid_t;
  args: PH5VL_optional_args_t; dxpl_id: Thid_t; req: PPointer): Therr_t; cdecl; external libhdf5_serial;

// Public wrappers for connector/container introspection callbacks
function H5VLintrospect_get_conn_cls(obj: Pointer; connector_id: Thid_t; lvl: TH5VL_get_conn_lvl_t;
  conn_cls: PPH5VL_class_t): Therr_t; cdecl; external libhdf5_serial;
function H5VLintrospect_get_cap_flags(info: Pointer; connector_id: Thid_t; cap_flags: PQWord): Therr_t; cdecl; external libhdf5_serial;
function H5VLintrospect_opt_query(obj: Pointer; connector_id: Thid_t; subcls: TH5VL_subclass_t; opt_type: LongInt;
  flags: PQWord): Therr_t; cdecl; external libhdf5_serial;

// Public wrappers for asynchronous request callbacks
function H5VLrequest_wait(req: Pointer; connector_id: Thid_t; timeout: QWord;
  status: PH5VL_request_status_t): Therr_t; cdecl; external libhdf5_serial;
function H5VLrequest_notify(req: Pointer; connector_id: Thid_t; cb: TH5VL_request_notify_t; ctx: Pointer): Therr_t; cdecl; external libhdf5_serial;
function H5VLrequest_cancel(req: Pointer; connector_id: Thid_t; status: PH5VL_request_status_t): Therr_t; cdecl; external libhdf5_serial;
function H5VLrequest_specific(req: Pointer; connector_id: Thid_t; args: PH5VL_request_specific_args_t): Therr_t; cdecl; external libhdf5_serial;
function H5VLrequest_optional(req: Pointer; connector_id: Thid_t; args: PH5VL_optional_args_t): Therr_t; cdecl; external libhdf5_serial;
function H5VLrequest_free(req: Pointer; connector_id: Thid_t): Therr_t; cdecl; external libhdf5_serial;

// Public wrappers for blob callbacks
function H5VLblob_put(obj: Pointer; connector_id: Thid_t; buf: Pointer; size: Tsize_t; blob_id: Pointer;
  ctx: Pointer): Therr_t; cdecl; external libhdf5_serial;
function H5VLblob_get(obj: Pointer; connector_id: Thid_t; blob_id: Pointer; buf: Pointer; size: Tsize_t;
  ctx: Pointer): Therr_t; cdecl; external libhdf5_serial;
function H5VLblob_specific(obj: Pointer; connector_id: Thid_t; blob_id: Pointer;
  args: PH5VL_blob_specific_args_t): Therr_t; cdecl; external libhdf5_serial;
function H5VLblob_optional(obj: Pointer; connector_id: Thid_t; blob_id: Pointer; args: PH5VL_optional_args_t): Therr_t; cdecl; external libhdf5_serial;

// Public wrappers for token callbacks
function H5VLtoken_cmp(obj: Pointer; connector_id: Thid_t; token1: PH5O_token_t;
  token2: PH5O_token_t; cmp_value: PLongInt): Therr_t; cdecl; external libhdf5_serial;
function H5VLtoken_to_str(obj: Pointer; obj_type: TH5I_type_t; connector_id: Thid_t; token: PH5O_token_t;
  token_str: PPChar): Therr_t; cdecl; external libhdf5_serial;
function H5VLtoken_from_str(obj: Pointer; obj_type: TH5I_type_t; connector_id: Thid_t; token_str: PChar;
  token: PH5O_token_t): Therr_t; cdecl; external libhdf5_serial;

// Public wrappers for generic 'optional' callback
function H5VLoptional(obj: Pointer; connector_id: Thid_t; args: PH5VL_optional_args_t; dxpl_id: Thid_t;
  req: PPointer): Therr_t; cdecl; external libhdf5_serial;

{$ENDIF read_interface}

{$IFDEF read_implementation}

{$ENDIF read_implementation}
