import 'package:trama_ui/src/iconography/tr_icon_data.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

/// Registro de ícones do DS usando Phosphor Icons com estrutura plana.
///
/// Uso: `TrIcon(TrIcons.arrowBack)`,
/// `TrIconButton(onPressed: fn, icon: TrIcons.search)`.
abstract final class TrIcons {
  TrIcons._();

  // Navegação e núcleo de e-commerce
  static final home = TrIconData(
    PhosphorIcons.house(),
    semanticLabel: 'Início',
  );
  static final favorite = TrIconData(
    PhosphorIcons.heart(),
    semanticLabel: 'Favoritos',
  );
  static final account = TrIconData(
    PhosphorIcons.user(),
    semanticLabel: 'Conta',
  );
  static final bag = TrIconData(
    PhosphorIcons.shoppingBag(),
    semanticLabel: 'Sacola',
  );
  static final parcel = TrIconData(
    PhosphorIcons.package(),
    semanticLabel: 'Pacote',
  );
  static final search = TrIconData(
    PhosphorIcons.magnifyingGlass(),
    semanticLabel: 'Buscar',
  );
  static final help = TrIconData(
    PhosphorIcons.question(),
    semanticLabel: 'Ajuda',
  );
  static final cart = TrIconData(
    PhosphorIcons.shoppingCart(),
    semanticLabel: 'Carrinho',
  );
  static final categories = TrIconData(
    PhosphorIcons.squaresFour(),
    semanticLabel: 'Categorias',
  );
  static final addShoppingCart = TrIconData(
    PhosphorIcons.shoppingCartSimple(),
    semanticLabel: 'Adicionar ao carrinho',
  );
  static final inventory = TrIconData(
    PhosphorIcons.stack(),
    semanticLabel: 'Estoque',
  );
  static final removeShoppingCart = TrIconData(
    PhosphorIcons.shoppingCartSimple(),
    semanticLabel: 'Indisponível',
  );
  static final hanger = TrIconData(
    PhosphorIcons.coatHanger(),
    semanticLabel: 'Vestuário',
  );
  static final tag = TrIconData(PhosphorIcons.tag(), semanticLabel: 'Etiqueta');

  // Componentes de interface e ações
  static final arrowBack = TrIconData(
    PhosphorIcons.arrowLeft(),
    semanticLabel: 'Voltar',
  );
  static final close = TrIconData(PhosphorIcons.x(), semanticLabel: 'Fechar');
  static final menu = TrIconData(PhosphorIcons.list(), semanticLabel: 'Menu');
  static final chevronDown = TrIconData(
    PhosphorIcons.caretDown(),
    semanticLabel: 'Expandir',
  );
  static final chevronRight = TrIconData(
    PhosphorIcons.caretRight(),
    semanticLabel: 'Avançar',
  );
  static final caretRight = TrIconData(
    PhosphorIcons.caretRight(),
    semanticLabel: 'Avançar',
  );
  static final arrowForward = TrIconData(
    PhosphorIcons.arrowRight(),
    semanticLabel: 'Seguinte',
  );
  static final refresh = TrIconData(
    PhosphorIcons.arrowClockwise(),
    semanticLabel: 'Atualizar',
  );
  static final tune = TrIconData(
    PhosphorIcons.faders(),
    semanticLabel: 'Filtros',
  );
  static final add = TrIconData(PhosphorIcons.plus(), semanticLabel: 'Mais');
  static final remove = TrIconData(
    PhosphorIcons.minus(),
    semanticLabel: 'Menos',
  );
  static final radioOff = TrIconData(
    PhosphorIcons.circle(),
    semanticLabel: 'Não selecionado',
  );
  static final radioOn = TrIconData(
    PhosphorIcons.checkCircle(),
    semanticLabel: 'Selecionado',
  );
  static final imageBroken = TrIconData(
    PhosphorIcons.imageBroken(),
    semanticLabel: 'Imagem indisponível',
  );
  static final notifications = TrIconData(
    PhosphorIcons.bell(),
    semanticLabel: 'Notificações',
  );
  static final share = TrIconData(
    PhosphorIcons.shareNetwork(),
    semanticLabel: 'Compartilhar',
  );
  static final star = TrIconData(
    PhosphorIcons.star(),
    semanticLabel: 'Avaliação',
  );
  static final chat = TrIconData(
    PhosphorIcons.chatCircleDots(),
    semanticLabel: 'Mensagens',
  );
  static final locationOn = TrIconData(
    PhosphorIcons.mapPin(),
    semanticLabel: 'Localização',
  );
  static final checkCircle = TrIconData(
    PhosphorIcons.checkCircle(),
    semanticLabel: 'Sucesso',
  );
  static final info = TrIconData(
    PhosphorIcons.info(),
    semanticLabel: 'Informação',
  );
  static final error = TrIconData(
    PhosphorIcons.warningCircle(),
    semanticLabel: 'Erro',
  );
  static final sun = TrIconData(
    PhosphorIcons.sun(),
    semanticLabel: 'Tema claro',
  );
  static final moon = TrIconData(
    PhosphorIcons.moon(),
    semanticLabel: 'Tema escuro',
  );
  static final brightnessAuto = TrIconData(
    PhosphorIcons.circleHalf(),
    semanticLabel: 'Tema do sistema',
  );
  static final palette = TrIconData(
    PhosphorIcons.palette(),
    semanticLabel: 'Paleta',
  );
  static final typography = TrIconData(
    PhosphorIcons.textT(),
    semanticLabel: 'Tipografia',
  );
  static final colorLens = TrIconData(
    PhosphorIcons.palette(),
    semanticLabel: 'Cores',
  );
  static final ruler = TrIconData(
    PhosphorIcons.ruler(),
    semanticLabel: 'Medidas',
  );
  static final visibility = TrIconData(
    PhosphorIcons.eye(),
    semanticLabel: 'Mostrar senha',
  );
  static final visibilityOff = TrIconData(
    PhosphorIcons.eyeSlash(),
    semanticLabel: 'Ocultar senha',
  );
  static final copy = TrIconData(
    PhosphorIcons.copy(),
    semanticLabel: 'Copiar',
  );
  static final paperPlane = TrIconData(
    PhosphorIcons.paperPlaneTilt(),
    semanticLabel: 'Enviar',
  );
  static final dotsSixVertical = TrIconData(
    PhosphorIcons.dotsSixVertical(),
    semanticLabel: 'Reordenar',
  );
  static final moreVertical = TrIconData(
    PhosphorIcons.dotsThreeVertical(),
    semanticLabel: 'Mais opções',
  );
  static final magicWand = TrIconData(
    PhosphorIcons.magicWand(),
    semanticLabel: 'IA',
  );

