{$IFDEF read_interface}

type
//  PCBLAS_TRANSPOSE = ^TCBLAS_TRANSPOSE;
//  Pblasint = ^Tblasint;
  PPsingle = ^Psingle;
//  PPdouble = ^Pdouble;
//  PPointer = ^Pointer;





procedure openblas_set_num_threads(num_threads: longint); cdecl; external libopenblas;
procedure goto_set_num_threads(num_threads: longint); cdecl; external libopenblas;
function openblas_set_num_threads_local(num_threads: longint): longint; cdecl; external libopenblas;

function openblas_get_num_threads: longint; cdecl; external libopenblas;
function openblas_get_num_procs: longint; cdecl; external libopenblas;
function openblas_get_config: pchar; cdecl; external libopenblas;

function openblas_get_corename: pchar; cdecl; external libopenblas;

type
  Topenblas_dojob_callback = procedure(thread_num: longint; jobdata: Pointer; dojob_data: longint); cdecl;
  Topenblas_threads_callback = procedure(sync: longint; dojob: Topenblas_dojob_callback; numjobs: longint; jobdata_elsize: Tsize_t; jobdata: Pointer; dojob_data: longint); cdecl;

procedure openblas_set_threads_callback_function(callback: Topenblas_threads_callback); cdecl; external libopenblas;

function openblas_setaffinity(thread_idx: longint; cpusetsize: Tsize_t; cpu_set: Pcpu_set_t): longint; cdecl; external libopenblas;
function openblas_getaffinity(thread_idx: longint; cpusetsize: Tsize_t; cpu_set: Pcpu_set_t): longint; cdecl; external libopenblas;
function openblas_get_parallel: longint; cdecl; external libopenblas;

const
  OPENBLAS_SEQUENTIAL = 0;
  OPENBLAS_THREAD = 1;
  OPENBLAS_OPENMP = 2;

type
  TCBLAS_INDEX = Tsize_t;

type
  PCBLAS_ORDER = ^TCBLAS_ORDER;
  TCBLAS_ORDER = longint;

const
  CblasRowMajor = 101;
  CblasColMajor = 102;

type
  PCBLAS_TRANSPOSE = ^TCBLAS_TRANSPOSE;
  TCBLAS_TRANSPOSE = longint;

const
  CblasNoTrans = 111;
  CblasTrans = 112;
  CblasConjTrans = 113;
  CblasConjNoTrans = 114;

type
  PCBLAS_UPLO = ^TCBLAS_UPLO;
  TCBLAS_UPLO = longint;

const
  CblasUpper = 121;
  CblasLower = 122;

type
  PCBLAS_DIAG = ^TCBLAS_DIAG;
  TCBLAS_DIAG = longint;

const
  CblasNonUnit = 131;
  CblasUnit = 132;

type
  PCBLAS_SIDE = ^TCBLAS_SIDE;
  TCBLAS_SIDE = longint;

const
  CblasLeft = 141;
  CblasRight = 142;

type
  PCBLAS_LAYOUT = ^TCBLAS_LAYOUT;
  TCBLAS_LAYOUT = TCBLAS_ORDER;

function cblas_sdsdot(n: Tblasint; alpha: single; x: Psingle; incx: Tblasint; y: Psingle;
  incy: Tblasint): single; cdecl; external libopenblas;
function cblas_dsdot(n: Tblasint; x: Psingle; incx: Tblasint; y: Psingle; incy: Tblasint): double; cdecl; external libopenblas;
function cblas_sdot(n: Tblasint; x: Psingle; incx: Tblasint; y: Psingle; incy: Tblasint): single; cdecl; external libopenblas;
function cblas_ddot(n: Tblasint; x: Pdouble; incx: Tblasint; y: Pdouble; incy: Tblasint): double; cdecl; external libopenblas;

function cblas_cdotu(n: Tblasint; x: pointer; incx: Tblasint; y: pointer; incy: Tblasint): Topenblas_complex_float; cdecl; external libopenblas;
function cblas_cdotc(n: Tblasint; x: pointer; incx: Tblasint; y: pointer; incy: Tblasint): Topenblas_complex_float; cdecl; external libopenblas;
function cblas_zdotu(n: Tblasint; x: pointer; incx: Tblasint; y: pointer; incy: Tblasint): Topenblas_complex_double; cdecl; external libopenblas;
function cblas_zdotc(n: Tblasint; x: pointer; incx: Tblasint; y: pointer; incy: Tblasint): Topenblas_complex_double; cdecl; external libopenblas;

procedure cblas_cdotu_sub(n: Tblasint; x: pointer; incx: Tblasint; y: pointer; incy: Tblasint;
  ret: pointer); cdecl; external libopenblas;
procedure cblas_cdotc_sub(n: Tblasint; x: pointer; incx: Tblasint; y: pointer; incy: Tblasint;
  ret: pointer); cdecl; external libopenblas;
procedure cblas_zdotu_sub(n: Tblasint; x: pointer; incx: Tblasint; y: pointer; incy: Tblasint;
  ret: pointer); cdecl; external libopenblas;
procedure cblas_zdotc_sub(n: Tblasint; x: pointer; incx: Tblasint; y: pointer; incy: Tblasint;
  ret: pointer); cdecl; external libopenblas;

function cblas_sasum(n: Tblasint; x: Psingle; incx: Tblasint): single; cdecl; external libopenblas;
function cblas_dasum(n: Tblasint; x: Pdouble; incx: Tblasint): double; cdecl; external libopenblas;
function cblas_scasum(n: Tblasint; x: pointer; incx: Tblasint): single; cdecl; external libopenblas;
function cblas_dzasum(n: Tblasint; x: pointer; incx: Tblasint): double; cdecl; external libopenblas;

function cblas_ssum(n: Tblasint; x: Psingle; incx: Tblasint): single; cdecl; external libopenblas;
function cblas_dsum(n: Tblasint; x: Pdouble; incx: Tblasint): double; cdecl; external libopenblas;
function cblas_scsum(n: Tblasint; x: pointer; incx: Tblasint): single; cdecl; external libopenblas;
function cblas_dzsum(n: Tblasint; x: pointer; incx: Tblasint): double; cdecl; external libopenblas;

function cblas_snrm2(N: Tblasint; X: Psingle; incX: Tblasint): single; cdecl; external libopenblas;
function cblas_dnrm2(N: Tblasint; X: Pdouble; incX: Tblasint): double; cdecl; external libopenblas;
function cblas_scnrm2(N: Tblasint; X: pointer; incX: Tblasint): single; cdecl; external libopenblas;
function cblas_dznrm2(N: Tblasint; X: pointer; incX: Tblasint): double; cdecl; external libopenblas;

function cblas_isamax(n: Tblasint; x: Psingle; incx: Tblasint): TCBLAS_INDEX; cdecl; external libopenblas;
function cblas_idamax(n: Tblasint; x: Pdouble; incx: Tblasint): TCBLAS_INDEX; cdecl; external libopenblas;
function cblas_icamax(n: Tblasint; x: pointer; incx: Tblasint): TCBLAS_INDEX; cdecl; external libopenblas;
function cblas_izamax(n: Tblasint; x: pointer; incx: Tblasint): TCBLAS_INDEX; cdecl; external libopenblas;

function cblas_isamin(n: Tblasint; x: Psingle; incx: Tblasint): TCBLAS_INDEX; cdecl; external libopenblas;
function cblas_idamin(n: Tblasint; x: Pdouble; incx: Tblasint): TCBLAS_INDEX; cdecl; external libopenblas;
function cblas_icamin(n: Tblasint; x: pointer; incx: Tblasint): TCBLAS_INDEX; cdecl; external libopenblas;
function cblas_izamin(n: Tblasint; x: pointer; incx: Tblasint): TCBLAS_INDEX; cdecl; external libopenblas;

