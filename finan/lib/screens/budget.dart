import 'package:flutter/material.dart';

class BudgetPage extends StatefulWidget {
  const BudgetPage({super.key});

  @override
  State<BudgetPage> createState() => _BudgetPageState();
}

class _BudgetPageState extends State<BudgetPage> {
  final _formKey = GlobalKey<FormState>();
  final _budgetController = TextEditingController();
  final _descriptionController = TextEditingController();
  
  String _selectedCurrency = 'EUR';
  final List<String> _currencies = ['EUR', 'USD', 'GBP', 'JPY', 'CAD', 'CHF'];
  
  // Liste d'exemples d'objectifs
  final List<Map<String, dynamic>> _objectives = [
    {'title': 'Épargne vacances', 'target': 1500, 'saved': 750, 'currency': 'EUR', 'deadline': '15/07/2023'},
    {'title': 'Nouvel ordinateur', 'target': 1200, 'saved': 400, 'currency': 'EUR', 'deadline': '30/09/2023'},
    {'title': 'Cadeaux Noël', 'target': 500, 'saved': 200, 'currency': 'EUR', 'deadline': '15/12/2023'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Gestion Budget'),
        backgroundColor: Color.fromARGB(255, 60, 119, 215),
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.savings),
            onPressed: () {
              // Navigation vers la page d'objectifs
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => ObjectivesPage()),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // En-tête avec image
            Container(
              height: 150,
              width: double.infinity,
              margin: const EdgeInsets.only(bottom: 20),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                image: const DecorationImage(
                  image: NetworkImage(
                    'https://images.unsplash.com/photo-1554224155-6726b3ff858f?ixlib=rb-4.0.3&ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&auto=format&fit=crop&w=1011&q=80',
                  ),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            
            // Formulaire d'ajout de budget
            Card(
              elevation: 3,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Ajouter un budget',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Color.fromARGB(255, 60, 119, 215),
                        ),
                      ),
                      const SizedBox(height: 16),
                      
                      // Montant du budget
                      TextFormField(
                        controller: _budgetController,
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                          labelText: 'Montant du budget',
                          prefixIcon: const Icon(Icons.attach_money),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Veuillez entrer un montant';
                          }
                          if (double.tryParse(value) == null) {
                            return 'Veuillez entrer un nombre valide';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 16),
                      
                      // Description
                      TextFormField(
                        controller: _descriptionController,
                        decoration: InputDecoration(
                          labelText: 'Description (optionnel)',
                          prefixIcon: const Icon(Icons.description),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      
                      // Devise
                      DropdownButtonFormField<String>(
                        value: _selectedCurrency,
                        decoration: InputDecoration(
                          labelText: 'Devise',
                          prefixIcon: const Icon(Icons.currency_exchange),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        items: _currencies.map((String currency) {
                          return DropdownMenuItem<String>(
                            value: currency,
                            child: Text(currency),
                          );
                        }).toList(),
                        onChanged: (String? newValue) {
                          setState(() {
                            _selectedCurrency = newValue!;
                          });
                        },
                      ),
                      const SizedBox(height: 20),
                      
                      // Bouton d'ajout
                      SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: ElevatedButton(
                          onPressed: _addBudget,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Color.fromARGB(255, 60, 119, 215),
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          child: const Text(
                            'Ajouter le budget',
                            style: TextStyle(fontSize: 16),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            
            const SizedBox(height: 24),
            
            // Boutons Objectif et Prévision
            Row(
              children: [
                Expanded(
                  child: SizedBox(
                    height: 60,
                    child: ElevatedButton.icon(
                      icon: const Icon(Icons.flag),
                      label: const Text('Objectifs'),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => ObjectivesPage()),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color.fromARGB(255, 46, 146, 7),
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: SizedBox(
                    height: 60,
                    child: ElevatedButton.icon(
                      icon: const Icon(Icons.trending_up),
                      label: const Text('Prévisions'),
                      onPressed: () {
                        // Navigation vers la page de prévisions
                        _showPrevisionDialog(context);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color.fromARGB(255, 60, 119, 215),
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            
            const SizedBox(height: 30),
            
            // Titre de la liste des objectifs
            const Text(
              'Mes objectifs financiers',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color.fromARGB(255, 60, 119, 215),
              ),
            ),
            const SizedBox(height: 16),
            
            // Liste des objectifs
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _objectives.length,
              itemBuilder: (context, index) {
                final objective = _objectives[index];
                final progress = objective['saved'] / objective['target'];
                
                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(16),
                    leading: CircleAvatar(
                      backgroundColor: Color.fromARGB(255, 46, 146, 7),
                      child: const Icon(Icons.flag, color: Color.fromARGB(255, 60, 119, 215)),
                    ),
                    title: Text(
                      objective['title'],
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 8),
                        LinearProgressIndicator(
                          value: progress,
                          backgroundColor: Colors.grey.shade300,
                          valueColor: const AlwaysStoppedAnimation<Color>(Color.fromARGB(255, 46, 146, 7)),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          '${objective['saved']}${objective['currency']} / ${objective['target']}${objective['currency']}',
                          style: TextStyle(
                            color: Colors.grey.shade600,
                          ),
                        ),
                        Text(
                          'Échéance: ${objective['deadline']}',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey.shade500,
                          ),
                        ),
                      ],
                    ),
                    trailing: IconButton(
                      icon: const Icon(Icons.chevron_right),
                      onPressed: () {
                        // Action pour voir les détails de l'objectif
                      },
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  void _addBudget() {
    if (_formKey.currentState!.validate()) {
      // Traitement de l'ajout du budget
      final amount = double.parse(_budgetController.text);
      final description = _descriptionController.text;
      
      // Afficher un message de succès
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Budget de $amount$_selectedCurrency ajouté avec succès!'),
          backgroundColor: Color.fromARGB(255, 46, 146, 7),
        ),
      );
      
      // Réinitialiser le formulaire
      _budgetController.clear();
      _descriptionController.clear();
    }
  }

  void _showPrevisionDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Prévisions Budgetaires'),
          content: const Text(
            'Fonctionnalité de prévisions en développement. '
            'Bientôt vous pourrez visualiser vos tendances de dépenses '
            'et projections futures.',
          ),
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

  @override
  void dispose() {
    _budgetController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }
}

// Page d'objectifs (exemple simplifié)
class ObjectivesPage extends StatelessWidget {
  const ObjectivesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mes Objectifs'),
        backgroundColor: Color.fromARGB(255, 46, 146, 7),
        foregroundColor: Colors.white,
      ),
      body: const Center(
        child: Text('Page des objectifs - En développement'),
      ),
    );
  }
}