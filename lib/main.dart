
import 'package:flutter/material.dart';

void main() {
  runApp(const ZNDIGITApp());
}

const Color bg = Color(0xFF061522);
const Color surface = Color(0xFF0C2030);
const Color blue = Color(0xFF087BFF);
const Color green = Color(0xFF19D58A);
const Color muted = Color(0xFF9EB2C5);

class ZNDIGITApp extends StatelessWidget {
  const ZNDIGITApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ZNDIGIT',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: bg,
        colorScheme: const ColorScheme.dark(
          primary: blue,
          secondary: green,
          surface: surface,
        ),
        fontFamily: 'Roboto',
        useMaterial3: true,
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

  void showNotice(String text) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(text),
        backgroundColor: surface,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: bg,
        elevation: 0,
        titleSpacing: 16,
        title: Row(
          children: [
            const ZNLogo(size: 42),
            const SizedBox(width: 10),
            RichText(
              text: const TextSpan(
                style: TextStyle(
                  fontSize: 23,
                  fontWeight: FontWeight.w900,
                ),
                children: [
                  TextSpan(
                    text: 'ZNDI',
                    style: TextStyle(color: Colors.white),
                  ),
                  TextSpan(
                    text: 'GIT',
                    style: TextStyle(color: green),
                  ),
                ],
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () => showNotice('Recherche bientôt disponible.'),
            icon: const Icon(Icons.search, size: 28),
          ),
          IconButton(
            onPressed: () =>
                showNotice('Aucune nouvelle notification.'),
            icon: const Icon(Icons.notifications_none, size: 28),
          ),
        ],
      ),

      body: IndexedStack(
        index: selectedIndex,
        children: [
          _homePage(),
          _simplePage(
            Icons.explore,
            'Découvrir',
            'Découvre de nouveaux talents et des contenus intéressants.',
          ),
          _simplePage(
            Icons.add_circle,
            'Créer une publication',
            'La création de publications sera développée dans la prochaine étape.',
          ),
          _simplePage(
            Icons.play_circle_fill,
            'Vidéos',
            'Ton espace de découverte vidéo arrive bientôt.',
          ),
          _simplePage(
            Icons.person,
            'Mon profil',
            'Ton espace personnel ZNDIGIT.',
          ),
        ],
      ),

      bottomNavigationBar: NavigationBar(
        backgroundColor: const Color(0xFF071521),
        indicatorColor: blue.withOpacity(0.22),
        selectedIndex: selectedIndex,
        onDestinationSelected: (index) {
          setState(() => selectedIndex = index);
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home, color: blue),
            label: 'Accueil',
          ),
          NavigationDestination(
            icon: Icon(Icons.explore_outlined),
            label: 'Découvrir',
          ),
          NavigationDestination(
            icon: Icon(Icons.add_circle_outline, size: 30),
            selectedIcon: Icon(Icons.add_circle, color: green, size: 30),
            label: 'Créer',
          ),
          NavigationDestination(
            icon: Icon(Icons.video_library_outlined),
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

  Widget _homePage() {
    return ListView(
      padding: EdgeInsets.zero,
      children: [
        const SizedBox(height: 8),

        SizedBox(
          height: 53,
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            children: [
              _topTab(Icons.home, 'Accueil', true),
              _topTab(Icons.explore, 'Découvrir', false),
              _topTab(Icons.add_circle, 'Créer', false),
              _topTab(Icons.chat_bubble, 'Messages', false),
              _topTab(Icons.person, 'Profil', false),
            ],
          ),
        ),

        const Divider(color: Color(0xFF193247), height: 20),

        SizedBox(
          height: 145,
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            children: [
              _story('Votre story', '＋', blue, true),
              _story('FasoTech', '🇧🇫', green),
              _story('Zinou_Off', '👩🏾', blue),
              _story('BurkinaLive', '🏛️', green),
              _story('Dream_Aero', '✈️', blue),
              _story('TechAfrica', '💻', green),
            ],
          ),
        ),

        const Divider(color: Color(0xFF193247), height: 15),

        _postCard(
          name: 'ZNDIGIT Officiel',
          subtitle: '2 h · Public',
          avatar: 'ZN',
          verified: true,
          message:
              'Bienvenue sur ZNDIGIT ! 🚀\nUn réseau social moderne, pour une Afrique connectée et unie. 💚💙',
          visual: '🇧🇫',
          visualTitle: 'BURKINA FASO',
          likes: '12,5 K',
          comments: '842 commentaires',
          shares: '1,3 K partages',
        ),

        _postCard(
          name: 'Passion Aviation BF',
          subtitle: '4 h · Public',
          avatar: '✈️',
          message:
              'Le ciel du Burkina, notre fierté ! ✈️ 🇧🇫\n#Aviation #BurkinaFaso',
          visual: '🛩️',
          visualTitle: 'PASSION AVIATION',
          likes: '2,4 K',
          comments: '126 commentaires',
          shares: '85 partages',
        ),

        _postCard(
          name: 'Communauté ZNDIGIT',
          subtitle: 'Hier · Public',
          avatar: '🌍',
          message:
              'Un espace pour partager, découvrir et progresser ensemble. 💚',
          visual: '🌍',
          visualTitle: 'AFRIQUE CONNECTÉE',
          likes: '850',
          comments: '94 commentaires',
          shares: '32 partages',
        ),

        const SizedBox(height: 25),
      ],
    );
  }

