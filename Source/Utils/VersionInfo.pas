unit VersionInfo;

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
  fileName: PChar;
  fValid: Boolean;
  translationString: String;
  p: Pointer;
begin
  FSize := GetFileVersionInfoSizeW(PWideChar(aFileName), fHandle);
  if FSize > 0 then
  try
    getMem(FBuffer, FSize);
    fValid := GetFileVersionInfoW(PWideChar(fileName), fHandle, fSize, fBuffer);
  except
    FValid := False;
    raise;
  end;

  Result := '';
  if fValid then begin
//    translationString := '';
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