function cblas_samax(n: Tblasint; x: Psingle; incx: Tblasint): single; cdecl; external libopenblas;
function cblas_damax(n: Tblasint; x: Pdouble; incx: Tblasint): double; cdecl; external libopenblas;
function cblas_scamax(n: Tblasint; x: Pointer; incx: Tblasint): single; cdecl; external libopenblas;
function cblas_dzamax(n: Tblasint; x: Pointer; incx: Tblasint): double; cdecl; external libopenblas;

function cblas_samin(n: Tblasint; x: Psingle; incx: Tblasint): single; cdecl; external libopenblas;
function cblas_damin(n: Tblasint; x: Pdouble; incx: Tblasint): double; cdecl; external libopenblas;
function cblas_scamin(n: Tblasint; x: Pointer; incx: Tblasint): single; cdecl; external libopenblas;
function cblas_dzamin(n: Tblasint; x: Pointer; incx: Tblasint): double; cdecl; external libopenblas;

function cblas_ismax(n: Tblasint; x: Psingle; incx: Tblasint): TCBLAS_INDEX; cdecl; external libopenblas;
function cblas_idmax(n: Tblasint; x: Pdouble; incx: Tblasint): TCBLAS_INDEX; cdecl; external libopenblas;
function cblas_icmax(n: Tblasint; x: pointer; incx: Tblasint): TCBLAS_INDEX; cdecl; external libopenblas;
function cblas_izmax(n: Tblasint; x: pointer; incx: Tblasint): TCBLAS_INDEX; cdecl; external libopenblas;

function cblas_ismin(n: Tblasint; x: Psingle; incx: Tblasint): TCBLAS_INDEX; cdecl; external libopenblas;
function cblas_idmin(n: Tblasint; x: Pdouble; incx: Tblasint): TCBLAS_INDEX; cdecl; external libopenblas;
function cblas_icmin(n: Tblasint; x: pointer; incx: Tblasint): TCBLAS_INDEX; cdecl; external libopenblas;
function cblas_izmin(n: Tblasint; x: pointer; incx: Tblasint): TCBLAS_INDEX; cdecl; external libopenblas;

procedure cblas_saxpy(n: Tblasint; alpha: single; x: Psingle; incx: Tblasint; y: Psingle;
  incy: Tblasint); cdecl; external libopenblas;
procedure cblas_daxpy(n: Tblasint; alpha: double; x: Pdouble; incx: Tblasint; y: Pdouble;
  incy: Tblasint); cdecl; external libopenblas;
procedure cblas_caxpy(n: Tblasint; alpha: pointer; x: pointer; incx: Tblasint; y: pointer;
  incy: Tblasint); cdecl; external libopenblas;
procedure cblas_zaxpy(n: Tblasint; alpha: pointer; x: pointer; incx: Tblasint; y: pointer;
  incy: Tblasint); cdecl; external libopenblas;

procedure cblas_caxpyc(n: Tblasint; alpha: Pointer; x: Pointer; incx: Tblasint; y: Pointer; incy: Tblasint); cdecl; external libopenblas;
procedure cblas_zaxpyc(n: Tblasint; alpha: Pointer; x: Pointer; incx: Tblasint; y: Pointer; incy: Tblasint); cdecl; external libopenblas;

procedure cblas_scopy(n: Tblasint; x: Psingle; incx: Tblasint; y: Psingle; incy: Tblasint); cdecl; external libopenblas;
procedure cblas_dcopy(n: Tblasint; x: Pdouble; incx: Tblasint; y: Pdouble; incy: Tblasint); cdecl; external libopenblas;
procedure cblas_ccopy(n: Tblasint; x: pointer; incx: Tblasint; y: pointer; incy: Tblasint); cdecl; external libopenblas;
procedure cblas_zcopy(n: Tblasint; x: pointer; incx: Tblasint; y: pointer; incy: Tblasint); cdecl; external libopenblas;

procedure cblas_sswap(n: Tblasint; x: Psingle; incx: Tblasint; y: Psingle; incy: Tblasint); cdecl; external libopenblas;
procedure cblas_dswap(n: Tblasint; x: Pdouble; incx: Tblasint; y: Pdouble; incy: Tblasint); cdecl; external libopenblas;
procedure cblas_cswap(n: Tblasint; x: pointer; incx: Tblasint; y: pointer; incy: Tblasint); cdecl; external libopenblas;
procedure cblas_zswap(n: Tblasint; x: pointer; incx: Tblasint; y: pointer; incy: Tblasint); cdecl; external libopenblas;

procedure cblas_srot(N: Tblasint; X: Psingle; incX: Tblasint; Y: Psingle; incY: Tblasint;
  c: single; s: single); cdecl; external libopenblas;
procedure cblas_drot(N: Tblasint; X: Pdouble; incX: Tblasint; Y: Pdouble; incY: Tblasint;
  c: double; s: double); cdecl; external libopenblas;
procedure cblas_csrot(n: Tblasint; x: pointer; incx: Tblasint; y: pointer; incY: Tblasint;
  c: single; s: single); cdecl; external libopenblas;
procedure cblas_zdrot(n: Tblasint; x: pointer; incx: Tblasint; y: pointer; incY: Tblasint;
  c: double; s: double); cdecl; external libopenblas;

procedure cblas_srotg(a: Psingle; b: Psingle; c: Psingle; s: Psingle); cdecl; external libopenblas;
procedure cblas_drotg(a: Pdouble; b: Pdouble; c: Pdouble; s: Pdouble); cdecl; external libopenblas;
procedure cblas_crotg(a: pointer; b: pointer; c: Psingle; s: pointer); cdecl; external libopenblas;
procedure cblas_zrotg(a: pointer; b: pointer; c: Pdouble; s: pointer); cdecl; external libopenblas;

procedure cblas_srotm(N: Tblasint; X: Psingle; incX: Tblasint; Y: Psingle; incY: Tblasint;
  P: Psingle); cdecl; external libopenblas;
procedure cblas_drotm(N: Tblasint; X: Pdouble; incX: Tblasint; Y: Pdouble; incY: Tblasint;
  P: Pdouble); cdecl; external libopenblas;

procedure cblas_srotmg(d1: Psingle; d2: Psingle; b1: Psingle; b2: single; P: Psingle); cdecl; external libopenblas;
procedure cblas_drotmg(d1: Pdouble; d2: Pdouble; b1: Pdouble; b2: double; P: Pdouble); cdecl; external libopenblas;

procedure cblas_sscal(N: Tblasint; alpha: single; X: Psingle; incX: Tblasint); cdecl; external libopenblas;
procedure cblas_dscal(N: Tblasint; alpha: double; X: Pdouble; incX: Tblasint); cdecl; external libopenblas;
procedure cblas_cscal(N: Tblasint; alpha: pointer; X: pointer; incX: Tblasint); cdecl; external libopenblas;
procedure cblas_zscal(N: Tblasint; alpha: pointer; X: pointer; incX: Tblasint); cdecl; external libopenblas;
procedure cblas_csscal(N: Tblasint; alpha: single; X: pointer; incX: Tblasint); cdecl; external libopenblas;
procedure cblas_zdscal(N: Tblasint; alpha: double; X: pointer; incX: Tblasint); cdecl; external libopenblas;

procedure cblas_sgemv(order: TCBLAS_ORDER; trans: TCBLAS_TRANSPOSE; m: Tblasint; n: Tblasint; alpha: single;
  a: Psingle; lda: Tblasint; x: Psingle; incx: Tblasint; beta: single;
  y: Psingle; incy: Tblasint); cdecl; external libopenblas;
procedure cblas_dgemv(order: TCBLAS_ORDER; trans: TCBLAS_TRANSPOSE; m: Tblasint; n: Tblasint; alpha: double;
  a: Pdouble; lda: Tblasint; x: Pdouble; incx: Tblasint; beta: double;
  y: Pdouble; incy: Tblasint); cdecl; external libopenblas;
