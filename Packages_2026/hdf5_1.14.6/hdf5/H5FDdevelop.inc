{$IFDEF read_interface}

const
  H5FD_CLASS_VERSION = $01;

  H5FD_MEM_FHEAP_HDR = H5FD_MEM_OHDR;
  H5FD_MEM_FHEAP_IBLOCK = H5FD_MEM_OHDR;
  H5FD_MEM_FHEAP_DBLOCK = H5FD_MEM_LHEAP;
  H5FD_MEM_FHEAP_HUGE_OBJ = H5FD_MEM_DRAW;

  H5FD_MEM_FSPACE_HDR = H5FD_MEM_OHDR;
  H5FD_MEM_FSPACE_SINFO = H5FD_MEM_LHEAP;

  H5FD_MEM_SOHM_TABLE = H5FD_MEM_OHDR;
  H5FD_MEM_SOHM_INDEX = H5FD_MEM_BTREE;

  H5FD_MEM_EARRAY_HDR = H5FD_MEM_OHDR;
  H5FD_MEM_EARRAY_IBLOCK = H5FD_MEM_OHDR;
  H5FD_MEM_EARRAY_SBLOCK = H5FD_MEM_BTREE;
  H5FD_MEM_EARRAY_DBLOCK = H5FD_MEM_LHEAP;
  H5FD_MEM_EARRAY_DBLK_PAGE = H5FD_MEM_LHEAP;

  H5FD_MEM_FARRAY_HDR = H5FD_MEM_OHDR;
  H5FD_MEM_FARRAY_DBLOCK = H5FD_MEM_LHEAP;
  H5FD_MEM_FARRAY_DBLK_PAGE = H5FD_MEM_LHEAP;

type
  PH5FD_t = ^TH5FD_t;
  PH5FD_class_t = ^TH5FD_class_t;
  PH5FD_free_t = ^TH5FD_free_t;

  TH5FD_class_t = record
    version: DWord;
    value: TH5FD_class_value_t;
    name: PChar;
    maxaddr: Thaddr_t;
    fc_degree: TH5F_close_degree_t;
    terminate: function: Therr_t; cdecl;
    sb_size: function(file_: PH5FD_t): Thsize_t; cdecl;
    sb_encode: function(file_: PH5FD_t; name: PChar; p: PByte): Therr_t; cdecl;
    sb_decode: function(f: PH5FD_t; name: PChar; p: PByte): Therr_t; cdecl;
    fapl_size: Tsize_t;
    fapl_get: function(file_: PH5FD_t): Pointer; cdecl;
    fapl_copy: function(fapl: Pointer): Pointer; cdecl;
    fapl_free: function(fapl: Pointer): Therr_t; cdecl;
    dxpl_size: Tsize_t;
    dxpl_copy: function(dxpl: Pointer): Pointer; cdecl;
    dxpl_free: function(dxpl: Pointer): Therr_t; cdecl;
    open: function(name: PChar; flags: DWord; fapl: Thid_t; maxaddr: Thaddr_t): PH5FD_t; cdecl;
    close: function(file_: PH5FD_t): Therr_t; cdecl;
    cmp: function(f1: PH5FD_t; f2: PH5FD_t): LongInt; cdecl;
    query: function(f1: PH5FD_t; flags: PQWord): Therr_t; cdecl;
    get_type_map: function(file_: PH5FD_t; type_map: PH5FD_mem_t): Therr_t; cdecl;
    alloc: function(file_: PH5FD_t; &type: TH5FD_mem_t; dxpl_id: Thid_t; size: Thsize_t): Thaddr_t; cdecl;
    free: function(file_: PH5FD_t; &type: TH5FD_mem_t; dxpl_id: Thid_t; addr: Thaddr_t; size: Thsize_t): Therr_t; cdecl;
    get_eoa: function(file_: PH5FD_t; &type: TH5FD_mem_t): Thaddr_t; cdecl;
    set_eoa: function(file_: PH5FD_t; &type: TH5FD_mem_t; addr: Thaddr_t): Therr_t; cdecl;
    get_eof: function(file_: PH5FD_t; &type: TH5FD_mem_t): Thaddr_t; cdecl;
    get_handle: function(file_: PH5FD_t; fapl: Thid_t; file_handle: PPointer): Therr_t; cdecl;
    read: function(file_: PH5FD_t; &type: TH5FD_mem_t; dxpl: Thid_t; addr: Thaddr_t; size: Tsize_t; buffer: Pointer): Therr_t; cdecl;
    write: function(file_: PH5FD_t; &type: TH5FD_mem_t; dxpl: Thid_t; addr: Thaddr_t; size: Tsize_t; buffer: Pointer): Therr_t; cdecl;
    read_vector: function(file_: PH5FD_t; dxpl: Thid_t; count: DWord; types: PH5FD_mem_t; addrs: Phaddr_t; sizes: Psize_t; bufs: PPointer): Therr_t; cdecl;
    write_vector: function(file_: PH5FD_t; dxpl: Thid_t; count: DWord; types: PH5FD_mem_t; addrs: Phaddr_t; sizes: Psize_t; bufs: PPointer): Therr_t; cdecl;
    read_selection: function(file_: PH5FD_t; &type: TH5FD_mem_t; dxpl_id: Thid_t; count: Tsize_t; mem_spaces: Phid_t; file_spaces: Phid_t; offsets: Phaddr_t; element_sizes: Psize_t; bufs: PPointer): Therr_t; cdecl;
    write_selection: function(file_: PH5FD_t; &type: TH5FD_mem_t; dxpl_id: Thid_t; count: Tsize_t; mem_spaces: Phid_t; file_spaces: Phid_t; offsets: Phaddr_t; element_sizes: Psize_t; bufs: PPointer): Therr_t; cdecl;
    flush: function(file_: PH5FD_t; dxpl_id: Thid_t; closing: Thbool_t): Therr_t; cdecl;
    truncate: function(file_: PH5FD_t; dxpl_id: Thid_t; closing: Thbool_t): Therr_t; cdecl;
    lock: function(file_: PH5FD_t; rw: Thbool_t): Therr_t; cdecl;
    unlock: function(file_: PH5FD_t): Therr_t; cdecl;
    del: function(name: PChar; fapl: Thid_t): Therr_t; cdecl;
    ctl: function(file_: PH5FD_t; op_code: QWord; flags: QWord; input: Pointer; output: PPointer): Therr_t; cdecl;
    fl_map: array[0..H5FD_MEM_NTYPES - 1] of TH5FD_mem_t;
  end;

  TH5FD_free_t = record
    addr: Thaddr_t;
    size: Thsize_t;
    next: PH5FD_free_t;
  end;

  TH5FD_t = record
    driver_id: Thid_t;
    cls: PH5FD_class_t;
    fileno: QWord;
    access_flags: DWord;
    feature_flags: QWord;
    maxaddr: Thaddr_t;
    base_addr: Thaddr_t;
    threshold: Thsize_t;
    alignment: Thsize_t;
    paged_aggr: Thbool_t;
  end;

  TH5FD_init_t = function: Thid_t; cdecl;

