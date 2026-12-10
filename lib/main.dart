import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // Este widget é a raiz da sua aplicação.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        // Este é o tema da sua aplicação.
        //
        // EXPERIMENTE: execute sua aplicação com "flutter run". Você verá
        // que a aplicação tem uma barra de ferramentas roxa. Em seguida, sem encerrar o app,
        // tente alterar o seedColor no colorScheme abaixo para Colors.green
        // e acione o "hot reload" (salve as alterações ou pressione o botão
        // "hot reload" em uma IDE compatível com Flutter, ou pressione "r" se usou
        // a linha de comando para iniciar o app).
        //
        // Note que o contador não voltou a zero; o estado da aplicação
        // não é perdido durante o reload. Para redefinir o estado, use
        // hot restart.
        //
        // Isso também funciona para código, não apenas valores: a maioria das
        // alterações de código pode ser testada apenas com um hot reload.
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  // Este widget é a página inicial da sua aplicação. Ele é stateful, o que
  // significa que possui um objeto State (definido abaixo) contendo campos que
  // afetam sua aparência.

  // Esta classe é a configuração para o estado. Ela armazena os valores (neste
  // caso o título) fornecidos pelo pai (neste caso o widget App) e usados pelo
  // método build do State. Campos em uma subclasse de Widget são sempre
  // marcados como "final".

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      // Esta chamada a setState informa ao framework Flutter que algo mudou
      // neste State, fazendo com que o método build abaixo seja executado novamente
      // para que a tela reflita os valores atualizados. Se alterássemos _counter
      // sem chamar setState(), o método build não seria chamado novamente e
      // nada pareceria acontecer.
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    // Este método é executado novamente sempre que setState é chamado, como
    // feito pelo método _incrementCounter acima.
    //
    // O framework Flutter foi otimizado para tornar a reexecução de métodos
    // build rápida, permitindo reconstruir apenas o que precisa ser atualizado
    // em vez de alterar instâncias de widgets individualmente.
    return Scaffold(
      appBar: AppBar(
        // EXPERIMENTE: tente alterar a cor aqui para uma cor específica (por exemplo,
        // Colors.amber) e acione o hot reload para ver a AppBar mudar de cor
        // enquanto as outras cores permanecem iguais.
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        // Aqui pegamos o valor do objeto MyHomePage criado pelo método
        // App.build e o usamos para definir o título da nossa AppBar.
        title: Text(widget.title),
      ),
      body: Center(
        // Center é um widget de layout. Ele recebe um único filho e o posiciona
        // no centro do pai.
        child: Column(
          // Column também é um widget de layout. Ele recebe uma lista de filhos e
          // os organiza verticalmente. Por padrão, ele se ajusta horizontalmente
          // aos filhos e tenta ter a mesma altura do pai.
          //
          // Column possui várias propriedades para controlar como dimensiona e
          // posiciona seus filhos. Aqui usamos mainAxisAlignment para centralizar
          // os filhos verticalmente; o eixo principal aqui é o eixo vertical
          // porque Columns são verticais (o eixo transversal seria o horizontal).
          //
          // EXPERIMENTE: ative o "debug painting" (escolha a ação "Toggle Debug Paint"
          // na IDE ou pressione "p" no console) para visualizar o wireframe de
          // cada widget.
          mainAxisAlignment: .center,
          children: [
            const Text('You have pushed the button this many times:'),
            Text(
              '$_counter',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ),
    );
  }
}
