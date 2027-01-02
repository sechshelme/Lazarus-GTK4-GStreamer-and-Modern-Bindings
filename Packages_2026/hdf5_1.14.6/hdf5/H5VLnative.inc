{$IFDEF read_interface}

const
  H5VL_NATIVE_NAME = 'native';
  H5VL_NATIVE_VALUE = H5_VOL_NATIVE;
  H5VL_NATIVE_VERSION = 0;

  // Values for VOL connector attribute optional VOL operations
  H5VL_NATIVE_ATTR_ITERATE_OLD = 0;

type
  PH5VL_native_attr_iterate_old_t = ^TH5VL_native_attr_iterate_old_t;
  TH5VL_native_attr_iterate_old_t = record
    loc_id: Thid_t;
    attr_num: PDWord;
    op: TH5A_operator1_t;
    op_data: Pointer;
  end;

  PH5VL_native_attr_optional_args_t = ^TH5VL_native_attr_optional_args_t;
  TH5VL_native_attr_optional_args_t = record
    case Integer of
      0: (iterate_old: TH5VL_native_attr_iterate_old_t);
  end;

const
  // Values for native VOL connector dataset optional VOL operations
  H5VL_NATIVE_DATASET_FORMAT_CONVERT = 0;
  H5VL_NATIVE_DATASET_GET_CHUNK_INDEX_TYPE = 1;
  H5VL_NATIVE_DATASET_GET_CHUNK_STORAGE_SIZE = 2;
  H5VL_NATIVE_DATASET_GET_NUM_CHUNKS = 3;
  H5VL_NATIVE_DATASET_GET_CHUNK_INFO_BY_IDX = 4;
  H5VL_NATIVE_DATASET_GET_CHUNK_INFO_BY_COORD = 5;
  H5VL_NATIVE_DATASET_CHUNK_READ = 6;
  H5VL_NATIVE_DATASET_CHUNK_WRITE = 7;
  H5VL_NATIVE_DATASET_GET_VLEN_BUF_SIZE = 8;
  H5VL_NATIVE_DATASET_GET_OFFSET = 9;
  H5VL_NATIVE_DATASET_CHUNK_ITER = 10;

type
  PH5VL_native_dataset_chunk_read_t = ^TH5VL_native_dataset_chunk_read_t;
  TH5VL_native_dataset_chunk_read_t = record
    offset: Phsize_t;
    filters: DWord;
    buf: Pointer;
  end;

  PH5VL_native_dataset_chunk_write_t = ^TH5VL_native_dataset_chunk_write_t;
  TH5VL_native_dataset_chunk_write_t = record
    offset: Phsize_t;
    filters: DWord;
    size: DWord;
    buf: Pointer;
  end;

  PH5VL_native_dataset_get_vlen_buf_size_t = ^TH5VL_native_dataset_get_vlen_buf_size_t;
  TH5VL_native_dataset_get_vlen_buf_size_t = record
    type_id: Thid_t;
    space_id: Thid_t;
    size: Phsize_t;
  end;

  PH5VL_native_dataset_get_chunk_storage_size_t = ^TH5VL_native_dataset_get_chunk_storage_size_t;
  TH5VL_native_dataset_get_chunk_storage_size_t = record
    offset: Phsize_t;
    size: Phsize_t;
  end;

  PH5VL_native_dataset_get_num_chunks_t = ^TH5VL_native_dataset_get_num_chunks_t;
  TH5VL_native_dataset_get_num_chunks_t = record
    space_id: Thid_t;
    nchunks: Phsize_t;
  end;

  PH5VL_native_dataset_get_chunk_info_by_idx_t = ^TH5VL_native_dataset_get_chunk_info_by_idx_t;
  TH5VL_native_dataset_get_chunk_info_by_idx_t = record
    space_id: Thid_t;
    chk_index: Thsize_t;
    offset: Phsize_t;
    filter_mask: PDWord;
    addr: Phaddr_t;
    size: Phsize_t;
  end;

  PH5VL_native_dataset_get_chunk_info_by_coord_t = ^TH5VL_native_dataset_get_chunk_info_by_coord_t;
  TH5VL_native_dataset_get_chunk_info_by_coord_t = record
    offset: Phsize_t;
    filter_mask: PDWord;
    addr: Phaddr_t;
    size: Phsize_t;
  end;

  PH5VL_native_dataset_optional_args_t = ^TH5VL_native_dataset_optional_args_t;
  TH5VL_native_dataset_optional_args_t = record
    case Integer of
      0: (get_chunk_idx_type: record
            idx_type: PH5D_chunk_index_t;
          end);
      1: (get_chunk_storage_size: TH5VL_native_dataset_get_chunk_storage_size_t);
      2: (get_num_chunks: TH5VL_native_dataset_get_num_chunks_t);
      3: (get_chunk_info_by_idx: TH5VL_native_dataset_get_chunk_info_by_idx_t);
      4: (get_chunk_info_by_coord: TH5VL_native_dataset_get_chunk_info_by_coord_t);
      5: (chunk_read: TH5VL_native_dataset_chunk_read_t);
      6: (chunk_write: TH5VL_native_dataset_chunk_write_t);
      7: (get_vlen_buf_size: TH5VL_native_dataset_get_vlen_buf_size_t);
      8: (get_offset: record
            offset: Phaddr_t;
          end);
      9: (chunk_iter: record
            op: TH5D_chunk_iter_op_t;
            op_data: Pointer;
          end);
  end;

