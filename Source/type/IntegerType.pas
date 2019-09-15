unit IntegerType;

interface

uses
  DSType;

type

  TDSInteger = class(TDSType)
  private
    fValue: Integer;
    procedure setValue(const Value: Integer);
  public
    constructor Create(aValue: Integer); reintroduce; virtual;
    function asVariant: Variant; override;
    function clone: TDSType; override;
    property Value: Integer read fValue write setValue;
  end;

implementation

constructor TDSInteger.Create(aValue: Integer);
begin
  inherited Create();
  fValue := aValue;
end;

procedure TDSInteger.setValue(const Value: Integer);
begin
  fValue := Value;
  NotifyAllChangeListeners();
end;

function TDSInteger.clone: TDSType;
begin
  Result := TDSInteger.Create(Value);
end;

function TDSInteger.asVariant: Variant;
begin
  Result := Value;
end;

end.
