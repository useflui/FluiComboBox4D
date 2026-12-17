unit FluiComboBox4D;

interface

uses
  System.SysUtils, System.Classes, System.Math, System.Types, System.UITypes,
  Vcl.Controls, Vcl.StdCtrls, Vcl.Graphics, Vcl.ExtCtrls, Vcl.Forms,
  Winapi.Windows, Winapi.Messages, Winapi.ActiveX, Winapi.GDIPOBJ, Winapi.GDIPAPI,
  Vcl.Imaging.pngimage, Vcl.Imaging.jpeg;

type
  TFluiComboBox4D = class;

  TFluiCorner = (cpTopLeft, cpTopRight, cpBottomRight, cpBottomLeft);
  TFluiCorners = set of TFluiCorner;

  TFluiIconScaleMode = (smNormal, smStretch, smProportional);

  TFluiComboSelectionMode = (csmSingle, csmMultiple);

  TFluiComboItemEvent = procedure(Sender: TObject; const AItem: string) of object;

  TFluiChipHitInfo = record
    ItemText: string;
    ChipRect: TRect;
    CloseRect: TRect;
  end;

  // Helper class for Image Icons
  TFluiComboBoxIcon = class(TPersistent)
  private
    FOwner: TFluiComboBox4D;
    FPicture: TPicture;
    FVisible: Boolean;
    FScaleMode: TFluiIconScaleMode;
    procedure SetPicture(const Value: TPicture);
    procedure SetVisible(const Value: Boolean);
    procedure SetScaleMode(const Value: TFluiIconScaleMode);
    procedure PictureChanged(Sender: TObject);
  protected
    function GetOwner: TPersistent; override;
  public
    constructor Create(AOwner: TFluiComboBox4D);
    destructor Destroy; override;
    procedure Assign(Source: TPersistent); override;
  published
    property Picture: TPicture read FPicture write SetPicture;
    property Visible: Boolean read FVisible write SetVisible default True;
    property ScaleMode: TFluiIconScaleMode read FScaleMode write SetScaleMode
      default smProportional;
  end;

  // The Popup Form (The Dropdown part)
  TFluiComboPopup = class(TCustomForm)
  private
    FComboBox: TFluiComboBox4D;
    FList: TListBox;
    FSearchEdit: TEdit;
    FSearchPanel: TPanel;
    FSearchIconBox: TPaintBox;
    FHoverIndex: Integer;
    FHasCreateOption: Boolean;
    FCreateCandidate: string;
    procedure ListDrawItem(Control: TWinControl; Index: Integer; Rect: TRect;
      State: TOwnerDrawState);
    procedure ListMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
    procedure ListMouseLeave(Sender: TObject);
    procedure ListClick(Sender: TObject);
    procedure ListKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure SearchChange(Sender: TObject);
    procedure SearchKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure SearchIconBoxPaint(Sender: TObject);
    procedure SearchPanelPaint(Sender: TObject);
    procedure ApplyWindowRegion;
    procedure ExecuteItemAt(AIndex: Integer);
    procedure WMActivate(var Message: TWMActivate); message WM_ACTIVATE;
    procedure WMEraseBkgnd(var Message: TWMEraseBkgnd); message WM_ERASEBKGND;
    procedure CMDeactivate(var Message: TMessage); message CM_DEACTIVATE;
  protected
    procedure CreateParams(var Params: TCreateParams); override;
    procedure Paint; override;
    procedure Resize; override;
  public
    constructor CreatePopup(AOwner: TFluiComboBox4D);
    procedure UpdateItems;
    procedure CalculateHeight;
  end;

  TFluiComboBox4D = class(TCustomControl)
  private
    FItems: TStrings;
    FSelectedItems: TStrings;
    FItemIndex: Integer;
    FSelectionMode: TFluiComboSelectionMode;
    FAllowCreateItems: Boolean;
    FShowSearch: Boolean;
    FShowClearButton: Boolean;
    FShowFocusRing: Boolean;
    FAutoGrowHeight: Boolean;
    FMinHeight: Integer;
    FMaxHeight: Integer;
    FMaxSelections: Integer;
    FRounding: Integer;
    FPopupRounding: Integer;
    FCorners: TFluiCorners;
    FPlaceholder: string;
    FSearchPlaceholder: string;
    FBorderColor: TColor;
    FHoverBorderColor: TColor;
    FBorderWidth: Single;
    FFocusedColor: TColor;
    FBackgroundColor: TColor;
    FDisabledColor: TColor;
    FHoverColor: TColor;

    // Chip Colors (csmMultiple)
    FChipColor: TColor;
    FChipTextColor: TColor;
    FChipBorderColor: TColor;
    FChipRounding: Integer;

    // Popup Custom Colors
    FPopupBackgroundColor: TColor;
    FPopupBorderColor: TColor;
    FPopupItemHoverColor: TColor;
    FPopupSearchColor: TColor;

    FIconDropdown: TFluiComboBoxIcon;
    FIconSearch: TFluiComboBoxIcon;
    FPopup: TFluiComboPopup;
    FDropDownCount: Integer;
    FIsHovered: Boolean;
    FIsFocused: Boolean;
    FClosedTick: Cardinal;
    FChipHits: TArray<TFluiChipHitInfo>;
    FHoveredChipCloseIdx: Integer;
    FClearBtnRect: TRect;
    FClearBtnHovered: Boolean;

    FOnChange: TNotifyEvent;
    FOnSelect: TNotifyEvent;
    FOnItemAdd: TFluiComboItemEvent;
    FOnItemRemove: TFluiComboItemEvent;
    FOnItemCreate: TFluiComboItemEvent;

    procedure SetItems(const Value: TStrings);
    procedure SetSelectedItems(const Value: TStrings);
    procedure SetItemIndex(const Value: Integer);
    procedure SetSelectionMode(const Value: TFluiComboSelectionMode);
    procedure SetAllowCreateItems(const Value: Boolean);
    procedure SetShowSearch(const Value: Boolean);
    procedure SetShowClearButton(const Value: Boolean);
    procedure SetShowFocusRing(const Value: Boolean);
    procedure SetAutoGrowHeight(const Value: Boolean);
    procedure SetMinHeight(const Value: Integer);
    procedure SetMaxHeight(const Value: Integer);
    procedure SetMaxSelections(const Value: Integer);
    procedure SetRounding(const Value: Integer);
    procedure SetPopupRounding(const Value: Integer);
    procedure SetDropDownCount(const Value: Integer);
    procedure SetCorners(const Value: TFluiCorners);
    procedure SetPlaceholder(const Value: string);
    procedure SetSearchPlaceholder(const Value: string);
    procedure SetBorderColor(const Value: TColor);
    procedure SetHoverBorderColor(const Value: TColor);
    procedure SetBorderWidth(const Value: Single);
    procedure SetFocusedColor(const Value: TColor);
    procedure SetBackgroundColor(const Value: TColor);
    procedure SetDisabledColor(const Value: TColor);
    procedure SetHoverColor(const Value: TColor);
    procedure SetChipColor(const Value: TColor);
    procedure SetChipTextColor(const Value: TColor);
    procedure SetChipBorderColor(const Value: TColor);
    procedure SetChipRounding(const Value: Integer);
    procedure SetIconDropdown(const Value: TFluiComboBoxIcon);
    procedure SetIconSearch(const Value: TFluiComboBoxIcon);

    // Popup Color Setters
    procedure SetPopupBackgroundColor(const Value: TColor);
    procedure SetPopupBorderColor(const Value: TColor);
    procedure SetPopupItemHoverColor(const Value: TColor);
    procedure SetPopupSearchColor(const Value: TColor);

    function GetSelectedText: string;
    function GetSelectedCount: Integer;
    function GetParentSurfaceColor: TColor;
    function IsClearButtonVisible: Boolean;
    procedure RecalcAutoHeight;
    procedure UpdateLayout;
    procedure ItemsChanged(Sender: TObject);
    procedure SelectedItemsChanged(Sender: TObject);
    procedure OpenPopup;
    procedure ClosePopup;
    function GetGDIColor(AColor: TColor; AAlpha: Byte = 255): TGPColor;
    procedure BuildPath(APath: TGPGraphicsPath; ARect: TGPRectF; ARadius: Single;
      ACorners: TFluiCorners);
    procedure DrawPictureGDIPlus(AGraphics: TGPGraphics; APicture: TPicture;
      const ARect: TRect);
    procedure DrawChevron(AGraphics: TGPGraphics; const ARect: TRect;
      AOpen: Boolean; AColor: TColor);
    procedure DrawClearButton(AGraphics: TGPGraphics; const ARect: TRect);
    procedure DrawMultiSelectChips(AGraphics: TGPGraphics; const AContentRect: TRect);
    procedure CMMouseEnter(var Message: TMessage); message CM_MOUSEENTER;
    procedure CMMouseLeave(var Message: TMessage); message CM_MOUSELEAVE;
    procedure WMSetFocus(var Message: TWMSetFocus); message WM_SETFOCUS;
    procedure WMKillFocus(var Message: TWMKillFocus); message WM_KILLFOCUS;
    procedure WMEraseBkgnd(var Message: TWMEraseBkgnd); message WM_ERASEBKGND;
  protected
    procedure Paint; override;
    procedure Resize; override;
    procedure Loaded; override;
    procedure CreateWnd; override;
    procedure MouseMove(Shift: TShiftState; X, Y: Integer); override;
    procedure MouseDown(Button: TMouseButton; Shift: TShiftState; X, Y: Integer); override;
    procedure KeyDown(var Key: Word; Shift: TShiftState); override;
    procedure CMFontChanged(var Message: TMessage); message CM_FONTCHANGED;
    procedure CMEnabledChanged(var Message: TMessage); message CM_ENABLEDCHANGED;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    function IsPopupOpen: Boolean;
    function IsItemSelected(const AItem: string): Boolean;
    function AddSelectedItem(const AItem: string): Boolean;
    function RemoveSelectedItem(const AItem: string): Boolean;
    procedure ToggleSelectedItem(const AItem: string);
    procedure ClearSelection;
    property SelectedText: string read GetSelectedText;
    property SelectedCount: Integer read GetSelectedCount;
  published
    property Items: TStrings read FItems write SetItems;
    property SelectedItems: TStrings read FSelectedItems write SetSelectedItems;
    property ItemIndex: Integer read FItemIndex write SetItemIndex default -1;
    property SelectionMode: TFluiComboSelectionMode read FSelectionMode
      write SetSelectionMode default csmSingle;
    property AllowCreateItems: Boolean read FAllowCreateItems
      write SetAllowCreateItems default True;
    property ShowSearch: Boolean read FShowSearch write SetShowSearch default True;
    property ShowClearButton: Boolean read FShowClearButton
      write SetShowClearButton default True;
    property ShowFocusRing: Boolean read FShowFocusRing
      write SetShowFocusRing default True;
    property AutoGrowHeight: Boolean read FAutoGrowHeight
      write SetAutoGrowHeight default True;
    property MinHeight: Integer read FMinHeight write SetMinHeight default 38;
    property MaxHeight: Integer read FMaxHeight write SetMaxHeight default 120;
    property MaxSelections: Integer read FMaxSelections write SetMaxSelections default 0;
    property DropDownCount: Integer read FDropDownCount write SetDropDownCount default 8;
    property Placeholder: string read FPlaceholder write SetPlaceholder;
    property SearchPlaceholder: string read FSearchPlaceholder write SetSearchPlaceholder;
    property Rounding: Integer read FRounding write SetRounding default 8;
    property PopupRounding: Integer read FPopupRounding write SetPopupRounding default 8;
    property Corners: TFluiCorners read FCorners write SetCorners
      default [cpTopLeft, cpTopRight, cpBottomRight, cpBottomLeft];
    property BorderColor: TColor read FBorderColor write SetBorderColor default $00E7E4E4;
    property HoverBorderColor: TColor read FHoverBorderColor
      write SetHoverBorderColor default $00AAA1A1;
    property BorderWidth: Single read FBorderWidth write SetBorderWidth;
    property FocusedColor: TColor read FFocusedColor write SetFocusedColor default $00EB6325;
    property BackgroundColor: TColor read FBackgroundColor
      write SetBackgroundColor default clWhite;
    property DisabledColor: TColor read FDisabledColor
      write SetDisabledColor default $00F5F4F4;
    property HoverColor: TColor read FHoverColor write SetHoverColor default $00FAFAFA;

    // Chip Style (csmMultiple)
    property ChipColor: TColor read FChipColor write SetChipColor default $00FFF6EF;
    property ChipTextColor: TColor read FChipTextColor
      write SetChipTextColor default $00EB6325;
    property ChipBorderColor: TColor read FChipBorderColor
      write SetChipBorderColor default $00FBD9BF;
    property ChipRounding: Integer read FChipRounding write SetChipRounding default 6;

    // Popup Colors
    property PopupBackgroundColor: TColor read FPopupBackgroundColor
      write SetPopupBackgroundColor default clWhite;
    property PopupBorderColor: TColor read FPopupBorderColor
      write SetPopupBorderColor default $00E7E4E4;
    property PopupItemHoverColor: TColor read FPopupItemHoverColor
      write SetPopupItemHoverColor default $00F5F4F4;
    property PopupSearchColor: TColor read FPopupSearchColor
      write SetPopupSearchColor default clWhite;

    property IconDropdown: TFluiComboBoxIcon read FIconDropdown write SetIconDropdown;
    property IconSearch: TFluiComboBoxIcon read FIconSearch write SetIconSearch;

    property OnChange: TNotifyEvent read FOnChange write FOnChange;
    property OnSelect: TNotifyEvent read FOnSelect write FOnSelect;
    property OnItemAdd: TFluiComboItemEvent read FOnItemAdd write FOnItemAdd;
    property OnItemRemove: TFluiComboItemEvent read FOnItemRemove write FOnItemRemove;
    property OnItemCreate: TFluiComboItemEvent read FOnItemCreate write FOnItemCreate;

    property Align;
    property Anchors;
    property Color;
    property DoubleBuffered default True;
    property Font;
    property ParentColor;
    property ParentFont;
    property Enabled;
    property Visible;
    property TabOrder;
    property TabStop default True;
  end;

