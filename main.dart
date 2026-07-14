import 'dart:io';
List<Map<String,dynamic>> students=[];
int counter=1;
void main(){
  String appName= "Student Managment";
  print(appName);

 bool work=true;
 while(work){
    showmessage();
    String Number= stdin.readLineSync()?? " ";
    switch(Number){
     case "1":
       addstudent();
       break;
     case "2":
       removestudent();
       break;
     case "3":
       showstudent();
       break;
     case "4":
       findstudent();
       break;
     case "5":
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
  print("Choose 5 to Stop The System");
  stdout.write("____________________Choose Number: ");
}
void addstudent(){
  stdout.write("Enter Name: ");
  String? Name= stdin.readLineSync()?? " ";

  stdout.write("Enter Level: ");
  int Level= int.tryParse(stdin.readLineSync()?? " ")?? 1; 

  stdout.write("Enter Department: ");
  String? Department= stdin.readLineSync()?? " ";

  stdout.write("Enter GPA: ");
  double? GPA=double.tryParse(stdin.readLineSync()?? " ")?? 0.0;

  students.add(
    {'id':counter++, 'Name':Name,'Level':Level,'Department':Department,'GPA':GPA}
  );
  print('.....Add Successful.....');
  print("________________________");
}
void removestudent(){
  stdout.write("Enter ID: ");
  int? id= int.tryParse(stdin.readLineSync()?? " ");
  if(id==null){
    print("invalid");
    return;
  }
  students.removeWhere((student)=>student['id']==id);
  print(".....Remove Done.....");
  print("________________________");
}
void showstudent(){
  if(students.isEmpty){
    print("The List is Empty");
    return;
  }
  for(var student in students){
    print("ID:${student['id']} | Name: ${student['Name']} |Level:${student['Level']}| Department: ${student['Department']} | GPA:${student['GPA']}");
  }
  print("________________________");
}
void findstudent(){
   stdout.write("Enter ID: ");
  int? id= int.tryParse(stdin.readLineSync()?? " ");
  if(id==null){
    print("invalid");
    return;
  }
   for(var student in students){
    if((student['id']==id)){
    print("ID:${student['id']} | Name: ${student['Name']} |Level:${student['Level']}| Department: ${student['Department']} | GPA:${student['GPA']}");
      print("________________________");
    return;
    }
  }
  print(".....student is not found.....");
  print("________________________");
}