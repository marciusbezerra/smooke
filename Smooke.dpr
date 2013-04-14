program Smooke;

uses
  Forms,
  uSmoke in 'uSmoke.pas' {frmAviso};

{$R *.RES}

begin
  Application.Initialize;
  Application.Title := 'Controlador do cigarro';
  Application.CreateForm(TfrmAviso, frmAviso);
  Application.Run;
end.
