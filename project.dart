import 'dart:io';

List<Map<String, dynamic>> studentKaRecords = [];

String adminKaUsername = "admin";
String adminKaPassword = "0000";

String teacherKaUsername = "teacher";
String teacherKaPassword = "9999";

String studentKaUsername = "student";
String studentKaPassword = "8888";

String? currentStudentRoll;

void main() {
  print("\nWelcome To Student Management System Sir");

  while (true) {
    print("\nApna Section Choose Karo");
    print("1. Admin Ke Liye");
    print("2. Teacher Ke Liye");
    print("3. Student Ke Liye");
    print("4. Exit Ke Liye");
    stdout.write("Apni Choice Enter Karo: ");
    String? apnaSectionChooseKaro = stdin.readLineSync();

    switch (apnaSectionChooseKaro) {
      case "1":
        if (login(adminKaUsername, adminKaPassword)) {
          adminKaMenu();
        }
        break;

      case "2":
        if (login(teacherKaUsername, teacherKaPassword)) {
          teacherKaMenu();
        }
        break;

      case "3":
        if (login(studentKaUsername, studentKaPassword)) {
          stdout.write("Apna Roll No Enter Karo: ");
          currentStudentRoll = stdin.readLineSync();
          studentKaMenu();
        }
        break;

      case "4":
        print("ALLAH HAFIZ");
        return;
      default:
        print("Invalid Choice, Dubara Try Karo");
    }
  }
}

bool login(String SaheUser, String SahePassword) {
  int userKiAttempts = 0;
  while (userKiAttempts < 3) {
    stdout.write("UserName Enter Karo: ");
    String? userName = stdin.readLineSync();

    stdout.write("Password Enter Karo: ");
    String? password = stdin.readLineSync();

    if (userName == SaheUser && password == SahePassword) {
      print("Login Hogaya Successfully, Welcome $userName");
      return true;
    } else {
      userKiAttempts++;
      print("Ghalat Credentials Munna. Baqi Attempts: ${3 - userKiAttempts}");
    }
  }
  print("Bohat Zyada Ghalat Attempts. Wapis Main Menu Me Jaao");
  return false;
}

void adminKaMenu() {
  while (true) {
    print("\n===== Admin Ka Menu =====");
    print("1. Add Student");
    print("2. View Sab Students");
    print("3. Update Student");
    print("4. Delete Student");
    print("5. Logout");
    stdout.write("Apni Choice Select Karo: ");
    String? choose = stdin.readLineSync();

    switch (choose) {
      case "1":
        addStudent();
        break;
      case "2":
        viewStudents();
        break;
      case "3":
        updateStudent();
        break;
      case "4":
        deleteStudent();
        break;
      case "5":
        print("Admin Logout Hogaya");
        return;
      default:
        print("Ghalat Input Larke");
    }
  }
}

void teacherKaMenu() {
  while (true) {
    print("\n===== Teacher Ka Menu =====");
    print("1. View Sab Students");
    print("2. Search Student Roll No Se");
    print("3. Enter Marks Student Ke Liye");
    print("4. Assign Grade Student Ko");
    print("5. View Result Student Ka");
    print("6. Update Marks Student Ke Liye");
    print("7. Delete Marks Student Ke Liye");
    print("8. Update Grade Student Ko");
    print("9. Delete Grade Student Ko");
    print("10. Logout");
    stdout.write("Apna Option Select Karo: ");
    String? choice = stdin.readLineSync();

    switch (choice) {
      case "1":
        viewStudents();
        break;
      case "2":
        searchStudent();
        break;
      case "3":
        enterMarks();
        break;
      case "4":
        assignGrade();
        break;
      case "5":
        teacherViewResult();
        break;
      case "6":
        updateMarks();
        break;
      case "7":
        deleteMarks();
        break;
      case "8":
        updateGrade();
        break;
      case "9":
        deleteGrade();
        break;
      case "10":
        print("Teacher Logout Hogaya");
        return;
      default:
        print("Invalid Choice Sir");
    }
  }
}

void studentKaMenu() {
  while (true) {
    print("\n===== Student Ka Menu =====");
    print("1. View Meri Info");
    print("2. View Mera Result");
    print("3. Logout");
    stdout.write("Apna Option Select Karo: ");
    String? choice = stdin.readLineSync();

    switch (choice) {
      case "1":
        viewMyInfo();
        break;
      case "2":
        viewMyResult();
        break;
      case "3":
        print("Student Logout Hogaya");
        currentStudentRoll = null;
        return;
      default:
        print("Invalid choice. Dubara Try Karo");
    }
  }
}

