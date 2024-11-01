unit Pool;

interface

uses
  SLinkedList, Generics.Collections, Classes;

{
Pool should be responsible to allocate the memory of the items at the end
Pool should be responsible to free the memory of the items at the end
}

type

  { TPool }

  TPool<T: class> = class(TSLinkedList<T>)
  private
    fBeforePush: TNotifyEvent;
    fPoolUsers: TList<TObject>;
  protected
    procedure doBeforePush(Item: T); virtual;
    procedure doBeforePushMany(start, aEnd: T); virtual;
  public
    constructor Create(); override;
    destructor Destroy(); override;
    function getOne(): T;
    procedure returnToPool(item: T);
    procedure returnManyToPool(first, aEnd: T);
    function createInstance: T; virtual;

    procedure registerPoolUser(User: TObject);
    procedure unRegisterPoolUser(User: TObject);

    property PoolUsers: TList<TObject> read fPoolUsers;
    property OnBeforePush: TNotifyEvent read fBeforePush write fBeforePush;
  end;

implementation

uses
  SysUtils, Rtti;

{ TPool<T> }

constructor TPool<T>.Create;
begin
  inherited;
  OwnsItems := true; // on destory will free all items
  fBeforePush := nil;
end;

destructor TPool<T>.Destroy();
begin
  inherited Destroy();
end;

procedure TPool<T>.doBeforePush(Item: T);
begin
  if not Assigned(fBeforePush) then
    exit;
  fBeforePush(Item);
end;

procedure TPool<T>.doBeforePushMany(start, aEnd: T);
begin
  if not Assigned(fBeforePush) then
    exit;

  fBeforePush(start);
  start := getNext(start);
  while start <> aEnd do begin
    fBeforePush(start);
    start := getNext(start);
  end;
end;

function TPool<T>.createInstance: T;
var
  AValue: TValue;
  ctx: TRttiContext;
  rType: TRttiType;
  AMethCreate: TRttiMethod;
  instanceType: TRttiInstanceType;
begin
  ctx := TRttiContext.Create;
  //  rType := ctx.GetType(TypeInfo(T));
  rType := ctx.GetType(T);
  AMethCreate := rType.GetMethod('Create');

  if Assigned(AMethCreate) and rType.IsInstance then
  begin
    instanceType := rType.AsInstance;

    AValue := AMethCreate.Invoke(instanceType.MetaclassType, []);// create parameters

    Result := T(AValue.AsObject);
  end
  else begin
    Result := nil;
  end;
end;

function TPool<T>.getOne: T;
begin
  if First = nil then begin
    Result := createInstance();
    exit;
  end;

  Result := extractFirst();
end;

procedure TPool<T>.returnToPool(item: T);
begin
  doBeforePush(item);
  add(item);
end;

procedure TPool<T>.returnManyToPool(first, aEnd: T);
begin
  doBeforePushMany(first, aEnd);
  add(first, aEnd);
end;

procedure TPool<T>.registerPoolUser(User: TObject);
begin
  if (fPoolUsers = nil) then begin
    fPoolUsers := TList<TObject>.Create();
  end;

  fPoolUsers.Add(User);
end;

procedure TPool<T>.unRegisterPoolUser(User: TObject);
begin
  if (fPoolUsers = nil) then
    exit;

  fPoolUsers.Remove(User);
  if fPoolUsers.Count = 0 then begin
    FreeAndNil(fPoolUsers);
  end;
end;

end.
