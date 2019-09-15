unit DSBoolean;

interface

uses
  DSType;

type

  TDSBoolean = class(TDSType)
  private
    fValue: Boolean;
    procedure setValue(const Value: Boolean);
  public
    constructor Create(aValue: Boolean); reintroduce; virtual;
    function asVariant: Variant; override;
    function clone: TDSType; override;
    property Value: Boolean read fValue write setValue;
  end;

implementation

constructor TDSBoolean.Create(aValue: Boolean);
begin
  inherited Create();
  fValue := aValue;
end;

procedure TDSBoolean.setValue(const Value: Boolean);
begin
  if Value <> fValue then begin
    fValue := Value;
    NotifyAllChangeListeners();
    notifyAll(ChangeData);
  end;
end;

function TDSBoolean.clone: TDSType;
begin
  Result := TDSBoolean.Create(Value);
end;

function TDSBoolean.asVariant: Variant;
begin
  Result := Value;
end;

end.