void addStudent() {
  stdout.write("Roll No Enter Karo: ");
  String? rollNo = stdin.readLineSync();

  if (rollNo == null || rollNo.isEmpty) {
    print("Roll No Khali Mat Choro");
    return;
  }

  for (var studentKaRecord in studentKaRecords) {
    if (studentKaRecord['roll'] == rollNo) {
      print("Ye Roll No Wala Student Already Hai");
      return;
    }
  }

  stdout.write("Name Enter Karo: ");
  String? name = stdin.readLineSync();
  if (name == null || name.isEmpty) {
    print("Name Khali Mat Choro");
    return;
  }

  stdout.write("Age Enter Karo: ");
  String? ageInput = stdin.readLineSync();
  int? age = int.tryParse(ageInput ?? "");
  if (age == null || age <= 0) {
    print("Ghalat Age Enter Kardi");
    return;
  }

  studentKaRecords.add({
    "roll": rollNo,
    "name": name,
    "age": age,
    "grade": "N/A",
    "marks": {"Probablity": 0, "Applied_Physics": 0, "Numeric_Computing": 0}
  });

  print("Student Add Hogaya Successfully");
}

void viewStudents() {
  if (studentKaRecords.isEmpty) {
    print("Koi Student Nahe Mila");
    return;
  }

  print("\n====== Students Ki List ======");
  for (var studentKaRecord in studentKaRecords) {
    print(
        "Roll: ${studentKaRecord['roll']}, Name: ${studentKaRecord['name']}, Age: ${studentKaRecord['age']}, Grade: ${studentKaRecord['grade']}");
  }
}

void searchStudent() {
  stdout.write("Roll No Likh K Search Karo: ");
  String? rollNo = stdin.readLineSync();

  for (var studentKaRecord in studentKaRecords) {
    if (studentKaRecord['roll'] == rollNo) {
      print("Student Mil Gaya");
      print(
          "Roll: ${studentKaRecord['roll']}, Name: ${studentKaRecord['name']}, Age: ${studentKaRecord['age']}, Grade: ${studentKaRecord['grade']}");
      return;
    }
  }
  print("Student Nahe Mila");
}

void updateStudent() {
  stdout.write("Roll No Enter Karo Update Ke Liye: ");
  String? roll = stdin.readLineSync();

  for (var studentKaRecord in studentKaRecords) {
    if (studentKaRecord['roll'] == roll) {
      stdout.write("New Name Enter Karo (blank choro to same rahega): ");
      String? name = stdin.readLineSync();
      if (name != null && name.isNotEmpty) studentKaRecord['name'] = name;

      stdout.write("New Age Enter Karo (blank choro to same rahegi): ");
      String? ageInput = stdin.readLineSync();
      if (ageInput != null && ageInput.isNotEmpty) {
        int? age = int.tryParse(ageInput);
        if (age != null && age > 0) studentKaRecord['age'] = age;
      }

      print("Student Update Hogaya Successfully");
      return;
    }
  }
  print("Student Nahe Mila");
}

void deleteStudent() {
  stdout.write("Roll No Enter Karo Delete Ke Liye: ");
  String? roll = stdin.readLineSync();

  for (var studentKaRecord in studentKaRecords) {
    if (studentKaRecord['roll'] == roll) {
      studentKaRecords.remove(studentKaRecord);
      print("Student Delete Hogaya Successfully");
      return;
    }
  }
  print("Student Nahe Mila");
}

void enterMarks() {
  stdout.write("Roll No Enter Karo Marks Ke Liye: ");
  String? roll = stdin.readLineSync();

  for (var studentKaRecord in studentKaRecords) {
    if (studentKaRecord['roll'] == roll) {
      stdout.write("Probablity Marks Enter Karo: ");
      studentKaRecord['marks']["Probablity"] =
          int.tryParse(stdin.readLineSync() ?? "0") ?? 0;

      stdout.write("Applied_Physics Marks Enter Karo: ");
      studentKaRecord['marks']["Applied_Physics"] =
          int.tryParse(stdin.readLineSync() ?? "0") ?? 0;

      stdout.write("Numeric_Computing Marks Enter Karo: ");
      studentKaRecord['marks']["Numeric_Computing"] =
          int.tryParse(stdin.readLineSync() ?? "0") ?? 0;

      print("Marks Update Hogaye Successfully");
      return;
    }
  }
  print("Student Nahe Mila");
}

void assignGrade() {
  stdout.write("Roll No Enter Karo Grade Ke Liye: ");
  String? roll = stdin.readLineSync();

  for (var studentKaRecord in studentKaRecords) {
    if (studentKaRecord['roll'] == roll) {
      stdout.write("Grade Enter Karo (A-F): ");
      String? grade = stdin.readLineSync();
      if (grade != null &&
          ["A", "B", "C", "D", "E", "F"].contains(grade.toUpperCase())) {
        studentKaRecord['grade'] = grade.toUpperCase();
        print("Grade Assign Hogaya Successfully ");
      } else {
        print("Galat Grade Enter Kiya. Sirf A-F Allowed Hai");
      }
      return;
    }
  }
  print("Student Nahe Mila");
}

