import 'package:trama_ui/src/iconography/tr_icon_data.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

/// Registro de ícones do DS usando Phosphor Icons com estrutura plana.
///
/// Uso: `TrIcon(TrIcons.arrowBack)`,
/// `TrIconButton(onPressed: fn, icon: TrIcons.search)`.
abstract final class TrIcons {
  TrIcons._();

  // Navegação e núcleo de e-commerce
  static const home = TrIconData(
    PhosphorIcons.house,
    semanticLabel: 'Início',
  );
  static const favorite = TrIconData(
    PhosphorIcons.heart,
    semanticLabel: 'Favoritos',
  );
  static const account = TrIconData(
    PhosphorIcons.user,
    semanticLabel: 'Conta',
  );
  static const bag = TrIconData(
    PhosphorIcons.shoppingBag,
    semanticLabel: 'Sacola',
  );
  static const parcel = TrIconData(
    PhosphorIcons.package,
    semanticLabel: 'Pacote',
  );
  static const search = TrIconData(
    PhosphorIcons.magnifyingGlass,
    semanticLabel: 'Buscar',
  );
  static const help = TrIconData(
    PhosphorIcons.question,
    semanticLabel: 'Ajuda',
  );
  static const cart = TrIconData(
    PhosphorIcons.shoppingCart,
    semanticLabel: 'Carrinho',
  );
  static const categories = TrIconData(
    PhosphorIcons.squaresFour,
    semanticLabel: 'Categorias',
  );
  static const addShoppingCart = TrIconData(
    PhosphorIcons.shoppingCartSimple,
    semanticLabel: 'Adicionar ao carrinho',
  );
  static const inventory = TrIconData(
    PhosphorIcons.stack,
    semanticLabel: 'Estoque',
  );
  static const removeShoppingCart = TrIconData(
    PhosphorIcons.shoppingCartSimple,
    semanticLabel: 'Indisponível',
  );
  static const hanger = TrIconData(
    PhosphorIcons.coatHanger,
    semanticLabel: 'Vestuário',
  );
  static const tag = TrIconData(PhosphorIcons.tag, semanticLabel: 'Etiqueta');

  // Componentes de interface e ações
  static const arrowBack = TrIconData(
    PhosphorIcons.arrowLeft,
    semanticLabel: 'Voltar',
  );
  static const close = TrIconData(PhosphorIcons.x, semanticLabel: 'Fechar');
  static const menu = TrIconData(PhosphorIcons.list, semanticLabel: 'Menu');
  static const chevronDown = TrIconData(
    PhosphorIcons.caretDown,
    semanticLabel: 'Expandir',
  );
  static const chevronRight = TrIconData(
    PhosphorIcons.caretRight,
    semanticLabel: 'Avançar',
  );
  static const caretRight = TrIconData(
    PhosphorIcons.caretRight,
    semanticLabel: 'Avançar',
  );
  static const arrowForward = TrIconData(
    PhosphorIcons.arrowRight,
    semanticLabel: 'Seguinte',
  );
  static const refresh = TrIconData(
    PhosphorIcons.arrowClockwise,
    semanticLabel: 'Atualizar',
  );
  static const tune = TrIconData(
    PhosphorIcons.faders,
    semanticLabel: 'Filtros',
  );
  static const add = TrIconData(PhosphorIcons.plus, semanticLabel: 'Mais');
  static const remove = TrIconData(
    PhosphorIcons.minus,
    semanticLabel: 'Menos',
  );
  static const radioOff = TrIconData(
    PhosphorIcons.circle,
    semanticLabel: 'Não selecionado',
  );
  static const radioOn = TrIconData(
    PhosphorIcons.checkCircle,
    semanticLabel: 'Selecionado',
  );
  static const imageBroken = TrIconData(
    PhosphorIcons.imageBroken,
    semanticLabel: 'Imagem indisponível',
  );
  static const notifications = TrIconData(
    PhosphorIcons.bell,
    semanticLabel: 'Notificações',
  );
  static const share = TrIconData(
    PhosphorIcons.shareNetwork,
    semanticLabel: 'Compartilhar',
  );
  static const star = TrIconData(
    PhosphorIcons.star,
    semanticLabel: 'Avaliação',
  );
  static const chat = TrIconData(
    PhosphorIcons.chatCircleDots,
    semanticLabel: 'Mensagens',
  );
  static const locationOn = TrIconData(
    PhosphorIcons.mapPin,
    semanticLabel: 'Localização',
  );
  static const checkCircle = TrIconData(
    PhosphorIcons.checkCircle,
    semanticLabel: 'Sucesso',
  );
  static const info = TrIconData(
    PhosphorIcons.info,
    semanticLabel: 'Informação',
  );
  static const error = TrIconData(
    PhosphorIcons.warningCircle,
    semanticLabel: 'Erro',
  );
  static const sun = TrIconData(
    PhosphorIcons.sun,
    semanticLabel: 'Tema claro',
  );
  static const moon = TrIconData(
    PhosphorIcons.moon,
    semanticLabel: 'Tema escuro',
  );
  static const brightnessAuto = TrIconData(
    PhosphorIcons.circleHalf,
    semanticLabel: 'Tema do sistema',
  );
  static const palette = TrIconData(
    PhosphorIcons.palette,
    semanticLabel: 'Paleta',
  );
  static const typography = TrIconData(
    PhosphorIcons.textT,
    semanticLabel: 'Tipografia',
  );
  static const colorLens = TrIconData(
    PhosphorIcons.palette,
    semanticLabel: 'Cores',
  );
  static const ruler = TrIconData(
    PhosphorIcons.ruler,
    semanticLabel: 'Medidas',
  );
  static const visibility = TrIconData(
    PhosphorIcons.eye,
    semanticLabel: 'Mostrar senha',
  );
  static const visibilityOff = TrIconData(
    PhosphorIcons.eyeSlash,
    semanticLabel: 'Ocultar senha',
  );
  static const copy = TrIconData(
    PhosphorIcons.copy,
    semanticLabel: 'Copiar',
  );
  static const paperPlane = TrIconData(
    PhosphorIcons.paperPlaneTilt,
    semanticLabel: 'Enviar',
  );
  static const dotsSixVertical = TrIconData(
    PhosphorIcons.dotsSixVertical,
    semanticLabel: 'Reordenar',
  );
  static const moreVertical = TrIconData(
    PhosphorIcons.dotsThreeVertical,
    semanticLabel: 'Mais opções',
  );
  static const magicWand = TrIconData(
    PhosphorIcons.magicWand,
    semanticLabel: 'IA',
  );

