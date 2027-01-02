{$IFDEF read_interface}

const
  H5VL_CONTAINER_INFO_VERSION = $01;
  H5VL_MAX_BLOB_ID_SIZE = 16;
  H5VL_RESERVED_NATIVE_OPTIONAL = 1024;

type
  PH5VL_loc_type_t = ^TH5VL_loc_type_t;
  TH5VL_loc_type_t = LongInt;

const
  H5VL_OBJECT_BY_SELF = 0;
  H5VL_OBJECT_BY_NAME = 1;
  H5VL_OBJECT_BY_IDX = 2;
  H5VL_OBJECT_BY_TOKEN = 3;

type
  PH5VL_loc_by_name_t = ^TH5VL_loc_by_name_t;
  TH5VL_loc_by_name_t = record
    name: PChar;
    lapl_id: Thid_t;
  end;

  PH5VL_loc_by_idx_t = ^TH5VL_loc_by_idx_t;
  TH5VL_loc_by_idx_t = record
    name: PChar;
    idx_type: TH5_index_t;
    order: TH5_iter_order_t;
    n: Thsize_t;
    lapl_id: Thid_t;
  end;

  PH5VL_loc_by_token_t = ^TH5VL_loc_by_token_t;
  TH5VL_loc_by_token_t = record
    token: PH5O_token_t;
  end;

  PH5VL_loc_params_t = ^TH5VL_loc_params_t;
  TH5VL_loc_params_t = record
    obj_type: TH5I_type_t;
    &type: TH5VL_loc_type_t;
    loc_data: record
      case Integer of
        0: (loc_by_token: TH5VL_loc_by_token_t);
        1: (loc_by_name: TH5VL_loc_by_name_t);
        2: (loc_by_idx: TH5VL_loc_by_idx_t);
    end;
  end;

  PH5VL_optional_args_t = ^TH5VL_optional_args_t;
  TH5VL_optional_args_t = record
    op_type: LongInt;
    args: Pointer;
  end;

  PH5VL_attr_get_t = ^TH5VL_attr_get_t;
  TH5VL_attr_get_t = LongInt;

const
  H5VL_ATTR_GET_ACPL = 0;
  H5VL_ATTR_GET_INFO = 1;
  H5VL_ATTR_GET_NAME = 2;
  H5VL_ATTR_GET_SPACE = 3;
  H5VL_ATTR_GET_STORAGE_SIZE = 4;
  H5VL_ATTR_GET_TYPE = 5;

type
  PH5VL_attr_get_name_args_t = ^TH5VL_attr_get_name_args_t;
  TH5VL_attr_get_name_args_t = record
    loc_params: TH5VL_loc_params_t;
    buf_size: Tsize_t;
    buf: PChar;
    attr_name_len: Psize_t;
  end;

  PH5VL_attr_get_info_args_t = ^TH5VL_attr_get_info_args_t;
  TH5VL_attr_get_info_args_t = record
    loc_params: TH5VL_loc_params_t;
    attr_name: PChar;
    ainfo: PH5A_info_t;
  end;

  PH5VL_attr_get_args_t = ^TH5VL_attr_get_args_t;
  TH5VL_attr_get_args_t = record
    op_type: TH5VL_attr_get_t;
    args: record
      case Integer of
        0: (get_acpl: record
              acpl_id: Thid_t;
            end);
        1: (get_info: TH5VL_attr_get_info_args_t);
        2: (get_name: TH5VL_attr_get_name_args_t);
        3: (get_space: record
              space_id: Thid_t;
            end);
        4: (get_storage_size: record
              data_size: Phsize_t;
            end);
        5: (get_type: record
              type_id: Thid_t;
            end);
    end;
  end;

  PH5VL_attr_specific_t = ^TH5VL_attr_specific_t;
  TH5VL_attr_specific_t = LongInt;

const
  H5VL_ATTR_DELETE = 0;
  H5VL_ATTR_DELETE_BY_IDX = 1;
  H5VL_ATTR_EXISTS = 2;
  H5VL_ATTR_ITER = 3;
  H5VL_ATTR_RENAME = 4;

type
  PH5VL_attr_iterate_args_t = ^TH5VL_attr_iterate_args_t;
  TH5VL_attr_iterate_args_t = record
    idx_type: TH5_index_t;
    order: TH5_iter_order_t;
    idx: Phsize_t;
    op: TH5A_operator2_t;
    op_data: Pointer;
  end;

  PH5VL_attr_delete_by_idx_args_t = ^TH5VL_attr_delete_by_idx_args_t;
  TH5VL_attr_delete_by_idx_args_t = record
    idx_type: TH5_index_t;
    order: TH5_iter_order_t;
    n: Thsize_t;
  end;

  PH5VL_attr_specific_args_t = ^TH5VL_attr_specific_args_t;
  TH5VL_attr_specific_args_t = record
    op_type: TH5VL_attr_specific_t;
    args: record
      case Integer of
        0: (del: record
              name: PChar;
            end);
        1: (delete_by_idx: TH5VL_attr_delete_by_idx_args_t);
        2: (exists: record
              name: PChar;
              exists: Phbool_t;
            end);
        3: (iterate: TH5VL_attr_iterate_args_t);
        4: (rename: record
              old_name: PChar;
              new_name: PChar;
            end);
    end;
  end;

  PH5VL_attr_optional_t = ^TH5VL_attr_optional_t;
  TH5VL_attr_optional_t = LongInt;

  PH5VL_dataset_get_t = ^TH5VL_dataset_get_t;
  TH5VL_dataset_get_t = LongInt;

