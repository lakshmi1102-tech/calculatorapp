

import 'package:flutter/material.dart';
import 'package:math_expressions/math_expressions.dart';

class CounterPage extends StatefulWidget {
  const CounterPage ({super.key});

  @override
  State<CounterPage> createState() => _CounterPageState();
}
class _CounterPageState extends State<CounterPage> {
     int count =0;
     void increment(){
        setState(() {
          count = count+1;
        });
     }
     void decrement(){
        setState(() {
          count = count-1;
        });
     }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("counterapp"),
        centerTitle: true,
      ),
      body: Center(
        child: Row(
          mainAxisAlignment: .center,
          crossAxisAlignment: .center,
          children: [
            ElevatedButton(
              onPressed: decrement, 
              child:Text("-",style: TextStyle(fontSize: 30,fontWeight: .bold)
              ),
            ),
              SizedBox(width: 10,),

              Text(count.toString(),
              style: TextStyle(fontSize: 20),
              ),

              SizedBox(width: 10,),

              ElevatedButton(
              onPressed: increment, 
              child:Text("+",style: TextStyle(fontSize: 30,fontWeight: .bold,),),
              ),

          ],
        ),
      ),
    );
  }
}

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
    String display ="";

    void buttonPressed(String value){
      setState(() {
        display +=value;
      });
    }

   void ClearDisplay(){
    setState(() {
      display="";
    });

   }
   void backspace(){
    setState(() {
      if (display.isNotEmpty){
        display = display.substring(0,display.length-1);
      }
    });
   }

   void calculate() {
    try {
      Parser p = Parser();

      Expression expression = p.parse(display);

      ContextModel contextModel = ContextModel();

      double result = expression.evaluate(
        EvaluationType.REAL,
        contextModel,
      );

      setState(() {
        display = result.toString();
      });
    } catch (e) {
      setState(() {
        display = "Error";
      });
    }
  }


  Widget calculatorButton(String text) {
    bool isOperator =["+","-","*","/"].contains(text);
    return Padding(
      padding: const EdgeInsets.all(4),
      child: ElevatedButton(
        onPressed: () {
          buttonPressed(text);
        },
        style: ElevatedButton.styleFrom(
          backgroundColor:isOperator ? Colors.orange:Colors.white,
          foregroundColor: Colors.black,
          elevation: 8,
          fixedSize: Size(100, 80),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
    

        ),
        child: Text(
          text,
          style: const TextStyle(fontSize: 24),
        ),
      ),
    );
  }




  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: Text("CalculatorApp",style: TextStyle(color: Colors.white),),
        centerTitle: true,
      ),
      body: Column(
        children: [
          /// for output//
           Container(
            height: 80,   
            padding: const EdgeInsets.all(18),
            alignment: Alignment.centerRight,
            child: Text(
              display,
              style: TextStyle(
                color: Colors.white,
                fontSize: 40,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

           ////Buttons///
            Expanded(
            child: GridView.count(
              crossAxisCount: 4,
              physics: const NeverScrollableScrollPhysics(),
              children: [
                calculatorButton("7"),
                calculatorButton("8"),
                calculatorButton("9"),
                calculatorButton("/"),

                calculatorButton("4"),
                calculatorButton("5"),
                calculatorButton("6"),
                calculatorButton("*"),

                calculatorButton("1"),
                calculatorButton("2"),
                calculatorButton("3"),
                calculatorButton("-"),

                calculatorButton("0"),
                calculatorButton("."),
                ElevatedButton(
                  onPressed:ClearDisplay,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20)
                    )
                  ),
                  child: const Text("AC"),
                ),
                calculatorButton("+"),

                ElevatedButton(
                  onPressed: calculate,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30)
                    )
                  ),
                  child: const Text(
                    "=",
                    style: TextStyle(fontSize: 34),
                  ),
                ),
                ElevatedButton(
                  onPressed:backspace,
                  style: ElevatedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    )
                  ),
                   child:Text("x",style: TextStyle(fontSize: 34),))
              ],
            ),
          ),

          
        ],
      ),
    );
  }
}




