{$IFDEF read_interface}


const
  H5R_OBJ_REF_BUF_SIZE = sizeof(Thaddr_t);
  H5R_DSET_REG_REF_BUF_SIZE = SizeOf(Thaddr_t) + 4;
  H5R_REF_BUF_SIZE = 64;

type
  PH5R_type_t = ^TH5R_type_t;
  TH5R_type_t = LongInt;
const
  H5R_BADTYPE = -1;
  H5R_OBJECT1 = 0;
  H5R_DATASET_REGION1 = 1;
  H5R_OBJECT2 = 2;
  H5R_DATASET_REGION2 = 3;
  H5R_ATTR = 4;
  H5R_MAXTYPE = 5;

type
  Phobj_ref_t = ^Thobj_ref_t;
  Thobj_ref_t = Thaddr_t;

//  Phdset_reg_ref_t = ^Thdset_reg_ref_t;
//  Thdset_reg_ref_t = array[0..(H5R_DSET_REG_REF_BUF_SIZE) - 1] of byte;

type
  Phdset_reg_ref_t = ^Thdset_reg_ref_t;
  Thdset_reg_ref_t = record
    __data: array[0..H5R_DSET_REG_REF_BUF_SIZE - 1] of Byte;
  end;

type
  PH5R_ref_t = ^TH5R_ref_t;
  TH5R_ref_t = record
    u: record
      case Integer of
        0: (__data: array[0..H5R_REF_BUF_SIZE - 1] of Byte);
        1: (align: Int64);
    end;
  end;

function H5Rcreate_object(loc_id: Thid_t; name: PChar; oapl_id: Thid_t;
  ref_ptr: PH5R_ref_t): Therr_t; cdecl; external libhdf5_serial;
function H5Rcreate_region(loc_id: Thid_t; name: PChar; space_id: Thid_t;
  oapl_id: Thid_t; ref_ptr: PH5R_ref_t): Therr_t; cdecl; external libhdf5_serial;
function H5Rcreate_attr(loc_id: Thid_t; name: PChar; attr_name: PChar;
  oapl_id: Thid_t; ref_ptr: PH5R_ref_t): Therr_t; cdecl; external libhdf5_serial;
function H5Rdestroy(ref_ptr: PH5R_ref_t): Therr_t; cdecl; external libhdf5_serial;
function H5Rget_type(ref_ptr: PH5R_ref_t): TH5R_type_t; cdecl; external libhdf5_serial;
function H5Requal(ref1_ptr: PH5R_ref_t; ref2_ptr: PH5R_ref_t): Thtri_t; cdecl; external libhdf5_serial;
function H5Rcopy(src_ref_ptr: PH5R_ref_t; dst_ref_ptr: PH5R_ref_t): Therr_t; cdecl; external libhdf5_serial;
function H5Ropen_object(ref_ptr: PH5R_ref_t; rapl_id: Thid_t; oapl_id: Thid_t): Thid_t; cdecl; external libhdf5_serial;
function H5Ropen_object_async(app_file: PChar; app_func: PChar; app_line: DWord;
  ref_ptr: PH5R_ref_t; rapl_id: Thid_t; oapl_id: Thid_t; es_id: Thid_t): Thid_t; cdecl; external libhdf5_serial;
function H5Ropen_region(ref_ptr: PH5R_ref_t; rapl_id: Thid_t; oapl_id: Thid_t): Thid_t; cdecl; external libhdf5_serial;
function H5Ropen_region_async(app_file: PChar; app_func: PChar; app_line: DWord;
  ref_ptr: PH5R_ref_t; rapl_id: Thid_t; oapl_id: Thid_t; es_id: Thid_t): Thid_t; cdecl; external libhdf5_serial;
function H5Ropen_attr(ref_ptr: PH5R_ref_t; rapl_id: Thid_t; aapl_id: Thid_t): Thid_t; cdecl; external libhdf5_serial;
function H5Ropen_attr_async(app_file: PChar; app_func: PChar; app_line: DWord;
  ref_ptr: PH5R_ref_t; rapl_id: Thid_t; aapl_id: Thid_t; es_id: Thid_t): Thid_t; cdecl; external libhdf5_serial;
function H5Rget_obj_type3(ref_ptr: PH5R_ref_t; rapl_id: Thid_t; obj_type: PH5O_type_t): Therr_t; cdecl; external libhdf5_serial;
function H5Rget_file_name(ref_ptr: PH5R_ref_t; name: PChar; size: Tsize_t): Tssize_t; cdecl; external libhdf5_serial;
function H5Rget_obj_name(ref_ptr: PH5R_ref_t; rapl_id: Thid_t; name: PChar; size: Tsize_t): Tssize_t; cdecl; external libhdf5_serial;
function H5Rget_attr_name(ref_ptr: PH5R_ref_t; name: PChar; size: Tsize_t): Tssize_t; cdecl; external libhdf5_serial;
function H5Rcreate(ref: Pointer; loc_id: Thid_t; name: PChar; ref_type: TH5R_type_t; space_id: Thid_t): Therr_t; cdecl; external libhdf5_serial;
function H5Rget_obj_type2(id: Thid_t; ref_type: TH5R_type_t; ref: Pointer; obj_type: PH5O_type_t): Therr_t; cdecl; external libhdf5_serial;
function H5Rdereference1(obj_id: Thid_t; ref_type: TH5R_type_t; ref: pointer): Thid_t; cdecl; external libhdf5_serial;
function H5Rdereference2(obj_id: Thid_t; oapl_id: Thid_t; ref_type: TH5R_type_t; ref: Pointer): Thid_t; cdecl; external libhdf5_serial;
function H5Rget_region(dataset: Thid_t; ref_type: TH5R_type_t; ref: Pointer): Thid_t; cdecl; external libhdf5_serial;
function H5Rget_name(loc_id: Thid_t; ref_type: TH5R_type_t; ref: Pointer; name: PChar; size: Tsize_t): Tssize_t; cdecl; external libhdf5_serial;

// === Konventiert am: 21-8-26 14:40:14 ===


{$ENDIF read_interface}


{$IFDEF read_implementation}

{$ENDIF read_implementation}
