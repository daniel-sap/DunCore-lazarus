unit DuplicatePropertyObject;

interface

uses
  PropertyObject;

type

  TDuplicatePropertyObject = class
  public
    class procedure execute(aSource, aDestination, aTemplate: TPropertyObject);
  end;

implementation

uses
  DSType;

class procedure TDuplicatePropertyObject.execute(aSource, aDestination, aTemplate: TPropertyObject);
var
  key: String;
  value: TObject;
  dsObject: TDunType;
begin
  for key in aSource.Properties.Keys do
  begin
    value := aSource.Properties.Items[key];
    if not (value is TDunType) then
      Continue;
    dsObject := TDunType(value).Clone;
    aDestination.setValue(key, dsObject);
  end;


end;

end.
