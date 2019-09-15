unit LinkedListConquerSort;

{$mode delphiunicode}

interface

uses
  LinkedList, Sort, LinkedListNode, Generics.Collections,
  SingleLinkedList2, SingleLinkedListNodeIntf,
  SingleLinkedListN, SingleLinkedListDataNodeIntf;

type

  TConquerSortData<T: class> = class
  public
    First: TLinkedListItem<T>;
    Last: TLinkedListItem<T>;
    Count: Integer;
  end;

  TLinkedListConquerSort<T: class> = class
  private
    fList: TLinkedList<T>;
    fComparator: TComparator<T>;
    fData: TLinkedList<(TConquerSortData<T>)>;

    node1, node2: TLinkedListItem<T>;

    fData1, fData2: TConquerSortData<T>;
    fCurrentDataNode: TLinkedListItem<(TConquerSortData<T>)>;
    fNode: TLinkedListItem<T>;

    procedure processFromNode();
    procedure mergeData();
  public
    procedure sort(aList: TLinkedList<T>; comparator: TComparator<T>);
    function getDataCount: Integer;
  end;

  TConquerSortData2 = class
  public
    First: ISingleLinkedListNode;
    Last: ISingleLinkedListNode;
    Count: Integer;
  end;

  TSingleLinkedListConquerSort<T: class> = class
  private
    fList1: TSingleLinkedList<ISingleLinkedListNode>;
    fComparator: TComparator<T>;
    fData: TLinkedList<TConquerSortData2>;

    node1, node2, node1prev, node2prev: ISingleLinkedListNode;
    node2start: ISingleLinkedListNode;

    fData1, fData2: TConquerSortData2;
    fCurrentDataNode: TLinkedListItem<TConquerSortData2>;
    fNode: ISingleLinkedListNode;

    procedure processFromNode();
    procedure mergeData();
  public
    movesCount: Int64;
    procedure sort(aList: TSingleLinkedList<ISingleLinkedListNode>; comparator: TComparator<T>);
    function getDataCount: Integer;
  end;

implementation

procedure TLinkedListConquerSort<T>.sort(aList: TLinkedList<T>; comparator: TComparator<T>);
var
  i: Integer;
begin
  if (aList.First = nil) then
    exit;

  fComparator := comparator;
  fList := aList;
  fData := TLinkedList<(TConquerSortData<T>)>.Create();
  for i := 1 to 100 do
    fData.add(TConquerSortData<T>.Create);
  fCurrentDataNode := fData.First;
  fNode := aList.First;
  processFromNode();
  fNode := fCurrentDataNode.Data.Last.Next;
  while (fNode <> nil) do
  begin
    fCurrentDataNode := fCurrentDataNode.Next;
    processFromNode();
    fNode := fCurrentDataNode.Data.Last.Next;
  end;

  while (fCurrentDataNode.Prev <> nil) do
  begin
    fData1 := fCurrentDataNode.Prev.Data;
    fData2 := fCurrentDataNode.Data;
    mergeData();
    fCurrentDataNode := fCurrentDataNode.Prev;
  end;

  fList.First := fCurrentDataNode.Data.First;
  fCurrentDataNode.Data.First.Prev := nil;
  fCurrentDataNode.Data.Last.Next := nil;
end;

procedure TLinkedListConquerSort<T>.processFromNode();
begin
  if (fNode.Next = nil) then begin
    fCurrentDataNode.Data.First := fNode;
    fCurrentDataNode.Data.Last := fNode;
    fCurrentDataNode.Data.Count := 1;
  end
  else begin
    fCurrentDataNode.Data.Count := 2;
    fComparator.Compare(fNode.Data, fNode.Next.Data);
    if (fComparator.Result = 1) then begin
      fCurrentDataNode.Data.First := fNode.Next;
//      fList.moveForward(fNode);
      fNode.Next := fCurrentDataNode.Data.First.Next;
      fNode.Prev := fCurrentDataNode.Data.First;
      fCurrentDataNode.Data.First.Next := fNode;
      if (fNode.Next <> nil) then
        fNode.Next.Prev := fNode;



    end
    else begin
      fCurrentDataNode.Data.First := fNode;
      fNode := fNode.Next;
    end;

    while (true) do begin
      if (fNode.Next = nil) then begin
        break;
      end
      else begin
        fComparator.Compare(fNode.Data, fNode.Next.Data);
        if (fComparator.Result = 1) then begin
          break;
        end
        else begin
          fCurrentDataNode.Data.Count := fCurrentDataNode.Data.Count + 1;
        end;
      end;

      fNode := fNode.Next;
    end;
    fCurrentDataNode.Data.Last := fNode;
  end;

  while (fCurrentDataNode.Prev <> nil) do begin
    if (fCurrentDataNode.Prev.Data.Count > (fCurrentDataNode.Data.Count)) then
      break;

    fData1 := fCurrentDataNode.Prev.Data;
    fData2 := fCurrentDataNode.Data;

    mergeData();
    fCurrentDataNode := fCurrentDataNode.Prev;
  end;

end;

