unit uTranslate;

interface

uses
  Forms, Classes, Generics.Collections;

type
  TLanguage = (langBulgarian, langEnglish, langGerman, langFrench,
               langItalian, langGreek, langRomanian, langTurkish);

  TTranslate = class(TObject)
  private
    fLanguage: TLanguage;
    fResNames: TStringList;
    fResList: TStringList;

    Keys: TObjectList<TStringList>;
    Values: TObjectList<TStringList>;
    function ProcesText(aText: string): string;
  protected
    procedure SetLanguage(const Value: TLanguage);
    procedure setLangAsString(const Value: string);
    procedure Init;
    procedure TranslateVisible;
    procedure UpdateResStrings;
    function getLangAsString: string;
    procedure TranslateRow(TmpCmp: TObject; PropertyName: string; Text: string);
  public
    TranslateFiles: TStringList;
    constructor Create; reintroduce; virtual;
    destructor Destroy; override;
    procedure LoadKeys();
    procedure LoadValues();
    procedure Translate(aComp: TComponent);
    procedure TranslateResource;
    procedure addToResourceList(Rs: PResStringRec; Str: string);
    property Language: TLanguage read fLanguage write SetLanguage;
    property LangAsString: string read getLangAsString write setLangAsString;
  end;

  function gTranslate : TTranslate;
  function CodeToLanguage(Code: Integer): TLanguage;
  function LanguageCode(Lang: TLanguage): Integer;

implementation

uses
  TypInfo, SysUtils, Windows, uCustomForm, Consts;

var
  vTranslate: TTranslate = nil;

function gTranslate : TTranslate;
begin
  if vTranslate = nil then
    vTranslate := TTranslate.Create;
  Result := vTranslate;
end;

function CodeToLanguage(Code: Integer) : TLanguage;
begin
  case Code of
    1000: Result := langBulgarian;
    1010: Result := langEnglish;
    1020: Result := langGerman;
    1030: Result := langItalian;
    1040: Result := langFrench;
    1050: Result := langGreek;
    1060: Result := langTurkish;
    4452: Result := langRomanian;
  else
    Result := langEnglish;
  end;
end;

function LanguageCode(Lang: TLanguage) : Integer;
begin
  case Lang of
    langBulgarian: Result := 1000;
    langEnglish : Result := 1010;
    langGerman : Result := 1020;
    langItalian : Result := 1030;
    langFrench : Result := 1040;
    langGreek : Result := 1050;
    langTurkish : Result := 1060;
    langRomanian: Result := 4452;
  else
    Result := 1010;
  end;
end;

function LangToStr(aLang : TLanguage) : string;
begin
  case aLang of
    langBulgarian: Result := 'Bg';
    langEnglish: Result := 'En';
    langGerman: Result := 'De';
    langItalian: Result := 'It';
    langFrench: Result := 'Fr';
    langGreek: Result := 'Gr';
    langTurkish: Result := 'Tr';
    langRomanian: Result := 'Ro';
  else
    Result := 'En';
  end;
end;

function StrToLang(LangStr: string): TLanguage;
begin
  Result := langBulgarian;
  if LowerCase(LangStr) = 'bg' then
    Result := langBulgarian
  else
  if LowerCase(LangStr) = 'en' then
    Result := langEnglish
  else
  if LowerCase(LangStr) = 'de' then
    Result := langGerman
  else
  if LowerCase(LangStr) = 'it' then
    Result := langItalian
  else
  if LowerCase(LangStr) = 'fr' then
    Result := langFrench
  else
  if LowerCase(LangStr) = 'gr' then
    Result := langGreek
  else
  if LowerCase(LangStr) = 'tr' then
    Result := langTurkish
  else
  if LowerCase(LangStr) = 'ro' then
    Result := langRomanian;
end;

procedure HookResourceString(Rs: PResStringRec; NewStr: PChar);
var
  OldProtect : DWORD;
begin
  VirtualProtect(Rs, SizeOf(Rs^), PAGE_EXECUTE_READWRITE, @OldProtect);
  Rs^.Identifier := Integer(NewStr);
  VirtualProtect(Rs, SizeOf(Rs^), OldProtect, @OldProtect);
