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
  if not Assigned(Node) then
    Exit;

  if Assigned(fFirst) then begin
    Node.setNext(fFirst);
    fFirst := Node;
  end
  else begin
    fFirst := Node;
  end;
end;

procedure TSingleLinkedList<T>.add(aNode: T; aPrev: T);
begin
  if not Assigned(aPrev) then begin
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
  if not Assigned(First) then
    exit;

  node := First;
  fFirst := nil;
  while Assigned(node) do begin
    nextNode := node.getNext;
//    node.Free();
    node := nextNode;
  end;
end;

function TSingleLinkedList<T>.extractAfter(aNode: T): T;
begin
  Result := T(aNode.getNext());
  aNode.setNext(Result.getNext());
  if Assigned(Result) then
    Result.setNext(nil);
end;

function TSingleLinkedList<T>.extractFirst: T;
begin
  Result := First;
  if Assigned(First) then
    fFirst := T(fFirst.getNext());
end;

function TSingleLinkedList<T>.getSize: Integer;
var
  node: ISingleLinkedListNode;
begin
  Result := 0;
  node := First;
  while (node <> nil) do begin
    Result := Result + 1;
    node := node.getNext;
  end;
end;

function TSingleLinkedList<T>.isEmpty: Boolean;
begin
  Result := not Assigned(First);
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