procedure TLinkedListConquerSort<T>.mergeData();
begin
  fData1.Count := fData1.Count + fData2.Count;
  node1 := fData1.First;
  node2 := fData2.First;

  fComparator.Compare(node1.Data, node2.Data);
  if (fComparator.Result = 1) then
  begin
    fData1.First := node2;
    repeat
      if (node2 = fData2.Last) then begin
        fData1.Last.Next := fData2.Last.Next;
        node2.Next := node1;
        node1.Prev := node2;
        Exit;
      end;

      node2 := node2.Next;
      fComparator.Compare(node1.Data, node2.Data);
    until fComparator.Result = -1;
    node2.Prev.Next := node1;
    node1.Prev := node2.Prev;
  end;

  while True do
  begin
    repeat
      if (node1 = fData1.Last) then begin
        node1.Next := node2;
        node2.Prev := node1;
        fData1.Last := fData2.Last;
        Exit;
      end;
      node1 := node1.Next;
      fComparator.Compare(node1.Data, node2.Data);
    until fComparator.Result = 1;
    node1.Prev.Next := node2;
    node2.Prev := node1.Prev;

    repeat
      if (node2 = fData2.Last) then begin
        fData1.Last.Next := fData2.Last.Next;
        node2.Next := node1;
        node1.Prev := node2;
        Exit;
      end;
      node2 := node2.Next;
      fComparator.Compare(node1.Data, node2.Data);
    until fComparator.Result = -1;
    node2.Prev.Next := node1;
    node1.Prev := node2.Prev;
  end;

end;

function TLinkedListConquerSort<T>.getDataCount: Integer;
begin
  Result := fData.count;
end;


// TSingleLinkedListConquerSort

procedure TSingleLinkedListConquerSort<T>.sort(aList: TSingleLinkedList<ISingleLinkedListNode>; comparator: TComparator<T>);
var
  i: Integer;
begin
  if (aList = nil) then
    exit;
  if (comparator = nil) then
    exit;
  if (aList.First = nil) then
    exit;

  movesCount := 0;

  fComparator := comparator;
  fList1 := aList;
  fData := TLinkedList<TConquerSortData2>.Create();
  for i := 1 to 100 do
    fData.add(TConquerSortData2.Create);
  fCurrentDataNode := fData.First;

  fNode := aList.First;
  processFromNode();
  fNode := fCurrentDataNode.Data.Last.getNext;
  while (fNode <> nil) do
  begin
    fCurrentDataNode := fCurrentDataNode.Next;
    processFromNode();
    fNode := fCurrentDataNode.Data.Last.getNext;
  end;

  while (fCurrentDataNode.Prev <> nil) do
  begin
    fData1 := fCurrentDataNode.Prev.Data;
    fData2 := fCurrentDataNode.Data;
    mergeData();
    fCurrentDataNode := fCurrentDataNode.Prev;
  end;
end;

procedure TSingleLinkedListConquerSort<T>.processFromNode();
begin
  if (fNode.getNext = nil) then begin
    fCurrentDataNode.Data.First := fNode;
    fCurrentDataNode.Data.Last := fNode;
    fCurrentDataNode.Data.Count := 1;
  end
  else begin
    fComparator.Compare(TObject(fNode), TObject(fNode.getNext));
    fCurrentDataNode.Data.Count := 2;
    if (fComparator.Result = 1) then begin
      fCurrentDataNode.Data.First := fNode.getNext;
      fList1.moveToNext(fNode);
      inc(movesCount);
    end
    else begin
      fCurrentDataNode.Data.First := fNode;
      fNode := fNode.getNext;
    end;

    while (true) do begin
      if (fNode.getNext = nil) then begin
        break;
      end
      else begin
        fComparator.Compare(TObject(fNode), TObject(fNode.getNext));
        if (fComparator.Result = 1) then begin
          break;
        end
        else begin
          fCurrentDataNode.Data.Count := fCurrentDataNode.Data.Count + 1;
        end;
      end;

      fNode := fNode.getNext;
    end;
    fCurrentDataNode.Data.Last := fNode;
  end;

  while (fCurrentDataNode.Prev <> nil) do begin
    if (fCurrentDataNode.Prev.Data.Count > (fCurrentDataNode.Data.Count)) then
      break;

    fData1 := fCurrentDataNode.Prev.Data;
    fData2 := fCurrentDataNode.Data;

    mergeData();
    fCurrentDataNode := fCurrentDataNode.Prev;
  end;

end;

procedure TSingleLinkedListConquerSort<T>.mergeData();
begin
  fData1.Count := fData1.Count + fData2.Count;
  node1 := fData1.First;
  node2 := fData2.First;

  fComparator.Compare(TObject(node1), TObject(node2));
  if (fComparator.Result = 1) then
  begin
    fData1.First := node2;
    repeat
      if (node2 = fData2.Last) then begin
        node2.setNext(node1);
        inc(movesCount);
        Exit;
      end;

      node2prev := node2;
      node2 := node2.getNext;
      fComparator.Compare(TObject(node1), TObject(node2));
    until (fComparator.Result = -1);
    node2prev.setNext(node1);
    inc(movesCount);
  end;

  while True do
  begin
    repeat
      if (node1 = fData1.Last) then begin
        node1.setNext(node2);
        fData1.Last := fData2.Last;
        inc(movesCount);
        Exit;
      end;

      node1prev := node1;
      node1 := node1.getNext;
      fComparator.Compare(TObject(node1), TObject(node2));
    until (fComparator.Result = 1);
    node1prev.setNext(node2);

    repeat
      if (node2 = fData2.Last) then begin
        node2.setNext(node1);
        inc(movesCount);
        Exit;
      end;

      node2prev := node2;
      node2 := node2.getNext;
      fComparator.Compare(TObject(node1), TObject(node2));
    until (fComparator.Result = -1);
    node2prev.setNext(node1);
    inc(movesCount);
  end;

end;

function TSingleLinkedListConquerSort<T>.getDataCount: Integer;
begin
  Result := fData.count;
end;


end.
