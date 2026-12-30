
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

const String supabaseUrl =
    'https://mpmdgidccdoxgpzeejfq.supabase.co';

const String supabaseKey =
    'sb_publishable_6kKsLYsgsasnwebBQDDNjg_H6YpmTTf';

const Color bg = Color(0xFF061522);
const Color surface = Color(0xFF0C2030);
const Color blue = Color(0xFF087BFF);
const Color green = Color(0xFF19D58A);
const Color muted = Color(0xFF9EB2C5);

// --------------------------------------------------
// LOGO ZNDIGIT
// --------------------------------------------------

class ZNLogo extends StatelessWidget {
  final double size;

  const ZNLogo({super.key, required this.size});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: const LinearGradient(
          colors: [blue, green],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: blue.withOpacity(0.3),
            blurRadius: 15,
            spreadRadius: 2,
          ),
        ],
      ),
      child: Center(
        child: Text(
          'ZN',
          style: TextStyle(
            color: Colors.white,
            fontSize: size * 0.36,
            fontWeight: FontWeight.w900,
            letterSpacing: -1,
          ),
        ),
      ),
    );
  }
}

// --------------------------------------------------
// INITIALISATION
// --------------------------------------------------

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: supabaseUrl,
    anonKey: supabaseKey,
  );

  runApp(const ZNDIGITApp());
}

final SupabaseClient supabase = Supabase.instance.client;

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
        useMaterial3: true,
      ),
      home: const AuthGate(),
    );
  }
}

// --------------------------------------------------
// AUTHENTIFICATION
// --------------------------------------------------

class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<AuthState>(
      stream: supabase.auth.onAuthStateChange,
      builder: (context, snapshot) {
        final user = supabase.auth.currentUser;

        if (user != null) {
          return const HomePage();
        }

        return const LoginPage();
      },
    );
  }
}

