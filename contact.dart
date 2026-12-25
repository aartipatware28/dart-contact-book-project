import 'dart:io';

void addContact(List<String> names) {
  
  stdout.write('Enter contact name:');
  String? newName = stdin.readLineSync();
  newName = newName?.trim();

  if (newName != null && newName.isNotEmpty){
     if(names.contains(newName)) {
      print('Contact Already Exists');
     } else {
      names.add(newName);
      
      print('Contact Added');
     }
  } else {
    print('Invalid Name');
  }
}

void searchContact(List<String> contact) {
  stdout.write('Enter name to search');
  String? searchName = stdin.readLineSync();
  searchName = searchName?.trim();
  

  if (searchName != null && contact.contains(searchName)) {
    print('Contact Found');
  } else {
    print('Contact Not Found');
  }
}
 
void deleteContact(List<String> contact) {
  stdout.write('Enter name to delete:');
  String? deleteName = stdin.readLineSync();
  deleteName = deleteName?.trim();

  if (deleteName != null && contact.remove(deleteName)) {
    print('Contact Deleted');
  } else {
    print('Contact Not Found');
  }
}

void displayContact(List<String> contact) {
  if (contact.isEmpty) {
    print('No Contact Available');
  } else {
    print(contact);
  }
}

void updateContact(List<String>contact) {
  stdout.write('Enter old name: ');
  String? oldName = stdin.readLineSync();
  oldName = oldName?.trim();

  stdout.write('Enter new name: ');
  String? newName = stdin.readLineSync();
  newName = newName?.trim();
 

  if (oldName != null && 
      newName != null && 
      newName.isNotEmpty &&
      contact.contains(oldName)){ 

  if (newName != oldName && contact.contains(newName)){
    print('Contact Already Exists');
  } else {
    int index = contact.indexOf(oldName);
    contact[index] = newName;
    print('Contact Updated');
    }
  } else {
    print('Contact not Found');
  }
}
void showMenu() {
  print('1. Add Contact');
  print('2. Search Contact');
  print('3. Delete Contact');
  print('4. Display Contact');
  print('5. Update Contact');
  print('6. Exit');
}

void main() {
  List<String> names = ['Aman', 'Riya', 'Rahul'];
  while (true) {
   showMenu();
    stdout.write('Choose an option: ');
    String? choice = stdin.readLineSync();

    int? option = int.tryParse(choice ?? '');
  

     switch (option) {
    case 1:
    addContact(names);
    break;
    
    case 2:
    searchContact(names);
    break;

    case 3:
    deleteContact(names);
    break;

    case 4:
    displayContact(names);
    break;

    case 5: 
    updateContact(names);
    break;

    case 6:
    print('Thank You');
    return;

    default:
    print('Invalid Option');
  }
}
}