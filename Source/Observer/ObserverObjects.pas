unit ObserverObjects;

interface

uses
  InterfaceObject,
  Classes,
  Contnrs,
  ObserverIntf;

const
//  NOTIFY_EVENT_ATTACH = 'notifyEventAttach';

  NC_NONE = 'None';
  NC_DEFAULT_CHANGE = 'DefaultChange';
  NC_STATE_CHANGED = 'StateChanged';

type

  TObserverNotifyEvent = procedure (aCode: Integer; aData: Pointer) of object;

  // Този клас предоставя функционалност за работа със списък от обекти,
  // който може да регистрира, уведомява наблюдатели за настъпили промени
  TElementObjEvent = procedure (Sender: TObject; aElement: TObject) of object;

  // Имплементира Subject, който може да бъде наблюдаван от Observer-и
  TSubjectObject = class(TInterfaceObject, ISubject)
  private
    fObservers: TInterfaceList;
    fPropertyName: string;
    fSubject: TObject;
  protected
    function getSubscribedCount: integer;
  public
    constructor Create(); virtual;
    destructor Destroy; override;

    procedure subscribe(const aObserver: IObserver); overload;
    procedure subscribe(const aObserver: IObserver; aIndex: Integer); overload;
    procedure unSubscribe(const aObserver: IObserver);
    procedure unSubscribeAll;
    procedure notifyAll(aPropertyName: string; aOldValue: TObject; aNewValue: TObject); overload;
    procedure notifyAll(aPropertyName: string; aOldValue: Double; aNewValue: Double); overload;
    procedure notifyAll(aChangeData: TSubjectChangeData); overload;

    procedure notify(aOldValue: TObject; aNewValue: TObject);

    property Subject: TObject read fSubject write fSubject;
    property PropertyName: string read fPropertyName write fPropertyName;
    property SubscribedCount: integer read getSubscribedCount;
    property NotifyList: TInterfaceList read fObservers;
  end;

  { TListEvents }

  TListEvents = class
  public
    AfterAddEvent: TSubjectObject;

    BeforeRemoveEvent: TSubjectObject;
    AfterRemoveEvent: TSubjectObject;

    AfterMoveEvent: TSubjectObject;

    AfterEditEvent: TSubjectObject;
    AfterChangeEvent: TSubjectObject;
  public
    constructor create(); virtual;
    destructor Destroy(); override;
    procedure addEventsToSubscriber(subscriber: TEventSubscriber);
  end;

implementation

uses
  SysUtils, uDouble, LinkedListNode;

constructor TSubjectObject.Create();
begin
  inherited Create;
  fObservers := TInterfaceList.Create;
end;

destructor TSubjectObject.Destroy;
begin
  unSubscribeAll;
  FreeAndNil(fObservers);
  inherited Destroy;
end;

function TSubjectObject.getSubscribedCount: integer;
begin
  Result := fObservers.Count;
end;

procedure TSubjectObject.subscribe(const aObserver: IObserver);
var
  i: Integer;
begin
  i := fObservers.IndexOf(aObserver);
  if i < 0 then begin
    fObservers.Add(aObserver);
  end;
end;

procedure TSubjectObject.subscribe(const aObserver: IObserver; aIndex: Integer);
var
  i: Integer;
begin
  i := fObservers.IndexOf(aObserver);
  if i < 0 then begin
    fObservers.Insert(aIndex, aObserver);
  end;
end;

procedure TSubjectObject.unSubscribe(const aObserver: IObserver);
begin
  fObservers.Remove(aObserver);
end;

procedure TSubjectObject.unSubscribeAll;
begin
  while fObservers.Count > 0 do
    unSubscribe(IObserver(fObservers[0]));
end;

procedure TSubjectObject.notify(aOldValue, aNewValue: TObject);
var
  i: integer;
  vSubjectChange: TSubjectChangeData;
  clonedList: TInterfaceList;
