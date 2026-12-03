program project1;

  {$asmmode intel}

const
  SIGFPE  = 8;  // Für Division durch Null (Ganzzahl & Fliesskomma)
  SIGSEGV = 11;
  SA_RESTORER = $04000000;
  SA_NODEFER = $40000000;
  SA_SIGINFO = $00000004;

type
  TSigActionHandler = procedure(sig: longint; info: Pointer; context: Pointer); cdecl;
  TSigRestorer = procedure; cdecl;

  TKernelSigAction = record
    sa_handler: TSigActionHandler;
    sa_flags: QWord;
    sa_restorer: TSigRestorer;
    sa_mask: QWord;
  end;

var
  JumpBuffer: jmp_buf;

  procedure Restorer; cdecl; assembler; nostackframe;
  asm
           Mov     Rax, 15
           Syscall
  end;

  function SysRtSigAction(sig: longint; const act: TKernelSigAction): longint; assembler; nostackframe;
  asm
           Mov     Eax, 13
           Xor     Edx, Edx
           Mov     R10d, 8
           Syscall
  end;

  procedure SegFaultHandler(sig: longint; info: Pointer; context: Pointer); cdecl;
  begin
    LongJmp(JumpBuffer, 1);
  end;

  procedure InstallHandler;
  var
    act: TKernelSigAction;
  begin
    FillChar(act, SizeOf(act), 0);
    act.sa_handler := @SegFaultHandler;
    act.sa_flags := SA_NODEFER or SA_SIGINFO or SA_RESTORER;
    act.sa_restorer := @Restorer;
    SysRtSigAction(SIGSEGV, act);
    SysRtSigAction(SIGFPE, act);  // Division durch Null abfangen
  end;

  procedure main;
  var
    p: PInteger = nil;
    a,b:Single;
  begin
    InstallHandler;

    if SetJmp(JumpBuffer) = 0 then  begin
      WriteLn('Versuche kritischen Speicherzugriff...1');
      ReadLn(a);
      ReadLn(b);
      WriteLn(a / b);

//      WriteLn(p[12]);
    end else begin
      WriteLn('ende (per direktem Kernel-Syscall abgefangen! 1)');
    end;

    WriteLn('Ich bin zwischen durch');

    if SetJmp(JumpBuffer) = 0 then  begin
      WriteLn('Versuche kritischen Speicherzugriff...2');
      WriteLn(p[12]);
    end else begin
      WriteLn('ende (per direktem Kernel-Syscall abgefangen! 2)');
    end;

    WriteLn('Programm läuft komplett ohne libc weiter.');
  end;

begin
  main;
end.