procedure cblas_cgemv(order: TCBLAS_ORDER; trans: TCBLAS_TRANSPOSE; m: Tblasint; n: Tblasint; alpha: pointer;
  a: pointer; lda: Tblasint; x: pointer; incx: Tblasint; beta: pointer;
  y: pointer; incy: Tblasint); cdecl; external libopenblas;
procedure cblas_zgemv(order: TCBLAS_ORDER; trans: TCBLAS_TRANSPOSE; m: Tblasint; n: Tblasint; alpha: pointer;
  a: pointer; lda: Tblasint; x: pointer; incx: Tblasint; beta: pointer;
  y: pointer; incy: Tblasint); cdecl; external libopenblas;

procedure cblas_sger(order: TCBLAS_ORDER; M: Tblasint; N: Tblasint; alpha: single; X: Psingle;
  incX: Tblasint; Y: Psingle; incY: Tblasint; A: Psingle; lda: Tblasint); cdecl; external libopenblas;
procedure cblas_dger(order: TCBLAS_ORDER; M: Tblasint; N: Tblasint; alpha: double; X: Pdouble;
  incX: Tblasint; Y: Pdouble; incY: Tblasint; A: Pdouble; lda: Tblasint); cdecl; external libopenblas;
procedure cblas_cgeru(order: TCBLAS_ORDER; M: Tblasint; N: Tblasint; alpha: pointer; X: pointer;
  incX: Tblasint; Y: pointer; incY: Tblasint; A: pointer; lda: Tblasint); cdecl; external libopenblas;
procedure cblas_cgerc(order: TCBLAS_ORDER; M: Tblasint; N: Tblasint; alpha: pointer; X: pointer;
  incX: Tblasint; Y: pointer; incY: Tblasint; A: pointer; lda: Tblasint); cdecl; external libopenblas;
procedure cblas_zgeru(order: TCBLAS_ORDER; M: Tblasint; N: Tblasint; alpha: pointer; X: pointer;
  incX: Tblasint; Y: pointer; incY: Tblasint; A: pointer; lda: Tblasint); cdecl; external libopenblas;
procedure cblas_zgerc(order: TCBLAS_ORDER; M: Tblasint; N: Tblasint; alpha: pointer; X: pointer;
  incX: Tblasint; Y: pointer; incY: Tblasint; A: pointer; lda: Tblasint); cdecl; external libopenblas;

procedure cblas_strsv(order: TCBLAS_ORDER; Uplo: TCBLAS_UPLO; TransA: TCBLAS_TRANSPOSE; Diag: TCBLAS_DIAG; N: Tblasint;
  A: Psingle; lda: Tblasint; X: Psingle; incX: Tblasint); cdecl; external libopenblas;
procedure cblas_dtrsv(order: TCBLAS_ORDER; Uplo: TCBLAS_UPLO; TransA: TCBLAS_TRANSPOSE; Diag: TCBLAS_DIAG; N: Tblasint;
  A: Pdouble; lda: Tblasint; X: Pdouble; incX: Tblasint); cdecl; external libopenblas;
procedure cblas_ctrsv(order: TCBLAS_ORDER; Uplo: TCBLAS_UPLO; TransA: TCBLAS_TRANSPOSE; Diag: TCBLAS_DIAG; N: Tblasint;
  A: pointer; lda: Tblasint; X: pointer; incX: Tblasint); cdecl; external libopenblas;
procedure cblas_ztrsv(order: TCBLAS_ORDER; Uplo: TCBLAS_UPLO; TransA: TCBLAS_TRANSPOSE; Diag: TCBLAS_DIAG; N: Tblasint;
  A: pointer; lda: Tblasint; X: pointer; incX: Tblasint); cdecl; external libopenblas;
procedure cblas_strmv(order: TCBLAS_ORDER; Uplo: TCBLAS_UPLO; TransA: TCBLAS_TRANSPOSE; Diag: TCBLAS_DIAG; N: Tblasint;
  A: Psingle; lda: Tblasint; X: Psingle; incX: Tblasint); cdecl; external libopenblas;
procedure cblas_dtrmv(order: TCBLAS_ORDER; Uplo: TCBLAS_UPLO; TransA: TCBLAS_TRANSPOSE; Diag: TCBLAS_DIAG; N: Tblasint;
  A: Pdouble; lda: Tblasint; X: Pdouble; incX: Tblasint); cdecl; external libopenblas;
procedure cblas_ctrmv(order: TCBLAS_ORDER; Uplo: TCBLAS_UPLO; TransA: TCBLAS_TRANSPOSE; Diag: TCBLAS_DIAG; N: Tblasint;
  A: pointer; lda: Tblasint; X: pointer; incX: Tblasint); cdecl; external libopenblas;
procedure cblas_ztrmv(order: TCBLAS_ORDER; Uplo: TCBLAS_UPLO; TransA: TCBLAS_TRANSPOSE; Diag: TCBLAS_DIAG; N: Tblasint;
  A: pointer; lda: Tblasint; X: pointer; incX: Tblasint); cdecl; external libopenblas;

procedure cblas_ssyr(order: TCBLAS_ORDER; Uplo: TCBLAS_UPLO; N: Tblasint; alpha: single; X: Psingle;
  incX: Tblasint; A: Psingle; lda: Tblasint); cdecl; external libopenblas;
procedure cblas_dsyr(order: TCBLAS_ORDER; Uplo: TCBLAS_UPLO; N: Tblasint; alpha: double; X: Pdouble;
  incX: Tblasint; A: Pdouble; lda: Tblasint); cdecl; external libopenblas;
procedure cblas_cher(order: TCBLAS_ORDER; Uplo: TCBLAS_UPLO; N: Tblasint; alpha: single; X: pointer;
  incX: Tblasint; A: pointer; lda: Tblasint); cdecl; external libopenblas;
procedure cblas_zher(order: TCBLAS_ORDER; Uplo: TCBLAS_UPLO; N: Tblasint; alpha: double; X: pointer;
  incX: Tblasint; A: pointer; lda: Tblasint); cdecl; external libopenblas;

procedure cblas_ssyr2(order: TCBLAS_ORDER; Uplo: TCBLAS_UPLO; N: Tblasint; alpha: single; X: Psingle;
  incX: Tblasint; Y: Psingle; incY: Tblasint; A: Psingle; lda: Tblasint); cdecl; external libopenblas;
procedure cblas_dsyr2(order: TCBLAS_ORDER; Uplo: TCBLAS_UPLO; N: Tblasint; alpha: double; X: Pdouble;
  incX: Tblasint; Y: Pdouble; incY: Tblasint; A: Pdouble; lda: Tblasint); cdecl; external libopenblas;
procedure cblas_cher2(order: TCBLAS_ORDER; Uplo: TCBLAS_UPLO; N: Tblasint; alpha: pointer; X: pointer;
  incX: Tblasint; Y: pointer; incY: Tblasint; A: pointer; lda: Tblasint); cdecl; external libopenblas;
procedure cblas_zher2(order: TCBLAS_ORDER; Uplo: TCBLAS_UPLO; N: Tblasint; alpha: pointer; X: pointer;
  incX: Tblasint; Y: pointer; incY: Tblasint; A: pointer; lda: Tblasint); cdecl; external libopenblas;

procedure cblas_sgbmv(order: TCBLAS_ORDER; TransA: TCBLAS_TRANSPOSE; M: Tblasint; N: Tblasint; KL: Tblasint;
  KU: Tblasint; alpha: single; A: Psingle; lda: Tblasint; X: Psingle;
  incX: Tblasint; beta: single; Y: Psingle; incY: Tblasint); cdecl; external libopenblas;
