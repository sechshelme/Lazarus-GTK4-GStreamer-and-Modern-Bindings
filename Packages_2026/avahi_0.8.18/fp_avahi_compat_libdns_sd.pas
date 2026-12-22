unit fp_avahi_compat_libdns_sd;

interface

uses
  fp_avahi_common;

  {$IFDEF FPC}
  {$PACKRECORDS C}
  {$ENDIF}



type
  PDNSServiceRef = ^TDNSServiceRef;
  TDNSServiceRef = type Pointer;

  PDNSRecordRef = ^TDNSRecordRef;
  TDNSRecordRef = type Pointer;

const
  kDNSServiceFlagsMoreComing = $1;
  kDNSServiceFlagsAdd = $2;
  kDNSServiceFlagsDefault = $4;
  kDNSServiceFlagsNoAutoRename = $8;
  kDNSServiceFlagsShared = $10;
  kDNSServiceFlagsUnique = $20;
  kDNSServiceFlagsBrowseDomains = $40;
  kDNSServiceFlagsRegistrationDomains = $80;
  kDNSServiceFlagsLongLivedQuery = $100;
  kDNSServiceFlagsAllowRemoteQuery = $200;
  kDNSServiceFlagsForceMulticast = $400;
  kDNSServiceFlagsReturnCNAME = $800;

const
  kDNSServiceClass_IN = 1;

const
  kDNSServiceType_A = 1;
  kDNSServiceType_NS = 2;
  kDNSServiceType_MD = 3;
  kDNSServiceType_MF = 4;
  kDNSServiceType_CNAME = 5;
  kDNSServiceType_SOA = 6;
  kDNSServiceType_MB = 7;
  kDNSServiceType_MG = 8;
  kDNSServiceType_MR = 9;
  kDNSServiceType_NULL = 10;
  kDNSServiceType_WKS = 11;
  kDNSServiceType_PTR = 12;
  kDNSServiceType_HINFO = 13;
  kDNSServiceType_MINFO = 14;
  kDNSServiceType_MX = 15;
  kDNSServiceType_TXT = 16;
  kDNSServiceType_RP = 17;
  kDNSServiceType_AFSDB = 18;
  kDNSServiceType_X25 = 19;
  kDNSServiceType_ISDN = 20;
  kDNSServiceType_RT = 21;
  kDNSServiceType_NSAP = 22;
  kDNSServiceType_NSAP_PTR = 23;
  kDNSServiceType_SIG = 24;
  kDNSServiceType_KEY = 25;
  kDNSServiceType_PX = 26;
  kDNSServiceType_GPOS = 27;
  kDNSServiceType_AAAA = 28;
  kDNSServiceType_LOC = 29;
  kDNSServiceType_NXT = 30;
  kDNSServiceType_EID = 31;
  kDNSServiceType_NIMLOC = 32;
  kDNSServiceType_SRV = 33;
  kDNSServiceType_ATMA = 34;
  kDNSServiceType_NAPTR = 35;
  kDNSServiceType_KX = 36;
  kDNSServiceType_CERT = 37;
  kDNSServiceType_A6 = 38;
  kDNSServiceType_DNAME = 39;
  kDNSServiceType_SINK = 40;
  kDNSServiceType_OPT = 41;
  kDNSServiceType_TKEY = 249;
  kDNSServiceType_TSIG = 250;
  kDNSServiceType_IXFR = 251;
  kDNSServiceType_AXFR = 252;
  kDNSServiceType_MAILB = 253;
  kDNSServiceType_MAILA = 254;
  kDNSServiceType_ANY = 255;

const
  kDNSServiceErr_NoError = 0;
  kDNSServiceErr_Unknown = -(65537);
  kDNSServiceErr_NoSuchName = -(65538);
  kDNSServiceErr_NoMemory = -(65539);
  kDNSServiceErr_BadParam = -(65540);
  kDNSServiceErr_BadReference = -(65541);
  kDNSServiceErr_BadState = -(65542);
  kDNSServiceErr_BadFlags = -(65543);
  kDNSServiceErr_Unsupported = -(65544);
  kDNSServiceErr_NotInitialized = -(65545);
  kDNSServiceErr_AlreadyRegistered = -(65547);
  kDNSServiceErr_NameConflict = -(65548);
  kDNSServiceErr_Invalid = -(65549);
  kDNSServiceErr_Firewall = -(65550);
  kDNSServiceErr_Incompatible = -(65551);
  kDNSServiceErr_BadInterfaceIndex = -(65552);
  kDNSServiceErr_Refused = -(65553);
  kDNSServiceErr_NoSuchRecord = -(65554);
  kDNSServiceErr_NoAuth = -(65555);
  kDNSServiceErr_NoSuchKey = -(65556);
  kDNSServiceErr_NATTraversal = -(65557);
  kDNSServiceErr_DoubleNAT = -(65558);
  kDNSServiceErr_BadTime = -(65559);

