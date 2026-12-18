# Novidades e Guia de Migração

Este documento reúne as principais novidades de cada versão do `trama_ui` e o que você precisa ajustar ao atualizar seu projeto.

---

## Novidades da `0.3.0`

- **`TrSidebar` completo (Desktop/Web e Mobile):** navegação multinível (`subGroups`) com painel secundário recolhível ou sublista interna (`TrSidebarSubMenuMode`), busca com paleta (`Ctrl+K`), ação principal genérica (`TrSidebarAction`), internacionalização (`TrSidebarLabels`), menu de perfil flutuante (`TrPortal`) e modo mobile autônomo com barra flutuante em pílula, FAB separado e gaveta com drill-down.
- **Novos componentes:** `TrJsonView` (editor e visualizador interativo de JSON) e `TrScheduler` (agenda/calendário completo com eventos).

---

## Notas de migração para a `0.2.0`

Se você está atualizando de versões anteriores à `0.2.0`, fique atento aos seguintes pontos:

1. **Imports Material/Cupertino modulares (Flutter 3.47+):**  
   A partir do Flutter 3.47, `Material` e `Cupertino` foram extraídos do SDK. Substitua:
   - `package:flutter/material.dart` → `package:material_ui/material_ui.dart`
   - `package:flutter/cupertino.dart` → `package:cupertino_ui/cupertino_ui.dart`  
   Ambos já são dependências diretas do `trama_ui`.

2. **`TrFilePicker` sem arrastar e soltar:**  
   O suporte a drag-and-drop foi removido por incompatibilidade das versões atuais de `syncfusion_flutter_pdfviewer`/`file_picker` com `super_drag_and_drop`/`desktop_drop`. A seleção por clique/toque permanece inalterada.

3. **`TrHtmlText` com renderer interno:**  
   A dependência `flutter_html` foi removida (incompatível com `html 0.15.7+`). O componente agora usa um renderer interno sobre `package:html` (parágrafos, ênfase, listas, títulos, citações, blocos de código, links estilizados e imagens), mantendo as APIs auxiliares (`trHtmlDecodeEntities`, `trHtmlLooksLikeHtml`, etc.).

4. **`TrSideMenu`:**  
   A renderização dos itens passou a ser interna; os tipos públicos (`SideMenuController`, `SideMenuItem`) foram mantidos.

---

- ⬅️ [Voltar ao README principal](../../README.md)