  static final chartBar = TrIconData(
    PhosphorIcons.chartBar(),
    semanticLabel: 'Gráfico',
  );

  static final users = TrIconData(
    PhosphorIcons.users(),
    semanticLabel: 'Clientes',
  );

  static final fileText = TrIconData(
    PhosphorIcons.fileText(),
    semanticLabel: 'Documento',
  );

  static final signOut = TrIconData(
    PhosphorIcons.signOut(),
    semanticLabel: 'Sair',
  );

  static final calendar = TrIconData(
    PhosphorIcons.calendar(),
    semanticLabel: 'Calendário',
  );

  static final bank = TrIconData(
    PhosphorIcons.bank(),
    semanticLabel: 'Banco',
  );

  static final currencyCircleDollar = TrIconData(
    PhosphorIcons.currencyCircleDollar(),
    semanticLabel: 'Dinheiro',
  );

  static final check = TrIconData(
    PhosphorIcons.check(),
    semanticLabel: 'Check',
  );

  static final warning = TrIconData(
    PhosphorIcons.warning(),
    semanticLabel: 'Aviso',
  );

  static final key = TrIconData(
    PhosphorIcons.key(),
    semanticLabel: 'Chave/Senha',
  );

  static final uploadSimple = TrIconData(
    PhosphorIcons.uploadSimple(),
    semanticLabel: 'Upload',
  );

  static final upload = TrIconData(
    PhosphorIcons.upload(),
    semanticLabel: 'Upload',
  );

  static final list = TrIconData(
    PhosphorIcons.list(),
    semanticLabel: 'Lista',
  );

  static final receipt = TrIconData(
    PhosphorIcons.receipt(),
    semanticLabel: 'Recibo',
  );

  static final buildings = TrIconData(
    PhosphorIcons.buildings(),
    semanticLabel: 'Edifícios',
  );

  static final schedule = TrIconData(
    PhosphorIcons.clock(),
    semanticLabel: 'Horário',
  );

  static final cancel = TrIconData(
    PhosphorIcons.xCircle(),
    semanticLabel: 'Cancelar',
  );

  static final searchOff = TrIconData(
    PhosphorIcons.magnifyingGlassMinus(),
    semanticLabel: 'Busca vazia',
  );

  static final arrowDropDown = TrIconData(
    PhosphorIcons.caretDown(),
    semanticLabel: 'Dropdown',
  );

  static final caretDown = TrIconData(
    PhosphorIcons.caretDown(),
    semanticLabel: 'Expandir',
  );

  // Marcas e integrações
  static final nuvemshop = TrIconData(
    PhosphorIcons.shoppingBag(),
    semanticLabel: 'Nuvemshop',
  );
  static final shopify = TrIconData(
    PhosphorIcons.shoppingBag(),
    semanticLabel: 'Shopify',
  );
  static final vtex = TrIconData(
    PhosphorIcons.cube(),
    semanticLabel: 'VTEX',
  );
  static final woocommerce = TrIconData(
    PhosphorIcons.shoppingBag(),
    semanticLabel: 'WooCommerce',
  );

