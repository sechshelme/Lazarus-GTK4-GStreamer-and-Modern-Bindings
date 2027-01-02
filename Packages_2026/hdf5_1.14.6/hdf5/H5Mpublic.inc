{$IFDEF read_interface}

const
  H5VL_MAP_CREATE = 1;
  H5VL_MAP_OPEN = 2;
  H5VL_MAP_GET_VAL = 3;
  H5VL_MAP_EXISTS = 4;
  H5VL_MAP_PUT = 5;
  H5VL_MAP_GET = 6;
  H5VL_MAP_SPECIFIC = 7;
  H5VL_MAP_OPTIONAL = 8;
  H5VL_MAP_CLOSE = 9;

type
  PH5VL_map_get_t = ^TH5VL_map_get_t;
  TH5VL_map_get_t = LongInt;

const
  H5VL_MAP_GET_MAPL = 0;
  H5VL_MAP_GET_MCPL = 1;
  H5VL_MAP_GET_KEY_TYPE = 2;
  H5VL_MAP_GET_VAL_TYPE = 3;
  H5VL_MAP_GET_COUNT = 4;

type
  PH5VL_map_specific_t = ^TH5VL_map_specific_t;
  TH5VL_map_specific_t = LongInt;

const
  H5VL_MAP_ITER = 0;
  H5VL_MAP_DELETE = 1;

type
  TH5M_iterate_t = function(map_id: Thid_t; key: Pointer; op_data: Pointer): Therr_t; cdecl;

  PH5VL_map_args_t = ^TH5VL_map_args_t;
  TH5VL_map_args_t = record
    case Integer of
      0: (create: record
            loc_params: TH5VL_loc_params_t;
            name: PChar;
            lcpl_id: Thid_t;
            key_type_id: Thid_t;
            val_type_id: Thid_t;
            mcpl_id: Thid_t;
            mapl_id: Thid_t;
            map: Pointer;
          end);
      1: (open: record
            loc_params: TH5VL_loc_params_t;
            name: PChar;
            mapl_id: Thid_t;
            map: Pointer;
          end);
      2: (get_val: record
            key_mem_type_id: Thid_t;
            key: Pointer;
            value_mem_type_id: Thid_t;
            value: Pointer;
          end);
      3: (exists: record
            key_mem_type_id: Thid_t;
            key: Pointer;
            exists: Thbool_t;
          end);
      4: (put: record
            key_mem_type_id: Thid_t;
            key: Pointer;
            value_mem_type_id: Thid_t;
            value: Pointer;
          end);
      5: (get: record
            get_type: TH5VL_map_get_t;
            args: record
              case Integer of
                0: (get_mapl: record mapl_id: Thid_t; end);
                1: (get_mcpl: record mcpl_id: Thid_t; end);
                2: (get_key_type: record type_id: Thid_t; end);
                3: (get_val_type: record type_id: Thid_t; end);
                4: (get_count: record count: Thsize_t; end);
            end;
          end);
      6: (specific: record
            specific_type: TH5VL_map_specific_t;
            args: record
              case Integer of
                0: (iterate: record
                      loc_params: TH5VL_loc_params_t;
                      idx: Thsize_t;
                      key_mem_type_id: Thid_t;
                      op: TH5M_iterate_t;
                      op_data: Pointer;
                    end);
                1: (del: record
                      loc_params: TH5VL_loc_params_t;
                      key_mem_type_id: Thid_t;
                      key: Pointer;
                    end);
            end;
          end);
  end;

{$ifdef H5_HAVE_MAP_API}
function H5Mcreate(loc_id: Thid_t; name: PChar; key_type_id: Thid_t; val_type_id: Thid_t;
  lcpl_id: Thid_t; mcpl_id: Thid_t; mapl_id: Thid_t): Thid_t; cdecl; external libhdf5_serial;
function H5Mcreate_async(app_file: PChar; app_func: PChar; app_line: DWord;
  loc_id: Thid_t; name: PChar; key_type_id: Thid_t; val_type_id: Thid_t;
  lcpl_id: Thid_t; mcpl_id: Thid_t; mapl_id: Thid_t; es_id: Thid_t): Thid_t; cdecl; external libhdf5_serial;
