import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:newsblog_admin/bloc/news_bloc.dart';

class ShowEditCarousel extends StatefulWidget {
  const ShowEditCarousel({super.key});

  @override
  State<ShowEditCarousel> createState() => _ShowEditCarouselState();
}

class _ShowEditCarouselState extends State<ShowEditCarousel> {
  final TextEditingController carousalImageController = TextEditingController();
  @override
  void initState() {
    super.initState();
    context.read<NewsBloc>().add(FetchCarouselEvent());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<NewsBloc, NewsState>(
        builder: (context, state) {
          if (state is NewsLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state is CarouselLoaded) {
            return Padding(
              padding: const EdgeInsets.all(16.0),
              child: ListView.separated(
                itemCount: state.carouselList.length,
                itemBuilder: (context, index) {
                  final doc = state.carouselList[index];
                  final data = doc.data() as Map<String, dynamic>;
                  return Stack(
                    children: [
                      Container(
                        height: 200,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          image: DecorationImage(
                            image: NetworkImage(data['imageUrl']),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      Positioned(
                        bottom: 4,
                        right: 50,

                        child: InkWell(
                          onTap: () {
                            carousalImageController.text = data['imageUrl'];
                            showDialog(
                              context: context,
                              builder: (BuildContext context) {
                                return SizedBox(
                                  child: AlertDialog(
                                    title: TextField(
                                      decoration: InputDecoration(
                                        border: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(
                                            10,
                                          ),
                                        ),
                                      ),
                                      controller: carousalImageController,
                                    ),
                                    actions: [
                                      TextButton(
                                        onPressed: () {
                                          Navigator.pop(context);
                                        },
                                        child: const Text("Cancel"),
                                      ),
                                      TextButton(
                                        onPressed: () {
                                          context.read<NewsBloc>().add(
                                            UpdateCarouselEvent(
                                              doc.id,
                                              carousalImageController.text
                                                  .trim(),
                                            ),
                                          );
                                          Navigator.pop(context);
                                        },
                                        child: const Text("Update"),
                                      ),
                                    ],
                                  ),
                                );
                              },
                            );
                          },
                          child: const Icon(Icons.edit, color: Colors.white),
                        ),
                      ),
                      Positioned(
                        bottom: 4,
                        right: 20,

                        child: InkWell(
                          onTap:
                              () => context.read<NewsBloc>().add(
                                DeleteCarouselEvent(doc.id),
                              ),
                          child: const Icon(Icons.delete, color: Colors.red),
                        ),
                      ),
                    ],
                  );
                },
                separatorBuilder: (context, index) => const Divider(),
              ),
            );
          }
          if (state is NewsError) return Center(child: Text(state.error));

          return const SizedBox.shrink();
        },
      ),
    );
  }
}
