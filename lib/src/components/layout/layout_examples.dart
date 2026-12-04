/// Exemplo completo de uso da nova estrutura de layout baseada em TrAdminShell.
///
/// Com o novo layout, as páginas são automaticamente renderizadas dentro
/// dos limites da Área de Conteúdo Central do TrAdminShell.
///
/// Benefícios:
/// 1. Não é necessário usar TrContentSafeArea ou calcular insets do sidebar/header.
/// 2. O conteúdo da página não vaza por baixo dos componentes globais.
/// 3. Quaisquer overlays, popups ou notificações (como top snackbars)
///    criados
///    dentro da página serão posicionados de forma segura dentro
///    do viewport central.
///
/// ========== EXEMPLO 1: Página de Lista Simples ==========
///
/// ```dart
/// class EnterpriseListPage extends StatelessWidget {
///   const EnterpriseListPage({super.key});
///
///   @override
///   Widget build(BuildContext context) {
///     final ds = TrTheme.of(context);
///
///     return Scaffold(
///       backgroundColor: ds.colors.background,
///       body: Padding(
///         padding: EdgeInsets.all(ds.spacing.lg),
///         child: Column(
///           crossAxisAlignment: CrossAxisAlignment.start,
///           children: [
///             // Toolbar com ações
///             _buildToolbar(ds),
///             const SizedBox(height: 16),
///             // Lista de dados
///             Expanded(
///               child: _buildDataTable(),
///             ),
///           ],
///         ),
///       ),
///     );
///   }
///
///   Widget _buildToolbar(TrTheme ds) {
///     return Row(
///       children: [
///         TrButton(
///           onPressed: () {
///             TrGlobalNotificationState.instance.showSuccess(
///               'Carregando escritórios...',
///             );
///           },
///           label: 'Novo Escritório',
///           prefixIcon: TrIcons.plus,
///         ),
///       ],
///     );
///   }
///
///   Widget _buildDataTable() {
///     return TrSDDataTable(
///       columns: const ['Nome', 'CNPJ', 'Status'],
///       rows: const [],
///     );
///   }
/// }
/// ```
///
/// ========== EXEMPLO 2: Página com Alerta/Notificação Segura ==========
///
/// ```dart
/// class DocumentsListPage extends StatefulWidget {
///   const DocumentsListPage({super.key});
///
///   @override
///   State<DocumentsListPage> createState() => _DocumentsListPageState();
/// }
///
/// class _DocumentsListPageState extends State<DocumentsListPage> {
///   @override
///   Widget build(BuildContext context) {
///     final ds = TrTheme.of(context);
///
///     return Scaffold(
///       backgroundColor: ds.colors.background,
///       body: Padding(
///         padding: EdgeInsets.all(ds.spacing.lg),
///         child: Column(
///           children: [
///             Text('Revisão de Documentos', style: ds.typography.titleLarge),
///             const Spacer(),
///             TrButton(
///               label: 'Disparar Notificação na Área Central',
///               onPressed: () {
///                 // Essa notificação é gerada no Overlay local da tela,
///                 // centralizando-se apenas no viewport de conteúdo.
///                 TrGlobalNotificationState.instance.showSuccess(
///                   'Documento processado com sucesso!',
///                 );
///               },
///             ),
///           ],
///         ),
///       ),
///     );
///   }
/// }
/// ```
class LayoutExamples {
  LayoutExamples._();
}
