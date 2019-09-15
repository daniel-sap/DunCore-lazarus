unit IniHelper;

interface

uses
  IniFiles;

procedure renameIniSection(Ini: TIniFile; FromName, ToName: String);
procedure moveIniSection(Dest, Source: TIniFile; IniSec: String);
procedure cloneIniSection(ini: TIniFile; FromSec, ToSec: String);

implementation

uses
  Classes;

procedure renameIniSection(Ini: TIniFile; FromName, ToName: String);
var
  keys: TstringList;
  i: Integer;
  s: string;
begin
  keys := TStringList.Create;
  try
    ini.ReadSection(FromName, keys);

    for i := 0 to keys.Count - 1 do
    begin
      s := ini.ReadString(FromName, keys[i], '');
      ini.WriteString(ToName, keys[i], s);
      ini.DeleteKey(FromName, keys[i]);
    end;

    ini.EraseSection(FromName);
  finally
    keys.Free;
  end;
end;

procedure moveIniSection(Dest, Source: TIniFile; IniSec: String);
var
  keys: TstringList;
  i: Integer;
  s: string;
begin
  keys := TStringList.Create;
  try
    Source.ReadSection(IniSec, keys);

    for i := 0 to keys.Count - 1 do
    begin
      s := Source.ReadString(IniSec, keys[i], '');
      Dest.WriteString(IniSec, keys[i], s);
    end;

  finally
    keys.Free;
  end;
end;

procedure cloneIniSection(ini: TIniFile; FromSec, ToSec: String);
var
  keys: TstringList;
  i: Integer;
  s: string;
begin
  keys := TStringList.Create;
  try
    ini.ReadSection(FromSec, keys);

    for i := 0 to keys.Count - 1 do
    begin
      s := ini.ReadString(FromSec, keys[i], '');
      ini.WriteString(ToSec, keys[i], s);
    end;

  finally
    keys.Free;
  end;
end;

end.
