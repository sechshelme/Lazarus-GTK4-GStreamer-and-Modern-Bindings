unit Input_panel;

{$mode ObjFPC}{$H+}

interface

uses
  Classes, SysUtils, Forms, Controls, Graphics, Dialogs, StdCtrls, ExtCtrls;

type

  { TInputPanel }

  TInputPanel = class(TPanel)
    Edit: TEdit;
    constructor Create(TheOwner: TComponent); override;
  end;

implementation

{ TInputPanel }

constructor TInputPanel.Create(TheOwner: TComponent);
var
  Btn: TButton;
begin
  inherited Create(TheOwner);
  Btn := TButton.Create(Self);
  with Btn do begin
    Parent := Self;
    Align := alRight;
    Anchors := [akRight, akTop, akBottom];
    Caption := 'Paste';
  end;
  Edit := TEdit.Create(Self);
  with Edit do begin
    Parent := Self;
    Anchors := [akRight, akTop, akBottom];
  end;
end;

end.
