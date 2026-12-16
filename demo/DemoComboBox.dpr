program DemoComboBox;

uses
  System.Classes,
  System.SysUtils,
  Winapi.Windows,
  Winapi.Messages,
  Vcl.Forms,
  Vcl.Controls,
  Vcl.Graphics,
  Vcl.StdCtrls,
  Vcl.ExtCtrls,
  Vcl.Imaging.pngimage,
  FluiComboBox4D in '..\src\FluiComboBox4D.pas';

const
  GOOGLE_SANS_FILE = 'GoogleSans-VariableFont_GRAD,opsz,wght.ttf';

function FindAsset(const ASubDir, AFile: string): string;
var
  LBase: string;
  I: Integer;
begin
  LBase := ExtractFilePath(ParamStr(0));
  for I := 0 to 3 do
  begin
    Result := ExpandFileName(LBase + ASubDir + '\' + AFile);
    if FileExists(Result) then Exit;
    LBase := LBase + '..\';
  end;
  Result := '';
end;

procedure RegisterGoogleSans;
var
  LPath: string;
begin
  LPath := FindAsset('fonts-style', GOOGLE_SANS_FILE);
  if LPath <> '' then
    AddFontResourceEx(PChar(LPath), FR_PRIVATE, nil);
end;

procedure BuildHeader(AForm: TForm; const AName: string);
var
  LImg: TImage;
  LLabel: TLabel;
  LPath: string;
begin
  LImg := TImage.Create(AForm);
  LImg.Parent := AForm;
  LImg.SetBounds(20, 8, 179, 74);
  LImg.Center := True;
  LImg.Proportional := True;
  LPath := FindAsset('assets', 'FLUI-logo.png');
  if LPath <> '' then
    LImg.Picture.LoadFromFile(LPath);

  LLabel := TLabel.Create(AForm);
  LLabel.Parent := AForm;
  LLabel.SetBounds(208, 14, 400, 34);
  LLabel.Caption := AName;
  LLabel.Font.Size := 18;
  LLabel.Font.Style := [fsBold];
  LLabel.Font.Color := $00333333;

  LLabel := TLabel.Create(AForm);
  LLabel.Parent := AForm;
  LLabel.SetBounds(208, 54, 500, 20);
  LLabel.Caption := 'Demonstração interativa do componente';
  LLabel.Font.Size := 10;
  LLabel.Font.Color := $00808080;
end;

function MakeTitle(AForm: TForm; const AText: string; X, Y: Integer): TLabel;
begin
  Result := TLabel.Create(AForm);
  Result.Parent := AForm;
  Result.SetBounds(X, Y, 300, 22);
  Result.Caption := AText;
  Result.Font.Size := 11;
  Result.Font.Style := [fsBold];
  Result.Font.Color := $00333333;
end;

type
  TFormDemo = class(TForm)
  private
    FStatus: TLabel;
    FCombo: TFluiComboBox4D;
    procedure Selected(Sender: TObject);
    procedure FormShown(Sender: TObject);
    procedure OpenTimer(Sender: TObject);
  public
    constructor Create(AOwner: TComponent); override;
  end;

function MakeIcon(ASearch: Boolean): Vcl.Graphics.TBitmap;
begin
  Result := Vcl.Graphics.TBitmap.Create;
  Result.SetSize(16, 16);
  Result.Canvas.Brush.Color := clWhite;
  Result.Canvas.FillRect(Rect(0, 0, 16, 16));
  Result.Canvas.Pen.Color := $00808080;
  Result.Canvas.Pen.Width := 2;
  if ASearch then
  begin
    Result.Canvas.Brush.Style := bsClear;
    Result.Canvas.Ellipse(2, 2, 11, 11);
    Result.Canvas.MoveTo(10, 10);
    Result.Canvas.LineTo(14, 14);
  end
  else
  begin
    Result.Canvas.MoveTo(3, 6);
    Result.Canvas.LineTo(8, 11);
    Result.Canvas.LineTo(13, 6);
  end;
  Result.Transparent := True;
  Result.TransparentColor := clWhite;
end;

constructor TFormDemo.Create(AOwner: TComponent);
const
  TOP = 110;

  function Add(X, Y: Integer; const APlaceholder: string): TFluiComboBox4D;
  begin
    Result := TFluiComboBox4D.Create(Self);
    Result.Parent := Self;
    Result.SetBounds(X, Y, 260, 38);
    Result.Placeholder := APlaceholder;
    Result.Font.Size := 10;
    Result.Items.CommaText :=
      'Brasil,Argentina,Chile,Colômbia,Uruguai,Paraguai,Peru,Portugal';
    Result.IconDropdown.Picture.Graphic := MakeIcon(False);
    Result.IconSearch.Picture.Graphic := MakeIcon(True);
    Result.OnSelect := Selected;
  end;

var
  C: TFluiComboBox4D;
begin
  inherited CreateNew(AOwner);
  Caption := 'FluiComboBox4D - Demo Interativa';
  ClientWidth := 640;
  ClientHeight := 540;
  Color := clWhite;
  Position := poScreenCenter;
  Font.Name := 'Google Sans';
  Font.Size := 10;

  BuildHeader(Self, 'FluiComboBox4D');

  MakeTitle(Self, 'Padrão (com busca)', 30, TOP);
  FCombo := Add(30, TOP + 32, 'Selecione um país');

  MakeTitle(Self, 'Personalizado', 340, TOP);
  C := Add(340, TOP + 32, 'Escolha o tamanho');
  C.Rounding := 19;
  C.BorderColor := $00FF8000;
  C.Items.Clear;
  C.Items.CommaText := 'Pequeno,Médio,Grande';
  C.ItemIndex := 1;

  MakeTitle(Self, 'Com item selecionado', 340, TOP + 100);
  C := Add(340, TOP + 132, 'Selecione um país');
  C.ItemIndex := 0;
  C.BorderColor := $00C0409A;

  FStatus := TLabel.Create(Self);
  FStatus.Parent := Self;
  FStatus.SetBounds(30, 500, 580, 20);
  FStatus.Font.Size := 10;
  FStatus.Font.Color := $00808080;
  FStatus.Caption := 'Evento OnSelect: escolha um item';
  OnShow := FormShown;
end;

procedure TFormDemo.Selected(Sender: TObject);
begin
  with TFluiComboBox4D(Sender) do
    if ItemIndex >= 0 then
      FStatus.Caption := 'Evento OnSelect: ' + Items[ItemIndex];
end;

procedure TFormDemo.FormShown(Sender: TObject);
begin
  // modo captura: abre o dropdown do primeiro combo
  if FindCmdLineSwitch('open') then
    with TTimer.Create(Self) do
    begin
      Interval := 700;
      OnTimer := OpenTimer;
    end;
end;

procedure TFormDemo.OpenTimer(Sender: TObject);
begin
  TTimer(Sender).Enabled := False;
  FCombo.SetFocus;
  FCombo.Perform(WM_LBUTTONDOWN, MK_LBUTTON, MakeLong(20, 15));
end;

var
  F: TFormDemo;
begin
  RegisterGoogleSans;
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.Title := 'FluiComboBox4D - Demo Interativa';
  Application.CreateForm(TFormDemo, F);
  Application.Run;
end.
