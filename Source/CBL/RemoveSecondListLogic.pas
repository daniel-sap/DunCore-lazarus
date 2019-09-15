unit RemoveSecondListLogic;

{$mode delphiunicode}

interface

uses
  Logic, ObserverIntf, ObserverObjects, Classes, Generics.Collections;

type

  // Before removing object from first lists it removes it from the second list.
  TRemoveSecondListLogic = class(TLogic, ObserverIntf.IObserver)
  private
    fFirstLists: TList<TObject>;
    fSecondList: TObjectList<TSubjectObject>;
    procedure setSecondList(const Value: TObjectList<TSubjectObject>);
  public
    constructor Create;
    destructor Destroy; override;
    procedure addList(aList: TObjectList<TSubjectObject>);
    procedure unSubscribe();

    procedure Notify(aChange: TSubjectChangeData);

    property SecondList: TObjectList<TSubjectObject> read fSecondList write setSecondList;
  end;

implementation

uses
  SysUtils;

constructor TRemoveSecondListLogic.Create;
begin
  fFirstLists := TList<TObject>.Create;
end;

destructor TRemoveSecondListLogic.Destroy;
begin
  FreeAndNil(fFirstLists);
  inherited;
end;

procedure TRemoveSecondListLogic.addList(aList: TObjectList<TSubjectObject>);
begin
  fFirstLists.Add(aList);
  // TODO check if the list has to subscribe
//  aList.subscribe(Self);
end;

procedure TRemoveSecondListLogic.setSecondList(const Value: TObjectList<TSubjectObject>);
var
  i: Integer;
begin
  if fSecondList <> nil then begin
    for i := 0 to fSecondList.Count - 1 do
      fSecondList[i].unSubscribe(Self);
    // TODO convert - missing methods
//    fSecondList.BeforeListDeleteEvent.unSubscribe(Self);
//    fSecondList.AfterListAppendEvent.unSubscribe(Self);
  end;

  fSecondList := Value;

  if fSecondList <> nil then begin
    // TODO convert - missing methods
//    fSecondList.AfterListAppendEvent.subscribe(Self);
//    fSecondList.BeforeListDeleteEvent.subscribe(Self);
    for i := 0 to fSecondList.Count - 1 do
      fSecondList[i].subscribe(Self);
  end;
end;

procedure TRemoveSecondListLogic.Notify(aChange: TSubjectChangeData);
var
  i: Integer;
begin
  if (aChange.Subject = SecondList) then begin

    // When object is added in the second list,
    // we start to listen for removing it from first list
    // When object is removed from second list then we don't listen for removing
    if (aChange.PropertyName = NC_AFTER_LIST_APPEND) then
      TSubjectObject(aChange.NewValue).subscribe(Self)
    else
    if (aChange.PropertyName = NC_BEFORE_LIST_DELETE) then
      TSubjectObject(aChange.OldValue).unSubscribe(Self)

  end
  else begin

    if (aChange.PropertyName = NC_BEFORE_DELETE) then begin
      // We receive the change from the second list to, but we don't need it
      if (aChange.OldValue <> SecondList) then begin
        // But we can receive the event from other lists different from first lists
        // So the event must be exactly from one of the first lists
        for i := 0 to fFirstLists.Count - 1 do
          if (aChange.OldValue = fFirstLists[i]) then begin
            SecondList.Remove(TSubjectObject(aChange.Subject));
          end;  
      end;  
    end;

  end;
end;

procedure TRemoveSecondListLogic.unSubscribe;
//var
//  i: Integer;
begin
  SecondList := nil;

//  for i := 0 to fFirstLists.Count - 1 do
//    TModelObjectList<TSubjectObject>(fFirstLists[i]).unSubscribe(Self);
end;

end.