procedure Register;

implementation

const
  EM_SETCUEBANNER = $1501;

type
  TControlColorCracker = class(TControl);

procedure Register;
begin
  RegisterComponents('FLUI', [TFluiComboBox4D]);
end;

{ TFluiComboBoxIcon }

constructor TFluiComboBoxIcon.Create(AOwner: TFluiComboBox4D);
begin
  inherited Create;
  FOwner := AOwner;
  FPicture := TPicture.Create;
  FPicture.OnChange := PictureChanged;
  FVisible := True;
  FScaleMode := smProportional;
end;

destructor TFluiComboBoxIcon.Destroy;
begin
  FPicture.Free;
  inherited Destroy;
end;

procedure TFluiComboBoxIcon.Assign(Source: TPersistent);
begin
  if Source is TFluiComboBoxIcon then
  begin
    FPicture.Assign(TFluiComboBoxIcon(Source).Picture);
    FVisible := TFluiComboBoxIcon(Source).Visible;
    FScaleMode := TFluiComboBoxIcon(Source).ScaleMode;
    PictureChanged(Self);
  end
  else
    inherited Assign(Source);
end;

function TFluiComboBoxIcon.GetOwner: TPersistent;
begin
  Result := FOwner;
end;

procedure TFluiComboBoxIcon.PictureChanged(Sender: TObject);
begin
  if Assigned(FOwner) then
    FOwner.Invalidate;
end;

procedure TFluiComboBoxIcon.SetPicture(const Value: TPicture);
begin
  FPicture.Assign(Value);
end;

procedure TFluiComboBoxIcon.SetScaleMode(const Value: TFluiIconScaleMode);
begin
  if FScaleMode <> Value then
  begin
    FScaleMode := Value;
    PictureChanged(Self);
  end;
end;

procedure TFluiComboBoxIcon.SetVisible(const Value: Boolean);
begin
  if FVisible <> Value then
  begin
    FVisible := Value;
    PictureChanged(Self);
  end;
end;

{ TFluiComboPopup }

type
  TPopupSearchPanel = class(TPanel)
  protected
    procedure Paint; override;
  public
    OnAfterPaint: TNotifyEvent;
  end;

procedure TPopupSearchPanel.Paint;
begin
  inherited Paint;
  if Assigned(OnAfterPaint) then
    OnAfterPaint(Self);
end;

constructor TFluiComboPopup.CreatePopup(AOwner: TFluiComboBox4D);
var
  LPanel: TPopupSearchPanel;
begin
  inherited CreateNew(nil);
  FComboBox := AOwner;
  FHoverIndex := -1;
  FHasCreateOption := False;
  FCreateCandidate := '';

  BorderStyle := bsNone;
  DoubleBuffered := True;
  Color := FComboBox.PopupBackgroundColor;
  // Padding interno de 2px garante que a borda arredondada GDI+ nunca seja coberta pelos filhos
  Padding.SetBounds(2, 2, 2, 2);

  LPanel := TPopupSearchPanel.Create(Self);
  LPanel.Parent := Self;
  LPanel.Align := alTop;
  LPanel.Height := 40;
  LPanel.BevelOuter := bvNone;
  LPanel.Padding.SetBounds(8, 8, 8, 9);
  LPanel.Color := FComboBox.PopupSearchColor;
  LPanel.ParentBackground := False;
  LPanel.DoubleBuffered := True;
  LPanel.OnAfterPaint := SearchPanelPaint;
  FSearchPanel := LPanel;

  FSearchIconBox := TPaintBox.Create(Self);
  FSearchIconBox.Parent := FSearchPanel;
  FSearchIconBox.Align := alLeft;
  FSearchIconBox.Width := 24;
  FSearchIconBox.OnPaint := SearchIconBoxPaint;

  FSearchEdit := TEdit.Create(Self);
  FSearchEdit.Parent := FSearchPanel;
  FSearchEdit.Align := alClient;
  FSearchEdit.BorderStyle := bsNone;
  FSearchEdit.TextHint := FComboBox.SearchPlaceholder;
  if FSearchEdit.HandleAllocated then
    SendMessage(FSearchEdit.Handle, EM_SETCUEBANNER, 1,
      LPARAM(PChar(FComboBox.SearchPlaceholder)));
  FSearchEdit.OnChange := SearchChange;
  FSearchEdit.OnKeyDown := SearchKeyDown;
  FSearchEdit.Font.Assign(FComboBox.Font);
  FSearchEdit.Font.Size := Max(9, FComboBox.Font.Size);
  FSearchEdit.Color := FComboBox.PopupSearchColor;
  FSearchEdit.Margins.Left := 4;
  FSearchEdit.AlignWithMargins := True;

  FList := TListBox.Create(Self);
  FList.Parent := Self;
  FList.Align := alClient;
  FList.BorderStyle := bsNone;
  FList.DoubleBuffered := True;
  FList.Style := lbOwnerDrawFixed;
  FList.ItemHeight := 34;
  FList.OnDrawItem := ListDrawItem;
  FList.OnMouseMove := ListMouseMove;
  FList.OnMouseLeave := ListMouseLeave;
  FList.OnClick := ListClick;
  FList.OnKeyDown := ListKeyDown;
  FList.Font.Assign(FComboBox.Font);
  FList.Color := FComboBox.PopupBackgroundColor;
end;

procedure TFluiComboPopup.ApplyWindowRegion;
var
  LRgn: HRGN;
  LDiam: Integer;
begin
  if (not HandleAllocated) or (Width <= 0) or (Height <= 0) then
    Exit;

  LDiam := Max(0, FComboBox.PopupRounding) * 2;
  if LDiam > Width then
    LDiam := Width;
  if LDiam > Height then
    LDiam := Height;

  if LDiam >= 2 then
    LRgn := CreateRoundRectRgn(0, 0, Width + 1, Height + 1, LDiam, LDiam)
  else
    LRgn := CreateRectRgn(0, 0, Width, Height);

  SetWindowRgn(Handle, LRgn, True);
end;

