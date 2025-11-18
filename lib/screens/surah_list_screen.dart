import 'package:flutter/material.dart';
import '../model/surah_model.dart';
import '../services/api_service.dart';
import 'surah_detail_screen.dart';

class SurahListScreen extends StatefulWidget {
  @override
  State<SurahListScreen> createState() => _SurahListScreenState();
}

class _SurahListScreenState extends State<SurahListScreen> {
  final ApiService apiService = ApiService();
  List<Surah> allSurahs = [];
  List<Surah> filteredSurahs = [];
  TextEditingController searchController = TextEditingController();

  void searchSurah(String query) {
    final q = query.toLowerCase();

    setState(() {
      filteredSurahs = allSurahs.where((surah) {
        return surah.englishName.toLowerCase().contains(q) ||
            surah.name.toLowerCase().contains(q) ||
            surah.number.toString().contains(q);
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Quran Surah List")),

      body: FutureBuilder<List<Surah>>(
        future: apiService.getSurahList(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting)
            return Center(child: CircularProgressIndicator());

          if (snapshot.hasError)
            return Center(child: Text("Error: ${snapshot.error}"));

          if (!snapshot.hasData || snapshot.data!.isEmpty)
            return Center(child: Text("No Surah Found"));

          // Load data
          if (allSurahs.isEmpty) {
            allSurahs = snapshot.data!;
            filteredSurahs = allSurahs;
          }

          return Column(
            children: [
              // Search Bar
              Padding(
                padding: const EdgeInsets.all(12),
                child: TextField(
                  controller: searchController,
                  onChanged: searchSurah,
                  decoration: InputDecoration(
                    hintText: "Search Surah...",
                    prefixIcon: Icon(Icons.search),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),

              // Surah List
              Expanded(
                child: ListView.builder(
                  itemCount: filteredSurahs.length,
                  itemBuilder: (context, index) {
                    final surah = filteredSurahs[index];
                    return ListTile(
                      title: Text("${surah.number}. ${surah.englishName}"),
                      subtitle: Text(surah.name),
                      trailing: Text("${surah.numberOfAyahs} Ayahs"),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => SurahDetailScreen(surah: surah),
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
