{$IFDEF read_interface}

const
  H5Z_CLASS_T_VERS = 1;

type
  PH5Z_cb_t = ^TH5Z_cb_t;
  TH5Z_cb_t = record
    func: TH5Z_filter_func_t;
    op_data: Pointer;
  end;

  TH5Z_can_apply_func_t = function(dcpl_id: Thid_t; type_id: Thid_t; space_id: Thid_t): Thtri_t; cdecl;
  TH5Z_set_local_func_t = function(dcpl_id: Thid_t; type_id: Thid_t; space_id: Thid_t): Therr_t; cdecl;
  TH5Z_func_t = function(flags: DWord; cd_nelmts: Tsize_t; cd_values: PDWord;
    nbytes: Tsize_t; buf_size: Psize_t; buf: PPointer): Tsize_t; cdecl;

  PH5Z_class2_t = ^TH5Z_class2_t;
  TH5Z_class2_t = record
    version: LongInt;
    id: TH5Z_filter_t;
    encoder_present: DWord;
    decoder_present: DWord;
    name: PChar;
    can_apply: TH5Z_can_apply_func_t;
    set_local: TH5Z_set_local_func_t;
    filter: TH5Z_func_t;
  end;

  PH5Z_class1_t = ^TH5Z_class1_t;
  TH5Z_class1_t = record
    id: TH5Z_filter_t;
    name: PChar;
    can_apply: TH5Z_can_apply_func_t;
    set_local: TH5Z_set_local_func_t;
    filter: TH5Z_func_t;
  end;

function H5Zregister(cls: Pointer): Therr_t; cdecl; external libhdf5_serial;
function H5Zunregister(id: TH5Z_filter_t): Therr_t; cdecl; external libhdf5_serial;

{$ENDIF read_interface}

{$IFDEF read_implementation}

{$ENDIF read_implementation}
