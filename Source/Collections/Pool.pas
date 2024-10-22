unit Pool;

interface

uses
  SLinkedList, Generics.Collections, Classes;

type

  TPool<T: class> = class(TSLinkedList<T>)
  private
    fBeforePush: TNotifyEvent;
    fPoolUsers: TList<TObject>;
  protected
    procedure doBeforePush(Item: T); virtual;
  public
    constructor Create(); override;
    function getOne(): T;
    procedure returnToPool(item: T);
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
  OwnsItems := true;
  fBeforePush := nil;
end;

procedure TPool<T>.doBeforePush(Item: T);
begin
  if not Assigned(fBeforePush) then
    exit;
  fBeforePush(Item);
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
