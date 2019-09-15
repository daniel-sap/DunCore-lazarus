unit SingleLinkedList2ConquerSort;

interface

uses
  SingleLinkedList, Sort,
  LinkedList, SingleLinkedNode, LinkedListNode,
  SingleLinkedListDataNode;

type

  TConquerSortData<T1: class> = class
  public
    First: TSingleLinkedNode<T1>;
    Last: TSingleLinkedNode<T1>;
    Count: Integer;
  end;

  TSingleLinkedList2ConquerSort<T: class> = class
  private
    fList: TSingleLinkedList<T>;
    fComparator: TComparator<T>;
    fData: TLinkedList<TConquerSortData<T>>;

    node1, node2, node1prev, node2prev: TSingleLinkedNode<T>;

    fData1, fData2: TConquerSortData<T>;
    fCurrentDataNode: TLinkedListItem<TConquerSortData<T>>;
    fNode: TSingleLinkedNode<T>;

    procedure processFromNode();
    procedure mergeData();
  public
    movesCount: Int64;
    procedure sort(aList: TSingleLinkedList<T>; comparator: TComparator<T>);
    function getDataCount: Integer;
  end;


implementation

procedure TSingleLinkedList2ConquerSort<T>.sort(aList: TSingleLinkedList<T>; comparator: TComparator<T>);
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
  fCurrentDataNode.Data.Last.Next := nil;
end;

procedure TSingleLinkedList2ConquerSort<T>.processFromNode();
begin
  if (fNode.Next = nil) then begin
    fCurrentDataNode.Data.First := fNode;
    fCurrentDataNode.Data.Last := fNode;
    fCurrentDataNode.Data.Count := 1;
  end
  else begin
    fComparator.Compare(fNode.Data, fNode.Next.Data);
    fCurrentDataNode.Data.Count := 2;
    if (fComparator.Result = 1) then begin
      fCurrentDataNode.Data.First := fNode.Next;
      fList.moveToNext(fNode);
      inc(movesCount);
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

procedure TSingleLinkedList2ConquerSort<T>.mergeData();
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
        node2.Next := node1;
        inc(movesCount);
        Exit;
      end;

      node2prev := node2;
      node2 := node2.Next;
      fComparator.Compare(node1.Data, node2.Data);
    until (fComparator.Result = -1);
    node2prev.Next := node1;
    inc(movesCount);
  end;

  while True do
  begin
    repeat
      if (node1 = fData1.Last) then begin
        node1.Next := node2;
        fData1.Last := fData2.Last;
        inc(movesCount);
        Exit;
      end;

      node1prev := node1;
      node1 := node1.Next;
      fComparator.Compare(node1.Data, node2.Data);
    until (fComparator.Result = 1);
    node1prev.Next := node2;

    repeat
      if (node2 = fData2.Last) then begin
        node2.Next := node1;
        inc(movesCount);
        Exit;
      end;

      node2prev := node2;
      node2 := node2.Next;
      fComparator.Compare(node1.Data, node2.Data);
    until (fComparator.Result = -1);
    node2prev.Next := node1;
    inc(movesCount);
  end;

end;

function TSingleLinkedList2ConquerSort<T>.getDataCount: Integer;
begin
  Result := fData.count;
end;

end.