const
  // Values for native VOL connector file optional VOL operations
  H5VL_NATIVE_FILE_CLEAR_ELINK_CACHE = 0;
  H5VL_NATIVE_FILE_GET_FILE_IMAGE = 1;
  H5VL_NATIVE_FILE_GET_FREE_SECTIONS = 2;
  H5VL_NATIVE_FILE_GET_FREE_SPACE = 3;
  H5VL_NATIVE_FILE_GET_INFO = 4;
  H5VL_NATIVE_FILE_GET_MDC_CONF = 5;
  H5VL_NATIVE_FILE_GET_MDC_HR = 6;
  H5VL_NATIVE_FILE_GET_MDC_SIZE = 7;
  H5VL_NATIVE_FILE_GET_SIZE = 8;
  H5VL_NATIVE_FILE_GET_VFD_HANDLE = 9;
  H5VL_NATIVE_FILE_RESET_MDC_HIT_RATE = 10;
  H5VL_NATIVE_FILE_SET_MDC_CONFIG = 11;
  H5VL_NATIVE_FILE_GET_METADATA_READ_RETRY_INFO = 12;
  H5VL_NATIVE_FILE_START_SWMR_WRITE = 13;
  H5VL_NATIVE_FILE_START_MDC_LOGGING = 14;
  H5VL_NATIVE_FILE_STOP_MDC_LOGGING = 15;
  H5VL_NATIVE_FILE_GET_MDC_LOGGING_STATUS = 16;
  H5VL_NATIVE_FILE_FORMAT_CONVERT = 17;
  H5VL_NATIVE_FILE_RESET_PAGE_BUFFERING_STATS = 18;
  H5VL_NATIVE_FILE_GET_PAGE_BUFFERING_STATS = 19;
  H5VL_NATIVE_FILE_GET_MDC_IMAGE_INFO = 20;
  H5VL_NATIVE_FILE_GET_EOA = 21;
  H5VL_NATIVE_FILE_INCR_FILESIZE = 22;
  H5VL_NATIVE_FILE_SET_LIBVER_BOUNDS = 23;
  H5VL_NATIVE_FILE_GET_MIN_DSET_OHDR_FLAG = 24;
  H5VL_NATIVE_FILE_SET_MIN_DSET_OHDR_FLAG = 25;
  {$ifdef H5_HAVE_PARALLEL}
  H5VL_NATIVE_FILE_GET_MPI_ATOMICITY = 26;
  H5VL_NATIVE_FILE_SET_MPI_ATOMICITY = 27;
  {$endif}
  H5VL_NATIVE_FILE_POST_OPEN = 28;

