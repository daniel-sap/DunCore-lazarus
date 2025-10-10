unit DSType;

interface

uses
  Generics.Collections, ObserverIntf, ObserverObjects;

type
  IChangeListener = interface
    procedure changed();
  end;

  TDunType = class(TSubjectObject, ISubject)
  private
    fChangeListeners: TList<IChangeListener>;
  public
    ChangeData: TSubjectChangeData;
    constructor Create(); override;
    destructor Destroy(); override;
    function asVariant: Variant; virtual;
    function clone: TDunType; virtual;
    procedure addChangeListener(aListener: IChangeListener);
    procedure NotifyAllChangeListeners;
  end;

implementation

uses
  SysUtils, Variants;

constructor TDunType.Create;
begin
  inherited;
  fChangeListeners := TList<IChangeListener>.Create();
end;

destructor TDunType.Destroy;
begin
  FreeAndNil(fChangeListeners);
  inherited;
end;

procedure TDunType.NotifyAllChangeListeners;
var
  changeListener: IChangeListener;
begin
  for changeListener in fChangeListeners do begin
    changeListener.changed;
  end;
end;

procedure TDunType.addChangeListener(aListener: IChangeListener);
begin
  fChangeListeners.Add(aListener);
end;

function TDunType.asVariant: Variant;
begin
  Result := Null;
end;

function TDunType.clone: TDunType;
begin
  Result := nil;
end;

end.
