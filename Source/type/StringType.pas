unit StringType;

interface

uses
  DSType;

type

  TDunString = class(TDunType)
  private
    fValue: String;
    procedure setValue(const Value: String);
  public
    constructor Create(aValue: String); reintroduce; virtual;
    function asVariant: Variant; override;
    function clone: TDunType; override;
    property Value: String read fValue write setValue;
  end;

implementation

constructor TDunString.Create(aValue: String);
begin
  inherited Create();
  fValue := aValue;
end;

procedure TDunString.setValue(const Value: String);
begin
  if Value <> fValue then begin
    fValue := Value;
    NotifyAllChangeListeners();
    notifyAll('', nil, Self);
  end;
end;

function TDunString.asVariant: Variant;
begin
  Result := Value;
end;

function TDunString.clone: TDunType;
begin
  Result := TDunString.Create(Value);
end;

end.
