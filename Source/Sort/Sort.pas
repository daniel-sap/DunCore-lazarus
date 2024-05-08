unit Sort;

interface

type

  TComparator<T: class> = class
  public
    Result: Integer;
    procedure Compare(Value1, Value2: T); virtual; abstract;
  end;

  TCompareSource<T: class> = class
  public
    function getItem(Index: Integer): T; virtual; abstract;
    procedure exchange(i, j: Integer); virtual; abstract;
  end;

  TSort<T: class> = class
  public
    source: TCompareSource<T>;
    procedure sort(L, R: Integer; comparator: TComparator<T>); virtual; abstract;
  end;

implementation

end.