procedure cblas_dgbmv(order: TCBLAS_ORDER; TransA: TCBLAS_TRANSPOSE; M: Tblasint; N: Tblasint; KL: Tblasint;
  KU: Tblasint; alpha: double; A: Pdouble; lda: Tblasint; X: Pdouble;
  incX: Tblasint; beta: double; Y: Pdouble; incY: Tblasint); cdecl; external libopenblas;
procedure cblas_cgbmv(order: TCBLAS_ORDER; TransA: TCBLAS_TRANSPOSE; M: Tblasint; N: Tblasint; KL: Tblasint;
  KU: Tblasint; alpha: pointer; A: pointer; lda: Tblasint; X: pointer;
  incX: Tblasint; beta: pointer; Y: pointer; incY: Tblasint); cdecl; external libopenblas;
procedure cblas_zgbmv(order: TCBLAS_ORDER; TransA: TCBLAS_TRANSPOSE; M: Tblasint; N: Tblasint; KL: Tblasint;
  KU: Tblasint; alpha: pointer; A: pointer; lda: Tblasint; X: pointer;
  incX: Tblasint; beta: pointer; Y: pointer; incY: Tblasint); cdecl; external libopenblas;
procedure cblas_ssbmv(order: TCBLAS_ORDER; Uplo: TCBLAS_UPLO; N: Tblasint; K: Tblasint; alpha: single;
  A: Psingle; lda: Tblasint; X: Psingle; incX: Tblasint; beta: single;
  Y: Psingle; incY: Tblasint); cdecl; external libopenblas;
procedure cblas_dsbmv(order: TCBLAS_ORDER; Uplo: TCBLAS_UPLO; N: Tblasint; K: Tblasint; alpha: double;
  A: Pdouble; lda: Tblasint; X: Pdouble; incX: Tblasint; beta: double;
  Y: Pdouble; incY: Tblasint); cdecl; external libopenblas;

procedure cblas_stbmv(order: TCBLAS_ORDER; Uplo: TCBLAS_UPLO; TransA: TCBLAS_TRANSPOSE; Diag: TCBLAS_DIAG; N: Tblasint;
  K: Tblasint; A: Psingle; lda: Tblasint; X: Psingle; incX: Tblasint); cdecl; external libopenblas;
procedure cblas_dtbmv(order: TCBLAS_ORDER; Uplo: TCBLAS_UPLO; TransA: TCBLAS_TRANSPOSE; Diag: TCBLAS_DIAG; N: Tblasint;
  K: Tblasint; A: Pdouble; lda: Tblasint; X: Pdouble; incX: Tblasint); cdecl; external libopenblas;
procedure cblas_ctbmv(order: TCBLAS_ORDER; Uplo: TCBLAS_UPLO; TransA: TCBLAS_TRANSPOSE; Diag: TCBLAS_DIAG; N: Tblasint;
  K: Tblasint; A: pointer; lda: Tblasint; X: pointer; incX: Tblasint); cdecl; external libopenblas;
procedure cblas_ztbmv(order: TCBLAS_ORDER; Uplo: TCBLAS_UPLO; TransA: TCBLAS_TRANSPOSE; Diag: TCBLAS_DIAG; N: Tblasint;
  K: Tblasint; A: pointer; lda: Tblasint; X: pointer; incX: Tblasint); cdecl; external libopenblas;
procedure cblas_stbsv(order: TCBLAS_ORDER; Uplo: TCBLAS_UPLO; TransA: TCBLAS_TRANSPOSE; Diag: TCBLAS_DIAG; N: Tblasint;
  K: Tblasint; A: Psingle; lda: Tblasint; X: Psingle; incX: Tblasint); cdecl; external libopenblas;
procedure cblas_dtbsv(order: TCBLAS_ORDER; Uplo: TCBLAS_UPLO; TransA: TCBLAS_TRANSPOSE; Diag: TCBLAS_DIAG; N: Tblasint;
  K: Tblasint; A: Pdouble; lda: Tblasint; X: Pdouble; incX: Tblasint); cdecl; external libopenblas;
procedure cblas_ctbsv(order: TCBLAS_ORDER; Uplo: TCBLAS_UPLO; TransA: TCBLAS_TRANSPOSE; Diag: TCBLAS_DIAG; N: Tblasint;
  K: Tblasint; A: pointer; lda: Tblasint; X: pointer; incX: Tblasint); cdecl; external libopenblas;
procedure cblas_ztbsv(order: TCBLAS_ORDER; Uplo: TCBLAS_UPLO; TransA: TCBLAS_TRANSPOSE; Diag: TCBLAS_DIAG; N: Tblasint;
  K: Tblasint; A: pointer; lda: Tblasint; X: pointer; incX: Tblasint); cdecl; external libopenblas;

procedure cblas_stpmv(order: TCBLAS_ORDER; Uplo: TCBLAS_UPLO; TransA: TCBLAS_TRANSPOSE; Diag: TCBLAS_DIAG; N: Tblasint;
  Ap: Psingle; X: Psingle; incX: Tblasint); cdecl; external libopenblas;
procedure cblas_dtpmv(order: TCBLAS_ORDER; Uplo: TCBLAS_UPLO; TransA: TCBLAS_TRANSPOSE; Diag: TCBLAS_DIAG; N: Tblasint;
  Ap: Pdouble; X: Pdouble; incX: Tblasint); cdecl; external libopenblas;
procedure cblas_ctpmv(order: TCBLAS_ORDER; Uplo: TCBLAS_UPLO; TransA: TCBLAS_TRANSPOSE; Diag: TCBLAS_DIAG; N: Tblasint;
  Ap: pointer; X: pointer; incX: Tblasint); cdecl; external libopenblas;
procedure cblas_ztpmv(order: TCBLAS_ORDER; Uplo: TCBLAS_UPLO; TransA: TCBLAS_TRANSPOSE; Diag: TCBLAS_DIAG; N: Tblasint;
  Ap: pointer; X: pointer; incX: Tblasint); cdecl; external libopenblas;
procedure cblas_stpsv(order: TCBLAS_ORDER; Uplo: TCBLAS_UPLO; TransA: TCBLAS_TRANSPOSE; Diag: TCBLAS_DIAG; N: Tblasint;
  Ap: Psingle; X: Psingle; incX: Tblasint); cdecl; external libopenblas;
procedure cblas_dtpsv(order: TCBLAS_ORDER; Uplo: TCBLAS_UPLO; TransA: TCBLAS_TRANSPOSE; Diag: TCBLAS_DIAG; N: Tblasint;
  Ap: Pdouble; X: Pdouble; incX: Tblasint); cdecl; external libopenblas;
procedure cblas_ctpsv(order: TCBLAS_ORDER; Uplo: TCBLAS_UPLO; TransA: TCBLAS_TRANSPOSE; Diag: TCBLAS_DIAG; N: Tblasint;
  Ap: pointer; X: pointer; incX: Tblasint); cdecl; external libopenblas;
procedure cblas_ztpsv(order: TCBLAS_ORDER; Uplo: TCBLAS_UPLO; TransA: TCBLAS_TRANSPOSE; Diag: TCBLAS_DIAG; N: Tblasint;
  Ap: pointer; X: pointer; incX: Tblasint); cdecl; external libopenblas;

procedure cblas_ssymv(order: TCBLAS_ORDER; Uplo: TCBLAS_UPLO; N: Tblasint; alpha: single; A: Psingle;
  lda: Tblasint; X: Psingle; incX: Tblasint; beta: single; Y: Psingle;
  incY: Tblasint); cdecl; external libopenblas;
procedure cblas_dsymv(order: TCBLAS_ORDER; Uplo: TCBLAS_UPLO; N: Tblasint; alpha: double; A: Pdouble;
  lda: Tblasint; X: Pdouble; incX: Tblasint; beta: double; Y: Pdouble;
  incY: Tblasint); cdecl; external libopenblas;