  static final arrowsOutCardinal = TrIconData(
    PhosphorIcons.arrowsOutCardinal(),
    semanticLabel: 'Expandir',
  );

  static final arrowsInCardinal = TrIconData(
    PhosphorIcons.arrowsInCardinal(),
    semanticLabel: 'Recolher',
  );

  // Negócios e corporativo
  static final business = TrIconData(
    PhosphorIcons.buildings(),
    semanticLabel: 'Empresa',
  );
  static final person = TrIconData(
    PhosphorIcons.user(),
    semanticLabel: 'Pessoa',
  );
  static final group = TrIconData(
    PhosphorIcons.users(),
    semanticLabel: 'Grupo',
  );

  // Paginação
  static final firstPage = TrIconData(
    PhosphorIcons.caretLineLeft(),
    semanticLabel: 'Primeira página',
  );
  static final lastPage = TrIconData(
    PhosphorIcons.caretLineRight(),
    semanticLabel: 'Última página',
  );
  static final chevronLeft = TrIconData(
    PhosphorIcons.caretLeft(),
    semanticLabel: 'Anterior',
  );

  // Imagens e mídia
  static final image = TrIconData(
    PhosphorIcons.image(),
    semanticLabel: 'Imagem',
  );
  static final images = TrIconData(
    PhosphorIcons.images(),
    semanticLabel: 'Imagens',
  );
  static final slideshow = TrIconData(
    PhosphorIcons.slideshow(),
    semanticLabel: 'Apresentação',
  );
  static final file = TrIconData(
    PhosphorIcons.file(),
    semanticLabel: 'Arquivo',
  );
  static final folder = TrIconData(
    PhosphorIcons.folder(),
    semanticLabel: 'Pasta',
  );
  static final link = TrIconData(
    PhosphorIcons.link(),
    semanticLabel: 'Link',
  );
  static final bookmark = TrIconData(
    PhosphorIcons.bookmark(),
    semanticLabel: 'Marcador',
  );
  static final heart = TrIconData(
    PhosphorIcons.heart(),
    semanticLabel: 'Favorito',
  );
  static final flag = TrIconData(
    PhosphorIcons.flag(),
    semanticLabel: 'Bandeira',
  );
  static final gear = TrIconData(
    PhosphorIcons.gear(),
    semanticLabel: 'Configuração',
  );

  // Negócios e trabalho
  static final user = TrIconData(
    PhosphorIcons.user(),
    semanticLabel: 'Usuário',
  );
  static final briefcase = TrIconData(
    PhosphorIcons.briefcase(),
    semanticLabel: 'Maleta',
  );
  static final chartLine = TrIconData(
    PhosphorIcons.chartLine(),
    semanticLabel: 'Gráfico de linha',
  );
  static final userCircle = TrIconData(
    PhosphorIcons.userCircle(),
    semanticLabel: 'Perfil',
  );

  // Categorias e comércio
  static final deviceMobile = TrIconData(
    PhosphorIcons.deviceMobile(),
    semanticLabel: 'Celular',
  );
  static final tShirt = TrIconData(
    PhosphorIcons.tShirt(),
    semanticLabel: 'Camisa',
  );
  static final coffee = TrIconData(
    PhosphorIcons.coffee(),
    semanticLabel: 'Café',
  );
  static final armchair = TrIconData(
    PhosphorIcons.armchair(),
    semanticLabel: 'Poltrona',
  );
  static final soccerBall = TrIconData(
    PhosphorIcons.soccerBall(),
    semanticLabel: 'Futebol',
  );
  static final plant = TrIconData(
    PhosphorIcons.plant(),
    semanticLabel: 'Planta',
  );
  static final storefront = TrIconData(
    PhosphorIcons.storefront(),
    semanticLabel: 'Loja',
  );
  static final factory = TrIconData(
    PhosphorIcons.factory(),
    semanticLabel: 'Fábrica',
  );

  // Elementos de interface
  static final circle = TrIconData(
    PhosphorIcons.circle(),
    semanticLabel: 'Círculo',
  );
  static final plus = TrIconData(
    PhosphorIcons.plus(),
    semanticLabel: 'Mais',
  );
  static final pencil = TrIconData(
    PhosphorIcons.pencil(),
    semanticLabel: 'Editar',
  );
  static final download = TrIconData(
    PhosphorIcons.download(),
    semanticLabel: 'Baixar',
  );
  static final arrowRight = TrIconData(
    PhosphorIcons.arrowRight(),
    semanticLabel: 'Avançar',
  );

