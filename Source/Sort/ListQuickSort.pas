unit ListQuickSort;

interface

uses
  Generics.Collections, Sort;

type

  TListSource = class(TCompareSource)
  public
    List: TList<TObject>;
    function getItem(Index: Integer): TObject; override;
    procedure exchange(i, j: Integer); override;
  end;

  TListQuickSort<T: class> = class
  public
    procedure sort(aList: TList<TObject>; comparator: TComparator<T>);
  end;

implementation

uses
  QuickSort;

procedure TListQuickSort<T>.sort(aList: TList<TObject>; comparator: TComparator<T>);
var
  source: TListSource;
  quickSort: TQuickSort<T>;
begin
  source := TListSource.Create;
  source.List := aList;
  quickSort := TQuickSort<T>.Create;
  quickSort.source := source;
  quickSort.sort(0, aList.Count-1, comparator);
  comparator.Free;
  quickSort.Free;
end;

procedure TListSource.exchange(i, j: Integer);
var
  temp: TObject;
begin
  temp := list[i];
  List[i] := List[j];
  List[j] := temp;
end;

function TListSource.getItem(Index: Integer): TObject;
begin
  Result := List[Index];
end;

end.