procedure cblas_chemv(order: TCBLAS_ORDER; Uplo: TCBLAS_UPLO; N: Tblasint; alpha: pointer; A: pointer;
  lda: Tblasint; X: pointer; incX: Tblasint; beta: pointer; Y: pointer;
  incY: Tblasint); cdecl; external libopenblas;
procedure cblas_zhemv(order: TCBLAS_ORDER; Uplo: TCBLAS_UPLO; N: Tblasint; alpha: pointer; A: pointer;
  lda: Tblasint; X: pointer; incX: Tblasint; beta: pointer; Y: pointer;
  incY: Tblasint); cdecl; external libopenblas;

procedure cblas_sspmv(order: TCBLAS_ORDER; Uplo: TCBLAS_UPLO; N: Tblasint; alpha: single; Ap: Psingle;
  X: Psingle; incX: Tblasint; beta: single; Y: Psingle; incY: Tblasint); cdecl; external libopenblas;
procedure cblas_dspmv(order: TCBLAS_ORDER; Uplo: TCBLAS_UPLO; N: Tblasint; alpha: double; Ap: Pdouble;
  X: Pdouble; incX: Tblasint; beta: double; Y: Pdouble; incY: Tblasint); cdecl; external libopenblas;

procedure cblas_sspr(order: TCBLAS_ORDER; Uplo: TCBLAS_UPLO; N: Tblasint; alpha: single; X: Psingle;
  incX: Tblasint; Ap: Psingle); cdecl; external libopenblas;
procedure cblas_dspr(order: TCBLAS_ORDER; Uplo: TCBLAS_UPLO; N: Tblasint; alpha: double; X: Pdouble;
  incX: Tblasint; Ap: Pdouble); cdecl; external libopenblas;
procedure cblas_chpr(order: TCBLAS_ORDER; Uplo: TCBLAS_UPLO; N: Tblasint; alpha: single; X: pointer;
  incX: Tblasint; A: pointer); cdecl; external libopenblas;
procedure cblas_zhpr(order: TCBLAS_ORDER; Uplo: TCBLAS_UPLO; N: Tblasint; alpha: double; X: pointer;
  incX: Tblasint; A: pointer); cdecl; external libopenblas;

procedure cblas_sspr2(order: TCBLAS_ORDER; Uplo: TCBLAS_UPLO; N: Tblasint; alpha: single; X: Psingle;
  incX: Tblasint; Y: Psingle; incY: Tblasint; A: Psingle); cdecl; external libopenblas;
procedure cblas_dspr2(order: TCBLAS_ORDER; Uplo: TCBLAS_UPLO; N: Tblasint; alpha: double; X: Pdouble;
  incX: Tblasint; Y: Pdouble; incY: Tblasint; A: Pdouble); cdecl; external libopenblas;
procedure cblas_chpr2(order: TCBLAS_ORDER; Uplo: TCBLAS_UPLO; N: Tblasint; alpha: pointer; X: pointer;
  incX: Tblasint; Y: pointer; incY: Tblasint; Ap: pointer); cdecl; external libopenblas;
procedure cblas_zhpr2(order: TCBLAS_ORDER; Uplo: TCBLAS_UPLO; N: Tblasint; alpha: pointer; X: pointer;
  incX: Tblasint; Y: pointer; incY: Tblasint; Ap: pointer); cdecl; external libopenblas;

procedure cblas_chbmv(order: TCBLAS_ORDER; Uplo: TCBLAS_UPLO; N: Tblasint; K: Tblasint; alpha: pointer;
  A: pointer; lda: Tblasint; X: pointer; incX: Tblasint; beta: pointer;
  Y: pointer; incY: Tblasint); cdecl; external libopenblas;
procedure cblas_zhbmv(order: TCBLAS_ORDER; Uplo: TCBLAS_UPLO; N: Tblasint; K: Tblasint; alpha: pointer;
  A: pointer; lda: Tblasint; X: pointer; incX: Tblasint; beta: pointer;
  Y: pointer; incY: Tblasint); cdecl; external libopenblas;

procedure cblas_chpmv(order: TCBLAS_ORDER; Uplo: TCBLAS_UPLO; N: Tblasint; alpha: pointer; Ap: pointer;
  X: pointer; incX: Tblasint; beta: pointer; Y: pointer; incY: Tblasint); cdecl; external libopenblas;
procedure cblas_zhpmv(order: TCBLAS_ORDER; Uplo: TCBLAS_UPLO; N: Tblasint; alpha: pointer; Ap: pointer;
  X: pointer; incX: Tblasint; beta: pointer; Y: pointer; incY: Tblasint); cdecl; external libopenblas;

procedure cblas_sgemm(Order: TCBLAS_ORDER; TransA: TCBLAS_TRANSPOSE; TransB: TCBLAS_TRANSPOSE; M: Tblasint; N: Tblasint;
  K: Tblasint; alpha: single; A: Psingle; lda: Tblasint; B: Psingle;
  ldb: Tblasint; beta: single; C: Psingle; ldc: Tblasint); cdecl; external libopenblas;
procedure cblas_dgemm(Order: TCBLAS_ORDER; TransA: TCBLAS_TRANSPOSE; TransB: TCBLAS_TRANSPOSE; M: Tblasint; N: Tblasint;
  K: Tblasint; alpha: double; A: Pdouble; lda: Tblasint; B: Pdouble;
  ldb: Tblasint; beta: double; C: Pdouble; ldc: Tblasint); cdecl; external libopenblas;
procedure cblas_cgemm(Order: TCBLAS_ORDER; TransA: TCBLAS_TRANSPOSE; TransB: TCBLAS_TRANSPOSE; M: Tblasint; N: Tblasint;
  K: Tblasint; alpha: pointer; A: pointer; lda: Tblasint; B: pointer;
  ldb: Tblasint; beta: pointer; C: pointer; ldc: Tblasint); cdecl; external libopenblas;
procedure cblas_cgemm3m(Order: TCBLAS_ORDER; TransA: TCBLAS_TRANSPOSE; TransB: TCBLAS_TRANSPOSE; M: Tblasint; N: Tblasint;
  K: Tblasint; alpha: pointer; A: pointer; lda: Tblasint; B: pointer;
  ldb: Tblasint; beta: pointer; C: pointer; ldc: Tblasint); cdecl; external libopenblas;
procedure cblas_zgemm(Order: TCBLAS_ORDER; TransA: TCBLAS_TRANSPOSE; TransB: TCBLAS_TRANSPOSE; M: Tblasint; N: Tblasint;
  K: Tblasint; alpha: pointer; A: pointer; lda: Tblasint; B: pointer;
  ldb: Tblasint; beta: pointer; C: pointer; ldc: Tblasint); cdecl; external libopenblas;
procedure cblas_zgemm3m(Order: TCBLAS_ORDER; TransA: TCBLAS_TRANSPOSE; TransB: TCBLAS_TRANSPOSE; M: Tblasint; N: Tblasint;
  K: Tblasint; alpha: pointer; A: pointer; lda: Tblasint; B: pointer;
  ldb: Tblasint; beta: pointer; C: pointer; ldc: Tblasint); cdecl; external libopenblas;

procedure cblas_sgemmt(Order: TCBLAS_ORDER; Uplo: TCBLAS_UPLO; TransA: TCBLAS_TRANSPOSE; TransB: TCBLAS_TRANSPOSE; M: Tblasint; K: Tblasint;
  alpha: single; A: Psingle; lda: Tblasint; B: Psingle; ldb: Tblasint; beta: single; C: Psingle; ldc: Tblasint); cdecl; external libopenblas;
procedure cblas_dgemmt(Order: TCBLAS_ORDER; Uplo: TCBLAS_UPLO; TransA: TCBLAS_TRANSPOSE; TransB: TCBLAS_TRANSPOSE; M: Tblasint; K: Tblasint;
  alpha: double; A: Pdouble; lda: Tblasint; B: Pdouble; ldb: Tblasint; beta: double; C: Pdouble; ldc: Tblasint); cdecl; external libopenblas;
