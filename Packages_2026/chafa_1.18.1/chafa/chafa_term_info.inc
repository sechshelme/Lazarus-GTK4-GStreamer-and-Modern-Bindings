{$IFDEF read_interface}

const
  CHAFA_TERM_SEQ_LENGTH_MAX = 96;
  CHAFA_TERM_SEQ_ARGS_MAX = 24;

type
  PChafaTermQuirks = ^TChafaTermQuirks;
  TChafaTermQuirks = longint;
const
  CHAFA_TERM_QUIRK_SIXEL_OVERSHOOT = 1 shl 0;

type
  PChafaTermInfoError = ^TChafaTermInfoError;
  TChafaTermInfoError = longint;
const
  CHAFA_TERM_INFO_ERROR_SEQ_TOO_LONG = 0;
  CHAFA_TERM_INFO_ERROR_BAD_ESCAPE = 1;
  CHAFA_TERM_INFO_ERROR_BAD_ARGUMENTS = 2;

type
  PChafaParseResult = ^TChafaParseResult;
  TChafaParseResult = longint;
const
  CHAFA_PARSE_SUCCESS = 0;
  CHAFA_PARSE_FAILURE = 1;
  CHAFA_PARSE_AGAIN = 2;

function chafa_term_info_error_quark: TGQuark; cdecl; external libchafa;
function chafa_term_info_new: PChafaTermInfo; cdecl; external libchafa;
function chafa_term_info_copy(term_info: PChafaTermInfo): PChafaTermInfo; cdecl; external libchafa;
procedure chafa_term_info_ref(term_info: PChafaTermInfo); cdecl; external libchafa;
procedure chafa_term_info_unref(term_info: PChafaTermInfo); cdecl; external libchafa;
function chafa_term_info_get_name(term_info: PChafaTermInfo): Pgchar; cdecl; external libchafa;
procedure chafa_term_info_set_name(term_info: PChafaTermInfo; name: Pgchar); cdecl; external libchafa;
function chafa_term_info_is_canvas_mode_supported(term_info: PChafaTermInfo; canvas_mode: TChafaCanvasMode): Tgboolean; cdecl; external libchafa;
function chafa_term_info_get_best_canvas_mode(term_info: PChafaTermInfo): TChafaCanvasMode; cdecl; external libchafa;
function chafa_term_info_is_pixel_mode_supported(term_info: PChafaTermInfo; pixel_mode: TChafaPixelMode): Tgboolean; cdecl; external libchafa;
function chafa_term_info_get_best_pixel_mode(term_info: PChafaTermInfo): TChafaPixelMode; cdecl; external libchafa;
function chafa_term_info_get_passthrough_type(term_info: PChafaTermInfo): TChafaPassthrough; cdecl; external libchafa;
function chafa_term_info_get_is_pixel_passthrough_needed(term_info: PChafaTermInfo; pixel_mode: TChafaPixelMode): Tgboolean; cdecl; external libchafa;
procedure chafa_term_info_set_is_pixel_passthrough_needed(term_info: PChafaTermInfo; pixel_mode: TChafaPixelMode; pixel_passthrough_needed: Tgboolean); cdecl; external libchafa;
function chafa_term_info_get_quirks(term_info: PChafaTermInfo): TChafaTermQuirks; cdecl; external libchafa;
procedure chafa_term_info_set_quirks(term_info: PChafaTermInfo; quirks: TChafaTermQuirks); cdecl; external libchafa;
function chafa_term_info_get_safe_symbol_tags(term_info: PChafaTermInfo): TChafaSymbolTags; cdecl; external libchafa;
procedure chafa_term_info_set_safe_symbol_tags(term_info: PChafaTermInfo; tags: TChafaSymbolTags); cdecl; external libchafa;
function chafa_term_info_get_seq(term_info: PChafaTermInfo; seq: TChafaTermSeq): Pgchar; cdecl; external libchafa;
function chafa_term_info_set_seq(term_info: PChafaTermInfo; seq: TChafaTermSeq; str: Pgchar; error: PPGError): Tgint; cdecl; external libchafa;
function chafa_term_info_have_seq(term_info: PChafaTermInfo; seq: TChafaTermSeq): Tgboolean; cdecl; external libchafa;
function chafa_term_info_emit_seq(term_info: PChafaTermInfo; seq: TChafaTermSeq): Pgchar; cdecl; varargs; external libchafa;
function chafa_term_info_emit_seq_valist(term_info: PChafaTermInfo; seq: TChafaTermSeq; args: Pva_list): Pgchar; cdecl; external libchafa;
function chafa_term_info_parse_seq(term_info: PChafaTermInfo; seq: TChafaTermSeq; input: PPgchar; input_len: Pgint; args_out: Pguint): TChafaParseResult; cdecl; external libchafa; deprecated;
function chafa_term_info_parse_seq_varargs(term_info: PChafaTermInfo; seq: TChafaTermSeq; input: PPgchar; input_len: Pgint; args_out: Pguint; n_args_out: Pgint): TChafaParseResult; cdecl; external libchafa;
function chafa_term_info_get_inherit_seq(term_info: PChafaTermInfo; seq: TChafaTermSeq): Tgboolean; cdecl; external libchafa;
procedure chafa_term_info_set_inherit_seq(term_info: PChafaTermInfo; seq: TChafaTermSeq; inherit: Tgboolean); cdecl; external libchafa;
procedure chafa_term_info_supplement(term_info: PChafaTermInfo; source: PChafaTermInfo); cdecl; external libchafa;
function chafa_term_info_chain(outer: PChafaTermInfo; inner: PChafaTermInfo): PChafaTermInfo; cdecl; external libchafa;

function CHAFA_TERM_INFO_ERROR: TGQuark;

// === Konventiert am: 29-1-25 19:14:25 ===


{$ENDIF read_interface}


{$IFDEF read_implementation}


function CHAFA_TERM_INFO_ERROR: TGQuark;
begin
  CHAFA_TERM_INFO_ERROR := chafa_term_info_error_quark;
end;


{$ENDIF read_implementation}
