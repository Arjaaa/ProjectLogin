import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/contact_controller.dart';
import '../widget/textfield.dart';
import '../widget/widgetbutton.dart';

class ContactPage extends StatelessWidget {
  const ContactPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ContactController controller = Get.put(ContactController());

    return Scaffold(
      appBar: AppBar(title: const Text("")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: Textfield(
                    hint: "Enter name",
                    controller: controller.nameController,
                  ),
                ),
                const SizedBox(width: 10),
                CustomButton(
                  text: "Save",
                  color: Colors.blue,
                  textColor: Colors.white,
                  onPressed: controller.addName,
                ),
              ],
            ),
            const SizedBox(height: 20),
            Expanded(
              child: Obx(() {
                if (controller.names.isEmpty) {
                  return const Center(child: Text("No contacts yet"));
                }
                return ListView.builder(
                  itemCount: controller.names.length,
                  itemBuilder: (context, index) {
                    final contact = controller.names[index];
                    return Card(
                      child: ListTile(
                        title: Text(contact['name']),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              icon: const Icon(
                                Icons.edit,
                                color: Colors.orange,
                              ),
                              onPressed: () {
                                final editController = TextEditingController(
                                  text: contact['name'],
                                );
                                Get.defaultDialog(
                                  title: "Edit Contact",
                                  content: TextField(
                                    controller: editController,
                                  ),
                                  textConfirm: "Save",
                                  textCancel: "Cancel",
                                  onConfirm: () {
                                    controller.updateName(
                                      contact['id'],
                                      editController.text,
                                    );
                                    Get.back();
                                  },
                                );
                              },
                            ),
                            IconButton(
                              icon: const Icon(Icons.delete, color: Colors.red),
                              onPressed: () =>
                                  controller.deleteName(contact['id']),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}
