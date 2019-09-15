unit EditBinding;

interface

uses
  ControlBinding;

type

  TEditBinding = class(TControlBinding)
  public
    procedure mapToProperty(); override;
    procedure mapToControl(); override;
  end;

implementation

uses
  SysUtils, Vcl.StdCtrls, IntegerType, StringType, DSDouble, DsDate;

procedure TEditBinding.mapToControl;
var
  value: TObject;
begin
  value := PropertyObject.getValue(PropertyName);
  if (value = nil) then
    TCustomEdit(control).Text := ''
  else
  if (value is TDSString) then
    TCustomEdit(control).Text := TDSString(value).Value
  else
  if (value is TDSInteger) then
    TCustomEdit(control).Text := IntToStr(TDSInteger(value).Value)
  else
  if (value is TDSDouble) then
    TCustomEdit(control).Text := FloatToStr(TDSDouble(value).Value)
  else
  if (value is TDSDate) then
    TCustomEdit(control).Text := DateToStr(TDSDate(value).Value)
end;

procedure TEditBinding.mapToProperty;
var
  value: TObject;
begin
  value := PropertyObject.getValue(PropertyName);
  if value = nil then begin
    value := TDSString.Create('');
    PropertyObject.setValue(PropertyName, value);
  end;

  if (value is TDSString) then
    TDSString(value).Value := TCustomEdit(control).Text
  else
  if (value is TDSInteger) then
    TDSInteger(value).Value := StrToInt(TCustomEdit(control).Text)
  else
  if (value is TDSDouble) then
    TDSDouble(value).Value := StrToFloat(TCustomEdit(control).Text)
  else
  if (value is TDSDate) then
    TDSDate(value).Value := StrToDate(TCustomEdit(control).Text);
end;

end.
