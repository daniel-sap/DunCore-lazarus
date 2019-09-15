unit SingleLinkedList2;

interface

uses
  SingleLinkedListNodeIntf;

type

  TSingleLinkedList<T: ISingleLinkedListNode> = class(TObject)
  private
    fFirst: T;
    function getSize: Integer;
  public
    procedure add(Node: T); overload; virtual;
    procedure add(aNode: T; aPrev: T); overload; virtual;
    function extractAfter(aNode: T): T; virtual;
    function extractFirst(): T; virtual;
    procedure clear();
    procedure moveToNext(node: ISingleLinkedListNode);
    function isEmpty: Boolean;

    property First: T read fFirst write fFirst;
    property Size: Integer read getSize;
  end;


implementation

procedure TSingleLinkedList<T>.add(Node: T);
begin
  if (Node = nil) then
    Exit;

  if (fFirst = nil) then
    fFirst := Node
  else begin
    Node.setNext(fFirst);
    fFirst := Node;
  end;
end;

procedure TSingleLinkedList<T>.add(aNode: T; aPrev: T);
begin
  if (aPrev = nil) then begin
    add(aNode);
    Exit;
  end;

  aNode.setNext(aPrev.getNext());
  aPrev.setNext(aNode);
end;

procedure TSingleLinkedList<T>.clear;
var
  node, nextNode: ISingleLinkedListNode;
begin
  if (First = nil) then
    exit;

  node := First;
  fFirst := nil;
  while (node <> nil) do begin
    nextNode := node.getNext;
    TObject(node).Free;
    node := nextNode;
  end;
end;

function TSingleLinkedList<T>.extractAfter(aNode: T): T;
begin
  Result := T(aNode.getNext());
  aNode.setNext(Result.getNext());
  if (Result <> nil) then
    Result.setNext(nil);
end;

function TSingleLinkedList<T>.extractFirst: T;
begin
  Result := First;
  if (First <> nil) then
    fFirst := T(fFirst.getNext());
end;

function TSingleLinkedList<T>.getSize: Integer;
var
  node: ISingleLinkedListNode;
begin
  Result := 0;
  node := First;
  while (node <> nil) do
  begin
    Result := Result + 1;
    node := node.getNext;
  end;

end;

function TSingleLinkedList<T>.isEmpty: Boolean;
begin
  Result := First = nil;
end;

// This method breaks the consistency of the list. Cause we don't know the
// previous node
procedure TSingleLinkedList<T>.moveToNext(node: ISingleLinkedListNode);
var
  nextNode: ISingleLinkedListNode;
begin
  nextNode := node.getNext;
  node.setNext(nextNode.getNext);
  nextNode.setNext(node);
end;

end.
