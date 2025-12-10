import 'dart:io';
import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "File Handling",
      home: const FileScreen(),
    );
  }
}

class FileScreen extends StatefulWidget {
  const FileScreen({super.key});

  @override
  State<FileScreen> createState() => _FileScreenState();
}

class _FileScreenState extends State<FileScreen> {
  TextEditingController controller = TextEditingController();
  String fileContent = "";
  late File myFile;

  @override
  void initState() {
    super.initState();
    initFile();
  }

  // الحصول على المسار وإنشاء ملف
  Future<void> initFile() async {
    Directory dir = await getApplicationDocumentsDirectory();
    myFile = File("${dir.path}/mydata.txt");
  }

  // كتابة في الملف
  Future<void> writeFile() async {
    await myFile.writeAsString(controller.text);
    setState(() {
      fileContent = controller.text;
    });
  }

  // قراءة الملف
  Future<void> readFile() async {
    if (await myFile.exists()) {
      String content = await myFile.readAsString();
      setState(() {
        fileContent = content;
      });
    } else {
      setState(() {
        fileContent = "⚠ الملف غير موجود!";
      });
    }
  }

  // حذف الملف
  Future<void> deleteFile() async {
    if (await myFile.exists()) {
      await myFile.delete();
      setState(() {
        fileContent = "✔️ تم حذف الملف.";
      });
    } else {
      setState(() {
        fileContent = "⚠ لا يوجد ملف لحذفه.";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("التعامل مع الملفات"),
        backgroundColor: Colors.blueGrey,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: controller,
              decoration: const InputDecoration(
                labelText: "اكتب نص ليتم حفظه في ملف",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                ElevatedButton(onPressed: writeFile, child: const Text("حفظ")),
                ElevatedButton(onPressed: readFile, child: const Text("قراءة")),
                ElevatedButton(
                  onPressed: deleteFile,
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                  child: const Text("حذف"),
                ),
              ],
            ),

            const SizedBox(height: 30),

            const Text(
              "محتوى الملف:",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),

            Text(
              fileContent,
              style: const TextStyle(fontSize: 20),
            ),
          ],
        ),
      ),
    );
  }
}
