
import 'dart:io';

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

late final SupabaseClient supabase;

String networkDiagnostic = 'Test réseau en cours...';

Future<void> testNetwork() async {
  try {
    final result = await InternetAddress.lookup(
      'mpmdgidccdoxgpzeejfq.supabase.co',
    );

    networkDiagnostic = result.isNotEmpty
        ? 'DNS OK : ${result.map((e) => e.address).join(', ')}'
        : 'DNS : aucune adresse trouvée';

    debugPrint(networkDiagnostic);
  } catch (e) {
    networkDiagnostic = 'DNS ERROR : $e';
    debugPrint(networkDiagnostic);
  }
}

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await testNetwork();

  await Supabase.initialize(
    url: supabaseUrl,
    anonKey: supabaseKey,
  );

  supabase = Supabase.instance.client;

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
        brightness: Brightness.dark,
        scaffoldBackgroundColor: bg,
        colorScheme: const ColorScheme.dark(
          primary: blue,
          secondary: green,
          surface: surface,
        ),
        useMaterial3: true,
        fontFamily: 'Roboto',
      ),
      home: const AuthGate(),
    );
  }
}

// AUTHENTIFICATION

class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<AuthState>(
      stream: supabase.auth.onAuthStateChange,
      builder: (context, snapshot) {
        if (supabase.auth.currentSession != null) {
          return const HomePage();
        }
        return const LoginPage();
      },
    );
  }
}

// CONNEXION ET INSCRIPTION

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final usernameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  bool isRegister = false;
  bool loading = false;
  bool hidePassword = true;

  @override
  void dispose() {
    nameController.dispose();
    usernameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  void showMessage(String message) {
    if (!mounted) return;

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: surface,
          title: const Text(
            'ZNDIGIT',
            style: TextStyle(color: green),
          ),
          content: Text(
            message,
            style: const TextStyle(color: Colors.white),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text(
                'OK',
                style: TextStyle(color: green),
              ),
            ),
          ],
        );
      },
    );
  }

  Future<void> submit() async {
    if (!formKey.currentState!.validate()) return;

    setState(() => loading = true);

    try {
      final email = emailController.text.trim();
      final password = passwordController.text;

      if (isRegister) {
        final response = await supabase.auth.signUp(
          email: email,
          password: password,
          data: {
            'full_name': nameController.text.trim(),
            'username': usernameController.text.trim(),
          },
        );

        if (!mounted) return;

        if (response.session == null) {
          showMessage(
            'Compte créé ! Vérifie ton e-mail pour confirmer ton inscription.',
          );
        } else {
          showMessage('Bienvenue sur ZNDIGIT !');
        }
      } else {
        await supabase.auth.signInWithPassword(
          email: email,
          password: password,
        );

        if (!mounted) return;
        showMessage('Connexion réussie !');
      }
    } on AuthException catch (e) {
      if (mounted) showMessage(e.message);
    } catch (e) {
      if (mounted) {
        showMessage('Erreur technique : $e');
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
            padding: const EdgeInsets.all(24),
            child: Form(
              key: formKey,
              child: Column(
                children: [
                  const ZNLogo(size: 85),
                  const SizedBox(height: 15),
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
                    'Le Réseau Social de Demain',
                    style: TextStyle(
                      color: green,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Rapide • Efficace • Sécurisé',
                    style: TextStyle(color: muted),
                  ),
                  const SizedBox(height: 35),
                  Text(
                    isRegister ? 'Créer ton compte' : 'Bienvenue !',
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 22),

                  if (isRegister) ...[
                    _field(
                      controller: nameController,
                      label: 'Nom complet',
                      icon: Icons.person_outline,
                    ),
                    const SizedBox(height: 14),
                    _field(
                      controller: usernameController,
                      label: 'Pseudo',
                      icon: Icons.alternate_email,
                    ),
                    const SizedBox(height: 14),
                  ],

                  _field(
                    controller: emailController,
                    label: 'Adresse e-mail',
                    icon: Icons.email_outlined,
                    keyboardType: TextInputType.emailAddress,
                    validator: (value) {
                      if (value == null ||
                          !RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$')
                              .hasMatch(value.trim())) {
                        return 'Adresse e-mail invalide';
                      }
                      return null;
                    },
                  ),

                  const SizedBox(height: 14),

                  TextFormField(
                    controller: passwordController,
                    obscureText: hidePassword,
                    style: const TextStyle(color: Colors.white),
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
                              ? Icons.visibility
                              : Icons.visibility_off,
                        ),
                      ),
                      filled: true,
                      fillColor: surface,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    validator: (value) {
                      if (value == null || value.length < 8) {
                        return '8 caractères minimum';
                      }
                      return null;
                    },
                  ),

                  const SizedBox(height: 24),

                  SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: ElevatedButton(
                      onPressed: loading ? null : submit,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: green,
                        foregroundColor: bg,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      child: loading
                          ? const CircularProgressIndicator(color: bg)
                          : Text(
                              isRegister
                                  ? 'CRÉER MON COMPTE'
                                  : 'SE CONNECTER',
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 15,
                              ),
                            ),
                    ),
                  ),

                  const SizedBox(height: 18),

                  TextButton(
                    onPressed: loading
                        ? null
                        : () {
                            setState(() {
                              isRegister = !isRegister;
                            });
                          },
                    child: Text(
                      isRegister
                          ? 'Déjà inscrit ? Se connecter'
                          : 'Nouveau sur ZNDIGIT ? Créer un compte',
                      textAlign: TextAlign.center,
                      style: const TextStyle(color: green),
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

  Widget _field({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    TextInputType keyboardType = TextInputType.text,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon),
        filled: true,
        fillColor: surface,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
        ),
      ),
      validator: validator ??
          (value) {
            if (value == null || value.trim().isEmpty) {
              return 'Ce champ est obligatoire';
            }
            return null;
          },
    );
  }
}

