  {$IFDEF read_interface}

type
  PChafaPixelType = ^TChafaPixelType;
  TChafaPixelType = longint;
const
  CHAFA_PIXEL_RGBA8_PREMULTIPLIED = 0;
  CHAFA_PIXEL_BGRA8_PREMULTIPLIED = 1;
  CHAFA_PIXEL_ARGB8_PREMULTIPLIED = 2;
  CHAFA_PIXEL_ABGR8_PREMULTIPLIED = 3;
  CHAFA_PIXEL_RGBA8_UNASSOCIATED = 4;
  CHAFA_PIXEL_BGRA8_UNASSOCIATED = 5;
  CHAFA_PIXEL_ARGB8_UNASSOCIATED = 6;
  CHAFA_PIXEL_ABGR8_UNASSOCIATED = 7;
  CHAFA_PIXEL_RGB8 = 8;
  CHAFA_PIXEL_BGR8 = 9;
  CHAFA_PIXEL_MAX = 10;

type
  PChafaAlign = ^TChafaAlign;
  TChafaAlign = longint;
const
  CHAFA_ALIGN_START = 0;
  CHAFA_ALIGN_END = 1;
  CHAFA_ALIGN_CENTER = 2;
  CHAFA_ALIGN_MAX = 3;

type
  PChafaTuck = ^TChafaTuck;
  TChafaTuck = longint;
const
  CHAFA_TUCK_STRETCH = 0;
  CHAFA_TUCK_FIT = 1;
  CHAFA_TUCK_SHRINK_TO_FIT = 2;
  CHAFA_TUCK_MAX = 3;

type
  PChafaColorExtractor = ^TChafaColorExtractor;
  TChafaColorExtractor = longint;
const
  CHAFA_COLOR_EXTRACTOR_AVERAGE = 0;
  CHAFA_COLOR_EXTRACTOR_MEDIAN = 1;
  CHAFA_COLOR_EXTRACTOR_MAX = 2;

type
  PChafaColorSpace = ^TChafaColorSpace;
  TChafaColorSpace = longint;
const
  CHAFA_COLOR_SPACE_RGB = 0;
  CHAFA_COLOR_SPACE_DIN99D = 1;
  CHAFA_COLOR_SPACE_MAX = 2;

type
  PChafaDitherMode = ^TChafaDitherMode;
  TChafaDitherMode = longint;
const
  CHAFA_DITHER_MODE_NONE = 0;
  CHAFA_DITHER_MODE_ORDERED = 1;
  CHAFA_DITHER_MODE_DIFFUSION = 2;
  CHAFA_DITHER_MODE_NOISE = 3;
  CHAFA_DITHER_MODE_MAX = 4;

type
  PChafaOptimizations = ^TChafaOptimizations;
  TChafaOptimizations = longint;
const
  CHAFA_OPTIMIZATION_REUSE_ATTRIBUTES = 1 shl 0;
  CHAFA_OPTIMIZATION_SKIP_CELLS = 1 shl 1;
  CHAFA_OPTIMIZATION_REPEAT_CELLS = 1 shl 2;
  CHAFA_OPTIMIZATION_NONE = 0;
  CHAFA_OPTIMIZATION_ALL = $7fffffff;

type
  PChafaCanvasMode = ^TChafaCanvasMode;
  TChafaCanvasMode = longint;
const
  CHAFA_CANVAS_MODE_TRUECOLOR = 0;
  CHAFA_CANVAS_MODE_INDEXED_256 = 1;
  CHAFA_CANVAS_MODE_INDEXED_240 = 2;
  CHAFA_CANVAS_MODE_INDEXED_16 = 3;
  CHAFA_CANVAS_MODE_FGBG_BGFG = 4;
  CHAFA_CANVAS_MODE_FGBG = 5;
  CHAFA_CANVAS_MODE_INDEXED_8 = 6;
  CHAFA_CANVAS_MODE_INDEXED_16_8 = 7;
  CHAFA_CANVAS_MODE_MAX = 8;

type
  PChafaPixelMode = ^TChafaPixelMode;
  TChafaPixelMode = longint;
const
  CHAFA_PIXEL_MODE_SYMBOLS = 0;
  CHAFA_PIXEL_MODE_SIXELS = 1;
  CHAFA_PIXEL_MODE_KITTY = 2;
  CHAFA_PIXEL_MODE_ITERM2 = 3;
  CHAFA_PIXEL_MODE_MAX = 4;

type
  PChafaPassthrough = ^TChafaPassthrough;
  TChafaPassthrough = longint;
const
  CHAFA_PASSTHROUGH_NONE = 0;
  CHAFA_PASSTHROUGH_SCREEN = 1;
  CHAFA_PASSTHROUGH_TMUX = 2;
  CHAFA_PASSTHROUGH_MAX = 3;


  // === Konventiert am: 29-1-25 18:53:24 ===


  {$ENDIF read_interface}


  {$IFDEF read_implementation}



  {$ENDIF read_implementation}