procedure cblas_cgemmt(Order: TCBLAS_ORDER; Uplo: TCBLAS_UPLO; TransA: TCBLAS_TRANSPOSE; TransB: TCBLAS_TRANSPOSE; M: Tblasint; K: Tblasint;
  alpha: Pointer; A: Pointer; lda: Tblasint; B: Pointer; ldb: Tblasint; beta: Pointer; C: Pointer; ldc: Tblasint); cdecl; external libopenblas;
procedure cblas_zgemmt(Order: TCBLAS_ORDER; Uplo: TCBLAS_UPLO; TransA: TCBLAS_TRANSPOSE; TransB: TCBLAS_TRANSPOSE; M: Tblasint; K: Tblasint;
  alpha: Pointer; A: Pointer; lda: Tblasint; B: Pointer; ldb: Tblasint; beta: Pointer; C: Pointer; ldc: Tblasint); cdecl; external libopenblas;

procedure cblas_ssymm(Order: TCBLAS_ORDER; Side: TCBLAS_SIDE; Uplo: TCBLAS_UPLO; M: Tblasint; N: Tblasint;
  alpha: single; A: Psingle; lda: Tblasint; B: Psingle; ldb: Tblasint;
  beta: single; C: Psingle; ldc: Tblasint); cdecl; external libopenblas;
procedure cblas_dsymm(Order: TCBLAS_ORDER; Side: TCBLAS_SIDE; Uplo: TCBLAS_UPLO; M: Tblasint; N: Tblasint;
  alpha: double; A: Pdouble; lda: Tblasint; B: Pdouble; ldb: Tblasint;
  beta: double; C: Pdouble; ldc: Tblasint); cdecl; external libopenblas;
procedure cblas_csymm(Order: TCBLAS_ORDER; Side: TCBLAS_SIDE; Uplo: TCBLAS_UPLO; M: Tblasint; N: Tblasint;
  alpha: pointer; A: pointer; lda: Tblasint; B: pointer; ldb: Tblasint;
  beta: pointer; C: pointer; ldc: Tblasint); cdecl; external libopenblas;
procedure cblas_zsymm(Order: TCBLAS_ORDER; Side: TCBLAS_SIDE; Uplo: TCBLAS_UPLO; M: Tblasint; N: Tblasint;
  alpha: pointer; A: pointer; lda: Tblasint; B: pointer; ldb: Tblasint;
  beta: pointer; C: pointer; ldc: Tblasint); cdecl; external libopenblas;

procedure cblas_ssyrk(Order: TCBLAS_ORDER; Uplo: TCBLAS_UPLO; Trans: TCBLAS_TRANSPOSE; N: Tblasint; K: Tblasint;
  alpha: single; A: Psingle; lda: Tblasint; beta: single; C: Psingle;
  ldc: Tblasint); cdecl; external libopenblas;
procedure cblas_dsyrk(Order: TCBLAS_ORDER; Uplo: TCBLAS_UPLO; Trans: TCBLAS_TRANSPOSE; N: Tblasint; K: Tblasint;
  alpha: double; A: Pdouble; lda: Tblasint; beta: double; C: Pdouble;
  ldc: Tblasint); cdecl; external libopenblas;
procedure cblas_csyrk(Order: TCBLAS_ORDER; Uplo: TCBLAS_UPLO; Trans: TCBLAS_TRANSPOSE; N: Tblasint; K: Tblasint;
  alpha: pointer; A: pointer; lda: Tblasint; beta: pointer; C: pointer;
  ldc: Tblasint); cdecl; external libopenblas;
procedure cblas_zsyrk(Order: TCBLAS_ORDER; Uplo: TCBLAS_UPLO; Trans: TCBLAS_TRANSPOSE; N: Tblasint; K: Tblasint;
  alpha: pointer; A: pointer; lda: Tblasint; beta: pointer; C: pointer;
  ldc: Tblasint); cdecl; external libopenblas;

procedure cblas_ssyr2k(Order: TCBLAS_ORDER; Uplo: TCBLAS_UPLO; Trans: TCBLAS_TRANSPOSE; N: Tblasint; K: Tblasint;
  alpha: single; A: Psingle; lda: Tblasint; B: Psingle; ldb: Tblasint;
  beta: single; C: Psingle; ldc: Tblasint); cdecl; external libopenblas;
procedure cblas_dsyr2k(Order: TCBLAS_ORDER; Uplo: TCBLAS_UPLO; Trans: TCBLAS_TRANSPOSE; N: Tblasint; K: Tblasint;
  alpha: double; A: Pdouble; lda: Tblasint; B: Pdouble; ldb: Tblasint;
  beta: double; C: Pdouble; ldc: Tblasint); cdecl; external libopenblas;
procedure cblas_csyr2k(Order: TCBLAS_ORDER; Uplo: TCBLAS_UPLO; Trans: TCBLAS_TRANSPOSE; N: Tblasint; K: Tblasint;
  alpha: pointer; A: pointer; lda: Tblasint; B: pointer; ldb: Tblasint;
  beta: pointer; C: pointer; ldc: Tblasint); cdecl; external libopenblas;
procedure cblas_zsyr2k(Order: TCBLAS_ORDER; Uplo: TCBLAS_UPLO; Trans: TCBLAS_TRANSPOSE; N: Tblasint; K: Tblasint;
  alpha: pointer; A: pointer; lda: Tblasint; B: pointer; ldb: Tblasint;
  beta: pointer; C: pointer; ldc: Tblasint); cdecl; external libopenblas;

procedure cblas_strmm(Order: TCBLAS_ORDER; Side: TCBLAS_SIDE; Uplo: TCBLAS_UPLO; TransA: TCBLAS_TRANSPOSE; Diag: TCBLAS_DIAG;
  M: Tblasint; N: Tblasint; alpha: single; A: Psingle; lda: Tblasint;
  B: Psingle; ldb: Tblasint); cdecl; external libopenblas;
procedure cblas_dtrmm(Order: TCBLAS_ORDER; Side: TCBLAS_SIDE; Uplo: TCBLAS_UPLO; TransA: TCBLAS_TRANSPOSE; Diag: TCBLAS_DIAG;
  M: Tblasint; N: Tblasint; alpha: double; A: Pdouble; lda: Tblasint;
  B: Pdouble; ldb: Tblasint); cdecl; external libopenblas;
procedure cblas_ctrmm(Order: TCBLAS_ORDER; Side: TCBLAS_SIDE; Uplo: TCBLAS_UPLO; TransA: TCBLAS_TRANSPOSE; Diag: TCBLAS_DIAG;
  M: Tblasint; N: Tblasint; alpha: pointer; A: pointer; lda: Tblasint;
  B: pointer; ldb: Tblasint); cdecl; external libopenblas;
procedure cblas_ztrmm(Order: TCBLAS_ORDER; Side: TCBLAS_SIDE; Uplo: TCBLAS_UPLO; TransA: TCBLAS_TRANSPOSE; Diag: TCBLAS_DIAG;
  M: Tblasint; N: Tblasint; alpha: pointer; A: pointer; lda: Tblasint;
  B: pointer; ldb: Tblasint); cdecl; external libopenblas;
procedure cblas_strsm(Order: TCBLAS_ORDER; Side: TCBLAS_SIDE; Uplo: TCBLAS_UPLO; TransA: TCBLAS_TRANSPOSE; Diag: TCBLAS_DIAG;
  M: Tblasint; N: Tblasint; alpha: single; A: Psingle; lda: Tblasint;
  B: Psingle; ldb: Tblasint); cdecl; external libopenblas;