const
  kDNSServiceMaxServiceName = 64;
  kDNSServiceMaxDomainName = 1005;
  kDNSServiceInterfaceIndexAny = 0;

  kDNSServiceInterfaceIndexLocalOnly = -1;

type
  PDNSServiceFlags = ^TDNSServiceFlags;
  TDNSServiceFlags = Tuint32_t;

  PDNSServiceErrorType = ^TDNSServiceErrorType;
  TDNSServiceErrorType = Tint32_t;

function DNSServiceRefSockFD(sdRef: TDNSServiceRef): longint; cdecl; external libavahi_libdns_sd;
function DNSServiceProcessResult(sdRef: TDNSServiceRef): TDNSServiceErrorType; cdecl; external libavahi_libdns_sd;
procedure DNSServiceRefDeallocate(sdRef: TDNSServiceRef); cdecl; external libavahi_libdns_sd;

type
  TDNSServiceDomainEnumReply = procedure(sdRef: TDNSServiceRef; flags: TDNSServiceFlags; interfaceIndex: Tuint32_t; errorCode: TDNSServiceErrorType; replyDomain: Pchar; context: pointer); cdecl;

function DNSServiceEnumerateDomains(sdRef: PDNSServiceRef; flags: TDNSServiceFlags; interfaceIndex: Tuint32_t; callBack: TDNSServiceDomainEnumReply; context: pointer): TDNSServiceErrorType; cdecl; external libavahi_libdns_sd;

type
  TDNSServiceRegisterReply = procedure(sdRef: TDNSServiceRef; flags: TDNSServiceFlags; errorCode: TDNSServiceErrorType; name: Pchar; regtype: Pchar; domain: Pchar; context: pointer); cdecl;

function DNSServiceRegister(sdRef: PDNSServiceRef; flags: TDNSServiceFlags; interfaceIndex: Tuint32_t; name: Pchar; regtype: Pchar;
  domain: Pchar; host: Pchar; port: Tuint16_t; txtLen: Tuint16_t; txtRecord: pointer;
  callBack: TDNSServiceRegisterReply; context: pointer): TDNSServiceErrorType; cdecl; external libavahi_libdns_sd;
function DNSServiceAddRecord(sdRef: TDNSServiceRef; RecordRef: PDNSRecordRef; flags: TDNSServiceFlags; rrtype: Tuint16_t; rdlen: Tuint16_t;
  rdata: pointer; ttl: Tuint32_t): TDNSServiceErrorType; cdecl; external libavahi_libdns_sd;
function DNSServiceUpdateRecord(sdRef: TDNSServiceRef; RecordRef: TDNSRecordRef; flags: TDNSServiceFlags; rdlen: Tuint16_t; rdata: pointer;
  ttl: Tuint32_t): TDNSServiceErrorType; cdecl; external libavahi_libdns_sd;

function DNSServiceRemoveRecord(sdRef: TDNSServiceRef; RecordRef: TDNSRecordRef; flags: TDNSServiceFlags): TDNSServiceErrorType; cdecl; external libavahi_libdns_sd;

type
  TDNSServiceBrowseReply = procedure(sdRef: TDNSServiceRef; flags: TDNSServiceFlags; interfaceIndex: Tuint32_t; errorCode: TDNSServiceErrorType; serviceName: Pchar; regtype: Pchar; replyDomain: Pchar; context: pointer); cdecl;

function DNSServiceBrowse(sdRef: PDNSServiceRef; flags: TDNSServiceFlags; interfaceIndex: Tuint32_t; regtype: Pchar; domain: Pchar;
  callBack: TDNSServiceBrowseReply; context: pointer): TDNSServiceErrorType; cdecl; external libavahi_libdns_sd;

type
  TDNSServiceResolveReply = procedure(sdRef: TDNSServiceRef; flags: TDNSServiceFlags; interfaceIndex: Tuint32_t; errorCode: TDNSServiceErrorType; fullname: Pchar; hosttarget: Pchar; port: Tuint16_t; txtLen: Tuint16_t; txtRecord: pbyte; context: pointer); cdecl;

function DNSServiceResolve(sdRef: PDNSServiceRef; flags: TDNSServiceFlags; interfaceIndex: Tuint32_t; name: Pchar; regtype: Pchar;
  domain: Pchar; callBack: TDNSServiceResolveReply; context: pointer): TDNSServiceErrorType; cdecl; external libavahi_libdns_sd;
