import 'dart:io';

List <Map<String,dynamic>> student=[
    {'name':"wesam", 'age':9, 'grade':90.4},
    {'name':"mohammed", 'age':12, 'grade':88.5},
    {'name':"abed", 'age':13, 'grade':70},
    {'name':"mansor", 'age':20, 'grade':77},
    {'name':"ali", 'age':18, 'grade':60},
    {'name':"salem", 'age':24, 'grade':54},
    {'name':"labib", 'age':21, 'grade':50},
    {'name':"sand", 'age':22, 'grade':35}
];

void main(){
    updategrade();
    addstudent();

    stdout.write("Enter number1 : ");
    int? num1= int.tryParse(stdin.readLineSync()?? " ");

    stdout.write("Enter number2 : ");
    int? num2= int.tryParse(stdin.readLineSync()?? " ");

    divesnumbers(a1:num1 ,a2:num2 );
    
}

void updategrade(){
   
    stdout.write("Enter namestudent: ");
    String? namestudent= stdin.readLineSync()?? " ";

    stdout.write("Enter gradestudent: ");
   double gradestudent=double.tryParse(stdin.readLineSync()?? " ")?? 0.0;

      gradestudent=gradestudent + 5;
       if((gradestudent>=50)){
            print("name : ${namestudent}    |   grade : ${gradestudent} ...... ${"pass"} ");
        }else{
           print("name : ${namestudent}     |   grade : ${gradestudent} ...... ${"fail"} ");
        }
        print("________________________");
        }
        


void addstudent(){
    stdout.write("Enter Name: ");
    String? Name= stdin.readLineSync()?? " ";

    stdout.write("Enter age: ");
    int? age= int.tryParse(stdin.readLineSync()?? " ");

    stdout.write("Enter grade: ");
    double? grade=double.tryParse(stdin.readLineSync()?? " ")?? 0.0;

      student.add(
    {'name' : Name, 'age' : age,'grade' : grade}
    );
    print("___________________________");

    for(var student in student){
       if((student['grade']>60)){
            print("name : ${student['name']} | age : ${student['age']} | grade :${student['grade']}");
      
       }       
        }
    print("___________________________");
}

 void divesnumbers({required int? a1,required int? a2}){
    try{
        int b1 = a1 ?? 0;
        int b2 = a2 ?? 1;

        if(b2==0) {
            throw Exception("I can't be  divid by zero");
        }
        print("Result: ${b1 / b2}");
    }catch (e){
        print(" $e ");
    }finally{
        print(".....Finish");
    }
 }