procedure TFluiComboPopup.CalculateHeight;
var
  LSearchH, LVisibleItems, LNewHeight, LMaxHeight: Integer;
begin
  if FComboBox.ShowSearch then
    LSearchH := FSearchPanel.Height
  else
    LSearchH := 0;

  FSearchPanel.Visible := FComboBox.ShowSearch;

  LVisibleItems := Max(1, FList.Count);
  LMaxHeight := LSearchH + (FComboBox.DropDownCount * FList.ItemHeight) + 8;
  LNewHeight := LSearchH + (LVisibleItems * FList.ItemHeight) + 8;

  if LNewHeight > LMaxHeight then
    LNewHeight := LMaxHeight;
  if LNewHeight < LSearchH + FList.ItemHeight + 8 then
    LNewHeight := LSearchH + FList.ItemHeight + 8;

  Self.Height := LNewHeight;
  ApplyWindowRegion;
end;

procedure TFluiComboPopup.CMDeactivate(var Message: TMessage);
begin
  inherited;
  FComboBox.ClosePopup;
end;

procedure TFluiComboPopup.CreateParams(var Params: TCreateParams);
begin
  inherited CreateParams(Params);
  Params.Style := WS_POPUP;
  Params.ExStyle := Params.ExStyle or WS_EX_TOPMOST or WS_EX_TOOLWINDOW;
  if Win32MajorVersion >= 6 then
    Params.WindowClass.Style := Params.WindowClass.Style or CS_DROPSHADOW;
end;

procedure TFluiComboPopup.WMEraseBkgnd(var Message: TWMEraseBkgnd);
begin
  Message.Result := 1;
end;

procedure TFluiComboPopup.Resize;
begin
  inherited Resize;
  ApplyWindowRegion;
  Invalidate;
end;

procedure TFluiComboPopup.SearchPanelPaint(Sender: TObject);
var
  LCanvas: TCanvas;
begin
  LCanvas := TPopupSearchPanel(FSearchPanel).Canvas;
  LCanvas.Pen.Color := FComboBox.PopupBorderColor;
  LCanvas.MoveTo(6, FSearchPanel.Height - 1);
  LCanvas.LineTo(FSearchPanel.Width - 6, FSearchPanel.Height - 1);
end;

procedure TFluiComboPopup.ListMouseMove(Sender: TObject; Shift: TShiftState;
  X, Y: Integer);
var
  LIdx: Integer;
begin
  LIdx := FList.ItemAtPos(Point(X, Y), True);
  if LIdx <> FHoverIndex then
  begin
    FHoverIndex := LIdx;
    FList.Invalidate;
  end;
end;

procedure TFluiComboPopup.ListMouseLeave(Sender: TObject);
begin
  if FHoverIndex <> -1 then
  begin
    FHoverIndex := -1;
    FList.Invalidate;
  end;
end;

procedure TFluiComboPopup.ExecuteItemAt(AIndex: Integer);
var
  LItemText: string;
  LIdx: Integer;
begin
  if (AIndex < 0) or (AIndex >= FList.Count) then
    Exit;

  // Caso especial: linha "+ Adicionar '<novo>'"
  if FHasCreateOption and (AIndex = FList.Count - 1) and (FCreateCandidate <> '') then
  begin
    LItemText := FCreateCandidate;
    if FComboBox.Items.IndexOf(LItemText) < 0 then
    begin
      FComboBox.Items.Add(LItemText);
      if Assigned(FComboBox.FOnItemCreate) then
        FComboBox.FOnItemCreate(FComboBox, LItemText);
    end;

    if FComboBox.SelectionMode = csmMultiple then
    begin
      FComboBox.AddSelectedItem(LItemText);
      FSearchEdit.Text := '';
      SearchChange(Self);
      if FSearchEdit.CanFocus then
        FSearchEdit.SetFocus;
    end
    else
    begin
      FComboBox.ItemIndex := FComboBox.Items.IndexOf(LItemText);
      FComboBox.ClosePopup;
      if Assigned(FComboBox.FOnSelect) then
        FComboBox.FOnSelect(FComboBox);
    end;
    Exit;
  end;

  LItemText := FList.Items[AIndex];
  if FComboBox.SelectionMode = csmMultiple then
  begin
    FComboBox.ToggleSelectedItem(LItemText);
    FList.Invalidate;
    if Assigned(FComboBox.FOnSelect) then
      FComboBox.FOnSelect(FComboBox);
  end
  else
  begin
    LIdx := FComboBox.Items.IndexOf(LItemText);
    FComboBox.ItemIndex := LIdx;
    FComboBox.ClosePopup;
    if Assigned(FComboBox.FOnSelect) then
      FComboBox.FOnSelect(FComboBox);
  end;
end;

procedure TFluiComboPopup.ListClick(Sender: TObject);
begin
  if FList.ItemIndex <> -1 then
    ExecuteItemAt(FList.ItemIndex);
end;

procedure TFluiComboPopup.ListDrawItem(Control: TWinControl; Index: Integer;
  Rect: TRect; State: TOwnerDrawState);
var
  LCanvas: TCanvas;
  LGraphics: TGPGraphics;
  LPath: TGPGraphicsPath;
  LBrush: TGPSolidBrush;
  LPen: TGPPen;
  LItemRectF, LBoxRectF: TGPRectF;
  LTextRect: TRect;
  LItemText: string;
  LIsHovered, LIsChecked, LIsCreateRow: Boolean;
  LCx, LCy: Single;
begin
  LCanvas := FList.Canvas;
  LItemText := FList.Items[Index];
  LIsCreateRow := FHasCreateOption and (Index = FList.Count - 1) and (FCreateCandidate <> '');
  LIsHovered := (Index = FHoverIndex) or (odSelected in State);

  if FComboBox.SelectionMode = csmMultiple then
    LIsChecked := (not LIsCreateRow) and FComboBox.IsItemSelected(LItemText)
  else
    LIsChecked := (not LIsCreateRow) and (FComboBox.ItemIndex >= 0) and
      (FComboBox.ItemIndex < FComboBox.Items.Count) and
      SameText(FComboBox.Items[FComboBox.ItemIndex], LItemText);

  LCanvas.Brush.Color := FComboBox.PopupBackgroundColor;
  LCanvas.FillRect(Rect);

  LGraphics := TGPGraphics.Create(LCanvas.Handle);
  try
    LGraphics.SetSmoothingMode(SmoothingModeHighQuality);
    LGraphics.SetPixelOffsetMode(PixelOffsetModeHighQuality);

    // Fundo arredondado do item no hover / selecao
    if LIsHovered or LIsChecked then
    begin
      LItemRectF := MakeRect(Rect.Left + 5.0, Rect.Top + 2.0,
        (Rect.Right - Rect.Left) - 10.0, (Rect.Bottom - Rect.Top) - 4.0);
      LPath := TGPGraphicsPath.Create;
      try
        FComboBox.BuildPath(LPath, LItemRectF, 6.0,
          [cpTopLeft, cpTopRight, cpBottomRight, cpBottomLeft]);
        if LIsHovered then
          LBrush := TGPSolidBrush.Create(FComboBox.GetGDIColor(FComboBox.PopupItemHoverColor))
        else
          LBrush := TGPSolidBrush.Create(FComboBox.GetGDIColor(FComboBox.ChipColor, 140));
        try
          LGraphics.FillPath(LBrush, LPath);
        finally
          LBrush.Free;
        end;
      finally
        LPath.Free;
      end;
    end;

    // Checkbox vetorial GDI+ no modo csmMultiple
    if (FComboBox.SelectionMode = csmMultiple) and (not LIsCreateRow) then
    begin
      LBoxRectF := MakeRect(Rect.Left + 13.0,
        Rect.Top + ((Rect.Bottom - Rect.Top) - 16.0) / 2.0, 16.0, 16.0);
      LPath := TGPGraphicsPath.Create;
      try
        FComboBox.BuildPath(LPath, LBoxRectF, 4.0,
          [cpTopLeft, cpTopRight, cpBottomRight, cpBottomLeft]);
        if LIsChecked then
        begin
          LBrush := TGPSolidBrush.Create(FComboBox.GetGDIColor(FComboBox.FocusedColor));
          try
            LGraphics.FillPath(LBrush, LPath);
          finally
            LBrush.Free;
          end;

          LPen := TGPPen.Create(MakeColor(255, 255, 255, 255), 1.8);
          try
            LPen.SetStartCap(LineCapRound);
            LPen.SetEndCap(LineCapRound);
            LPen.SetLineJoin(LineJoinRound);
            LCx := LBoxRectF.X + 8.0;
            LCy := LBoxRectF.Y + 8.0;
            LGraphics.DrawLine(LPen, LCx - 3.6, LCy + 0.2, LCx - 1.0, LCy + 3.0);
            LGraphics.DrawLine(LPen, LCx - 1.0, LCy + 3.0, LCx + 3.8, LCy - 2.8);
          finally
            LPen.Free;
          end;
        end
        else
        begin
          LPen := TGPPen.Create(FComboBox.GetGDIColor(FComboBox.BorderColor), 1.3);
          try
            LGraphics.DrawPath(LPen, LPath);
          finally
            LPen.Free;
          end;
        end;
      finally
        LPath.Free;
      end;
    end
    else if (FComboBox.SelectionMode = csmSingle) and LIsChecked then
    begin
      // Checkmark sutil a direita no modo csmSingle
      LPen := TGPPen.Create(FComboBox.GetGDIColor(FComboBox.FocusedColor), 1.8);
      try
        LPen.SetStartCap(LineCapRound);
        LPen.SetEndCap(LineCapRound);
        LPen.SetLineJoin(LineJoinRound);
        LCx := Rect.Right - 20.0;
        LCy := (Rect.Top + Rect.Bottom) / 2.0;
        LGraphics.DrawLine(LPen, LCx - 4.0, LCy + 0.2, LCx - 1.2, LCy + 3.2);
        LGraphics.DrawLine(LPen, LCx - 1.2, LCy + 3.2, LCx + 4.2, LCy - 3.0);
      finally
        LPen.Free;
      end;
    end;
  finally
    LGraphics.Free;
  end;

  LCanvas.Brush.Style := bsClear;
  LCanvas.Font.Assign(FComboBox.Font);
  if LIsCreateRow then
  begin
    LCanvas.Font.Color := FComboBox.FocusedColor;
    LCanvas.Font.Style := [fsBold];
  end
  else if LIsChecked then
  begin
    LCanvas.Font.Color := FComboBox.Font.Color;
    LCanvas.Font.Style := [fsBold];
  end
  else
  begin
    LCanvas.Font.Color := FComboBox.Font.Color;
    LCanvas.Font.Style := [];
  end;

  LTextRect := Rect;
  if (FComboBox.SelectionMode = csmMultiple) and (not LIsCreateRow) then
    LTextRect.Left := Rect.Left + 38
  else
    LTextRect.Left := Rect.Left + 14;
  LTextRect.Right := Rect.Right - 30;

  DrawText(LCanvas.Handle, PChar(LItemText), -1, LTextRect,
    DT_LEFT or DT_VCENTER or DT_SINGLELINE or DT_END_ELLIPSIS or DT_NOPREFIX);
