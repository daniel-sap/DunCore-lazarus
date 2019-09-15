unit DoubleLinkedListN;

{$mode delphiunicode}

interface

uses
  DoubleLinkedList, DoubleLinkedListDataNode, DoubleLinkedListNodeIntf;

type

  TDoubleLinkedListN<T> = class(TDoubleLinkedList<TDoubleLinkedListDataNode<T>>)
  public
    function add(aData: T): TDoubleLinkedListDataNode<T>; overload;
    function add(item: TDoubleLinkedListDataNode<T>; aData: T): TDoubleLinkedListDataNode<T>; overload;

  end;

implementation

function TDoubleLinkedListN<T>.add(aData: T): TDoubleLinkedListDataNode<T>;
var
  node: TDoubleLinkedListDataNode<T>;
begin
  node := TDoubleLinkedListDataNode<T>.Create();
  node.Data := aData;
  add(node);
  Result := node;
end;

function TDoubleLinkedListN<T>.add(item: TDoubleLinkedListDataNode<T>; aData: T): TDoubleLinkedListDataNode<T>;
var
  newItem: TDoubleLinkedListDataNode<T>;
begin
  newItem := TDoubleLinkedListDataNode<T>.Create();
  newItem.Data := aData;
  add(item, newItem);
  Result := newItem;
end;

end.
