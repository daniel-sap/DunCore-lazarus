unit DSDate;

interface

uses
  DSType;

type

  TDunDate = class(TDunType)
  private
    fValue: TDateTime;
    procedure setValue(const Value: TDateTime);
  public
    constructor Create(aValue: TDateTime); reintroduce; virtual;
    function asVariant: Variant; override;
    function clone: TDunType; override;
    property Value: TDateTime read fValue write setValue;
  end;

implementation

constructor TDunDate.Create(aValue: TDateTime);
begin
  inherited Create();
  fValue := aValue;
end;

procedure TDunDate.setValue(const Value: TDateTime);
begin
  fValue := Value;
  NotifyAllChangeListeners();
end;

function TDunDate.clone: TDunType;
begin
  Result := TDunDate.Create(Value);
end;

function TDunDate.asVariant: Variant;
begin
  Result := Value;
end;

end.