  static const chartBar = TrIconData(
    PhosphorIcons.chartBar,
    semanticLabel: 'Gráfico',
  );

  static const users = TrIconData(
    PhosphorIcons.users,
    semanticLabel: 'Clientes',
  );

  static const fileText = TrIconData(
    PhosphorIcons.fileText,
    semanticLabel: 'Documento',
  );

  static const signOut = TrIconData(
    PhosphorIcons.signOut,
    semanticLabel: 'Sair',
  );

  static const calendar = TrIconData(
    PhosphorIcons.calendar,
    semanticLabel: 'Calendário',
  );

  static const bank = TrIconData(
    PhosphorIcons.bank,
    semanticLabel: 'Banco',
  );

  static const currencyCircleDollar = TrIconData(
    PhosphorIcons.currencyCircleDollar,
    semanticLabel: 'Dinheiro',
  );

  static const check = TrIconData(
    PhosphorIcons.check,
    semanticLabel: 'Check',
  );

  static const warning = TrIconData(
    PhosphorIcons.warning,
    semanticLabel: 'Aviso',
  );

  static const key = TrIconData(
    PhosphorIcons.key,
    semanticLabel: 'Chave/Senha',
  );

  static const uploadSimple = TrIconData(
    PhosphorIcons.uploadSimple,
    semanticLabel: 'Upload',
  );

  static const upload = TrIconData(
    PhosphorIcons.upload,
    semanticLabel: 'Upload',
  );

  static const list = TrIconData(
    PhosphorIcons.list,
    semanticLabel: 'Lista',
  );

  static const receipt = TrIconData(
    PhosphorIcons.receipt,
    semanticLabel: 'Recibo',
  );

  static const buildings = TrIconData(
    PhosphorIcons.buildings,
    semanticLabel: 'Edifícios',
  );

  static const schedule = TrIconData(
    PhosphorIcons.clock,
    semanticLabel: 'Horário',
  );

  static const cancel = TrIconData(
    PhosphorIcons.xCircle,
    semanticLabel: 'Cancelar',
  );

  static const searchOff = TrIconData(
    PhosphorIcons.magnifyingGlassMinus,
    semanticLabel: 'Busca vazia',
  );

  static const arrowDropDown = TrIconData(
    PhosphorIcons.caretDown,
    semanticLabel: 'Dropdown',
  );

  static const caretDown = TrIconData(
    PhosphorIcons.caretDown,
    semanticLabel: 'Expandir',
  );

  // Marcas e integrações
  static const nuvemshop = TrIconData(
    PhosphorIcons.shoppingBag,
    semanticLabel: 'Nuvemshop',
  );
  static const shopify = TrIconData(
    PhosphorIcons.shoppingBag,
    semanticLabel: 'Shopify',
  );
  static const vtex = TrIconData(
    PhosphorIcons.cube,
    semanticLabel: 'VTEX',
  );
  static const woocommerce = TrIconData(
    PhosphorIcons.shoppingBag,
    semanticLabel: 'WooCommerce',
  );

