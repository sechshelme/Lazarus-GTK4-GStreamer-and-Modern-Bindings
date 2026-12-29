{$IFDEF read_interface}


type
  PGDALAlgorithmArgType = ^TGDALAlgorithmArgType;
  TGDALAlgorithmArgType = (
    GAAT_BOOLEAN,
    GAAT_STRING,
    GAAT_INTEGER,
    GAAT_REAL,
    GAAT_DATASET,
    GAAT_STRING_LIST,
    GAAT_INTEGER_LIST,
    GAAT_REAL_LIST,
    GAAT_DATASET_LIST
  );

function GDALAlgorithmArgTypeIsList(_type: TGDALAlgorithmArgType): boolean; cdecl; external libgdal;
function GDALAlgorithmArgTypeName(_type: TGDALAlgorithmArgType): pchar; cdecl; external libgdal;

type
  PGDALArgDatasetValueH = ^TGDALArgDatasetValueH;
  TGDALArgDatasetValueH = type Pointer;

  PGDALAlgorithmArgH = ^TGDALAlgorithmArgH;
  TGDALAlgorithmArgH = type Pointer;

  PGDALAlgorithmH = ^TGDALAlgorithmH;
  TGDALAlgorithmH = type Pointer;

  PGDALAlgorithmRegistryH = ^TGDALAlgorithmRegistryH;
  TGDALAlgorithmRegistryH = type Pointer;

function GDALGetGlobalAlgorithmRegistry: TGDALAlgorithmRegistryH; cdecl; external libgdal;
procedure GDALAlgorithmRegistryRelease(hRegistry: TGDALAlgorithmRegistryH); cdecl; external libgdal;
function GDALAlgorithmRegistryGetAlgNames(hRegistry: TGDALAlgorithmRegistryH): PPchar; cdecl; external libgdal;
function GDALAlgorithmRegistryInstantiateAlg(hRegistry: TGDALAlgorithmRegistryH; pszAlgName: pchar): TGDALAlgorithmH; cdecl; external libgdal;
function GDALAlgorithmRegistryInstantiateAlgFromPath(hRegistry: TGDALAlgorithmRegistryH; papszAlgPath: PPchar): TGDALAlgorithmH; cdecl; external libgdal;

procedure GDALAlgorithmRelease(hAlg: TGDALAlgorithmH); cdecl; external libgdal;
function GDALAlgorithmGetName(hAlg: TGDALAlgorithmH): pchar; cdecl; external libgdal;
function GDALAlgorithmGetDescription(hAlg: TGDALAlgorithmH): pchar; cdecl; external libgdal;
function GDALAlgorithmGetLongDescription(hAlg: TGDALAlgorithmH): pchar; cdecl; external libgdal;
function GDALAlgorithmGetHelpFullURL(hAlg: TGDALAlgorithmH): pchar; cdecl; external libgdal;
function GDALAlgorithmHasSubAlgorithms(hAlg: TGDALAlgorithmH): boolean; cdecl; external libgdal;
function GDALAlgorithmGetSubAlgorithmNames(hAlg: TGDALAlgorithmH): PPchar; cdecl; external libgdal;
function GDALAlgorithmInstantiateSubAlgorithm(hAlg: TGDALAlgorithmH; pszSubAlgName: pchar): TGDALAlgorithmH; cdecl; external libgdal;
function GDALAlgorithmParseCommandLineArguments(hAlg: TGDALAlgorithmH; papszArgs: TCSLConstList): boolean; cdecl; external libgdal;
function GDALAlgorithmGetActualAlgorithm(hAlg: TGDALAlgorithmH): TGDALAlgorithmH; cdecl; external libgdal;
function GDALAlgorithmRun(hAlg: TGDALAlgorithmH; pfnProgress: TGDALProgressFunc; pProgressData: pointer): boolean; cdecl; external libgdal;
function GDALAlgorithmFinalize(hAlg: TGDALAlgorithmH): boolean; cdecl; external libgdal;
function GDALAlgorithmGetUsageAsJSON(hAlg: TGDALAlgorithmH): pchar; cdecl; external libgdal;
function GDALAlgorithmGetArgNames(hAlg: TGDALAlgorithmH): PPchar; cdecl; external libgdal;
function GDALAlgorithmGetArg(hAlg: TGDALAlgorithmH; pszArgName: pchar): TGDALAlgorithmArgH; cdecl; external libgdal;
function GDALAlgorithmGetArgNonConst(hAlg: TGDALAlgorithmH; pszArgName: pchar): TGDALAlgorithmArgH; cdecl; external libgdal;

