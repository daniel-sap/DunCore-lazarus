unit LinkedList;

interface

uses
  LinkedListNode;

type

  { TLinkedList }

  TLinkedList<T: class> = class
  private
    fFirst: TLinkedListItem<T>;
    fLast: TLinkedListItem<T>;
    function getCount: Integer;
  public
    constructor Create(); virtual;
    destructor Destroy(); override;
    // Adds node at the end of list
    procedure addNode(Node: TLinkedListItem<T>);
    procedure addNodeBefore(item, NewNode: TLinkedListItem<T>);
    procedure addNodeRange(firstNode, lastNode: TLinkedListItem<T>);
    procedure addFirstNode(NewNode: TLinkedListItem<T>);
    function add(data: T): TLinkedListItem<T>;
    function addAfter(item: TLinkedListItem<T>; aData: T): TLinkedListItem<T>;
    function addBefore(item: TLinkedListItem<T>; aData: T): TLinkedListItem<T>;
    function addFirst(aData: T): TLinkedListItem<T>;
    procedure addAtTop(aFirst, aLast: TLinkedListItem<T>);

    function extractFirst(): TLinkedListItem<T>;
    function extractAfter(aNode: TLinkedListItem<T>): TLinkedListItem<T>;
    function extractLast(): TLinkedListItem<T>;
    function extractAll(): TLinkedListItem<T>;
    procedure remove(item: T); overload;
    procedure remove(node: TLinkedListItem<T>); overload;
    procedure remove(fromNode, toNode: TLinkedListItem<T>); overload;
    procedure removeAfter(aNode: TLinkedListItem<T>); overload;
    procedure removeAfter(aNode: TLinkedListItem<T>; ToNode: TLinkedListItem<T>); overload;
    procedure removeBefore(aNode: TLinkedListItem<T>); overload;
    procedure removeBefore(aNode: TLinkedListItem<T>; ToNode: TLinkedListItem<T>); overload;
    procedure moveBefore(beforeNode, fromNode, toNode: TLinkedListItem<T>);
    procedure moveAfter(afterNode, fromNode, toNode: TLinkedListItem<T>); overload;
    procedure moveAfter(afterNode, aNode: TLinkedListItem<T>); overload;
    procedure moveForward(node: TLinkedListItem<T>);
    procedure moveBackward(node: TLinkedListItem<T>);
    procedure moveToTop(node: TLinkedListItem<T>);

    function findNode(item: T): TLinkedListItem<T>;
    function isEmpty(): Boolean;
    procedure freeAll();
    procedure freeAllData();
    procedure freeAllNodes();

    procedure ConnectFirstAndLast();
    function getCountMax(aMax: Integer): Integer;
    function isCountEqual(aCount: Integer): Boolean;
    function getCountNextMaxFromNode(aNode: TLinkedListItem<T>; aMax: Integer): Integer;
    function getCountPrevMaxFromNode(aNode: TLinkedListItem<T>; aMax: Integer): Integer;
  public
    property First: TLinkedListItem<T> read fFirst write fFirst;
    property Last: TLinkedListItem<T> read fLast;
    property Count:Integer read getCount;
  end;

implementation

procedure TLinkedList<T>.ConnectFirstAndLast;
begin
  if First = nil then
    exit;
  if Last = nil then
    exit;

  First.Prev := Last;
  Last.Next := First;
end;

constructor TLinkedList<T>.Create;
begin
  fFirst := nil;
  fLast := nil;
end;

destructor TLinkedList<T>.Destroy;
begin
  freeAll();
  inherited;
end;

function TLinkedList<T>.extractAfter(aNode: TLinkedListItem<T>): TLinkedListItem<T>;
begin
  if (aNode <> nil) then begin
    Result := aNode.Next;
    aNode.Next := Result.Next;
    if (aNode.Next <> nil) then
      aNode.Next.Prev := aNode;
  end
  else begin
    Result := extractAll();
  end;
end;

