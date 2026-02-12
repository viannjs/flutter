import 'package:flutter/material.dart';

class TodoPageV2 extends StatefulWidget {
  const TodoPageV2({super.key});

  @override
  State<TodoPageV2> createState() => _TodoPageV2State();
}

class _TodoPageV2State extends State<TodoPageV2> {
  final TextEditingController _todoController = TextEditingController();

  // List tugas dengan status selesai/belum
  List<Map<String, dynamic>> todoList = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),

      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color.fromARGB(255, 255, 132, 50),
        child: const Icon(Icons.call_made),
        onPressed: () {
          if (_todoController.text.isNotEmpty) {
            setState(() {
              todoList.add({
                'task': _todoController.text,
                'done': false, // default belum selesai
              });
              _todoController.clear();
            });
          }
        },
      ),

      body: SafeArea(
        child: Column(
          children: [
            /// HEADER
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: const BoxDecoration(
                color: Color.fromARGB(255, 255, 132, 50),
                borderRadius: BorderRadius.vertical(
                  bottom: Radius.circular(24),
                ),
              ),
              child: const Text(
                'My To-Do Jovian',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            /// INPUT
            Padding(
              padding: const EdgeInsets.all(16),
              child: TextField(
                controller: _todoController,
                decoration: InputDecoration(
                  hintText: 'Tambah tugas...',
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),

            /// LIST
            Expanded(
              child: todoList.isEmpty
                  ? const Center(
                      child: Text(
                        'Belum ada tugas',
                        style: TextStyle(color: Colors.grey),
                      ),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      itemCount: todoList.length,
                      itemBuilder: (context, index) {
                        return Card(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: ListTile(
                            leading: Checkbox(
                              value: todoList[index]['done'],
                              onChanged: (value) {
                                setState(() {
                                  todoList[index]['done'] = value ?? false;
                                });
                              },
                            ),
                            title: Text(
                              todoList[index]['task'],
                              style: TextStyle(
                                decoration: todoList[index]['done']
                                    ? TextDecoration.lineThrough
                                    : TextDecoration.none,
                              ),
                            ),
                            trailing: IconButton(
                              icon: const Icon(Icons.delete, color: Colors.red),
                              onPressed: () {
                                setState(() {
                                  todoList.removeAt(index);
                                });
                              },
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