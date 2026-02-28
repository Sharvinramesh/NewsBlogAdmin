import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:newsblog_admin/repository/admin_repository.dart';

part 'news_event.dart';
part 'news_state.dart';

class NewsBloc extends Bloc<NewsEvent, NewsState> {
  final AdminRepository adminRepository;
  NewsBloc(this.adminRepository) : super(NewsInitial()) {
    on<UploadNewsEvent>(_uploadNewsEvent);
    on<FetchAllNewsEvent>(_fetchAllNewsEvent);
    on<UpdateNewsEvent>(_updateNewsEvent);
    on<DeleteNewsEvent>(_deleteNewsEvent);
    on<UploadCarouselEvent>(_uploadCarouselEvent);
    on<FetchCarouselEvent>(_fetchCarouselEvent);
    on<UpdateCarouselEvent>(_updateCarouselEvent);
    on<DeleteCarouselEvent>(_deleteCarouselEvent);
  }

  FutureOr<void> _uploadNewsEvent(
    UploadNewsEvent event,
    Emitter<NewsState> emit,
  ) async {
    emit(NewsLoading());
    try {
      await adminRepository.uploadNews(event.newsData);
      emit(NewsSuccess('News uploaded successfully'));
    } catch (e) {
      emit(NewsError(e.toString()));
    }
  }

  FutureOr<void> _fetchAllNewsEvent(
    FetchAllNewsEvent event,
    Emitter<NewsState> emit,
  ) async {
    emit(NewsLoading());
    try {
      final news = await adminRepository.fetchAllNews();
      emit(NewsLoaded(news));
    } catch (e) {
      emit(NewsError(e.toString()));
    }
  }

  FutureOr<void> _updateNewsEvent(
    UpdateNewsEvent event,
    Emitter<NewsState> emit,
  ) async {
    emit(NewsLoading());
    try {
      await adminRepository.updateNews(event.docId, event.updatedData);
      emit(NewsSuccess("News Updated Successfully"));
      add(FetchAllNewsEvent());
    } catch (e) {
      emit(NewsError(e.toString()));
    }
  }

  FutureOr<void> _deleteNewsEvent(
    DeleteNewsEvent event,
    Emitter<NewsState> emit,
  ) async {
    await adminRepository.deleteNews(event.docId);
    add(FetchAllNewsEvent());
  }

  FutureOr<void> _uploadCarouselEvent(
    UploadCarouselEvent event,
    Emitter<NewsState> emit,
  ) async {
    emit(NewsLoading());
    try {
      await adminRepository.uploadCarousel(event.imageUrl);
      emit(NewsSuccess("Carousel Image Added!"));
    } catch (e) {
      emit(NewsError(e.toString()));
    }
  }

  FutureOr<void> _fetchCarouselEvent(
    FetchCarouselEvent event,
    Emitter<NewsState> emit,
  ) async {
    try {
      emit(NewsLoading());
      final images = await adminRepository.fetchCarouselImages();
      emit(CarouselLoaded(images));
    } catch (e) {
      emit(NewsError(e.toString()));
    }
  }

  FutureOr<void> _updateCarouselEvent(
    UpdateCarouselEvent event,
    Emitter<NewsState> emit,
  ) async {
    try {
      emit(NewsLoading());
      await adminRepository.updateCarouselImage(
        event.carouselId,
        event.imageUrl,
      );
      add(FetchCarouselEvent());
    } catch (e) {
      emit(NewsError(e.toString()));
    }
  }

  FutureOr<void> _deleteCarouselEvent(
    DeleteCarouselEvent event,
    Emitter<NewsState> emit,
  ) async {
    try {
      await adminRepository.deleteCarouselImage(event.carouselId);
      emit(NewsSuccess("Carousel Image Deleted"));
      add(FetchCarouselEvent());
    } catch (e) {
      emit(NewsError(e.toString()));
    }
  }
}
