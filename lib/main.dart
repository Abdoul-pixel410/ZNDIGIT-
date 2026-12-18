
import 'package:flutter/material.dart';

void main() {
  runApp(const ZNDIGITApp());
}

class ZNDIGITApp extends StatelessWidget {
  const ZNDIGITApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ZNDIGIT',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1769AA),
          primary: const Color(0xFF1769AA),
          secondary: const Color(0xFF20A66A),
        ),
        scaffoldBackgroundColor: const Color(0xFFF5F8FA),
        fontFamily: 'Roboto',
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int selectedIndex = 0;

  final List<String> titles = [
    'Accueil',
    'Découvrir',
    'Créer',
    'Vidéos',
    'Profil',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: const Text(
          'ZN<span></span>DIGIT',
          style: TextStyle(
            color: Color(0xFF1769AA),
            fontWeight: FontWeight.bold,
            fontSize: 23,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.search, color: Color(0xFF1769AA)),
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(
              Icons.notifications_none,
              color: Color(0xFF1769AA),
            ),
          ),
        ],
      ),
      body: _buildPage(),
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedIndex,
        onDestinationSelected: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Accueil',
          ),
          NavigationDestination(
            icon: Icon(Icons.explore_outlined),
            label: 'Découvrir',
          ),
          NavigationDestination(
            icon: Icon(Icons.add_circle_outline),
            label: 'Créer',
          ),
          NavigationDestination(
            icon: Icon(Icons.play_circle_outline),
            label: 'Vidéos',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            label: 'Profil',
          ),
        ],
      ),
    );
  }

  Widget _buildPage() {
    switch (selectedIndex) {
      case 0:
        return _homePage();
      case 1:
        return _simplePage(
          Icons.explore,
          'Découvrir',
          'Découvre de nouveaux comptes et contenus.',
        );
      case 2:
        return _simplePage(
          Icons.add_circle,
          'Créer une publication',
          'La création de publications sera développée prochainement.',
        );
      case 3:
        return _simplePage(
          Icons.play_circle,
          'Vidéos',
          'Ton espace de découverte vidéo.',
        );
      case 4:
        return _simplePage(
          Icons.person,
          'Mon profil',
          'Ton espace personnel ZNDIGIT.',
        );
      default:
        return _homePage();
    }
  }

  Widget _homePage() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text(
          'Le Réseau Social de Demain',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Color(0xFF102A43),
          ),
        ),
        const SizedBox(height: 6),
        const Text(
          'Rapide • Efficace • Sécurisé',
          style: TextStyle(
            color: Color(0xFF20A66A),
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 22),
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [
                Color(0xFF1769AA),
                Color(0xFF20A66A),
              ],
            ),
            borderRadius: BorderRadius.circular(18),
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Bienvenue sur ZNDIGIT !',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 21,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 8),
              Text(
                'Connecte-toi au monde, partage tes idées et découvre de nouveaux talents.',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 25),
        const Text(
          'Fil d’actualité',
          style: TextStyle(
            fontSize: 19,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 15),
        _postCard(
          'ZNDIGIT',
          'Bienvenue dans notre nouvelle communauté numérique !',
          Icons.public,
        ),
        _postCard(
          'Communauté ZNDIGIT',
          'Un espace pour partager, découvrir et progresser ensemble.',
          Icons.groups,
        ),
      ],
    );
  }

  Widget _postCard(String name, String message, IconData icon) {
    return Card(
      color: Colors.white,
      margin: const EdgeInsets.only(bottom: 14),
      elevation: 1,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  backgroundColor: const Color(0xFFEAF2F8),
                  child: Icon(icon, color: const Color(0xFF1769AA)),
                ),
                const SizedBox(width: 10),
                Text(
                  name,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const SizedBox(height: 15),
            Text(message),
            const SizedBox(height: 12),
            const Divider(),
            const Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Icon(Icons.favorite_border, color: Color(0xFF1769AA)),
                Icon(Icons.mode_comment_outlined, color: Color(0xFF1769AA)),
                Icon(Icons.share_outlined, color: Color(0xFF1769AA)),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _simplePage(IconData icon, String title, String description) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(25),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 65, color: const Color(0xFF1769AA)),
            const SizedBox(height: 18),
            Text(
              title,
              style: const TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              description,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
