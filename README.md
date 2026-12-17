<p align="center">
  <img src="assets/FLUI-logo.png" alt="FLUI ComboBox 4D Logo" width="280">
</p>

<h1 align="center">FluiComboBox4D</h1>

<p align="center">
  <strong>Componente moderno de ComboBox e Multi-Select com chips/tags para Delphi VCL, com renderização vetorial GDI+, busca integrada, criação dinâmica de itens e personalização visual completa.</strong>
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

- 🏷️ **Modo Multi-Seleção com Chips (`SelectionMode = csmMultiple`):** selecione múltiplos itens com checkboxes vetoriais GDI+ no dropdown, remova chips individualmente clicando no `×` (ou via `Backspace`) e limpe tudo em um clique (`ShowClearButton`).
- ➕ **Criação Dinâmica de Itens (`AllowCreateItems`):** digite um termo novo no campo de busca do dropdown e clique em `+ Adicionar "<item>"` (ou pressione `Enter`) para criar e selecionar o item instantaneamente.
- 📐 **Auto-ajuste de Altura ou Modo Compacto (`AutoGrowHeight`):** expanda automaticamente em múltiplas linhas (`MinHeight`..`MaxHeight`) ou mantenha linha única com badge `+N` para itens excedentes.
- 🔎 **Busca integrada (`ShowSearch`):** o dropdown possui um campo de pesquisa com lupa vetorial GDI+ que filtra em tempo real.
- 🎨 **Renderização GDI+ anti-aliased:** bordas arredondadas perfeitas sem artefatos externos, focus ring suave (`ShowFocusRing`), sombra no popup e seta vetorial que gira ao abrir.
- 🧩 **Cantos configuráveis:** `Rounding`, `PopupRounding` e `Corners` permitem arredondar todos ou apenas os cantos desejados (incluindo formato pílula).
- ⌨️ **Teclado:** navegação pelas setas, `Enter`/`Space` para alternar seleção, `Backspace` para remover o último chip e `Esc` para fechar.

---

## 🖥️ Projeto Demo

<p align="center">
  <img src="assets/demo-preview.png" alt="Demonstração interativa do FluiComboBox4D" width="850">
</p>

O repositório inclui uma aplicação VCL interativa em [`demo/`](demo/), no padrão visual **FLUI** (fonte Google Sans e logo oficial):

- **Seleção Única** com busca e criação dinâmica de novos itens.
- **Formato Pílula** (`Rounding = 20`) com bordas suaves sem artefatos.
- **Multi-Seleção Compacta** (`AutoGrowHeight = False`) com chips verdes e contador `+N`.
- **Multi-Seleção com Chips** (`AutoGrowHeight = True`), checkboxes GDI+ no dropdown, remoção individual no `×` do chip, botão limpar tudo e criação de novas tags.
- Exibe eventos `OnSelect`, `OnItemAdd`, `OnItemRemove` e `OnItemCreate` em tempo real.

---

## 📋 Propriedades Principais

| Propriedade | Tipo | Descrição |
| --- | --- | --- |
| `Items` | `TStrings` | Lista de itens exibidos no dropdown. |
| `SelectedItems` | `TStrings` | Lista de itens selecionados no modo `csmMultiple`. |
| `SelectionMode` | `TFluiComboSelectionMode` | `csmSingle` (padrão) ou `csmMultiple` (chips selecionáveis). |
| `AllowCreateItems` | `Boolean` | Permite digitar na busca e adicionar novos itens dinamicamente. |
| `AutoGrowHeight` | `Boolean` | Expande automaticamente em múltiplas linhas no modo `csmMultiple` (ou exibe `+N` se `False`). |
| `MinHeight` / `MaxHeight` | `Integer` | Limites de altura quando `AutoGrowHeight = True`. |
| `MaxSelections` | `Integer` | Limite máximo de itens selecionáveis (`0` = ilimitado). |
| `ShowSearch` / `ShowClearButton` | `Boolean` | Controla visibilidade da busca no popup e do botão limpar tudo. |
| `ShowFocusRing` | `Boolean` | Exibe anel de foco suave ao focar ou abrir o dropdown. |
| `ChipColor` / `ChipTextColor` / `ChipBorderColor` / `ChipRounding` | `TColor` / `Integer` | Personalização completa dos chips no modo multi-seleção. |
| `ItemIndex` | `Integer` | Índice do item selecionado no modo `csmSingle` (`-1` = nenhum). |
| `OnItemAdd` / `OnItemRemove` / `OnItemCreate` | `TFluiComboItemEvent` | Disparados ao adicionar, remover ou criar um novo item. |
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

  // Exemplo em modo Multi-Seleção com chips adicionáveis/removíveis:
  LCombo.SelectionMode := csmMultiple;
  LCombo.AllowCreateItems := True;
  LCombo.AutoGrowHeight := True;
  LCombo.AddSelectedItem('Brasil');
  LCombo.AddSelectedItem('Portugal');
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
