import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> 
{

   final TextEditingController firstController = TextEditingController();
    final TextEditingController secondController = TextEditingController();
   double result = 0;

  @override
  
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.blue,
        title: Text("Calculator App",style: TextStyle(
          fontSize: 30,
          fontWeight: FontWeight.bold
        ),),
      ),
      
      body: Container(
         //color: Colors.deepPurple,
         padding: EdgeInsets.all( 20),
         child: Column(
          children: [
            SizedBox(height: 80,),
            TextField(
              controller: firstController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
              
                hintText: "First Number",
                prefixIcon: Icon(Icons.numbers_sharp),
                border: OutlineInputBorder(),
                
                
              ),
            ),
            SizedBox(height: 10,),
            TextField(
              controller: secondController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                hintText: "Second Number",
                prefixIcon: Icon(Icons.numbers),
                border: OutlineInputBorder(

                  //borderRadius: BorderRadius.all(Radius.circular( 20))
                ),
                
              ),
            ),
            SizedBox(height: 50,),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [

                ElevatedButton(
              style: ElevatedButton.styleFrom(

                backgroundColor: Colors.blue
              ),
              onPressed:  (){

              // for code
              double a = double.parse(firstController.text);
              double b = double.parse(secondController.text);

              setState(() {
                
                result = a + b;
              });
            }, child: Text("Add",style: TextStyle(
               color: Colors.black,
               fontSize: 15.0
            ),
            )
            ),
             ElevatedButton(
              style: ElevatedButton.styleFrom(

                backgroundColor: Colors.blue
              ),
              onPressed:  (){

              // for code
               // for code
              double a = double.parse(firstController.text);
              double b = double.parse(secondController.text);

              setState(() {
                
                result = a /b;
              });
            }, child: Text("Devide",style: TextStyle(
               color: Colors.black,
               fontSize: 15.0
            ),
            )
            ),
             ElevatedButton(
              style: ElevatedButton.styleFrom(

                backgroundColor: Colors.blue
              ),
              onPressed:  (){

              // for code
               // for code
              double a = double.parse(firstController.text);
              double b = double.parse(secondController.text);

              setState(() {
                
                result = a - b;
              });
            }, child: Text("Subtract",style: TextStyle(
               color: Colors.black,
               fontSize: 15.0
            ),
            )
            ),
             ElevatedButton(
              style: ElevatedButton.styleFrom(

                backgroundColor: Colors.blue
              ),
              onPressed:  (){

              // for code
               // for code
              double a = double.parse(firstController.text);
              double b = double.parse(secondController.text);

              setState(() {
                
                result = a * b;
              });
            }, child: Text("Multiply",style: TextStyle(
               color: Colors.black,
               fontSize: 15.0
            ),
            )
            )
              ],
            ),
            SizedBox(height: 30.0,),
            SizedBox(height: 200.0,
            width: 500.0,
            
             child: Card(
                color: Colors.cyanAccent,
                child: Center(
                  child: Text("Result: $result",style: TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                              ),
                              ),
                ),
                
             ),
            
            
            ),
            

          ],
         ),

      ),
    );
  }
}

