import 'package:flutter/material.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
 TextEditingController field1 = TextEditingController();
    TextEditingController field2 = TextEditingController();

  @override
  Widget build(BuildContext context) {

    return  Scaffold(
        appBar: AppBar(title: Text("Field Example"),),
        body: Container(
          padding: EdgeInsets.all(20),
          child:  Column(
            children: [
              TextField(
      
                controller: field1,
      
                decoration: const InputDecoration(
                  labelText: "First field",
                  border: OutlineInputBorder(),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.grey),
                    borderRadius: BorderRadius.all(Radius.circular(20))
      
                  )
                ),
              ),
                          const SizedBox(height: 20,),
      
               TextField(
      
                controller: field2,
      
                decoration: const InputDecoration(
                  labelText: "copy field",
                  border: OutlineInputBorder(),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.grey),
                    borderRadius: BorderRadius.all(Radius.circular(20))
      
                  )
                ),
              ),
              const SizedBox(height: 20,),
      
              ElevatedButton(onPressed: (){
                field2.text = field1.text;
                setState(() {
                  
                });
              }, child: Text("Copy Text")),
              
            ],
          ),
        ),
    );
  }
}