unit SingleLinkedListNode;

{$mode delphiunicode}

interface

uses
  InterfaceObject, SingleLinkedListNodeIntf;

type

  TSingleLinkedListNode = class(TInterfaceObject, ISingleLinkedListNode)
  private
    fNext: ISingleLinkedListNode;
  public
    function getNext: ISingleLinkedListNode;
    procedure setNext(aNode: ISingleLinkedListNode);
  end;

implementation

function TSingleLinkedListNode.getNext: ISingleLinkedListNode;
begin
  Result := fNext;
end;

procedure TSingleLinkedListNode.setNext(aNode: ISingleLinkedListNode);
begin
  fNext := aNode;
end;

end.