function TLinkedList<T>.extractAll: TLinkedListItem<T>;
begin
  Result := First;
  if First = nil then
    exit;

  fFirst := nil;
  fLast := nil;
end;

function TLinkedList<T>.extractFirst: TLinkedListItem<T>;
begin
  Result := First;
  if (First = nil) then
    exit;

  if (fFirst = fLast) then begin
    fFirst := nil;
    fLast := nil;
  end
  else begin
    fFirst := First.Next;
    if (fFirst <> nil) then
      First.Prev := Result.Prev;
  end;
  Result.Next := nil;
  Result.Prev := nil;
end;

function TLinkedList<T>.extractLast: TLinkedListItem<T>;
begin
  Result := Last;

  if (Last = nil) then
    exit;

  fLast := Last.Prev;
  if Last = nil then
    fFirst := nil
  else
    fLast.Next := Result.Next;

end;

function TLinkedList<T>.findNode(item: T): TLinkedListItem<T>;
var
  node: TLinkedListItem<T>;
begin
  Result := nil;
  node := First;
  while (node <> nil) do begin
    if node.Data = item then begin
      Result := node;
      Break;
    end;
    node := node.Next;
  end;
end;

procedure TLinkedList<T>.addNode(Node: TLinkedListItem<T>);
begin
  if (fFirst = nil) then begin
    fFirst := Node;
    fLast := Node;
    exit;
  end;

  Node.Prev := fLast;
  Node.Next := nil;
  fLast.Next := Node;
  fLast := Node;
end;

procedure TLinkedList<T>.addNodeBefore(item, NewNode: TLinkedListItem<T>);
begin
  if item = First then begin
    addFirstNode(NewNode);
    exit;
  end;

  item.Prev.Next := NewNode;
  NewNode.Prev := item.Prev;
  NewNode.Next := item;
  item.Prev := NewNode;
end;

procedure TLinkedList<T>.addNodeRange(firstNode, lastNode: TLinkedListItem<T>);
begin
  if First = nil then begin
    firstNode.Prev := nil;
    lastNode.Next := nil;
    fFirst := firstNode;
    fLast := lastNode;
    exit;
  end;

  fLast.Next := firstNode;
  fLast := lastNode;
end;

function TLinkedList<T>.add(data: T): TLinkedListItem<T>;
var
  newNode: TLinkedListItem<T>;
begin
  newNode := TLinkedListItem<T>.Create();
  newNode.Data := data;
  addNode(newNode);
  Result := newNode;
end;

function TLinkedList<T>.addAfter(item: TLinkedListItem<T>; aData: T): TLinkedListItem<T>;
begin
  if item = nil then begin
    Result := add(aData);
    exit;
  end;

  Result := TLinkedListItem<T>.Create();
  Result.Data := aData;
  Result.Prev := item;
  Result.Next := item.Next;
  item.Next := Result;
  if (Result.Next <> nil) then
    Result.Next.Prev := Result;
  if fFirst = nil then
    fFirst := Result;
  if (item = fLast) then
    fLast := Result;
end;

procedure TLinkedList<T>.addAtTop(aFirst, aLast: TLinkedListItem<T>);
begin
  if First = nil then begin
    fFirst := aFirst;
    fLast := aLast;
    exit;
  end;
  aFirst.Prev := First.Prev;
  if (aFirst.Prev <> nil) then
    aFirst.Prev.Next := aFirst;
  aLast.Next := First;
  First.Prev := aLast;
  First := aFirst;
end;

function TLinkedList<T>.addBefore(item: TLinkedListItem<T>; aData: T): TLinkedListItem<T>;
begin
  if item = First then begin
    addFirst(aData);
    Result := First;
    exit;
  end;

  Result := TLinkedListItem<T>.Create();
  Result.Data := aData;
  item.Prev.Next := Result;
  Result.Prev := item.Prev;
  Result.Next := item;
  item.Prev := Result;
end;