procedure GDALAlgorithmArgRelease(hArg: TGDALAlgorithmArgH); cdecl; external libgdal;
function GDALAlgorithmArgGetName(hArg: TGDALAlgorithmArgH): pchar; cdecl; external libgdal;
function GDALAlgorithmArgGetType(hArg: TGDALAlgorithmArgH): TGDALAlgorithmArgType; cdecl; external libgdal;
function GDALAlgorithmArgGetDescription(hArg: TGDALAlgorithmArgH): pchar; cdecl; external libgdal;
function GDALAlgorithmArgGetShortName(hArg: TGDALAlgorithmArgH): pchar; cdecl; external libgdal;
function GDALAlgorithmArgGetAliases(hArg: TGDALAlgorithmArgH): PPchar; cdecl; external libgdal;
function GDALAlgorithmArgGetMetaVar(hArg: TGDALAlgorithmArgH): pchar; cdecl; external libgdal;
function GDALAlgorithmArgGetCategory(hArg: TGDALAlgorithmArgH): pchar; cdecl; external libgdal;
function GDALAlgorithmArgIsPositional(hArg: TGDALAlgorithmArgH): boolean; cdecl; external libgdal;
function GDALAlgorithmArgIsRequired(hArg: TGDALAlgorithmArgH): boolean; cdecl; external libgdal;
function GDALAlgorithmArgGetMinCount(hArg: TGDALAlgorithmArgH): longint; cdecl; external libgdal;
function GDALAlgorithmArgGetMaxCount(hArg: TGDALAlgorithmArgH): longint; cdecl; external libgdal;
function GDALAlgorithmArgGetPackedValuesAllowed(hArg: TGDALAlgorithmArgH): boolean; cdecl; external libgdal;
function GDALAlgorithmArgGetRepeatedArgAllowed(hArg: TGDALAlgorithmArgH): boolean; cdecl; external libgdal;
function GDALAlgorithmArgGetChoices(hArg: TGDALAlgorithmArgH): PPchar; cdecl; external libgdal;
function GDALAlgorithmArgGetMetadataItem(hArg: TGDALAlgorithmArgH; pszName: pchar): PPchar; cdecl; external libgdal;
function GDALAlgorithmArgIsExplicitlySet(hArg: TGDALAlgorithmArgH): boolean; cdecl; external libgdal;
function GDALAlgorithmArgHasDefaultValue(hArg: TGDALAlgorithmArgH): boolean; cdecl; external libgdal;
function GDALAlgorithmArgGetDefaultAsBoolean(hArg: TGDALAlgorithmArgH): boolean; cdecl; external libgdal;
function GDALAlgorithmArgGetDefaultAsString(hArg: TGDALAlgorithmArgH): pchar; cdecl; external libgdal;
function GDALAlgorithmArgGetDefaultAsInteger(hArg: TGDALAlgorithmArgH): longint; cdecl; external libgdal;
function GDALAlgorithmArgGetDefaultAsDouble(hArg: TGDALAlgorithmArgH): double; cdecl; external libgdal;
function GDALAlgorithmArgGetDefaultAsStringList(hArg: TGDALAlgorithmArgH): PPchar; cdecl; external libgdal;
function GDALAlgorithmArgGetDefaultAsIntegerList(hArg: TGDALAlgorithmArgH; pnCount: Psize_t): Plongint; cdecl; external libgdal;
function GDALAlgorithmArgGetDefaultAsDoubleList(hArg: TGDALAlgorithmArgH; pnCount: Psize_t): Pdouble; cdecl; external libgdal;
function GDALAlgorithmArgIsHidden(hArg: TGDALAlgorithmArgH): boolean; cdecl; external libgdal;
function GDALAlgorithmArgIsHiddenForCLI(hArg: TGDALAlgorithmArgH): boolean; cdecl; external libgdal;
function GDALAlgorithmArgIsHiddenForAPI(hArg: TGDALAlgorithmArgH): boolean; cdecl; external libgdal;
function GDALAlgorithmArgIsOnlyForCLI(hArg: TGDALAlgorithmArgH): boolean; cdecl; external libgdal; deprecated 'Use GDALAlgorithmArgIsHiddenForAPI() instead';
function GDALAlgorithmArgIsInput(hArg: TGDALAlgorithmArgH): boolean; cdecl; external libgdal;
function GDALAlgorithmArgIsOutput(hArg: TGDALAlgorithmArgH): boolean; cdecl; external libgdal;
function GDALAlgorithmArgGetMutualExclusionGroup(hArg: TGDALAlgorithmArgH): pchar; cdecl; external libgdal;
function GDALAlgorithmArgGetAsBoolean(hArg: TGDALAlgorithmArgH): boolean; cdecl; external libgdal;
function GDALAlgorithmArgGetAsString(hArg: TGDALAlgorithmArgH): pchar; cdecl; external libgdal;
function GDALAlgorithmArgGetAsDatasetValue(hArg: TGDALAlgorithmArgH): TGDALArgDatasetValueH; cdecl; external libgdal;
function GDALAlgorithmArgGetAsInteger(hArg: TGDALAlgorithmArgH): longint; cdecl; external libgdal;
function GDALAlgorithmArgGetAsDouble(hArg: TGDALAlgorithmArgH): double; cdecl; external libgdal;
function GDALAlgorithmArgGetAsStringList(hArg: TGDALAlgorithmArgH): PPchar; cdecl; external libgdal;
function GDALAlgorithmArgGetAsIntegerList(hArg: TGDALAlgorithmArgH; pnCount: Psize_t): Plongint; cdecl; external libgdal;
function GDALAlgorithmArgGetAsDoubleList(hArg: TGDALAlgorithmArgH; pnCount: Psize_t): Pdouble; cdecl; external libgdal;
function GDALAlgorithmArgSetAsBoolean(hArg: TGDALAlgorithmArgH; bValue: boolean): boolean; cdecl; external libgdal;
function GDALAlgorithmArgSetAsString(hArg: TGDALAlgorithmArgH; pszValue: pchar): boolean; cdecl; external libgdal;
function GDALAlgorithmArgSetAsDatasetValue(hArg: TGDALAlgorithmArgH; value: TGDALArgDatasetValueH): boolean; cdecl; external libgdal;
function GDALAlgorithmArgSetDataset(hArg: TGDALAlgorithmArgH; hDS: TGDALDatasetH): boolean; cdecl; external libgdal;
function GDALAlgorithmArgSetDatasets(hArg: TGDALAlgorithmArgH; nCount: Tsize_t; pahDatasets: PGDALDatasetH): boolean; cdecl; external libgdal;
function GDALAlgorithmArgSetDatasetNames(hArg: TGDALAlgorithmArgH; papszDatasetNames: TCSLConstList): boolean; cdecl; external libgdal;
function GDALAlgorithmArgSetAsInteger(hArg: TGDALAlgorithmArgH; nValue: longint): boolean; cdecl; external libgdal;
function GDALAlgorithmArgSetAsDouble(hArg: TGDALAlgorithmArgH; dfValue: double): boolean; cdecl; external libgdal;
function GDALAlgorithmArgSetAsStringList(hArg: TGDALAlgorithmArgH; papszValues: TCSLConstList): boolean; cdecl; external libgdal;
function GDALAlgorithmArgSetAsIntegerList(hArg: TGDALAlgorithmArgH; nCount: Tsize_t; pnValues: Plongint): boolean; cdecl; external libgdal;
function GDALAlgorithmArgSetAsDoubleList(hArg: TGDALAlgorithmArgH; nCount: Tsize_t; pnValues: Pdouble): boolean; cdecl; external libgdal;

