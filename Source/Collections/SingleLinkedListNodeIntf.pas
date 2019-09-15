unit SingleLinkedListNodeIntf;

{$mode delphiunicode}

interface

type

  ISingleLinkedListNode = interface(IInterface)
    ['{E3C89149-5E44-46D0-8152-379DC6748547}']
    function getNext: ISingleLinkedListNode;
    procedure setNext(Node: ISingleLinkedListNode);
  end;

implementation

end.
