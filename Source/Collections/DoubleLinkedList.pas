unit DoubleLinkedList;

interface

uses
  SingleLinkedList2, DoubleLinkedListItem;

type

  TDoubleLinkedList<T: IDoubleLinkedListItem> = class(TSingleLinkedList<T>)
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
  if not Assigned(Node) then
    Exit;

  if Assigned(First) then begin
    Node.setNext(First);
    First.setPrev(Node);
    First := Node;
  end
  else begin
    First := Node;
  end;
end;

procedure TDoubleLinkedList<T>.add(aPrev, aNode: T);
var
  vNext: IDoubleLinkedListItem;
begin
  if not Assigned(aPrev) then begin
    add(aNode);
    exit;
  end;

  vNext := IDoubleLinkedListItem(aPrev.getNext);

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
  if Assigned(Result) then begin
    Result.setPrev(nil);
  end;
end;

end.

