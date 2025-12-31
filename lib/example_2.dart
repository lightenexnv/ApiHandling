import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart';
import 'package:http/http.dart' as http;

class Example2 extends StatefulWidget {
  const Example2({super.key});

  @override
  State<Example2> createState() => _Example2State();
}

class _Example2State extends State<Example2> {
  List<Photos> photosList = [];

  Future<List<Photos>> getPhotos() async {
    final response = await http.get(
        Uri.parse("https://jsonplaceholder.typicode.com/photos"));
    final data = jsonDecode(response.body.toString());
    if (response.statusCode == 200) {
      for (Map i in data) {
        Photos photos = Photos(title: i["title"], url: i["url"], id: i["id"]);
        photosList.add(photos);
      }
      return photosList;
    }else{
  return photosList;
  }
}
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: FutureBuilder(future:
            getPhotos(),
                builder: (context,AsyncSnapshot<List<Photos>> snapshot){
              return ListView.builder(
                  itemCount: snapshot.data!.length,
                  itemBuilder: (context,index) {
                    return Card(
                      child: Column(
                        children: [
                          ListTile(
                            title: Text(snapshot.data![index].title.toString()),
                            subtitle: Text("ID: ${snapshot.data![index].id}"),
                            leading: snapshot.data![index].url.isNotEmpty
                                ? CircleAvatar(
                              backgroundImage:
                              NetworkImage(snapshot.data![index].url),
                            )
                                : CircleAvatar(
                              child: Icon(Icons.image_not_supported),
                            ),
                          )
                        ],
                      ),
                    );

              });

            }),
          )

        ],
      ),
    );
  }
}

class Photos{
  String title , url;
  int id;
  Photos({required this.title, required this.url, required this.id});
}