const
  H5VL_DATASET_GET_DAPL = 0;
  H5VL_DATASET_GET_DCPL = 1;
  H5VL_DATASET_GET_SPACE = 2;
  H5VL_DATASET_GET_SPACE_STATUS = 3;
  H5VL_DATASET_GET_STORAGE_SIZE = 4;
  H5VL_DATASET_GET_TYPE = 5;

type
  PH5VL_dataset_get_args_t = ^TH5VL_dataset_get_args_t;
  TH5VL_dataset_get_args_t = record
    op_type: TH5VL_dataset_get_t;
    args: record
      case Integer of
        0: (get_dapl: record
              dapl_id: Thid_t;
            end);
        1: (get_dcpl: record
              dcpl_id: Thid_t;
            end);
        2: (get_space: record
              space_id: Thid_t;
            end);
        3: (get_space_status: record
              status: PH5D_space_status_t;
            end);
        4: (get_storage_size: record
              storage_size: Phsize_t;
            end);
        5: (get_type: record
              type_id: Thid_t;
            end);
    end;
  end;

  PH5VL_dataset_specific_t = ^TH5VL_dataset_specific_t;
  TH5VL_dataset_specific_t = LongInt;

const
  H5VL_DATASET_SET_EXTENT = 0;
  H5VL_DATASET_FLUSH = 1;
  H5VL_DATASET_REFRESH = 2;

type
  PH5VL_dataset_specific_args_t = ^TH5VL_dataset_specific_args_t;
  TH5VL_dataset_specific_args_t = record
    op_type: TH5VL_dataset_specific_t;
    args: record
      case Integer of
        0: (set_extent: record
              size: Phsize_t;
            end);
        1: (flush: record
              dset_id: Thid_t;
            end);
        2: (refresh: record
              dset_id: Thid_t;
            end);
    end;
  end;

  PH5VL_dataset_optional_t = ^TH5VL_dataset_optional_t;
  TH5VL_dataset_optional_t = LongInt;

  PH5VL_datatype_get_t = ^TH5VL_datatype_get_t;
  TH5VL_datatype_get_t = LongInt;

const
  H5VL_DATATYPE_GET_BINARY_SIZE = 0;
  H5VL_DATATYPE_GET_BINARY = 1;
  H5VL_DATATYPE_GET_TCPL = 2;

type
  PH5VL_datatype_get_args_t = ^TH5VL_datatype_get_args_t;
  TH5VL_datatype_get_args_t = record
    op_type: TH5VL_datatype_get_t;
    args: record
      case Integer of
        0: (get_binary_size: record
              size: Psize_t;
            end);
        1: (get_binary: record
              buf: Pointer;
              buf_size: Tsize_t;
            end);
        2: (get_tcpl: record
              tcpl_id: Thid_t;
            end);
    end;
  end;

  PH5VL_datatype_specific_t = ^TH5VL_datatype_specific_t;
  TH5VL_datatype_specific_t = LongInt;

const
  H5VL_DATATYPE_FLUSH = 0;
  H5VL_DATATYPE_REFRESH = 1;

type
  PH5VL_datatype_specific_args_t = ^TH5VL_datatype_specific_args_t;
  TH5VL_datatype_specific_args_t = record
    op_type: TH5VL_datatype_specific_t;
    args: record
      case Integer of
        0: (flush: record
              type_id: Thid_t;
            end);
        1: (refresh: record
              type_id: Thid_t;
            end);
    end;
  end;

  PH5VL_datatype_optional_t = ^TH5VL_datatype_optional_t;
  TH5VL_datatype_optional_t = LongInt;

  PH5VL_file_cont_info_t = ^TH5VL_file_cont_info_t;
  TH5VL_file_cont_info_t = record
    version: DWord;
    feature_flags: QWord;
    token_size: Tsize_t;
    blob_id_size: Tsize_t;
  end;

  PH5VL_file_get_t = ^TH5VL_file_get_t;
  TH5VL_file_get_t = LongInt;

const
  H5VL_FILE_GET_CONT_INFO = 0;
  H5VL_FILE_GET_FAPL = 1;
  H5VL_FILE_GET_FCPL = 2;
  H5VL_FILE_GET_FILENO = 3;
  H5VL_FILE_GET_INTENT = 4;
  H5VL_FILE_GET_NAME = 5;
  H5VL_FILE_GET_OBJ_COUNT = 6;
  H5VL_FILE_GET_OBJ_IDS = 7;

