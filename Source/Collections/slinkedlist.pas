unit SLinkedList;

interface

uses
  TypInfo;
//  Rtti;

type

  { TSLinkedList }

  TSLinkedList<T: TObject> = class
  private
    fNextPropInfo: PPropInfo;
//    fNextPropInfo: TRttiProperty;
    function getSize: Integer;
  public
    OwnsItems: Boolean;
    First: T;
    Last: T;

    constructor create(); virtual;
    destructor Destroy(); override;

    procedure add(item: T); virtual; overload;
    procedure add(start, aEnd: T); virtual; overload;
    procedure append(item: T); virtual;
    procedure addAfter(item: T; prev: T); virtual;

    function extractFirst(): T; virtual;
    function extractOneAfter(aNode: T): T; virtual;
    function extractAllAfter(aNode: T): T; virtual;
    procedure extractAll(); virtual;

    function isEmpty(): Boolean;
    function isOne(): Boolean;
    procedure clear();
    procedure clearAndFree();
    function count(): Integer;

    procedure setNext(item, nextItem: T);
    function getNext(item: T): T;

    property Size: Integer read getSize;
  end;

implementation

constructor TSLinkedList<T>.create();
//var
//  ctx: TRttiContext;
//  tp: TRttiType;
begin
  OwnsItems := true;
  fNextPropInfo := GetPropInfo(T, 'Next');

  //ctx := TRttiContext.Create;
  //tp := ctx.GetType(T);
  //fNextPropInfo := tp.GetProperty('Next');
  //ctx.Free;
end;

destructor TSLinkedList<T>.Destroy;
begin
  if OwnsItems then
    clearAndFree()
  else
    clear;
  inherited Destroy;
end;

// Adds only one item.
// Always sets the next value. Nil for first added, or first if there are items.
procedure TSLinkedList<T>.add(item: T);
begin
  if (first = nil) then begin
    first := item;
    last := item;
    setNext(item, nil);
    exit;
  end;

  setNext(item, first);
  first := item;
end;

procedure TSLinkedList<T>.add(start, aEnd: T);
begin
  if (start = nil) then
    exit;

  if (first = nil) then begin
    first := start;
    last := aEnd;
    setNext(aEnd, nil);
    exit;
  end;

  setNext(aEnd, first);
  first := start;
end;

procedure TSLinkedList<T>.append(item: T);
begin
  if (first = nil) then begin
    first := item;
    last := item;
    setNext(item, nil);
    exit;
  end;

  setNext(last, item);
  setNext(item, nil);
  last := item;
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

// Extracts one item after the given item
//
// cannot extract first by giving nil
// can be second, third ... but not last
// can be last - but for now we don't expect last.
// no check if item is really in the list
// checks if the aNode is the Last and there is no element after it to remove
function TSLinkedList<T>.extractOneAfter(aNode: T): T;
var
  nextItem: T;
begin
  Result := getNext(aNode);
  if Assigned(Result) then begin
    nextItem := getNext(Result);
    setNext(aNode, nextItem);
    if nextItem = nil then
      last := aNode;
    setNext(Result, nil); // just to be save. Not to get next and do something.
  end;
end;

function TSLinkedList<T>.extractAllAfter(aNode: T): T;
begin
  Result := getNext(aNode);
  if Assigned(Result) then begin
    setNext(aNode, getNext(Result));
    last := aNode;
  end;
end;

function TSLinkedList<T>.extractFirst(): T;
begin
  Result := First;
  if Assigned(First) then begin
    first := getNext(first);
    if (first = nil) then
      last := nil;
    setNext(Result, nil);
  end;
end;

procedure TSLinkedList<T>.extractAll();
begin
  First := nil;
  Last := nil;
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

procedure TSLinkedList<T>.setNext(item, nextItem: T);
begin
  SetObjectProp(item, fNextPropInfo, nextItem);
//  fNextPropInfo.setValue(@item, TValue.From<T>(nextItem));
end;

function TSLinkedList<T>.getNext(item: T): T;
begin
//  Result := T(fNextPropInfo.GetValue(@item).AsObject);
  Result := T(GetObjectProp(item, fNextPropInfo));
end;

function TSLinkedList<T>.isEmpty: Boolean;
begin
  Result := not Assigned(First);
end;

function TSLinkedList<T>.isOne(): Boolean;
begin
  Result := Assigned(First) and (getNext(First) = nil);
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

function TSLinkedList<T>.count(): Integer;
var
  element: T;
begin
  Result := 0;
  element := First;
  while element <> nil do begin
    inc(Result);
    element := getNext(element);
  end;
end;

end.

