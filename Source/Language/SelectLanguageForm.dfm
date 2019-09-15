object frmSelectLanguage: TfrmSelectLanguage
  Left = 193
  Top = 114
  BorderStyle = bsDialog
  Caption = 'Select Language'
  ClientHeight = 207
  ClientWidth = 339
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  DesignSize = (
    339
    207)
  PixelsPerInch = 96
  TextHeight = 13
  object lblSelectLanguage: TLabel
    Left = 8
    Top = 8
    Width = 323
    Height = 21
    Alignment = taCenter
    AutoSize = False
    Caption = 'Please, select language!'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    WordWrap = True
  end
  object lbLanguages: TListBox
    Left = 8
    Top = 32
    Width = 323
    Height = 132
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    Items.Strings = (
      #1041#1098#1083#1075#1072#1088#1089#1082#1080' (Bulgarian)'
      'English'
      'German'
      'Romanian'
      'Turkish')
    ParentFont = False
    TabOrder = 0
  end
  object btnOk: TButton
    Left = 157
    Top = 174
    Width = 84
    Height = 25
    Anchors = [akRight, akBottom]
    Caption = 'OK'
    ModalResult = 1
    TabOrder = 1
    ExplicitTop = 132
  end
  object btnCancel: TButton
    Left = 247
    Top = 174
    Width = 84
    Height = 25
    Anchors = [akRight, akBottom]
    Caption = 'Cancel'
    ModalResult = 2
    TabOrder = 2
    ExplicitTop = 132
  end
end
