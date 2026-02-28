part of 'news_bloc.dart';

@immutable
sealed class NewsEvent {}

class UploadNewsEvent extends NewsEvent {
  final Map<String, dynamic> newsData;
  UploadNewsEvent(this.newsData);
}

// Fetch all news (Show All News page)
class FetchAllNewsEvent extends NewsEvent {}

// Delete a news item
class DeleteNewsEvent extends NewsEvent {
  final String docId;
  DeleteNewsEvent(this.docId);
}

// Update a news item (Edit page)
class UpdateNewsEvent extends NewsEvent {
  final String docId;
  final Map<String, dynamic> updatedData;

  UpdateNewsEvent(this.docId, this.updatedData);
}

class UploadCarouselEvent extends NewsEvent {
  final String imageUrl;
  UploadCarouselEvent(this.imageUrl);
}

class FetchCarouselEvent extends NewsEvent {}

class DeleteCarouselEvent extends NewsEvent {
  final String carouselId;
  DeleteCarouselEvent(this.carouselId);
}

class UpdateCarouselEvent extends NewsEvent {
  final String carouselId;
  final String imageUrl;
  UpdateCarouselEvent(this.carouselId, this.imageUrl);
}