function H5Mcreate_anon(loc_id: Thid_t; key_type_id: Thid_t; val_type_id: Thid_t;
  mcpl_id: Thid_t; mapl_id: Thid_t): Thid_t; cdecl; external libhdf5_serial;

function H5Mopen(loc_id: Thid_t; name: PChar; mapl_id: Thid_t): Thid_t; cdecl; external libhdf5_serial;
function H5Mopen_async(app_file: PChar; app_func: PChar; app_line: DWord;
  loc_id: Thid_t; name: PChar; mapl_id: Thid_t; es_id: Thid_t): Thid_t; cdecl; external libhdf5_serial;

function H5Mclose(map_id: Thid_t): Therr_t; cdecl; external libhdf5_serial;
function H5Mclose_async(app_file: PChar; app_func: PChar; app_line: DWord;
  map_id: Thid_t; es_id: Thid_t): Therr_t; cdecl; external libhdf5_serial;

function H5Mget_key_type(map_id: Thid_t): Thid_t; cdecl; external libhdf5_serial;
function H5Mget_val_type(map_id: Thid_t): Thid_t; cdecl; external libhdf5_serial;
function H5Mget_create_plist(map_id: Thid_t): Thid_t; cdecl; external libhdf5_serial;
function H5Mget_access_plist(map_id: Thid_t): Thid_t; cdecl; external libhdf5_serial;
function H5Mget_count(map_id: Thid_t; count: Phsize_t; dxpl_id: Thid_t): Therr_t; cdecl; external libhdf5_serial;

function H5Mput(map_id: Thid_t; key_mem_type_id: Thid_t; key: Pointer;
  val_mem_type_id: Thid_t; value: Pointer; dxpl_id: Thid_t): Therr_t; cdecl; external libhdf5_serial;
function H5Mput_async(app_file: PChar; app_func: PChar; app_line: DWord;
  map_id: Thid_t; key_mem_type_id: Thid_t; key: Pointer;
  val_mem_type_id: Thid_t; value: Pointer; dxpl_id: Thid_t; es_id: Thid_t): Therr_t; cdecl; external libhdf5_serial;

function H5Mget(map_id: Thid_t; key_mem_type_id: Thid_t; key: Pointer;
  val_mem_type_id: Thid_t; value: Pointer; dxpl_id: Thid_t): Therr_t; cdecl; external libhdf5_serial;
function H5Mget_async(app_file: PChar; app_func: PChar; app_line: DWord;
  map_id: Thid_t; key_mem_type_id: Thid_t; key: Pointer;
  val_mem_type_id: Thid_t; value: Pointer; dxpl_id: Thid_t; es_id: Thid_t): Therr_t; cdecl; external libhdf5_serial;

function H5Mexists(map_id: Thid_t; key_mem_type_id: Thid_t; key: Pointer;
  exists: Phbool_t; dxpl_id: Thid_t): Therr_t; cdecl; external libhdf5_serial;

function H5Miterate(map_id: Thid_t; idx: Phsize_t; key_mem_type_id: Thid_t;
  op: TH5M_iterate_t; op_data: Pointer; dxpl_id: Thid_t): Therr_t; cdecl; external libhdf5_serial;
function H5Miterate_by_name(loc_id: Thid_t; map_name: PChar; idx: Phsize_t;
  key_mem_type_id: Thid_t; op: TH5M_iterate_t; op_data: Pointer;
  dxpl_id: Thid_t; lapl_id: Thid_t): Therr_t; cdecl; external libhdf5_serial;

function H5Mdelete(map_id: Thid_t; key_mem_type_id: Thid_t; key: Pointer;
  dxpl_id: Thid_t): Therr_t; cdecl; external libhdf5_serial;
{$endif}

{$ENDIF read_interface}

{$IFDEF read_implementation}

{$ENDIF read_implementation}
