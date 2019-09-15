unit Event;

interface

uses
  EventListener, Generics.Collections;

type

  TEvent = class
  private
    fObj: TObject;
    fName: String;
    fEventListeners: TList<TEventListener>;
  public
    constructor Create(aObj: TObject; aName: string); virtual;
    destructor Destroy(); override;
    procedure addListener(obj: TObject; methodName: String); overload;
    procedure addListener(listener: TEventListener); overload;
    procedure removeListener(obj: TObject);
    procedure notifyListeners(aOldValue: TObject; aNewValue: TObject);
  end;

implementation

uses
  ObserverIntf;

constructor TEvent.Create(aObj: TObject; aName: string);
begin
  fName := aName;
  fObj := aObj;
  fEventListeners := TList<TEventListener>.Create();
end;

destructor TEvent.Destroy;
begin
  fEventListeners.Free;
  inherited;
end;

procedure TEvent.addListener(obj: TObject; methodName: String);
var
  listener: TEventListener;
begin
  listener := TEventListener.Create;
  listener.ListenerMethodName := methodName;
  fEventListeners.add(listener);
end;

procedure TEvent.addListener(listener: TEventListener);
begin
  fEventListeners.add(listener);
end;

procedure TEvent.removeListener(obj: TObject);
var
  listener: TEventListener;
begin
  for listener in fEventListeners do begin
    if (listener.Obj = obj) then begin
      fEventListeners.Remove(listener);
      break;
    end;
  end;
end;

procedure TEvent.notifyListeners(aOldValue: TObject; aNewValue: TObject);
var
  listener: TEventListener;
  vSubjectChange: TSubjectChangeData;
  clonedList: TList<TEventListener>;
begin
  if fEventListeners.Count = 0 then
    exit;

  vSubjectChange := TSubjectChangeData.Create();
  vSubjectChange.Subject := Self;
  vSubjectChange.PropertyName := fName;
  vSubjectChange.OldValue := aOldValue;
  vSubjectChange.NewValue := aNewValue;

  clonedList := TList<TEventListener>.Create;

  for listener in fEventListeners do
    clonedList.Add(listener);

  for listener in clonedList do
    listener.getListenerMethod.Invoke(listener.Obj, [Self, vSubjectChange]);

  vSubjectChange.Free();
  clonedList.Free;
end;

end.
