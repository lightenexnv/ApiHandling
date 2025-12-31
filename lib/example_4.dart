import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class Example4 extends StatefulWidget {
  const Example4({super.key});

  @override
  State<Example4> createState() => _Example4State();
}

class _Example4State extends State<Example4> {

  var data;

  Future<void> getUserApi ()async{
    final response = await http.get(Uri.parse("https://jsonplaceholder.typicode.com/users"));

    if(response.statusCode == 200){
      data = jsonDecode(response.body.toString());
    }else {
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(
              child:
              FutureBuilder(future: getUserApi (),
              builder: (context, snapshot){
                if(snapshot.connectionState == ConnectionState.waiting){
                  return Center(child: CircularProgressIndicator());
                }else{
                  return Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: ListView.builder(
                        itemCount: data.length,
                        itemBuilder: (context , index){
                          return Card(
                              child: Column(
                                children: [
                                  reUsableRow(title: "Name ", value: data[index]['name'].toString()),
                                  reUsableRow(title: "Address ", value: data[index]['address']['street'].toString()),
                                  reUsableRow(title: "Geo ", value: data[index]['address']['geo']['lat'].toString()),
                                  reUsableRow(title: "Geo ", value: data[index]['address']['geo']['lng'].toString())
                                ],
                              ));
                          
                    }),
                  );
                }
          }
          )
          )
        ]
      ),
    );
  }
}

class reUsableRow extends StatelessWidget {
  String title, value;
  reUsableRow({required this.title, required this.value, super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Row(
        children: [
          Text(title),
          Text(value)
        ],
      ),
    );
  }
}
