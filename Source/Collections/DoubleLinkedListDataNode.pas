unit DoubleLinkedListDataNode;

{$mode delphiunicode}

interface

uses
  DoubleLinkedListNode, DoubleLinkedListDataNodeIntf, DoubleLinkedListNodeIntf,
  SingleLinkedListNodeIntf;

type

  TDoubleLinkedListDataNode<T1> = class(TDoubleLinkedListNode, IDoubleLinkedListDataNode<T1>, IDoubleLinkedListNode, ISingleLinkedListNode)
  private
    fData: T1;
    procedure setData(aData: T1);
    function getData(): T1;
  public
    property Data: T1 read getData write setData;
  end;

implementation

function TDoubleLinkedListDataNode<T1>.getData: T1;
begin
  Result := fData;
end;

procedure TDoubleLinkedListDataNode<T1>.setData(aData: T1);
begin
  fData := aData;
end;

end.