end;

{------------------------------------------------------------------------------}
{ TTranslate }
{------------------------------------------------------------------------------}
constructor TTranslate.Create;
begin
  inherited Create;
  TranslateFiles := TStringList.Create;
  Keys := TObjectList<TStringList>.Create;
  Values := TObjectList<TStringList>.Create;

  fResNames := TStringList.Create;
  fResList  := TStringList.Create;

  fLanguage := langEnglish;
  Init;
end;

destructor TTranslate.Destroy;
begin
  FreeAndNil(fResNames);
  FreeAndNil(fResList);

  FreeAndNil(Values);
  FreeAndNil(Keys);
  FreeAndNil(TranlateFiles);
  inherited Destroy;
end;

procedure TTranslate.setLanguage(const Value: TLanguage);
begin
  fLanguage := Value;
  LoadValues;
  TranslateResource;
  TranslateVisible;
end;

procedure TTranslate.TranslateRow(TmpCmp: TObject; PropertyName: string; Text: string);
var
  P: PPropInfo;
  Prop: string;
  Ps: Integer;
  Ss: TStrings;
  Idx: Integer;
  TmpStr: string;
begin
  if TmpCmp = nil then
    Exit;

  if Text = '' then
    Exit;

  P := GetPropInfo(TmpCmp, PropertyName);
  if P <> nil then
  begin
    SetStrProp(TmpCmp, P, Text);
  end
  else
  begin
    Ps := Pos('[', PropertyName);
    if Ps > 0 then
    begin
      Prop := Copy(PropertyName, 1, Ps-1);
      P := GetPropInfo(TmpCmp, Prop);
      if P <> nil then
      begin
        Ss := TStrings(GetObjectProp(TmpCmp, P, TStrings));
        if Ss <> nil then
        begin
          Idx := Pos(']', PropertyName);
          TmpStr := Copy(PropertyName, Ps+1, Idx - (Ps+1));
          Idx := StrToIntDef(TmpStr, -1);
          if Idx > -1 then
            Ss.Strings[Idx] := Text;
        end;
      end;
    end;
  end;

end;

procedure TTranslate.Translate(aComp: TComponent);
var
  i, j: Integer;
  TmpCmp: TComponent;
  LangFld: string;
  objProp: TObject;
  formName, compName, propName: string;
  dotPos: Integer;
begin
  if aComp = nil then
    Exit;

  LangFld := LangToStr(Language);

  for i := 0 to Keys.Count - 1 do
  begin
    for J := 0 to Keys[i].Count - 1 do
    begin
      propName := Keys[i][j];
      dotPos := Pos('.', PropName);
      formName := Copy(PropName, 1, dotPos -1);
      delete(propName, 1, dotPos);
      dotPos := Pos('.', PropName);
      compName := Copy(PropName, 1, dotPos -1);
      delete(propName, 1, dotPos);

      if (aComp.ClassName = formName) or (formName = 'All') then
      begin
        TmpCmp := aComp.FindComponent(compName);
        if TmpCmp <> nil then
          TranslateRow(TmpCmp, propName, ProcesText(Values[i][j]))
        else
        if compName = '' then
        begin
          TranslateRow(aComp, propName, ProcesText(Values[i][j]))
        end
        else
        begin
          try
            objProp := GetObjectProp(aComp, compName);
            if (objProp <> nil) then
              TranslateRow(objProp, propName, ProcesText(Values[i][j]));
          except
            //
          end;

        end;
      end;

    end;

  end;


  for I := 0 to aComp.ComponentCount - 1 do
    if (aComp.Components[I] is TCustomForm) or (aComp.Components[I] is TCustomFrame) then
      Translate(aComp.Components[I]);
end;

procedure TTranslate.TranslateResource;
var
  i, j: Integer;
  LangFld: string;
  Idx: Integer;
  formName, compName, propName: string;
  dotPos: Integer;
