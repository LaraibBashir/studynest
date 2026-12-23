import 'package:flutter/material.dart';
import 'custom_text_field.dart';

class AddSessionSheet extends StatelessWidget {
  final Function(String title, String desc) onAdd;

  const AddSessionSheet({super.key, required this.onAdd});

  @override
  Widget build(BuildContext context) {
    TextEditingController titleController = TextEditingController();
    TextEditingController descController = TextEditingController();

    return Padding(

      padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(5),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'New study session',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                  ),
                  InkWell(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: const CircleAvatar(
                      radius: 14,
                      backgroundColor: Color(0xFFE8E6F7),
                      child: Icon(Icons.close, size: 16, color: Color(0xFF4339A8)),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              CustomTextField(
                controller: titleController,
                hint: 'TITLE',
                fillColor: const Color(0xFFF1F0FA),
              ),
              const SizedBox(height: 10),
              CustomTextField(
                controller: descController,
                hint: 'Description',
                maxLines: 3,
                fillColor: const Color(0xFFF1F0FA),
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () {},
                      icon: const Icon(Icons.calendar_today_outlined, size: 14),
                      label: const Text('Fri, 16 Oct', style: TextStyle(fontSize: 12)),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () {},
                      icon: const Icon(Icons.access_time, size: 14),
                      label: const Text('5:00 PM', style: TextStyle(fontSize: 12)),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 40),
              SizedBox(
                width: double.infinity,
                height: 46,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF4339A8),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(25),
                    ),
                  ),
                  onPressed: () {
                    onAdd(titleController.text, descController.text);
                    Navigator.pop(context);
                  },
                  child: const Text(
                    'Add session',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