type
  PH5VL_native_file_get_file_image_t = ^TH5VL_native_file_get_file_image_t;
  TH5VL_native_file_get_file_image_t = record
    buf_size: Tsize_t;
    buf: Pointer;
    image_len: Psize_t;
  end;

  PH5VL_native_file_get_free_sections_t = ^TH5VL_native_file_get_free_sections_t;
  TH5VL_native_file_get_free_sections_t = record
    &type: TH5F_mem_t;
    sect_info: PH5F_sect_info_t;
    nsects: Tsize_t;
    sect_count: Psize_t;
  end;

  PH5VL_native_file_get_freespace_t = ^TH5VL_native_file_get_freespace_t;
  TH5VL_native_file_get_freespace_t = record
    size: Phsize_t;
  end;

  PH5VL_native_file_get_info_t = ^TH5VL_native_file_get_info_t;
  TH5VL_native_file_get_info_t = record
    &type: TH5I_type_t;
    finfo: PH5F_info2_t;
  end;

  PH5VL_native_file_get_mdc_size_t = ^TH5VL_native_file_get_mdc_size_t;
  TH5VL_native_file_get_mdc_size_t = record
    max_size: Psize_t;
    min_clean_size: Psize_t;
    cur_size: Psize_t;
    cur_num_entries: PDWord;
  end;

  PH5VL_native_file_get_vfd_handle_t = ^TH5VL_native_file_get_vfd_handle_t;
  TH5VL_native_file_get_vfd_handle_t = record
    fapl_id: Thid_t;
    file_handle: PPointer;
  end;

  PH5VL_native_file_get_mdc_logging_status_t = ^TH5VL_native_file_get_mdc_logging_status_t;
  TH5VL_native_file_get_mdc_logging_status_t = record
    is_enabled: Phbool_t;
    is_currently_logging: Phbool_t;
  end;

  PH5VL_native_file_get_page_buffering_stats_t = ^TH5VL_native_file_get_page_buffering_stats_t;
  TH5VL_native_file_get_page_buffering_stats_t = record
    accesses: PDWord;
    hits: PDWord;
    misses: PDWord;
    evictions: PDWord;
    bypasses: PDWord;
  end;

  PH5VL_native_file_get_mdc_image_info_t = ^TH5VL_native_file_get_mdc_image_info_t;
  TH5VL_native_file_get_mdc_image_info_t = record
    addr: Phaddr_t;
    len: Phsize_t;
  end;

  PH5VL_native_file_set_libver_bounds_t = ^TH5VL_native_file_set_libver_bounds_t;
  TH5VL_native_file_set_libver_bounds_t = record
    low: TH5F_libver_t;
    high: TH5F_libver_t;
  end;

  PH5VL_native_file_optional_args_t = ^TH5VL_native_file_optional_args_t;
  TH5VL_native_file_optional_args_t = record
    case Integer of
      0: (get_file_image: TH5VL_native_file_get_file_image_t);
      1: (get_free_sections: TH5VL_native_file_get_free_sections_t);
      2: (get_freespace: TH5VL_native_file_get_freespace_t);
      3: (get_info: TH5VL_native_file_get_info_t);
      4: (get_mdc_config: record
            config: PH5AC_cache_config_t;
          end);
      5: (get_mdc_hit_rate: record
            hit_rate: PDouble;
          end);
      6: (get_mdc_size: TH5VL_native_file_get_mdc_size_t);
      7: (get_size: record
            size: Phsize_t;
          end);
      8: (get_vfd_handle: TH5VL_native_file_get_vfd_handle_t);
      9: (set_mdc_config: record
            config: PH5AC_cache_config_t;
          end);
      10: (get_metadata_read_retry_info: record
             info: PH5F_retry_info_t;
           end);
      11: (get_mdc_logging_status: TH5VL_native_file_get_mdc_logging_status_t);
      12: (get_page_buffering_stats: TH5VL_native_file_get_page_buffering_stats_t);
      13: (get_mdc_image_info: TH5VL_native_file_get_mdc_image_info_t);
      14: (get_eoa: record
             eoa: Phaddr_t;
           end);
      15: (increment_filesize: record
             increment: Thsize_t;
           end);
      16: (set_libver_bounds: TH5VL_native_file_set_libver_bounds_t);
      17: (get_min_dset_ohdr_flag: record
             minimize: Phbool_t;
           end);
      18: (set_min_dset_ohdr_flag: record
             minimize: Thbool_t;
           end);
      {$ifdef H5_HAVE_PARALLEL}
      19: (get_mpi_atomicity: record
             flag: Phbool_t;
           end);
      20: (set_mpi_atomicity: record
             flag: Thbool_t;
           end);
      {$endif}
  end;

