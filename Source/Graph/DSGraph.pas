unit DSGraph;

interface

uses
  Classes, Generics.Collections;

type

  TGraphEdge = class;

  TGraphPoint = class
  private
    fObj: TObject;
    fEdges: TList<TGraphEdge>;
    fMarked: Boolean;
  protected

  public
    X, Y: Double;
    name: String;
    constructor Create(); virtual;
    destructor Destroy; override;
    property Edges: TList<TGraphEdge> read fEdges;
    property Obj: TObject read fObj write fObj;
    property Marked: Boolean read fMarked write fMarked default False;
  end;

  TGraphEdge = class
  private
    fStartPoint: TGraphPoint;
    fEndPoint: TGraphPoint;
    fObj: TObject;
    fMarked: Boolean;
    fCycles: TList<TObject>;
  public
    constructor Create(); virtual;
    destructor Destroy; override;
    function Clone: TGraphEdge;
    function OtherPoint(aPoint: TGraphPoint): TGraphPoint;

    property StartPoint: TGraphPoint read fStartPoint write fStartPoint;
    property EndPoint: TGraphPoint read fEndPoint write fEndPoint;
    property Obj: TObject read fObj write fObj;
    property Marked: Boolean read fMarked write fMarked default False;
    property Cycles: TList<TObject> read fCycles;
  end;

  // Represents a graph with points and edges
  TGraph = class
  private
    fPoints: TList<TGraphPoint>;
    fEdges: TList<TGraphEdge>;
    function createGraphPoint(): TGraphPoint;
    function createGraphEdge(): TGraphEdge;
  public
    constructor Create; virtual;
    destructor Destroy; override;
    procedure Clear;
    function findPointByObj(aObject: TObject): TGraphPoint;
    function findEdgeByPoints(var aSPt, aEPt: TGraphPoint): TGraphEdge;
    function addPointForObject(aObject: TObject): TGraphPoint;
    function addEdge(aStartPoint, aEndPoint: TGraphPoint): TGraphEdge;
    function getEdge(var aStartPoint, aEndPoint: TGraphPoint): TGraphEdge;
    procedure removeEdge(edge: TGraphEdge);
    procedure removePointEdge(edge: TGraphEdge; point: TGraphPoint);
    procedure removePointNoEdge(point: TGraphPoint);

    property Points: TList<TGraphPoint> read fPoints;
    property Edges: TList<TGraphEdge> read fEdges;
  end;

var
  EdgePool: TStack<TGraphEdge>;
  PointPool: TStack<TGraphPoint>;

implementation

uses
  SysUtils;

constructor TGraph.Create;
begin
  inherited Create;
  fPoints := TList<TGraphPoint>.Create();
  fEdges := TList<TGraphEdge>.Create();
end;

function TGraph.createGraphEdge: TGraphEdge;
begin
  if EdgePool.Count > 0 then begin
    Result := EdgePool.Pop();
    TList(Result.Obj).Clear;
    Result.fCycles.Clear;
    Result.fMarked := False;
  end
  else begin
    Result := TGraphEdge.Create();
    Result.Obj := TList.Create;
  end;
end;

function TGraph.createGraphPoint: TGraphPoint;
begin
  if (PointPool.Count > 0) then begin
    Result := PointPool.Pop();
    Result.Edges.Clear;
    Result.Marked := False;
  end
  else begin
    Result := TGraphPoint.Create();
  end;

end;

destructor TGraph.Destroy;
var
  i: Integer;
begin
  for i := 0 to fEdges.Count - 1 do begin
    EdgePool.Push(fEdges[i]);
  end;
  FreeAndNil(fEdges);
  for i := 0 to fPoints.Count - 1 do begin
    PointPool.Push(fPoints[i]);
  end;
  FreeAndNil(fPoints);
  inherited Destroy;
end;

procedure TGraph.Clear;
var
  i: Integer;
begin
  for i := 0 to fEdges.Count - 1 do begin
    EdgePool.Push(fEdges[i]);
  end;
  Edges.Clear;

  for i := 0 to fPoints.Count - 1 do begin
    PointPool.Push(fPoints[i]);
  end;
  Points.Clear;
