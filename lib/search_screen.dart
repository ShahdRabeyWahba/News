import 'dart:async';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:news/api/api_manager.dart';
import 'package:news/model/news_response.dart';
import 'package:news/utils/app_colors.dart';
import 'package:news/widgets/news_item.dart';
import 'package:url_launcher/url_launcher.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  String query = '';
  final TextEditingController controller = TextEditingController();
  Timer? _debounce;
  Future<NewsResponse>? _searchFuture;

  @override
  void dispose() {
    _debounce?.cancel();
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    bool isDarkMode = Theme.of(context).brightness == Brightness.dark;
    
    return Scaffold(
      backgroundColor: isDarkMode ? AppColors.blackColor : Colors.white,
      appBar: AppBar(
        toolbarHeight: 80,
        backgroundColor: isDarkMode ? AppColors.blackColor : Colors.white,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: isDarkMode ? Colors.white : Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: Container(
          decoration: BoxDecoration(
            color: isDarkMode ? AppColors.blackColor : Colors.grey[200],
            borderRadius: BorderRadius.circular(30),
            border: Border.all(
              color: isDarkMode ? Colors.white70 : Colors.black26, 
              width: 1.5
            ),
          ),
          child: TextField(
            controller: controller,
            onChanged: (value) {
              if (_debounce?.isActive ?? false) _debounce?.cancel();
              _debounce = Timer(const Duration(milliseconds: 500), () {
                if (mounted) {
                  setState(() {
                    query = value;
                    if (query.isNotEmpty) {
                      _searchFuture = ApiManager.getSearchNews(query);
                    }
                  });
                }
              });
            },
            style: TextStyle(color: isDarkMode ? Colors.white : Colors.black),
            decoration: InputDecoration(
              hintText: "search".tr(),
              hintStyle: const TextStyle(color: Colors.grey),
              prefixIcon: Icon(Icons.search, color: isDarkMode ? Colors.white70 : Colors.black54),
              suffixIcon: IconButton(
                onPressed: () {
                  controller.clear();
                  setState(() {
                    query = '';
                  });
                },
                icon: Icon(Icons.close, color: isDarkMode ? Colors.white70 : Colors.black54),
              ),
              border: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
            ),
          ),
        ),
      ),
      body: query.isEmpty 
          ? Center(
              child: Text(
                "search_hint".tr(),
                style: TextStyle(color: isDarkMode ? Colors.white60 : Colors.black45),
              ),
            )
          : FutureBuilder<NewsResponse>(
              future: _searchFuture,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                } else if (snapshot.hasError) {
                  return Center(child: Text("${"error".tr()}: ${snapshot.error}"));
                }
                
                var newsList = snapshot.data?.articles ?? [];
                if (newsList.isEmpty) {
                  return Center(child: Text("no_results".tr()));
                }

                return ListView.builder(
                  itemCount: newsList.length,
                  itemBuilder: (context, index) {
                    return NewsItem(
                      article: newsList[index],
                      onClick: (article) {
                        _showNewsDetails(context, article);
                      },
                    );
                  },
                );
              },
            ),
    );
  }

  void _showNewsDetails(BuildContext context, Articles article) {
    bool isDarkMode = Theme.of(context).brightness == Brightness.dark;
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        margin: const EdgeInsets.all(16),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isDarkMode ? Colors.grey[900] : Colors.white,
          borderRadius: BorderRadius.circular(24),
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.network(
                  article.urlToImage ?? 'https://picsum.photos/400/200',
                  height: 200,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Container(
                    height: 200,
                    color: Colors.grey[200],
                    child: const Icon(Icons.error, color: Colors.red, size: 50),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                article.source?.name ?? '',
                style: TextStyle(
                  fontSize: 12,
                  color: isDarkMode ? Colors.white60 : Colors.black54,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                article.title ?? '',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: isDarkMode ? Colors.white : Colors.black,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                article.description ?? article.content ?? 'No content available.',
                style: TextStyle(
                  fontSize: 14,
                  color: isDarkMode ? Colors.white70 : Colors.black87,
                ),
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context); // Close bottom sheet
                  _launchURL(article.url);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: isDarkMode ? Colors.white : Colors.black,
                  foregroundColor: isDarkMode ? Colors.black : Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Text(
                  "view_full_article".tr(),
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _launchURL(String? url) async {
    if (url == null || url.isEmpty) return;
    try {
      final Uri uri = Uri.parse(url);
      if (!await launchUrl(uri, mode: LaunchMode.inAppWebView)) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
      }
    } catch (e) {
      debugPrint('Error launching URL: $e');
    }
  }
}
