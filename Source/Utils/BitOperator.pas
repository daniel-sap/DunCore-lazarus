unit BitOperator;

interface

type

  TByteBitOperator = class
  private
    fValue: Byte;
  public
    constructor Create(); virtual;
    procedure setBit(aPos: Byte);
    procedure setBitValue(aPos: Byte; aValue: Boolean);
    procedure clearBit(aPos: Byte);
    function isSet(aPos: Byte): Boolean;
    property Value: Byte read fValue write fValue;
  end;

implementation

{ TByteBitOperator }

constructor TByteBitOperator.Create;
begin
  fValue := 0;
end;

function TByteBitOperator.isSet(aPos: Byte): Boolean;
begin
  Result := fValue and (1 shl aPos) > 0;
end;

procedure TByteBitOperator.setBit(aPos: Byte);
begin
  fValue := fValue or (1 shl aPos);
end;

procedure TByteBitOperator.setBitValue(aPos: Byte; aValue: Boolean);
begin
  if aValue then
    setBit(aPos);
end;

procedure TByteBitOperator.clearBit(aPos: Byte);
begin
  // TODO
end;

end.
