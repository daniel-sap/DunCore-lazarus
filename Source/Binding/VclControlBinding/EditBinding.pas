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
  if (value is TDunString) then
    TCustomEdit(control).Text := TDunString(value).Value
  else
  if (value is TDunInteger) then
    TCustomEdit(control).Text := IntToStr(TDunInteger(value).Value)
  else
  if (value is TDunDouble) then
    TCustomEdit(control).Text := FloatToStr(TDunDouble(value).Value)
  else
  if (value is TDunDate) then
    TCustomEdit(control).Text := DateToStr(TDunDate(value).Value)
end;

procedure TEditBinding.mapToProperty;
var
  value: TObject;
begin
  value := PropertyObject.getValue(PropertyName);
  if value = nil then begin
    value := TDunString.Create('');
    PropertyObject.setValue(PropertyName, value);
  end;

  if (value is TDunString) then
    TDunString(value).Value := TCustomEdit(control).Text
  else
  if (value is TDunInteger) then
    TDunInteger(value).Value := StrToInt(TCustomEdit(control).Text)
  else
  if (value is TDunDouble) then
    TDunDouble(value).Value := StrToFloat(TCustomEdit(control).Text)
  else
  if (value is TDunDate) then
    TDunDate(value).Value := StrToDate(TCustomEdit(control).Text);
end;

end.
