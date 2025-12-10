import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Shared Preferences Demo",
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  TextEditingController controller = TextEditingController();
  String savedName = "";

  @override
  void initState() {
    super.initState();
    loadData();
  }

  /// تحميل البيانات
  Future<void> loadData() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      savedName = prefs.getString("username") ?? "لا يوجد بيانات محفوظة";
    });
  }

  /// حفظ البيانات
  Future<void> saveData() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString("username", controller.text);
    loadData();
  }

  /// حذف البيانات
  Future<void> deleteData() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove("username");
    loadData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Shared Preferences"),
        backgroundColor: Colors.blueGrey,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: controller,
              decoration: const InputDecoration(
                labelText: "أدخل اسمك",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: saveData,
              child: const Text("حفظ"),
            ),

            const SizedBox(height: 10),

            ElevatedButton(
              onPressed: deleteData,
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
              child: const Text("حذف البيانات"),
            ),

            const SizedBox(height: 30),

            Text(
              "الاسم المحفوظ:",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),

            Text(
              savedName,
              style: const TextStyle(fontSize: 20),
            ),
          ],
        ),
      ),
    );
  }
}