type
  PH5VL_file_get_name_args_t = ^TH5VL_file_get_name_args_t;
  TH5VL_file_get_name_args_t = record
    &type: TH5I_type_t;
    buf_size: Tsize_t;
    buf: PChar;
    file_name_len: Psize_t;
  end;

  PH5VL_file_get_obj_ids_args_t = ^TH5VL_file_get_obj_ids_args_t;
  TH5VL_file_get_obj_ids_args_t = record
    types: DWord;
    max_objs: Tsize_t;
    oid_list: Phid_t;
    count: Psize_t;
  end;

  PH5VL_file_get_args_t = ^TH5VL_file_get_args_t;
  TH5VL_file_get_args_t = record
    op_type: TH5VL_file_get_t;
    args: record
      case Integer of
        0: (get_cont_info: record
              info: PH5VL_file_cont_info_t;
            end);
        1: (get_fapl: record
              fapl_id: Thid_t;
            end);
        2: (get_fcpl: record
              fcpl_id: Thid_t;
            end);
        3: (get_fileno: record
              fileno: PQWord;
            end);
        4: (get_intent: record
              flags: PDWord;
            end);
        5: (get_name: TH5VL_file_get_name_args_t);
        6: (get_obj_count: record
              types: DWord;
              count: Psize_t;
            end);
        7: (get_obj_ids: TH5VL_file_get_obj_ids_args_t);
    end;
  end;

  PH5VL_file_specific_t = ^TH5VL_file_specific_t;
  TH5VL_file_specific_t = LongInt;

const
  H5VL_FILE_FLUSH = 0;
  H5VL_FILE_REOPEN = 1;
  H5VL_FILE_IS_ACCESSIBLE = 2;
  H5VL_FILE_DELETE = 3;
  H5VL_FILE_IS_EQUAL = 4;

type
  PH5VL_file_specific_args_t = ^TH5VL_file_specific_args_t;
  TH5VL_file_specific_args_t = record
    op_type: TH5VL_file_specific_t;
    args: record
      case Integer of
        0: (flush: record
              obj_type: TH5I_type_t;
              scope: TH5F_scope_t;
            end);
        1: (reopen: record
              &file: PPointer;
            end);
        2: (is_accessible: record
              filename: PChar;
              fapl_id: Thid_t;
              accessible: Phbool_t;
            end);
        3: (del: record
              filename: PChar;
              fapl_id: Thid_t;
            end);
        4: (is_equal: record
              obj2: Pointer;
              same_file: Phbool_t;
            end);
    end;
  end;

  PH5VL_file_optional_t = ^TH5VL_file_optional_t;
  TH5VL_file_optional_t = LongInt;

  PH5VL_group_get_t = ^TH5VL_group_get_t;
  TH5VL_group_get_t = LongInt;

const
  H5VL_GROUP_GET_GCPL = 0;
  H5VL_GROUP_GET_INFO = 1;

type
  PH5VL_group_get_info_args_t = ^TH5VL_group_get_info_args_t;
  TH5VL_group_get_info_args_t = record
    loc_params: TH5VL_loc_params_t;
    ginfo: PH5G_info_t;
  end;

  PH5VL_group_get_args_t = ^TH5VL_group_get_args_t;
  TH5VL_group_get_args_t = record
    op_type: TH5VL_group_get_t;
    args: record
      case Integer of
        0: (get_gcpl: record
              gcpl_id: Thid_t;
            end);
        1: (get_info: TH5VL_group_get_info_args_t);
    end;
  end;

  PH5VL_group_specific_t = ^TH5VL_group_specific_t;
  TH5VL_group_specific_t = LongInt;

const
  H5VL_GROUP_MOUNT = 0;
  H5VL_GROUP_UNMOUNT = 1;
  H5VL_GROUP_FLUSH = 2;
  H5VL_GROUP_REFRESH = 3;

type
  PH5VL_group_spec_mount_args_t = ^TH5VL_group_spec_mount_args_t;
  TH5VL_group_spec_mount_args_t = record
    name: PChar;
    child_file: Pointer;
    fmpl_id: Thid_t;
  end;

  PH5VL_group_specific_args_t = ^TH5VL_group_specific_args_t;
  TH5VL_group_specific_args_t = record
    op_type: TH5VL_group_specific_t;
    args: record
      case Integer of
        0: (mount: TH5VL_group_spec_mount_args_t);
        1: (unmount: record
              name: PChar;
            end);
        2: (flush: record
              grp_id: Thid_t;
            end);
        3: (refresh: record
              grp_id: Thid_t;
            end);
    end;
  end;

  PH5VL_group_optional_t = ^TH5VL_group_optional_t;
  TH5VL_group_optional_t = LongInt;

  PH5VL_link_create_t = ^TH5VL_link_create_t;
  TH5VL_link_create_t = LongInt;

const
  H5VL_LINK_CREATE_HARD = 0;
  H5VL_LINK_CREATE_SOFT = 1;
  H5VL_LINK_CREATE_UD = 2;

