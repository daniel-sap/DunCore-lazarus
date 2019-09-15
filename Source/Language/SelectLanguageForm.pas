unit SelectLanguageForm;

interface

uses
  Classes, Controls, uCustomForm, StdCtrls;

type

  TfrmSelectLanguage = class(TfrmCustomForm)
    lbLanguages: TListBox;
    btnOk: TButton;
    btnCancel: TButton;
    lblSelectLanguage: TLabel;
  private
    fLanguage: string;
    procedure setLanguageToAll(aLanguage: string);
  public
    property sLanguage: string read fLanguage write fLanguage;
  end;

var
  frmSelectLanguage: TfrmSelectLanguage;

  procedure SelectLanguage;

implementation

uses
  Windows, Forms, SysUtils, CommonSettings, uTranslate;

{$R *.dfm}

procedure SelectLanguage;
var
  LangForm : TfrmSelectLanguage;
begin
  LangForm := TfrmSelectLanguage.Create(Application);
  try
    case SysLocale.PriLangID of
      LANG_BULGARIAN: LangForm.sLanguage := 'BG';
      LANG_GERMAN: LangForm.sLanguage := 'DE';
    else
      LangForm.sLanguage := 'EN';
    end;

    LangForm.setLanguageToAll(LangForm.sLanguage);
    gTranslate.LangAsString := LangForm.sLanguage;

    if LangForm.ShowModal = mrOk then
    begin
      case LangForm.lbLanguages.ItemIndex of
        0: LangForm.setLanguageToAll('BG');
        1: LangForm.setLanguageToAll('EN');
        2: LangForm.setLanguageToAll('DE');
        3: LangForm.setLanguageToAll('RO');
        4: LangForm.setLanguageToAll('TR');
      end;
    end;
  finally
    LangForm.Free;
  end;
end;

procedure TfrmSelectLanguage.setLanguageToAll(aLanguage: string);
begin
  gCommonSettings.DesignerLanguage := aLanguage;
  gCommonSettings.MarkerLanguage := aLanguage;
  gCommonSettings.SizeTablesLanguage := aLanguage;
end;

end.