end;

procedure TFluiComboPopup.ListKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (Key = VK_RETURN) or ((Key = VK_SPACE) and (FComboBox.SelectionMode = csmMultiple)) then
  begin
    Key := 0;
    ListClick(Sender);
  end
  else if Key = VK_ESCAPE then
    FComboBox.ClosePopup;
end;

procedure TFluiComboPopup.Paint;
var
  LGraphics: TGPGraphics;
  LPath: TGPGraphicsPath;
  LPen: TGPPen;
  LBrush: TGPSolidBrush;
  LRectF: TGPRectF;
begin
  LGraphics := TGPGraphics.Create(Canvas.Handle);
  try
    LGraphics.SetSmoothingMode(SmoothingModeHighQuality);
    LGraphics.SetPixelOffsetMode(PixelOffsetModeHighQuality);

    LRectF := MakeRect(0.6, 0.6, Width - 1.2, Height - 1.2);
    LPath := TGPGraphicsPath.Create;
    try
      FComboBox.BuildPath(LPath, LRectF, FComboBox.FPopupRounding,
        [cpTopLeft, cpTopRight, cpBottomRight, cpBottomLeft]);

      LBrush := TGPSolidBrush.Create(FComboBox.GetGDIColor(FComboBox.PopupBackgroundColor));
      try
        LGraphics.FillPath(LBrush, LPath);
      finally
        LBrush.Free;
      end;

      LPen := TGPPen.Create(FComboBox.GetGDIColor(FComboBox.PopupBorderColor), 1.2);
      try
        LPen.SetLineJoin(LineJoinRound);
        LGraphics.DrawPath(LPen, LPath);
      finally
        LPen.Free;
      end;
    finally
      LPath.Free;
    end;
  finally
    LGraphics.Free;
  end;
end;

procedure TFluiComboPopup.SearchIconBoxPaint(Sender: TObject);
var
  LIconRect: TRect;
  LIconWidth, LIconHeight: Integer;
  LScale: Double;
  LGraphics: TGPGraphics;
  LPen: TGPPen;
  LCx, LCy: Single;
begin
  FSearchIconBox.Canvas.Brush.Color := FComboBox.PopupSearchColor;
  FSearchIconBox.Canvas.FillRect(FSearchIconBox.ClientRect);

  if not FComboBox.IconSearch.Visible then
    Exit;

  LGraphics := TGPGraphics.Create(FSearchIconBox.Canvas.Handle);
  try
    LGraphics.SetSmoothingMode(SmoothingModeHighQuality);
    LGraphics.SetPixelOffsetMode(PixelOffsetModeHighQuality);

    if (FComboBox.IconSearch.Picture.Graphic <> nil) and
       (not FComboBox.IconSearch.Picture.Graphic.Empty) then
    begin
      LIconHeight := 16;
      LIconWidth := 16;

      case FComboBox.IconSearch.ScaleMode of
        smNormal:
          begin
            LIconWidth := Min(18, FComboBox.IconSearch.Picture.Width);
            LIconHeight := Min(18, FComboBox.IconSearch.Picture.Height);
          end;
        smStretch:
          ;
        smProportional:
          begin
            if FComboBox.IconSearch.Picture.Height > 0 then
              LScale := 16.0 / FComboBox.IconSearch.Picture.Height
            else
              LScale := 1.0;
            LIconWidth := Max(8, Round(FComboBox.IconSearch.Picture.Width * LScale));
          end;
      end;

      LIconRect.Left := (FSearchIconBox.Width - LIconWidth) div 2;
      LIconRect.Top := (FSearchIconBox.Height - LIconHeight) div 2;
      LIconRect.Right := LIconRect.Left + LIconWidth;
      LIconRect.Bottom := LIconRect.Top + LIconHeight;
      FComboBox.DrawPictureGDIPlus(LGraphics, FComboBox.IconSearch.Picture, LIconRect);
    end
    else
    begin
      // Lupa vetorial nitida em GDI+
      LCx := FSearchIconBox.Width / 2.0 - 1.5;
      LCy := FSearchIconBox.Height / 2.0 - 1.5;
      LPen := TGPPen.Create(MakeColor(200, 113, 113, 122), 1.6);
      try
        LPen.SetStartCap(LineCapRound);
        LPen.SetEndCap(LineCapRound);
        LGraphics.DrawEllipse(LPen, LCx - 4.8, LCy - 4.8, 9.6, 9.6);
        LGraphics.DrawLine(LPen, LCx + 3.4, LCy + 3.4, LCx + 7.2, LCy + 7.2);
      finally
        LPen.Free;
      end;
    end;
  finally
    LGraphics.Free;
  end;
end;

procedure TFluiComboPopup.SearchChange(Sender: TObject);
var
  I: Integer;
  LSearchRaw, LSearchLower: string;
  LExactMatch: Boolean;
begin
  LSearchRaw := Trim(FSearchEdit.Text);
  LSearchLower := AnsiLowerCase(LSearchRaw);
  LExactMatch := False;
  FHasCreateOption := False;
  FCreateCandidate := '';
  FHoverIndex := -1;

  FList.Items.BeginUpdate;
  try
    FList.Items.Clear;
    for I := 0 to FComboBox.Items.Count - 1 do
    begin
      if SameText(FComboBox.Items[I], LSearchRaw) then
        LExactMatch := True;

      if (LSearchLower = '') or
         (Pos(LSearchLower, AnsiLowerCase(FComboBox.Items[I])) > 0) then
        FList.Items.Add(FComboBox.Items[I]);
    end;

    if FComboBox.AllowCreateItems and (LSearchRaw <> '') and (not LExactMatch) then
    begin
      FHasCreateOption := True;
      FCreateCandidate := LSearchRaw;
      FList.Items.Add('+ Adicionar "' + LSearchRaw + '"');
    end;
  finally
    FList.Items.EndUpdate;
  end;

  if FList.Count > 0 then
    FList.ItemIndex := 0;

  CalculateHeight;
  Invalidate;
end;

procedure TFluiComboPopup.SearchKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_DOWN then
  begin
    if FList.CanFocus then
      FList.SetFocus;
  end
  else if Key = VK_RETURN then
  begin
    Key := 0;
    if FHasCreateOption and (FList.Count = 1) then
      ExecuteItemAt(0)
    else if FList.ItemIndex >= 0 then
      ExecuteItemAt(FList.ItemIndex)
    else if FHasCreateOption then
      ExecuteItemAt(FList.Count - 1);
  end
  else if Key = VK_ESCAPE then
    FComboBox.ClosePopup;
end;

procedure TFluiComboPopup.UpdateItems;
begin
  FSearchEdit.TextHint := FComboBox.SearchPlaceholder;
  if FSearchEdit.HandleAllocated then
    SendMessage(FSearchEdit.Handle, EM_SETCUEBANNER, 1,
      LPARAM(PChar(FComboBox.SearchPlaceholder)));
  FSearchEdit.Font.Assign(FComboBox.Font);
  FList.Font.Assign(FComboBox.Font);
  FSearchPanel.Color := FComboBox.PopupSearchColor;
  FSearchEdit.Color := FComboBox.PopupSearchColor;
  FList.Color := FComboBox.PopupBackgroundColor;
  Self.Color := FComboBox.PopupBackgroundColor;

  FSearchEdit.Text := '';
  FHasCreateOption := False;
  FCreateCandidate := '';
  FHoverIndex := -1;

  FList.Items.Assign(FComboBox.Items);
  if (FComboBox.SelectionMode = csmSingle) and (FComboBox.ItemIndex >= 0) and
     (FComboBox.ItemIndex < FList.Count) then
    FList.ItemIndex := FComboBox.ItemIndex
  else if FList.Count > 0 then
    FList.ItemIndex := 0;

  CalculateHeight;
end;

procedure TFluiComboPopup.WMActivate(var Message: TWMActivate);
begin
  inherited;
end;

{ TFluiComboBox4D }

constructor TFluiComboBox4D.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  ControlStyle := ControlStyle - [csOpaque];
  DoubleBuffered := True;
  Width := 220;
  Height := 38;
  FMinHeight := 38;
  FMaxHeight := 120;
  FMaxSelections := 0;
  FRounding := 8;
  FPopupRounding := 8;
  FCorners := [cpTopLeft, cpTopRight, cpBottomRight, cpBottomLeft];
  FBorderColor := $00E7E4E4;      // Zinc-200
  FHoverBorderColor := $00AAA1A1; // Zinc-400
  FBorderWidth := 1.2;
  FFocusedColor := $00EB6325;     // Blue-600
  FBackgroundColor := clWhite;
  FDisabledColor := $00F5F4F4;    // Zinc-100
  FHoverColor := $00FAFAFA;       // Zinc-50
  FPlaceholder := 'Selecione um item...';
  FSearchPlaceholder := 'Pesquisar ou adicionar...';
  FItemIndex := -1;
  FSelectionMode := csmSingle;
  FAllowCreateItems := True;
  FShowSearch := True;
  FShowClearButton := True;
  FShowFocusRing := True;
  FAutoGrowHeight := True;
  FDropDownCount := 8;
  FClosedTick := 0;
  FHoveredChipCloseIdx := -1;
  FClearBtnRect := Rect(0, 0, 0, 0);
  FClearBtnHovered := False;

  // Chip colors (Blue-50 tint + Blue-600 text)
  FChipColor := $00FFF6EF;
  FChipTextColor := $00EB6325;
  FChipBorderColor := $00FBD9BF;
  FChipRounding := 6;

  // Popup colors
  FPopupBackgroundColor := clWhite;
  FPopupBorderColor := $00E7E4E4;
  FPopupItemHoverColor := $00F5F4F4;
  FPopupSearchColor := clWhite;

  FIconDropdown := TFluiComboBoxIcon.Create(Self);
  FIconSearch := TFluiComboBoxIcon.Create(Self);

  TabStop := True;
  Cursor := crHandPoint;

  FItems := TStringList.Create;
  TStringList(FItems).OnChange := ItemsChanged;

  FSelectedItems := TStringList.Create;
  TStringList(FSelectedItems).Duplicates := dupIgnore;
  TStringList(FSelectedItems).OnChange := SelectedItemsChanged;

  UpdateLayout;
