unit Pool;

interface

uses
  LinkedList, Generics.Collections, LinkedListNode, Classes;

type

  TPool<T: class> = class(TLinkedList<T>)
  private
    nodes: TList<TLinkedListItem<T>>;
    fBeforePush: TNotifyEvent;
    fPoolUsers: TList<TObject>;
    procedure doBeforePush(Item: T);
  protected
  public
    constructor Create(); override;
    destructor Destroy(); override;
    function getOne(): T;
    procedure returnToPool(item: T);
    class function createInstance: T;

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
  nodes := TList<(TLinkedListItem<T>)>.Create();
  fBeforePush := nil;
end;

destructor TPool<T>.Destroy;
begin
  FreeAllData();

  FreeAndNil(nodes);
  inherited;
end;

procedure TPool<T>.doBeforePush(Item: T);
begin
  if not Assigned(fBeforePush) then
    Exit;
  fBeforePush(Item);
end;

class function TPool<T>.createInstance: T;
var
  AValue: TValue;
  ctx: TRttiContext;
  rType: TRttiType;
  AMethCreate: TRttiMethod;
  instanceType: TRttiInstanceType;
begin
  ctx := TRttiContext.Create;
  rType := ctx.GetType(TypeInfo(T));
  AMethCreate := rType.GetMethod('Create');

  if Assigned(AMethCreate) and rType.IsInstance then
  begin
    instanceType := rType.AsInstance;

    AValue := AMethCreate.Invoke(instanceType.MetaclassType, []);// create parameters

    Result := T(AValue.AsObject);
  end;
end;

function TPool<T>.getOne: T;
var
  node: TLinkedListItem<T>;
begin
  if First = nil then begin
    Result := createInstance();
    exit;
  end;

  node := extractLast();
  Result := node.Data;

  nodes.Add(node);
end;

procedure TPool<T>.returnToPool(item: T);
var
  node: TLinkedListItem<T>;
begin
  doBeforePush(item);
  if (nodes.Count = 0) then begin
    node := TLinkedListItem<T>.Create();
  end
  else begin
    node := nodes.First;
    nodes.Extract(nodes.First);
  end;

  node.Data := item;
  addNode(node);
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
    Exit;

  fPoolUsers.Remove(User);
  if fPoolUsers.Count = 0 then begin
    FreeAndNil(fPoolUsers);
  end;
end;

end.
