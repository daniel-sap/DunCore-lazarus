unit DunStreamReader;

interface

uses
  Classes;

type

  { TDunStreamReader }

  TDunStreamReader = class
  private
    fStream: TStream;
  public
    constructor create(aStream: TStream);
    destructor Destroy; override;
    function readByte(): Byte;
    function readWord: Word;
    function ReadInteger: Integer;
    function readInt32: Int32;
    function ReadInt64: Int64;
    function ReadFloat: Double;
    function ReadBool: Boolean;
    function ReadString: string;
    function ReadAnsiString: AnsiString;
    function readChar: Char;
    function readAnsiChar: AnsiChar;
    function readAnsiChars(count: Integer): AnsiString;

    function readEncInt: Integer;

  end;

implementation

uses
  SysUtils;

constructor TDunStreamReader.create(aStream: TStream);
begin
  fStream := aStream;
end;

destructor TDunStreamReader.Destroy;
begin

  inherited;
end;

function TDunStreamReader.readByte(): Byte;
begin
  fStream.ReadBuffer(Result, 1);
end;

function TDunStreamReader.readWord: Word;
begin
  fStream.ReadBuffer(Result, 2);
end;

function TDunStreamReader.ReadInteger: Integer;
begin
  fStream.Read(Result, SizeOf(Integer));
end;

function TDunStreamReader.readInt32: Int32;
begin
  fStream.ReadBuffer(Result, 4);
end;

function TDunStreamReader.ReadInt64: Int64;
begin
  fStream.Read(Result, SizeOf(Int64));
end;

function TDunStreamReader.ReadFloat: Double;
begin
  fStream.Read(Result, 8);
end;

function TDunStreamReader.ReadString: string;
var
  vChar: Char;
begin
  Result := EmptyStr;
  fStream.Read(vChar, 2);
  while vChar <> #0 do begin
    Result := Result + vChar;
    fStream.Read(vChar, 2);
  end;
end;

function TDunStreamReader.ReadAnsiString: AnsiString;
var
  vChar: AnsiChar;
begin
  Result := EmptyStr;
  fStream.Read(vChar, 1);
  while vChar <> #0 do begin
    Result := Result + vChar;
    fStream.Read(vChar, 1);
  end;
end;

function TDunStreamReader.ReadBool: Boolean;
var
  vVal: Integer;
begin
  fStream.Read(vVal, SizeOf(Integer));
  Result := vVal > 0;
end;

function TDunStreamReader.readChar: Char;
begin
  fStream.Read(Result, 2);
end;

function TDunStreamReader.readEncInt: Integer;
var
  value: WordRec;
  temp: Byte;
begin
  fStream.Read(value, 2);
  temp := value.Hi;
  value.Hi := value.Lo;
  value.Lo := temp;
  Result := Word(value);
end;

function TDunStreamReader.readAnsiChar: AnsiChar;
begin
  fStream.Read(Result, 1);
end;

function TDunStreamReader.readAnsiChars(count: Integer): AnsiString;
begin
  SetLength(Result, count);
  fStream.Read(Result[1], count);
end;

end.
