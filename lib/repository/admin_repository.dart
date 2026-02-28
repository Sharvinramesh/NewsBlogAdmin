import 'package:cloud_firestore/cloud_firestore.dart';

class AdminRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<void> uploadNews(Map<String, dynamic> newsData) async {
    try {
      await _firestore.collection('news').add(newsData);
    } catch (e) {
      rethrow;
    }
  }

  Future<List<QueryDocumentSnapshot>> fetchAllNews() async {
    final snapshot =
        await _firestore
            .collection('news')
            .orderBy('timestamp', descending: true)
            .get();
    return snapshot.docs;
  }

  Future<void> deleteNews(String docId) async {
    await _firestore.collection('news').doc(docId).delete();
  }

  Future<void> updateNews(
    String docId,
    Map<String, dynamic> updatedData,
  ) async {
    await _firestore.collection('news').doc(docId).update(updatedData);
  }

  Future<void> uploadCarousel(String imageUrl) async {
    try {
      await _firestore.collection('carousel').add({'imageUrl': imageUrl});
    } catch (e) {
      rethrow;
    }
  }

  Future<List<QueryDocumentSnapshot>> fetchCarouselImages() async {
  final snapshot = await _firestore.collection('carousel').get();
  return snapshot.docs;
}

Future<void> deleteCarouselImage(String docId) async {
  await _firestore.collection('carousel').doc(docId).delete();
}

Future<void> updateCarouselImage(
  String docId,
  String newImageUrl,
) async {
  await _firestore.collection('carousel').doc(docId).update({
    'imageUrl': newImageUrl,
  });
}
}
