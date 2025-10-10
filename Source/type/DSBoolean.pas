unit DSBoolean;

interface

uses
  DSType;

type

  TDunBoolean = class(TDunType)
  private
    fValue: Boolean;
    procedure setValue(const Value: Boolean);
  public
    constructor Create(aValue: Boolean); reintroduce; virtual;
    function asVariant: Variant; override;
    function clone: TDunType; override;
    property Value: Boolean read fValue write setValue;
  end;

implementation

constructor TDunBoolean.Create(aValue: Boolean);
begin
  inherited Create();
  fValue := aValue;
end;

procedure TDunBoolean.setValue(const Value: Boolean);
begin
  if Value <> fValue then begin
    fValue := Value;
    NotifyAllChangeListeners();
    notifyAll(ChangeData);
  end;
end;

function TDunBoolean.clone: TDunType;
begin
  Result := TDunBoolean.Create(Value);
end;

function TDunBoolean.asVariant: Variant;
begin
  Result := Value;
end;

end.
