import 'package:finan/screens/budget.dart';
import 'package:finan/screens/profil.dart';
import 'package:finan/screens/statistics.dart';
import 'package:flutter/material.dart';
import 'package:finan/screens/chat.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  int _currentIndex = 0;

  final List<Widget> _pages = [
    const HomeContent(),
    const Statistics(),
    const ChatBotPage(),
    const BudgetPage(),
    const ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        selectedItemColor: Color.fromARGB(255, 60, 119, 215),
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.bar_chart), label: "Statistique"),
          BottomNavigationBarItem(icon: Icon(Icons.chat), label: "Chat"),
          BottomNavigationBarItem(icon: Icon(Icons.account_balance_wallet), label: "Budget"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profil"),
        ],
      ),

      // Bouton flottant qui ouvre la fenêtre
      floatingActionButton:_currentIndex == 0?
       FloatingActionButton(
        onPressed: () {
          showModalBottomSheet(
            context: context,
            isScrollControlled: true, // occupe plus d'espace
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
            ),
            builder: (context) => const AddTransactionSheet(),
          );
        },
        backgroundColor: Color.fromARGB(255, 60, 119, 215),
        child: const Icon(Icons.add, size: 30),
      ) :null,
      // Position du bouton au-dessus de la barre de navigation
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}