type
  PH5VL_link_create_args_t = ^TH5VL_link_create_args_t;
  TH5VL_link_create_args_t = record
    op_type: TH5VL_link_create_t;
    args: record
      case Integer of
        0: (hard: record
              curr_obj: Pointer;
              curr_loc_params: TH5VL_loc_params_t;
            end);
        1: (soft: record
              target: PChar;
            end);
        2: (ud: record
              &type: TH5L_type_t;
              buf: Pointer;
              buf_size: Tsize_t;
            end);
    end;
  end;

  PH5VL_link_get_t = ^TH5VL_link_get_t;
  TH5VL_link_get_t = LongInt;

const
  H5VL_LINK_GET_INFO = 0;
  H5VL_LINK_GET_NAME = 1;
  H5VL_LINK_GET_VAL = 2;

type
  PH5VL_link_get_args_t = ^TH5VL_link_get_args_t;
  TH5VL_link_get_args_t = record
    op_type: TH5VL_link_get_t;
    args: record
      case Integer of
        0: (get_info: record
              linfo: PH5L_info2_t;
            end);
        1: (get_name: record
              name_size: Tsize_t;
              name: PChar;
              name_len: Psize_t;
            end);
        2: (get_val: record
              buf_size: Tsize_t;
              buf: Pointer;
            end);
    end;
  end;

  PH5VL_link_specific_t = ^TH5VL_link_specific_t;
  TH5VL_link_specific_t = LongInt;

const
  H5VL_LINK_DELETE = 0;
  H5VL_LINK_EXISTS = 1;
  H5VL_LINK_ITER = 2;

type
  PH5VL_link_iterate_args_t = ^TH5VL_link_iterate_args_t;
  TH5VL_link_iterate_args_t = record
    recursive: Thbool_t;
    idx_type: TH5_index_t;
    order: TH5_iter_order_t;
    idx_p: Phsize_t;
    op: TH5L_iterate2_t;
    op_data: Pointer;
  end;

  PH5VL_link_specific_args_t = ^TH5VL_link_specific_args_t;
  TH5VL_link_specific_args_t = record
    op_type: TH5VL_link_specific_t;
    args: record
      case Integer of
        0: (exists: record
              exists: Phbool_t;
            end);
        1: (iterate: TH5VL_link_iterate_args_t);
    end;
  end;

  PH5VL_link_optional_t = ^TH5VL_link_optional_t;
  TH5VL_link_optional_t = LongInt;

  PH5VL_object_get_t = ^TH5VL_object_get_t;
  TH5VL_object_get_t = LongInt;

const
  H5VL_OBJECT_GET_FILE = 0;
  H5VL_OBJECT_GET_NAME = 1;
  H5VL_OBJECT_GET_TYPE = 2;
  H5VL_OBJECT_GET_INFO = 3;

type
  PH5VL_object_get_args_t = ^TH5VL_object_get_args_t;
  TH5VL_object_get_args_t = record
    op_type: TH5VL_object_get_t;
    args: record
      case Integer of
        0: (get_file: record
              &file: PPointer;
            end);
        1: (get_name: record
              buf_size: Tsize_t;
              buf: PChar;
              name_len: Psize_t;
            end);
        2: (get_type: record
              obj_type: PH5O_type_t;
            end);
        3: (get_info: record
              fields: DWord;
              oinfo: PH5O_info2_t;
            end);
    end;
  end;

  PH5VL_object_specific_t = ^TH5VL_object_specific_t;
  TH5VL_object_specific_t = LongInt;

const
  H5VL_OBJECT_CHANGE_REF_COUNT = 0;
  H5VL_OBJECT_EXISTS = 1;
  H5VL_OBJECT_LOOKUP = 2;
  H5VL_OBJECT_VISIT = 3;
  H5VL_OBJECT_FLUSH = 4;
  H5VL_OBJECT_REFRESH = 5;

type
  PH5VL_object_visit_args_t = ^TH5VL_object_visit_args_t;
  TH5VL_object_visit_args_t = record
    idx_type: TH5_index_t;
    order: TH5_iter_order_t;
    fields: DWord;
    op: TH5O_iterate2_t;
    op_data: Pointer;
  end;

  PH5VL_object_specific_args_t = ^TH5VL_object_specific_args_t;
  TH5VL_object_specific_args_t = record
    op_type: TH5VL_object_specific_t;
    args: record
      case Integer of
        0: (change_rc: record
              delta: LongInt;
            end);
        1: (exists: record
              exists: Phbool_t;
            end);
        2: (lookup: record
              token_ptr: PH5O_token_t;
            end);
        3: (visit: TH5VL_object_visit_args_t);
        4: (flush: record
              obj_id: Thid_t;
            end);
        5: (refresh: record
              obj_id: Thid_t;
            end);
    end;
  end;

  PH5VL_object_optional_t = ^TH5VL_object_optional_t;
  TH5VL_object_optional_t = LongInt;

  PH5VL_request_status_t = ^TH5VL_request_status_t;
  TH5VL_request_status_t = LongInt;

const
  H5VL_REQUEST_STATUS_IN_PROGRESS = 0;
  H5VL_REQUEST_STATUS_SUCCEED = 1;
  H5VL_REQUEST_STATUS_FAIL = 2;
  H5VL_REQUEST_STATUS_CANT_CANCEL = 3;
  H5VL_REQUEST_STATUS_CANCELED = 4;

