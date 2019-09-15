unit OneElementSort;

interface

uses
  Sort, LinkedList, LinkedListNode;

type

  TOneElementSort<T: class> = class
  public
    List: TLinkedList<T>;
    Element: TLinkedListItem<T>;
    comparator: TComparator<T>;
    procedure sortIncreased();
    procedure sortDecreased();
  end;

implementation

procedure TOneElementSort<T>.sortIncreased;
var
  node: TLinkedListItem<T>;
  prevNode: TLinkedListItem<T>;
begin
  node := Element.Next;

  // No move when increasing the last node
  if (node = nil) then
    Exit;

  comparator.Compare(Element.Data, node.Data);
  // if increased node is still smaller or equal we don't have move
  if comparator.Result < 1 then
    exit;

  node := node.Next;
  if (node = nil) then
    Exit;

  comparator.Compare(Element.Data, node.Data);
  if comparator.Result < 1 then begin
    list.MoveForward(Element);
    Exit;
  end;

  prevNode := node;
  node := node.Next;
  while node <> nil do begin
    comparator.Compare(Element.Data, node.Data);
    if not comparator.Result = 1 then
      Break;
    prevNode := node;
    node := node.Next;
  end;
  list.moveAfter(prevNode, Element);
end;

procedure TOneElementSort<T>.sortDecreased;
var
  node: TLinkedListItem<T>;
begin
  node := Element.Prev;

  // no move when decreasing first node
  if node = nil then
    exit;

  comparator.Compare(Element.Data, node.Data);
  // if decreased element is still bigger than previous we don't move
  if comparator.Result > -1 then
    exit;

  node := node.Prev;
  if (node = nil) then begin
    list.MoveToTop(Element);
    exit;
  end;

  comparator.Compare(Element.Data, node.Data);
  if comparator.Result > -1 then begin
    list.MoveBackward(Element);
    Exit;
  end;

  node := node.Prev;
  while node <> nil do begin
    comparator.Compare(Element, node);
    if (comparator.Result > -1) then begin
      Break;
    end;
    node := node.Prev;
  end;
  list.moveAfter(node, Element);
end;

end.
