<p align="center">
  <img src="assets/FLUI-logo.png" alt="FLUI ComboBox 4D Logo" width="280">
</p>

<h1 align="center">FluiComboBox4D</h1>

<p align="center">
  <strong>Componente moderno de lista suspensa para Delphi VCL, com renderização vetorial em GDI+, busca integrada no dropdown e personalização visual completa.</strong>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Delphi-VCL-red.svg" alt="Delphi VCL">
  <img src="https://img.shields.io/badge/Render-GDI%2B%20Anti--Aliasing-blue.svg" alt="GDI+">
  <img src="https://img.shields.io/badge/Dependencies-Zero-brightgreen.svg" alt="Zero Dependencies">
  <img src="https://img.shields.io/badge/License-MIT-green.svg" alt="License">
  <img src="https://img.shields.io/badge/Platform-Windows-lightgrey.svg" alt="Windows">
</p>

---

## 🌟 Destaques e Recursos

- 🔎 **Busca integrada:** o dropdown possui um campo de pesquisa que filtra os itens enquanto você digita.
- 🎨 **Renderização em GDI+:** bordas suaves, cantos arredondados e sombra no popup.
- 🧩 **Cantos configuráveis:** `Rounding` e `Corners` permitem arredondar apenas os cantos desejados.
- 🖼️ **Ícones personalizáveis:** `IconDropdown` e `IconSearch` aceitam qualquer imagem (PNG, JPEG, bitmap).
- 🌈 **Cores completas:** borda, foco, fundo, hover e todas as cores do popup são configuráveis.
- ⌨️ **Teclado:** navegação pelas setas, `Enter` para selecionar e `Esc` para fechar.

---

## 🖥️ Projeto Demo

<p align="center">
  <img src="assets/demo-preview.png" alt="Demonstração interativa do FluiComboBox4D" width="640">
</p>

O repositório inclui uma aplicação VCL interativa em [`demo/`](demo/), no padrão visual **FLUI** (fonte Google Sans e logo oficial):

- Combo padrão com busca no dropdown.
- Combo personalizado com cantos totalmente arredondados e cor de borda própria.
- Combo com item já selecionado.
- Exibe o evento `OnSelect` em tempo real.
- Compile `demo/DemoComboBox.dpr`. A fonte e a logo são carregadas das pastas `fonts-style` e `assets`.

---

## 📋 Propriedades Principais

| Propriedade | Tipo | Descrição |
| --- | --- | --- |
| `Items` | `TStrings` | Lista de itens exibidos no dropdown. |
| `ItemIndex` | `Integer` | Índice do item selecionado (`-1` = nenhum). |
| `Placeholder` | `string` | Texto exibido quando nenhum item está selecionado. |
| `DropDownCount` | `Integer` | Quantidade máxima de itens visíveis no dropdown. |
| `Rounding` | `Integer` | Raio dos cantos do campo. |
| `PopupRounding` | `Integer` | Raio dos cantos do popup. |
| `Corners` | `TFluiCorners` | Define quais cantos são arredondados. |
| `BorderColor` / `BorderWidth` | `TColor` / `Single` | Cor e espessura da borda. |
| `FocusedColor` | `TColor` | Cor da borda quando o campo está focado. |
| `BackgroundColor` / `HoverColor` | `TColor` | Cores de fundo normal e com o mouse sobre o campo. |
| `PopupBackgroundColor` | `TColor` | Cor de fundo do popup. |
| `PopupBorderColor` | `TColor` | Cor da borda do popup. |
| `PopupItemHoverColor` | `TColor` | Cor do item sob o mouse. |
| `PopupSearchColor` | `TColor` | Cor de fundo do campo de busca. |
| `IconDropdown` / `IconSearch` | `TFluiComboBoxIcon` | Ícones personalizados da seta e da busca. |
| `OnChange` | `TNotifyEvent` | Disparado quando o item selecionado muda. |
| `OnSelect` | `TNotifyEvent` | Disparado quando o usuário escolhe um item. |

---

## 📦 Instalação

1. Abra o Delphi.
2. Vá em `File > Open...` e selecione `FluiComboBox4D.dpk`.
3. No Project Manager, clique com o botão direito no pacote e escolha **Install**.
4. O componente aparecerá na categoria **FLUI** da Tool Palette.

Para uso sem instalar o pacote, adicione a pasta `src` ao Search Path do projeto.

---

## 💻 Exemplo de Uso

```delphi
uses
  FluiComboBox4D;

var
  LCombo: TFluiComboBox4D;
begin
  LCombo := TFluiComboBox4D.Create(Self);
  LCombo.Parent := Self;
  LCombo.SetBounds(30, 30, 260, 38);
  LCombo.Placeholder := 'Selecione um país';
  LCombo.Items.Add('Brasil');
  LCombo.Items.Add('Argentina');
  LCombo.Items.Add('Portugal');
  LCombo.OnSelect := ComboSelect;
end;
```

---

## 🛠️ Tecnologias e Requisitos

- **Embarcadero Delphi:** testado com o compilador do Delphi 12 Athens.
- **Framework:** VCL puro com GDI+ nativo do Windows.
- **Dependências Externas:** Nenhuma.

---

## 🔗 Componentes Relacionados

- [FluiEdit4D](https://github.com/useflui/FluiEdit4D)
- [FluiPanel4D](https://github.com/useflui/FluiPanel4D)
- [FluiToast4D](https://github.com/useflui/FluiToast4D)

---

## 📄 Licença

Este projeto é disponibilizado sob a licença MIT. Sinta-se livre para usar, estudar, modificar e distribuir em projetos pessoais e comerciais.
