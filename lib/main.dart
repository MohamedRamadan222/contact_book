import 'package:contact_book/bloc/contact_cubit.dart';
import 'package:contact_book/models/contact_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/adapters.dart';

import 'ui/home_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // init the hive
  await Hive.initFlutter();

  // register the adopter
  Hive.registerAdapter(ContactModelAdapter());

  await Hive.openBox<ContactModel>('contactHive');

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ContactCubit()..getAllContacts(),
      child: MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Contact Book ', home: Home()),
    );
  }
}
