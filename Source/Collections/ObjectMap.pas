unit ObjectMap;

{$mode delphiunicode}

interface

uses
  Contnrs;

type

  TObjectMapPair = class
  public
    Key: TObject;
    Value: TObject;
  end;

  TObjectMap = class
  private
    fMaps: TObjectList;
  public
    constructor Create(); virtual;
    destructor Destroy(); override;
    procedure addMap(aKey, aValue: TObject);
    function get(aKey: TObject): TObject;
    function count: Integer;
    procedure remove(aKey: TObject);
    function findPair(aKey: TObject): TObjectMapPair;
    function getPair(Index: Integer): TObjectMapPair;
    procedure Clear();
  end;

implementation

constructor TObjectMap.Create;
begin
  fMaps := TObjectList.Create;
end;

destructor TObjectMap.Destroy;
begin
  fMaps.Free;
  inherited;
end;

procedure TObjectMap.addMap(aKey, aValue: TObject);
var
  pair: TObjectMapPair;
begin
  pair := TObjectMapPair.Create;
  pair.Key := aKey;
  pair.Value := aValue;
  fMaps.Add(pair);
end;

procedure TObjectMap.Clear;
begin
  fMaps.Clear;
end;

function TObjectMap.count: Integer;
begin
  Result := fMaps.Count;
end;

function TObjectMap.get(aKey: TObject): TObject;
var
  pair: TObjectMapPair;
begin
  pair := findPair(aKey);
  if (pair <> nil) then
    Result := pair.Value
  else
    Result := nil;
end;

function TObjectMap.findPair(aKey: TObject): TObjectMapPair;
var
  i: Integer;
begin
  for i := 0 to fMaps.Count - 1 do begin
    if TObjectMapPair(fMaps[i]).Key = aKey then begin
      Result := TObjectMapPair(fMaps[i]);
      exit;
    end;
  end;
  Result := nil
end;

procedure TObjectMap.remove(aKey: TObject);
var
  pair: TObjectMapPair;
begin
  pair := findPair(aKey);
  if (pair <> nil) then
    fMaps.Remove(pair);
end;

function TObjectMap.getPair(Index: Integer): TObjectMapPair;
begin
  Result := TObjectMapPair(fMaps[Index]);
end;

end.
