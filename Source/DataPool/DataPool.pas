unit DataPool;

interface

uses
  Generics.Collections;

type

  TSingleLinkedItem = class
  public
    next: Pointer;
  end;

  TDataPoolBlock = class
    p: Pointer;
    lastIndex: Integer;
  end;

  { TDataPool }

  TDataPool<T: TSingleLinkedItem> = class
  private
    fDataSize: Integer;
    fBlocks: TList<TDataPoolBlock>;
    fDataIndex: Integer;
    fLastBlock: TDataPoolBlock;
    fNextSize: Integer;
    fFirst: T;
    fLast: T;
    procedure allocateBlock(aBlockSize: Integer);
  public
    constructor Create(aDataSize: Integer; aInitialSize: Integer; aNextSize: Integer); virtual;
    destructor Destroy(); override;
    function getItem(): T;
    procedure putItem(aItem: T);
    procedure putItems(aStart, aEnd: T);
  end;

implementation

uses
  SysUtils;

constructor TDataPool<T>.Create(aDataSize: Integer; aInitialSize: Integer; aNextSize: Integer);
begin
  fFirst := nil;
  fLast := nil;
  fBlocks := TList<TDataPoolBlock>.Create();
  fDataSize := aDataSize;
  fNextSize := aNextSize;
  allocateBlock(aInitialSize);
end;

destructor TDataPool<T>.Destroy();
var
  i: Integer;
begin
  for i := 0 to fBlocks.Count - 1 do begin
    Freemem(fBlocks[i]);
    fBlocks[i].Free();
  end;
  freeAndNil(fBlocks);
  inherited Destroy();
end;

function TDataPool<T>.getItem(): T;
begin
  if (fFirst <> nil) then begin
    Result := fFirst;
//    fFirst := fFirst.next;
  end
  else begin
    if (fDataIndex < fLastBlock.lastIndex) then begin
      Result := T(fLastBlock.p + (fDataIndex * fDataSize));
      inc(fDataIndex);
    end
    else begin
      allocateBlock(fNextSize);
    end;
  end;
end;

procedure TDataPool<T>.putItem(aItem: T);
begin
  if (fFirst <> nil) then begin
    fFirst := aItem;
    fFirst.next := nil;
    fLast := fFirst;
  end
  else begin
//    aItem.next := fFirst;
    fFirst := aItem;
  end;
end;

procedure TDataPool<T>.putItems(aStart, aEnd: T);
begin
  if (fFirst <> nil) then begin
    fFirst := aStart;
    fLast := aEnd;
  end
  else begin
//    aEnd.next := fFirst;
    fFirst := aStart;
  end;
end;

procedure TDataPool<T>.allocateBlock(aBlockSize: Integer);
var
  block: TDataPoolBlock;
begin
  block := TDataPoolBlock.Create;
  block.p := GetMem(fDataSize * aBlockSize);
  fBlocks.Add(block);
  fDataIndex := 0;
end;

end.
