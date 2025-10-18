import 'dart:io';

void main() {
  List<String> tasks = [];

  while (true) {
    print("\n--- To-Do App ---");
    print("1. Add Task");
    print("2. Remove Task");
    print("3. View Tasks");
    print("4. Exit");
    stdout.write("Choose an option: ");

    // Safely read user input
    String? input = stdin.readLineSync();

    // Convert input to int safely
    int? choice = int.tryParse(input ?? '');

    if (choice == null) {
      print("⚠️ Please enter a valid number!");
      continue;
    }

    if (choice == 1) {
      stdout.write("Enter task: ");
      String? newTask = stdin.readLineSync();
      if (newTask != null && newTask.trim().isNotEmpty) {
        tasks.add(newTask.trim());
        print("✅ Task added successfully!");
      } else {
        print("Task cannot be empty!");
      }
    } else if (choice == 2) {
      if (tasks.isEmpty) {
        print("No tasks to remove!");
        continue;
      }
      stdout.write("Enter task number to remove: ");
      int? index = int.tryParse(stdin.readLineSync() ?? '');
      if (index != null && index > 0 && index <= tasks.length) {
        print("Removed: ${tasks[index - 1]}");
        tasks.removeAt(index - 1);
      } else {
        print("Invalid task number!");
      }
    } else if (choice == 3) {
      if (tasks.isEmpty) {
        print("No tasks yet!");
      } else {
        print("\n Your Tasks:");
        for (int i = 0; i < tasks.length; i++) {
          print("${i + 1}. ${tasks[i]}");
        }
      }
    } else if (choice == 4) {
      print("Exiting... Goodbye!");
      break;
    } else {
      print("Invalid choice! Enter between 1–4.");
    }
  }
}