// ======================
// Ton contenu principal
// ======================
class HomeContent extends StatelessWidget {
  const HomeContent({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: SizedBox(height: 340, child: _head(context)),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Text(
                    'Historique des Transactions',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 19,
                      color: Colors.black,
                    ),
                  ),
                  Text(
                    'voir tout',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 15,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            ),
          ),
          SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) {
                return ListTile(
                  leading: ClipRRect(
                    borderRadius: BorderRadius.circular(5),
                    child: Image.asset('images/wallet.png', height: 40),
                  ),
                  title: const Text(
                    'Transfert',
                    style: TextStyle(fontSize: 17, fontWeight: FontWeight.w600),
                  ),
                  subtitle: const Text(
                    'du jour',
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                  trailing: const Text(
                    'XAF 1400',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 19,
                      color: Color.fromARGB(255, 46, 146, 7),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _head(BuildContext context) {
    return Stack(
      children: [
        Column(
          children: [
            Container(
              width: double.infinity,
              height: 240,
              decoration: const BoxDecoration(
                color: Color.fromARGB(255, 233, 245, 244),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(20),
                  bottomRight: Radius.circular(20),
                ),
              ),
              child: Stack(
                children: [
                  // Ligne contenant Salut Yann + Logo + Notification
                  Positioned(
                    top: 35,
                    left: 10,
                    right: 10,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // Texte "Salut Yann"
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: const [
                            Text(
                              'Salut',
                              style: TextStyle(
                                fontWeight: FontWeight.w500,
                                fontSize: 16,
                                color: Color.fromARGB(255, 53, 46, 46),
                              ),
                            ),
                            Text(
                              'Yann',
                              style: TextStyle(
                                fontWeight: FontWeight.w600,
                                fontSize: 16,
                                color: Color.fromARGB(255, 53, 46, 46),
                              ),
                            ),
                          ],
                        ),

                        // Logo au centre
                        Image.asset(
                          "images/logap.png", // Mets ton logo ici
                          height: 70,
                          width: 70,
                        ),

                        // Bouton notification
                        InkWell(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (_) => const NotificationPage()),
                            );
                          },
                          borderRadius: BorderRadius.circular(10),
                          child: Container(
                            height: 40,
                            width: 40,
                            decoration: BoxDecoration(
                              color: const Color.fromRGBO(255, 255, 255, 0.1),
                              borderRadius: BorderRadius.circular(7),
                            ),
                            child: const Icon(
                              Icons.notifications_none,
                              size: 28,
                              color:Color.fromARGB(255, 53, 46, 46),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        // Ton container de solde
        Positioned(
          top: 140,
          left: 37,
          child: Container(
            height: 170,
            width: 320,
            decoration: BoxDecoration(
              boxShadow: [
                BoxShadow(
                  color: const Color.fromARGB(77, 25, 112, 206),
                  offset: const Offset(0, 6),
                  blurRadius: 12,
                  spreadRadius: 6,
                )
              ],
              color: const Color.fromARGB(255, 60, 119, 215),
              borderRadius: BorderRadius.circular(15),
            ),
            child: Column(
              children: [
                const SizedBox(height: 10),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 15),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: const [
                      Text(
                        'Solde Total',
                        style: TextStyle(
                          fontWeight: FontWeight.w500,
                          fontSize: 16,
                          color: Color.fromARGB(255, 224, 223, 223),
                        ),
                      ),
                      Icon(Icons.more_horiz, color: Colors.white),
                    ],
                  ),
                ),
                const SizedBox(height: 7),
                const Padding(
                  padding: EdgeInsets.only(left: 15),
                  child: Row(
                    children: [
                      Text(
                        'XAF 275',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 25,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 25),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 15),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: const [
                          CircleAvatar(
                            radius: 13,
                            backgroundColor:  Color.fromARGB(255, 60, 119, 215),
                            child: Icon(Icons.arrow_downward,
                                color: Colors.white, size: 19),
                          ),
                          SizedBox(width: 7),
                          Text(
                            'Revenus',
                            style: TextStyle(
                              fontWeight: FontWeight.w500,
                              fontSize: 16,
                              color: Color.fromARGB(255, 216, 216, 216),
                            ),
                          ),
                        ],
                      ),
                      Row(
                        children: const [
                          CircleAvatar(
                            radius: 13,
                            backgroundColor: Color.fromARGB(255, 60, 119, 215),
                            child: Icon(Icons.arrow_upward,
                                color: Colors.white, size: 19),
                          ),
                          SizedBox(width: 7),
                          Text(
                            'Dépenses',
                            style: TextStyle(
                              fontWeight: FontWeight.w500,
                              fontSize: 16,
                              color: Color.fromARGB(255, 216, 216, 216),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 6),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 30),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: const [
                      Text(
                        'XAF 1500',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 17,
                          color: Colors.white,
                        ),
                      ),
                      Text(
                        'XAF 4500',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 17,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                )
              ],
            ),
          ),
        ),
      ],
    );
  }
}

// ======================
// Fenêtre d'ajout transaction
// ======================
class AddTransactionSheet extends StatefulWidget {
  const AddTransactionSheet({super.key});

  @override
  State<AddTransactionSheet> createState() => _AddTransactionSheetState();
}

class _AddTransactionSheetState extends State<AddTransactionSheet> {
  bool isExpense = true; // true = EXPENSES, false = INCOME
  String selectedCategory = '';
  String selectedDate = '26/08\ntoday';
  final TextEditingController amountController = TextEditingController();
  final TextEditingController commentController = TextEditingController();

  // Catégories avec leurs icônes et couleurs modernes
  final List<Map<String, dynamic>> categories = [
    {'name': 'Health', 'icon': Icons.medical_services_rounded, 'color': const Color(0xFFE53E3E)},
    {'name': 'Leisure', 'icon': Icons.sports_esports_rounded, 'color': const Color(0xFF38B2AC)},
    {'name': 'Home', 'icon': Icons.house_rounded, 'color': const Color(0xFFED8936)},
    {'name': 'Cafe', 'icon': Icons.coffee_rounded, 'color': const Color(0xFF9F7AEA)},
    {'name': 'Education', 'icon': Icons.menu_book_rounded, 'color': const Color(0xFF3182CE)},
    {'name': 'Gifts', 'icon': Icons.redeem_rounded, 'color': const Color(0xFFD53F8C)},
    {'name': 'Groceries', 'icon': Icons.shopping_cart_rounded, 'color': const Color(0xFF38A169)},
    {'name': 'More', 'icon': Icons.more_horiz_rounded, 'color': const Color(0xFF718096)},
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.85,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Column(
        children: [
          // Header avec titre et bouton retour
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
            decoration: const BoxDecoration(
              color:  Color.fromARGB(255, 60, 119, 215),
              borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
            ),
            child: Row(
              children: [
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.arrow_back_ios, color: Colors.white, size: 20),
                ),
                const Expanded(
                  child: Text(
                    'Add Transactions',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const SizedBox(width: 40),
              ],
            ),
          ),

          // Onglets EXPENSES / INCOME
          Container(
            color:  Color.fromARGB(255, 60, 119, 215),
            child: Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: () => setState(() => isExpense = true),
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      decoration: BoxDecoration(
                        border: isExpense 
                            ? const Border(bottom: BorderSide(color: Colors.white, width: 2))
                            : null,
                      ),
                      child: Text(
                        'EXPENSES',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: isExpense ? Colors.white : Colors.white70,
                          fontWeight: isExpense ? FontWeight.bold : FontWeight.normal,
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: GestureDetector(
                    onTap: () => setState(() => isExpense = false),
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      decoration: BoxDecoration(
                        border: !isExpense 
                            ? const Border(bottom: BorderSide(color: Colors.white, width: 2))
                            : null,
                      ),
                      child: Text(
                        'INCOME',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: !isExpense ? Colors.white : Colors.white70,
                          fontWeight: !isExpense ? FontWeight.bold : FontWeight.normal,
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(15),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Champ montant
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: amountController,
                          keyboardType: TextInputType.number,
                          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                          decoration: const InputDecoration(
                            hintText: '0',
                            border: UnderlineInputBorder(),
                            hintStyle: TextStyle(fontSize: 20, color: Colors.grey),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      const Text(
                        'XAF',
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: Colors.grey[200],
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: const Icon(Icons.calculate, color: Colors.grey, size: 20),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  // Account
                  const Text('Account', style: TextStyle(color: Colors.grey, fontSize: 14)),
                  const SizedBox(height: 3),
                  const Text('Main', style: TextStyle(color:  Color.fromARGB(255, 60, 119, 215), fontSize: 16, fontWeight: FontWeight.w600)),

                  const SizedBox(height: 20),

                  // Catégories
                  const Text('Categories', style: TextStyle(color: Colors.grey, fontSize: 14)),
                  const SizedBox(height: 10),
                  
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 4,
                      crossAxisSpacing: 15,
                      mainAxisSpacing: 15,
                      childAspectRatio: 0.9,
                    ),
                    itemCount: categories.length,
                    itemBuilder: (context, index) {
                      final category = categories[index];
                      final isSelected = selectedCategory == category['name'];
                      
                      return GestureDetector(
                        onTap: () => setState(() => selectedCategory = category['name']),
                        child: Column(
                          children: [
                            Container(
                              width: 50,
                              height: 50,
                              decoration: BoxDecoration(
                                color: category['color'],
                                borderRadius: BorderRadius.circular(25),
                                border: isSelected ? Border.all(color: Colors.black, width: 2) : null,
                              ),
                              child: Icon(category['icon'], color: Colors.white, size: 20),
                            ),
                            const SizedBox(height: 5),
                            Text(
                              category['name'],
                              style: TextStyle(
                                fontSize: 10,
                                color: isSelected ? Colors.black : Colors.grey[600],
                                fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),

                  const SizedBox(height: 20),

                  // Sélection de date
                  Row(
                    children: [
                      _buildDateButton('26/08\ntoday', true),
                      const SizedBox(width: 10),
                      _buildDateButton('25/08\nyesterday', false),
                      const SizedBox(width: 10),
                      _buildDateButton('14/08\nlast', false),
                      const Spacer(),
                      Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: Colors.grey[200],
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: const Icon(Icons.calendar_today, color: Colors.grey, size: 18),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  // Tags
                  Row(
                    children: [
                      const Text('Tags', style: TextStyle(color: Colors.grey, fontSize: 14)),
                      const Spacer(),
                      const Icon(Icons.search, color: Colors.grey, size: 20),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      border: Border.all(color: Color.fromARGB(255, 60, 119, 215)),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.add, color: Color.fromARGB(255, 60, 119, 215), size: 14),
                        SizedBox(width: 3),
                        Text('Add tag', style: TextStyle(color: Color.fromARGB(255, 60, 119, 215), fontSize: 12)),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  // Commentaire
                  const Text('Comment', style: TextStyle(color: Colors.grey, fontSize: 14)),
                  const SizedBox(height: 5),
                  TextField(
                    controller: commentController,
                    decoration: const InputDecoration(
                      hintText: 'Comment',
                      border: UnderlineInputBorder(),
                      suffixText: '0/4096',
                      suffixStyle: TextStyle(color: Colors.grey, fontSize: 10),
                    ),
                  ),

                  const SizedBox(height: 30),

                  // Bouton Add
                  SizedBox(
                    width: double.infinity,
                    height: 45,
                    child: ElevatedButton(
                      onPressed: () => Navigator.pop(context),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color.fromARGB(255, 46, 146, 7),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
                      ),
                      child: const Text(
                        'Add',
                        style: TextStyle(color: Colors.black, fontSize: 16, fontWeight: FontWeight.w600),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDateButton(String text, bool isSelected) {
    return GestureDetector(
      onTap: () => setState(() => selectedDate = text),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? const Color.fromARGB(255, 60, 119, 215) : Colors.grey[200],
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(
          text,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: isSelected ? Colors.white : Colors.grey[600],
            fontSize: 10,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
          ),
        ),
      ),
    );
  }
}

// Exemple de page notification
class NotificationPage extends StatelessWidget {
  const NotificationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Notifications")),
      body: const Center(child: Text("Liste des notifications")),
    );
  }
}