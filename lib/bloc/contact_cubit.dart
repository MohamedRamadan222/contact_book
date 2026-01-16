import 'package:bloc/bloc.dart';
import 'package:contact_book/bloc/contact_state.dart';
import 'package:contact_book/models/contact_model.dart';
import 'package:hive_flutter/adapters.dart';

class ContactCubit extends Cubit<ContactState> {
  ContactCubit() : super(ContactInitial());

  final Box<ContactModel> _box = Hive.box<ContactModel>('contactHive');

  void getAllContacts() {
    try {
      emit(ContactLoading());

      final contacts = _box.values.toList();
      emit(ContactLoaded(contacts));
    } catch (e) {
      emit(ContactError('an error happened $e'));
    }
  }

  Future<void> addContact(ContactModel newContact) async {
    try {
      await _box.add(newContact);
      getAllContacts();
    } catch (e) {
      emit(ContactError('فشل فى اضافة جهة contact'));
    }
  }

  Future<void> deleteContact(ContactModel contact) async {
    try {
      await contact.delete();

      getAllContacts();
    } catch (e) {
      emit(ContactError('failed to delete the contact'));
    }
  }

  Future<void> editContact(ContactModel contact) async {
    try {
      await _box.put(contact.key, contact);

      getAllContacts();
    } catch (e) {
      emit(ContactError('Issue in editing contact: $e'));
    }
  }
}