const
  // Values for native VOL connector group optional VOL operations
  H5VL_NATIVE_GROUP_ITERATE_OLD = 0;
  H5VL_NATIVE_GROUP_GET_OBJINFO = 1;

type
  // Hinweis: H5VL_loc_params_t stammt aus H5VLconnector.h
  PH5VL_native_group_iterate_old_t = ^TH5VL_native_group_iterate_old_t;
  TH5VL_native_group_iterate_old_t = record
    loc_params: TH5VL_loc_params_t;
    idx: Thsize_t;
    last_obj: Phsize_t;
    op: TH5G_iterate_t;
    op_data: Pointer;
  end;

  PH5VL_native_group_get_objinfo_t = ^TH5VL_native_group_get_objinfo_t;
  TH5VL_native_group_get_objinfo_t = record
    loc_params: TH5VL_loc_params_t;
    follow_link: Thbool_t;
    statbuf: PH5G_stat_t;
  end;

  PH5VL_native_group_optional_args_t = ^TH5VL_native_group_optional_args_t;
  TH5VL_native_group_optional_args_t = record
    case Integer of
      0: (iterate_old: TH5VL_native_group_iterate_old_t);
      1: (get_objinfo: TH5VL_native_group_get_objinfo_t);
  end;

const
  // Values for native VOL connector object optional VOL operations
  H5VL_NATIVE_OBJECT_GET_COMMENT = 0;
  H5VL_NATIVE_OBJECT_SET_COMMENT = 1;
  H5VL_NATIVE_OBJECT_DISABLE_MDC_FLUSHES = 2;
  H5VL_NATIVE_OBJECT_ENABLE_MDC_FLUSHES = 3;
  H5VL_NATIVE_OBJECT_ARE_MDC_FLUSHES_DISABLED = 4;
  H5VL_NATIVE_OBJECT_GET_NATIVE_INFO = 5;

type
  PH5VL_native_object_get_comment_t = ^TH5VL_native_object_get_comment_t;
  TH5VL_native_object_get_comment_t = record
    buf_size: Tsize_t;
    buf: Pointer;
    comment_len: Psize_t;
  end;

  PH5VL_native_object_get_native_info_t = ^TH5VL_native_object_get_native_info_t;
  TH5VL_native_object_get_native_info_t = record
    fields: DWord;
    ninfo: PH5O_native_info_t;
  end;

  PH5VL_native_object_optional_args_t = ^TH5VL_native_object_optional_args_t;
  TH5VL_native_object_optional_args_t = record
    case Integer of
      0: (get_comment: TH5VL_native_object_get_comment_t);
      1: (set_comment: record
            comment: PChar;
          end);
      2: (are_mdc_flushes_disabled: record
            flag: Phbool_t;
          end);
      3: (get_native_info: TH5VL_native_object_get_native_info_t);
  end;

function H5VLnative_addr_to_token(loc_id: Thid_t; addr: Thaddr_t; token: PH5O_token_t): Therr_t; cdecl; external libhdf5_serial;
function H5VLnative_token_to_addr(loc_id: Thid_t; token: TH5O_token_t; addr: Phaddr_t): Therr_t; cdecl; external libhdf5_serial;
function H5VL_native_register: Thid_t; cdecl; external libhdf5_serial;

function H5VL_NATIVE: Thid_t; inline;

{$ENDIF read_interface}

{$IFDEF read_implementation}

function H5VL_NATIVE: Thid_t;
begin
  Result := H5VL_native_register;
end;

{$ENDIF read_implementation}