function TLinkedList<T>.addFirst(aData: T): TLinkedListItem<T>;
begin
  Result := TLinkedListItem<T>.Create();
  Result.Data := aData;
  if first <> nil then begin
    if First.Prev <> nil then
      First.Prev.Next := Result;
    Result.Prev := First.Prev;
    First.Prev := Result;
  end
  else
    Result.Prev := nil;

  Result.Next := First;
  First := Result;
end;

procedure TLinkedList<T>.addFirstNode(NewNode: TLinkedListItem<T>);
begin
  if first <> nil then begin
    if First.Prev <> nil then
      First.Prev.Next := NewNode;
    NewNode.Prev := First.Prev;
    First.Prev := NewNode;
  end
  else
    NewNode.Prev := nil;

  NewNode.Next := First;
  First := NewNode;
end;

procedure TLinkedList<T>.freeAll;
var
  node, nextNode: TLinkedListItem<T>;
begin
  if (First = nil) then
    exit;

  if (First.Prev <> nil) then
    First.Prev.Next := nil;

  node := First;
  fFirst := nil;
  fLast := nil;
  while (node <> nil) do begin
    nextNode := node.Next;
    node.Free;
    node := nextNode;
  end;
end;

procedure TLinkedList<T>.freeAllData;
var
  node: TLinkedListItem<T>;
begin
  if (First = nil) then
    exit;

  if (First.Prev <> nil) then
    First.Prev.Next := nil;

  node := First;
  while (node <> nil) do begin
    TObject(node.Data).Free;
    node := node.Next;
  end;
end;

// Frees all nodes without freeing the data in the node.
// Somewhere else will be freed, the list is not the owner of the data
procedure TLinkedList<T>.freeAllNodes();
var
  node, nextNode: TLinkedListItem<T>;
begin
  if (First = nil) then
    exit;

  if (First.Prev <> nil) then
    First.Prev.Next := nil;

  node := First;
  while (node <> nil) do begin
    nextNode := node.Next;
    node.Free;
    node := nextNode;
  end;
  First := nil;
end;

function TLinkedList<T>.getCount: Integer;
var
  node: TLinkedListItem<T>;
begin
  Result := 0;
  if First = nil then
    exit;

  node := First;
  if (First.Prev = nil) then
  begin
    while (node <> nil) do
    begin
      Result := Result + 1;
      node := node.Next;
    end;
  end
  else begin
    Result := 1;
    node := node.Next;
    while (node <> First) and (node <> nil) do
    begin
      Result := Result + 1;
      node := node.Next;
    end;
  end;
end;

function TLinkedList<T>.getCountMax(aMax: Integer): Integer;
var
  node: TLinkedListItem<T>;
begin
  Result := 0;
  if First = nil then
    exit;

  node := First;
  if (First.Prev = nil) then
  begin
    while (node <> nil) do
    begin
      Result := Result + 1;
      if Result = aMax then
        exit;
      node := node.Next;
    end;
  end
  else begin
    Result := 1;
    node := node.Next;
    while (node <> First) and (node <> nil) do
    begin
      Result := Result + 1;
      if Result = aMax then
        exit;
      node := node.Next;
    end;
  end;
end;

function TLinkedList<T>.isCountEqual(aCount: Integer): Boolean;
begin
  Result := getCountMax(aCount + 1) = aCount;
end;

function TLinkedList<T>.getCountNextMaxFromNode(aNode: TLinkedListItem<T>; aMax: Integer): Integer;
begin
  Result := 0;
  aNode := aNode.Next;
  while aNode <> nil do begin
    Inc(Result);
    aNode := aNode.Next;
  end;
end;

function TLinkedList<T>.getCountPrevMaxFromNode(aNode: TLinkedListItem<T>; aMax: Integer): Integer;
begin
  Result := 0;
  aNode := aNode.Prev;
  while aNode <> nil do begin
    Inc(Result);
    aNode := aNode.Prev;
  end;
end;

function TLinkedList<T>.isEmpty: Boolean;
begin
  Result := First = nil;
end;

