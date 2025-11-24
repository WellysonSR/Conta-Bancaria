unit uContaBancaria;

interface

uses
  System.SysUtils;

type
  TContaBancaria = class
  private
    FNumeroConta: string;
    FTitular: string;
    FSaldo: Double;
    function GetNumeroConta: string;
    function GetTitular: string;
    function GetSaldo: Double;
  public
    constructor Create(ANumeroConta: string; ATitular: string);
    procedure Depositar(const Valor: Double);
    function ValidarSaque(const Valor: Double): Boolean;
    function ObterSaldo(Valor: Double): Double;

    property NumeroConta: string read GetNumeroConta;
    property Titular: string read GetTitular;
    property Saldo: Double read GetSaldo;
  end;

implementation

constructor TContaBancaria.Create(ANumeroConta: string; ATitular: string);
begin
  FNumeroConta := ANumeroConta;
  FTitular := ATitular;
  FSaldo := 0.00;
end;

function TContaBancaria.GetNumeroConta: string;
begin
  Result := FNumeroConta;
end;

function TContaBancaria.GetTitular: string;
begin
  Result := FTitular;
end;

function TContaBancaria.GetSaldo: Double;
begin
  Result := FSaldo;
end;

procedure TContaBancaria.Depositar(const Valor: Double);
begin
  if Valor <= 0 then
    raise Exception.Create('O valor do depósito deve ser maior que zero.');

  FSaldo := FSaldo + Valor
end;

function TContaBancaria.ValidarSaque(const Valor: Double): Boolean;
begin
  Result := False;

  if Valor <= 0 then
    raise Exception.Create('O valor do saque deve ser maior que zero.');

  if Valor > FSaldo then
    raise Exception.Create('Saldo insuficiente para realizar o saque. Saldo atual: ' + FormatFloat('R$ 0.00', FSaldo));

  Result := True;
end;

function TContaBancaria.ObterSaldo(Valor: Double): Double;
begin
  FSaldo := FSaldo - Valor;

  Result := FSaldo;
end;

end.