function H5FDperform_init(op: TH5FD_init_t): Thid_t; cdecl; external libhdf5_serial;
function H5FDregister(cls: PH5FD_class_t): Thid_t; cdecl; external libhdf5_serial;
function H5FDis_driver_registered_by_name(driver_name: PChar): Thtri_t; cdecl; external libhdf5_serial;
function H5FDis_driver_registered_by_value(driver_value: TH5FD_class_value_t): Thtri_t; cdecl; external libhdf5_serial;
function H5FDunregister(driver_id: Thid_t): Therr_t; cdecl; external libhdf5_serial;
function H5FDopen(name: PChar; flags: DWord; fapl_id: Thid_t; maxaddr: Thaddr_t): PH5FD_t; cdecl; external libhdf5_serial;
function H5FDclose(file_: PH5FD_t): Therr_t; cdecl; external libhdf5_serial;
function H5FDcmp(f1: PH5FD_t; f2: PH5FD_t): LongInt; cdecl; external libhdf5_serial;
function H5FDquery(f: PH5FD_t; flags: PQWord): Therr_t; cdecl; external libhdf5_serial;
function H5FDalloc(file_: PH5FD_t; &type: TH5FD_mem_t; dxpl_id: Thid_t; size: Thsize_t): Thaddr_t; cdecl; external libhdf5_serial;
function H5FDfree(file_: PH5FD_t; &type: TH5FD_mem_t; dxpl_id: Thid_t; addr: Thaddr_t; size: Thsize_t): Therr_t; cdecl; external libhdf5_serial;
function H5FDget_eoa(file_: PH5FD_t; &type: TH5FD_mem_t): Thaddr_t; cdecl; external libhdf5_serial;
function H5FDset_eoa(file_: PH5FD_t; &type: TH5FD_mem_t; eoa: Thaddr_t): Therr_t; cdecl; external libhdf5_serial;
function H5FDget_eof(file_: PH5FD_t; &type: TH5FD_mem_t): Thaddr_t; cdecl; external libhdf5_serial;
function H5FDget_vfd_handle(file_: PH5FD_t; fapl: Thid_t; file_handle: PPointer): Therr_t; cdecl; external libhdf5_serial;
function H5FDread(file_: PH5FD_t; &type: TH5FD_mem_t; dxpl_id: Thid_t; addr: Thaddr_t; size: Tsize_t; buf: Pointer): Therr_t; cdecl; external libhdf5_serial;
function H5FDwrite(file_: PH5FD_t; &type: TH5FD_mem_t; dxpl_id: Thid_t; addr: Thaddr_t; size: Tsize_t; buf: Pointer): Therr_t; cdecl; external libhdf5_serial;
function H5FDread_vector(file_: PH5FD_t; dxpl_id: Thid_t; count: DWord; types: PH5FD_mem_t; addrs: Phaddr_t; sizes: Psize_t; bufs: PPointer): Therr_t; cdecl; external libhdf5_serial;
function H5FDwrite_vector(file_: PH5FD_t; dxpl_id: Thid_t; count: DWord; types: PH5FD_mem_t; addrs: Phaddr_t; sizes: Psize_t; bufs: PPointer): Therr_t; cdecl; external libhdf5_serial;
function H5FDread_selection(file_: PH5FD_t; &type: TH5FD_mem_t; dxpl_id: Thid_t; count: DWord; mem_spaces: Phid_t; file_spaces: Phid_t; offsets: Phaddr_t; element_sizes: Psize_t; bufs: PPointer): Therr_t; cdecl; external libhdf5_serial;
function H5FDwrite_selection(file_: PH5FD_t; &type: TH5FD_mem_t; dxpl_id: Thid_t; count: DWord; mem_spaces: Phid_t; file_spaces: Phid_t; offsets: Phaddr_t; element_sizes: Psize_t; bufs: PPointer): Therr_t; cdecl; external libhdf5_serial;
function H5FDread_vector_from_selection(file_: PH5FD_t; &type: TH5FD_mem_t; dxpl_id: Thid_t; count: DWord; mem_spaces: Phid_t; file_spaces: Phid_t; offsets: Phaddr_t; element_sizes: Psize_t; bufs: PPointer): Therr_t; cdecl; external libhdf5_serial;
function H5FDwrite_vector_from_selection(file_: PH5FD_t; &type: TH5FD_mem_t; dxpl_id: Thid_t; count: DWord; mem_spaces: Phid_t; file_spaces: Phid_t; offsets: Phaddr_t; element_sizes: Psize_t; bufs: PPointer): Therr_t; cdecl; external libhdf5_serial;
function H5FDread_from_selection(file_: PH5FD_t; &type: TH5FD_mem_t; dxpl_id: Thid_t; count: DWord; mem_space_ids: Phid_t; file_space_ids: Phid_t; offsets: Phaddr_t; element_sizes: Psize_t; bufs: PPointer): Therr_t; cdecl; external libhdf5_serial;
function H5FDwrite_from_selection(file_: PH5FD_t; &type: TH5FD_mem_t; dxpl_id: Thid_t; count: DWord; mem_space_ids: Phid_t; file_space_ids: Phid_t; offsets: Phaddr_t; element_sizes: Psize_t; bufs: PPointer): Therr_t; cdecl; external libhdf5_serial;
function H5FDflush(file_: PH5FD_t; dxpl_id: Thid_t; closing: Thbool_t): Therr_t; cdecl; external libhdf5_serial;
function H5FDtruncate(file_: PH5FD_t; dxpl_id: Thid_t; closing: Thbool_t): Therr_t; cdecl; external libhdf5_serial;
function H5FDlock(file_: PH5FD_t; rw: Thbool_t): Therr_t; cdecl; external libhdf5_serial;
function H5FDunlock(file_: PH5FD_t): Therr_t; cdecl; external libhdf5_serial;
function H5FDdelete(name: PChar; fapl_id: Thid_t): Therr_t; cdecl; external libhdf5_serial;
function H5FDctl(file_: PH5FD_t; op_code: QWord; flags: QWord; input: Pointer; output: PPointer): Therr_t; cdecl; external libhdf5_serial;

{$ENDIF read_interface}

{$IFDEF read_implementation}

{$ENDIF read_implementation}
