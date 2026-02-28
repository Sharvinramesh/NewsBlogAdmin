import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:newsblog_admin/bloc/news_bloc.dart';
import 'package:newsblog_admin/utils/constants.dart';

Future<void> showModal(
  BuildContext context,
  QueryDocumentSnapshot<Object?> doc,
) {
  final data = doc.data() as Map<String, dynamic>;
  final TextEditingController listImageController = TextEditingController(
    text: data['listImageUrl'],
  );
  final TextEditingController authorImageController = TextEditingController(
    text: data['authorImageUrl'],
  );
  final TextEditingController authorNameController = TextEditingController(
    text: data['authorName'],
  );
  final TextEditingController descriptionController = TextEditingController(
    text: data['description'],
  );
  final TextEditingController categoryController = TextEditingController(
    text: data['category'],
  );
  final TextEditingController titleController = TextEditingController(
    text: data['title'],
  );
  final TextEditingController dateController = TextEditingController(
    text: data['date'],
  );
  return showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    builder: (context) {
      return Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(10),
            topRight: Radius.circular(10),
          ),
        ),
        child: Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
            top: 40,
          ),
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.only(left: 15, right: 15),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  TextField(
                    controller: categoryController,
                    decoration: InputDecoration(
                      hintText: 'Category',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                  height10,
                  TextField(
                    controller: titleController,
                    decoration: InputDecoration(
                      hintText: 'title',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                  height10,
                  TextField(
                    controller: dateController,
                    decoration: InputDecoration(
                      hintText: 'date',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                  height10,
                  TextField(
                    controller: listImageController,
                    decoration: InputDecoration(
                      hintText: 'ListImage',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                  height10,
                  TextField(
                    controller: authorImageController,
                    decoration: InputDecoration(
                      hintText: 'AuthorImage',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                  height10,
                  TextField(
                    controller: authorNameController,
                    decoration: InputDecoration(
                      hintText: 'AuthorName',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                  height10,
                  TextField(
                    controller: descriptionController,
                    decoration: InputDecoration(
                      hintText: 'Description',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),

                  height15,
                  Row(
                    children: [
                      Flexible(
                        child: SizedBox(
                          width: MediaQuery.of(context).size.width,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                            onPressed: () => Navigator.pop(context),
                            child: const Text("Cancel"),
                          ),
                        ),
                      ),
                      width10,
                      Flexible(
                        child: SizedBox(
                          width: MediaQuery.of(context).size.width,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                            onPressed: () {
                              context.read<NewsBloc>().add(
                                UpdateNewsEvent(doc.id, {
                                  "category": categoryController.text.trim(),
                                  "title": titleController.text.trim(),
                                  "date": dateController.text.trim(),
                                  "listImageUrl":
                                      listImageController.text.trim(),
                                  "authorImageUrl":
                                      authorImageController.text.trim(),
                                  "authorName":
                                      authorNameController.text.trim(),
                                  "description":
                                      descriptionController.text.trim(),
                                }),
                              );
                              Navigator.pop(context);
                            },
                            child: const Text("Update"),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    },
  );
}