  Widget _topTab(IconData icon, String label, bool active) {
    return Container(
      margin: const EdgeInsets.only(right: 7),
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        color: active ? blue : surface,
        borderRadius: BorderRadius.circular(28),
      ),
      child: Row(
        children: [
          Icon(icon, size: 19, color: Colors.white),
          const SizedBox(width: 7),
          Text(
            label,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _story(
    String name,
    String symbol,
    Color color, [
    bool own = false,
  ]) {
    return Container(
      width: 86,
      margin: const EdgeInsets.only(right: 7),
      child: Column(
        children: [
          Container(
            width: 77,
            height: 77,
            padding: const EdgeInsets.all(3),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: color, width: 3),
              gradient: const LinearGradient(
                colors: [blue, green],
              ),
            ),
            child: CircleAvatar(
              backgroundColor: surface,
              child: Text(
                symbol,
                style: const TextStyle(fontSize: 30),
              ),
            ),
          ),
          const SizedBox(height: 5),
          Text(
            name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  Widget _postCard({
    required String name,
    required String subtitle,
    required String avatar,
    required String message,
    required String visual,
    required String visualTitle,
    required String likes,
    required String comments,
    required String shares,
    bool verified = false,
  }) {
    bool liked = false;

    return StatefulBuilder(
      builder: (context, refresh) {
        return Container(
          margin: const EdgeInsets.only(bottom: 10),
          color: surface,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(14, 13, 12, 8),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 23,
                      backgroundColor: const Color(0xFF123D60),
                      child: avatar == 'ZN'
                          ? const ZNLogo(size: 42)
                          : Text(
                              avatar,
                              style: const TextStyle(fontSize: 23),
                            ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Flexible(
                                child: Text(
                                  name,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 15,
                                  ),
                                ),
                              ),
                              if (verified) ...[
                                const SizedBox(width: 5),
                                const Icon(
                                  Icons.verified,
                                  color: blue,
                                  size: 17,
                                ),
                              ],
                            ],
                          ),
                          Text(
                            subtitle,
                            style: const TextStyle(
                              color: muted,
                              fontSize: 11,
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      onPressed: () =>
                          showNotice('Options de publication.'),
                      icon: const Icon(Icons.more_horiz),
                    ),
                  ],
                ),
              ),

              Padding(
                padding: const EdgeInsets.fromLTRB(14, 3, 14, 12),
                child: Text(
                  message,
                  style: const TextStyle(
                    fontSize: 15,
                    height: 1.45,
                  ),
                ),
              ),

              Container(
                height: 190,
                width: double.infinity,
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Color(0xFF0755A3),
                      Color(0xFF087BFF),
                      Color(0xFF087E62),
                    ],
                  ),
                ),
                child: Stack(
                  children: [
                    const Positioned(
                      top: 12,
                      right: 15,
                      child: Icon(
                        Icons.public,
                        size: 70,
                        color: Colors.white24,
                      ),
                    ),
                    Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            visual,
                            style: const TextStyle(fontSize: 66),
                          ),
                          const SizedBox(height: 5),
                          Text(
                            visualTitle,
                            style: const TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.w900,
                              letterSpacing: 2,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 13,
                  vertical: 12,
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.thumb_up,
                      color: blue,
                      size: 17,
                    ),
                    const Icon(
                      Icons.favorite,
                      color: Colors.red,
                      size: 17,
                    ),
                    const SizedBox(width: 5),
                    Text(
                      likes,
                      style: const TextStyle(fontSize: 12),
                    ),
                    const Spacer(),
                    Flexible(
                      child: Text(
                        comments,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: muted,
                          fontSize: 11,
                        ),
                      ),
                    ),
                    const SizedBox(width: 7),
                    Flexible(
                      child: Text(
                        shares,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: muted,
                          fontSize: 11,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const Divider(
                color: Color(0xFF284054),
                height: 1,
              ),

              Row(
                children: [
                  Expanded(
                    child: TextButton.icon(
                      onPressed: () {
                        refresh(() => liked = !liked);
                      },
                      icon: Icon(
                        liked
                            ? Icons.thumb_up
                            : Icons.thumb_up_outlined,
                        color: liked ? blue : muted,
                        size: 19,
                      ),
                      label: Text(
                        liked ? 'Aimé' : "J'aime",
                        style: TextStyle(
                          color: liked ? blue : muted,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: TextButton.icon(
                      onPressed: () => showNotice(
                        'Commentaires bientôt disponibles.',
                      ),
                      icon: const Icon(
                        Icons.chat_bubble_outline,
                        color: muted,
                        size: 19,
                      ),
                      label: const Text(
                        'Commenter',
                        style: TextStyle(
                          color: muted,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: TextButton.icon(
                      onPressed: () =>
                          showNotice('Partage bientôt disponible.'),
                      icon: const Icon(
                        Icons.share_outlined,
                        color: muted,
                        size: 19,
                      ),
                      label: const Text(
                        'Partager',
                        style: TextStyle(
                          color: muted,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _simplePage(
    IconData icon,
    String title,
    String description,
  ) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(25),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 75, color: green),
            const SizedBox(height: 20),
            Text(
              title,
              style: const TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              description,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: muted,
                fontSize: 15,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ZNLogo extends StatelessWidget {
  final double size;

  const ZNLogo({super.key, this.size = 45});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        gradient: const LinearGradient(
          colors: [
            Color(0xFF087BFF),
            Color(0xFF0A263B),
            green,
          ],
        ),
        border: Border.all(
          color: green,
          width: 1.2,
        ),
      ),
      child: const Text(
        'ZN',
        style: TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.w900,
          fontStyle: FontStyle.italic,
          color: Colors.white,
          shadows: [
            Shadow(
              color: blue,
              blurRadius: 8,
            ),
          ],
        ),
      ),
    );
  }
}
