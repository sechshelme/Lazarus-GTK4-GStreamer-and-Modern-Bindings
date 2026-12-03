unit fp_five_obj;

interface

uses
  fp_libfive, fp_libfive_stdlib;

type
  TVertex3f = array[0..2] of single;

  { TFiveClass }

  TFiveClass = class(TObject)
  private
    Fobj: Tlibfive_tree;
  public
    property obj: Tlibfive_tree read Fobj;
    constructor five_tree_const(f: single);


    constructor five_cylinder_z(r, h: single; base__0: TVertex3f);

    constructor five_rotate_y(t: TFiveClass; angle: single; center__0: TVertex3f; clean: boolean);

    destructor Destroy; override;

  end;

implementation

constructor TFiveClass.five_tree_const(f: single);
begin
  Fobj := libfive_tree_const(f);
end;

constructor TFiveClass.five_cylinder_z(r, h: single; base__0: TVertex3f);
var
  tr, th: Tlibfive_tree;
  tbase__0: Ttvec3;
begin
  tr := libfive_tree_const(r);
  th := libfive_tree_const(h);
  tbase__0.x := libfive_tree_const(base__0[0]);
  tbase__0.y := libfive_tree_const(base__0[1]);
  tbase__0.z := libfive_tree_const(base__0[2]);
  Fobj := cylinder_z(tr, th, tbase__0);
  libfive_tree_delete(tbase__0.z);
  libfive_tree_delete(tbase__0.y);
  libfive_tree_delete(tbase__0.x);
  libfive_tree_delete(th);
  libfive_tree_delete(tr);
end;

constructor TFiveClass.five_rotate_y(t: TFiveClass; angle: single; center__0: TVertex3f; clean: boolean);
var
  tt, tangle: Tlibfive_tree;
  tcenter__0: Ttvec3;
begin
  tt := libfive_tree_const(angle);
  tangle := libfive_tree_const(angle);
  tcenter__0.x := libfive_tree_const(center__0[0]);
  tcenter__0.y := libfive_tree_const(center__0[1]);
  tcenter__0.z := libfive_tree_const(center__0[2]);
  fobj := rotate_y(t.obj, tangle, tcenter__0);
  libfive_tree_delete(tcenter__0.z);
  libfive_tree_delete(tcenter__0.y);
  libfive_tree_delete(tcenter__0.x);
  libfive_tree_delete(tangle);
  libfive_tree_delete(tt);
  if clean then begin
    t.Free;
  end;
end;

destructor TFiveClass.Destroy;
begin
  libfive_tree_delete(Fobj);
  inherited Destroy;
end;

end.
