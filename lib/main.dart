import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';

void main(){
  runApp(const myApp());
}

class myApp extends StatelessWidget{
  const myApp({super.key});
  @override
  Widget build(BuildContext context){
    return MaterialApp(
      home: HomePase(),
    );
  }
}

class HomePase extends StatefulWidget {
  const HomePase({super.key});

  @override
  State<HomePase> createState() => _HomePaseState();
}

class _HomePaseState extends State<HomePase> {

  List myposts =[];
  bool isLoading = false;

  void _getAllPost() async{
    setState(() {
      isLoading = true;
    });
    final url = Uri.parse("https://jsonplaceholder.typicode.com/posts");
    final response = await http.get(url);
    setState(() {
      myposts = jsonDecode(response.body);
      isLoading = false;
    });
  }

  @override
  void initState() {
    super.initState();
    _getAllPost();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("post app shablon"),
        backgroundColor: Colors.green,
      ),
      body: isLoading ?  Center(
        child: CircularProgressIndicator.adaptive(),
      ) : ListView.builder(
          itemCount: myposts.length,
          itemBuilder: (context, index){
            final post = myposts[index];
            final String title = post['title'];
            final String body = post['body'];
            final int userid = post['userId'];
            final int postid = post['id'];
        return ExpansionTile(
          title: Text(title,maxLines: 1,style: TextStyle(fontSize: 20,overflow: TextOverflow.ellipsis
          ),),
          subtitle: Text("User id:$userid | Post id $postid",
            style: TextStyle(color: Colors.grey),
          ),
          expandedAlignment: Alignment.centerLeft,
          childrenPadding: EdgeInsets.all(16),
          children: [
            Text(body,
              style: TextStyle(fontSize: 16),),
            ElevatedButton(
              onPressed: (){
                Navigator.push(
                  context, MaterialPageRoute(
                  builder: (context){
                    return comments(
                        postId: postid,
                    );
                  },
                ),
                );
              },
              child: Text(" Batafsil "),
            ),
          ],
        );
      }),
    );
  }
}

class comments extends StatefulWidget {
  final int postId;
  const comments({super.key, required this.postId});

  @override
  State<comments> createState() => _commentsState();
}

class _commentsState extends State<comments> {

  List mypostscomm =[];
  bool isLoading = false;

  void _getAllPost() async{
    setState(() {
      isLoading = true;
    });
    final url = Uri.parse("https://jsonplaceholder.typicode.com/posts/${widget.postId}/comments");
    final response = await http.get(url);
    setState(() {
      isLoading = false;
      mypostscomm = jsonDecode(response.body);
      //print(mypostscomm);
    });
  }

  @override
  void initState() {
    super.initState();
    _getAllPost();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title:  Text("Commend"),backgroundColor: Colors.green,),
      body: isLoading ?  Center(
        child: CircularProgressIndicator.adaptive(),
      ) : ListView.builder(
          itemCount: mypostscomm.length,
          itemBuilder: (context, index){
            final post = mypostscomm[index];
            final String name = post['name'];
            final String body = post['body'];
            final String email = post['email'];

            return ExpansionTile(
              title: Text(
                name,
                maxLines: 1,
                style: TextStyle(
                  fontSize: 20,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              subtitle: Text(
                email,
                style: TextStyle(color: Colors.grey),
              ),
              expandedAlignment: Alignment.centerLeft,
              childrenPadding: EdgeInsets.all(16),
              children: [
                Text(
                  body,
                  style: TextStyle(fontSize: 16),
                ),
              ],
            );
          }
      ),
    );
  }
}
