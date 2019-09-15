unit DoubleLinkedList;

{$mode delphiunicode}

interface

uses
  SingleLinkedList2, DoubleLinkedListNodeIntf;

type

  TDoubleLinkedList<T: IDoubleLinkedListNode> = class(TSingleLinkedList<T>)
  private

  public
    procedure add(Node: T); overload; override;
    procedure add(aPrev: T; aNode: T); overload; override;
    function extractAfter(aNode: T): T; override;
  end;

implementation

uses
  SingleLinkedListNodeIntf;

procedure TDoubleLinkedList<T>.add(Node: T);
begin
  if (Node = nil) then
    Exit;

  if (First = nil) then
    First := Node
  else begin
    Node.setNext(First);
    First.setPrev(Node);
    First := Node;
  end;
end;

procedure TDoubleLinkedList<T>.add(aPrev, aNode: T);
var
  vNext: IDoubleLinkedListNode;
begin
  if (aPrev = nil) then begin
    add(aNode);
    Exit;
  end;

  vNext := IDoubleLinkedListNode(aPrev.getNext);

  aNode.setNext(vNext);
  aNode.setPrev(aPrev);
  aPrev.setNext(aNode);
  if (vNext <> nil) then
    vNext.setPrev(aNode);
end;

function TDoubleLinkedList<T>.extractAfter(aNode: T): T;
begin
  Result := T(aNode.getNext());
  aNode.setNext(nil);
  if (Result <> nil) then
    IDoubleLinkedListNode(Result).setPrev(nil);
end;

end.

