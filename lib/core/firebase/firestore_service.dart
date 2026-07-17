// Importaciones
import 'package:cloud_firestore/cloud_firestore.dart';

// Servicio encargado de realizar operaciones genérica sobre Firebase Firestore.
class FirestoreService {
  // Instancia de Firestore.
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // Obtiene un documento de una colección.

  // [collection] Nombre de la colección.
  // [documentId] ID del documento a consultar.
  Future<DocumentSnapshot<Map<String, dynamic>>> getDocument(
    String collection,
    String documentId,
  ) async {
    return await _db.collection(collection).doc(documentId).get();
  }
}
