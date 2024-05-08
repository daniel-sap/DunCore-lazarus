unit DoubleLinkedListDataNodeIntf;

interface

uses
  DoubleLinkedListItem;
type

  IDoubleLinkedListDataNode<T> = interface(IDoubleLinkedListItem)
    procedure setData(aData: T);
    function getData(): T;
  end;

implementation

end.
