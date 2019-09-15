unit DSDate;

interface

uses
  DSType;

type

  TDSDate = class(TDSType)
  private
    fValue: TDateTime;
    procedure setValue(const Value: TDateTime);
  public
    constructor Create(aValue: TDateTime); reintroduce; virtual;
    function asVariant: Variant; override;
    function clone: TDSType; override;
    property Value: TDateTime read fValue write setValue;
  end;

implementation

constructor TDSDate.Create(aValue: TDateTime);
begin
  inherited Create();
  fValue := aValue;
end;

procedure TDSDate.setValue(const Value: TDateTime);
begin
  fValue := Value;
  NotifyAllChangeListeners();
end;

function TDSDate.clone: TDSType;
begin
  Result := TDSDate.Create(Value);
end;

function TDSDate.asVariant: Variant;
begin
  Result := Value;
end;

end.