end;

function TGraph.findPointByObj(aObject: TObject): TGraphPoint;
var
  i: Integer;
begin
  Result := nil;
  for i := 0 to Points.Count -1 do begin
    if Points[i].Obj = aObject then
    begin
      Result := Points[i];
      Break;
    end;
  end;
end;

function TGraph.findEdgeByPoints(var aSPt, aEPt: TGraphPoint): TGraphEdge;
var
  i: Integer;
begin
  Result := nil;
  for i := 0 to Edges.Count -1 do begin
    if ((Edges[i].StartPoint = aSPt) and (Edges[i].EndPoint = aEPt)) or
       ((Edges[i].StartPoint = aEPt) and (Edges[i].EndPoint = aSPt)) then
    begin
      Result := Edges[i];
      Break;
    end;
  end;
end;

function TGraph.addPointForObject(aObject: TObject): TGraphPoint;
begin
  Result := findPointByObj(aObject);
  if (Result = nil) then
  begin
    Result := createGraphPoint();
    Result.Obj := aObject;
    Points.Add(Result);
  end;
end;

function TGraph.addEdge(aStartPoint, aEndPoint: TGraphPoint): TGraphEdge;
begin
  Result := createGraphEdge();
  Result.StartPoint := aStartPoint;
  Result.EndPoint := aEndPoint;
  aStartPoint.Edges.Add(Result);
  aEndPoint.Edges.Add(Result);
  Edges.Add(Result);
end;

function TGraph.getEdge(var aStartPoint, aEndPoint: TGraphPoint): TGraphEdge;
begin
  Result := findEdgeByPoints(aStartPoint, aEndPoint);
  if (Result = nil) then
    Result := addEdge(aStartPoint, aEndPoint);
end;

procedure TGraph.removeEdge(edge: TGraphEdge);
begin
  edge.StartPoint.Edges.Remove(edge);
  edge.EndPoint.Edges.Remove(edge);
  Edges.Remove(edge);
  EdgePool.Push(edge);
end;

procedure TGraph.removePointEdge(edge: TGraphEdge; point: TGraphPoint);
begin
  removeEdge(edge);
  Points.Remove(point);
  PointPool.Push(point);
end;

procedure TGraph.removePointNoEdge(point: TGraphPoint);
begin
  Points.Remove(point);
  PointPool.Push(point);
end;

constructor TGraphPoint.Create();
begin
  inherited Create;
  fEdges := TList<TGraphEdge>.Create;
  fObj := nil;
end;

destructor TGraphPoint.Destroy;
begin
  FreeAndNil(fEdges);
  inherited Destroy;
end;

constructor TGraphEdge.Create();
begin
  inherited Create;
  fStartPoint := nil;
  fEndPoint := nil;
  fObj := nil;
  fMarked := False;
  fCycles := TList<TObject>.Create;
end;

destructor TGraphEdge.Destroy;
begin
  FreeAndNil(fObj);
  FreeAndNil(fCycles);
  inherited Destroy;
end;

function TGraphEdge.OtherPoint(aPoint: TGraphPoint): TGraphPoint;
begin
  if aPoint = StartPoint then
    Result := EndPoint
  else
  if aPoint = EndPoint then
    Result := StartPoint
  else
    Result := nil;
end;

function TGraphEdge.Clone: TGraphEdge;
begin
  if (EdgePool.Count > 0) then begin
    Result := EdgePool.Pop;
    TList(Result.Obj).Clear;
  end
  else begin
    Result := TGraphEdge.Create();
    Result.Obj := TList.Create;
  end;
  Result.StartPoint := StartPoint;
  Result.EndPoint := EndPoint;
  Result.Marked := Marked;
end;

initialization
  EdgePool := TStack<TGraphEdge>.Create();
  PointPool := TStack<TGraphPoint>.Create();

finalization
  FreeAndNil(EdgePool);
  FreeAndNil(PointPool);

end.
