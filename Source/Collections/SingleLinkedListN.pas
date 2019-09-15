unit SingleLinkedListN;

interface

uses
  SingleLinkedList2, SingleLinkedListDataNode;

type

  TSingleLinkedListN<T> = class(TSingleLinkedList<TSingleLinkedListDataNode<T>>)
  public
    function add(Item: T): TSingleLinkedListDataNode<T>; overload; virtual;
    function add(Item: T; aPrev: TSingleLinkedListDataNode<T>): TSingleLinkedListDataNode<T>; overload; virtual;
  end;

implementation

function TSingleLinkedListN<T>.add(Item: T): TSingleLinkedListDataNode<T>;
begin
  Result := TSingleLinkedListDataNode<T>.Create;
  Result.Data := Item;
  add(Result);
end;

function TSingleLinkedListN<T>.add(Item: T; aPrev: TSingleLinkedListDataNode<T>): TSingleLinkedListDataNode<T>;
begin
  Result := TSingleLinkedListDataNode<T>.Create;
  Result.Data := Item;
  add(Result, aPrev);
end;

end.
