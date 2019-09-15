unit MappingField;

interface

type

  TMappingField = class
  private
    fSourceName: String;
    fSourceType: String;
    fDestinationName: String;
    fLoadLevel: Integer;
    fAutoincrement: Boolean;
    fInsert: Boolean;
    fUpdate: Boolean;
    fSize: Integer;
    fUpdateSQL: String;
    fInsertSQL: String;
    fOrderBySQL: String;
  public
    constructor Create; virtual;
    destructor Destroy; override;
    property SourceName: String read fSourceName write fSourceName;
    property SourceType: String read fSourceType write fSourceType;
    property DestinationName: String read fDestinationName write fDestinationName;
    property LoadLevel: Integer read fLoadLevel write fLoadLevel;
    property Autoincrement: Boolean read fAutoincrement write fAutoincrement;
    property Insert: Boolean read fInsert write fInsert;
    property Update: Boolean read fUpdate write fUpdate;
    property InsertSQL: String read fInsertSQL write fInsertSQL;
    property UpdateSQL: String read fUpdateSQL write fUpdateSQL;
    property Size: Integer read fSize write fSize;
    property OrderBySQL: String read fOrderBySQL write fOrderBySQL;
  end;

implementation

constructor TMappingField.Create;
begin
  fLoadLevel := 1;
  fAutoincrement := False;
  fInsert := True;
  fUpdate := True;
  fSize := 0;
end;

destructor TMappingField.Destroy;
begin

  inherited;
end;

end.
