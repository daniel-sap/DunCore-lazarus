unit PropertyObject;

interface

uses
  Generics.Collections, DSDouble, ObserverObjects, ObserverIntf;

type

  TPropertyObject = class(TSubjectObject)
  private
    fProperties: TDictionary<String, TObject>;
    fFreeList: TList<TObject>;
  public
    constructor Create(); override;
    destructor Destroy(); override;
    function getValue(aName: string): TObject;
    function getValueAsString(aName: string): String;
    function asString(aName: string): String;
    function getValueAsInteger(aName: string;aDefault: Integer = 0): Integer;
    function asInt(aName: string;aDefault: Integer = 0): Integer;
    function getValueAsDouble(aName: string; aDefault: Double = 0): Double;
    function asDouble(aName: string; aDefault: Double = 0): Double;
    function getValueAsBoolean(aName: string; aDefault: Boolean = False): Boolean;
    function asBoolean(aName: string; aDefault: Boolean = False): Boolean;
    procedure setValue(aName: string; aValue: TObject); overload;
    procedure setValue(aName: string; aString: string); overload;
    procedure setValue(aName: string; aValue: Integer); overload;
    function setValue(aName: string; aValue: Double): TDunDouble; overload;
    procedure setValue(aName: string; aValue: Boolean); overload;
    procedure clearProp(aName: string);
    procedure subscribeProp(aName: String; observer: IObserver);
    procedure unSubscribeProp(aName: String; observer: IObserver);
  public
    property Properties: TDictionary<String, TObject> read fProperties;
    property FreeList: TList<TObject> read fFreeList;
  end;

implementation

uses
  SysUtils, DSType, StringType, IntegerType, DSBoolean;

constructor TPropertyObject.create;
begin
  inherited;
  fProperties := TDictionary<String, TObject>.Create;
  fFreeList := TList<TObject>.Create();
end;

destructor TPropertyObject.destroy;
var
  obj: TObject;
begin
  while fFreeList.Count > 0 do begin
    obj := fFreeList[0];
    fFreeList.Delete(0);
    obj.Free;
  end;
  FreeAndNil(fProperties);
  inherited;
end;

procedure TPropertyObject.clearProp(aName: string);
begin
  fProperties.Remove(aName);
end;

function TPropertyObject.getValue(aName: string): TObject;
begin
  if (fProperties.ContainsKey(aName)) then
    Result := fProperties.Items[aName]
  else
    Result := nil;
end;

function TPropertyObject.asBoolean(aName: string; aDefault: Boolean): Boolean;
var
  value: TObject;
begin
  value := getValue(aName);
  if value <> nil then
    Result := TDunBoolean(value).Value
  else
    Result := aDefault;
end;

function TPropertyObject.getValueAsBoolean(aName: string; aDefault: Boolean): Boolean;
begin
  Result := asBoolean(aName, aDefault);
end;

function TPropertyObject.getValueAsDouble(aName: string; aDefault: Double): Double;
begin
  Result := asDouble(aName, aDefault);
end;

function TPropertyObject.asDouble(aName: string; aDefault: Double): Double;
var
  value: TObject;
begin
  value := getValue(aName);
  if value <> nil then
    Result := TDunDouble(value).Value
  else
    Result := aDefault;
end;

function TPropertyObject.asInt(aName: string; aDefault: Integer): Integer;
var
  value: TObject;
begin
  value := getValue(aName);
  if value <> nil then
    Result := TDunInteger(value).Value
  else
    Result := aDefault;
end;

function TPropertyObject.getValueAsInteger(aName: string; aDefault: Integer): Integer;
begin
  Result := asInt(aName, aDefault);
end;

function TPropertyObject.asString(aName: string): String;
var
  value: TObject;
begin
  value := getValue(aName);
  if value <> nil then
    Result := TDunString(value).Value
  else
    Result := '';
end;

function TPropertyObject.getValueAsString(aName: string): String;
begin
  Result := asString(aName);
end;

procedure TPropertyObject.setValue(aName: string; aValue: TObject);
begin
  fProperties.AddOrSetValue(aName, aValue);
end;

procedure TPropertyObject.setValue(aName, aString: string);
var
  stringProp: TDunString;
  value: TObject;
begin
  value := getValue(aName);
  if value = nil then begin
    stringProp := TDunString.Create(aString);
    setValue(aName, stringProp);
  end
  else begin
    if value is TDunString then begin
      TDunString(value).Value := aString;
    end
    else begin
      // problem
    end;
  end;
end;

procedure TPropertyObject.setValue(aName: string; aValue: Integer);
var
  prop: TDunInteger;
  value: TObject;
begin
  value := getValue(aName);
  if value = nil then begin
    prop := TDunInteger.Create(aValue);
    setValue(aName, prop);
  end
  else begin
    if value is TDunInteger then begin
      TDunInteger(value).Value := aValue;
    end
    else
    if value is TDunDouble then begin
      TDunDouble(value).Value := aValue;
    end
    else
    if value is TDunString then begin
      TDunString(value).Value := IntToStr(aValue);
    end
    else begin
      // problem
    end;
  end;
end;

function TPropertyObject.setValue(aName: string; aValue: Double): TDunDouble;
var
  value: TObject;
begin
  value := getValue(aName);
  if value = nil then begin
    Result := TDunDouble.Create(aValue);
    setValue(aName, Result);
  end
  else begin
    if value is TDunDouble then begin
      Result := TDunDouble(value);
      Result.Value := aValue;
    end
    else begin
      Result := nil;
    end;
  end;
end;

procedure TPropertyObject.setValue(aName: string; aValue: Boolean);
var
  prop: TDunBoolean;
  value: TObject;
begin
  value := getValue(aName);
  if value = nil then begin
    prop := TDunBoolean.Create(aValue);
    prop.ChangeData := TSubjectChangeData.Create;
    prop.ChangeData.NewValue := Self;
    prop.ChangeData.Subject := prop;
    prop.ChangeData.PropertyName := aName;
    setValue(aName, prop);
  end
  else begin
    if value is TDunBoolean then begin
      TDunBoolean(value).Value := aValue;
    end
    else begin
      // problem
    end;
  end;
end;

procedure TPropertyObject.subscribeProp(aName: String; observer: IObserver);
var
  value: TObject;
begin
  value := getValue(aName);
  if not (value is TDunType) then
    Exit;
  TDunType(value).subscribe(observer);
end;

procedure TPropertyObject.unSubscribeProp(aName: String; observer: IObserver);
var
  value: TObject;
begin
  value := getValue(aName);
  if not (value is TDunType) then
    Exit;
  TDunType(value).unSubscribe(observer);

end;

end.
