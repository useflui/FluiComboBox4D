program DemoComboBox;

uses
  System.Classes,
  System.SysUtils,
  System.UITypes,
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
  FLUI_FR_PRIVATE  = $10;

function FindAsset(const ASubDir, AFile: string): string;
var
  LBase: string;
  I: Integer;
begin
  LBase := ExtractFilePath(ParamStr(0));
  for I := 0 to 3 do
  begin
    Result := ExpandFileName(LBase + ASubDir + '\' + AFile);
    if FileExists(Result) then
      Exit;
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
    AddFontResourceEx(PChar(LPath), FLUI_FR_PRIVATE, nil);
end;

procedure BuildHeader(AForm: TForm; const AName: string);
var
  LImg: TImage;
  LLabel: TLabel;
  LPath: string;
begin
  LImg := TImage.Create(AForm);
  LImg.Parent := AForm;
  LImg.SetBounds(24, 10, 179, 74);
  LImg.Center := True;
  LImg.Proportional := True;
  LPath := FindAsset('assets', 'FLUI-logo.png');
  if LPath <> '' then
    LImg.Picture.LoadFromFile(LPath);

  LLabel := TLabel.Create(AForm);
  LLabel.Parent := AForm;
  LLabel.SetBounds(216, 16, 480, 34);
  LLabel.Caption := AName;
  LLabel.Font.Size := 18;
  LLabel.Font.Style := [fsBold];
  LLabel.Font.Color := $001B1818;

  LLabel := TLabel.Create(AForm);
  LLabel.Parent := AForm;
  LLabel.SetBounds(216, 54, 540, 20);
  LLabel.Caption := 'Demonstração interativa — Seleção Única, Bordas Arredondadas e Multi-Seleção com Chips';
  LLabel.Font.Size := 10;
  LLabel.Font.Color := $007A7171;
end;

function MakeTitle(AParent: TWinControl; const AText: string; X, Y: Integer): TLabel;
begin
  Result := TLabel.Create(AParent);
  Result.Parent := AParent;
  Result.SetBounds(X, Y, 360, 20);
  Result.Caption := AText;
  Result.Font.Size := 10;
  Result.Font.Style := [fsBold];
  Result.Font.Color := $001B1818;
end;

function MakeHint(AParent: TWinControl; const AText: string; X, Y: Integer): TLabel;
begin
  Result := TLabel.Create(AParent);
  Result.Parent := AParent;
  Result.SetBounds(X, Y, 360, 18);
  Result.Caption := AText;
  Result.Font.Size := 8;
  Result.Font.Color := $007A7171;
end;

type
  TFormDemo = class(TForm)
  private
    FStatus: TLabel;
    FComboSingle: TFluiComboBox4D;
    FComboMulti: TFluiComboBox4D;
    FComboPill: TFluiComboBox4D;
    FComboCompact: TFluiComboBox4D;
    procedure HandleSelect(Sender: TObject);
    procedure HandleItemAdd(Sender: TObject; const AItem: string);
    procedure HandleItemRemove(Sender: TObject; const AItem: string);
    procedure HandleItemCreate(Sender: TObject; const AItem: string);
    procedure HandleAddCustomClick(Sender: TObject);
    procedure HandleClearMultiClick(Sender: TObject);
    procedure FormShown(Sender: TObject);
    procedure OpenTimer(Sender: TObject);
  public
    constructor Create(AOwner: TComponent); override;
  end;

constructor TFormDemo.Create(AOwner: TComponent);
var
  LCardLeft, LCardRight: TPanel;
  LBtnAdd, LBtnClear: TButton;
begin
  inherited CreateNew(AOwner);
  Caption := 'FluiComboBox4D - Demonstração Interativa';
  ClientWidth := 860;
  ClientHeight := 580;
  Color := $00F8F8F8;
  DoubleBuffered := True;
  Position := poScreenCenter;
  Font.Name := 'Google Sans';
  Font.Size := 10;

  BuildHeader(Self, 'FluiComboBox4D');

  // Card Esquerdo: Seleção Única + Variantes de Bordas Arredondadas
  LCardLeft := TPanel.Create(Self);
  LCardLeft.Parent := Self;
  LCardLeft.SetBounds(24, 96, 396, 424);
  LCardLeft.Color := clWhite;
  LCardLeft.ParentBackground := False;
  LCardLeft.BevelOuter := bvNone;
  LCardLeft.BevelKind := bkFlat;

  MakeTitle(LCardLeft, 'Seleção Única (com busca e criação)', 20, 18);
  MakeHint(LCardLeft, 'Bordas GDI+ anti-aliased com focus ring suave e seta vetorial', 20, 38);
  FComboSingle := TFluiComboBox4D.Create(Self);
  FComboSingle.Parent := LCardLeft;
  FComboSingle.SetBounds(20, 62, 352, 40);
  FComboSingle.Placeholder := 'Selecione um país...';
  FComboSingle.SearchPlaceholder := 'Buscar ou adicionar país...';
  FComboSingle.Rounding := 8;
  FComboSingle.PopupRounding := 10;
  FComboSingle.Items.CommaText :=
    'Brasil,Argentina,Chile,Colômbia,Uruguai,Paraguai,Peru,Portugal';
  FComboSingle.ItemIndex := 0;
  FComboSingle.OnSelect := HandleSelect;

  MakeTitle(LCardLeft, 'Formato Pílula (Rounding = 20)', 20, 124);
  MakeHint(LCardLeft, 'Cantos perfeitamente arredondados sem artefatos externos', 20, 144);
  FComboPill := TFluiComboBox4D.Create(Self);
  FComboPill.Parent := LCardLeft;
  FComboPill.SetBounds(20, 168, 352, 40);
  FComboPill.Placeholder := 'Escolha o tamanho...';
  FComboPill.Rounding := 20;
  FComboPill.BorderColor := $00EB6325;
  FComboPill.FocusedColor := $00EB6325;
  FComboPill.Items.StrictDelimiter := True;
  FComboPill.Items.Delimiter := ',';
  FComboPill.Items.DelimitedText := 'Pequeno,Médio,Grande,Extra Grande';
  FComboPill.ItemIndex := 1;
  FComboPill.OnSelect := HandleSelect;

  MakeTitle(LCardLeft, 'Multi-Seleção Compacta (linha única +N)', 20, 232);
  MakeHint(LCardLeft, 'AutoGrowHeight = False colapsa itens excedentes em "+N"', 20, 252);
  FComboCompact := TFluiComboBox4D.Create(Self);
  FComboCompact.Parent := LCardLeft;
  FComboCompact.SetBounds(20, 276, 352, 40);
  FComboCompact.SelectionMode := csmMultiple;
  FComboCompact.AutoGrowHeight := False;
  FComboCompact.Rounding := 10;
  FComboCompact.ChipColor := $00E5FAD1;
  FComboCompact.ChipTextColor := $00465F06;
  FComboCompact.ChipBorderColor := $00A7F3D0;
  FComboCompact.Placeholder := 'Selecione categorias...';
  FComboCompact.Items.StrictDelimiter := True;
  FComboCompact.Items.Delimiter := ',';
  FComboCompact.Items.DelimitedText :=
    'Frontend,Backend,Delphi VCL,Banco de Dados,UI/UX,DevOps,Mobile';
  FComboCompact.AddSelectedItem('Delphi VCL');
  FComboCompact.AddSelectedItem('UI/UX');
  FComboCompact.AddSelectedItem('Backend');
  FComboCompact.AddSelectedItem('Frontend');
  FComboCompact.OnItemAdd := HandleItemAdd;
  FComboCompact.OnItemRemove := HandleItemRemove;
  FComboCompact.OnItemCreate := HandleItemCreate;

  // Card Direito: Multi-Seleção com Chips (Adicionar e Remover)
  LCardRight := TPanel.Create(Self);
  LCardRight.Parent := Self;
  LCardRight.SetBounds(438, 96, 398, 424);
  LCardRight.Color := clWhite;
  LCardRight.ParentBackground := False;
  LCardRight.BevelOuter := bvNone;
  LCardRight.BevelKind := bkFlat;

  MakeTitle(LCardRight, 'Multi-Seleção com Chips (Adicionar / Remover)', 20, 18);
  MakeHint(LCardRight, 'Clique no X do chip para remover ou digite na busca para criar', 20, 38);

  FComboMulti := TFluiComboBox4D.Create(Self);
  FComboMulti.Parent := LCardRight;
  FComboMulti.SetBounds(20, 64, 356, 40);
  FComboMulti.SelectionMode := csmMultiple;
  FComboMulti.AllowCreateItems := True;
  FComboMulti.AutoGrowHeight := True;
  FComboMulti.MinHeight := 42;
  FComboMulti.MaxHeight := 160;
  FComboMulti.Rounding := 10;
  FComboMulti.PopupRounding := 10;
  FComboMulti.Placeholder := 'Adicionar tecnologias...';
  FComboMulti.SearchPlaceholder := 'Filtrar ou digitar nova tag...';
  FComboMulti.Items.StrictDelimiter := True;
  FComboMulti.Items.Delimiter := ',';
  FComboMulti.Items.DelimitedText :=
    'Delphi,VCL,GDI+,Firebird,REST API,TypeScript,Design System,UI/UX';
  FComboMulti.AddSelectedItem('Delphi');
  FComboMulti.AddSelectedItem('VCL');
  FComboMulti.AddSelectedItem('GDI+');
  FComboMulti.AddSelectedItem('Design System');
  FComboMulti.OnItemAdd := HandleItemAdd;
  FComboMulti.OnItemRemove := HandleItemRemove;
  FComboMulti.OnItemCreate := HandleItemCreate;

  LBtnAdd := TButton.Create(Self);
  LBtnAdd.Parent := LCardRight;
  LBtnAdd.SetBounds(20, 368, 172, 34);
  LBtnAdd.Caption := '+ Adicionar "Firebird"';
  LBtnAdd.OnClick := HandleAddCustomClick;

  LBtnClear := TButton.Create(Self);
  LBtnClear.Parent := LCardRight;
  LBtnClear.SetBounds(204, 368, 172, 34);
  LBtnClear.Caption := 'Limpar Seleção';
  LBtnClear.OnClick := HandleClearMultiClick;

  FStatus := TLabel.Create(Self);
  FStatus.Parent := Self;
  FStatus.SetBounds(24, 536, 812, 24);
  FStatus.Font.Size := 10;
  FStatus.Font.Style := [fsBold];
  FStatus.Font.Color := $00EB6325;
  FStatus.Caption := 'Status: pronto — clique nos combos ou remova/adicione chips para testar.';

  OnShow := FormShown;
end;

procedure TFormDemo.HandleSelect(Sender: TObject);
var
  LCombo: TFluiComboBox4D;
begin
  LCombo := TFluiComboBox4D(Sender);
  FStatus.Caption := Format('OnSelect: "%s" (%d selecionado(s))',
    [LCombo.SelectedText, LCombo.SelectedCount]);
end;

procedure TFormDemo.HandleItemAdd(Sender: TObject; const AItem: string);
var
  LCombo: TFluiComboBox4D;
begin
  LCombo := TFluiComboBox4D(Sender);
  FStatus.Caption := Format('OnItemAdd: +"%s" | Total: %d [%s]',
    [AItem, LCombo.SelectedCount, LCombo.SelectedText]);
end;

procedure TFormDemo.HandleItemRemove(Sender: TObject; const AItem: string);
var
  LCombo: TFluiComboBox4D;
begin
  LCombo := TFluiComboBox4D(Sender);
  FStatus.Caption := Format('OnItemRemove: -"%s" | Restantes: %d [%s]',
    [AItem, LCombo.SelectedCount, LCombo.SelectedText]);
end;

procedure TFormDemo.HandleItemCreate(Sender: TObject; const AItem: string);
begin
  FStatus.Caption := Format('OnItemCreate: novo item "%s" criado e adicionado!', [AItem]);
end;

procedure TFormDemo.HandleAddCustomClick(Sender: TObject);
begin
  if not FComboMulti.AddSelectedItem('Firebird') then
    FComboMulti.AddSelectedItem('Tag #' + IntToStr(FComboMulti.SelectedCount + 1));
end;

procedure TFormDemo.HandleClearMultiClick(Sender: TObject);
begin
  FComboMulti.ClearSelection;
  FStatus.Caption := 'Seleção múltipla limpa.';
end;

procedure TFormDemo.FormShown(Sender: TObject);
begin
  if FindCmdLineSwitch('open') then
    with TTimer.Create(Self) do
    begin
      Interval := 600;
      OnTimer := OpenTimer;
    end;
end;

procedure TFormDemo.OpenTimer(Sender: TObject);
begin
  TTimer(Sender).Enabled := False;
  FComboMulti.SetFocus;
  FComboMulti.Perform(WM_LBUTTONDOWN, MK_LBUTTON, MakeLong(12, 12));
end;

var
  F: TFormDemo;
begin
  RegisterGoogleSans;
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.Title := 'FluiComboBox4D - Demonstração Interativa';
  Application.CreateForm(TFormDemo, F);
  Application.Run;
end.