end;

destructor TFluiComboBox4D.Destroy;
begin
  if Assigned(FPopup) then
    FreeAndNil(FPopup);
  FSelectedItems.Free;
  FItems.Free;
  FIconDropdown.Free;
  FIconSearch.Free;
  inherited Destroy;
end;

function TFluiComboBox4D.GetParentSurfaceColor: TColor;
begin
  if ParentColor and Assigned(Parent) then
    Result := TControlColorCracker(Parent).Color
  else if Assigned(Parent) then
    Result := TControlColorCracker(Parent).Color
  else
    Result := Color;
end;

function TFluiComboBox4D.GetSelectedText: string;
var
  I: Integer;
begin
  if FSelectionMode = csmMultiple then
  begin
    Result := '';
    for I := 0 to FSelectedItems.Count - 1 do
    begin
      if I > 0 then
        Result := Result + ', ';
      Result := Result + FSelectedItems[I];
    end;
  end
  else if (FItemIndex >= 0) and (FItemIndex < FItems.Count) then
    Result := FItems[FItemIndex]
  else
    Result := '';
end;

function TFluiComboBox4D.GetSelectedCount: Integer;
begin
  if FSelectionMode = csmMultiple then
    Result := FSelectedItems.Count
  else if (FItemIndex >= 0) and (FItemIndex < FItems.Count) then
    Result := 1
  else
    Result := 0;
end;

function TFluiComboBox4D.IsItemSelected(const AItem: string): Boolean;
var
  I: Integer;
begin
  Result := False;
  for I := 0 to FSelectedItems.Count - 1 do
    if SameText(FSelectedItems[I], AItem) then
      Exit(True);
end;

function TFluiComboBox4D.AddSelectedItem(const AItem: string): Boolean;
var
  LTrim: string;
begin
  Result := False;
  LTrim := Trim(AItem);
  if LTrim = '' then
    Exit;

  if IsItemSelected(LTrim) then
    Exit;

  if (FMaxSelections > 0) and (FSelectedItems.Count >= FMaxSelections) then
    Exit;

  if FItems.IndexOf(LTrim) < 0 then
    FItems.Add(LTrim);

  FSelectedItems.Add(LTrim);
  Result := True;

  if Assigned(FOnItemAdd) then
    FOnItemAdd(Self, LTrim);
end;

function TFluiComboBox4D.RemoveSelectedItem(const AItem: string): Boolean;
var
  I: Integer;
begin
  Result := False;
  for I := FSelectedItems.Count - 1 downto 0 do
  begin
    if SameText(FSelectedItems[I], AItem) then
    begin
      FSelectedItems.Delete(I);
      Result := True;
      if Assigned(FOnItemRemove) then
        FOnItemRemove(Self, AItem);
      Exit;
    end;
  end;
end;

procedure TFluiComboBox4D.ToggleSelectedItem(const AItem: string);
begin
  if IsItemSelected(AItem) then
    RemoveSelectedItem(AItem)
  else
    AddSelectedItem(AItem);
end;

procedure TFluiComboBox4D.ClearSelection;
begin
  if FSelectionMode = csmMultiple then
  begin
    if FSelectedItems.Count > 0 then
      FSelectedItems.Clear;
  end
  else
  begin
    if FItemIndex <> -1 then
      ItemIndex := -1;
  end;
end;

function TFluiComboBox4D.IsClearButtonVisible: Boolean;
begin
  Result := FShowClearButton and Enabled and (GetSelectedCount > 0);
end;

procedure TFluiComboBox4D.BuildPath(APath: TGPGraphicsPath; ARect: TGPRectF;
  ARadius: Single; ACorners: TFluiCorners);
var
  LR, LD: Single;
  LX, LY, LW, LH: Single;
  LHasTL, LHasTR, LHasBR, LHasBL: Boolean;
begin
  LX := ARect.X;
  LY := ARect.Y;
  LW := ARect.Width;
  LH := ARect.Height;

  if (LW <= 0.0) or (LH <= 0.0) then
    Exit;

  LR := Max(0.0, ARadius);
  if LR > (LW / 2.0) then
    LR := LW / 2.0;
  if LR > (LH / 2.0) then
    LR := LH / 2.0;
  LD := LR * 2.0;

  LHasTL := (cpTopLeft in ACorners) and (LD >= 1.0);
  LHasTR := (cpTopRight in ACorners) and (LD >= 1.0);
  LHasBR := (cpBottomRight in ACorners) and (LD >= 1.0);
  LHasBL := (cpBottomLeft in ACorners) and (LD >= 1.0);

  if (not LHasTL) and (not LHasTR) and (not LHasBR) and (not LHasBL) then
  begin
    APath.AddRectangle(ARect);
    Exit;
  end;

  APath.StartFigure;

  if LHasTL then
    APath.AddArc(LX, LY, LD, LD, 180, 90)
  else
    APath.AddLine(LX, LY + LR, LX, LY);

  if LHasTR then
    APath.AddArc(LX + LW - LD, LY, LD, LD, 270, 90)
  else
    APath.AddLine(LX + LW - LR, LY, LX + LW, LY);

  if LHasBR then
    APath.AddArc(LX + LW - LD, LY + LH - LD, LD, LD, 0, 90)
  else
    APath.AddLine(LX + LW, LY + LH - LR, LX + LW, LY + LH);

  if LHasBL then
    APath.AddArc(LX, LY + LH - LD, LD, LD, 90, 90)
  else
    APath.AddLine(LX + LR, LY + LH, LX, LY + LH);

  APath.CloseFigure;
end;

procedure TFluiComboBox4D.DrawPictureGDIPlus(AGraphics: TGPGraphics;
  APicture: TPicture; const ARect: TRect);
var
  LMemStream: TMemoryStream;
  LStreamAdapter: IStream;
  LGPImage: TGPImage;
begin
  if (APicture = nil) or (APicture.Graphic = nil) or APicture.Graphic.Empty then
    Exit;

  LMemStream := TMemoryStream.Create;
  try
    APicture.Graphic.SaveToStream(LMemStream);
    LMemStream.Position := 0;
    LStreamAdapter := TStreamAdapter.Create(LMemStream, soReference);
    LGPImage := TGPImage.Create(LStreamAdapter);
    try
      if LGPImage.GetLastStatus = Ok then
      begin
        AGraphics.SetInterpolationMode(InterpolationModeHighQualityBicubic);
        AGraphics.DrawImage(LGPImage, ARect.Left, ARect.Top,
          ARect.Right - ARect.Left, ARect.Bottom - ARect.Top);
      end
      else
        Canvas.StretchDraw(ARect, APicture.Graphic);
    finally
      LGPImage.Free;
    end;
  finally
    LMemStream.Free;
  end;
end;

procedure TFluiComboBox4D.DrawChevron(AGraphics: TGPGraphics; const ARect: TRect;
  AOpen: Boolean; AColor: TColor);
var
  LPen: TGPPen;
  LCx, LCy: Single;
begin
  LCx := (ARect.Left + ARect.Right) / 2.0;
  LCy := (ARect.Top + ARect.Bottom) / 2.0;

  LPen := TGPPen.Create(GetGDIColor(AColor), 1.6);
  try
    LPen.SetStartCap(LineCapRound);
    LPen.SetEndCap(LineCapRound);
    LPen.SetLineJoin(LineJoinRound);
    if AOpen then
    begin
      AGraphics.DrawLine(LPen, LCx - 4.2, LCy + 2.0, LCx, LCy - 2.2);
      AGraphics.DrawLine(LPen, LCx, LCy - 2.2, LCx + 4.2, LCy + 2.0);
    end
    else
    begin
      AGraphics.DrawLine(LPen, LCx - 4.2, LCy - 2.0, LCx, LCy + 2.2);
      AGraphics.DrawLine(LPen, LCx, LCy + 2.2, LCx + 4.2, LCy - 2.0);
    end;
  finally
    LPen.Free;
  end;
end;

procedure TFluiComboBox4D.DrawClearButton(AGraphics: TGPGraphics;
  const ARect: TRect);
var
  LBrush: TGPSolidBrush;
  LPen: TGPPen;
  LCx, LCy: Single;
begin
  LCx := (ARect.Left + ARect.Right) / 2.0;
  LCy := (ARect.Top + ARect.Bottom) / 2.0;

  if FClearBtnHovered then
  begin
    LBrush := TGPSolidBrush.Create(MakeColor(32, 24, 24, 27));
    try
      AGraphics.FillEllipse(LBrush, ARect.Left * 1.0, ARect.Top * 1.0,
        (ARect.Right - ARect.Left) * 1.0, (ARect.Bottom - ARect.Top) * 1.0);
    finally
      LBrush.Free;
    end;
  end;

  if FClearBtnHovered then
    LPen := TGPPen.Create(MakeColor(235, 24, 24, 27), 1.5)
  else
    LPen := TGPPen.Create(MakeColor(165, 113, 113, 122), 1.4);
  try
    LPen.SetStartCap(LineCapRound);
    LPen.SetEndCap(LineCapRound);
    AGraphics.DrawLine(LPen, LCx - 3.0, LCy - 3.0, LCx + 3.0, LCy + 3.0);
    AGraphics.DrawLine(LPen, LCx + 3.0, LCy - 3.0, LCx - 3.0, LCy + 3.0);
  finally
    LPen.Free;
  end;
