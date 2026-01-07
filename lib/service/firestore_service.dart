import 'package:cloud_firestore/cloud_firestore.dart';
import '../model/product.dart';

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // Collection des produits
  CollectionReference get _productsCollection => _db.collection('products');

  // Ajouter un produit
  Future<void> addProduct(Product product) async {
    await _productsCollection.doc(product.id).set(product.toMap());
  }

  // Lister tous les produits
  Stream<List<Product>> getProducts() {
    return _productsCollection.snapshots().map(
      (snapshot) => snapshot.docs
          .map((doc) => Product.fromMap(doc.data() as Map<String, dynamic>))
          .toList(),
    );
  }

  // Supprimer un produit (optionnel pour plus tard)
  Future<void> deleteProduct(String id) async {
    await _productsCollection.doc(id).delete();
  }

  // Mettre à jour un produit (optionnel)
  Future<void> updateProduct(Product product) async {
    await _productsCollection.doc(product.id).update(product.toMap());
  }
}