  static const arrowsOutCardinal = TrIconData(
    PhosphorIcons.arrowsOutCardinal,
    semanticLabel: 'Expandir',
  );

  static const arrowsInCardinal = TrIconData(
    PhosphorIcons.arrowsInCardinal,
    semanticLabel: 'Recolher',
  );

  // Negócios e corporativo
  static const business = TrIconData(
    PhosphorIcons.buildings,
    semanticLabel: 'Empresa',
  );
  static const person = TrIconData(
    PhosphorIcons.user,
    semanticLabel: 'Pessoa',
  );
  static const group = TrIconData(
    PhosphorIcons.users,
    semanticLabel: 'Grupo',
  );

  // Paginação
  static const firstPage = TrIconData(
    PhosphorIcons.caretLineLeft,
    semanticLabel: 'Primeira página',
  );
  static const lastPage = TrIconData(
    PhosphorIcons.caretLineRight,
    semanticLabel: 'Última página',
  );
  static const chevronLeft = TrIconData(
    PhosphorIcons.caretLeft,
    semanticLabel: 'Anterior',
  );

  // Imagens e mídia
  static const image = TrIconData(
    PhosphorIcons.image,
    semanticLabel: 'Imagem',
  );
  static const images = TrIconData(
    PhosphorIcons.images,
    semanticLabel: 'Imagens',
  );
  static const slideshow = TrIconData(
    PhosphorIcons.slideshow,
    semanticLabel: 'Apresentação',
  );
  static const file = TrIconData(
    PhosphorIcons.file,
    semanticLabel: 'Arquivo',
  );
  static const folder = TrIconData(
    PhosphorIcons.folder,
    semanticLabel: 'Pasta',
  );
  static const link = TrIconData(
    PhosphorIcons.link,
    semanticLabel: 'Link',
  );
  static const bookmark = TrIconData(
    PhosphorIcons.bookmark,
    semanticLabel: 'Marcador',
  );
  static const heart = TrIconData(
    PhosphorIcons.heart,
    semanticLabel: 'Favorito',
  );
  static const flag = TrIconData(
    PhosphorIcons.flag,
    semanticLabel: 'Bandeira',
  );
  static const gear = TrIconData(
    PhosphorIcons.gear,
    semanticLabel: 'Configuração',
  );

  // Negócios e trabalho
  static const user = TrIconData(
    PhosphorIcons.user,
    semanticLabel: 'Usuário',
  );
  static const briefcase = TrIconData(
    PhosphorIcons.briefcase,
    semanticLabel: 'Maleta',
  );
  static const chartLine = TrIconData(
    PhosphorIcons.chartLine,
    semanticLabel: 'Gráfico de linha',
  );
  static const userCircle = TrIconData(
    PhosphorIcons.userCircle,
    semanticLabel: 'Perfil',
  );

  // Categorias e comércio
  static const deviceMobile = TrIconData(
    PhosphorIcons.deviceMobile,
    semanticLabel: 'Celular',
  );
  static const tShirt = TrIconData(
    PhosphorIcons.tShirt,
    semanticLabel: 'Camisa',
  );
  static const coffee = TrIconData(
    PhosphorIcons.coffee,
    semanticLabel: 'Café',
  );
  static const armchair = TrIconData(
    PhosphorIcons.armchair,
    semanticLabel: 'Poltrona',
  );
  static const soccerBall = TrIconData(
    PhosphorIcons.soccerBall,
    semanticLabel: 'Futebol',
  );
  static const plant = TrIconData(
    PhosphorIcons.plant,
    semanticLabel: 'Planta',
  );
  static const storefront = TrIconData(
    PhosphorIcons.storefront,
    semanticLabel: 'Loja',
  );
  static const factory = TrIconData(
    PhosphorIcons.factory,
    semanticLabel: 'Fábrica',
  );

  // Elementos de interface
  static const circle = TrIconData(
    PhosphorIcons.circle,
    semanticLabel: 'Círculo',
  );
  static const plus = TrIconData(
    PhosphorIcons.plus,
    semanticLabel: 'Mais',
  );
  static const pencil = TrIconData(
    PhosphorIcons.pencil,
    semanticLabel: 'Editar',
  );
  static const download = TrIconData(
    PhosphorIcons.download,
    semanticLabel: 'Baixar',
  );
  static const arrowRight = TrIconData(
    PhosphorIcons.arrowRight,
    semanticLabel: 'Avançar',
  );