// --------------------------------------------------
// CONNEXION
// --------------------------------------------------

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  bool loading = false;
  bool hidePassword = true;

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  Future<void> login() async {
    final email = emailController.text.trim();
    final password = passwordController.text.trim();

    if (email.isEmpty || password.isEmpty) {
      showMessage(context, 'Remplis tous les champs.');
      return;
    }

    setState(() => loading = true);

    try {
      await supabase.auth.signInWithPassword(
        email: email,
        password: password,
      );
    } on AuthException catch (e) {
      if (mounted) {
        showMessage(context, e.message);
      }
    } catch (e) {
      if (mounted) {
        showMessage(context, 'Erreur de connexion : $e');
      }
    } finally {
      if (mounted) {
        setState(() => loading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(25),
            child: Column(
              children: [
                const ZNLogo(size: 85),
                const SizedBox(height: 18),
                const Text(
                  'ZNDIGIT',
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 2,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Le réseau social de demain',
                  style: TextStyle(color: muted),
                ),
                const SizedBox(height: 40),
                const Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Connexion',
                    style: TextStyle(
                      fontSize: 25,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                appInput(
                  controller: emailController,
                  label: 'Adresse e-mail',
                  icon: Icons.email_outlined,
                  keyboardType: TextInputType.emailAddress,
                ),
                const SizedBox(height: 15),
                TextField(
                  controller: passwordController,
                  obscureText: hidePassword,
                  decoration: InputDecoration(
                    labelText: 'Mot de passe',
                    prefixIcon: const Icon(Icons.lock_outline),
                    suffixIcon: IconButton(
                      onPressed: () {
                        setState(() {
                          hidePassword = !hidePassword;
                        });
                      },
                      icon: Icon(
                        hidePassword
                            ? Icons.visibility_outlined
                            : Icons.visibility_off_outlined,
                      ),
                    ),
                    filled: true,
                    fillColor: surface,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
                const SizedBox(height: 25),
                primaryButton(
                  text: 'Se connecter',
                  loading: loading,
                  onPressed: login,
                ),
                const SizedBox(height: 20),
                const Text(
                  'Tu n’as pas encore de compte ?',
                  style: TextStyle(color: muted),
                ),
                TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const RegisterPage(),
                      ),
                    );
                  },
                  child: const Text(
                    'Créer un compte',
                    style: TextStyle(
                      color: green,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// --------------------------------------------------
// CREATION DE COMPTE
// --------------------------------------------------

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final nameController = TextEditingController();
  final usernameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  bool loading = false;
  bool obscurePassword = true;

  @override
  void dispose() {
    nameController.dispose();
    usernameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  Future<void> register() async {
    final name = nameController.text.trim();
    final username = usernameController.text.trim();
    final email = emailController.text.trim();
    final password = passwordController.text;

    if (name.isEmpty ||
        username.isEmpty ||
        email.isEmpty ||
        password.isEmpty) {
      showMessage(context, 'Remplis tous les champs.');
      return;
    }

    if (!email.contains('@') || !email.contains('.')) {
      showMessage(context, 'Adresse e-mail invalide.');
      return;
    }

    if (password.length < 6) {
      showMessage(
        context,
        'Le mot de passe doit contenir au moins 6 caractères.',
      );
      return;
    }

    setState(() => loading = true);

    try {
      final response = await supabase.auth.signUp(
        email: email,
        password: password,
        data: {
          'full_name': name,
          'username': username,
        },
      );

      if (!mounted) return;

      if (response.user == null) {
        showMessage(
          context,
          'Supabase n’a pas confirmé la création du compte. Réessaie.',
        );
        return;
      }

      final confirmationRequired = response.session == null;

      await showDialog(
        context: context,
        barrierDismissible: false,
        builder: (dialogContext) {
          return AlertDialog(
            backgroundColor: surface,
            title: const Text(
              'Bienvenue sur ZNDIGIT !',
              style: TextStyle(color: green),
            ),
            content: Text(
              confirmationRequired
                  ? 'Ton compte a été créé. Vérifie ta boîte e-mail et confirme ton adresse avant de te connecter.'
                  : 'Ton compte a été créé avec succès. Tu peux commencer à utiliser ZNDIGIT.',
              style: const TextStyle(color: Colors.white),
            ),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.pop(dialogContext);
                },
                child: const Text(
                  'Continuer',
                  style: TextStyle(color: green),
                ),
              ),
            ],
          );
        },
      );

      if (!mounted) return;

      if (confirmationRequired) {
        Navigator.pop(context);
      }
    } on AuthException catch (error) {
      if (!mounted) return;

      showMessage(
        context,
        'Erreur Supabase : ${error.message}',
      );
    } catch (error) {
      if (!mounted) return;

      showMessage(
        context,
        'Une erreur est survenue : $error',
      );
    } finally {
      if (mounted) {
        setState(() => loading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bg,
      appBar: AppBar(
        backgroundColor: bg,
        title: const Text('Créer un compte'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 25),

              const Center(child: ZNLogo()),

              const SizedBox(height: 25),

              const Text(
                'Rejoins ZNDIGIT',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),

              const SizedBox(height: 8),

              const Text(
                'Crée ton compte et découvre ton réseau social.',
                textAlign: TextAlign.center,
                style: TextStyle(color: muted),
              ),

              const SizedBox(height: 30),

              appInput(
                controller: nameController,
                label: 'Nom complet',
                icon: Icons.person_outline,
              ),

              const SizedBox(height: 15),

              appInput(
                controller: usernameController,
                label: 'Nom d’utilisateur',
                icon: Icons.alternate_email,
              ),

              const SizedBox(height: 15),

              appInput(
                controller: emailController,
                label: 'Adresse e-mail',
                icon: Icons.email_outlined,
                keyboardType: TextInputType.emailAddress,
              ),

              const SizedBox(height: 15),

              TextField(
                controller: passwordController,
                obscureText: obscurePassword,
                decoration: InputDecoration(
                  labelText: 'Mot de passe',
                  prefixIcon: const Icon(Icons.lock_outline),
                  suffixIcon: IconButton(
                    icon: Icon(
                      obscurePassword
                          ? Icons.visibility
                          : Icons.visibility_off,
                    ),
                    onPressed: () {
                      setState(() {
                        obscurePassword = !obscurePassword;
                      });
                    },
                  ),
                  filled: true,
                  fillColor: surface,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),

              const SizedBox(height: 25),

              primaryButton(
                text: 'Créer mon compte',
                loading: loading,
                onPressed: register,
              ),

              const SizedBox(height: 20),

              TextButton(
                onPressed: loading
                    ? null
                    : () => Navigator.pop(context),
                child: const Text(
                  'J’ai déjà un compte : Se connecter',
                  style: TextStyle(color: green),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}



// --------------------------------------------------
// PAGE PRINCIPALE
// --------------------------------------------------

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int selectedIndex = 0;

  final List<Widget> pages = const [
    FeedPage(),
    DiscoverPage(),
    CreatePage(),
    VideosPage(),
    ProfilePage(),
  ];

  final List<String> titles = const [
    'ZNDIGIT',
    'Découvrir',
    'Créer',
    'Vidéos',
    'Profil',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: bg,
        title: Row(
          children: [
            const ZNLogo(size: 35),
            const SizedBox(width: 10),
            Text(
              titles[selectedIndex],
              style: const TextStyle(
                fontWeight: FontWeight.w900,
                letterSpacing: 1,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () {
              showMessage(
                context,
                'Notifications bientôt disponibles.',
              );
            },
            icon: const Icon(Icons.notifications_none),
          ),
        ],
      ),
      body: IndexedStack(
        index: selectedIndex,
        children: pages,
      ),
      bottomNavigationBar: NavigationBar(
        backgroundColor: surface,
        selectedIndex: selectedIndex,
        indicatorColor: blue.withOpacity(0.25),
        onDestinationSelected: (index) {
          setState(() => selectedIndex = index);
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Accueil',
          ),
          NavigationDestination(
            icon: Icon(Icons.search),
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
}

// --------------------------------------------------
// FIL D'ACTUALITE
// --------------------------------------------------

class FeedPage extends StatelessWidget {
  const FeedPage({super.key});

  @override
  Widget build(BuildContext context) {
    final user = supabase.auth.currentUser;

    return ListView(
      padding: const EdgeInsets.all(15),
      children: [
        const Text(
          'Bienvenue sur ZNDIGIT !',
          style: TextStyle(
            fontSize: 23,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        const Text(
          'Connecte-toi au monde.',
          style: TextStyle(color: muted),
        ),
        const SizedBox(height: 20),
        const Text(
          'Stories',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 95,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: [
              storyItem('Ta story', green),
              storyItem('Artistes', blue),
              storyItem('Amis', Colors.orange),
              storyItem('Actualités', Colors.purple),
              storyItem('Tendances', Colors.pink),
            ],
          ),
        ),
        const SizedBox(height: 20),
        Container(
          padding: const EdgeInsets.all(15),
          decoration: BoxDecoration(
            color: surface,
            borderRadius: BorderRadius.circular(18),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Quoi de neuf ?',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 17,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                user?.email ?? 'Utilisateur ZNDIGIT',
                style: const TextStyle(color: muted),
              ),
              const SizedBox(height: 12),
              const Text(
                'Partage tes idées et tes moments avec la communauté.',
                style: TextStyle(color: muted),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Icon(Icons.image_outlined, color: green),
                  const SizedBox(width: 7),
                  const Text('Photo'),
                  const SizedBox(width: 20),
                  Icon(Icons.videocam_outlined, color: blue),
                  const SizedBox(width: 7),
                  const Text('Vidéo'),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        const Text(
          'Publications',
          style: TextStyle(
            fontSize: 19,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 12),
        postCard(
          name: 'Communauté ZNDIGIT',
          username: '@zndigit',
          message:
              'Bienvenue sur ZNDIGIT, le réseau social de demain !',
          icon: Icons.public,
        ),
        postCard(
          name: 'ZNDIGIT',
          username: '@officiel',
          message:
              'Un espace pour partager, découvrir et communiquer.',
          icon: Icons.verified,
        ),
      ],
    );
  }
}

// --------------------------------------------------
// DECOUVRIR
// --------------------------------------------------

class DiscoverPage extends StatelessWidget {
  const DiscoverPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(18),
      children: [
        const Text(
          'Explorer ZNDIGIT',
          style: TextStyle(
            fontSize: 23,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 18),
        TextField(
          decoration: InputDecoration(
            hintText: 'Rechercher des personnes...',
            prefixIcon: const Icon(Icons.search),
            filled: true,
            fillColor: surface,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(15),
              borderSide: BorderSide.none,
            ),
          ),
        ),
        const SizedBox(height: 25),
        const Text(
          'Catégories',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 15),
        categoryTile('Artistes', Icons.music_note, blue),
        categoryTile('Entreprises', Icons.business, green),
        categoryTile(
          'Créateurs',
          Icons.video_camera_front,
          Colors.orange,
        ),
        categoryTile(
          'Communautés',
          Icons.groups,
          Colors.purple,
        ),
        categoryTile(
          'Actualités',
          Icons.newspaper,
          Colors.pink,
        ),
      ],
    );
  }
}

// --------------------------------------------------
// CREATION
// --------------------------------------------------

class CreatePage extends StatelessWidget {
  const CreatePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(25),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.add_circle_outline,
              size: 75,
              color: green,
            ),
            const SizedBox(height: 20),
            const Text(
              'Créer une publication',
              style: TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              'Bientôt, tu pourras partager tes photos, vidéos et idées.',
              textAlign: TextAlign.center,
              style: TextStyle(color: muted),
            ),
            const SizedBox(height: 25),
            primaryButton(
              text: 'Bientôt disponible',
              loading: false,
              onPressed: () {
                showMessage(
                  context,
                  'La publication sera disponible prochainement.',
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

// --------------------------------------------------
// VIDEOS
// --------------------------------------------------

class VideosPage extends StatelessWidget {
  const VideosPage({super.key});

  @override
  Widget build(BuildContext context) {
    return PageView(
      scrollDirection: Axis.vertical,
      children: [
        videoPlaceholder(
          'Bienvenue sur ZNDIGIT',
          Icons.play_circle_fill,
        ),
        videoPlaceholder(
          'Découvre les tendances',
          Icons.trending_up,
        ),
        videoPlaceholder(
          'Partage tes passions',
          Icons.favorite,
        ),
      ],
    );
  }
}

// --------------------------------------------------
// PROFIL
// --------------------------------------------------

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  Future<void> logout(BuildContext context) async {
    try {
      await supabase.auth.signOut();
    } catch (e) {
      if (context.mounted) {
        showMessage(context, 'Erreur de déconnexion : $e');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final user = supabase.auth.currentUser;
    final metadata = user?.userMetadata ?? {};

    final name =
        metadata['full_name']?.toString() ?? 'Utilisateur';

    final username =
        metadata['username']?.toString() ?? 'zndigit_user';

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const Center(
          child: ZNLogo(size: 90),
        ),
        const SizedBox(height: 18),
        Center(
          child: Text(
            name,
            style: const TextStyle(
              fontSize: 23,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        Center(
          child: Text(
            '@$username',
            style: const TextStyle(color: muted),
          ),
        ),
        const SizedBox(height: 10),
        Center(
          child: Text(
            user?.email ?? '',
            style: const TextStyle(color: muted),
          ),
        ),
        const SizedBox(height: 25),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            profileStat('0', 'Publications'),
            profileStat('0', 'Abonnés'),
            profileStat('0', 'Abonnements'),
          ],
        ),
        const SizedBox(height: 30),
        profileMenu(
          Icons.person_outline,
          'Modifier mon profil',
          context,
        ),
        profileMenu(
          Icons.settings_outlined,
          'Paramètres',
          context,
        ),
        profileMenu(
          Icons.help_outline,
          'Aide et assistance',
          context,
        ),
        const SizedBox(height: 15),
        primaryButton(
          text: 'Se déconnecter',
          loading: false,
          onPressed: () => logout(context),
        ),
      ],
    );
  }
}

// --------------------------------------------------
// STATISTIQUES DU PROFIL
// --------------------------------------------------

Widget profileStat(String value, String label) {
  return Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      Text(
        value,
        style: const TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      ),
      const SizedBox(height: 4),
      Text(
        label,
        style: const TextStyle(
          fontSize: 12,
          color: muted,
        ),
      ),
    ],
  );
}

// --------------------------------------------------
// COMPOSANTS VISUELS
// --------------------------------------------------

Widget storyItem(String title, Color color) {
  return Container(
    width: 75,
    margin: const EdgeInsets.only(right: 12),
    child: Column(
      children: [
        Container(
          width: 60,
          height: 60,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
              color: color,
              width: 3,
            ),
            color: surface,
          ),
          child: Icon(
            Icons.person,
            color: color,
            size: 30,
          ),
        ),
        const SizedBox(height: 5),
        Text(
          title,
          style: const TextStyle(fontSize: 11),
          overflow: TextOverflow.ellipsis,
        ),
      ],
    ),
  );
}

// --------------------------------------------------
// CARTE PUBLICATION
// --------------------------------------------------

Widget postCard({
  required String name,
  required String username,
  required String message,
  required IconData icon,
}) {
  return Container(
    margin: const EdgeInsets.only(bottom: 15),
    padding: const EdgeInsets.all(15),
    decoration: BoxDecoration(
      color: surface,
      borderRadius: BorderRadius.circular(17),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            CircleAvatar(
              backgroundColor: blue.withOpacity(0.2),
              child: Icon(icon, color: green),
            ),
            const SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  username,
                  style: const TextStyle(
                    color: muted,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ],
        ),
        const SizedBox(height: 15),
        Text(message),
        const SizedBox(height: 15),
        const Divider(color: muted),
        const Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Icon(Icons.favorite_border, color: muted),
            Icon(Icons.mode_comment_outlined, color: muted),
            Icon(Icons.share_outlined, color: muted),
          ],
        ),
      ],
    ),
  );
}

// --------------------------------------------------
// CATEGORIES
// --------------------------------------------------

Widget categoryTile(
  String title,
  IconData icon,
  Color color,
) {
  return Container(
    margin: const EdgeInsets.only(bottom: 12),
    padding: const EdgeInsets.all(17),
    decoration: BoxDecoration(
      color: surface,
      borderRadius: BorderRadius.circular(15),
    ),
    child: Row(
      children: [
        Icon(icon, color: color, size: 27),
        const SizedBox(width: 15),
        Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        const Spacer(),
        const Icon(
          Icons.arrow_forward_ios,
          size: 15,
          color: muted,
        ),
      ],
    ),
  );
}

// --------------------------------------------------
// VIDEOS
// --------------------------------------------------

Widget videoPlaceholder(
  String title,
  IconData icon,
) {
  return Container(
    color: bg,
    child: Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            size: 90,
            color: green,
          ),
          const SizedBox(height: 20),
          Text(
            title,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            'Contenu vidéo bientôt disponible',
            style: TextStyle(color: muted),
          ),
        ],
      ),
    ),
  );
}

// --------------------------------------------------
// MENU PROFIL
// --------------------------------------------------

Widget profileMenu(
  IconData icon,
  String title,
  BuildContext context,
) {
  return ListTile(
    leading: Icon(icon, color: green),
    title: Text(title),
    trailing: const Icon(
      Icons.arrow_forward_ios,
      size: 15,
      color: muted,
    ),
    onTap: () {
      showMessage(
        context,
        '$title : bientôt disponible.',
      );
    },
  );
}

// --------------------------------------------------
// CHAMPS DE SAISIE
// --------------------------------------------------

Widget appInput({
  required TextEditingController controller,
  required String label,
  required IconData icon,
  TextInputType keyboardType = TextInputType.text,
}) {
  return TextField(
    controller: controller,
    keyboardType: keyboardType,
    decoration: InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon),
      filled: true,
      fillColor: surface,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: BorderSide.none,
      ),
    ),
  );
}

// --------------------------------------------------
// BOUTON PRINCIPAL
// --------------------------------------------------

Widget primaryButton({
  required String text,
  required bool loading,
  required VoidCallback onPressed,
}) {
  return SizedBox(
    width: double.infinity,
    height: 52,
    child: ElevatedButton(
      onPressed: loading ? null : onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: blue,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
        ),
      ),
      child: loading
          ? const CircularProgressIndicator(
              color: Colors.white,
            )
          : Text(
              text,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
    ),
  );
}

// --------------------------------------------------
// MESSAGES
// --------------------------------------------------

void showMessage(
  BuildContext context,
  String message,
) {
  showDialog(
    context: context,
    builder: (dialogContext) {
      return AlertDialog(
        backgroundColor: surface,
        title: const Text(
          'Information ZNDIGIT',
          style: TextStyle(color: green),
        ),
        content: SelectableText(
          message,
          style: const TextStyle(color: Colors.white),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(dialogContext);
            },
            child: const Text(
              'Fermer',
              style: TextStyle(color: green),
            ),
          ),
        ],
      );
    },
  );
}
