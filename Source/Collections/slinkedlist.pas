unit SLinkedList;

interface

type

  { TSLinkedList }

  TSLinkedList<T: TObject> = class
  private
    function getSize: Integer;
  public
    OwnsItems: Boolean;
    First: T;

    constructor create(); virtual;
    destructor Destroy(); override;

    procedure add(item: T); virtual;
    procedure addAfter(item: T; prev: T); virtual;

    function extractAfter(aNode: T): T; virtual;
    function extractFirst(): T; virtual;

    function isEmpty(): Boolean;
    procedure clear();
    procedure clearAndFree();

    procedure setNext(item, nextItem: T);
    function getNext(item: T): T;

    property Size: Integer read getSize;
  end;

implementation

uses
  TypInfo;

procedure TSLinkedList<T>.add(item: T);
begin
  if (first = nil) then begin
    first := item;
    exit;
  end;

  setNext(item, first);
  first := item;
end;

procedure TSLinkedList<T>.addAfter(item: T; prev: T);
begin
  if not Assigned(prev) then begin
    add(item);
    exit;
  end;

  setNext(item, getNext(prev));
  setNext(prev, item);
end;

function TSLinkedList<T>.extractAfter(aNode: T): T;
begin
  Result := getNext(aNode);
  setNext(aNode, getNext(Result));
  if Assigned(Result) then
    setNext(Result, nil);
end;

function TSLinkedList<T>.extractFirst(): T;
begin
  Result := First;
  if Assigned(First) then
    first := getNext(first);
end;

function TSLinkedList<T>.getSize: Integer;
var
  item: T;
begin
  Result := 0;
  item := First;
  while (item <> nil) do begin
    Result := Result + 1;
    item := getNext(item);
  end;
end;

constructor TSLinkedList<T>.create();
begin
  OwnsItems := true;
end;

destructor TSLinkedList<T>.Destroy;
begin
  if OwnsItems then
    clearAndFree()
  else
    clear;
  inherited Destroy;
end;

procedure TSLinkedList<T>.setNext(item, nextItem: T);
begin
  SetObjectProp(item, 'Next', nextItem);
end;

function TSLinkedList<T>.getNext(item: T): T;
begin
  Result := T(GetObjectProp(item, 'Next'));
end;

function TSLinkedList<T>.isEmpty: Boolean;
begin
  Result := not Assigned(First);
end;

procedure TSLinkedList<T>.clear;
var
  node, nextNode: T;
begin
  if not Assigned(First) then
    exit;

  node := First;
  first := nil;
  while Assigned(node) do begin
    nextNode := getNext(node);
    node := nextNode;
  end;
end;

procedure TSLinkedList<T>.clearAndFree();
var
  node, nextNode: T;
begin
  if not Assigned(First) then
    exit;

  node := First;
  first := nil;
  while Assigned(node) do begin
    nextNode := getNext(node);
    node.Free();
    node := nextNode;
  end;
end;

end.

