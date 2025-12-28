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
    return MaterialApp(home: NotePage());
  }
}

class NotePage extends StatefulWidget {
  @override
  _NotePageState createState() => _NotePageState();
}

class _NotePageState extends State<NotePage> {
  TextEditingController _controller = TextEditingController();
  String _content = "";

  Future<String> get _localPath async {
    final directory = await getApplicationDocumentsDirectory();
    return directory.path;
  }

  Future<File> get _localFile async {
    final path = await _localPath;
    return File('$path/note.txt');
  }

  Future<File> writeNote(String text) async {
    final file = await _localFile;
    return file.writeAsString(text);
  }

  Future<String> readNote() async {
    try {
      final file = await _localFile;
      String contents = await file.readAsString();
      return contents;
    } catch (e) {
      return "";
    }
  }

  @override
  void initState() {
    super.initState();
    readNote().then((value) {
      setState(() {
        _content = value;
        _controller.text = value;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Catatan Sederhana")),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              maxLines: 5,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                hintText: "Tulis catatan di sini...",
              ),
            ),
            SizedBox(height: 10),
            ElevatedButton(
              onPressed: () async {
                await writeNote(_controller.text);
                setState(() {
                  _content = _controller.text;
                });
              },
              child: Text("Simpan"),
            ),
            SizedBox(height: 20),
            Text("Isi Catatan:"),
            Text(_content, style: TextStyle(fontSize: 16)),
          ],
        ),
      ),
    );
  }
}