type
  PH5VL_request_specific_t = ^TH5VL_request_specific_t;
  TH5VL_request_specific_t = LongInt;

const
  H5VL_REQUEST_GET_ERR_STACK = 0;
  H5VL_REQUEST_GET_EXEC_TIME = 1;

type
  PH5VL_request_specific_args_t = ^TH5VL_request_specific_args_t;
  TH5VL_request_specific_args_t = record
    op_type: TH5VL_request_specific_t;
    args: record
      case Integer of
        0: (get_err_stack: record
              err_stack_id: Thid_t;
            end);
        1: (get_exec_time: record
              exec_ts: PQWord;
              exec_time: PQWord;
            end);
    end;
  end;

  PH5VL_request_optional_t = ^TH5VL_request_optional_t;
  TH5VL_request_optional_t = LongInt;

  PH5VL_blob_specific_t = ^TH5VL_blob_specific_t;
  TH5VL_blob_specific_t = LongInt;

const
  H5VL_BLOB_DELETE = 0;
  H5VL_BLOB_ISNULL = 1;
  H5VL_BLOB_SETNULL = 2;

type
  PH5VL_blob_specific_args_t = ^TH5VL_blob_specific_args_t;
  TH5VL_blob_specific_args_t = record
    op_type: TH5VL_blob_specific_t;
    args: record
      case Integer of
        0: (is_null: record
              isnull: Phbool_t;
            end);
    end;
  end;

  PH5VL_blob_optional_t = ^TH5VL_blob_optional_t;
  TH5VL_blob_optional_t = LongInt;

  PH5VL_info_class_t = ^TH5VL_info_class_t;
  TH5VL_info_class_t = record
    size: Tsize_t;
    copy: function(info: Pointer): Pointer; cdecl;
    cmp: function(cmp_value: PLongInt; info1: Pointer; info2: Pointer): Therr_t; cdecl;
    free: function(info: Pointer): Therr_t; cdecl;
    to_str: function(info: Pointer; str: PPChar): Therr_t; cdecl;
    from_str: function(str: PChar; info: PPointer): Therr_t; cdecl;
  end;

  PH5VL_wrap_class_t = ^TH5VL_wrap_class_t;
  TH5VL_wrap_class_t = record
    get_object: function(obj: Pointer): Pointer; cdecl;
    get_wrap_ctx: function(obj: Pointer; wrap_ctx: PPointer): Therr_t; cdecl;
    wrap_object: function(obj: Pointer; obj_type: TH5I_type_t; wrap_ctx: Pointer): Pointer; cdecl;
    unwrap_object: function(obj: Pointer): Pointer; cdecl;
    free_wrap_ctx: function(wrap_ctx: Pointer): Therr_t; cdecl;
  end;

  PH5VL_attr_class_t = ^TH5VL_attr_class_t;
  TH5VL_attr_class_t = record
    create: function(obj: Pointer; loc_params: PH5VL_loc_params_t; attr_name: PChar;
      type_id: Thid_t; space_id: Thid_t; acpl_id: Thid_t; aapl_id: Thid_t; dxpl_id: Thid_t;
      req: PPointer): Pointer; cdecl;
    open: function(obj: Pointer; loc_params: PH5VL_loc_params_t; attr_name: PChar;
      aapl_id: Thid_t; dxpl_id: Thid_t; req: PPointer): Pointer; cdecl;
    read: function(attr: Pointer; mem_type_id: Thid_t; buf: Pointer; dxpl_id: Thid_t;
      req: PPointer): Therr_t; cdecl;
    write: function(attr: Pointer; mem_type_id: Thid_t; buf: Pointer; dxpl_id: Thid_t;
      req: PPointer): Therr_t; cdecl;
    get: function(obj: Pointer; args: PH5VL_attr_get_args_t; dxpl_id: Thid_t;
      req: PPointer): Therr_t; cdecl;
    specific: function(obj: Pointer; loc_params: PH5VL_loc_params_t; args: PH5VL_attr_specific_args_t;
      dxpl_id: Thid_t; req: PPointer): Therr_t; cdecl;
    optional: function(obj: Pointer; args: PH5VL_optional_args_t; dxpl_id: Thid_t;
      req: PPointer): Therr_t; cdecl;
    close: function(attr: Pointer; dxpl_id: Thid_t; req: PPointer): Therr_t; cdecl;
  end;

  PH5VL_dataset_class_t = ^TH5VL_dataset_class_t;
  TH5VL_dataset_class_t = record
    create: function(obj: Pointer; loc_params: PH5VL_loc_params_t; name: PChar; lcpl_id: Thid_t;
      type_id: Thid_t; space_id: Thid_t; dcpl_id: Thid_t; dapl_id: Thid_t; dxpl_id: Thid_t;
      req: PPointer): Pointer; cdecl;
    open: function(obj: Pointer; loc_params: PH5VL_loc_params_t; name: PChar; dapl_id: Thid_t;
      dxpl_id: Thid_t; req: PPointer): Pointer; cdecl;
    read: function(count: Tsize_t; dset: PPointer; mem_type_id: Phid_t; mem_space_id: Phid_t;
      file_space_id: Phid_t; dxpl_id: Thid_t; buf: PPointer; req: PPointer): Therr_t; cdecl;
    write: function(count: Tsize_t; dset: PPointer; mem_type_id: Phid_t; mem_space_id: Phid_t;
      file_space_id: Phid_t; dxpl_id: Thid_t; buf: PPointer; req: PPointer): Therr_t; cdecl;
    get: function(obj: Pointer; args: PH5VL_dataset_get_args_t; dxpl_id: Thid_t;
      req: PPointer): Therr_t; cdecl;
    specific: function(obj: Pointer; args: PH5VL_dataset_specific_args_t; dxpl_id: Thid_t;
      req: PPointer): Therr_t; cdecl;
    optional: function(obj: Pointer; args: PH5VL_optional_args_t; dxpl_id: Thid_t;
      req: PPointer): Therr_t; cdecl;
    close: function(dset: Pointer; dxpl_id: Thid_t; req: PPointer): Therr_t; cdecl;
  end;

  PH5VL_datatype_class_t = ^TH5VL_datatype_class_t;
  TH5VL_datatype_class_t = record
    commit: function(obj: Pointer; loc_params: PH5VL_loc_params_t; name: PChar; type_id: Thid_t;
      lcpl_id: Thid_t; tcpl_id: Thid_t; tapl_id: Thid_t; dxpl_id: Thid_t; req: PPointer): Pointer; cdecl;
    open: function(obj: Pointer; loc_params: PH5VL_loc_params_t; name: PChar; tapl_id: Thid_t;
      dxpl_id: Thid_t; req: PPointer): Pointer; cdecl;
    get: function(obj: Pointer; args: PH5VL_datatype_get_args_t; dxpl_id: Thid_t;
      req: PPointer): Therr_t; cdecl;
    specific: function(obj: Pointer; args: PH5VL_datatype_specific_args_t; dxpl_id: Thid_t;
      req: PPointer): Therr_t; cdecl;
    optional: function(obj: Pointer; args: PH5VL_optional_args_t; dxpl_id: Thid_t;
      req: PPointer): Therr_t; cdecl;
    close: function(dt: Pointer; dxpl_id: Thid_t; req: PPointer): Therr_t; cdecl;
  end;

  PH5VL_file_class_t = ^TH5VL_file_class_t;
  TH5VL_file_class_t = record
    create: function(name: PChar; flags: DWord; fcpl_id: Thid_t; fapl_id: Thid_t; dxpl_id: Thid_t;
      req: PPointer): Pointer; cdecl;
    open: function(name: PChar; flags: DWord; fapl_id: Thid_t; dxpl_id: Thid_t;
      req: PPointer): Pointer; cdecl;
    get: function(obj: Pointer; args: PH5VL_file_get_args_t; dxpl_id: Thid_t;
      req: PPointer): Therr_t; cdecl;
    specific: function(obj: Pointer; args: PH5VL_file_specific_args_t; dxpl_id: Thid_t;
      req: PPointer): Therr_t; cdecl;
    optional: function(obj: Pointer; args: PH5VL_optional_args_t; dxpl_id: Thid_t;
      req: PPointer): Therr_t; cdecl;
    close: function(&file: Pointer; dxpl_id: Thid_t; req: PPointer): Therr_t; cdecl;
  end;

  PH5VL_group_class_t = ^TH5VL_group_class_t;
  TH5VL_group_class_t = record
    create: function(obj: Pointer; loc_params: PH5VL_loc_params_t; name: PChar; lcpl_id: Thid_t;
      gcpl_id: Thid_t; gapl_id: Thid_t; dxpl_id: Thid_t; req: PPointer): Pointer; cdecl;
    open: function(obj: Pointer; loc_params: PH5VL_loc_params_t; name: PChar; gapl_id: Thid_t;
      dxpl_id: Thid_t; req: PPointer): Pointer; cdecl;
    get: function(obj: Pointer; args: PH5VL_group_get_args_t; dxpl_id: Thid_t;
      req: PPointer): Therr_t; cdecl;
    specific: function(obj: Pointer; args: PH5VL_group_specific_args_t; dxpl_id: Thid_t;
      req: PPointer): Therr_t; cdecl;
    optional: function(obj: Pointer; args: PH5VL_optional_args_t; dxpl_id: Thid_t;
      req: PPointer): Therr_t; cdecl;
    close: function(grp: Pointer; dxpl_id: Thid_t; req: PPointer): Therr_t; cdecl;
  end;

  PH5VL_link_class_t = ^TH5VL_link_class_t;
  TH5VL_link_class_t = record
    create: function(args: PH5VL_link_create_args_t; obj: Pointer; loc_params: PH5VL_loc_params_t;
      lcpl_id: Thid_t; lapl_id: Thid_t; dxpl_id: Thid_t; req: PPointer): Therr_t; cdecl;
    copy: function(src_obj: Pointer; loc_params1: PH5VL_loc_params_t; dst_obj: Pointer;
      loc_params2: PH5VL_loc_params_t; lcpl_id: Thid_t; lapl_id: Thid_t; dxpl_id: Thid_t;
      req: PPointer): Therr_t; cdecl;
    move: function(src_obj: Pointer; loc_params1: PH5VL_loc_params_t; dst_obj: Pointer;
      loc_params2: PH5VL_loc_params_t; lcpl_id: Thid_t; lapl_id: Thid_t; dxpl_id: Thid_t;
      req: PPointer): Therr_t; cdecl;
    get: function(obj: Pointer; loc_params: PH5VL_loc_params_t; args: PH5VL_link_get_args_t;
      dxpl_id: Thid_t; req: PPointer): Therr_t; cdecl;
    specific: function(obj: Pointer; loc_params: PH5VL_loc_params_t; args: PH5VL_link_specific_args_t;
      dxpl_id: Thid_t; req: PPointer): Therr_t; cdecl;
    optional: function(obj: Pointer; loc_params: PH5VL_loc_params_t; args: PH5VL_optional_args_t;
      dxpl_id: Thid_t; req: PPointer): Therr_t; cdecl;
  end;

  PH5VL_object_class_t = ^TH5VL_object_class_t;
  TH5VL_object_class_t = record
    open: function(obj: Pointer; loc_params: PH5VL_loc_params_t; opened_type: PH5I_type_t;
      dxpl_id: Thid_t; req: PPointer): Pointer; cdecl;
    copy: function(src_obj: Pointer; loc_params1: PH5VL_loc_params_t; src_name: PChar;
      dst_obj: Pointer; loc_params2: PH5VL_loc_params_t; dst_name: PChar; ocpypl_id: Thid_t;
      lcpl_id: Thid_t; dxpl_id: Thid_t; req: PPointer): Therr_t; cdecl;
    get: function(obj: Pointer; loc_params: PH5VL_loc_params_t; args: PH5VL_object_get_args_t;
      dxpl_id: Thid_t; req: PPointer): Therr_t; cdecl;
    specific: function(obj: Pointer; loc_params: PH5VL_loc_params_t; args: PH5VL_object_specific_args_t;
      dxpl_id: Thid_t; req: PPointer): Therr_t; cdecl;
    optional: function(obj: Pointer; loc_params: PH5VL_loc_params_t; args: PH5VL_optional_args_t;
      dxpl_id: Thid_t; req: PPointer): Therr_t; cdecl;
  end;

  TH5VL_request_notify_t = function(ctx: Pointer; status: TH5VL_request_status_t): Therr_t; cdecl;

  PH5VL_get_conn_lvl_t = ^TH5VL_get_conn_lvl_t;
  TH5VL_get_conn_lvl_t = LongInt;

