unit DoubleLinkedListDataNodeIntf;

{$mode delphiunicode}

interface

uses
  DoubleLinkedListNodeIntf;
type

  IDoubleLinkedListDataNode<T> = interface(IDoubleLinkedListNode)
    procedure setData(aData: T);
    function getData(): T;
  end;

implementation

end.
