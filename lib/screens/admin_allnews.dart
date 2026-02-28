import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:newsblog_admin/bloc/news_bloc.dart';
import 'package:newsblog_admin/utils/bottom_modal.dart';
import 'package:newsblog_admin/utils/delete_showdialog.dart';

class AdminAllNewsPage extends StatefulWidget {
  const AdminAllNewsPage({super.key});
  @override
  State<AdminAllNewsPage> createState() => _AdminAllNewsPageState();
}

class _AdminAllNewsPageState extends State<AdminAllNewsPage> {
  @override
  void initState() {
    super.initState();
    context.read<NewsBloc>().add(FetchAllNewsEvent());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Manage News")),
      body: BlocBuilder<NewsBloc, NewsState>(
        builder: (context, state) {
          if (state is NewsLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state is NewsLoaded) {
            if (state.newsList.isEmpty) {
              return const Center(child: Text("No news available"));
            }
            return ListView.builder(
              itemCount: state.newsList.length,
              itemBuilder: (context, index) {
                final doc = state.newsList[index];
                final data = doc.data() as Map<String, dynamic>;

                return Card(
                  margin: const EdgeInsets.all(8),
                  child: ListTile(
                    leading:
                        data['listImageUrl'] != null
                            ? Image.network(
                              data['listImageUrl'],
                              width: 60,
                              fit: BoxFit.cover,
                            )
                            : null,
                    title: Text(
                      data['category'] ?? "",
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.deepOrange,
                      ),
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(data['title'] ?? "", maxLines: 3),
                        Text(
                          data['date'] ?? "",
                          style: TextStyle(
                            color: Colors.grey.shade500,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.edit, color: Colors.blue),
                          onPressed: () async {
                            return showModal(context, doc);
                          },
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () {
                            confirmDelete(context, doc.id);
                          },
                        ),
                      ],
                    ),
                  ),
                );
              },
            );
          }
          return const Center(
            child: SizedBox(child: Text("Something went wrong")),
          );
        },
      ),
    );
  }
}