const
  H5VL_GET_CONN_LVL_CURR = 0;
  H5VL_GET_CONN_LVL_TERM = 1;

type
  PH5VL_class_t = ^TH5VL_class_t;
  PPH5VL_class_t = ^PH5VL_class_t;

  PH5VL_introspect_class_t = ^TH5VL_introspect_class_t;
  TH5VL_introspect_class_t = record
    get_conn_cls: function(obj: Pointer; lvl: TH5VL_get_conn_lvl_t; conn_cls: PPH5VL_class_t): Therr_t; cdecl;
    get_cap_flags: function(info: Pointer; cap_flags: PQWord): Therr_t; cdecl;
    opt_query: function(obj: Pointer; cls: TH5VL_subclass_t; opt_type: LongInt; flags: PQWord): Therr_t; cdecl;
  end;

  PH5VL_request_class_t = ^TH5VL_request_class_t;
  TH5VL_request_class_t = record
    wait: function(req: Pointer; timeout: QWord; status: PH5VL_request_status_t): Therr_t; cdecl;
    notify: function(req: Pointer; cb: TH5VL_request_notify_t; ctx: Pointer): Therr_t; cdecl;
    cancel: function(req: Pointer; status: PH5VL_request_status_t): Therr_t; cdecl;
    specific: function(req: Pointer; args: PH5VL_request_specific_args_t): Therr_t; cdecl;
    optional: function(req: Pointer; args: PH5VL_optional_args_t): Therr_t; cdecl;
    free: function(req: Pointer): Therr_t; cdecl;
  end;

  PH5VL_blob_class_t = ^TH5VL_blob_class_t;
  TH5VL_blob_class_t = record
    put: function(obj: Pointer; buf: Pointer; size: Tsize_t; blob_id: Pointer; ctx: Pointer): Therr_t; cdecl;
    get: function(obj: Pointer; blob_id: Pointer; buf: Pointer; size: Tsize_t; ctx: Pointer): Therr_t; cdecl;
    specific: function(obj: Pointer; blob_id: Pointer; args: PH5VL_blob_specific_args_t): Therr_t; cdecl;
    optional: function(obj: Pointer; blob_id: Pointer; args: PH5VL_optional_args_t): Therr_t; cdecl;
  end;

  PH5VL_token_class_t = ^TH5VL_token_class_t;
  TH5VL_token_class_t = record
    cmp: function(obj: Pointer; token1: PH5O_token_t; token2: PH5O_token_t; cmp_value: PLongInt): Therr_t; cdecl;
    to_str: function(obj: Pointer; obj_type: TH5I_type_t; token: PH5O_token_t; token_str: PPChar): Therr_t; cdecl;
    from_str: function(obj: Pointer; obj_type: TH5I_type_t; token_str: PChar; token: PH5O_token_t): Therr_t; cdecl;
  end;

  TH5VL_class_t = record
    version: DWord;
    value: TH5VL_class_value_t;
    name: PChar;
    conn_version: DWord;
    cap_flags: QWord;
    initialize: function(vipl_id: Thid_t): Therr_t; cdecl;
    terminate: function: Therr_t; cdecl;
    info_cls: TH5VL_info_class_t;
    wrap_cls: TH5VL_wrap_class_t;
    attr_cls: TH5VL_attr_class_t;
    dataset_cls: TH5VL_dataset_class_t;
    datatype_cls: TH5VL_datatype_class_t;
    file_cls: TH5VL_file_class_t;
    group_cls: TH5VL_group_class_t;
    link_cls: TH5VL_link_class_t;
    object_cls: TH5VL_object_class_t;
    introspect_cls: TH5VL_introspect_class_t;
    request_cls: TH5VL_request_class_t;
    blob_cls: TH5VL_blob_class_t;
    token_cls: TH5VL_token_class_t;
    optional: function(obj: Pointer; args: PH5VL_optional_args_t; dxpl_id: Thid_t; req: PPointer): Therr_t; cdecl;
  end;