  // Paginação e navegação
  static const pagination = TrIconData(
    PhosphorIcons.rows,
    semanticLabel: 'Paginação',
  );
  static const arrowsClockwise = TrIconData(
    PhosphorIcons.arrowsClockwise,
    semanticLabel: 'Atualizar',
  );

  // Layout
  static const square = TrIconData(
    PhosphorIcons.square,
    semanticLabel: 'Quadrado',
  );
  static const rectangle = TrIconData(
    PhosphorIcons.rectangle,
    semanticLabel: 'Retângulo',
  );
  static const gridNine = TrIconData(
    PhosphorIcons.gridNine,
    semanticLabel: 'Grade 9',
  );
  static const gridFour = TrIconData(
    PhosphorIcons.gridFour,
    semanticLabel: 'Grade 4',
  );
  static const appWindow = TrIconData(
    PhosphorIcons.appWindow,
    semanticLabel: 'Janela',
  );
  static const browser = TrIconData(
    PhosphorIcons.browser,
    semanticLabel: 'Navegador',
  );
  static const bell = TrIconData(
    PhosphorIcons.bell,
    semanticLabel: 'Notificação',
  );
  static const barbell = TrIconData(
    PhosphorIcons.barbell,
    semanticLabel: 'Haltere',
  );
  static const flowArrow = TrIconData(
    PhosphorIcons.flowArrow,
    semanticLabel: 'Fluxo',
  );
  static const arrowLeftRight = TrIconData(
    PhosphorIcons.arrowsLeftRight,
    semanticLabel: 'Setas horizontais',
  );

  // Status
  static const notification = TrIconData(
    PhosphorIcons.notification,
    semanticLabel: 'Notificação',
  );
  static const hourglass = TrIconData(
    PhosphorIcons.hourglass,
    semanticLabel: 'Ampulheta',
  );

  // Alias
  static const TrIconData squaresFour = categories;

  // Documentação e guias
  static const diamond = TrIconData(
    PhosphorIcons.diamond,
    semanticLabel: 'Design System',
  );
  static const principle = TrIconData(
    PhosphorIcons.scales,
    semanticLabel: 'Princípios',
  );
  static const rocket = TrIconData(
    PhosphorIcons.rocket,
    semanticLabel: 'Começar',
  );
  static const foundation = TrIconData(
    PhosphorIcons.cube,
    semanticLabel: 'Fundamentos',
  );
  static const widgets = TrIconData(
    PhosphorIcons.gauge,
    semanticLabel: 'Componentes',
  );
  static const speed = TrIconData(
    PhosphorIcons.lightning,
    semanticLabel: 'Velocidade',
  );
  static const loop = TrIconData(
    PhosphorIcons.arrowsClockwise,
    semanticLabel: 'Loop',
  );
  static const flash = TrIconData(
    PhosphorIcons.lightning,
    semanticLabel: 'Flash',
  );
  static const lightbulb = TrIconData(
    PhosphorIcons.lightbulb,
    semanticLabel: 'Dica',
  );
  static const bookOpen = TrIconData(
    PhosphorIcons.bookOpen,
    semanticLabel: 'Documentação',
  );
  static const play = TrIconData(
    PhosphorIcons.play,
    semanticLabel: 'Play',
  );
  static const cube = TrIconData(
    PhosphorIcons.cube,
    semanticLabel: 'Cubo',
  );
  static const shadow = TrIconData(
    PhosphorIcons.drop,
    semanticLabel: 'Sombra',
  );
  static const accessibility = TrIconData(
    PhosphorIcons.handPalm,
    semanticLabel: 'Acessibilidade',
  );
  static const lightning = TrIconData(
    PhosphorIcons.lightning,
    semanticLabel: 'Relâmpago',
  );
  static const puzzle = TrIconData(
    PhosphorIcons.puzzlePiece,
    semanticLabel: 'Quebra-cabeça',
  );
  static const caretUp = TrIconData(
    PhosphorIcons.caretUp,
    semanticLabel: 'Recolher',
  );

  // Ícones de componentes
  static const button = TrIconData(
    PhosphorIcons.cursor,
    semanticLabel: 'Botão',
  );
  static const textField = TrIconData(
    PhosphorIcons.textbox,
    semanticLabel: 'Campo de texto',
  );
  static const card = TrIconData(
    PhosphorIcons.creditCard,
    semanticLabel: 'Card',
  );
  static const table = TrIconData(
    PhosphorIcons.table,
    semanticLabel: 'Tabela',
  );
  static const navigation = TrIconData(
    PhosphorIcons.navigationArrow,
    semanticLabel: 'Navegação',
  );
  static const chart = TrIconData(
    PhosphorIcons.chartLineUp,
    semanticLabel: 'Gráfico',
  );
}
