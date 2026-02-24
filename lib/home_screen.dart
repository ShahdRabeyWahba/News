import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import 'package:news/fragments/categories_fragment.dart';
import 'package:news/fragments/category_details_fragment.dart';
import 'package:news/fragments/news_details_fragment.dart';
import 'package:news/model/category_model.dart';
import 'package:news/model/news_response.dart';
import 'package:news/utils/app_colors.dart';
import 'package:news/utils/app_styles.dart';
import 'package:news/widgets/home_drawer.dart';
import 'package:news/utils/app_routes.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    selectedFragment = CategoriesFragment(onCategoryClick: onCategoryClick);
  }

  late Widget selectedFragment;
  String? title;

  @override
  Widget build(BuildContext context) {
    bool isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDarkMode ? AppColors.blackColor : Colors.white,
      appBar: AppBar(
        iconTheme: IconThemeData(color: isDarkMode ? Colors.white : Colors.black, size: 30),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        title: Text(
          title == null ? "news_app".tr() : title!.tr(), 
          style: isDarkMode ? AppStyles.medium20White : AppStyles.medium20dark,
        ),
        actions: [
          IconButton(
            onPressed: onSearchClick, 
            iconSize: 30,
            icon: const Icon(Icons.search),
          )
        ],
      ),
      drawer: Drawer(
        child: HomeDrawer(
          onMenuItemClick: () {
            selectedFragment = CategoriesFragment(onCategoryClick: onCategoryClick);
            title = null;
            setState(() {});
            Navigator.pop(context);
          },
        ),
      ),
      body: selectedFragment,
    );
  }

  void onSearchClick() {
    Navigator.pushNamed(context, AppRoutes.searchRoute);
  }

  void onCategoryClick(CategoryModel category) {
    selectedFragment = CategoryDetailsFragment(
      category: category,
      onArticleClick: (article) {
        selectedFragment = NewsDetailsFragment(article: article);
        title = article.title;
        setState(() {});
      },
    );
    title = category.title;
    setState(() {});
  }
}
