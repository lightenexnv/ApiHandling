import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:restapi/models/UserModel.dart';

class Example3 extends StatefulWidget {
  const Example3({super.key});

  @override
  State<Example3> createState() => _Example3State();
}

class _Example3State extends State<Example3> {

List<UserModel> userList = [];
Future<List<UserModel>> getUserApi ()async{
  userList.clear();
  final response = await http.get(Uri.parse("https://jsonplaceholder.typicode.com/users"));
  var data = jsonDecode(response.body.toString());

  if(response.statusCode == 200){
    for(Map i in data){
      print(i['name']);
      userList.add(UserModel.fromJson(i as Map<String, dynamic>));
    }
    return userList;
  }else{
    return userList;
  }
}
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(child:
          FutureBuilder(future: getUserApi(), builder: (context, AsyncSnapshot<List<UserModel>> snapshot){
            if(!snapshot.hasData){
              return Center(child: CircularProgressIndicator());
            }
            else{
              return ListView.builder(
                  itemCount: snapshot.data!.length,
                  itemBuilder: (context, index){
                    return Card(
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          children: [
                            ReUseableRow(title: 'name', value: snapshot.data![index].name.toString()),
                            ReUseableRow(title: 'username', value: snapshot.data![index].username.toString()),
                            ReUseableRow(title: 'email', value: snapshot.data![index].email.toString()),
                            ReUseableRow(title: 'address', value: snapshot.data![index].address!.city.toString() + " " +  snapshot.data![index].address!.geo!.lat.toString() + " " +  snapshot.data![index].address!.geo!.lng.toString())
                          ],
                        ),
                      ),
                    );
                  });
            }

          }))

        ],
      ),
    );
  }
}

class ReUseableRow extends StatelessWidget {
  String title, value;
  ReUseableRow({required this.title, required this.value , super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title),
          Text(value),
        ],
      ),
    );
  }
}
