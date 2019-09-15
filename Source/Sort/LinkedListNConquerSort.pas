unit LinkedListNConquerSort;

interface

uses
  SingleLinkedListDataNodeIntf, SingleLinkedListNodeIntf, SingleLinkedListN, Sort, LinkedList, LinkedListNode,
  SingleLinkedListDataNode;

type

  TConquerSortData2 = class
  public
    First: ISingleLinkedListNode;
    Last: ISingleLinkedListNode;
    Count: Integer;
  end;

  TSingleLinkedListNConquerSort = class
  private
    fList: TSingleLinkedListN<TObject>;
    fComparator: TComparator<TObject>;
    fData: TLinkedList<TConquerSortData2>;

    node1, node2, node1prev, node2prev: ISingleLinkedListNode;

    fData1, fData2: TConquerSortData2;
    fCurrentDataNode: TLinkedListItem<TConquerSortData2>;
    fNode: ISingleLinkedListNode;

    procedure processFromNode();
    procedure mergeData();
  public
    movesCount: Int64;
    procedure sort(aList: TSingleLinkedListN<TObject>; comparator: TComparator<TObject>);
    function getDataCount: Integer;
  end;


implementation

procedure TSingleLinkedListNConquerSort.sort(aList: TSingleLinkedListN<TObject>; comparator: TComparator<TObject>);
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

procedure TSingleLinkedListNConquerSort.processFromNode();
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
      fList.moveToNext(fNode);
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

procedure TSingleLinkedListNConquerSort.mergeData();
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

function TSingleLinkedListNConquerSort.getDataCount: Integer;
begin
  Result := fData.count;
end;

end.
