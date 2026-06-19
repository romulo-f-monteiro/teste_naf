import 'package:flutter/material.dart';

void main() {
  runApp(const NafApp());
}

class NafApp extends StatelessWidget {
  const NafApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MARILENE RODRIGUES',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: Colors.black,
        appBarTheme: const AppBarTheme(backgroundColor: Colors.black),
      ),
      home: const HomePage(),
    );
  }
}

class VideoItem {
  final String title;
  final String category;
  final String duration;
  final String imageUrl;
  final String description;

  const VideoItem({
    required this.title,
    required this.category,
    required this.duration,
    required this.imageUrl,
    required this.description,
  });
}

const List<VideoItem> videos = [
  VideoItem(
    title: 'Leitura de Artigo - Nutrição',
    category: 'Nutrição',
    duration: '28 min',
    imageUrl:
        'https://images.unsplash.com/photo-1490645935967-10de6ba17061?auto=format&fit=crop&w=900&q=80',
    description: 'Conteúdo sobre leitura científica aplicada à nutrição.',
  ),
  VideoItem(
    title: 'Conteúdos de Nutrição',
    category: 'Nutrição',
    duration: '35 min',
    imageUrl:
        'https://images.unsplash.com/photo-1512621776951-a57141f2eefd?auto=format&fit=crop&w=900&q=80',
    description: 'Aulas sobre alimentação, saúde e comportamento alimentar.',
  ),
  VideoItem(
    title: 'Obesidade',
    category: 'Nutrição',
    duration: '42 min',
    imageUrl:
        'https://images.unsplash.com/photo-1579126038374-6064e9370f0f?auto=format&fit=crop&w=900&q=80',
    description: 'Aula sobre obesidade, saúde e fatores associados.',
  ),
  VideoItem(
    title: 'Substituir Carboidrato',
    category: 'Nutrição',
    duration: '18 min',
    imageUrl:
        'https://images.unsplash.com/photo-1498837167922-ddd27525d352?auto=format&fit=crop&w=900&q=80',
    description: 'Explicação sobre carboidratos e substituições alimentares.',
  ),
  VideoItem(
    title: 'Leitura de Artigo - Atividade Física',
    category: 'Atividade Física',
    duration: '30 min',
    imageUrl:
        'https://images.unsplash.com/photo-1518611012118-696072aa579a?auto=format&fit=crop&w=900&q=80',
    description: 'Como interpretar artigos científicos sobre exercício físico.',
  ),
  VideoItem(
    title: 'Métodos para Avaliar Gasto Energético',
    category: 'Atividade Física',
    duration: '45 min',
    imageUrl:
        'https://images.unsplash.com/photo-1571019614242-c5c5dee9f50b?auto=format&fit=crop&w=900&q=80',
    description: 'Métodos usados para avaliar gasto energético.',
  ),
  VideoItem(
    title: 'Nova Definição de Atividade Física',
    category: 'Atividade Física',
    duration: '22 min',
    imageUrl:
        'https://images.unsplash.com/photo-1517963879433-6ad2b056d712?auto=format&fit=crop&w=900&q=80',
    description: 'Discussão sobre conceitos de atividade física.',
  ),
  VideoItem(
    title: 'Determinantes de Atividade Física',
    category: 'Atividade Física',
    duration: '33 min',
    imageUrl:
        'https://images.unsplash.com/photo-1607962837359-5e7e89f86776?auto=format&fit=crop&w=900&q=80',
    description: 'Fatores que influenciam a prática de atividade física.',
  ),
  VideoItem(
    title: 'Artigos de Atividade Física',
    category: 'Estudos Científicos',
    duration: '25 min',
    imageUrl:
        'https://images.unsplash.com/photo-1517649763962-0c623066013b?auto=format&fit=crop&w=900&q=80',
    description: 'Resumo e análise de artigos científicos.',
  ),
  VideoItem(
    title: 'Resumo de Artigo',
    category: 'Estudos Científicos',
    duration: '19 min',
    imageUrl:
        'https://images.unsplash.com/photo-1455390582262-044cdead277a?auto=format&fit=crop&w=900&q=80',
    description: 'Como resumir e entender artigos acadêmicos.',
  ),
  VideoItem(
    title: 'Artigos de Nutrição',
    category: 'Estudos Científicos',
    duration: '31 min',
    imageUrl:
        'https://images.unsplash.com/photo-1490818387583-1baba5e638af?auto=format&fit=crop&w=900&q=80',
    description: 'Estudos científicos aplicados à nutrição.',
  ),
];

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  List<VideoItem> byCategory(String category) {
    return videos.where((video) => video.category == category).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          const SliverToBoxAdapter(child: HeroBanner()),
          SliverToBoxAdapter(
            child: VideoSection(
              title: 'Nutrição',
              items: byCategory('Nutrição'),
            ),
          ),
          SliverToBoxAdapter(
            child: VideoSection(
              title: 'Atividade Física',
              items: byCategory('Atividade Física'),
            ),
          ),
          SliverToBoxAdapter(
            child: VideoSection(
              title: 'Estudos Científicos',
              items: byCategory('Estudos Científicos'),
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 60)),
        ],
      ),
    );
  }
}

