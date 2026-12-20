{ This file was automatically created by Lazarus. Do not edit!
  This source is only used to compile and install the package.
 }

unit fp_five_package;

{$warn 5023 off : no warning about unused units}
interface

uses
  fp_five_obj, fp_libfive, fp_libfive_stdlib, LazarusPackageIntf;

implementation

procedure Register;
begin
end;

initialization
  RegisterPackage('fp_five_package', @Register);
end.
