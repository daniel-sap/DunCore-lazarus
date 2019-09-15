unit SingleLinkedListDataNodeIntf;

interface

uses
  SingleLinkedListNodeIntf;

type

  ISingleLinkedListDataNode<T> = interface(ISingleLinkedListNode)
    procedure setData(aData: T);
    function getData(): T;
  end;

implementation

end.
