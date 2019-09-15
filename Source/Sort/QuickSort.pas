unit QuickSort;

interface

uses
  Sort;

type

  TQuickSort<T: class> = class(TSort<T>)
  public
    procedure sort(L, R: Integer; comparator: TComparator<T>); override;
  end;

implementation

procedure TQuickSort<T>.sort(L, R: Integer; comparator: TComparator<T>);
var
  i, j, P: Integer;
begin
  repeat
    i := L;
    j := R;
    P := (L + R) shr 1;
    repeat
      comparator.Compare(source.getItem(i), source.getItem(P));
      while comparator.Result < 0 do begin
        Inc(i);
        comparator.Compare(source.getItem(i), source.getItem(P));
      end;

      comparator.Compare(source.getItem(j), source.getItem(P));
      while comparator.Result > 0 do begin
        Dec(j);
        comparator.Compare(source.getItem(j), source.getItem(P));
      end;

      if I <= J then
      begin
        if I <> J then
          source.exchange(i, j);
        if P = I then
          P := J
        else if P = J then
          P := I;
        Inc(I);
        Dec(J);
      end;
    until I > J;
    if L < j then
      sort(L, j, comparator);
    L := i;
  until i >= R;
end;

end.
