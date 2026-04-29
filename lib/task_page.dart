import 'package:flutter/material.dart';

class TaskPage extends StatefulWidget {
  final List<String> tasks;
  final Function(String) onAdd;
  final Function(int) onDelete;

  const TaskPage({
    super.key,
    required this.tasks,
    required this.onAdd,
    required this.onDelete,
  });

  @override
  State<TaskPage> createState() => _TaskPageState();
}

class _TaskPageState extends State<TaskPage> {
  final TextEditingController controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          const Text(
            "Tambah Task 📝",
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 15),

          TextField(
            controller: controller,
            decoration: InputDecoration(
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              labelText: "Masukkan task",
              focusedBorder: const OutlineInputBorder(
                borderSide: BorderSide(color: Color(0xFFFF5722), width: 2),
              ),
            ),
          ),

          const SizedBox(height: 10),

          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFFF5722),
              foregroundColor: Colors.white,
            ),
            onPressed: () {
              if (controller.text.isNotEmpty) {
                widget.onAdd(controller.text);
                controller.clear();
              }
            },
            child: const Text("Tambah"),
          ),

          const SizedBox(height: 20),

          Expanded(
            child: ListView.builder(
              itemCount: widget.tasks.length,
              itemBuilder: (context, index) {
                return Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 3,
                  child: ListTile(
                    leading: const Icon(
                      Icons.check_circle,
                      color: Color(0xFFFF5722),
                    ),
                    title: Text(widget.tasks[index]),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () => widget.onDelete(index),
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
}