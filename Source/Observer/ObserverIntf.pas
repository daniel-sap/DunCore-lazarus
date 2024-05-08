unit ObserverIntf;

interface

uses
  InterfaceObject, Classes;

type

  //Интерфейсът е деклариран по-долу
  ISubject = interface;

  TSubjectChangeData = class
  public
    Subject: TObject;
    PropertyName: string;
    OldValue: TObject;
    NewValue: TObject;
  end;

  TObserverNotifyEvent = procedure (aChange: TSubjectChangeData) of object;

{------------------------------------------------------------------------------}
  //Интерфейс - Observer. Заедно с декларирания по-долу ISubject се използват
  //за реализиране на [GoF] Observer Design Pattern. Всеки клас, който го
  //имплементира може да се регистрира и да наблюдава измененията в състоянието
  //на всеки клас, имплементиращ ISubject интерфейса
  IObserver = interface(IInterface)
    //Метод-"събитие", което се (пред)извиква от Subject-а
    procedure notify(aChange: TSubjectChangeData);
  end;

{------------------------------------------------------------------------------}
  //Интерфейс - Subject. Заедно с декларирания по-горе IObserver се използват
  //за реализиране на [GoF] Observer Design Pattern. Всеки клас, който го
  //имплементира трябва да осигурява механизъм за регистриране на обекти,
  //имплементиращи IObserver и да ги уведомява за измененията в състоянието си
  ISubject = interface(IInterface)
    //Осигуряване на механизъм за регистриране на заинтересован Observer
    procedure subscribe(const Notifiable : IObserver);
    //Осигуряване на механизъм за отрегистриране на Observer, който вече не
    //желае да следи изменението на състоянието на обекта
    procedure unSubscribe(const Notifiable : IObserver);
    //Връща броя на регистрираните Observer-и - използва се само за тестове
    //и реално не е необходим
    function getSubscribedCount : integer;
    //Брой на регистрираните Observer-и - readonly property. Броят се променя
    //при изпълнението на subscribe/unsubscribe
    property SubscribedCount : integer read getSubscribedCount;
  end;

  TObserverObject = class(TInterfaceObject, IObserver)
  public
    procedure notify(aChange: TSubjectChangeData); virtual; abstract;
  end;

  // This event listener can subscribe and listen to an event and then call
  // a specific method
  TNotifyEventListener = class(TInterfaceObject, IObserver)
  private
    fOnNotify: TObserverNotifyEvent;
  public
    procedure notify(aChange: TSubjectChangeData); virtual;
    property OnNotify: TObserverNotifyEvent read fOnNotify write fOnNotify;
  end;

  // This doesn't work, cause we want to subscribe to different events in the subject
  // But if we want to subscribe to specific event a few observers, this is what we can use
  TSubjectSubscriber = class
  private
    fObservers: TInterfaceList;
  public
    constructor create(); virtual;
    destructor Destroy(); override;
    procedure addObserver(aObserver: IObserver);
    procedure subscribe(aSubject: ISubject);
    procedure unsubscribe(aSubject: ISubject);
  end;

  TEventSubscriber = class
  private
    fEvents: TInterfaceList;
  public
    Observer: IObserver;
    constructor Create(); virtual;
    destructor Destroy(); override;
    procedure addEvent(aEvent: ISubject);
    procedure subscribe();
    procedure unsubscribe();

  end;

implementation

uses
  SysUtils;

procedure TNotifyEventListener.Notify(aChange: TSubjectChangeData);
begin
  if not Assigned(fOnNotify) then
    Exit;

  fOnNotify(aChange);
end;

{ TSubjectSubscriber }

constructor TSubjectSubscriber.create;
begin
  fObservers := TInterfaceList.Create;
end;

destructor TSubjectSubscriber.Destroy;
begin
  FreeAndNil(fObservers);
  inherited;
end;

procedure TSubjectSubscriber.addObserver(aObserver: IObserver);
begin
  fObservers.Add(aObserver);
end;

procedure TSubjectSubscriber.subscribe(aSubject: ISubject);
var
  i: Integer;
begin
  for i := 0 to fObservers.Count - 1 do begin
    aSubject.subscribe(IObserver(fObservers[i]));
  end;
end;

procedure TSubjectSubscriber.unsubscribe(aSubject: ISubject);
var
  i: Integer;
begin
  for i := 0 to fObservers.Count - 1 do begin
    aSubject.unSubscribe(IObserver(fObservers[i]));
  end;
end;

{ TEventSubscriber }

constructor TEventSubscriber.Create;
begin
  fEvents := TInterfaceList.Create;
end;

destructor TEventSubscriber.Destroy;
begin
  FreeAndNil(fEvents);
  inherited;
end;

procedure TEventSubscriber.addEvent(aEvent: ISubject);
begin
  fEvents.Add(aEvent);
end;

procedure TEventSubscriber.subscribe;
var
  i: Integer;
begin
  for i := 0 to fEvents.Count -1 do begin
    ISubject(fEvents[i]).subscribe(Observer);
  end;
end;

procedure TEventSubscriber.unsubscribe;
var
  i: Integer;
begin
  for i := 0 to fEvents.Count - 1 do begin
    ISubject(fEvents[i]).unSubscribe(Observer);
  end;
end;

end.
