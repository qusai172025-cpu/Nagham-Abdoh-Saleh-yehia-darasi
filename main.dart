import 'dart:io';

//import 'class3.dart';
List<Person> ListOFPersons=[];

abstract class Person{
  static int _counter=1;

  final int id;
  late String Name;
  late String Department;
  
  Person({required this.id,required this.Name,required this.Department});

  void printDetail();

 static int generateID(){
    return _counter++;
  }

  bool hasID(int PersonID){
    return this.id == PersonID;
  }
}

class Student extends Person{
  late int Level;
  late double _gpa;

  double get gpa => _gpa;

  set setgpa(double studentGPA){
    if(studentGPA >=0 && studentGPA <=100){
      _gpa = studentGPA;
    }else{
      throw Exception("GPA must be between 0 and 100");
    }
  }
    Student({
      required super.id,
      required super.Name,
      required super.Department,
      required this.Level,
      required double studentGPA
    }){
      this.setgpa = studentGPA;
    }
      

    Student.Guest() : this.Level = 1, this._gpa = 0.0, super(id : 0 , Name : 'Unknow', Department : 'Unknow') ;

    @override
    void printDetail(){
      print('Student: ID: ${super.id} | Name: ${super.Name} | Department: ${super.Department} | Level: ${this.Level} | GPA: ${this._gpa}');
    }
}

class Doctors extends Person{
  late int Salary; 

  Doctors({
      required super.id,
      required super.Name,
      required super.Department,
      required this.Salary,
  });

   @override
    void printDetail(){
      print('Doctor: ID: ${super.id} | Name: ${super.Name} | Department: ${super.Department} | Salary: ${this.Salary}');
    }
}

void main(){
  String appName= "Student Managment";
  print(appName);

 bool work=true;
 while(work){
    showmessage();
    stdout.write("____________________\nChoose Number: ");
    String Number= stdin.readLineSync()?? " ";
    switch(Number){
     case "1":
       addstudent();
       break;
     case "2":
       removePerson();
       break;
     case "3":
       showPerson();
       break;
     case "4":
       findPerson();
       break;
      case "5":
       addGuestStudent();
       break;
      case "6":
       addDoctor();
       break;
     case "7":
       work=false;
       break;
      default:
       print("invalid Number");
 }
 }

}

void showmessage(){
  print("Choose 1 to Add Student");
  print("Choose 2 to Remove Student");
  print("Choose 3 to Show Student");
  print("Choose 4 to Find Student");
  print("Choose 5 to Add Guest Student");
  print("Choose 6 to Add Doctors");
  print("Choose 7 to Stop The System");
  
}
void addstudent(){
  stdout.write("Enter Name: ");
  String? fullName= stdin.readLineSync()?? " ";

  stdout.write("Enter Level: ");
  int studentLevel= int.tryParse(stdin.readLineSync()?? " ")?? 1; 

  stdout.write("Enter Department: ");
  String? studentDepartment= stdin.readLineSync()?? " ";

  stdout.write("Enter GPA: ");
  double? studentGPA=double.tryParse(stdin.readLineSync()?? " ")?? 0.0;

  try{
  ListOFPersons.add(
    Student(
    id: Person.generateID(), 
    Name: fullName, 
    Department:studentDepartment, 
    Level:studentLevel, 
    studentGPA:studentGPA
    ));
  print('.....Students Add Successful.....');
  print("________________________");
  }catch(e){
    print(e);
    print("________________________");
  }
}
void addDoctor(){
  stdout.write("Enter Name: ");
  String? fullName= stdin.readLineSync()?? " ";

  stdout.write("Enter Department: ");
  String? doctorDepartment= stdin.readLineSync()?? " ";

  stdout.write("Enter Salary: ");
  int doctorSalary= int.tryParse(stdin.readLineSync()?? " ")?? 1; 

  ListOFPersons.add(
    Doctors(
    id: Person.generateID(), 
    Name: fullName, 
    Department:doctorDepartment, 
    Salary:doctorSalary
    ));
  
  print('.....Doctor Add Successful.....');
  print("________________________");

}
void addGuestStudent(){
  ListOFPersons.add(Student.Guest());
  print('.....Guest Student Add Sucessful.....');
  print("________________________");
}

void removePerson(){
  stdout.write("Enter ID: ");
  int? id= int.tryParse(stdin.readLineSync()?? " ");
  if(id==null){
    print("invalid");
    return;
  }
  ListOFPersons.removeWhere((person)=>person.hasID(id));
  print(".....Remove Done.....");
  print("________________________");
}
void showPerson(){
  if(ListOFPersons.isEmpty){
    print("The List is Empty");
    print("________________________");
    return;
  }
  for(Person student in ListOFPersons){
    student.printDetail();
    }
  print("________________________");
}

void findPerson(){
  if(ListOFPersons.isEmpty){
    print('...The List is Empty...');
    return;
  }

  stdout.write("Enter ID: ");
  int? id= int.tryParse(stdin.readLineSync()?? " ");
  if(id==null){
    print("invalid");
    return;
  }

   for(Person student in ListOFPersons){
    if((student.hasID(id))){
      student.printDetail();
      print("________________________");
    return;
    }
  }
  print(".....student is not found.....");
  print("________________________");
}