  // Paginação e navegação
  static final pagination = TrIconData(
    PhosphorIcons.rows(),
    semanticLabel: 'Paginação',
  );
  static final arrowsClockwise = TrIconData(
    PhosphorIcons.arrowsClockwise(),
    semanticLabel: 'Atualizar',
  );

  // Layout
  static final square = TrIconData(
    PhosphorIcons.square(),
    semanticLabel: 'Quadrado',
  );
  static final rectangle = TrIconData(
    PhosphorIcons.rectangle(),
    semanticLabel: 'Retângulo',
  );
  static final gridNine = TrIconData(
    PhosphorIcons.gridNine(),
    semanticLabel: 'Grade 9',
  );
  static final gridFour = TrIconData(
    PhosphorIcons.gridFour(),
    semanticLabel: 'Grade 4',
  );
  static final appWindow = TrIconData(
    PhosphorIcons.appWindow(),
    semanticLabel: 'Janela',
  );
  static final browser = TrIconData(
    PhosphorIcons.browser(),
    semanticLabel: 'Navegador',
  );
  static final bell = TrIconData(
    PhosphorIcons.bell(),
    semanticLabel: 'Notificação',
  );
  static final barbell = TrIconData(
    PhosphorIcons.barbell(),
    semanticLabel: 'Haltere',
  );
  static final flowArrow = TrIconData(
    PhosphorIcons.flowArrow(),
    semanticLabel: 'Fluxo',
  );
  static final arrowLeftRight = TrIconData(
    PhosphorIcons.arrowsLeftRight(),
    semanticLabel: 'Setas horizontais',
  );

  // Status
  static final notification = TrIconData(
    PhosphorIcons.notification(),
    semanticLabel: 'Notificação',
  );
  static final hourglass = TrIconData(
    PhosphorIcons.hourglass(),
    semanticLabel: 'Ampulheta',
  );

  // Alias
  static final TrIconData squaresFour = categories;

  // Documentação e guias
  static final diamond = TrIconData(
    PhosphorIcons.diamond(),
    semanticLabel: 'Design System',
  );
  static final principle = TrIconData(
    PhosphorIcons.scales(),
    semanticLabel: 'Princípios',
  );
  static final rocket = TrIconData(
    PhosphorIcons.rocket(),
    semanticLabel: 'Começar',
  );
  static final foundation = TrIconData(
    PhosphorIcons.cube(),
    semanticLabel: 'Fundamentos',
  );
  static final widgets = TrIconData(
    PhosphorIcons.gauge(),
    semanticLabel: 'Componentes',
  );
  static final speed = TrIconData(
    PhosphorIcons.lightning(),
    semanticLabel: 'Velocidade',
  );
  static final loop = TrIconData(
    PhosphorIcons.arrowsClockwise(),
    semanticLabel: 'Loop',
  );
  static final flash = TrIconData(
    PhosphorIcons.lightning(),
    semanticLabel: 'Flash',
  );
  static final lightbulb = TrIconData(
    PhosphorIcons.lightbulb(),
    semanticLabel: 'Dica',
  );
  static final bookOpen = TrIconData(
    PhosphorIcons.bookOpen(),
    semanticLabel: 'Documentação',
  );
  static final play = TrIconData(
    PhosphorIcons.play(),
    semanticLabel: 'Play',
  );
  static final cube = TrIconData(
    PhosphorIcons.cube(),
    semanticLabel: 'Cubo',
  );
  static final shadow = TrIconData(
    PhosphorIcons.drop(),
    semanticLabel: 'Sombra',
  );
  static final accessibility = TrIconData(
    PhosphorIcons.handPalm(),
    semanticLabel: 'Acessibilidade',
  );
  static final lightning = TrIconData(
    PhosphorIcons.lightning(),
    semanticLabel: 'Relâmpago',
  );
  static final puzzle = TrIconData(
    PhosphorIcons.puzzlePiece(),
    semanticLabel: 'Quebra-cabeça',
  );
  static final caretUp = TrIconData(
    PhosphorIcons.caretUp(),
    semanticLabel: 'Recolher',
  );

  // Ícones de componentes
  static final button = TrIconData(
    PhosphorIcons.cursor(),
    semanticLabel: 'Botão',
  );
  static final textField = TrIconData(
    PhosphorIcons.textbox(),
    semanticLabel: 'Campo de texto',
  );
  static final card = TrIconData(
    PhosphorIcons.creditCard(),
    semanticLabel: 'Card',
  );
  static final table = TrIconData(
    PhosphorIcons.table(),
    semanticLabel: 'Tabela',
  );
  static final navigation = TrIconData(
    PhosphorIcons.navigationArrow(),
    semanticLabel: 'Navegação',
  );
  static final chart = TrIconData(
    PhosphorIcons.chartLineUp(),
    semanticLabel: 'Gráfico',
  );
}