end;

procedure TFluiComboBox4D.RecalcAutoHeight;
var
  I, LX, LY, LChipW, LContentW, LChipH, LGap, LRequiredH, LPadLeft, LRightRes: Integer;
begin
  if (FSelectionMode <> csmMultiple) or (not FAutoGrowHeight) or
     (csLoading in ComponentState) or (not HandleAllocated) then
    Exit;

  LPadLeft := Max(10, (FRounding div 2) + 4);
  LRightRes := 28;
  if IsClearButtonVisible then
    Inc(LRightRes, 22);
  LContentW := Max(60, Width - LPadLeft - LRightRes);

  LChipH := 24;
  LGap := 5;
  LX := 0;
  LY := 7;

  Canvas.Font.Assign(Font);
  Canvas.Font.Size := Max(8, Font.Size - 1);

  for I := 0 to FSelectedItems.Count - 1 do
  begin
    LChipW := Min(LContentW, Canvas.TextWidth(FSelectedItems[I]) + 30);
    if (LX > 0) and (LX + LChipW > LContentW) then
    begin
      LX := 0;
      Inc(LY, LChipH + LGap);
    end;
    Inc(LX, LChipW + LGap);
  end;

  if FSelectedItems.Count = 0 then
    LRequiredH := FMinHeight
  else
    LRequiredH := EnsureRange(LY + LChipH + 7, FMinHeight, FMaxHeight);

  if Height <> LRequiredH then
    Height := LRequiredH;
end;

procedure TFluiComboBox4D.DrawMultiSelectChips(AGraphics: TGPGraphics;
  const AContentRect: TRect);
var
  I, LX, LY, LChipW, LChipH, LGap, LHiddenCount: Integer;
  LChipRect, LCloseRect, LTextRect, LOverflowRect: TRect;
  LPath: TGPGraphicsPath;
  LBrush: TGPSolidBrush;
  LPen: TGPPen;
  LCx, LCy: Single;
  LOverflowText: string;
  LHitCount: Integer;
begin
  SetLength(FChipHits, FSelectedItems.Count);
  LHitCount := 0;

  if FSelectedItems.Count = 0 then
  begin
    SetLength(FChipHits, 0);
    Exit;
  end;

  LChipH := 24;
  LGap := 5;
  LX := AContentRect.Left;

  if FAutoGrowHeight then
    LY := AContentRect.Top + 6
  else
    LY := AContentRect.Top + ((AContentRect.Bottom - AContentRect.Top) - LChipH) div 2;

  Canvas.Font.Assign(Font);
  Canvas.Font.Size := Max(8, Font.Size - 1);
  Canvas.Brush.Style := bsClear;

  LHiddenCount := 0;

  for I := 0 to FSelectedItems.Count - 1 do
  begin
    LChipW := Min(AContentRect.Right - AContentRect.Left,
      Canvas.TextWidth(FSelectedItems[I]) + 30);

    if (LX > AContentRect.Left) and (LX + LChipW > AContentRect.Right) then
    begin
      if FAutoGrowHeight then
      begin
        LX := AContentRect.Left;
        Inc(LY, LChipH + LGap);
      end
      else
      begin
        LHiddenCount := FSelectedItems.Count - I;
        Break;
      end;
    end;

    if (LY + LChipH) > (AContentRect.Bottom - 2) then
    begin
      LHiddenCount := FSelectedItems.Count - I;
      Break;
    end;

    // Se nao couber mais depois deste e ainda houver itens sobrando no modo linha unica, reserva espaco para "+N"
    if (not FAutoGrowHeight) and (I < FSelectedItems.Count - 1) and
       (LX + LChipW + 38 > AContentRect.Right) then
    begin
      LHiddenCount := FSelectedItems.Count - I;
      Break;
    end;

    LChipRect := Rect(LX, LY, LX + LChipW, LY + LChipH);
    LCloseRect := Rect(LChipRect.Right - 20, LChipRect.Top + 4,
      LChipRect.Right - 4, LChipRect.Bottom - 4);

    FChipHits[LHitCount].ItemText := FSelectedItems[I];
    FChipHits[LHitCount].ChipRect := LChipRect;
    FChipHits[LHitCount].CloseRect := LCloseRect;

    // Fundo + borda do chip
    LPath := TGPGraphicsPath.Create;
    try
      BuildPath(LPath, MakeRect(LChipRect.Left + 0.5, LChipRect.Top + 0.5,
        (LChipRect.Right - LChipRect.Left) - 1.0,
        (LChipRect.Bottom - LChipRect.Top) - 1.0),
        FChipRounding, [cpTopLeft, cpTopRight, cpBottomRight, cpBottomLeft]);

      LBrush := TGPSolidBrush.Create(GetGDIColor(FChipColor));
      try
        AGraphics.FillPath(LBrush, LPath);
      finally
        LBrush.Free;
      end;

      if FChipBorderColor <> clNone then
      begin
        LPen := TGPPen.Create(GetGDIColor(FChipBorderColor), 1.0);
        try
          AGraphics.DrawPath(LPen, LPath);
        finally
          LPen.Free;
        end;
      end;
    finally
      LPath.Free;
    end;

    // Botao X dentro do chip
    LCx := (LCloseRect.Left + LCloseRect.Right) / 2.0;
    LCy := (LCloseRect.Top + LCloseRect.Bottom) / 2.0;

    if LHitCount = FHoveredChipCloseIdx then
    begin
      LBrush := TGPSolidBrush.Create(GetGDIColor(FChipTextColor, 45));
      try
        AGraphics.FillEllipse(LBrush, LCloseRect.Left * 1.0, LCloseRect.Top * 1.0,
          (LCloseRect.Right - LCloseRect.Left) * 1.0,
          (LCloseRect.Bottom - LCloseRect.Top) * 1.0);
      finally
        LBrush.Free;
      end;
    end;

    LPen := TGPPen.Create(GetGDIColor(FChipTextColor, 220), 1.4);
    try
      LPen.SetStartCap(LineCapRound);
      LPen.SetEndCap(LineCapRound);
      AGraphics.DrawLine(LPen, LCx - 2.6, LCy - 2.6, LCx + 2.6, LCy + 2.6);
      AGraphics.DrawLine(LPen, LCx + 2.6, LCy - 2.6, LCx - 2.6, LCy + 2.6);
    finally
      LPen.Free;
    end;

    // Texto do chip
    Canvas.Font.Color := FChipTextColor;
    LTextRect := Rect(LChipRect.Left + 8, LChipRect.Top,
      LCloseRect.Left - 2, LChipRect.Bottom);
    DrawText(Canvas.Handle, PChar(FSelectedItems[I]), -1, LTextRect,
      DT_LEFT or DT_VCENTER or DT_SINGLELINE or DT_END_ELLIPSIS or DT_NOPREFIX);

    Inc(LHitCount);
    Inc(LX, LChipW + LGap);
  end;

  SetLength(FChipHits, LHitCount);

  // Badge "+N" caso haja itens excedentes
  if LHiddenCount > 0 then
  begin
    LOverflowText := '+' + IntToStr(LHiddenCount);
    LChipW := Max(28, Canvas.TextWidth(LOverflowText) + 14);
    LOverflowRect := Rect(Min(LX, AContentRect.Right - LChipW), LY,
      Min(LX + LChipW, AContentRect.Right), LY + LChipH);

    LPath := TGPGraphicsPath.Create;
    try
      BuildPath(LPath, MakeRect(LOverflowRect.Left + 0.5, LOverflowRect.Top + 0.5,
        (LOverflowRect.Right - LOverflowRect.Left) - 1.0,
        (LOverflowRect.Bottom - LOverflowRect.Top) - 1.0),
        FChipRounding, [cpTopLeft, cpTopRight, cpBottomRight, cpBottomLeft]);

      LBrush := TGPSolidBrush.Create(GetGDIColor($00F5F4F4));
      try
        AGraphics.FillPath(LBrush, LPath);
      finally
        LBrush.Free;
      end;

      LPen := TGPPen.Create(GetGDIColor($00E7E4E4), 1.0);
      try
        AGraphics.DrawPath(LPen, LPath);
      finally
        LPen.Free;
      end;
    finally
      LPath.Free;
    end;

    Canvas.Font.Color := $007A7171;
    Canvas.Font.Style := [fsBold];
    DrawText(Canvas.Handle, PChar(LOverflowText), -1, LOverflowRect,
      DT_CENTER or DT_VCENTER or DT_SINGLELINE);
  end;
end;

procedure TFluiComboBox4D.ClosePopup;
begin
  if Assigned(FPopup) and FPopup.Visible then
  begin
    FPopup.Hide;
    FClosedTick := GetTickCount;
  end;
  Invalidate;
end;

procedure TFluiComboBox4D.WMEraseBkgnd(var Message: TWMEraseBkgnd);
begin
  Message.Result := 1;
end;

procedure TFluiComboBox4D.CMMouseEnter(var Message: TMessage);
begin
  inherited;
  FIsHovered := True;
  Invalidate;
end;

procedure TFluiComboBox4D.CMMouseLeave(var Message: TMessage);
begin
  inherited;
  FIsHovered := False;
  FHoveredChipCloseIdx := -1;
  FClearBtnHovered := False;
  Invalidate;
end;

function TFluiComboBox4D.GetGDIColor(AColor: TColor; AAlpha: Byte): TGPColor;
var
  LColor: Longint;
begin
  LColor := ColorToRGB(AColor);
  Result := MakeColor(AAlpha, GetRValue(LColor), GetGValue(LColor),
    GetBValue(LColor));
end;

function TFluiComboBox4D.IsPopupOpen: Boolean;
begin
  Result := Assigned(FPopup) and FPopup.Visible;
end;

procedure TFluiComboBox4D.ItemsChanged(Sender: TObject);
begin
  if FItemIndex >= FItems.Count then
    FItemIndex := -1;
  Invalidate;
