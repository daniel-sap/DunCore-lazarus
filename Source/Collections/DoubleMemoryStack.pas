unit DoubleMemoryStack;

{$mode delphiunicode}

interface

type

  TDoubleMemoryStack = class
  private
    fBuffer: Pointer;
    fBufferSize: Integer;
    fStartPosition: Integer;
    fEndPosition: Integer;
    procedure setEndPosition(const Value: Integer);
    procedure setStartPosition(const Value: Integer);
    procedure IncrementBuffer(aNewSize: Integer);
  public
    constructor Create(aBufferSize: Integer);
    destructor Destroy; override;
    procedure Clear;
    function getMemory(aSize: Integer; out isFront: Boolean): Pointer;
    function getMaxFreeMemoryBlockSize(): Integer;
    procedure FreeMemory(aSize: Integer; isFront: Boolean);

    property Buffer: Pointer read fBuffer;
    property BufferSize: Integer read fBufferSize;
    property StartPosition: Integer read fStartPosition write setStartPosition;
    property EndPosition: Integer read fEndPosition write setEndPosition;
  end;

implementation

constructor TDoubleMemoryStack.Create(aBufferSize: Integer);
begin
  fStartPosition := 0;
  fEndPosition := 0;
  fBufferSize := aBufferSize;
  fBuffer := System.GetMemory(fBufferSize);
end;

destructor TDoubleMemoryStack.Destroy;
begin
  FreeMem(fBuffer, fBufferSize);
  inherited;
end;

function TDoubleMemoryStack.getMaxFreeMemoryBlockSize: Integer;
//var
//  startFreeBlockSize: Integer;
begin
  if fStartPosition > (fBufferSize - fEndPosition) then
    Result := fStartPosition
  else
    Result := fBufferSize - fEndPosition;
end;

procedure TDoubleMemoryStack.IncrementBuffer(aNewSize: Integer);
var
  newBuffer: Pointer;
begin
  newBuffer := System.GetMemory(aNewSize);
  Move(fBuffer^, newBuffer^, fBufferSize);
  FreeMem(fBuffer, fBufferSize);
  fBuffer := newBuffer;
  fBufferSize := aNewSize;
end;

function TDoubleMemoryStack.getMemory(aSize: Integer; out isFront: Boolean): Pointer;
begin
  if (fStartPosition > aSize) then
  begin
    fStartPosition := fStartPosition - aSize;
    isFront := True;
    Result := Pointer(Integer(fBuffer) + fStartPosition);
  end
  else
  if (fEndPosition + aSize <= fBufferSize) then
  begin
    Result := Pointer(Integer(fBuffer) + fEndPosition);
    fEndPosition := fEndPosition + aSize;
    isFront := False;
  end
  else begin
    IncrementBuffer(fBufferSize * 2);
    Result := getMemory(aSize, isFront);
  end;
end;

procedure TDoubleMemoryStack.setEndPosition(const Value: Integer);
begin
  fEndPosition := Value;
end;

procedure TDoubleMemoryStack.setStartPosition(const Value: Integer);
begin
  fStartPosition := Value;
end;

procedure TDoubleMemoryStack.Clear;
begin
  fStartPosition := 0;
  fEndPosition := 0;
end;

procedure TDoubleMemoryStack.FreeMemory(aSize: Integer; isFront: Boolean);
begin
  if isFront then
    fStartPosition := fStartPosition + aSize
  else
    fEndPosition := fEndPosition - aSize;
end;

end.
