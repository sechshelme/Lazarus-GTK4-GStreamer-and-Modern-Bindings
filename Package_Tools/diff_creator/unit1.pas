unit Unit1;

{$mode objfpc}{$H+}

interface

uses
  Classes, SysUtils, Forms, Controls, Graphics, Dialogs, StdCtrls, Process,
  Clipbrd, SynEdit, SynHighlighterDiff;

type

  { TForm1 }

  TForm1 = class(TForm)
    Button1: TButton;
    Button2: TButton;
    Button3: TButton;
    Button4: TButton;
    Edit1: TEdit;
    Edit2: TEdit;
    SynDiffSyn1: TSynDiffSyn;
    SynEdit1: TSynEdit;
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure Button3Click(Sender: TObject);
    procedure Button4Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private

  public

  end;

var
  Form1: TForm1;

implementation

{$R *.lfm}

{ TForm1 }

procedure TForm1.Button3Click(Sender: TObject);
var
  Proc: TProcess;
  OutStream: TMemoryStream;
  Buf: array[0..4095] of Byte;
  BytesRead: LongInt;
begin
  Proc := TProcess.Create(nil);
  OutStream := TMemoryStream.Create;
  try
    Proc.Executable := 'diff';
    Proc.Parameters.Add('-r');
    Proc.Parameters.Add('-w');
    Proc.Parameters.Add('-B');
    Proc.Parameters.Add('-U20');
    Proc.Parameters.Add(Trim(Edit1.Text));
    Proc.Parameters.Add(Trim(Edit2.Text));
    Proc.Options := [poUsePipes, poStderrToOutPut];
    Proc.Execute;

    while Proc.Running or (Proc.Output.NumBytesAvailable > 0) do    begin
      if Proc.Output.NumBytesAvailable > 0 then
      begin
        BytesRead := Proc.Output.Read(Buf, SizeOf(Buf));
        if BytesRead > 0 then
          OutStream.Write(Buf, BytesRead);
      end
      else
        Sleep(10);
    end;

    OutStream.Position := 0;
    SynEdit1.Lines.LoadFromStream(OutStream);
  finally
    OutStream.Free;
    Proc.Free;
  end;
end;

procedure TForm1.Button4Click(Sender: TObject);
begin
  SynEdit1.Lines.SaveToFile('/n4800/DATEN/Programmierung/mit_GIT/Lazarus/Tutorial/GNOME/test.diff');
end;

procedure TForm1.FormCreate(Sender: TObject);
begin
  ClientWidth:=1600;
  ClientHeight:=900;
//  Edit1.Text:='/n4800/DATEN/Programmierung/mit_GIT/Lazarus/Tutorial/GNOME/Packages_2024/assimp_5.3.1.xxx/C-include';
//  Edit2.Text:='/n4800/DATEN/Programmierung/mit_GIT/Lazarus/Tutorial/GNOME/Packages_2026/assimp_6.0.4/C-include';
end;

procedure TForm1.Button1Click(Sender: TObject);
begin
  if Clipboard.HasFormat(CF_TEXT) then
    Edit1.Text := Trim(Clipboard.AsText);
end;

procedure TForm1.Button2Click(Sender: TObject);
begin
  if Clipboard.HasFormat(CF_TEXT) then
    Edit2.Text := Trim(Clipboard.AsText);
end;

end.

