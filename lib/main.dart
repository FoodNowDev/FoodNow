
import 'package:flutter/material.dart';

void main() {
  runApp(const FoodNowApp());
}

class FoodNowApp extends StatelessWidget {
  const FoodNowApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'FoodNow',
      theme: ThemeData(
        colorSchemeSeed: Colors.green,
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
  String search = '';
  final Map<String, int> cart = {};

  final List<Map<String, dynamic>> foods = [
    {'name': 'ကြက်ကြော်', 'price': 5000, 'emoji': '🍗'},
    {'name': 'ဒံပေါက်', 'price': 4500, 'emoji': '🍛'},
    {'name': 'ကြေးအိုး', 'price': 4000, 'emoji': '🍜'},
    {'name': 'မုန့်ဟင်းခါး', 'price': 2500, 'emoji': '🍲'},
    {'name': 'ပီဇာ', 'price': 8000, 'emoji': '🍕'},
    {'name': 'ဘာဂါ', 'price': 6000, 'emoji': '🍔'},
    {'name': 'လက်ဖက်ရည်', 'price': 1500, 'emoji': '☕'},
    {'name': 'ဖျော်ရည်', 'price': 2000, 'emoji': '🧃'},
  ];

  int get cartCount =>
      cart.values.fold(0, (sum, quantity) => sum + quantity);

  int get totalPrice {
    int total = 0;
    for (final entry in cart.entries) {
      final food = foods.firstWhere(
        (item) => item['name'] == entry.key,
      );
      total += (food['price'] as int) * entry.value;
    }
    return total;
  }

  void addToCart(String name) {
    setState(() {
      cart[name] = (cart[name] ?? 0) + 1;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('$name ကို Cart ထဲထည့်ပြီးပါပြီ')),
    );
  }

  void changeQuantity(String name, int amount) {
    setState(() {
      final newQuantity = (cart[name] ?? 0) + amount;
      if (newQuantity <= 0) {
        cart.remove(name);
      } else {
        cart[name] = newQuantity;
      }
    });
  }

  void showCart() {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, updateDialog) {
            return AlertDialog(
              title: const Text('My Cart 🛒'),
              content: SizedBox(
                width: double.maxFinite,
                child: cart.isEmpty
                    ? const Text('Cart ထဲမှာ အစားအစာ မရှိသေးပါ။')
                    : Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          SizedBox(
                            height: 220,
                            child: ListView(
                              shrinkWrap: true,
                              children: cart.entries.map((entry) {
                                final food = foods.firstWhere(
                                  (item) => item['name'] == entry.key,
                                );
                                final price = food['price'] as int;

                                return ListTile(
                                  title: Text(entry.key),
                                  subtitle: Text(
                                    '${price * entry.value} ကျပ်',
                                  ),
                                  trailing: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      IconButton(
                                        onPressed: () {
                                          changeQuantity(entry.key, -1);
                                          updateDialog(() {});
                                        },
                                        icon: const Icon(
                                          Icons.remove_circle_outline,
                                        ),
                                      ),
                                      Text('${entry.value}'),
                                      IconButton(
                                        onPressed: () {
                                          changeQuantity(entry.key, 1);
                                          updateDialog(() {});
                                        },
                                        icon: const Icon(
                                          Icons.add_circle_outline,
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              }).toList(),
                            ),
                          ),
                          const Divider(),
                          Text(
                            'စုစုပေါင်း - $totalPrice ကျပ်',
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(dialogContext),
                  child: const Text('ပိတ်မည်'),
                ),
                if (cart.isNotEmpty)
                  ElevatedButton(
                    onPressed: () {
                      Navigator.pop(dialogContext);
                      showOrderForm();
                    },
                    child: const Text('Order Now'),
                  ),
              ],
            );
          },
        );
      },
    );
  }

  void showOrderForm() {
    final nameController = TextEditingController();
    final phoneController = TextEditingController();
    final addressController = TextEditingController();

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('မှာယူရန် အချက်အလက်'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: nameController,
                  decoration: const InputDecoration(
                    labelText: 'အမည်',
                    prefixIcon: Icon(Icons.person),
                  ),
                ),
                TextField(
                  controller: phoneController,
                  keyboardType: TextInputType.phone,
                  decoration: const InputDecoration(
                    labelText: 'ဖုန်းနံပါတ်',
                    prefixIcon: Icon(Icons.phone),
                  ),
                ),
                TextField(
                  controller: addressController,
                  maxLines: 2,
                  decoration: const InputDecoration(
                    labelText: 'ပို့ဆောင်မည့်လိပ်စာ',
                    prefixIcon: Icon(Icons.location_on),
                  ),
                ),
                const SizedBox(height: 15),
                Text(
                  'ကျသင့်ငွေ - $totalPrice ကျပ်',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('ပယ်ဖျက်မည်'),
            ),
            ElevatedButton(
              onPressed: () {
                if (nameController.text.trim().isEmpty ||
                    phoneController.text.trim().isEmpty ||
                    addressController.text.trim().isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('အချက်အလက်အားလုံး ဖြည့်ပေးပါ။'),
                    ),
                  );
                  return;
                }

                final orderName = nameController.text.trim();

                Navigator.pop(dialogContext);

                setState(() {
                  cart.clear();
                });

                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      '$orderName ရေ၊ Order တင်ပြီးပါပြီ။',
                    ),
                    duration: const Duration(seconds: 4),
                  ),
                );
              },
              child: const Text('Order တင်မည်'),
            ),
          ],
        );
      },
    ).then((_) {
      nameController.dispose();
      phoneController.dispose();
      addressController.dispose();
    });
  }

  @override
  Widget build(BuildContext context) {
    final filteredFoods = foods.where((food) {
      return food['name'].toString().contains(search);
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'FoodNow 🍽️',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            onPressed: showCart,
            icon: Stack(
              clipBehavior: Clip.none,
              children: [
                const Icon(Icons.shopping_cart),
                if (cartCount > 0)
                  Positioned(
                    right: -8,
                    top: -8,
                    child: CircleAvatar(
                      radius: 9,
                      backgroundColor: Colors.red,
                      child: Text(
                        '$cartCount',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 11,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            TextField(
              onChanged: (value) {
                setState(() => search = value);
              },
              decoration: InputDecoration(
                hintText: 'အစားအစာ ရှာရန်...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
            ),
            const SizedBox(height: 15),
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'အစားအစာများ',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 10),
            Expanded(
              child: GridView.builder(
                itemCount: filteredFoods.length,
                gridDelegate:
                    const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.75,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                ),
                itemBuilder: (context, index) {
                  final food = filteredFoods[index];

                  return Card(
                    elevation: 3,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(10),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            food['emoji'],
                            style: const TextStyle(fontSize: 48),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            food['name'],
                            style: const TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 5),
                          Text('${food['price']} ကျပ်'),
                          const SizedBox(height: 8),
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                              onPressed: () =>
                                  addToCart(food['name']),
                              child: const Text('Add to Cart'),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