function H5VLregister_connector(cls: PH5VL_class_t; vipl_id: Thid_t): Thid_t; cdecl; external libhdf5_serial;
function H5VLobject(obj_id: Thid_t): Pointer; cdecl; external libhdf5_serial;
function H5VLget_file_type(file_obj: Pointer; connector_id: Thid_t; dtype_id: Thid_t): Thid_t; cdecl; external libhdf5_serial;
function H5VLpeek_connector_id_by_name(name: PChar): Thid_t; cdecl; external libhdf5_serial;
function H5VLpeek_connector_id_by_value(value: TH5VL_class_value_t): Thid_t; cdecl; external libhdf5_serial;

function H5VLregister_opt_operation(subcls: TH5VL_subclass_t; op_name: PChar; op_val: PLongInt): Therr_t; cdecl; external libhdf5_serial;
function H5VLfind_opt_operation(subcls: TH5VL_subclass_t; op_name: PChar; op_val: PLongInt): Therr_t; cdecl; external libhdf5_serial;
function H5VLunregister_opt_operation(subcls: TH5VL_subclass_t; op_name: PChar): Therr_t; cdecl; external libhdf5_serial;

function H5VLattr_optional_op(app_file: PChar; app_func: PChar; app_line: DWord;
  attr_id: Thid_t; args: PH5VL_optional_args_t; dxpl_id: Thid_t; es_id: Thid_t): Therr_t; cdecl; external libhdf5_serial;
