object TelaPrincipal: TTelaPrincipal
  Left = 0
  Top = 0
  Caption = 'Controle de Contas'
  ClientHeight = 424
  ClientWidth = 689
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  OnClick = btnExibirSaldoClick
  TextHeight = 15
  object lblConta: TLabel
    Left = 48
    Top = 32
    Width = 35
    Height = 15
    Caption = 'Conta:'
  end
  object lblTitular: TLabel
    Left = 48
    Top = 91
    Width = 34
    Height = 15
    Caption = 'Titular'
  end
  object lblValor: TLabel
    Left = 46
    Top = 216
    Width = 77
    Height = 15
    Caption = 'Valor da Conta'
  end
  object lblSaldoMostrar: TLabel
    Left = 240
    Top = 163
    Width = 165
    Height = 25
    Caption = 'Saldo Atual: R$ 0,00'
    Color = clBlue
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -19
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentColor = False
    ParentFont = False
  end
  object lblMensagem: TLabel
    Left = 240
    Top = 211
    Width = 165
    Height = 17
    Color = clRed
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentColor = False
    ParentFont = False
  end
  object edtNumeroConta: TEdit
    Left = 48
    Top = 53
    Width = 121
    Height = 23
    Hint = 'N'#250'mero da Conta'
    TabOrder = 0
  end
  object edtTitular: TEdit
    Left = 48
    Top = 120
    Width = 121
    Height = 23
    Hint = 'Nome do Titular'
    TabOrder = 1
  end
  object edtValor: TEdit
    Left = 46
    Top = 245
    Width = 121
    Height = 23
    Hint = 'Valor (Dep'#243'sito/Saque)'
    Enabled = False
    TabOrder = 2
  end
  object btnSacar: TButton
    Left = 46
    Top = 329
    Width = 123
    Height = 25
    Caption = 'Sacar'
    Enabled = False
    TabOrder = 3
    OnClick = btnSacarClick
  end
  object btnExibirSaldo: TButton
    Left = 46
    Top = 376
    Width = 121
    Height = 25
    Caption = 'Exibir Saldo'
    Enabled = False
    TabOrder = 4
    OnClick = btnExibirSaldoClick
  end
  object btnCriarConta: TButton
    Left = 48
    Top = 164
    Width = 121
    Height = 25
    Caption = 'Criar Conta'
    TabOrder = 5
    OnClick = btnCriarContaClick
  end
  object btnDepositar: TButton
    Left = 46
    Top = 281
    Width = 123
    Height = 25
    Caption = 'Depositar'
    Enabled = False
    TabOrder = 6
    OnClick = btnDepositarClick
  end
end
