import 'package:flutter/material.dart';
import 'package:calculator/style.dart';

class Homepage extends StatefulWidget {
   Homepage({super.key});



  @override
  State<Homepage> createState() => _HomepageState();


}

class _HomepageState extends State<Homepage> {

  String resultText = "";

  double Sum = 0;
  double Sub = 0;
  double Mul = 0;
  double Div = 0;
  Map<String,double>FromInput={"Num1":0,"Num2":0,"Num3":0,"Num4":0};
  @override

  Widget build(BuildContext context) {

    MyNumber(InputKey, InputValue){
      setState(() {

        FromInput.update(InputKey, (value)=>double.parse(InputValue));

      });
    }

    AddAllNumber(){
      setState(() {
        Sum=FromInput['Num1']!+FromInput['Num2']!+FromInput['Num3']!+FromInput['Num4']!;
        resultText = "Sum = $Sum";
      });
    }
    SubAllNumber(){
      setState(() {
        Sub=FromInput['Num1']!-FromInput['Num2']!-FromInput['Num3']!-FromInput['Num4']!;
        resultText = "Subtraction = $Sub";
      });
    }

    MulAllNumber(){
      setState(() {
        Mul=FromInput['Num1']!*FromInput['Num2']!*FromInput['Num3']!*FromInput['Num4']!;
        resultText = "Multiplication = $Mul";
      });
    }

    DivAllNumber(){
      setState(() {
        Div=FromInput['Num1']!/FromInput['Num2']!/FromInput['Num3']!/FromInput['Num4']!;
        resultText = "Division = $Div";
      });
    }


    return Scaffold(
      appBar: AppBar(
        title: Text("Calculator"),
        backgroundColor: Colors.blue,
      ),
        body: Padding(padding: EdgeInsets.all(40),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Text(resultText,style:  HeadTextStyle(),),
            SizedBox(height: 20,),
            TextFormField(onChanged: (value){
              MyNumber("Num1", value);
            },decoration: AppInputDecoration(Text("First Number")),),
            SizedBox(height: 20,),
            TextFormField(onChanged: (value){
              MyNumber("Num2", value);
            },decoration: AppInputDecoration(Text("Second Number")),),
            SizedBox(height: 20,),
            TextFormField(onChanged: (value){
              MyNumber("Num3", value);
            },decoration: AppInputDecoration(Text("Third Number")),),
            SizedBox(height: 20,),
            TextFormField(onChanged: (value){
              MyNumber("Num4", value);
            },decoration: AppInputDecoration(Text("Forth Number")),),
            SizedBox(height: 20,),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Container(
                  child: ElevatedButton(
                      style: AppButtonStyle (),
                      onPressed: (){
                        AddAllNumber();
                      },
                      child: Text("+")),),
                Container(
                  child: ElevatedButton(
                      style: AppButtonStyle (),
                      onPressed: (){
                        SubAllNumber();
                      },
                      child: Text("-")),),
                Container(
                  child: ElevatedButton(
                      style: AppButtonStyle (),
                      onPressed: (){
                        MulAllNumber();
                      },
                      child: Text("*")),),
                Container(
                  child: ElevatedButton(
                      style: AppButtonStyle (),
                      onPressed: (){
                        DivAllNumber();
                      },
                      child: Text("/")),),
              ],
            )
          ],
        ),),
    );
  }
}
