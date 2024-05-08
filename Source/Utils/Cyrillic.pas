unit Cyrillic;

interface

uses
  Generics.Collections;

type

  TCyrillicTranslator = class
  private
    fLetterMap: TDictionary<String, String>;
    function createTranslationMap: TDictionary<String, String>;
  public
    constructor Create(); virtual;
    destructor Destroy(); override;
    function translate(Text: String): String;
  end;

implementation

uses
  SysUtils;

constructor TCyrillicTranslator.Create;
begin
  fLetterMap := createTranslationMap();
end;

destructor TCyrillicTranslator.Destroy;
begin
  FreeAndNil(fLetterMap);
  inherited;
end;

function TCyrillicTranslator.translate(Text: String): String;
var
  i: Integer;
  isUp: Boolean;
  letter: Char;
  value: String;
  len: Integer;
begin
  Result := '';
  len := Length(Text);
  for i := 1 to len do begin
    letter := Text[i];
//    isUp := letter <> upcase(letter);
//    if isUp then
//      letter := locase(letter);

    if fLetterMap.TryGetValue(letter, value) then begin
      Result := Result + value;
    end
    else begin
      Result := Result + letter;
    end;
  end;
end;

function TCyrillicTranslator.createTranslationMap(): TDictionary<String, String>;
var
  trans: TDictionary<String, String>;
begin
  trans := TDictionary<String, String>.Create();
  trans.Add('а', 'a');
  trans.Add('б', 'b');
  trans.Add('в', 'v');
  trans.Add('г', 'g');
  trans.Add('д', 'd');
  trans.Add('е', 'e');
  trans.Add('ж', 'j');
  trans.Add('з', 'z');
  trans.Add('и', 'i');
  trans.Add('й', 'y');
  trans.Add('к', 'k');
  trans.Add('л', 'l');
  trans.Add('м', 'm');
  trans.Add('н', 'n');
  trans.Add('о', 'o');
  trans.Add('п', 'p');
  trans.Add('р', 'r');
  trans.Add('с', 's');
  trans.Add('т', 't');
  trans.Add('у', 'u');
  trans.Add('ф', 'f');
  trans.Add('х', 'h');
  trans.Add('ц', 'c');
  trans.Add('ч', 'ch');
  trans.Add('ш', 'sh');
  trans.Add('щ', 'sht');
  trans.Add('ъ', 'w');
  trans.Add('ь', 'x');
  trans.Add('ю', 'yu');
  trans.Add('я', 'ya');
  trans.Add('ы', 'wy');
  trans.Add('э', 'ee');
  trans.Add('ё', 'yo');

  trans.Add('А', 'A');
  trans.Add('Б', 'B');
  trans.Add('В', 'V');
  trans.Add('Г', 'G');
  trans.Add('Д', 'D');
  trans.Add('Е', 'E');
  trans.Add('Ж', 'J');
  trans.Add('З', 'Z');
  trans.Add('И', 'I');
  trans.Add('Й', 'Y');
  trans.Add('К', 'K');
  trans.Add('Л', 'L');
  trans.Add('М', 'M');
  trans.Add('Н', 'N');
  trans.Add('О', 'O');
  trans.Add('П', 'P');
  trans.Add('Р', 'R');
  trans.Add('С', 'S');
  trans.Add('Т', 'T');
  trans.Add('У', 'U');
  trans.Add('Ф', 'F');
  trans.Add('Х', 'H');
  trans.Add('Ц', 'C');
  trans.Add('Ч', 'Ch');
  trans.Add('Ш', 'Sh');
  trans.Add('Щ', 'Sht');
  trans.Add('Ъ', 'W');
  trans.Add('Ь', 'X');
  trans.Add('Ю', 'Yu');
  trans.Add('Я', 'Ya');
  trans.Add('Ы', 'Wy');
  trans.Add('Э', 'Ee');
  trans.Add('Ё', 'Yo');

  Result := trans;
end;

end.