class HeroBanner extends StatelessWidget {
  const HeroBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 380,
      width: double.infinity,
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: NetworkImage(
            'https://images.unsplash.com/photo-1517838277536-f5f99be501cd?auto=format&fit=crop&w=1600&q=80',
          ),
          fit: BoxFit.cover,
        ),
      ),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 56, vertical: 36),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Colors.black.withOpacity(0.95),
              Colors.black.withOpacity(0.55),
              Colors.black.withOpacity(0.95),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Stack(
          children: [
            Positioned(
              top: 55,
              left: 0,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: const [
                  Text(
                    'NAF',
                    style: TextStyle(
                      fontSize: 90,
                      fontWeight: FontWeight.w900,
                      letterSpacing: -4,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(width: 18),
                  Text(
                    'NUTRIÇÃO &\nATIVIDADE FÍSICA',
                    style: TextStyle(
                      fontSize: 25,
                      height: 1.2,
                      color: Colors.white,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ),
            const Positioned(
              left: 8,
              bottom: 0,
              child: Text(
                'TODA SEMANA CONTEÚDO NOVO',
                style: TextStyle(
                  fontSize: 20,
                  color: Colors.white70,
                  letterSpacing: 0.5,
                ),
              ),
            ),
            Positioned(
              right: 0,
              bottom: 5,
              child: Container(
                width: 360,
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.65),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(6),
                      child: Image.network(
                        'https://images.unsplash.com/photo-1454165804606-c3d57bc86b40?auto=format&fit=crop&w=500&q=80',
                        width: 120,
                        height: 70,
                        fit: BoxFit.cover,
                      ),
                    ),
                    const SizedBox(width: 12),
                    const Expanded(
                      child: Text(
                        '2ª parte: Revisão sistemática e meta-análise',
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                    ),
                    const CircleAvatar(
                      backgroundColor: Color(0xFF1E293B),
                      child: Icon(Icons.arrow_forward),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class VideoSection extends StatelessWidget {
  final String title;
  final List<VideoItem> items;

  const VideoSection({
    super.key,
    required this.title,
    required this.items,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 50, top: 42),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.w800,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 18),
          SizedBox(
            height: 255,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: items.length,
              separatorBuilder: (_, __) => const SizedBox(width: 16),
              itemBuilder: (context, index) {
                return VideoCard(video: items[index]);
              },
            ),
          ),
        ],
      ),
    );
  }
}

class VideoCard extends StatefulWidget {
  final VideoItem video;

  const VideoCard({super.key, required this.video});

  @override
  State<VideoCard> createState() => _VideoCardState();
}

class _VideoCardState extends State<VideoCard> {
  bool hovering = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => hovering = true),
      onExit: (_) => setState(() => hovering = false),
      child: GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => VideoDetailsPage(video: widget.video),
            ),
          );
        },
        child: AnimatedScale(
          scale: hovering ? 1.04 : 1,
          duration: const Duration(milliseconds: 180),
          child: Container(
            width: 300,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(6),
              border: Border.all(color: Colors.white12),
              color: const Color(0xFF111111),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(6),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.network(
                    widget.video.imageUrl,
                    fit: BoxFit.cover,
                  ),
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Colors.black.withOpacity(0.20),
                          Colors.black.withOpacity(0.70),
                        ],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      ),
                    ),
                  ),
                  Positioned(
                    left: 16,
                    right: 16,
                    bottom: 16,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.video.title,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w900,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          widget.video.duration,
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (hovering)
                    const Center(
                      child: CircleAvatar(
                        radius: 28,
                        backgroundColor: Colors.white,
                        child: Icon(
                          Icons.play_arrow,
                          color: Colors.black,
                          size: 34,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class VideoDetailsPage extends StatelessWidget {
  final VideoItem video;

  const VideoDetailsPage({super.key, required this.video});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: Text(video.title),
      ),
      body: ListView(
        children: [
          Container(
            height: 430,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: NetworkImage(video.imageUrl),
                fit: BoxFit.cover,
              ),
            ),
            child: Container(
              padding: const EdgeInsets.all(48),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Colors.black.withOpacity(0.20),
                    Colors.black.withOpacity(0.95),
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
              child: Align(
                alignment: Alignment.bottomLeft,
                child: SizedBox(
                  width: 700,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        video.title,
                        style: const TextStyle(
                          fontSize: 42,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        '${video.category} • ${video.duration}',
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 18,
                        ),
                      ),
                      const SizedBox(height: 18),
                      Text(
                        video.description,
                        style: const TextStyle(
                          fontSize: 18,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 24),
                      ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: Colors.black,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 28,
                            vertical: 16,
                          ),
                        ),
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Aqui abriria o player do vídeo.'),
                            ),
                          );
                        },
                        icon: const Icon(Icons.play_arrow),
                        label: const Text(
                          'ASSISTIR AGORA',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(48),
            child: Text(
              'Nesta tela você pode colocar o player do vídeo, descrição da aula, materiais complementares, PDFs e botão para marcar como concluído.',
              style: TextStyle(
                color: Colors.grey.shade300,
                fontSize: 18,
              ),
            ),
          ),
        ],
      ),
    );
  }
}