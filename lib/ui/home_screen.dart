import 'dart:typed_data';

import 'package:contact_book/bloc/contact_cubit.dart';
import 'package:contact_book/bloc/contact_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:uuid/v8.dart';

import '../models/contact_model.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final nameController = TextEditingController();
  final phoneController = TextEditingController();

  void _showContactDialog(BuildContext context, {ContactModel? contactM}) {
    final bool isEdit = contactM != null;

    nameController.text = isEdit ? contactM.name : "";
    phoneController.text = isEdit ? contactM.phoneNumber : "";

    Uint8List? selectedImage = isEdit ? contactM.imageBytes : null;

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: Text(isEdit ? 'edit' : " Add"),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                GestureDetector(
                  onTap: () async {
                    final ImagePicker picker = ImagePicker();
                    final XFile? image = await picker.pickImage(
                      source: ImageSource.gallery,
                      imageQuality: 50,
                    );
                    if (image != null) {
                      final bytes = await image.readAsBytes();
                      setDialogState(() {
                        selectedImage = bytes;
                      });
                    }
                  },
                  child: CircleAvatar(
                    radius: 40,
                    backgroundColor: Colors.grey[300],
                    backgroundImage: selectedImage != null
                        ? MemoryImage(selectedImage!)
                        : null,
                    child: selectedImage == null
                        ? const Icon(Icons.add_a_photo)
                        : null,
                  ),
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: nameController,
                  decoration: const InputDecoration(labelText: 'الاسم'),
                ),
                TextField(
                  controller: phoneController,
                  decoration: const InputDecoration(labelText: 'الرقم'),
                  keyboardType: TextInputType.phone,
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                nameController.clear();
                phoneController.clear();
                Navigator.pop(context);
              },
              child: Text('الغاء'),
            ),
            ElevatedButton(
              onPressed: () {
                if (nameController.text.isNotEmpty &&
                    phoneController.text.isNotEmpty) {
                  final contactData = ContactModel(
                    id: isEdit ? contactM!.id : const UuidV8().generate(),
                    name: nameController.text,
                    phoneNumber: phoneController.text,
                    imageBytes: selectedImage,
                  );
                  if (isEdit) {
                    context.read<ContactCubit>().editContact(contactData);
                  } else {
                    context.read<ContactCubit>().addContact(contactData);
                  }
                  nameController.clear();
                  phoneController.clear();
                  Navigator.pop(context);
                }
              },
              child: Text('حفظ'),
            ),
          ],
        ),
      ),
    );
  }

  // void _showAddContactDialog(BuildContext context) {
  //   Uint8List? selectedImage;
  //
  //   showDialog(
  //     context: context,
  //     builder: (context) => StatefulBuilder(
  //       builder: (context, setDialogState) => AlertDialog(
  //         title: const Text('Add New Contact'),
  //         content: SingleChildScrollView(
  //           child: Column(
  //             mainAxisSize: MainAxisSize.min,
  //             children: [
  //               GestureDetector(
  //                 onTap: () async {
  //                   final ImagePicker picker = ImagePicker();
  //                   final XFile? image = await picker.pickImage(
  //                     source: ImageSource.gallery,
  //                     imageQuality: 50,
  //                   );
  //                   if (image != null) {
  //                     final bytes = await image.readAsBytes();
  //                     setDialogState(() {
  //                       selectedImage = bytes;
  //                     });
  //                   }
  //                 },
  //                 child: CircleAvatar(
  //                   radius: 40,
  //                   backgroundColor: Colors.grey[300],
  //                   backgroundImage: selectedImage != null
  //                       ? MemoryImage(selectedImage!)
  //                       : null,
  //                   child: selectedImage == null
  //                       ? const Icon(Icons.add_a_photo)
  //                       : null,
  //                 ),
  //               ),
  //               const SizedBox(height: 15),
  //               TextField(
  //                 controller: nameController,
  //                 decoration: const InputDecoration(labelText: 'Name'),
  //               ),
  //               TextField(
  //                 controller: phoneController,
  //                 decoration: const InputDecoration(labelText: 'Phone Number'),
  //                 keyboardType: TextInputType.phone,
  //               ),
  //             ],
  //           ),
  //         ),
  //         actions: [
  //           TextButton(
  //             onPressed: () => Navigator.pop(context),
  //             child: const Text('الغاء'),
  //           ),
  //           ElevatedButton(
  //             onPressed: () {
  //               if (nameController.text.isNotEmpty &&
  //                   phoneController.text.isNotEmpty) {
  //                 final newContact = ContactModel(
  //                   id: UuidV8().generate(),
  //                   name: nameController.text,
  //                   phoneNumber: phoneController.text,
  //                   imageBytes: selectedImage,
  //                 );
  //                 context.read<ContactCubit>().addContact(newContact);
  //                 Navigator.pop(context);
  //               }
  //             },
  //             child: const Text('حفظ'),
  //           ),
  //         ],
  //       ),
  //     ),
  //   );
  // }
  //
  // void _showEditContactDialog(BuildContext context, ContactModel contactM) {
  //   nameController.text = contactM.name;
  //   phoneController.text = contactM.phoneNumber;
  //
  //   Uint8List? tempSelectedImage = contactM.imageBytes;
  //
  //   showDialog(
  //     context: context,
  //     builder: (context) => StatefulBuilder(
  //       builder: (context, setDialogState) => AlertDialog(
  //         title: const Text('تعديل جهة الاتصال'),
  //         content: SingleChildScrollView(
  //           child: Column(
  //             mainAxisSize: MainAxisSize.min,
  //             children: [
  //               GestureDetector(
  //                 onTap: () async {
  //                   final ImagePicker picker = ImagePicker();
  //                   final XFile? image = await picker.pickImage(
  //                     source: ImageSource.gallery,
  //                   );
  //                   if (image != null) {
  //                     final bytes = await image.readAsBytes();
  //                     setDialogState(() {
  //                       tempSelectedImage = bytes;
  //                     });
  //                   }
  //                 },
  //                 child: CircleAvatar(
  //                   radius: 40,
  //                   backgroundColor: Colors.grey[300],
  //                   backgroundImage: tempSelectedImage != null
  //                       ? MemoryImage(tempSelectedImage!)
  //                       : null,
  //                   child: tempSelectedImage == null
  //                       ? const Icon(Icons.add_a_photo)
  //                       : null,
  //                 ),
  //               ),
  //               const SizedBox(height: 15),
  //               TextField(
  //                 controller: nameController,
  //                 decoration: const InputDecoration(labelText: 'الاسم'),
  //               ),
  //               TextField(
  //                 controller: phoneController,
  //                 decoration: const InputDecoration(labelText: 'الرقم'),
  //                 keyboardType: TextInputType.phone,
  //               ),
  //             ],
  //           ),
  //         ),
  //         actions: [
  //           TextButton(
  //             onPressed: () {
  //               nameController.clear();
  //               phoneController.clear();
  //               Navigator.pop(context);
  //             },
  //             child: const Text('الغاء'),
  //           ),
  //           ElevatedButton(
  //             onPressed: () {
  //               if (nameController.text.isNotEmpty &&
  //                   phoneController.text.isNotEmpty) {
  //                 final updatedContact = ContactModel(
  //                   id: contactM.id,
  //                   name: nameController.text,
  //                   phoneNumber: phoneController.text,
  //                   imageBytes: tempSelectedImage,
  //                 );
  //                 context.read<ContactCubit>().editContact(updatedContact);
  //                 nameController.clear();
  //                 phoneController.clear();
  //                 Navigator.pop(context);
  //               }
  //             },
  //             child: const Text('حفظ'),
  //           ),
  //         ],
  //       ),
  //     ),
  //   );
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Contact Book'), centerTitle: true),
      body: BlocBuilder<ContactCubit, ContactState>(
        builder: (context, state) {
          if (state is ContactLoading) {
            return Center(
              child: CircularProgressIndicator(color: Colors.amberAccent),
            );
          } else if (state is ContactError) {
            return Center(child: Text(state.errMsg));
          } else if (state is ContactLoaded) {
            return ListView.builder(
              itemCount: state.contacts.length,
              itemBuilder: (context, index) {
                final contact = state.contacts[index];
                return Card(
                  color: Colors.blue,
                  child: ListTile(
                    leading: CircleAvatar(
                      radius: 30,
                      backgroundImage: contact.imageBytes != null
                          ? MemoryImage(contact.imageBytes!)
                          : null,
                    ),
                    title: Text(contact.name),
                    subtitle: Text(contact.phoneNumber),
                    onTap: () {
                      _showContactDialog(context, contactM: contact);
                    },
                    trailing: IconButton(onPressed: (){
                      context.read<ContactCubit>().deleteContact(contact);
                    }, icon: Icon(Icons.delete)),
                  ),
                );
              },
            );
          }
          return SizedBox.shrink();
        },
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.amberAccent,
        onPressed: () => _showContactDialog(context),
        child: const Icon(Icons.add),
      ),
    );
  }
}