function H5VLdataset_optional_op(app_file: PChar; app_func: PChar; app_line: DWord;
  dset_id: Thid_t; args: PH5VL_optional_args_t; dxpl_id: Thid_t; es_id: Thid_t): Therr_t; cdecl; external libhdf5_serial;
function H5VLdatatype_optional_op(app_file: PChar; app_func: PChar; app_line: DWord;
  type_id: Thid_t; args: PH5VL_optional_args_t; dxpl_id: Thid_t; es_id: Thid_t): Therr_t; cdecl; external libhdf5_serial;
function H5VLfile_optional_op(app_file: PChar; app_func: PChar; app_line: DWord;
  file_id: Thid_t; args: PH5VL_optional_args_t; dxpl_id: Thid_t; es_id: Thid_t): Therr_t; cdecl; external libhdf5_serial;
function H5VLgroup_optional_op(app_file: PChar; app_func: PChar; app_line: DWord;
  group_id: Thid_t; args: PH5VL_optional_args_t; dxpl_id: Thid_t; es_id: Thid_t): Therr_t; cdecl; external libhdf5_serial;
function H5VLlink_optional_op(app_file: PChar; app_func: PChar; app_line: DWord;
  loc_id: Thid_t; name: PChar; lapl_id: Thid_t; args: PH5VL_optional_args_t;
  dxpl_id: Thid_t; es_id: Thid_t): Therr_t; cdecl; external libhdf5_serial;
function H5VLobject_optional_op(app_file: PChar; app_func: PChar; app_line: DWord;
  loc_id: Thid_t; name: PChar; lapl_id: Thid_t; args: PH5VL_optional_args_t;
  dxpl_id: Thid_t; es_id: Thid_t): Therr_t; cdecl; external libhdf5_serial;
function H5VLrequest_optional_op(req: Pointer; connector_id: Thid_t; args: PH5VL_optional_args_t): Therr_t; cdecl; external libhdf5_serial;

{$ENDIF read_interface}


{$IFDEF read_implementation}

{$ENDIF read_implementation}
