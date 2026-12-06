import 'package:flutter/material.dart';

void main() {
  runApp(const FoodNowApp());
}

class FoodNowApp extends StatelessWidget {
  const FoodNowApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(debugShowCheckedModeBanner: false, title: 'FoodNow', theme: ThemeData(colorSchemeSeed: Colors.green, useMaterial3: true), home: const HomePage());
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String search = '';
  final List<String> cart = [];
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
  @override
  Widget build(BuildContext context) {
    final shownFoods = foods.where((food) => food['name'].toString().contains(search)).toList();
    return Scaffold(
      backgroundColor: const Color(0xFFF5F8F5),
      appBar: AppBar(backgroundColor: Colors.green, foregroundColor: Colors.white, title: const Text('FoodNow'), actions: [Padding(padding: const EdgeInsets.only(right: 16), child: Center(child: Text('🛒 ${cart.length}')))]),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        const Text('စားချင်တာကို ရွေးချယ်ပါ 🍽️', style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold, color: Colors.green)),
        const SizedBox(height: 16),
        TextField(onChanged: (value) => setState(() => search = value), decoration: InputDecoration(hintText: 'အစားအစာ ရှာရန်...', prefixIcon: const Icon(Icons.search), filled: true, fillColor: Colors.white, border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)))),
        const SizedBox(height: 20),
        const Text('အစားအစာများ', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        const SizedBox(height: 12),
        GridView.builder(shrinkWrap: true, physics: const NeverScrollableScrollPhysics(), itemCount: shownFoods.length, gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, childAspectRatio: 0.85, crossAxisSpacing: 12, mainAxisSpacing: 12), itemBuilder: (context, index) {
          final food = shownFoods[index];
          return Card(color: Colors.white, child: Padding(padding: const EdgeInsets.all(12), child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
            Text(food['emoji'], style: const TextStyle(fontSize: 42)), const SizedBox(height: 8),
            Text(food['name'], style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold)), const SizedBox(height: 5),
            Text('${food['price']} ကျပ်', style: const TextStyle(color: Colors.green)), const SizedBox(height: 8),
            SizedBox(width: double.infinity, child: ElevatedButton(onPressed: () { setState(() => cart.add(food['name'])); ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('${food['name']} ထည့်ပြီးပါပြီ'))); }, style: ElevatedButton.styleFrom(backgroundColor: Colors.green, foregroundColor: Colors.white), child: const Text('ထည့်ရန် +')))
          ])));
        }),
        const SizedBox(height: 20),
        Text('ခြင်းတောင်းထဲမှာ ${cart.length} မျိုး ရှိပါတယ်', style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: Colors.green)),
      ]),
    );
  }
}
