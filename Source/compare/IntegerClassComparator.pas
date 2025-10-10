unit IntegerClassComparator;

interface

uses
  Sort;

type

  TIntegerClassComparator = class(TComparator)
  private
    fSmallerValue: Integer;
    fGreaterValue: Integer;
    fEqualValue: Integer;
  public
    count: Integer;
    constructor Create(aAscending: Boolean);
    procedure Compare(Value1, Value2: TObject); override;
  end;

implementation

uses
  IntegerType;

procedure TIntegerClassComparator.Compare(Value1, Value2: TObject);
begin
  count := count + 1;

  if (TDunInteger(Value1).Value < TDunInteger(Value2).Value) then
    Result := fSmallerValue
  else
  if (TDunInteger(Value1).Value > TDunInteger(Value2).Value) then
    Result := fGreaterValue
  else
    Result := fEqualValue;
end;

constructor TIntegerClassComparator.Create(aAscending: Boolean);
begin
  fEqualValue := 0;
  if (aAscending) then
  begin
    fSmallerValue := 1;
    fGreaterValue := -1;
  end
  else begin
    fSmallerValue := -1;
    fGreaterValue := 1;
  end;
end;

end.