procedure cblas_dtrsm(Order: TCBLAS_ORDER; Side: TCBLAS_SIDE; Uplo: TCBLAS_UPLO; TransA: TCBLAS_TRANSPOSE; Diag: TCBLAS_DIAG;
  M: Tblasint; N: Tblasint; alpha: double; A: Pdouble; lda: Tblasint;
  B: Pdouble; ldb: Tblasint); cdecl; external libopenblas;
procedure cblas_ctrsm(Order: TCBLAS_ORDER; Side: TCBLAS_SIDE; Uplo: TCBLAS_UPLO; TransA: TCBLAS_TRANSPOSE; Diag: TCBLAS_DIAG;
  M: Tblasint; N: Tblasint; alpha: pointer; A: pointer; lda: Tblasint;
  B: pointer; ldb: Tblasint); cdecl; external libopenblas;
procedure cblas_ztrsm(Order: TCBLAS_ORDER; Side: TCBLAS_SIDE; Uplo: TCBLAS_UPLO; TransA: TCBLAS_TRANSPOSE; Diag: TCBLAS_DIAG;
  M: Tblasint; N: Tblasint; alpha: pointer; A: pointer; lda: Tblasint;
  B: pointer; ldb: Tblasint); cdecl; external libopenblas;

procedure cblas_chemm(Order: TCBLAS_ORDER; Side: TCBLAS_SIDE; Uplo: TCBLAS_UPLO; M: Tblasint; N: Tblasint;
  alpha: pointer; A: pointer; lda: Tblasint; B: pointer; ldb: Tblasint;
  beta: pointer; C: pointer; ldc: Tblasint); cdecl; external libopenblas;
procedure cblas_zhemm(Order: TCBLAS_ORDER; Side: TCBLAS_SIDE; Uplo: TCBLAS_UPLO; M: Tblasint; N: Tblasint;
  alpha: pointer; A: pointer; lda: Tblasint; B: pointer; ldb: Tblasint;
  beta: pointer; C: pointer; ldc: Tblasint); cdecl; external libopenblas;

procedure cblas_cherk(Order: TCBLAS_ORDER; Uplo: TCBLAS_UPLO; Trans: TCBLAS_TRANSPOSE; N: Tblasint; K: Tblasint;
  alpha: single; A: pointer; lda: Tblasint; beta: single; C: pointer;
  ldc: Tblasint); cdecl; external libopenblas;
procedure cblas_zherk(Order: TCBLAS_ORDER; Uplo: TCBLAS_UPLO; Trans: TCBLAS_TRANSPOSE; N: Tblasint; K: Tblasint;
  alpha: double; A: pointer; lda: Tblasint; beta: double; C: pointer;
  ldc: Tblasint); cdecl; external libopenblas;
procedure cblas_cher2k(Order: TCBLAS_ORDER; Uplo: TCBLAS_UPLO; Trans: TCBLAS_TRANSPOSE; N: Tblasint; K: Tblasint;
  alpha: pointer; A: pointer; lda: Tblasint; B: pointer; ldb: Tblasint;
  beta: single; C: pointer; ldc: Tblasint); cdecl; external libopenblas;
procedure cblas_zher2k(Order: TCBLAS_ORDER; Uplo: TCBLAS_UPLO; Trans: TCBLAS_TRANSPOSE; N: Tblasint; K: Tblasint;
  alpha: pointer; A: pointer; lda: Tblasint; B: pointer; ldb: Tblasint;
  beta: double; C: pointer; ldc: Tblasint); cdecl; external libopenblas;

procedure cblas_xerbla(p: Tblasint; rout: pchar; form: pchar); cdecl; varargs; external libopenblas;

procedure cblas_saxpby(n: Tblasint; alpha: single; x: Psingle; incx: Tblasint; beta: single;
  y: Psingle; incy: Tblasint); cdecl; external libopenblas;
procedure cblas_daxpby(n: Tblasint; alpha: double; x: Pdouble; incx: Tblasint; beta: double;
  y: Pdouble; incy: Tblasint); cdecl; external libopenblas;
procedure cblas_caxpby(n: Tblasint; alpha: pointer; x: pointer; incx: Tblasint; beta: pointer;
  y: pointer; incy: Tblasint); cdecl; external libopenblas;
procedure cblas_zaxpby(n: Tblasint; alpha: pointer; x: pointer; incx: Tblasint; beta: pointer;
  y: pointer; incy: Tblasint); cdecl; external libopenblas;

procedure cblas_somatcopy(CORDER: TCBLAS_ORDER; CTRANS: TCBLAS_TRANSPOSE; crows: Tblasint; ccols: Tblasint; calpha: single;
  a: Psingle; clda: Tblasint; b: Psingle; cldb: Tblasint); cdecl; external libopenblas;
procedure cblas_domatcopy(CORDER: TCBLAS_ORDER; CTRANS: TCBLAS_TRANSPOSE; crows: Tblasint; ccols: Tblasint; calpha: double;
  a: Pdouble; clda: Tblasint; b: Pdouble; cldb: Tblasint); cdecl; external libopenblas;
procedure cblas_comatcopy(CORDER: TCBLAS_ORDER; CTRANS: TCBLAS_TRANSPOSE; crows: Tblasint; ccols: Tblasint; calpha: Psingle;
  a: Psingle; clda: Tblasint; b: Psingle; cldb: Tblasint); cdecl; external libopenblas;
procedure cblas_zomatcopy(CORDER: TCBLAS_ORDER; CTRANS: TCBLAS_TRANSPOSE; crows: Tblasint; ccols: Tblasint; calpha: Pdouble;
  a: Pdouble; clda: Tblasint; b: Pdouble; cldb: Tblasint); cdecl; external libopenblas;

procedure cblas_simatcopy(CORDER: TCBLAS_ORDER; CTRANS: TCBLAS_TRANSPOSE; crows: Tblasint; ccols: Tblasint; calpha: single;
  a: Psingle; clda: Tblasint; cldb: Tblasint); cdecl; external libopenblas;
procedure cblas_dimatcopy(CORDER: TCBLAS_ORDER; CTRANS: TCBLAS_TRANSPOSE; crows: Tblasint; ccols: Tblasint; calpha: double;
  a: Pdouble; clda: Tblasint; cldb: Tblasint); cdecl; external libopenblas;
procedure cblas_cimatcopy(CORDER: TCBLAS_ORDER; CTRANS: TCBLAS_TRANSPOSE; crows: Tblasint; ccols: Tblasint; calpha: Psingle;
  a: Psingle; clda: Tblasint; cldb: Tblasint); cdecl; external libopenblas;
procedure cblas_zimatcopy(CORDER: TCBLAS_ORDER; CTRANS: TCBLAS_TRANSPOSE; crows: Tblasint; ccols: Tblasint; calpha: Pdouble;
  a: Pdouble; clda: Tblasint; cldb: Tblasint); cdecl; external libopenblas;

procedure cblas_sgeadd(CORDER: TCBLAS_ORDER; crows: Tblasint; ccols: Tblasint; calpha: single; a: Psingle;
  clda: Tblasint; cbeta: single; c: Psingle; cldc: Tblasint); cdecl; external libopenblas;
procedure cblas_dgeadd(CORDER: TCBLAS_ORDER; crows: Tblasint; ccols: Tblasint; calpha: double; a: Pdouble;
  clda: Tblasint; cbeta: double; c: Pdouble; cldc: Tblasint); cdecl; external libopenblas;
procedure cblas_cgeadd(CORDER: TCBLAS_ORDER; crows: Tblasint; ccols: Tblasint; calpha: Psingle; a: Psingle;
  clda: Tblasint; cbeta: Psingle; c: Psingle; cldc: Tblasint); cdecl; external libopenblas;
procedure cblas_zgeadd(CORDER: TCBLAS_ORDER; crows: Tblasint; ccols: Tblasint; calpha: Pdouble; a: Pdouble;
  clda: Tblasint; cbeta: Pdouble; c: Pdouble; cldc: Tblasint); cdecl; external libopenblas;

