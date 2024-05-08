unit ListQuickSort;

interface

uses
  Generics.Collections, Sort;

type

  TListSource<T: class> = class(TCompareSource<T>)
  public
    List: TList<T>;
    function getItem(Index: Integer): T; override;
    procedure exchange(i, j: Integer); override;
  end;

  TListQuickSort<T: class> = class
  public
    procedure sort(aList: TList<T>; comparator: TComparator<T>);
  end;

implementation

uses
  QuickSort;

procedure TListQuickSort<T>.sort(aList: TList<T>; comparator: TComparator<T>);
var
  source: TListSource<T>;
  quickSort: TQuickSort<T>;
begin
  if aList.Count < 2 then
    exit;

  source := TListSource<T>.Create;
  source.List := aList;
  quickSort := TQuickSort<T>.Create;
  quickSort.source := source;

  quickSort.sort(0, aList.Count-1, comparator);

  quickSort.Free;
  source.Free;
end;

procedure TListSource<T>.exchange(i, j: Integer);
var
  temp: T;
begin
  temp := list[i];
  List[i] := List[j];
  List[j] := temp;
end;

function TListSource<T>.getItem(Index: Integer): T;
begin
  Result := List[Index];
end;

end.
