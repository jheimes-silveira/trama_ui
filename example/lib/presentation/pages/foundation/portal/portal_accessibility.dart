import 'package:flutter/material.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Accessibility guide (WCAG 2.1 AA) for [TrPortal].
class PortalAccessibilityPage extends StatelessWidget {
  /// Creates a [PortalAccessibilityPage].
  const PortalAccessibilityPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DocumentationPage(
      title: 'TrPortal — Acessibilidade',
      description:
          'Boas práticas WCAG 2.1 AA para overlays ancorados, teclado virtual (viewInsets) e descarte seguro.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Critérios WCAG 2.1 AA Atendidos',
            description: 'Posicionamento seguro e preservação de contexto.',
            child: Column(
              children: const <Widget>[
                UsageRule(
                  rule: '1.4.10 Reflow / Viewport Segura',
                  description:
                      'Aplica flip/shift respeitando viewportPadding e MediaQuery.viewInsetsOf(context) para evitar corte por teclado virtual.',
                ),
                UsageRule(
                  rule: '1.3.2 Sequência Significativa',
                  description:
                      'Usa OverlayPortal preservando herança de Theme, Directionality e Localizations do target.',
                ),
                UsageRule(
                  rule: 'RTL Nativo',
                  description:
                      'Resolve AlignmentGeometry (AlignmentDirectional) conforme Directionality do BuildContext.',
                ),
              ],
            ),
          ),
          const ComponentSection(
            title: 'Boas Práticas (Do & Don\'t)',
            description: 'Uso seguro de controllers e sobreposições.',
            child: DoAndDontList(
              items: <DoAndDontItem>[
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Descarte TrPortalController externo em dispose()',
                  description:
                      'Quando passar controller próprio, chame controller.dispose() no State proprietário.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não deixe overlays abertos sem saída via teclado',
                  description:
                      'Em Popovers e Menus sobre TrPortal, associe Escape e TapRegion para fechamento acessível.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
