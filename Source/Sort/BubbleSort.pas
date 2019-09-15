unit BubbleSort;

interface

uses
  Generics.Collections;

type

  TBubbleSort = class
  public
    procedure execute(aList: TList<TObject>);
    procedure test();
  end;

implementation

uses
  Classes;

procedure TBubbleSort.execute(aList: TList<TObject>);
var
  i, j: Integer;
begin
  for i := aList.Count-1 downto 2 do begin
    for j := 0 to i do
    begin

    end;
  end;
end;

procedure TBubbleSort.test;
var
  a: TStringList;
begin
  a := TStringList.Create;
  a.Sort();


end;

end.
