unit uSmoke;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ExtCtrls, StdCtrls, Buttons;

type
  TfrmAviso = class(TForm)
    tmrIntervalo: TTimer;
    cmdAciona: TBitBtn;
    cmdFinaliza: TBitBtn;
    Image1: TImage;
    Image2: TImage;
    lbl: TLabel;
    procedure FormCreate(Sender: TObject);
    procedure tmrIntervaloTimer(Sender: TObject);
    procedure cmdAcionaClick(Sender: TObject);
    procedure cmdFinalizaClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure cmdFinalizaMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure cmdAcionaMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
  private

    { Private declarations }
  public
    { Public declarations }
  end;
  function sndPlaySound(lpszSoundName: String; uFlags: LongInt): LongInt; stdcall;
    external 'winmm.dll' name 'sndPlaySoundA';
var
  frmAviso:              TfrmAviso;
  NumTresDias, Segundos: LongInt;

implementation

{$R *.DFM}

procedure TfrmAviso.FormCreate(Sender: TObject);
begin
     NumTresDias := trunc((date() - strtodate('2/8/2000'))/3);
end;

procedure TfrmAviso.tmrIntervaloTimer(Sender: TObject);
begin
     Segundos := Segundos + 1;
     if Segundos >= (2700 + (NumTresDias * 60)) then
     begin
          Segundos := 0;
          randomize;
          sndplaysound(inttostr(random(3)+1)+'.wav',0);
          if frmaviso.Visible = false then
             frmaviso.Show;
     end;
end;

procedure TfrmAviso.cmdAcionaClick(Sender: TObject);
begin
     frmaviso.Visible := false;
end;


procedure TfrmAviso.cmdFinalizaClick(Sender: TObject);
begin
     frmaviso.Close;
end;

procedure TfrmAviso.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
     If messagebox(handle,pchar('Finalizar'),
        pchar('Deseja realmente finalizar?'),mb_yesno + mb_iconquestion) = id_no then
        canclose := false
     else
         halt;
end;

procedure TfrmAviso.cmdFinalizaMouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
     sndplaysound('Botao.wav',0);
end;

procedure TfrmAviso.cmdAcionaMouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
     sndplaysound('Botao.wav',0);
end;

end.