begin
  LangFld := LangToStr(Language);

  for i := 0 to Keys.Count - 1 do
  begin
    for J := 0 to Keys[i].Count - 1 do
    begin
      propName := Keys[i][j];
      dotPos := Pos('.', PropName);
      formName := Copy(PropName, 1, dotPos -1);
      delete(propName, 1, dotPos);
      dotPos := Pos('.', PropName);
      compName := Copy(PropName, 1, dotPos -1);
      delete(propName, 1, dotPos);

      if formName = 'R' then
      begin
        Idx := fResNames.IndexOf(compName + '.' + propName);
        if Idx >= 0 then
        begin
          fResList[Idx] := ProcesText(Values[i][j]);
        end;
      end;
    end;
  end;
  UpdateResStrings;
end;

procedure TTranslate.TranslateVisible;
var
  i : integer;
begin
  for i := 0 to Screen.FormCount - 1 do
    if Screen.Forms[i].Visible then
      if Screen.Forms[i] is TfrmCustomForm then
        TfrmCustomForm(Screen.Forms[i]).DoTranslate
      else
        Translate(Screen.Forms[i]);
end;

procedure TTranslate.UpdateResStrings;
var
  i, k : integer;
begin
  for i := 0 to fResList.Count - 1 do
  begin
    k := Length(fResList[i]);
    if (k > 0) and (fResList[i][k] <> #0) then
      fResList[i] := fResList[i] + #0;
    if (k > 0) then
      HookResourceString(PResStringRec(fResList.Objects[i]), @fResList[i][1]);
  end;
end;

procedure TTranslate.Init;
begin
  //Consts
  addToResourceList(@Consts.SMsgDlgYes        , 'Consts.SMsgDlgYes');
  addToResourceList(@Consts.SMsgDlgNo         , 'Consts.SMsgDlgNo');
  addToResourceList(@Consts.SMsgDlgOk         , 'Consts.SMsgDlgOk');
  addToResourceList(@Consts.SMsgDlgCancel     , 'Consts.SMsgDlgCancel');
  addToResourceList(@Consts.SMsgDlgWarning    , 'Consts.SMsgDlgWarning');
  addToResourceList(@Consts.SMsgDlgError      , 'Consts.SMsgDlgError');
  addToResourceList(@Consts.SMsgDlgInformation, 'Consts.SMsgDlgInformation');
  addToResourceList(@Consts.SMsgDlgConfirm    , 'Consts.SMsgDlgConfirm');

end;

procedure TTranslate.LoadKeys;
var
  i: Integer;
  strings: TStringList;
begin
  for i := 0 to TranlateFiles.Count - 1 do
  begin
    strings := TStringList.Create;
    strings.LoadFromFile(TranlateFiles[i]);
    Keys.Add(strings);
  end;
end;

procedure TTranslate.LoadValues;
var
  i: Integer;
  filePath, fileName, fileExt, fileNameNoExt: string;
  strings: TStringList;
begin
  Values.Clear;

  for i := 0 to TranlateFiles.Count - 1 do
  begin
    filePath := ExtractFilePath(TranlateFiles[i]);
    fileName := ExtractFileName(TranlateFiles[i]);
    fileExt := ExtractFileExt(TranlateFiles[i]);
    fileNameNoExt := Copy(fileName, 1, length(fileName) - length(fileExt));

    strings := TStringList.Create;
    strings.LoadFromFile(filePath + fileNameNoExt + '_' + LangAsString + fileExt);
    Values.Add(strings);
  end;
end;

function TTranslate.ProcesText(aText: string): string;
begin
  Result := StringReplace(aText, '\n', #13#10, [rfReplaceAll, rfIgnoreCase]);
end;

procedure TTranslate.addToResourceList(Rs: PResStringRec; Str: string);
begin
  fResList.AddObject(LoadResString(Rs), TObject(Rs));
  fResNames.AddObject(Str, TObject(Rs.Identifier));
end;

function TTranslate.getLangAsString : string;
begin
  Result := LangToStr(Language);
end;

procedure TTranslate.setLangAsString(const Value: string);
begin
  Language := StrToLang(Value);
end;

initialization

finalization
  FreeAndNil(vTranslate);

end.
