unit IntegerType;

interface

uses
  DSType;

type

  TDunInteger = class(TDunType)
  private
    fValue: Integer;
    procedure setValue(const Value: Integer);
  public
    constructor Create(aValue: Integer); reintroduce; virtual;
    function asVariant: Variant; override;
    function clone: TDunType; override;
    property Value: Integer read fValue write setValue;
  end;

implementation

constructor TDunInteger.Create(aValue: Integer);
begin
  inherited Create();
  fValue := aValue;
end;

procedure TDunInteger.setValue(const Value: Integer);
begin
  fValue := Value;
  NotifyAllChangeListeners();
end;

function TDunInteger.clone: TDunType;
begin
  Result := TDunInteger.Create(Value);
end;

function TDunInteger.asVariant: Variant;
begin
  Result := Value;
end;

end.
