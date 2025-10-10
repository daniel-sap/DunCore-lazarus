unit DunStreamWriter;

interface

uses
  SysUtils, Classes;

type

  // TStream.WriteBuffer - Raises EWriteError exception if it fails to write all Count bytes
  // TStream.Write - Returns the bytes actually written and do not raise EWriteError exception if it fails to write all Count bytes
  // which one is better to use???

  TDunLineEnding = (
    leCRLF, // Carriage Return + Line Feed (#13#10), стандарт за Windows
    leLF,   // Line Feed (#10), стандарт за Linux/macOS
    leCR    // Carriage Return (#13), стар стандарт за Mac
  );

  { TDunStreamWriter }

  TDunStreamWriter = class
  private
    FStream: TStream;
    FOwnsStream: Boolean;
    FEncoding: TEncoding;
    FLineEnding: TDunLineEnding;
    FLineEndingStr: string;
    procedure SetLineEnding(const AValue: TDunLineEnding);
  public

    constructor Create(aStream: TStream; aOwnsStream: Boolean = False;
      aEncoding: TEncoding = nil; aLineEnding: TDunLineEnding = leCRLF); virtual;
    destructor Destroy; override;
    procedure WriteByte(Value: Byte);
    procedure WriteWord(Value: Word);
    procedure WriteInt16(Value: Int16);
    procedure WriteInt32(Value: Int32);
    procedure WriteInt64(Value: Int64);
    procedure WriteDouble(Value: Double);
    // --- Методи за запис на низове ---
    // Записва низ в потока без завършек на реда
    procedure Write(const s: string);
    // Записва низ в потока, последван от избрания завършек на реда
    procedure WriteLine(const s: string); overload;
    procedure WriteLine(); overload;

    // Позволява промяна на завършека на реда по всяко време
    property LineEnding: TDunLineEnding read FLineEnding write SetLineEnding;
  end;

implementation

constructor TDunStreamWriter.Create(aStream: TStream; aOwnsStream: Boolean;
  aEncoding: TEncoding; aLineEnding: TDunLineEnding);
begin
  inherited Create;
  if not Assigned(aStream) then
    raise Exception.Create('Stream cannot be nil.');

  fStream := aStream;
  fOwnsStream := aOwnsStream;

  if Assigned(aEncoding) then
    fEncoding := aEncoding
  else
    fEncoding := TEncoding.UTF8;

  SetLineEnding(aLineEnding);
end;

destructor TDunStreamWriter.Destroy;
begin
  if fOwnsStream then
    fStream.Free;

  inherited;
end;

procedure TDunStreamWriter.SetLineEnding(const AValue: TDunLineEnding);
begin
  FLineEnding := AValue;
  case AValue of
    leCRLF:
      fLineEndingStr := #13#10;
    leLF:
      fLineEndingStr := #10;
    leCR:
      fLineEndingStr := #13;
  end;
end;

procedure TDunStreamWriter.WriteByte(Value: Byte);
begin
  FStream.WriteBuffer(Value, 1);
end;

procedure TDunStreamWriter.WriteWord(Value: Word);
begin
  FStream.WriteBuffer(Value, 2);
end;

procedure TDunStreamWriter.WriteInt16(Value: Int16);
begin
  FStream.WriteBuffer(Value, 2);
end;

procedure TDunStreamWriter.WriteInt32(Value: Int32);
begin
  FStream.WriteBuffer(value, 4);
end;

procedure TDunStreamWriter.WriteInt64(Value: Int64);
begin
  FStream.WriteBuffer(Value, 8);
end;

procedure TDunStreamWriter.WriteDouble(Value: Double);
begin
  FStream.WriteBuffer(Value, 8);
end;

procedure TDunStreamWriter.Write(const s: string);
var
  Bytes: TBytes;
begin
  if Length(s) > 0 then
  begin
    Bytes := fEncoding.GetBytes(s);
    if Length(Bytes) > 0 then
      fStream.WriteBuffer(Bytes[0], Length(Bytes));
  end;
end;

procedure TDunStreamWriter.WriteLine(const s: string);
begin
  Write(s);
  Write(fLineEndingStr);
end;

procedure TDunStreamWriter.WriteLine();
begin
  Write(fLineEndingStr);
end;

end.
