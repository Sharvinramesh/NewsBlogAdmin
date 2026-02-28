import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:newsblog_admin/bloc/news_bloc.dart';
import 'package:newsblog_admin/utils/constants.dart';
import 'package:newsblog_admin/utils/error_snackbar.dart';
import 'package:newsblog_admin/utils/success_snackbar.dart';

class UploadNewsPage extends StatefulWidget {
  const UploadNewsPage({super.key});

  @override
  State<UploadNewsPage> createState() => _UploadNewsPageState();
}

class _UploadNewsPageState extends State<UploadNewsPage> {
  final TextEditingController _categoryController = TextEditingController();
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _dateController = TextEditingController();
  final TextEditingController _imageController = TextEditingController();
  final TextEditingController _authorImageUrlController =
      TextEditingController();
  final TextEditingController _authorNameController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return BlocListener<NewsBloc, NewsState>(
      listener: (context, state) {
        if (state is NewsSuccess) {
          showSuccessSnackBar(context, state.message);
          _categoryController.clear();
          _titleController.clear();
          _dateController.clear();
          _imageController.clear();
          _authorImageUrlController.clear();
          _authorNameController.clear();
          _descriptionController.clear();
        } else if (state is NewsError) {
          showErrorSnackBar(context, state.error);
        }
      },
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.white,
          title: const Text(
            "Add Latest News",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          centerTitle: true,
        ),
        body: BlocBuilder<NewsBloc, NewsState>(
          builder: (context, state) {
            if (state is NewsLoading) {
              return const Center(child: CircularProgressIndicator());
            }
            return SingleChildScrollView(
              child: Container(
                height:MediaQuery.of(context).size.height,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30),
                  color: Colors.grey.shade300,
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Category",
                        style: TextStyle(
                          fontWeight: FontWeight.w500,
                          fontSize: 18,
                        ),
                      ),
                      height5,
                      TextFormField(
                        controller: _categoryController,
                        decoration: InputDecoration(
                          hintText: 'Add Category',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ),
                      height10,
                      const Text(
                        "Title",
                        style: TextStyle(
                          fontWeight: FontWeight.w500,
                          fontSize: 18,
                        ),
                      ),
                      height5,
                      TextFormField(
                        controller: _titleController,
                        decoration: InputDecoration(
                          hintText: 'Add Title',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ),
                      height10,
                      const Text(
                        "Date",
                        style: TextStyle(
                          fontWeight: FontWeight.w500,
                          fontSize: 18,
                        ),
                      ),
                      height5,
                      TextFormField(
                        controller: _dateController,
                        decoration: InputDecoration(
                          hintText: 'Add Date',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ),
                      height10,
                      const Text(
                        "ImageUrl",
                        style: TextStyle(
                          fontWeight: FontWeight.w500,
                          fontSize: 18,
                        ),
                      ),
                      height5,
                      TextFormField(
                        controller: _imageController,
                        decoration: InputDecoration(
                          hintText: 'Add ImageUrl',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ),
                      height10,
                      const Text(
                        "Author ImageUrl",
                        style: TextStyle(
                          fontWeight: FontWeight.w500,
                          fontSize: 18,
                        ),
                      ),
                      TextFormField(
                      controller: _authorImageUrlController,
                      decoration: InputDecoration(
                        hintText: 'Add AuthorImageUrl',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ),
                    height10,
                    const Text(
                        "Add Author Name",
                        style: TextStyle(
                          fontWeight: FontWeight.w500,
                          fontSize: 18,
                        ),
                      ),
                    TextFormField(
                      controller: _authorNameController,
                      decoration: InputDecoration(
                        hintText: 'Add Author Name',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ),
                    height10,
                    const Text(
                        "Add Description",
                        style: TextStyle(
                          fontWeight: FontWeight.w500,
                          fontSize: 18,
                        ),
                      ),
                    TextFormField(
                      controller: _descriptionController,
                      decoration: InputDecoration(
                        hintText: 'Add Description',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ),
                    height20,
                      SizedBox(
                        height: 50,
                        width: MediaQuery.of(context).size.width,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.black,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30),
                            ),
                          ),
                          onPressed: () {
                            final newsData = {
                              'category': _categoryController.text,
                              'title': _titleController.text,
                              'date': _dateController.text,
                              'listImageUrl': _imageController.text,
                              'authorImageUrl':_authorImageUrlController.text,
                              'authorName':_authorNameController.text,
                              'description':_descriptionController.text,
                              'timestamp': FieldValue.serverTimestamp(),
                            };
                            context.read<NewsBloc>().add(
                              UploadNewsEvent(newsData),
                            );
                            Navigator.pushNamed(context,"/allnews");
                          },
                          child: const Text(
                            "Upload",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
  @override
  void dispose() {
    _titleController.dispose();
    _categoryController.dispose();
    _imageController.dispose();
    _dateController.dispose();
    _authorImageUrlController.dispose();
    _authorNameController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }
}
