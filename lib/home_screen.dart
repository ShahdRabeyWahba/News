import 'package:flutter/material.dart';

import 'package:news/fragments/categories_fragment.dart';
import 'package:news/fragments/category_details_fragment.dart';
import 'package:news/fragments/news_details_fragment.dart';
import 'package:news/model/category_model.dart';
import 'package:news/model/news_response.dart';
import 'package:news/utils/app_colors.dart';
import 'package:news/utils/app_styles.dart';
import 'package:news/widgets/home_drawer.dart';
import 'package:news/l10n/app_localizations.dart';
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
    var locale = AppLocalizations.of(context)!;
    bool isDarkMode = Theme.of(context).brightness == Brightness.dark;
    bool isShowingDetails = selectedFragment is NewsDetailsFragment;

    return Scaffold(
      backgroundColor: isDarkMode ? AppColors.blackColor : Colors.white,
      appBar: AppBar(
        iconTheme: IconThemeData(color: isDarkMode ? Colors.white : Colors.black, size: 30),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        title: Text(
          title == null ? locale.news_app : getLocalizedTitle(locale, title!), 
          style: isDarkMode ? AppStyles.medium20White : AppStyles.medium20dark,
        ),
        actions: [
          if (!isShowingDetails)
            IconButton(
              onPressed: () {
                Navigator.pushNamed(context, AppRoutes.searchRoute);
              },
              icon: Icon(Icons.search, color: isDarkMode ? Colors.white : Colors.black, size: 30),
            )
        ],
      ),
      drawer: HomeDrawer(onHomeClick: onHomeClick),
      body: selectedFragment,
    );
  }

  String getLocalizedTitle(AppLocalizations locale, String key) {
    switch (key) {
      case 'general':
        return locale.general;
      case 'business':
        return locale.business;
      case 'sports':
        return locale.sports;
      case 'technology':
        return locale.technology;
      case 'entertainment':
        return locale.entertainment;
      case 'health':
        return locale.health;
      case 'science':
        return locale.science;
      default:
        // If the key is a source name or something not in the standard categories, 
        // return it as is instead of showing the default "News App" title.
        return key;
    }
  }

  void onCategoryClick(CategoryModel category) {
    selectedFragment = CategoryDetailsFragment(
      key: UniqueKey(),
      category: category,
      onArticleClick: onArticleClick,
    );
    title = category.title;
    setState(() {});
  }

  void onArticleClick(Articles article) {
    selectedFragment = NewsDetailsFragment(article: article);
    title = article.source?.name ?? '';
    setState(() {});
  }

  void onHomeClick() {
    selectedFragment = CategoriesFragment(
      key: UniqueKey(),
      onCategoryClick: onCategoryClick,
    );
    title = null;
    setState(() {});
  }
}
