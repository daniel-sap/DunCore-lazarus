unit DSDouble;

interface

uses
  DSType;

type

  TDunDouble = class(TDunType)
  private
    fValue: Double;
    procedure setValue(const Value: Double);
  public
    constructor Create(aValue: Double); reintroduce; virtual;
    function asVariant: Variant; override;
    function clone: TDunType; override;
    property Value: Double read fValue write setValue;
  end;

implementation

constructor TDunDouble.Create(aValue: Double);
begin
  inherited Create();
  fValue := aValue;
end;

procedure TDunDouble.setValue(const Value: Double);
begin
  fValue := Value;
  NotifyAllChangeListeners();
end;

function TDunDouble.clone: TDunType;
begin
  Result := TDunDouble.Create(Value);
end;

function TDunDouble.asVariant: Variant;
begin
  Result := Value;
end;

end.
