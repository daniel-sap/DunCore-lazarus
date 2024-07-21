unit StateMachine;

interface

uses
  InterfaceObject, Contnrs, Classes;

type

  TState = class(TInterfaceObject)
  public
    procedure activate(); virtual; abstract;
    procedure deactivate(); virtual; abstract;
    procedure restart(); virtual;
  end;

  TStateMachine = class
  private
    fStates: TObjectList;
    fState: TState;
    fStartState: TState;
    fAfterStateChange: TNotifyEvent;
    fKeepState: Boolean;
  protected
    procedure doBeforeActivate(); virtual;
    procedure doAfterDeactivate(); virtual;
    function getState: TState; virtual;
    procedure setState(const Value: TState); virtual;
    procedure doAfterStateChange(); virtual;
  public
    constructor Create(); virtual;
    destructor Destroy; override;
    procedure addState(aState: TState);
    procedure resetState(); virtual;

    property State: TState read getState write setState;
    property StartState: TState read fStartState write fStartState;
    property States: TObjectList read fStates;

    property AfterStateChange: TNotifyEvent read fAfterStateChange write fAfterStateChange;
    property KeepState: Boolean read fKeepState write fKeepState;
  end;

implementation

uses
  SysUtils;

{ TStateMachine }

constructor TStateMachine.Create;
begin
  fStates := TObjectList.Create();
  fState := nil;
  fKeepState := false;
end;

destructor TStateMachine.Destroy;
begin
  fState := nil;
  FreeAndNil(fStates);
  inherited;
end;

procedure TStateMachine.setState(const Value: TState);
begin
  if (Value = fState) then
    exit;

  if fState <> nil then begin
    fState.deactivate;
    doAfterDeactivate();
  end;

  fState := Value;

  if fState <> nil then begin
    doBeforeActivate();
    fState.activate;
  end;
  doAfterStateChange();
end;

procedure TStateMachine.doAfterDeactivate;
begin

end;

procedure TStateMachine.doBeforeActivate;
begin

end;

procedure TStateMachine.doAfterStateChange;
begin
  if not Assigned(fAfterStateChange) then
    Exit;

  fAfterStateChange(Self);
end;

function TStateMachine.getState: TState;
begin
  Result := fState;
end;

procedure TStateMachine.addState(aState: TState);
begin
  fStates.Add(aState);
end;

procedure TStateMachine.resetState;
begin
  State := StartState;
end;

{ TState }

procedure TState.Restart;
begin
  deactivate();
  activate();
end;

end.
