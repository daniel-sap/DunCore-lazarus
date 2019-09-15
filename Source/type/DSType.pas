unit DSType;

{$mode delphiunicode}

interface

uses
  Collections, ObserverIntf, ObserverObjects;

type
  IChangeListener = interface
    procedure changed();
  end;

  TDSType = class(TSubjectObject, ISubject)
  private
    fChangeListeners: TList<IChangeListener>;
  public
    ChangeData: TSubjectChangeData;
    constructor Create(); override;
    destructor Destroy(); override;
    function asVariant: Variant; virtual;
    function clone: TDSType; virtual;
    procedure addChangeListener(aListener: IChangeListener);
    procedure NotifyAllChangeListeners;
  end;

implementation

uses
  SysUtils, Variants;

constructor TDSType.Create;
begin
  inherited;
  fChangeListeners := TList<IChangeListener>.Create();
end;

destructor TDSType.Destroy;
begin
  FreeAndNil(fChangeListeners);
  inherited;
end;

procedure TDSType.NotifyAllChangeListeners;
var
  changeListener: IChangeListener;
begin
  for changeListener in fChangeListeners do begin
    changeListener.changed;
  end;
end;

procedure TDSType.addChangeListener(aListener: IChangeListener);
begin
  fChangeListeners.Add(aListener);
end;

function TDSType.asVariant: Variant;
begin
  Result := Null;
end;

function TDSType.clone: TDSType;
begin
  Result := nil;
end;

end.
