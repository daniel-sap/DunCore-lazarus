unit SingleLinkedList;

{$mode delphiunicode}

interface

uses
  SingleLinkedNode, Generics.Defaults;

type

  TSingleLinkedList<T: class> = class
  private
    fFirst: TSingleLinkedNode<T>;
    function getCount: Integer;
  public
    constructor Create(); virtual;
    destructor Destroy(); override;
    procedure addNode(node: TSingleLinkedNode<T>);
    function add(data: T): TSingleLinkedNode<T>;
    function addAfter(node: TSingleLinkedNode<T>; aData: T): TSingleLinkedNode<T>;

    function extractFirst(): TSingleLinkedNode<T>;
    function extractAfter(aNode: TSingleLinkedNode<T>): TSingleLinkedNode<T>;
    procedure remove(data: T); overload;
    procedure remove(node: TSingleLinkedNode<T>); overload;
    procedure remove(fromNode, toNode: TSingleLinkedNode<T>); overload;
    procedure removeTo(toNode: TSingleLinkedNode<T>);
    procedure clear;
    procedure switchNext2(node: TSingleLinkedNode<T>);
    procedure moveAfter(afterNode, fromNode, toNode: TSingleLinkedNode<T>);
    procedure moveToNext(node: TSingleLinkedNode<T>);

    function findNode(data: T): TSingleLinkedNode<T>;

    procedure FreeAll();
    property First: TSingleLinkedNode<T> read fFirst write fFirst;
    property Count:Integer read getCount;
  end;

implementation

constructor TSingleLinkedList<T>.Create;
begin
  fFirst := nil;
end;

destructor TSingleLinkedList<T>.Destroy;
begin
  FreeAll;
  inherited;
end;

function TSingleLinkedList<T>.extractAfter(aNode: TSingleLinkedNode<T>): TSingleLinkedNode<T>;
begin
  if (aNode = nil) then
    Result := extractFirst
  else begin
    Result := aNode.Next;
    aNode.Next := Result.Next;
  end;
end;

function TSingleLinkedList<T>.extractFirst: TSingleLinkedNode<T>;
begin
  Result := First;
  if (First = nil) then
    Exit;

  fFirst := First.Next;
  Result.Next := nil;
end;

function TSingleLinkedList<T>.findNode(data: T): TSingleLinkedNode<T>;
var
  node: TSingleLinkedNode<T>;
begin
  Result := nil;
  node := First;
  while (node <> nil) do begin
    if node.Data = data then begin
      Result := node;
      Break;
    end;
    node := node.Next;
  end;
end;

procedure TSingleLinkedList<T>.addNode(node: TSingleLinkedNode<T>);
begin
  if (Node = nil) then
    Exit;

  if (fFirst = nil) then
    fFirst := Node
  else begin
    Node.Next := fFirst;
    fFirst := Node;
  end;
end;

function TSingleLinkedList<T>.add(data: T): TSingleLinkedNode<T>;
begin
  Result := TSingleLinkedNode<T>.Create();
  Result.Data := data;
  add(Result);
end;

function TSingleLinkedList<T>.addAfter(node: TSingleLinkedNode<T>; aData: T): TSingleLinkedNode<T>;
begin
  if node = nil then begin
    Result := add(aData);
    Exit;
  end;
  Result := TSingleLinkedNode<T>.Create();
  Result.Data := aData;
  Result.Next := node.Next;
  node.Next := Result;
  if fFirst = nil then
    fFirst := Result;
end;

procedure TSingleLinkedList<T>.FreeAll;
var
  node, nextNode: TSingleLinkedNode<T>;
begin
  if (First = nil) then
    exit;

  node := First;
  fFirst := nil;
  while (node <> nil) do begin
    nextNode := node.Next;
    node.Free;
    node := nextNode;
  end;
end;

function TSingleLinkedList<T>.getCount: Integer;
var
  node: TSingleLinkedNode<T>;
begin
  Result := 0;
  node := First;
  while (node <> nil) do
  begin
    Result := Result + 1;
    node := node.Next;
  end;
end;

procedure TSingleLinkedList<T>.moveAfter(afterNode, fromNode, toNode: TSingleLinkedNode<T>);
begin
  remove(fromNode, toNode);
  toNode.Next := afterNode.Next;
  afterNode.Next := fromNode;
end;

// This method breaks the consistency of the list. Cause we don't know the
// previous node
procedure TSingleLinkedList<T>.moveToNext(node: TSingleLinkedNode<T>);
var
  nextNode: TSingleLinkedNode<T>;
begin
  nextNode := node.Next;
  node.Next := nextNode.Next;
  nextNode.Next := node;
end;

procedure TSingleLinkedList<T>.switchNext2(node: TSingleLinkedNode<T>);
var
  nextNode: TSingleLinkedNode<T>;
begin
  nextNode := node.Next;
  if (nextNode = nil) then
    exit;

  if (nextNode.Next = nil) then
    exit;

  node.Next := nextNode.Next;
  nextNode.Next := node.Next.Next;
  node.Next.Next := nextNode;
end;

procedure TSingleLinkedList<T>.remove(fromNode, toNode: TSingleLinkedNode<T>);
begin
  fromNode.Next := toNode.Next;
end;

procedure TSingleLinkedList<T>.removeTo(toNode: TSingleLinkedNode<T>);
begin
  fFirst := toNode;
end;

procedure TSingleLinkedList<T>.remove(data: T);
var
  node: TSingleLinkedNode<T>;
begin
  node := findNode(data);
  if (node <> nil) then
    remove(node);
end;

procedure TSingleLinkedList<T>.remove(node: TSingleLinkedNode<T>);
begin
  if (node.Next = nil) then
    Exit;
  node.Next := node.Next.Next;
end;

procedure TSingleLinkedList<T>.clear;
var
  node, nextNode: TSingleLinkedNode<T>;
begin
  if (First = nil) then
    exit;

  node := First;
  fFirst := nil;
  while (node <> nil) do begin
    nextNode := node.Next;
    TObject(node).Free;
    node := nextNode;
  end;
end;

end.
