unit DuplicateValue;

interface

uses
  DSType, Logic;

type

  TDuplicateValue = class(TLogic, IChangeListener)
  private
    fValue1: TDunType;
    procedure setValue1(const Value: TDunType);
  public
    Destination: TDunType;
    roundDigits: Integer;
    constructor Create(); virtual;
    procedure changed();
    property Value1: TDunType read fValue1 write setValue1;
  end;

implementation

uses
  DSDouble, IntegerType, Math;

constructor TDuplicateValue.Create;
begin
  roundDigits := -1;
end;

procedure TDuplicateValue.setValue1(const Value: TDunType);
begin
  fValue1 := Value;
  if (fValue1 <> nil) then
  begin
    fValue1.addChangeListener(Self)
  end;
end;

procedure TDuplicateValue.changed;
var
  val1, val2: double;
begin
  if (Value1 is TDunInteger) then begin
    val1 := TDunInteger(Value1).Value;
  end
  else
    val1 := TDunDouble(Value1).Value;

  if (Destination is TDunInteger) then begin
    TDunInteger(Destination).Value := Round(val1);
  end
  else begin
    if roundDigits >= 0 then
      TDunDouble(Destination).Value := RoundTo(val1, roundDigits)
    else
      TDunDouble(Destination).Value := val1;
  end;
end;

end.
