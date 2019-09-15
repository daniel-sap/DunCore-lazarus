unit MultiplyTwoValues;

interface

uses
  DSType, Logic;

type

  TMultiplyTwoValues = class(TLogic, IChangeListener)
  private
    fValue2: TDStype;
    fValue1: TDSType;
    procedure setValue1(const Value: TDSType);
    procedure setValue2(const Value: TDStype);
  public
    Destination: TDSType;
    roundDigits: Integer;
    constructor Create(); virtual;
    procedure changed();
    property Value1: TDSType read fValue1 write setValue1;
    property Value2: TDStype read fValue2 write setValue2;
  end;

implementation

uses
  DSDouble, IntegerType, Math;

constructor TMultiplyTwoValues.Create;
begin
  roundDigits := -1;
end;

procedure TMultiplyTwoValues.setValue1(const Value: TDSType);
begin
  fValue1 := Value;
  if (fValue1 <> nil) then
  begin
    fValue1.addChangeListener(Self)
  end;
end;

procedure TMultiplyTwoValues.setValue2(const Value: TDStype);
begin
  fValue2 := Value;
  if (fValue2 <> nil) then
  begin
    fValue2.addChangeListener(Self)
  end;
end;

procedure TMultiplyTwoValues.changed;
var
  val1, val2: double;
begin
  if (Value1 is TDSInteger) then begin
    val1 := TDSInteger(Value1).Value;
  end
  else
    val1 := TDSDouble(Value1).Value;

  if (Value2 is TDSInteger) then begin
    val2 := TDSInteger(Value2).Value;
  end
  else
    val2 := TDSDouble(Value2).Value;

  if (Destination is TDSInteger) then begin
    TDSInteger(Destination).Value := Round(val1 * val2);
  end
  else begin
    if roundDigits >= 0 then
      TDSDouble(Destination).Value := RoundTo(val1 * val2, roundDigits)
    else
      TDSDouble(Destination).Value := val1 * val2;
  end;
end;

end.
