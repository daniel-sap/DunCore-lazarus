unit DoubleLinkedListNode;

{$mode delphiunicode}

interface

uses
  SingleLinkedListNode, DoubleLinkedListNodeIntf, SingleLinkedListNodeIntf;

type

  TDoubleLinkedListNode = class(TSingleLinkedListNode, ISingleLinkedListNode, IDoubleLinkedListNode)
  private
    fPrev: IDoubleLinkedListNode;
  public
    function getPrev: IDoubleLinkedListNode;
    procedure setPrev(Node: IDoubleLinkedListNode);
  end;

implementation

function TDoubleLinkedListNode.getPrev: IDoubleLinkedListNode;
begin
  Result := fPrev;
end;

procedure TDoubleLinkedListNode.setPrev(Node: IDoubleLinkedListNode);
begin
  fPrev := Node;
end;

end.
