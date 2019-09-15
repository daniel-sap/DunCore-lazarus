unit StateMachine;

interface

uses
  InterfaceObject, Contnrs;

type

  TState = class(TInterfaceObject)
  public
    procedure Activate; virtual; abstract;
    procedure Deactivate; virtual; abstract;
    procedure Restart(); virtual;
  end;

  TStateMachine = class
  private
    fStates: TObjectList;
    fState: TState;
    fStartState: TState;
  protected
    procedure doBeforeActivate(); virtual;
    procedure doAfterDeactivate(); virtual;
    function getState: TState; virtual;
    procedure setState(const Value: TState); virtual;
  public
    constructor Create(); virtual;
    destructor Destroy; override;
    procedure addState(aState: TState);
    procedure ResetState; virtual;

    property State: TState read getState write setState;
    property StartState: TState read fStartState write fStartState;
    property States: TObjectList read fStates;
  end;

implementation

uses
  SysUtils;

{ TStateMachine }

constructor TStateMachine.Create;
begin
  fStates := TObjectList.Create();
  fState := nil;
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
    Exit;

  if fState <> nil then begin
    fState.deactivate;
    doAfterDeactivate();
  end;

  fState := Value;

  if fState <> nil then begin
    doBeforeActivate();
    fState.activate;
  end;
end;

procedure TStateMachine.doAfterDeactivate;
begin

end;

procedure TStateMachine.doBeforeActivate;
begin

end;

function TStateMachine.getState: TState;
begin
  Result := fState;
end;

procedure TStateMachine.addState(aState: TState);
begin
  fStates.Add(aState);
end;

procedure TStateMachine.ResetState;
begin
  State := StartState;
end;

{ TState }

procedure TState.Restart;
begin
  Deactivate;
  Activate;
end;

end.
