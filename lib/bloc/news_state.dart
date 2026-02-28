part of 'news_bloc.dart';

@immutable
sealed class NewsState {}

final class NewsInitial extends NewsState {}

class NewsLoading extends NewsState{}

class NewsSuccess extends NewsState{
  final String message;

  NewsSuccess(this.message);
}

class NewsLoaded extends NewsState {
  final List<QueryDocumentSnapshot> newsList;
  NewsLoaded(this.newsList);
}
class CarouselLoaded extends NewsState {
  final List<QueryDocumentSnapshot> carouselList;
  CarouselLoaded(this.carouselList);
}

class NewsError extends NewsState{
  final String error;

  NewsError(this.error);
}