function DNSServiceCreateConnection(sdRef: PDNSServiceRef): TDNSServiceErrorType; cdecl; external libavahi_libdns_sd;

type
  TDNSServiceRegisterRecordReply = procedure(sdRef: TDNSServiceRef; RecordRef: TDNSRecordRef; flags: TDNSServiceFlags; errorCode: TDNSServiceErrorType; context: pointer); cdecl;

function DNSServiceRegisterRecord(sdRef: TDNSServiceRef; RecordRef: PDNSRecordRef; flags: TDNSServiceFlags; interfaceIndex: Tuint32_t; fullname: Pchar;
  rrtype: Tuint16_t; rrclass: Tuint16_t; rdlen: Tuint16_t; rdata: pointer; ttl: Tuint32_t;
  callBack: TDNSServiceRegisterRecordReply; context: pointer): TDNSServiceErrorType; cdecl; external libavahi_libdns_sd;

type
  TDNSServiceQueryRecordReply = procedure(DNSServiceRef: TDNSServiceRef; flags: TDNSServiceFlags; interfaceIndex: Tuint32_t; errorCode: TDNSServiceErrorType; fullname: Pchar; rrtype: Tuint16_t; rrclass: Tuint16_t; rdlen: Tuint16_t; rdata: pointer; ttl: Tuint32_t; context: pointer); cdecl;

function DNSServiceQueryRecord(sdRef: PDNSServiceRef; flags: TDNSServiceFlags; interfaceIndex: Tuint32_t; fullname: Pchar; rrtype: Tuint16_t;
  rrclass: Tuint16_t; callBack: TDNSServiceQueryRecordReply; context: pointer): TDNSServiceErrorType; cdecl; external libavahi_libdns_sd;
function DNSServiceReconfirmRecord(flags: TDNSServiceFlags; interfaceIndex: Tuint32_t; fullname: Pchar; rrtype: Tuint16_t; rrclass: Tuint16_t;
  rdlen: Tuint16_t; rdata: pointer): TDNSServiceErrorType; cdecl; external libavahi_libdns_sd;
function DNSServiceConstructFullName(fullName: Pchar; service: Pchar; regtype: Pchar; domain: Pchar): longint; cdecl; external libavahi_libdns_sd;

type
  PTXTRecordRef_t = ^TTXTRecordRef_t;
  TTXTRecordRef_t = record
    case longint of
      0: (PrivateData: array[0..15] of char);
      1: (ForceNaturalAlignment: Pchar);
  end;
  TTXTRecordRef = TTXTRecordRef_t;
  PTXTRecordRef = ^TTXTRecordRef;

procedure TXTRecordCreate(txtRecord: PTXTRecordRef; bufferLen: Tuint16_t; buffer: pointer); cdecl; external libavahi_libdns_sd;
procedure TXTRecordDeallocate(txtRecord: PTXTRecordRef); cdecl; external libavahi_libdns_sd;
function TXTRecordSetValue(txtRecord: PTXTRecordRef; key: Pchar; valueSize: Tuint8_t; value: pointer): TDNSServiceErrorType; cdecl; external libavahi_libdns_sd;
function TXTRecordRemoveValue(txtRecord: PTXTRecordRef; key: Pchar): TDNSServiceErrorType; cdecl; external libavahi_libdns_sd;
function TXTRecordGetLength(txtRecord: PTXTRecordRef): Tuint16_t; cdecl; external libavahi_libdns_sd;
function TXTRecordGetBytesPtr(txtRecord: PTXTRecordRef): pointer; cdecl; external libavahi_libdns_sd;
function TXTRecordContainsKey(txtLen: Tuint16_t; txtRecord: pointer; key: Pchar): longint; cdecl; external libavahi_libdns_sd;
function TXTRecordGetValuePtr(txtLen: Tuint16_t; txtRecord: pointer; key: Pchar; valueLen: Puint8_t): pointer; cdecl; external libavahi_libdns_sd;
function TXTRecordGetCount(txtLen: Tuint16_t; txtRecord: pointer): Tuint16_t; cdecl; external libavahi_libdns_sd;
function TXTRecordGetItemAtIndex(txtLen: Tuint16_t; txtRecord: pointer; index: Tuint16_t; keyBufLen: Tuint16_t; key: Pchar;
  valueLen: Puint8_t; value: Ppointer): TDNSServiceErrorType; cdecl; external libavahi_libdns_sd;

// === Konventiert am: 22-12-26 15:39:22 ===


implementation



end.
