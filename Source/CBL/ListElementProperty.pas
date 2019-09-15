unit ListElementProperty;

{$mode delphiunicode}

interface

uses
  ModelObjectList, ObserverIntf, ObserverObjects, InterfaceObject;

type

  TListElementProperty = class(TInterfaceObject, IObserver)
  private
    fList: TModelObjectList<TSubjectObject>;
    fPropertyName: String;
    fValue: TObject;
    procedure setList(const Value: TModelObjectList<TSubjectObject>);
  public
    procedure Notify(aChange: TSubjectChangeData);
    property List: TModelObjectList<TSubjectObject> read fList write setList;
    property PropertyName: String read fPropertyName write fPropertyName;
    property Value: TObject read fValue write fValue;
  end;

implementation

uses
  TypInfo;

procedure TListElementProperty.setList(const Value: TModelObjectList<TSubjectObject>);
begin
  if fList <> nil then begin
    fList.BeforeListAppendEvent.unSubscribe(Self);
    fList.BeforeListDeleteEvent.unSubscribe(Self);
  end;

  fList := Value;

  if fList <> nil then begin
    fList.BeforeListAppendEvent.subscribe(Self);
    fList.BeforeListDeleteEvent.subscribe(Self);
  end;
end;

procedure TListElementProperty.Notify(aChange: TSubjectChangeData);
begin
  if aChange.PropertyName = NC_BEFORE_LIST_APPEND then begin
    SetObjectProp(aChange.NewValue, PropertyName, Value);
  end
  else
  if aChange.PropertyName = NC_BEFORE_LIST_DELETE then begin
    SetObjectProp(aChange.OldValue, PropertyName, nil);
  end;
end;

end.
