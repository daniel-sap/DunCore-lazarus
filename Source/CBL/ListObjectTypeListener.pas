unit ListObjectTypeListener;

interface

uses
  ObserverObjects, ObserverIntf;

type

  // Listens for adding and removing elements from list.
  // Only for curtain type of elements is listening.
  // And redirects the event to the listener of this class
  TListObjectTypeListener = class(TSubjectObject, IObserver)
  public
    ObjectTypeName: string;
    procedure Notify(aChange: TSubjectChangeData);
  end;

implementation

uses
  ModelObjectList;

procedure TListObjectTypeListener.Notify(aChange: TSubjectChangeData);
begin
  if (aChange.PropertyName = NC_AFTER_LIST_APPEND) then begin
    if (aChange.NewValue.ClassName = ObjectTypeName) then
      notifyAll(aChange.PropertyName, aChange.OldValue, aChange.NewValue);

  end
  else
  if (aChange.PropertyName = NC_BEFORE_LIST_DELETE) then begin
    if (aChange.OldValue.ClassName = ObjectTypeName) then
      notifyAll(aChange.PropertyName, aChange.OldValue, aChange.NewValue);
  end;
end;

end.