begin
  if (fObservers.Count = 0) then
    exit;

  vSubjectChange := TSubjectChangeData.Create();
  vSubjectChange.Subject := Subject;
  vSubjectChange.PropertyName := PropertyName;
  vSubjectChange.OldValue := aOldValue;
  vSubjectChange.NewValue := aNewValue;

  clonedList := TInterfaceList.Create;

  for i := 0 to fObservers.Count - 1 do
    clonedList.Add(fObservers[i]);

  for i := 0 to clonedList.Count - 1 do
    IObserver(clonedList[i]).Notify(vSubjectChange);

  vSubjectChange.Free();
  clonedList.Free;
end;

procedure TSubjectObject.notifyAll(aChangeData: TSubjectChangeData);
var
  i: integer;
  clonedList: TInterfaceList;
begin
  if (fObservers.Count = 0) then
    Exit;
  clonedList := TInterfaceList.Create;
  for i := 0 to fObservers.Count - 1 do
    clonedList.Add(fObservers[i]);
  for i := 0 to clonedList.Count - 1 do
    IObserver(clonedList[i]).Notify(aChangeData);
  clonedList.Free;
end;

procedure TSubjectObject.notifyAll(aPropertyName: string; aOldValue: Double; aNewValue: Double);
var
  oldValue, newValue: TDouble;
begin
  oldValue := TDouble.Create(aOldValue);
  newValue := TDouble.Create(aNewValue);
  notifyAll(aPropertyName, oldValue, newValue);
  oldValue.Free;
  newValue.Free;
end;

procedure TSubjectObject.notifyAll(aPropertyName: string; aOldValue: TObject; aNewValue: TObject);
var
  i: integer;
  vSubjectChange: TSubjectChangeData;
  clonedList: TInterfaceList;
begin
  if (fObservers.Count = 0) then
    Exit;

  vSubjectChange := TSubjectChangeData.Create();
  vSubjectChange.Subject := Self;
  vSubjectChange.PropertyName := aPropertyName;
  vSubjectChange.OldValue := aOldValue;
  vSubjectChange.NewValue := aNewValue;

  clonedList := TInterfaceList.Create;

  for i := 0 to fObservers.Count - 1 do
    clonedList.Add(fObservers[i]);

  for i := 0 to clonedList.Count - 1 do
    IObserver(clonedList[i]).Notify(vSubjectChange);

  vSubjectChange.Free();
  clonedList.Free;
end;

{ TListEvents }

constructor TListEvents.create();
begin
  AfterAddEvent := TSubjectObject.Create();
  AfterAddEvent.Subject := AfterAddEvent;

  BeforeRemoveEvent := TSubjectObject.Create();
  BeforeRemoveEvent.Subject := BeforeRemoveEvent;

  AfterRemoveEvent := TSubjectObject.Create();
  AfterRemoveEvent.Subject := AfterRemoveEvent;

  AfterMoveEvent := TSubjectObject.Create();
  AfterMoveEvent.Subject := AfterMoveEvent;

  AfterEditEvent := TSubjectObject.Create();
  AfterEditEvent.Subject := AfterEditEvent;

  AfterChangeEvent := TSubjectObject.Create();
  AfterChangeEvent.Subject := AfterChangeEvent;

end;

destructor TListEvents.Destroy;
begin
  freeAndNil(AfterAddEvent);
  freeAndNil(BeforeRemoveEvent);
  freeAndNil(AfterRemoveEvent);
  freeAndNil(AfterMoveEvent);
  freeAndNil(AfterEditEvent);
  freeAndNil(AfterChangeEvent);

  inherited Destroy;
end;

procedure TListEvents.addEventsToSubscriber(subscriber: TEventSubscriber);
begin
  subscriber.addEvent(AfterAddEvent);
  subscriber.addEvent(BeforeRemoveEvent);
  subscriber.addEvent(AfterRemoveEvent);
  subscriber.addEvent(AfterMoveEvent);
  subscriber.addEvent(AfterEditEvent);
  subscriber.addEvent(AfterChangeEvent);
end;

end.

