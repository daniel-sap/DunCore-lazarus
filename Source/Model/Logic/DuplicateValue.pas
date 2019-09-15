unit DuplicateValue;

interface

uses
  DSType, Logic;

type

  TDuplicateValue = class(TLogic, IChangeListener)
  private
    fValue1: TDSType;
    procedure setValue1(const Value: TDSType);
  public
    Destination: TDSType;
    roundDigits: Integer;
    constructor Create(); virtual;
    procedure changed();
    property Value1: TDSType read fValue1 write setValue1;
  end;

implementation

uses
  DSDouble, IntegerType, Math;

constructor TDuplicateValue.Create;
begin
  roundDigits := -1;
end;

procedure TDuplicateValue.setValue1(const Value: TDSType);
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
  if (Value1 is TDSInteger) then begin
    val1 := TDSInteger(Value1).Value;
  end
  else
    val1 := TDSDouble(Value1).Value;

  if (Destination is TDSInteger) then begin
    TDSInteger(Destination).Value := Round(val1);
  end
  else begin
    if roundDigits >= 0 then
      TDSDouble(Destination).Value := RoundTo(val1, roundDigits)
    else
      TDSDouble(Destination).Value := val1;
  end;
end;

end.
