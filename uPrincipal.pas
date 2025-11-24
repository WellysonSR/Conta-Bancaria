unit uPrincipal;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs,
  Vcl.StdCtrls, UContaBancaria;


type
  TTelaPrincipal = class(TForm)
    edtTitular: TEdit;
    edtNumeroConta: TEdit;
    edtValor: TEdit;
    btnCriarConta: TButton;
    btnDepositar: TButton;
    btnSacar: TButton;
    lblMensagem: TLabel;
    lblSaldoMostrar: TLabel;
    btnExibirSaldo: TButton;
    procedure btnCriarContaClick(Sender: TObject);
    procedure btnDepositarClick(Sender: TObject);
    procedure btnSacarClick(Sender: TObject);
    procedure btnExibirSaldoClick(Sender: TObject);
  private
    Conta: TContaBancaria;
    procedure AtualizarInterface(const Mensagem: string);
    function ValidarValor(const AValorStr: string; out AValorDouble: Double): Boolean;
    function ObterValor: Double;
  public
  end;

var
  TelaPrincipal: TTelaPrincipal;

implementation

{$R *.dfm}

function TTelaPrincipal.ValidarValor(const AValorStr: string; out AValorDouble: Double): Boolean;
begin
  AValorDouble := 0.0;
  lblMensagem.Caption := '';
  Result := False;

  if not TryStrToFloat(AValorStr, AValorDouble) then
  begin
    lblMensagem.Caption := 'O valor deve ser numérico.';
    Exit;
  end;

  if AValorDouble <= 0 then
  begin
    lblMensagem.Caption := 'O valor deve ser maior que zero.';
    Exit;
  end;

  Result := True;
end;

procedure TTelaPrincipal.AtualizarInterface(const Mensagem: string);
begin
  if Assigned(Conta) then
    lblSaldoMostrar.Caption := 'Saldo Atual: ' + FormatFloat('R$ 0.00', Conta.Saldo)
  else
    lblSaldoMostrar.Caption := 'Saldo Atual: R$ 0.00';

  lblMensagem.Caption := Mensagem;
end;

procedure TTelaPrincipal.btnCriarContaClick(Sender: TObject);
begin
  try

    if (Trim(edtNumeroConta.Text) = '') or (Trim(edtTitular.Text) = '') then
    begin
      AtualizarInterface('Preencha o número da conta e o titular.');
      Exit;
    end;

    if Assigned(Conta) then
      FreeAndNil(Conta);

    Conta := TContaBancaria.Create(Trim(edtNumeroConta.Text), Trim(edtTitular.Text));

    btnDepositar.Enabled := True;
    btnSacar.Enabled := True;
    btnExibirSaldo.Enabled := True;
    edtValor.Enabled := True;
    btnCriarConta.Caption := 'Recriar Conta';

    AtualizarInterface(Format('Conta criada com sucesso para %s (%s)', [Conta.Titular, Conta.NumeroConta]));
  except
    on E: Exception do
      AtualizarInterface('Erro ao criar conta: ' + E.Message);
  end;
end;

procedure TTelaPrincipal.btnDepositarClick(Sender: TObject);
var
  Valor: Double;
begin
  if not Assigned(Conta) then
   Exit;

  if ValidarValor(edtValor.Text, Valor) then
  begin
    try
      Conta.Depositar(Valor);
      AtualizarInterface(Format('Depósito de R$ %n realizado com sucesso.', [Valor]));
    except
      on E: Exception do
        AtualizarInterface('Erro no depósito: ' + E.Message);
    end;
  end;
end;

procedure TTelaPrincipal.btnSacarClick(Sender: TObject);
var
  Valor: Double;
begin
  if not Assigned(Conta) then
    Exit;

  if ValidarValor(edtValor.Text, Valor) then
  begin
    try
      if Conta.ValidarSaque(Valor) then
        AtualizarInterface(Format('Saque de R$ %n realizado com sucesso.', [Valor]))
      else
        AtualizarInterface('Erro: Não foi possível realizar o saque.');
    except
      on E: Exception do
        AtualizarInterface('Erro no saque: ' + E.Message);
    end;
  end;
end;

procedure TTelaPrincipal.btnExibirSaldoClick(Sender: TObject);
begin
  if not Assigned(Conta) then Exit;

  AtualizarInterface(Format('O saldo atual é R$ %n.', [Conta.ObterSaldo(ObterValor())]));
end;

function TTelaPrincipal.ObterValor: Double;
begin
  Result := StrToFloatDef(edtValor.Text, 0);
end;


end.