void teacherViewResult() {
  if (studentKaRecords.isEmpty) {
    print("Koi Student Ka Record Nahe Mila");
    return;
  }

  stdout.write("Roll No Enter Karo Result Ke Liye: ");
  String? roll = stdin.readLineSync();

  for (var studentKaRecord in studentKaRecords) {
    if (studentKaRecord['roll'] == roll) {
      var marks = studentKaRecord['marks'];
      int total = marks["Probablity"] +
          marks["Applied_Physics"] +
          marks["Numeric_Computing"];
      double percentage = total / 3;

      print("===== Student Result =====");
      print(
          "Roll: ${studentKaRecord['roll']}, Name: ${studentKaRecord['name']}, Grade: ${studentKaRecord['grade']}");
      print(
          "Probablity: ${marks["Probablity"]}, Applied_Physics: ${marks["Applied_Physics"]}, Numeric_Computing: ${marks["Numeric_Computing"]}");
      print("Total: $total, Percentage: ${percentage.toStringAsFixed(2)}%");
      print(percentage >= 40 ? "Status: Pass" : "Status: Fail");
      return;
    }
  }
  print("Student Ka Record Nahe Mila");
}

void updateMarks() {
  stdout.write("Roll No Enter Karo Marks Update Ke Liye: ");
  String? roll = stdin.readLineSync();

  for (var studentKaRecord in studentKaRecords) {
    if (studentKaRecord['roll'] == roll) {
      stdout.write("Naye Probablity Marks: ");
      String? p = stdin.readLineSync();
      if (p != null && p.isNotEmpty)
        studentKaRecord['marks']["Probablity"] = int.tryParse(p) ?? 0;

      stdout.write("Naye Applied_Physics Marks: ");
      String? ap = stdin.readLineSync();
      if (ap != null && ap.isNotEmpty)
        studentKaRecord['marks']["Applied_Physics"] = int.tryParse(ap) ?? 0;

      stdout.write("Naye Numeric_Computing Marks: ");
      String? nc = stdin.readLineSync();
      if (nc != null && nc.isNotEmpty)
        studentKaRecord['marks']["Numeric_Computing"] = int.tryParse(nc) ?? 0;

      print("Marks Update Hogaye Successfully");
      return;
    }
  }
  print("Student Nahe Mila");
}

void deleteMarks() {
  stdout.write("Roll No Enter Karo Marks Delete Ke Liye: ");
  String? roll = stdin.readLineSync();

  for (var studentKaRecord in studentKaRecords) {
    if (studentKaRecord['roll'] == roll) {
      studentKaRecord['marks'] = {
        "Probablity": 0,
        "Applied_Physics": 0,
        "Numeric_Computing": 0
      };
      print("Marks Reset Hogaye (0) Successfully");
      return;
    }
  }
  print("Student Nahe Mila");
}

void updateGrade() {
  stdout.write("Roll No Enter Karo Grade Update Ke Liye: ");
  String? roll = stdin.readLineSync();

  for (var studentKaRecord in studentKaRecords) {
    if (studentKaRecord['roll'] == roll) {
      stdout.write("Naya Grade Enter Karo (A-F): ");
      String? grade = stdin.readLineSync();
      if (grade != null &&
          ["A", "B", "C", "D", "E", "F"].contains(grade.toUpperCase())) {
        studentKaRecord['grade'] = grade.toUpperCase();
        print("Grade Update Hogaya Successfully ");
      } else {
        print("Galat Grade Enter Kiya. Sirf A-F Allowed Hai");
      }
      return;
    }
  }
  print("Student Nahe Mila");
}

void deleteGrade() {
  stdout.write("Roll No Enter Karo Grade Delete Ke Liye: ");
  String? roll = stdin.readLineSync();

  for (var studentKaRecord in studentKaRecords) {
    if (studentKaRecord['roll'] == roll) {
      studentKaRecord['grade'] = "N/A";
      print("Grade Reset Hogaya (N/A) Successfully");
      return;
    }
  }
  print("Student Nahe Mila");
}

void viewMyInfo() {
  if (currentStudentRoll == null) {
    print("Login Ke Time Roll No Enter Karo Pehle");
    return;
  }

  for (var studentKaRecord in studentKaRecords) {
    if (studentKaRecord['roll'] == currentStudentRoll) {
      print("===== Meri Info =====");
      print(
          "Roll: ${studentKaRecord['roll']}, Name: ${studentKaRecord['name']}, Age: ${studentKaRecord['age']}, Grade: ${studentKaRecord['grade']}");
      return;
    }
  }
  print("Apka Record Nahe Mila. Admin Ko Contact Karo");
}

void viewMyResult() {
  if (currentStudentRoll == null) {
    print("Login Ke Time Roll No Enter Karo Pehle");
    return;
  }

  for (var studentKaRecord in studentKaRecords) {
    if (studentKaRecord['roll'] == currentStudentRoll) {
      var marks = studentKaRecord['marks'];
      int total = marks["Probablity"] +
          marks["Applied_Physics"] +
          marks["Numeric_Computing"];
      double percentage = total / 3;

      print("===== Mera Result =====");
      print(
          "Probablity: ${marks["Probablity"]}, Applied_Physics: ${marks["Applied_Physics"]}, Numeric_Computing: ${marks["Numeric_Computing"]}");
      print("Grade: ${studentKaRecord['grade']}");
      print("Total: $total, Percentage: ${percentage.toStringAsFixed(2)}%");
      print(percentage >= 40 ? "Status: Pass" : "Status: Fail");
      return;
    }
  }
  print("Apka Result Nahe Mila. Admin Ko Contact Karo");
}
