unit MultiplyTwoValues;

interface

uses
  DSType, Logic;

type

  TMultiplyTwoValues = class(TLogic, IChangeListener)
  private
    fValue2: TDuntype;
    fValue1: TDunType;
    procedure setValue1(const Value: TDunType);
    procedure setValue2(const Value: TDuntype);
  public
    Destination: TDunType;
    roundDigits: Integer;
    constructor Create(); virtual;
    procedure changed();
    property Value1: TDunType read fValue1 write setValue1;
    property Value2: TDuntype read fValue2 write setValue2;
  end;

implementation

uses
  DSDouble, IntegerType, Math;

constructor TMultiplyTwoValues.Create;
begin
  roundDigits := -1;
end;

procedure TMultiplyTwoValues.setValue1(const Value: TDunType);
begin
  fValue1 := Value;
  if (fValue1 <> nil) then
  begin
    fValue1.addChangeListener(Self)
  end;
end;

procedure TMultiplyTwoValues.setValue2(const Value: TDuntype);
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
  if (Value1 is TDunInteger) then begin
    val1 := TDunInteger(Value1).Value;
  end
  else
    val1 := TDunDouble(Value1).Value;

  if (Value2 is TDunInteger) then begin
    val2 := TDunInteger(Value2).Value;
  end
  else
    val2 := TDunDouble(Value2).Value;

  if (Destination is TDunInteger) then begin
    TDunInteger(Destination).Value := Round(val1 * val2);
  end
  else begin
    if roundDigits >= 0 then
      TDunDouble(Destination).Value := RoundTo(val1 * val2, roundDigits)
    else
      TDunDouble(Destination).Value := val1 * val2;
  end;
end;

end.
