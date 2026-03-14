import 'package:flutter/material.dart';

import 'package:post_api/core/servier/api_helper.dart';
import 'package:post_api/features/home/presantion/widgets/custom_list_view_posts.dart';
import 'package:post_api/features/models/post_model.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<PostModel> posts = [];
  @override
  void initState() {
    super.initState();
    getDataBosts();
  }

  Future<void> getDataBosts() async {
    posts = await ApiHelper.getPosts();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromARGB(255, 229, 229, 230),
      appBar: AppBar(title: Text("Posts")),
      body: Container(
        padding: EdgeInsets.only(top: 20),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xff1A1F5A), Color(0xff0F1440), Color(0xff05071C)],
          ),
        ),

        child: CustomListViewPosts(posts: posts),
      ),
    );
  }
}
