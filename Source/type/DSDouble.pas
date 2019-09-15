unit DSDouble;

interface

uses
  DSType;

type

  TDSDouble = class(TDSType)
  private
    fValue: Double;
    procedure setValue(const Value: Double);
  public
    constructor Create(aValue: Double); reintroduce; virtual;
    function asVariant: Variant; override;
    function clone: TDSType; override;
    property Value: Double read fValue write setValue;
  end;

implementation

constructor TDSDouble.Create(aValue: Double);
begin
  inherited Create();
  fValue := aValue;
end;

procedure TDSDouble.setValue(const Value: Double);
begin
  fValue := Value;
  NotifyAllChangeListeners();
end;

function TDSDouble.clone: TDSType;
begin
  Result := TDSDouble.Create(Value);
end;

function TDSDouble.asVariant: Variant;
begin
  Result := Value;
end;

end.
