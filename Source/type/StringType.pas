unit StringType;

interface

uses
  DSType;

type

  TDSString = class(TDSType)
  private
    fValue: String;
    procedure setValue(const Value: String);
  public
    constructor Create(aValue: String); reintroduce; virtual;
    function asVariant: Variant; override;
    function clone: TDSType; override;
    property Value: String read fValue write setValue;
  end;

implementation

constructor TDSString.Create(aValue: String);
begin
  inherited Create();
  fValue := aValue;
end;

procedure TDSString.setValue(const Value: String);
begin
  if Value <> fValue then begin
    fValue := Value;
    NotifyAllChangeListeners();
    notifyAll('', nil, Self);
  end;
end;

function TDSString.asVariant: Variant;
begin
  Result := Value;
end;

function TDSString.clone: TDSType;
begin
  Result := TDSString.Create(Value);
end;

end.
