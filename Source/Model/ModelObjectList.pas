unit ModelObjectList;

{$mode delphiunicode}

interface

uses
  ObserverObjects, Contnrs;

const
  // Notify events
  NC_AFTER_LIST_APPEND = 'AfterListAppend';
  NC_BEFORE_LIST_APPEND = 'BeforeListAppend';
  NC_BEFORE_LIST_DELETE = 'BeforeListDelete';
  NC_AFTER_LIST_DELETE = 'AfterListDelete';
  NC_LIST_MOVE = 'ListMove';
  NC_BEFORE_DELETE = 'BeforeDelete';

type
  // Съдържа информация за направено преместване
  TMoveData = class
    OldIdx: integer;
    NewIdx: integer;
    MoveObj: TObject;
  end;

  // Родителски клас на всички списъци в модела
  TModelObjectList<T: TSubjectObject> = class(TObject)
//  TModelObjectList<T: TSubjectObject> = class(TObject)
  private
    fBeforeListDeleteEvent: TSubjectObject;
    fAfterListDeleteEvent: TSubjectObject;
    fAfterListAppendEvent: TSubjectObject;
    fBeforeListAppendEvent: TSubjectObject;
    fAfterListMoveEvent: TSubjectObject;
  protected
    fItems: TObjectList;
    function getCount: integer;
    function getItem(Index: integer): T; virtual;
  public
    constructor Create(aOwnsObjects: Boolean = True); reintroduce; virtual;
    destructor Destroy; override;
    procedure add(aItem: T); virtual;
    procedure insert(aItem: T; aIndex: Integer); virtual;

    procedure remove(aItem: T); virtual;
    procedure delete(aIndex: Integer); virtual;
    procedure clear; virtual;
    procedure move(aCurrent, aNew : Integer); virtual;
    function indexOf(aItem: T): Integer; virtual;

    property ItemList: TObjectList read fItems;
    property Count: integer read getCount;
    property Items[Index: integer]: T read getItem; default;

    property BeforeListAppendEvent: TSubjectObject read fBeforeListAppendEvent write fBeforeListAppendEvent;
    property AfterListAppendEvent: TSubjectObject read fAfterListAppendEvent write fAfterListAppendEvent;
    property BeforeListDeleteEvent: TSubjectObject read fBeforeListDeleteEvent write fBeforeListDeleteEvent;
    property AfterListDeleteEvent: TSubjectObject read fAfterListDeleteEvent write fAfterListDeleteEvent;
    property AfterListMoveEvent: TSubjectObject read fAfterListMoveEvent write fAfterListMoveEvent;
  end;

implementation

uses
  SysUtils;

constructor TModelObjectList<T>.Create(aOwnsObjects: Boolean);
begin
  inherited Create;
  fItems := TObjectList.Create(aOwnsObjects);

  fBeforeListAppendEvent := TSubjectObject.Create;
  fBeforeListAppendEvent.Subject := Self;
  fBeforeListAppendEvent.PropertyName := NC_BEFORE_LIST_APPEND;

  fAfterListAppendEvent := TSubjectObject.Create;
  fAfterListAppendEvent.Subject := Self;
  fAfterListAppendEvent.PropertyName := NC_AFTER_LIST_APPEND;

  fBeforeListDeleteEvent := TSubjectObject.Create;
  fBeforeListDeleteEvent.Subject := Self;
  fBeforeListDeleteEvent.PropertyName := NC_BEFORE_LIST_DELETE;

  fAfterListDeleteEvent := TSubjectObject.Create;
  fAfterListDeleteEvent.Subject := Self;
  fAfterListDeleteEvent.PropertyName := NC_AFTER_LIST_DELETE;

  fAfterListMoveEvent := TSubjectObject.Create;
  fAfterListMoveEvent.Subject := Self;
  fAfterListMoveEvent.PropertyName := NC_LIST_MOVE;
end;

destructor TModelObjectList<T>.Destroy;
begin
  FreeAndNil(fItems);
  FreeAndNil(fBeforeListAppendEvent);
  FreeAndNil(fAfterListAppendEvent);
  FreeAndNil(fBeforeListDeleteEvent);
  FreeAndNil(fAfterListDeleteEvent);
  inherited Destroy;
end;

function TModelObjectList<T>.getCount: integer;
begin
  Result := fItems.Count;
end;

procedure TModelObjectList<T>.Add(aItem: T);
begin
  Insert(aItem, -1);
end;

procedure TModelObjectList<T>.Insert(aItem: T; aIndex: Integer);
begin
  // Lists do not allow duplicate items
  if fItems.IndexOf(aItem) >= 0 then
    raise Exception.Create('TModelObjectList.Insert: item already in list!');

  fBeforeListAppendEvent.notify(nil, aItem);
  if (aIndex = -1) then
    fItems.Add(aItem)
  else
    fItems.Insert(aIndex, aItem);
  fAfterListAppendEvent.notify(nil, aItem);
end;

procedure TModelObjectList<T>.Remove(aItem: T);
begin
  aItem.notifyAll(NC_BEFORE_DELETE, Self, nil);
  fBeforeListDeleteEvent.notify(aItem, nil);
  fItems.Extract(aItem);
  fAfterListDeleteEvent.notify(aItem, nil);
end;

procedure TModelObjectList<T>.Delete(aIndex: Integer);
begin
  if aIndex < 0 then
    Exit;
  remove(Items[aIndex]);
end;

procedure TModelObjectList<T>.Clear;
begin
  while Count > 0 do
    remove(Items[0]);
end;

procedure TModelObjectList<T>.Move(aCurrent, aNew: Integer);
var
  vMoveData: TMoveData;
begin
  fItems.Move(aCurrent, aNew);
  vMoveData := TMoveData.Create;
  vMoveData.OldIdx := aCurrent;
  vMoveData.NewIdx := aNew;
  vMoveData.MoveObj := Items[aCurrent];
  fAfterListMoveEvent.notify(nil, vMoveData);
  vMoveData.Free;
end;

function TModelObjectList<T>.getItem(Index: Integer): T;
begin
  Result := T(fItems[Index]);
end;

function TModelObjectList<T>.IndexOf(aItem: T): Integer;
begin
  Result := fItems.IndexOf(aItem);
end;

end.
