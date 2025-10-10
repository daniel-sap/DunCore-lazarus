unit DunStreamWriter;

interface

uses
  Classes;

type

  // TStream.WriteBuffer - Raises EWriteError exception if it fails to write all Count bytes
  // TStream.Write - Returns the bytes actually written and do not raise EWriteError exception if it fails to write all Count bytes
  // which one is better to use???

  { TDunStreamWriter }

  TDunStreamWriter = class
  private
    fStream: TStream;
  public
    constructor create(aStream: TStream);
    destructor Destroy; override;
    procedure writeByte(Value: Byte);
    procedure writeWord(Value: Word);
    procedure writeInt16(Value: Int16);
    procedure writeInt32(Value: Int32);
    procedure writeInt64(Value: Int64);
    procedure writeDouble(Value: Double);
  end;

implementation

constructor TDunStreamWriter.create(aStream: TStream);
begin
  fStream := aStream;
end;

destructor TDunStreamWriter.Destroy;
begin

  inherited;
end;

procedure TDunStreamWriter.writeByte(Value: Byte);
begin
  fStream.WriteBuffer(Value, 1);
end;

procedure TDunStreamWriter.writeWord(Value: Word);
begin
  fStream.WriteBuffer(Value, 2);
end;

procedure TDunStreamWriter.writeInt16(Value: Int16);
begin

end;

procedure TDunStreamWriter.writeInt32(Value: Int32);
begin
  fStream.Write(value, 4);
end;

procedure TDunStreamWriter.writeInt64(Value: Int64);
begin
  fStream.WriteBuffer(Value, 8);
end;

procedure TDunStreamWriter.writeDouble(Value: Double);
begin
  fStream.WriteBuffer(Value, 8);
end;

end.