end;

procedure TFluiComboBox4D.SelectedItemsChanged(Sender: TObject);
begin
  RecalcAutoHeight;
  Invalidate;
  if Assigned(FPopup) and FPopup.Visible then
    FPopup.FList.Invalidate;
  if Assigned(FOnChange) then
    FOnChange(Self);
end;

procedure TFluiComboBox4D.KeyDown(var Key: Word; Shift: TShiftState);
var
  LLastItem: string;
begin
  if not Enabled then
    Exit;

  if (Key = VK_SPACE) or (Key = VK_RETURN) or (Key = VK_DOWN) then
    OpenPopup
  else if (Key = VK_BACK) and (FSelectionMode = csmMultiple) and
          (FSelectedItems.Count > 0) then
  begin
    LLastItem := FSelectedItems[FSelectedItems.Count - 1];
    RemoveSelectedItem(LLastItem);
  end
  else
    inherited KeyDown(Key, Shift);
end;

procedure TFluiComboBox4D.MouseMove(Shift: TShiftState; X, Y: Integer);
var
  I, LNewChipClose: Integer;
  LNewClear: Boolean;
  LPt: TPoint;
begin
  inherited MouseMove(Shift, X, Y);
  LPt := Point(X, Y);

  LNewClear := IsClearButtonVisible and PtInRect(FClearBtnRect, LPt);
  LNewChipClose := -1;
  if FSelectionMode = csmMultiple then
  begin
    for I := 0 to High(FChipHits) do
      if PtInRect(FChipHits[I].CloseRect, LPt) then
      begin
        LNewChipClose := I;
        Break;
      end;
  end;

  if (LNewClear <> FClearBtnHovered) or (LNewChipClose <> FHoveredChipCloseIdx) then
  begin
    FClearBtnHovered := LNewClear;
    FHoveredChipCloseIdx := LNewChipClose;
    Invalidate;
  end;
end;

procedure TFluiComboBox4D.MouseDown(Button: TMouseButton; Shift: TShiftState;
  X, Y: Integer);
var
  I: Integer;
  LPt: TPoint;
begin
  inherited MouseDown(Button, Shift, X, Y);
  if (Button <> mbLeft) or (not Enabled) then
    Exit;

  if CanFocus then
    SetFocus;

  LPt := Point(X, Y);

  // 1. Clique no botao Limpar Tudo
  if IsClearButtonVisible and PtInRect(FClearBtnRect, LPt) then
  begin
    ClearSelection;
    Exit;
  end;

  // 2. Clique no X de um chip especifico (remove sem abrir o dropdown)
  if FSelectionMode = csmMultiple then
  begin
    for I := 0 to High(FChipHits) do
      if PtInRect(FChipHits[I].CloseRect, LPt) then
      begin
        RemoveSelectedItem(FChipHits[I].ItemText);
        Exit;
      end;
  end;

  // 3. Toggle limpo do popup (evita reabrir imediatamente apos fechar por CMDeactivate)
  if IsPopupOpen then
    ClosePopup
  else if (GetTickCount - FClosedTick) > 180 then
    OpenPopup;
end;

procedure TFluiComboBox4D.OpenPopup;
var
  LPnt: TPoint;
begin
  if (not Enabled) or (csDesigning in ComponentState) then
    Exit;

  if not Assigned(FPopup) then
    FPopup := TFluiComboPopup.CreatePopup(Self);

  FPopup.Width := Max(Width, 180);
  FPopup.UpdateItems;

  LPnt := ClientToScreen(Point(0, Height + 4));
  FPopup.Left := LPnt.X;
  FPopup.Top := LPnt.Y;

  if FPopup.Top + FPopup.Height > Screen.WorkAreaHeight then
    FPopup.Top := ClientToScreen(Point(0, 0)).Y - FPopup.Height - 4;

  FPopup.Show;
  if FShowSearch then
  begin
    if FPopup.FSearchEdit.HandleAllocated then
      SendMessage(FPopup.FSearchEdit.Handle, EM_SETCUEBANNER, 1,
        LPARAM(PChar(FSearchPlaceholder)));
    if FPopup.FSearchEdit.CanFocus then
      FPopup.FSearchEdit.SetFocus;
  end
  else if FPopup.FList.CanFocus then
    FPopup.FList.SetFocus;

  Invalidate;
end;

procedure TFluiComboBox4D.Paint;
var
  LGraphics: TGPGraphics;
  LPath, LRingPath: TGPGraphicsPath;
  LBrush: TGPSolidBrush;
  LPen: TGPPen;
  LRectF, LRingRectF: TGPRectF;
  LText: string;
  LTextRect, LContentRect, LIconRect, LChevronRect: TRect;
  LIconWidth, LIconHeight, LRightReserve, LPadLeft: Integer;
  LScale: Double;
  LHighlight: Boolean;
  LInset, LRadius: Single;
  LBorderCol, LBgCol: TColor;
begin
  if (Width <= 1) or (Height <= 1) then
    Exit;

  // 0. Preenche fundo externo com a cor da superficie pai (elimina cantos quebrados/cinzas)
  Canvas.Brush.Color := GetParentSurfaceColor;
  Canvas.FillRect(Rect(0, 0, Width, Height));

  LHighlight := (FIsFocused or IsPopupOpen) and Enabled;

  if not Enabled then
    LBgCol := FDisabledColor
  else if FIsHovered and (not LHighlight) then
    LBgCol := FHoverColor
  else
    LBgCol := FBackgroundColor;

  if LHighlight then
    LBorderCol := FFocusedColor
  else if FIsHovered and Enabled then
    LBorderCol := FHoverBorderColor
  else
    LBorderCol := FBorderColor;

  LInset := Max(1.0, FBorderWidth);
  if FShowFocusRing then
    LInset := Max(LInset, 2.5);

  LRectF := MakeRect(LInset, LInset,
    Max(1.0, Width - (LInset * 2.0)),
    Max(1.0, Height - (LInset * 2.0)));

  LRadius := Max(0, FRounding);
  if LRadius > (LRectF.Height / 2.0) then
    LRadius := LRectF.Height / 2.0;
  if LRadius > (LRectF.Width / 2.0) then
    LRadius := LRectF.Width / 2.0;

  LGraphics := TGPGraphics.Create(Canvas.Handle);
  try
    LGraphics.SetSmoothingMode(SmoothingModeHighQuality);
    LGraphics.SetPixelOffsetMode(PixelOffsetModeHighQuality);

    // 1. Focus Ring suave
    if FShowFocusRing and LHighlight then
    begin
      LRingRectF := MakeRect(LRectF.X - 1.5, LRectF.Y - 1.5,
        LRectF.Width + 3.0, LRectF.Height + 3.0);
      LRingPath := TGPGraphicsPath.Create;
      try
        BuildPath(LRingPath, LRingRectF, LRadius + 1.5, FCorners);
        LPen := TGPPen.Create(GetGDIColor(LBorderCol, 60), 3.0);
        try
          LGraphics.DrawPath(LPen, LRingPath);
        finally
          LPen.Free;
        end;
      finally
        LRingPath.Free;
      end;
    end;

    // 2. Fundo e Borda perfeitamente arredondados
    LPath := TGPGraphicsPath.Create;
    try
      BuildPath(LPath, LRectF, LRadius, FCorners);

      LBrush := TGPSolidBrush.Create(GetGDIColor(LBgCol));
      try
        LGraphics.FillPath(LBrush, LPath);
      finally
        LBrush.Free;
      end;

      if FBorderWidth > 0.05 then
      begin
        LPen := TGPPen.Create(GetGDIColor(LBorderCol), FBorderWidth);
        try
          LPen.SetLineJoin(LineJoinRound);
          LGraphics.DrawPath(LPen, LPath);
        finally
          LPen.Free;
        end;
      end;
    finally
      LPath.Free;
    end;

    // 3. Area de controles a direita (Chevron + Limpar Tudo)
    LRightReserve := 10;
    if FIconDropdown.Visible then
    begin
      LChevronRect := Rect(Width - 28, (Height - 20) div 2,
        Width - 8, ((Height - 20) div 2) + 20);

      if (FIconDropdown.Picture.Graphic <> nil) and
         (not FIconDropdown.Picture.Graphic.Empty) then
      begin
        LIconHeight := EnsureRange(Height - 20, 12, 18);
        LIconWidth := LIconHeight;

        case FIconDropdown.ScaleMode of
          smNormal:
            begin
              LIconWidth := Min(18, FIconDropdown.Picture.Width);
              LIconHeight := Min(18, FIconDropdown.Picture.Height);
            end;
          smStretch:
            ;
          smProportional:
            begin
              if FIconDropdown.Picture.Height > 0 then
                LScale := LIconHeight / FIconDropdown.Picture.Height
              else
                LScale := 1.0;
              LIconWidth := Max(8, Round(FIconDropdown.Picture.Width * LScale));
            end;
        end;

        LIconRect.Left := Width - LIconWidth - 11;
        LIconRect.Top := (Height - LIconHeight) div 2;
        LIconRect.Right := LIconRect.Left + LIconWidth;
        LIconRect.Bottom := LIconRect.Top + LIconHeight;
        DrawPictureGDIPlus(LGraphics, FIconDropdown.Picture, LIconRect);
      end
      else
        DrawChevron(LGraphics, LChevronRect, IsPopupOpen, $007A7171);

      LRightReserve := 30;
    end;

    if IsClearButtonVisible then
    begin
      FClearBtnRect := Rect(Width - LRightReserve - 20, (Height - 18) div 2,
        Width - LRightReserve - 2, ((Height - 18) div 2) + 18);
      DrawClearButton(LGraphics, FClearBtnRect);
      Inc(LRightReserve, 22);
    end
    else
      FClearBtnRect := Rect(0, 0, 0, 0);

    // 4. Conteudo: Chips selecionaveis (csmMultiple) OU Texto unico (csmSingle)
    LPadLeft := Max(11, Round(LInset) + (Round(LRadius) div 3) + 6);
    LContentRect := Rect(LPadLeft, Round(LInset), Width - LRightReserve - 2,
      Height - Round(LInset));

    if (FSelectionMode = csmMultiple) and (FSelectedItems.Count > 0) then
    begin
      DrawMultiSelectChips(LGraphics, LContentRect);
    end
    else
    begin
      SetLength(FChipHits, 0);
      Canvas.Font.Assign(Font);
      Canvas.Brush.Style := bsClear;
      if (FSelectionMode = csmSingle) and (FItemIndex >= 0) and
         (FItemIndex < FItems.Count) then
      begin
        LText := FItems[FItemIndex];
        if Enabled then
          Canvas.Font.Color := Font.Color
        else
          Canvas.Font.Color := $00A1A1AA;
      end
      else
      begin
        LText := FPlaceholder;
        Canvas.Font.Color := $007A7171;
      end;

      LTextRect := LContentRect;
      DrawText(Canvas.Handle, PChar(LText), -1, LTextRect,
        DT_LEFT or DT_VCENTER or DT_SINGLELINE or DT_END_ELLIPSIS or DT_NOPREFIX);
    end;
  finally
    LGraphics.Free;
  end;