type
  PGDALArgDatasetType = ^TGDALArgDatasetType;
  TGDALArgDatasetType = longint;

function GDALAlgorithmArgGetDatasetType(hArg: TGDALAlgorithmArgH): TGDALArgDatasetType; cdecl; external libgdal;

const
  GADV_NAME = 1 shl 0;
  GADV_OBJECT = 1 shl 1;

function GDALAlgorithmArgGetDatasetInputFlags(hArg: TGDALAlgorithmArgH): longint; cdecl; external libgdal;
function GDALAlgorithmArgGetDatasetOutputFlags(hArg: TGDALAlgorithmArgH): longint; cdecl; external libgdal;

function GDALArgDatasetValueCreate: TGDALArgDatasetValueH; cdecl; external libgdal;
procedure GDALArgDatasetValueRelease(hVal: TGDALArgDatasetValueH); cdecl; external libgdal;
function GDALArgDatasetValueGetName(hVal: TGDALArgDatasetValueH): pchar; cdecl; external libgdal;
function GDALArgDatasetValueGetDatasetRef(hVal: TGDALArgDatasetValueH): TGDALDatasetH; cdecl; external libgdal;
function GDALArgDatasetValueGetDatasetIncreaseRefCount(hVal: TGDALArgDatasetValueH): TGDALDatasetH; cdecl; external libgdal;
procedure GDALArgDatasetValueSetName(hVal: TGDALArgDatasetValueH; pszName: pchar); cdecl; external libgdal;
procedure GDALArgDatasetValueSetDataset(hVal: TGDALArgDatasetValueH; hDS: TGDALDatasetH); cdecl; external libgdal;

// === Konvertiert am: 29-12-26 ===


{$ENDIF read_interface}


{$IFDEF read_implementation}



{$ENDIF read_implementation}
