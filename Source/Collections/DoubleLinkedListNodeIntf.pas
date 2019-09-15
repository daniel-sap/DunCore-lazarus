unit DoubleLinkedListNodeIntf;

{$mode delphiunicode}

interface

uses
  SingleLinkedListNodeIntf;

type

  IDoubleLinkedListNode = interface(ISingleLinkedListNode)

    function getPrev: IDoubleLinkedListNode;
    procedure setPrev(Node: IDoubleLinkedListNode);

  end;

implementation

end.
