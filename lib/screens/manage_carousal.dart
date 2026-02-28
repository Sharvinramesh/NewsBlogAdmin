import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:newsblog_admin/bloc/news_bloc.dart';
import 'package:newsblog_admin/utils/constants.dart';
import 'package:newsblog_admin/utils/error_snackbar.dart';
import 'package:newsblog_admin/utils/success_snackbar.dart';

class ManageCarousalPage extends StatefulWidget {
  const ManageCarousalPage({super.key});

  @override
  State<ManageCarousalPage> createState() => _ManageCarousalPageState();
}

class _ManageCarousalPageState extends State<ManageCarousalPage> {

 
  final TextEditingController _carouselImageController =
      TextEditingController();
  @override
  Widget build(BuildContext context) {
    return BlocListener<NewsBloc, NewsState>(
      listener: (context, state) {
        if (state is NewsSuccess) {
          showSuccessSnackBar(context, state.message);
          _carouselImageController.clear();
          Navigator.pushNamed(context,"/showeditcarousel");
        } else if (state is NewsError) {
          showErrorSnackBar(context, state.error);
        }
      },
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.white,                                  
          title: const Text(  
            "Add Carousel Images",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          centerTitle: true,
        ),
        body: BlocBuilder<NewsBloc, NewsState>(
          builder: (context, state) {
            return Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(30),
                color: Colors.grey.shade300,
              ),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    TextFormField(
                      controller: _carouselImageController,
                      decoration: InputDecoration(
                        hintText: 'Add ImageUrl',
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
                        onPressed: (){
                          context.read<NewsBloc>().add(
                            UploadCarouselEvent(_carouselImageController.text.trim()),
                          );
                          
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
            );
          },
        ),
      ),
    );
  }
   @override
  void dispose() {
    _carouselImageController.dispose();
    super.dispose();
  }
}
