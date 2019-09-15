unit SingleLinkedListDataNode;

interface

uses
  SingleLinkedListNode, SingleLinkedListDataNodeIntf, SingleLinkedListNodeIntf;

type

  TSingleLinkedListDataNode<T> = class(TSingleLinkedListNode, ISingleLinkedListDataNode<T>, ISingleLinkedListNode)
  private
    fData: T;
    procedure setData(aData: T);
    function getData(): T;
  public
    property Data: T read getData write setData;
  end;

implementation

function TSingleLinkedListDataNode<T>.getData: T;
begin
  Result := fData;
end;

procedure TSingleLinkedListDataNode<T>.setData(aData: T);
begin
  fData := aData;
end;

end.
