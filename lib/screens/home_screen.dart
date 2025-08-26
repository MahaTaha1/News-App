import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:news_app/models/article.dart';
import 'package:news_app/models/category.dart';
import 'package:news_app/services/news_services.dart';
import 'package:news_app/widgets/category_card.dart';
import 'package:news_app/widgets/news_tile.dart';
import 'dart:developer';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Category> categories = [
    Category(image: 'assets/general.jpg', name: 'General'),
    Category(image: 'assets/sports.jpg', name: 'Sports'),
    Category(image: 'assets/health.png', name: 'Health'),
    Category(image: 'assets/Business.png', name: 'Business'),
    Category(image: 'assets/entertaiment.png', name: 'Entertainment'),
    Category(image: 'assets/science.png', name: 'Science'),
    Category(image: 'assets/technology.jpeg', name: 'Technology'),
  ];

  List<ArticleModel> articles = [];

  bool isLoading = true;

  String currentCategory = 'general';

  @override
  void initState() {
    super.initState();
    getNews();
  }

  void getNews() async {
    isLoading = true;
    setState(() {});
    try {
      articles = await NewsService(Dio()).getGeneralNews(currentCategory);
    } catch (e) {
      log(e.toString());
    } finally {
      isLoading = false;
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Row(
          children: [
            Text(
              'News',
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              'App',
              style: TextStyle(color: Colors.blue, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            SizedBox(
              height: 80,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: categories.length,
                itemBuilder: (context, index) {
                  return GestureDetector(
                    onTap: () {
                      currentCategory = categories[index].name.toLowerCase();
                      getNews();
                    },

                    child: CategoryCard(category: categories[index]),
                  );
                },
              ),
            ),
            SizedBox(height: 10),
            Expanded(
              child: isLoading
                  ? Center(child: CircularProgressIndicator())
                  : ListView.builder(
                      itemCount: articles.length,
                      itemBuilder: (context, index) {
                        return NewsTileWidget(articleModel: articles[index]);
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