procedure cblas_sgemm_batch(Order: TCBLAS_ORDER; TransA_array: PCBLAS_TRANSPOSE; TransB_array: PCBLAS_TRANSPOSE; M_array: Pblasint; N_array: Pblasint; K_array: Pblasint;
  alpha_array: Psingle; A_array: PPsingle; lda_array: Pblasint; B_array: PPsingle; ldb_array: Pblasint; beta_array: Psingle; C_array: PPsingle; ldc_array: Pblasint; group_count: Tblasint; group_size: Pblasint); cdecl; external libopenblas;
procedure cblas_dgemm_batch(Order: TCBLAS_ORDER; TransA_array: PCBLAS_TRANSPOSE; TransB_array: PCBLAS_TRANSPOSE; M_array: Pblasint; N_array: Pblasint; K_array: Pblasint;
  alpha_array: Pdouble; A_array: PPdouble; lda_array: Pblasint; B_array: PPdouble; ldb_array: Pblasint; beta_array: Pdouble; C_array: PPdouble; ldc_array: Pblasint; group_count: Tblasint; group_size: Pblasint); cdecl; external libopenblas;
procedure cblas_cgemm_batch(Order: TCBLAS_ORDER; TransA_array: PCBLAS_TRANSPOSE; TransB_array: PCBLAS_TRANSPOSE; M_array: Pblasint; N_array: Pblasint; K_array: Pblasint;
  alpha_array: Pointer; A_array: PPointer; lda_array: Pblasint; B_array: PPointer; ldb_array: Pblasint; beta_array: Pointer; C_array: PPointer; ldc_array: Pblasint; group_count: Tblasint; group_size: Pblasint); cdecl; external libopenblas;
procedure cblas_zgemm_batch(Order: TCBLAS_ORDER; TransA_array: PCBLAS_TRANSPOSE; TransB_array: PCBLAS_TRANSPOSE; M_array: Pblasint; N_array: Pblasint; K_array: Pblasint;
  alpha_array: Pointer; A_array: PPointer; lda_array: Pblasint; B_array: PPointer; ldb_array: Pblasint; beta_array: Pointer; C_array: PPointer; ldc_array: Pblasint; group_count: Tblasint; group_size: Pblasint); cdecl; external libopenblas;

procedure cblas_sgemm_batch_strided(Order: TCBLAS_ORDER; TransA: TCBLAS_TRANSPOSE; TransB: TCBLAS_TRANSPOSE; M: Tblasint; N: Tblasint; K: Tblasint;
  alpha: single; A: Psingle; lda: Tblasint; stridea: Tblasint; B: Psingle; ldb: Tblasint; strideb: Tblasint; beta: single; C: Psingle; ldc: Tblasint; stridec: Tblasint; group_size: Tblasint); cdecl; external libopenblas;
procedure cblas_dgemm_batch_strided(Order: TCBLAS_ORDER; TransA: TCBLAS_TRANSPOSE; TransB: TCBLAS_TRANSPOSE; M: Tblasint; N: Tblasint; K: Tblasint;
  alpha: double; A: Pdouble; lda: Tblasint; stridea: Tblasint; B: Pdouble; ldb: Tblasint; strideb: Tblasint; beta: double; C: Pdouble; ldc: Tblasint; stridec: Tblasint; group_size: Tblasint); cdecl; external libopenblas;
procedure cblas_cgemm_batch_strided(Order: TCBLAS_ORDER; TransA: TCBLAS_TRANSPOSE; TransB: TCBLAS_TRANSPOSE; M: Tblasint; N: Tblasint; K: Tblasint;
  alpha: Pointer; A: Pointer; lda: Tblasint; stridea: Tblasint; B: Pointer; ldb: Tblasint; strideb: Tblasint; beta: Pointer; C: Pointer; ldc: Tblasint; stridec: Tblasint; group_size: Tblasint); cdecl; external libopenblas;
procedure cblas_zgemm_batch_strided(Order: TCBLAS_ORDER; TransA: TCBLAS_TRANSPOSE; TransB: TCBLAS_TRANSPOSE; M: Tblasint; N: Tblasint; K: Tblasint;
  alpha: Pointer; A: Pointer; lda: Tblasint; stridea: Tblasint; B: Pointer; ldb: Tblasint; strideb: Tblasint; beta: Pointer; C: Pointer; ldc: Tblasint; stridec: Tblasint; group_size: Tblasint); cdecl; external libopenblas;

procedure cblas_sbstobf16(n: Tblasint; in_: Psingle; incin: Tblasint; out_: Pbfloat16; incout: Tblasint); cdecl; external libopenblas;
procedure cblas_sbdtobf16(n: Tblasint; in_: Pdouble; incin: Tblasint; out_: Pbfloat16; incout: Tblasint); cdecl; external libopenblas;
procedure cblas_sbf16tos(n: Tblasint; in_: Pbfloat16; incin: Tblasint; out_: Psingle; incout: Tblasint); cdecl; external libopenblas;
procedure cblas_dbf16tod(n: Tblasint; in_: Pbfloat16; incin: Tblasint; out_: Pdouble; incout: Tblasint); cdecl; external libopenblas;
procedure cblas_bgemv(order: TCBLAS_ORDER; trans: TCBLAS_TRANSPOSE; m: Tblasint; n: Tblasint; alpha: Tbfloat16; a: Pbfloat16; lda: Tblasint; x: Pbfloat16; incx: Tblasint; beta: Tbfloat16; y: Pbfloat16; incy: Tblasint); cdecl; external libopenblas;

procedure cblas_bgemm(Order: TCBLAS_ORDER; TransA: TCBLAS_TRANSPOSE; TransB: TCBLAS_TRANSPOSE; M: Tblasint; N: Tblasint; K: Tblasint;
  alpha: Tbfloat16; A: Pbfloat16; lda: Tblasint; B: Pbfloat16; ldb: Tblasint; beta: Tbfloat16; C: Pbfloat16; ldc: Tblasint); cdecl; external libopenblas;
procedure cblas_sbgemm_batch(Order: TCBLAS_ORDER; TransA_array: PCBLAS_TRANSPOSE; TransB_array: PCBLAS_TRANSPOSE; M_array: Pblasint; N_array: Pblasint; K_array: Pblasint;
  alpha_array: Psingle; A_array: PPbfloat16; lda_array: Pblasint; B_array: PPbfloat16; ldb_array: Pblasint; beta_array: Psingle; C_array: PPsingle; ldc_array: Pblasint; group_count: Tblasint; group_size: Pblasint); cdecl; external libopenblas;
procedure cblas_sbgemm_batch_strided(Order: TCBLAS_ORDER; TransA: TCBLAS_TRANSPOSE; TransB: TCBLAS_TRANSPOSE; M: Tblasint; N: Tblasint; K: Tblasint;
  alpha: single; A: Pbfloat16; lda: Tblasint; stridea: Tblasint; B: Pbfloat16; ldb: Tblasint; strideb: Tblasint; beta: single; C: Psingle; ldc: Tblasint; stridec: Tblasint; group_size: Tblasint); cdecl; external libopenblas;

procedure cblas_shgemm(Order: TCBLAS_ORDER; TransA: TCBLAS_TRANSPOSE; TransB: TCBLAS_TRANSPOSE; M: Tblasint; N: Tblasint; K: Tblasint;
  alpha: single; A: Phfloat16; lda: Tblasint; B: Phfloat16; ldb: Tblasint; beta: single; C: Psingle; ldc: Tblasint); cdecl; external libopenblas;

// === Konventiert am: 9-11-25 19:29:39 ===


{$ENDIF read_interface}


{$IFDEF read_implementation}



{$ENDIF read_implementation}
