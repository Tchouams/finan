import 'package:flutter/material.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  String _selectedLanguage = 'Français';
  final List<String> _languages = ['Français', 'English', 'Español', 'Deutsch', 'Italiano'];
  
  bool _isDarkMode = false;
  String _userName = 'Tchouambou Yann';
  String _userEmail = 'yanntchouambou@gmail.com';
  
  // Image de profil (par défaut ou personnalisée)
  final String _profileImage = 'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?ixlib=rb-4.0.3&ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&auto=format&fit=crop&w=1160&q=80';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profil'),
        backgroundColor: Color.fromARGB(255, 60, 119, 215),
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () {
              _showEditProfileDialog(context);
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Section Photo de profil
            _buildProfileHeader(),
            
            const SizedBox(height: 24),
            
            // Section Informations personnelles
            _buildPersonalInfoSection(),
            
            const SizedBox(height: 24),
            
            // Section Paramètres
            _buildSettingsSection(),
            
            const SizedBox(height: 24),
            
            // Section Catégories
            _buildCategoriesSection(),
            
            const SizedBox(height: 32),
            
            // Bouton de déconnexion
            _buildExitButton(),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileHeader() {
    return Column(
      children: [
        Stack(
          alignment: Alignment.bottomRight,
          children: [
            CircleAvatar(
              radius: 60,
              backgroundImage: NetworkImage(_profileImage),
            ),
            Container(
              decoration: const BoxDecoration(
                color: Color.fromARGB(255, 60, 119, 215),
                shape: BoxShape.circle,
              ),
              child: IconButton(
                icon: const Icon(Icons.camera_alt, color: Colors.white, size: 20),
                onPressed: () {
                  _showImageSourceDialog(context);
                },
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Text(
          _userName,
          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          _userEmail,
          style: TextStyle(
            fontSize: 16,
            color: Colors.grey.shade600,
          ),
        ),
      ],
    );
  }

  Widget _buildPersonalInfoSection() {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Informations personnelles',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color.fromARGB(255, 60, 119, 215),
              ),
            ),
            const SizedBox(height: 16),
            ListTile(
              leading: const Icon(Icons.person, color: Color.fromARGB(255, 46, 146, 7)),
              title: const Text('Nom complet'),
              subtitle: Text(_userName),
              onTap: () {
                _showEditNameDialog(context);
              },
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.email, color: Color.fromARGB(255, 46, 146, 7)),
              title: const Text('Adresse email'),
              subtitle: Text(_userEmail),
              onTap: () {
                _showEditEmailDialog(context);
              },
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.phone, color: Color.fromARGB(255, 46, 146, 7)),
              title: const Text('Téléphone'),
              subtitle: const Text('+33 6 12 34 56 78'),
              onTap: () {
                _showEditPhoneDialog(context);
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSettingsSection() {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Paramètres',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color.fromARGB(255, 60, 119, 215),
              ),
            ),
            const SizedBox(height: 16),
            ListTile(
              leading: const Icon(Icons.language, color: Color.fromARGB(255, 46, 146, 7)),
              title: const Text('Langue'),
              subtitle: Text(_selectedLanguage),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {
                _showLanguageDialog(context);
              },
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.color_lens, color: Color.fromARGB(255, 46, 146, 7)),
              title: const Text('Thème de l\'application'),
              subtitle: Text(_isDarkMode ? 'Sombre' : 'Clair'),
              trailing: Switch(
                value: _isDarkMode,
                onChanged: (value) {
                  setState(() {
                    _isDarkMode = value;
                  });
                },
                activeColor: Color.fromARGB(255, 46, 146, 7),
              ),
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.notifications, color: Color.fromARGB(255, 46, 146, 7)),
              title: const Text('Notifications'),
              subtitle: const Text('Activées'),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {
                // Navigation vers les paramètres de notifications
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCategoriesSection() {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Catégories',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color.fromARGB(255, 60, 119, 215),
              ),
            ),
            const SizedBox(height: 16),
            ListTile(
              leading: const Icon(Icons.category, color: Color.fromARGB(255, 46, 146, 7)),
              title: const Text('Gérer les catégories'),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {
                _showCategoriesDialog(context);
              },
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.savings, color: Color.fromARGB(255, 46, 146, 7)),
              title: const Text('Catégories de revenus'),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {
                // Navigation vers les catégories de revenus
              },
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.shopping_cart, color: Color.fromARGB(255, 46, 146, 7)),
              title: const Text('Catégories de dépenses'),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {
                // Navigation vers les catégories de dépenses
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildExitButton() {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: ElevatedButton.icon(
        icon: const Icon(Icons.exit_to_app),
        label: const Text(
          'Quitter l\'application',
          style: TextStyle(fontSize: 16),
        ),
        onPressed: () {
          _showExitConfirmationDialog(context);
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.red,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      ),
    );
  }

  // Dialogues et modales
  void _showImageSourceDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Changer la photo de profil'),
          content: const Text('Choisissez la source de votre image'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                // Implémenter la sélection depuis la galerie
              },
              child: const Text('Galerie'),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                // Implémenter la prise de photo
              },
              child: const Text('Appareil photo'),
            ),
          ],
        );
      },
    );
  }

  void _showLanguageDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Choisir la langue'),
          content: SizedBox(
            width: double.maxFinite,
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: _languages.length,
              itemBuilder: (BuildContext context, int index) {
                return ListTile(
                  title: Text(_languages[index]),
                  onTap: () {
                    setState(() {
                      _selectedLanguage = _languages[index];
                    });
                    Navigator.of(context).pop();
                  },
                );
              },
            ),
          ),
        );
      },
    );
  }

  void _showEditProfileDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Modifier le profil'),
          content: const Text('Fonctionnalité de modification complète du profil à venir.'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text('Fermer'),
            ),
          ],
        );
      },
    );
  }

  void _showEditNameDialog(BuildContext context) {
    TextEditingController nameController = TextEditingController(text: _userName);
    
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Modifier le nom'),
          content: TextField(
            controller: nameController,
            decoration: const InputDecoration(
              labelText: 'Nouveau nom',
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text('Annuler'),
            ),
            TextButton(
              onPressed: () {
                setState(() {
                  _userName = nameController.text;
                });
                Navigator.of(context).pop();
              },
              child: const Text('Enregistrer'),
            ),
          ],
        );
      },
    );
  }

  void _showEditEmailDialog(BuildContext context) {
    TextEditingController emailController = TextEditingController(text: _userEmail);
    
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Modifier l\'email'),
          content: TextField(
            controller: emailController,
            decoration: const InputDecoration(
              labelText: 'Nouvel email',
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text('Annuler'),
            ),
            TextButton(
              onPressed: () {
                setState(() {
                  _userEmail = emailController.text;
                });
                Navigator.of(context).pop();
              },
              child: const Text('Enregistrer'),
            ),
          ],
        );
      },
    );
  }

  void _showEditPhoneDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Modifier le téléphone'),
          content: const Text('Fonctionnalité à venir.'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text('Fermer'),
            ),
          ],
        );
      },
    );
  }

  void _showCategoriesDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Gérer les catégories'),
          content: const Text('Interface de gestion des catégories à venir.'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text('Fermer'),
            ),
          ],
        );
      },
    );
  }

  void _showExitConfirmationDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Quitter l\'application'),
          content: const Text('Êtes-vous sûr de vouloir quitter l\'application?'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text('Annuler'),
            ),
            TextButton(
              onPressed: () {
                // Fermer l'application
                Navigator.of(context).pop();
                // Note: Pour fermer complètement l'app, vous aurez besoin
                // du package system_alert_window ou d'une méthode native
              },
              child: const Text('Quitter'),
            ),
          ],
        );
      },
    );
  }
}