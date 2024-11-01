unit DLinkedList;

interface

uses
  SLinkedList;

type

  { TDLinkedList }

  TDLinkedList<T: TObject> = class(TSLinkedList<T>)
  public
    procedure add(item: T); override;
    procedure append(item: T); override;
    procedure addAfter(item: T; prev: T); override;
    procedure addBefore(item: T; aNewItem: T); virtual;

    procedure extract(item: T);
    function extractOneAfter(aNode: T): T; override;
    function extractAllAfter(aNode: T): T; override;
    function extractFirst(): T; override;

    function getPrev(item: T): T;
    procedure setPrev(item, prevItem: T);
  end;

implementation

uses
  TypInfo;

procedure TDLinkedList<T>.add(item: T);
begin
  if not Assigned(item) then
    exit;

  if not Assigned(First) then begin
    First := item;
    Last := item;
    exit;
  end;

  setNext(item, First);
  setPrev(First, item);
  First := item;
end;

procedure TDLinkedList<T>.append(item: T);
begin
  if (first = nil) then begin
    first := item;
    last := item;
    setNext(item, nil);
    setPrev(item, nil);
    exit;
  end;

  setNext(last, item);
  setPrev(item, last);
  last := item;
end;

procedure TDLinkedList<T>.addAfter(item: T; prev: T);
var
  vNext: T;
begin
  if not Assigned(prev) then begin
    add(item);
    exit;
  end;

  vNext := getNext(prev);

  setNext(item, vNext);
  setPrev(item, prev);
  setNext(prev, item);
  if (vNext <> nil) then
    setPrev(vNext, item);
end;

procedure TDLinkedList<T>.addBefore(item: T; aNewItem: T);
var
  prevItem: T;
begin
  if item = First then begin
    add(aNewItem);
    exit;
  end;

  prevItem := getPrev(item);

  setNext(prevItem, aNewItem);
  setPrev(aNewItem, prevItem);
  setNext(aNewItem, item);
  setPrev(item, aNewItem);
end;

procedure TDLinkedList<T>.extract(item: T);
begin
  if isEmpty() then
    exit;

  if (item = first) then begin
    first := getNext(first);
    if (first <> nil) then
      setPrev(first, nil);
  end
  else begin
    setNext(getPrev(item), getNext(item));
    if (getNext(item) <> nil) then begin
      setPrev(getNext(item), getPrev(item));
    end;
  end;
end;

function TDLinkedList<T>.extractOneAfter(aNode: T): T;
begin
  Result := inherited extractOneAfter(aNode);
end;

function TDLinkedList<T>.extractAllAfter(aNode: T): T;
begin
  Result := inherited extractAllAfter(aNode);
end;

function TDLinkedList<T>.extractFirst: T;
begin
  Result := inherited extractFirst;
end;

function TDLinkedList<T>.getPrev(item: T): T;
begin
  Result := T(GetObjectProp(item, 'Prev'));
end;

procedure TDLinkedList<T>.setPrev(item, prevItem: T);
begin
  SetObjectProp(item, 'Prev', prevItem);
end;

end.