procedure TLinkedList<T>.moveAfter(afterNode, fromNode, toNode: TLinkedListItem<T>);
begin
  remove(fromNode, toNode);

  if (afterNode.Next <> nil) then
    afterNode.Next.Prev := toNode;

  fromNode.Prev := afterNode;
  toNode.Next := afterNode.Next;
  afterNode.Next := fromNode;
end;

procedure TLinkedList<T>.moveAfter(afterNode, aNode: TLinkedListItem<T>);
begin

end;

procedure TLinkedList<T>.moveBackward(node: TLinkedListItem<T>);
var
  prevNode: TLinkedListItem<T>;
begin
  if node.Prev = nil then
    exit;

  prevNode := node.Prev;

  if (node.Next <> nil) then
    node.Next.Prev := prevNode;
  prevNode.Next := node.Next;

  if (prevNode.Prev <> nil) then begin
    prevNode.Prev.Next := node;
  end
  else begin
    First := node;
  end;
  node.Prev := prevNode.Prev;
  node.Next := prevNode;
  prevNode.Prev := node;
end;

procedure TLinkedList<T>.moveBefore(beforeNode, fromNode, toNode: TLinkedListItem<T>);
begin
  remove(fromNode, toNode);

  if (beforeNode.Prev <> nil) then
    beforeNode.Prev.Next := fromNode
  else
    fFirst := fromNode;

  fromNode.Prev := beforeNode.Prev;
  beforeNode.Prev := toNode;
  toNode.Next := beforeNode;
end;

// Moves the node after the next node
procedure TLinkedList<T>.moveForward(node: TLinkedListItem<T>);
begin
  // We can move only if we have next node
  if (node.Next = nil) then
    exit;

  // The moved node will no longer be the first
  if (node = First) then
    fFirst := node.Next;

  node.Next.Prev := node.Prev;
  if (node.Prev <> nil) then
    node.Prev.Next := node.Next;

  node.Prev := node.Next;
  node.Next := node.Prev.Next;
  if (node.Next <> nil) then
    node.Next.Prev := node;

  node.Prev.Next := node;
end;

// Makes element first one
// if the element is in outher list, first remove it from there
procedure TLinkedList<T>.moveToTop(node: TLinkedListItem<T>);
begin
  remove(node);
  node.Next := First;
  if (First <> nil) then
    First.Prev := node;
  First := node;
end;

procedure TLinkedList<T>.remove(fromNode, toNode: TLinkedListItem<T>);
begin
  if (fromNode.Prev <> nil) then
    fromNode.Prev.Next := toNode.Next
  else
    if (fromNode = First) then
      fFirst := toNode.Next;

  if (toNode.Next <> nil) then
    toNode.Next.Prev := fromNode.Prev
  else
    fLast := fromNode;
end;

procedure TLinkedList<T>.removeAfter(aNode: TLinkedListItem<T>);
begin
  aNode.Next := nil;
  fLast := aNode;
end;

procedure TLinkedList<T>.removeAfter(aNode: TLinkedListItem<T>; ToNode: TLinkedListItem<T>);
begin
  aNode.Next := toNode;
  toNode.Prev := aNode;
end;

procedure TLinkedList<T>.removeBefore(aNode: TLinkedListItem<T>; ToNode: TLinkedListItem<T>);
begin
  aNode.Prev := toNode;
  toNode.Next := aNode;
end;

procedure TLinkedList<T>.removeBefore(aNode: TLinkedListItem<T>);
begin
  aNode.Prev := nil;
  First := aNode;
end;

procedure TLinkedList<T>.remove(item: T);
var
  node: TLinkedListItem<T>;
begin
  node := findNode(item);
  if (node <> nil) then
    remove(node);
end;

procedure TLinkedList<T>.remove(node: TLinkedListItem<T>);
begin
  if (node.Prev <> nil) then
    node.Prev.Next := node.Next
  else
    if (node = First) then
      fFirst := node.Next;
  if node = fLast then
    fLast := node.Prev;

  if (node.Next <> nil) then
    node.Next.Prev := node.Prev;
end;

end.
