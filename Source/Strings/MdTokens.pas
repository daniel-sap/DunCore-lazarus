unit MdTokens;

interface

function GetTokenCount(Text: string; Separator: Char): Integer;
function GetToken(Text: string; Separator: Char; Position: Integer; IncludeSep: Boolean): string;

implementation

uses
  SysUtils;

function GetTokenCount(Text: string; Separator: Char): Integer;
var
  TmpPos: Integer;
begin
  Result := 0;
  Text := Trim(Text);
  TmpPos := Pos(Separator, Text);
  while TmpPos > 0 do
    begin
      Inc(Result);
      Delete(Text, 1, TmpPos);
      Text := Trim(Text);
      TmpPos := Pos(Separator, Text);
    end;
  if Text <> EmptyStr then
    Inc(Result);
end;//GetTokenCount
{------------------------------------------------------------------------------}
function GetToken(Text: string; Separator: Char; Position: Integer; IncludeSep: Boolean): string;
var
  Cnt, TmpPos, SeparatorSize: Integer;
  TmpText, ResultTxt: string;
begin
  ResultTxt := '';
  if IncludeSep then
    SeparatorSize := 0
  else
    SeparatorSize := 1;
  TmpText := Trim(Text);
  if TmpText <> EmptyStr then
    if TmpText[Length(TmpText)] <> Separator then
      TmpText := TmpText + Separator;
  Cnt := 0;
  TmpPos := Pos(Separator, TmpText);
  while TmpPos > 0 do
    begin
        Inc(Cnt);
        if Cnt = Position then
          ResultTxt := Copy(TmpText, 1, TmpPos - SeparatorSize);
        Delete(TmpText, 1, TmpPos);
      TmpPos := Pos(Separator, TmpText);
    end;
  Result := ResultTxt;
end;//GetToken
{------------------------------------------------------------------------------}

end.