end;

procedure TFluiComboBox4D.SetBackgroundColor(const Value: TColor);
begin
  if FBackgroundColor <> Value then
  begin
    FBackgroundColor := Value;
    Invalidate;
  end;
end;

procedure TFluiComboBox4D.SetDisabledColor(const Value: TColor);
begin
  if FDisabledColor <> Value then
  begin
    FDisabledColor := Value;
    Invalidate;
  end;
end;

procedure TFluiComboBox4D.SetBorderColor(const Value: TColor);
begin
  if FBorderColor <> Value then
  begin
    FBorderColor := Value;
    Invalidate;
  end;
end;

procedure TFluiComboBox4D.SetHoverBorderColor(const Value: TColor);
begin
  if FHoverBorderColor <> Value then
  begin
    FHoverBorderColor := Value;
    Invalidate;
  end;
end;

procedure TFluiComboBox4D.SetBorderWidth(const Value: Single);
var
  LVal: Single;
begin
  LVal := Max(0.0, Value);
  if FBorderWidth <> LVal then
  begin
    FBorderWidth := LVal;
    Invalidate;
  end;
end;

procedure TFluiComboBox4D.SetCorners(const Value: TFluiCorners);
begin
  if FCorners <> Value then
  begin
    FCorners := Value;
    Invalidate;
  end;
end;

procedure TFluiComboBox4D.SetDropDownCount(const Value: Integer);
var
  LVal: Integer;
begin
  LVal := Max(1, Value);
  if FDropDownCount <> LVal then
  begin
    FDropDownCount := LVal;
    if Assigned(FPopup) then
      FPopup.CalculateHeight;
  end;
end;

procedure TFluiComboBox4D.SetFocusedColor(const Value: TColor);
begin
  if FFocusedColor <> Value then
  begin
    FFocusedColor := Value;
    Invalidate;
  end;
end;

procedure TFluiComboBox4D.SetHoverColor(const Value: TColor);
begin
  if FHoverColor <> Value then
  begin
    FHoverColor := Value;
    Invalidate;
  end;
end;

procedure TFluiComboBox4D.SetChipColor(const Value: TColor);
begin
  if FChipColor <> Value then
  begin
    FChipColor := Value;
    Invalidate;
  end;
end;

procedure TFluiComboBox4D.SetChipTextColor(const Value: TColor);
begin
  if FChipTextColor <> Value then
  begin
    FChipTextColor := Value;
    Invalidate;
  end;
end;

procedure TFluiComboBox4D.SetChipBorderColor(const Value: TColor);
begin
  if FChipBorderColor <> Value then
  begin
    FChipBorderColor := Value;
    Invalidate;
  end;
end;

procedure TFluiComboBox4D.SetChipRounding(const Value: Integer);
var
  LVal: Integer;
begin
  LVal := Max(0, Value);
  if FChipRounding <> LVal then
  begin
    FChipRounding := LVal;
    Invalidate;
  end;
end;

procedure TFluiComboBox4D.SetIconDropdown(const Value: TFluiComboBoxIcon);
begin
  FIconDropdown.Assign(Value);
end;

procedure TFluiComboBox4D.SetIconSearch(const Value: TFluiComboBoxIcon);
begin
  FIconSearch.Assign(Value);
end;

procedure TFluiComboBox4D.SetItemIndex(const Value: Integer);
begin
  if FItemIndex <> Value then
  begin
    FItemIndex := Value;
    Invalidate;
    if Assigned(FOnChange) then
      FOnChange(Self);
  end;
end;

procedure TFluiComboBox4D.SetItems(const Value: TStrings);
begin
  FItems.Assign(Value);
end;

procedure TFluiComboBox4D.SetSelectedItems(const Value: TStrings);
begin
  FSelectedItems.Assign(Value);
end;

procedure TFluiComboBox4D.SetSelectionMode(const Value: TFluiComboSelectionMode);
begin
  if FSelectionMode <> Value then
  begin
    FSelectionMode := Value;
    RecalcAutoHeight;
    Invalidate;
    if Assigned(FPopup) and FPopup.Visible then
      FPopup.FList.Invalidate;
  end;
end;

procedure TFluiComboBox4D.SetAllowCreateItems(const Value: Boolean);
begin
  FAllowCreateItems := Value;
end;

procedure TFluiComboBox4D.SetShowSearch(const Value: Boolean);
begin
  if FShowSearch <> Value then
  begin
    FShowSearch := Value;
    if Assigned(FPopup) then
      FPopup.CalculateHeight;
  end;
end;

procedure TFluiComboBox4D.SetShowClearButton(const Value: Boolean);
begin
  if FShowClearButton <> Value then
  begin
    FShowClearButton := Value;
    RecalcAutoHeight;
    Invalidate;
  end;
end;

procedure TFluiComboBox4D.SetShowFocusRing(const Value: Boolean);
begin
  if FShowFocusRing <> Value then
  begin
    FShowFocusRing := Value;
    Invalidate;
  end;
end;

procedure TFluiComboBox4D.SetAutoGrowHeight(const Value: Boolean);
begin
  if FAutoGrowHeight <> Value then
  begin
    FAutoGrowHeight := Value;
    RecalcAutoHeight;
    Invalidate;
  end;
end;

procedure TFluiComboBox4D.SetMinHeight(const Value: Integer);
begin
  FMinHeight := Max(28, Value);
  RecalcAutoHeight;
end;

procedure TFluiComboBox4D.SetMaxHeight(const Value: Integer);
begin
  FMaxHeight := Max(FMinHeight, Value);
  RecalcAutoHeight;
end;

procedure TFluiComboBox4D.SetMaxSelections(const Value: Integer);
begin
  FMaxSelections := Max(0, Value);
end;

procedure TFluiComboBox4D.SetPlaceholder(const Value: string);
begin
  if FPlaceholder <> Value then
  begin
    FPlaceholder := Value;
    Invalidate;
  end;
end;

procedure TFluiComboBox4D.SetSearchPlaceholder(const Value: string);
begin
  if FSearchPlaceholder <> Value then
  begin
    FSearchPlaceholder := Value;
    if Assigned(FPopup) then
      FPopup.FSearchEdit.TextHint := Value;
  end;
end;

procedure TFluiComboBox4D.SetPopupBackgroundColor(const Value: TColor);
begin
  FPopupBackgroundColor := Value;
  if Assigned(FPopup) then
  begin
    FPopup.Color := Value;
    FPopup.FList.Color := Value;
    FPopup.Invalidate;
  end;
end;

procedure TFluiComboBox4D.SetPopupBorderColor(const Value: TColor);
begin
  FPopupBorderColor := Value;
  if Assigned(FPopup) then
    FPopup.Invalidate;
end;

procedure TFluiComboBox4D.SetPopupItemHoverColor(const Value: TColor);
begin
  FPopupItemHoverColor := Value;
  if Assigned(FPopup) then
    FPopup.FList.Invalidate;
end;

procedure TFluiComboBox4D.SetPopupSearchColor(const Value: TColor);
begin
  FPopupSearchColor := Value;
  if Assigned(FPopup) then
  begin
    FPopup.FSearchPanel.Color := Value;
    FPopup.FSearchEdit.Color := Value;
    FPopup.Invalidate;
  end;
end;

procedure TFluiComboBox4D.SetRounding(const Value: Integer);
var
  LVal: Integer;
begin
  LVal := Max(0, Value);
  if FRounding <> LVal then
  begin
    FRounding := LVal;
    Invalidate;
  end;
end;

procedure TFluiComboBox4D.SetPopupRounding(const Value: Integer);
var
  LVal: Integer;
begin
  LVal := Max(0, Value);
  if FPopupRounding <> LVal then
  begin
    FPopupRounding := LVal;
    if Assigned(FPopup) then
    begin
      FPopup.ApplyWindowRegion;
      FPopup.Invalidate;
    end;
  end;
end;

procedure TFluiComboBox4D.WMKillFocus(var Message: TWMKillFocus);
begin
  inherited;
  FIsFocused := False;
  Invalidate;
end;

procedure TFluiComboBox4D.WMSetFocus(var Message: TWMSetFocus);
begin
  inherited;
  FIsFocused := True;
  Invalidate;
end;

procedure TFluiComboBox4D.UpdateLayout;
begin
  RecalcAutoHeight;
  Invalidate;
end;

procedure TFluiComboBox4D.Loaded;
begin
  inherited Loaded;
  UpdateLayout;
end;

procedure TFluiComboBox4D.CreateWnd;
begin
  inherited CreateWnd;
  RecalcAutoHeight;
end;

procedure TFluiComboBox4D.Resize;
begin
  inherited Resize;
  Invalidate;
end;

procedure TFluiComboBox4D.CMEnabledChanged(var Message: TMessage);
begin
  inherited;
  if Enabled then
    Cursor := crHandPoint
  else
    Cursor := crDefault;
  Invalidate;
end;

procedure TFluiComboBox4D.CMFontChanged(var Message: TMessage);
begin
  inherited;
  RecalcAutoHeight;
  Invalidate;
end;

end.
