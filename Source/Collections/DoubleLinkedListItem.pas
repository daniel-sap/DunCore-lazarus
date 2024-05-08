unit DoubleLinkedListItem;

interface

uses
  SingleLinkedListNodeIntf;

type

  IDoubleLinkedListItem = interface(ISingleLinkedListNode)
    ['{ECB7ABD4-120B-4C92-AD41-00A1B3CC019D}']
    function getPrev: IDoubleLinkedListItem;
    procedure setPrev(Node: IDoubleLinkedListItem);

  end;

implementation

end.