// ACCUEIL

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int selectedIndex = 0;

  void showNotice(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: surface,
      ),
    );
  }

  Future<void> logout() async {
    await supabase.auth.signOut();
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      _homePage(),
      _simplePage(
        Icons.explore,
        'Découvrir',
        'Découvre de nouveaux talents et contenus.',
      ),
      _simplePage(
        Icons.add_circle,
        'Créer une publication',
        'La création de publications arrive bientôt.',
      ),
      _simplePage(
        Icons.video_library,
        'Vidéos',
        'Ton espace vidéo ZNDIGIT.',
      ),
      _profilePage(),
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: bg,
        title: Row(
          children: [
            const ZNLogo(size: 42),
            const SizedBox(width: 10),
            const Text(
              'ZNDIGIT',
              style: TextStyle(
                fontWeight: FontWeight.w900,
                color: Colors.white,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () {
              showNotice('Recherche bientôt disponible.');
            },
            icon: const Icon(Icons.search),
          ),
          IconButton(
            onPressed: () {
              showNotice('Aucune notification.');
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
        backgroundColor: const Color(0xFF071521),
        indicatorColor: blue.withOpacity(0.22),
        selectedIndex: selectedIndex,
        onDestinationSelected: (index) {
          setState(() => selectedIndex = index);
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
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

  Widget _profilePage() {
    final user = supabase.auth.currentUser;
    final data = user?.userMetadata ?? {};

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(25),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const ZNLogo(size: 75),
            const SizedBox(height: 18),
            Text(
              data['full_name']?.toString() ?? 'Utilisateur ZNDIGIT',
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              user?.email ?? '',
              style: const TextStyle(color: muted),
            ),
            const SizedBox(height: 30),
            ElevatedButton.icon(
              onPressed: logout,
              icon: const Icon(Icons.logout),
              label: const Text('Se déconnecter'),
              style: ElevatedButton.styleFrom(
                backgroundColor: green,
                foregroundColor: bg,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _homePage() {
    return ListView(
      padding: const EdgeInsets.symmetric(vertical: 10),
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            'Le Réseau Social de Demain',
            style: TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        const SizedBox(height: 5),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            'Rapide • Efficace • Sécurisé',
            style: TextStyle(color: green),
          ),
        ),
        const SizedBox(height: 20),
        SizedBox(
          height: 120,
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            children: [
              _story('Votre story', '＋', blue),
              _story('FasoTech', '🇧🇫', green),
              _story('BurkinaLive', '🏛️', blue),
              _story('Dream_Aero', '✈️', green),
              _story('TechAfrica', '💻', blue),
            ],
          ),
        ),
        _postCard(
          'ZNDIGIT Officiel',
          'Bienvenue sur ZNDIGIT ! 🚀\nUn réseau social moderne pour une Afrique connectée et unie.',
          '🇧🇫',
          'BURKINA FASO',
        ),
        _postCard(
          'Passion Aviation BF',
          'Le ciel du Burkina, notre fierté ! ✈️',
          '🛩️',
          'PASSION AVIATION',
        ),
        _postCard(
          'Communauté ZNDIGIT',
          'Un espace pour partager, découvrir et progresser ensemble.',
          '🌍',
          'AFRIQUE CONNECTÉE',
        ),
      ],
    );
  }

  Widget _story(String name, String symbol, Color color) {
    return Container(
      width: 85,
      margin: const EdgeInsets.only(right: 8),
      child: Column(
        children: [
          Container(
            width: 72,
            height: 72,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: color, width: 3),
              color: surface,
            ),
            child: Center(
              child: Text(
                symbol,
                style: const TextStyle(fontSize: 29),
              ),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            name,
            style: const TextStyle(fontSize: 11),
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  Widget _postCard(
    String name,
    String message,
    String visual,
    String visualTitle,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12, top: 8),
      color: surface,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ListTile(
            leading: const ZNLogo(size: 42),
            title: Text(
              name,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: const Text(
              'Public · ZNDIGIT',
              style: TextStyle(color: muted),
            ),
            trailing: const Icon(Icons.more_horiz),
          ),
          Padding(
            padding: const EdgeInsets.all(14),
            child: Text(message),
          ),
          Container(
            height: 170,
            width: double.infinity,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [blue, green],
              ),
            ),
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    visual,
                    style: const TextStyle(fontSize: 60),
                  ),
                  Text(
                    visualTitle,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      letterSpacing: 2,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const Padding(
            padding: EdgeInsets.all(12),
                  child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Icon(Icons.thumb_up_outlined, color: blue),
                Icon(Icons.chat_bubble_outline, color: muted),
                Icon(Icons.share_outlined, color: muted),
              ],
            ),
          ),
        ],
      ),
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
            Icon(icon, size: 70, color: green),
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
              style: const TextStyle(color: muted),
            ),
          ],
        ),
      ),
    );
  }
}

// LOGO ZN

class ZNLogo extends StatelessWidget {
  final double size;

  const ZNLogo({
    super.key,
    this.size = 50,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: const LinearGradient(
          colors: [Color(0xFF087BFF), Color(0xFF19D58A)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: green.withOpacity(0.25),
            blurRadius: 12,
            spreadRadius: 2,
          ),
        ],
      ),
      child: Center(
        child: Text(
          'ZN',
          style: TextStyle(
            fontSize: size * 0.38,
            fontWeight: FontWeight.w900,
            color: Colors.white,
            letterSpacing: -2,
          ),
        ),
      ),
    );
  }
// LOGO ZN

class ZNLogo extends StatelessWidget {
  final double size;

  const ZNLogo({
    super.key,
    this.size = 50,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: const LinearGradient(
          colors: [Color(0xFF087BFF), Color(0xFF19D58A)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: green.withOpacity(0.25),
            blurRadius: 12,
            spreadRadius: 2,
          ),
        ],
      ),
      child: Center(
        child: Text(
          'ZN',
          style: TextStyle(
            fontSize: size * 0.38,
            fontWeight: FontWeight.w900,
            color: Colors.white,
            letterSpacing: -2,
          ),
        ),
      ),
    );
  }
}
    
