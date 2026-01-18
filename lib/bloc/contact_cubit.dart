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

  Future<void> editContact(ContactModel updatedContact) async {
    try {
      // 1. ابحث عن المفتاح (key) الخاص بالعنصر الذي يمتلك نفس الـ ID
      final keyToUpdate = _box.keys.firstWhere(
        (k) => _box.get(k)?.id == updatedContact.id,
        orElse: () => null,
      );

      if (keyToUpdate != null) {
        // 2. استخدم المفتاح الصحيح لتحديث البيانات في Hive
        await _box.put(keyToUpdate, updatedContact);

        // apdate the state
        getAllContacts();
      } else {
        emit(ContactError('لم يتم العثور على جهة الاتصال لتحديثها'));
      }
    } catch (e) {
      emit(ContactError('Issue in editing contact: $e'));
    }
  }
}
