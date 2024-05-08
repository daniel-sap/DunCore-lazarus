unit DoubleLinkedListNode;

interface

uses
  SingleLinkedListNode, DoubleLinkedListItem, SingleLinkedListNodeIntf;

type

  TDoubleLinkedListNode = class(TSingleLinkedListNode, ISingleLinkedListNode, IDoubleLinkedListItem)
  private
    fPrev: IDoubleLinkedListItem;
  public
    function getPrev: IDoubleLinkedListItem;
    procedure setPrev(Node: IDoubleLinkedListItem);
  end;

implementation

function TDoubleLinkedListNode.getPrev: IDoubleLinkedListItem;
begin
  Result := fPrev;
end;

procedure TDoubleLinkedListNode.setPrev(Node: IDoubleLinkedListItem);
begin
  fPrev := Node;
end;

end.
