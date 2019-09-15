unit Mapping;

interface

uses
  Generics.Collections, MappingField;

type

  TMapping = class
  private
    fSourceName: String;
    fDestinationName: String;
    fIdName: String;
    fFields: TObjectList<TMappingField>;
  public
    constructor Create(); virtual;
    destructor Destroy(); override;
    property Fields: TObjectList<TMappingField> read fFields;
    property SourceName: String read fSourceName write fSourceName;
    property DestinationName: String read fDestinationName write fDestinationName;
    property IdName: String read fIdName write fIdName;
  end;

implementation

uses
  SysUtils;

constructor TMapping.Create;
begin
  fFields := TObjectList<TMappingField>.Create();
end;

destructor TMapping.Destroy;
begin
  FreeAndNil(fFields);
  inherited;
end;

end.
