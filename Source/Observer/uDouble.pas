unit uDouble;

interface

type

  TDouble = class
  private
    fValue: Double;
    procedure setValue(const Value: Double);
  public
    constructor Create(aValue: Double); virtual;
    property Value: Double read fValue write setValue;
  end;

implementation

constructor TDouble.Create(aValue: Double);
begin
  fValue := aValue;
end;

procedure TDouble.setValue(const Value: Double);
begin
  fValue := Value;
end;

end.
