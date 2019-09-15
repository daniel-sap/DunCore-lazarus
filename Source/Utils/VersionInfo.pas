unit VersionInfo;

{$mode delphiunicode}

interface

function getExeVersion(aFileName: String; const VerName: string): string;

implementation

uses
  Windows, SysUtils;

function getExeVersion(aFileName: String; const VerName: string): string;
var
  szName: array[0..255] of Char;
  Value: Pointer;
  Len: Cardinal;
  fBuffer: PChar;
  FSize: DWORD;
  FHandle: DWORD;
  fValid: Boolean;
  translationString: String;
  p: Pointer;
begin
  Result := '';
{
  FSize := GetFileVersionInfoSize(PChar(afileName), FHandle);
  if FSize > 0 then
  try
    getMem(FBuffer, FSize);
    fValid := GetFileVersionInfo(PChar(afileName), fHandle, fSize, fBuffer);
  except
    FValid := False;
    raise;
  end;

  Result := '';
  if fValid then begin

    VerQueryValue(FBuffer, '\VarFileInfo\Translation', p, Len);
    if P <> nil then
      translationString := IntToHex(MakeLong(HiWord(Longint(P^)), LoWord(Longint(P^))), 8);

    StrPCopy(szName, '\StringFileInfo\' + PCHar(translationString) + '\' + VerName);
    if VerQueryValue(FBuffer, szName, Value, Len) then
      Result := StrPas(PChar(Value));
  end;

  if FBuffer <> nil then
    FreeMem(FBuffer, FSize);
//    }
end;

end.
