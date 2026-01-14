object frmDemoMain: TfrmDemoMain
  Left = 533
  Top = 146
  Caption = 'OS2 Delphi DEMO'
  ClientHeight = 541
  ClientWidth = 760
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object lbl1: TLabel
    Left = 16
    Top = 16
    Width = 165
    Height = 13
    Alignment = taRightJustify
    AutoSize = False
    Caption = 'Serial Port:'
  end
  object lbl2: TLabel
    Left = 15
    Top = 40
    Width = 165
    Height = 13
    Alignment = taRightJustify
    AutoSize = False
    Caption = 'Baud rate:'
  end
  object NeoNumLED: TLabel
    Left = 48
    Top = 129
    Width = 337
    Height = 49
    AutoSize = False
    Caption = '000'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -32
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
  end
  object lbl3: TLabel
    Left = 221
    Top = 366
    Width = 209
    Height = 27
    AutoSize = False
    Caption = '0.00'
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -27
    Font.Name = 'Courier New'
    Font.Style = [fsBold]
    ParentFont = False
    Transparent = True
  end
  object lbl4: TLabel
    Left = 24
    Top = 366
    Width = 182
    Height = 27
    Alignment = taRightJustify
    AutoSize = False
    Caption = 'Net weight:'
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -27
    Font.Name = 'Courier New'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object lbl6: TLabel
    Left = 16
    Top = 409
    Width = 190
    Height = 27
    Alignment = taRightJustify
    AutoSize = False
    Caption = 'Tare:'
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -27
    Font.Name = 'Courier New'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object lbl5: TLabel
    Left = 221
    Top = 409
    Width = 209
    Height = 27
    AutoSize = False
    Caption = '0.00'
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -27
    Font.Name = 'Courier New'
    Font.Style = [fsBold]
    ParentFont = False
    Transparent = True
  end
  object lbl8: TLabel
    Left = 0
    Top = 454
    Width = 206
    Height = 27
    Alignment = taRightJustify
    AutoSize = False
    Caption = 'Gross weight:'
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -27
    Font.Name = 'Courier New'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object lbl7: TLabel
    Left = 221
    Top = 454
    Width = 209
    Height = 27
    AutoSize = False
    Caption = '0.00'
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -27
    Font.Name = 'Courier New'
    Font.Style = [fsBold]
    ParentFont = False
    Transparent = True
  end
  object Label1: TLabel
    Left = 200
    Top = 303
    Width = 9
    Height = 23
    Alignment = taRightJustify
    AutoSize = False
    Caption = 'g'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clBlack
    Font.Height = -16
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object cbb2: TComboBox
    Left = 190
    Top = 37
    Width = 83
    Height = 21
    ItemIndex = 0
    TabOrder = 3
    Text = '9600'
    Items.Strings = (
      '9600'
      '19200'
      '38400'
      '56700'
      '115200')
  end
  object cbb1: TComboBox
    Left = 190
    Top = 13
    Width = 83
    Height = 21
    TabOrder = 0
    Text = 'COM1'
    Items.Strings = (
      'COM1'
      'COM2'
      'COM3'
      'COM4'
      'COM5'
      'COM6'
      'COM7'
      'COM8'
      'COM9'
      'COM10')
  end
  object btn1: TButton
    Left = 280
    Top = 24
    Width = 129
    Height = 25
    Caption = 'Open'
    TabOrder = 1
    OnClick = btn1Click
  end
  object btn2: TButton
    Left = 422
    Top = 24
    Width = 129
    Height = 25
    Caption = 'Close'
    TabOrder = 2
    OnClick = btn2Click
  end
  object weightStatus: TPanel
    Left = 280
    Top = 236
    Width = 113
    Height = 23
    BevelInner = bvLowered
    BevelOuter = bvNone
    TabOrder = 9
  end
  object flayPan: TPanel
    Left = 54
    Top = 236
    Width = 107
    Height = 23
    BevelInner = bvLowered
    BevelOuter = bvNone
    Caption = 'Tare'
    TabOrder = 7
  end
  object zeroPan: TPanel
    Left = 167
    Top = 236
    Width = 106
    Height = 23
    BevelInner = bvLowered
    BevelOuter = bvNone
    Caption = 'Zero'
    TabOrder = 8
  end
  object btnClear: TButton
    Left = 219
    Top = 205
    Width = 166
    Height = 25
    Caption = 'Zero'
    TabOrder = 6
    OnClick = btnClearClick
  end
  object btndeTare: TButton
    Left = 55
    Top = 205
    Width = 154
    Height = 25
    Caption = 'Tare'
    TabOrder = 5
    OnClick = btndeTareClick
  end
  object mmo1: TMemo
    Left = 448
    Top = 72
    Width = 289
    Height = 201
    TabOrder = 4
  end
  object stat1: TStatusBar
    Left = 0
    Top = 522
    Width = 760
    Height = 19
    Panels = <
      item
        Width = 100
      end
      item
        Width = 100
      end
      item
        Width = 100
      end
      item
        Width = 100
      end
      item
        Width = 100
      end
      item
        Width = 100
      end
      item
        Width = 100
      end
      item
        Width = 100
      end>
  end
  object Button1: TButton
    Left = 422
    Top = 301
    Width = 153
    Height = 25
    Caption = 'Weight(ACLAS gain again)'
    TabOrder = 10
    OnClick = Button1Click
  end
  object Edit1: TEdit
    Left = 57
    Top = 271
    Width = 154
    Height = 21
    TabOrder = 12
    Text = '0'
  end
  object Button6: TButton
    Left = 219
    Top = 263
    Width = 166
    Height = 32
    Caption = 'Read Tare Weight'
    TabOrder = 13
    OnClick = Button6Click
  end
  object Button7: TButton
    Left = 219
    Top = 302
    Width = 166
    Height = 25
    Caption = 'Beforehand  Tare'
    TabOrder = 14
    OnClick = Button7Click
  end
  object Edit2: TEdit
    Left = 57
    Top = 303
    Width = 140
    Height = 21
    TabOrder = 15
    Text = '0'
  end
end
