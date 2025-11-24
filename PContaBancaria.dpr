program PContaBancaria;

uses
  Vcl.Forms,
  uPrincipal in 'uPrincipal.pas' {Form1},
  uContaBancaria in 'uContaBancaria.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TForm1, Form1);
  Application.Run;
end.
