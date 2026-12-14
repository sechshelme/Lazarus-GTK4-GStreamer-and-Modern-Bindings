{ This file was automatically created by Lazarus. Do not edit!
  This source is only used to compile and install the package.
 }

unit fp_webgpu_package;

{$warn 5023 off : no warning about unused units}
interface

uses
  fp_webgpu, fp_glfw3webgpu, fp_webgpu_helpers, LazarusPackageIntf;

implementation

procedure Register;
begin
end;

initialization
  RegisterPackage('fp_webgpu_package', @Register);
end.
