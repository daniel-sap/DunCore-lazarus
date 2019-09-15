unit ListAppender;

interface

uses
  Classes, ModelObjectList, ObserverObjects;

const
  // Use same name as the name of the constant!
  // Otherwise can duplicate with other constants
  EVENT_LIST_APPENDED = 'EVENT_LIST_APPENDED';

type

  // Appends list of items in list and notifies subscribers
  TListAppender = class(TSubjectObject)
  public
    isAppending: Boolean;
    List: TModelObjectList<TSubjectObject>;
    constructor Create(); override;
    procedure append(aList: TList);
  end;

implementation

procedure TListAppender.append(aList: TList);
var
  i: integer;
begin
  isAppending := True;
  try
    for i := 0 to aList.Count - 1 do
      if List.IndexOf(aList[i]) < 0 then // Add only those which are not already added
        List.Add(aList[i]);

    notifyAll(EVENT_LIST_APPENDED, nil, nil);
  finally
    isAppending := False;
  end;
end;

constructor TListAppender.Create;
begin
  inherited;
  isAppending := false;
end;

end.
