import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:vimal_coaching_institute/models/course_model.dart';
import 'package:vimal_coaching_institute/models/ebook_model.dart';
import 'package:vimal_coaching_institute/models/user_model.dart';

class FirebaseService {
  static final FirebaseAuth _auth = FirebaseAuth.instance;
  static final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Auth Methods
  static Future<UserCredential> studentSignup(String email, String password) async {
    return await _auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );
  }

  static Future<UserCredential> studentLogin(String email, String password) async {
    return await _auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
  }

  static Future<void> logout() async {
    await _auth.signOut();
  }

  static User? getCurrentUser() {
    return _auth.currentUser != null ? User(
      id: _auth.currentUser!.uid,
      email: _auth.currentUser!.email ?? '',
      name: _auth.currentUser!.displayName ?? '',
      phone: '',
      profileImage: _auth.currentUser!.photoURL ?? '',
      isAdmin: false,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    ) : null;
  }

  // User Methods
  static Future<void> createUserProfile(String userId, Map<String, dynamic> userData) async {
    await _firestore.collection('users').doc(userId).set(userData);
  }

  static Future<User?> getUserProfile(String userId) async {
    try {
      final doc = await _firestore.collection('users').doc(userId).get();
      if (doc.exists) {
        return User.fromJson(doc.data() ?? {});
      }
    } catch (e) {
      print('Error fetching user profile: $e');
    }
    return null;
  }

  // Course Methods
  static Future<void> addCourse(Course course) async {
    await _firestore.collection('courses').doc(course.id).set(course.toJson());
  }

  static Future<List<Course>> getAllCourses() async {
    try {
      final snapshot = await _firestore.collection('courses').get();
      return snapshot.docs.map((doc) => Course.fromJson(doc.data())).toList();
    } catch (e) {
      print('Error fetching courses: $e');
      return [];
    }
  }

  static Future<Course?> getCourseById(String courseId) async {
    try {
      final doc = await _firestore.collection('courses').doc(courseId).get();
      if (doc.exists) {
        return Course.fromJson(doc.data() ?? {});
      }
    } catch (e) {
      print('Error fetching course: $e');
    }
    return null;
  }

  static Future<void> updateCourse(String courseId, Map<String, dynamic> data) async {
    await _firestore.collection('courses').doc(courseId).update(data);
  }

  static Future<void> deleteCourse(String courseId) async {
    await _firestore.collection('courses').doc(courseId).delete();
  }

  // Ebook Methods
  static Future<void> addEbook(Ebook ebook) async {
    await _firestore.collection('ebooks').doc(ebook.id).set(ebook.toJson());
  }

  static Future<List<Ebook>> getAllEbooks() async {
    try {
      final snapshot = await _firestore.collection('ebooks').get();
      return snapshot.docs.map((doc) => Ebook.fromJson(doc.data())).toList();
    } catch (e) {
      print('Error fetching ebooks: $e');
      return [];
    }
  }

  static Future<Ebook?> getEbookById(String ebookId) async {
    try {
      final doc = await _firestore.collection('ebooks').doc(ebookId).get();
      if (doc.exists) {
        return Ebook.fromJson(doc.data() ?? {});
      }
    } catch (e) {
      print('Error fetching ebook: $e');
    }
    return null;
  }

  static Future<void> updateEbook(String ebookId, Map<String, dynamic> data) async {
    await _firestore.collection('ebooks').doc(ebookId).update(data);
  }

  static Future<void> deleteEbook(String ebookId) async {
    await _firestore.collection('ebooks').doc(ebookId).delete();
  }

  // Enrollment Methods
  static Future<void> enrollStudent(String studentId, String courseId, int validityDays) async {
    final enrollmentId = _firestore.collection('enrollments').doc().id;
    final enrollment = StudentEnrollment(
      id: enrollmentId,
      studentId: studentId,
      courseId: courseId,
      enrolledAt: DateTime.now(),
      expiresAt: DateTime.now().add(Duration(days: validityDays)),
      isCompleted: false,
    );
    await _firestore.collection('enrollments').doc(enrollmentId).set(enrollment.toJson());
  }

  static Future<List<StudentEnrollment>> getStudentEnrollments(String studentId) async {
    try {
      final snapshot = await _firestore
          .collection('enrollments')
          .where('studentId', isEqualTo: studentId)
          .get();
      return snapshot.docs.map((doc) => StudentEnrollment.fromJson(doc.data())).toList();
    } catch (e) {
      print('Error fetching enrollments: $e');
      return [];
    }
  }

  // Ebook Purchase Methods
  static Future<void> purchaseEbook(String studentId, String ebookId, double amount, String paymentId) async {
    final purchaseId = _firestore.collection('ebook_purchases').doc().id;
    final purchase = EbookPurchase(
      id: purchaseId,
      studentId: studentId,
      ebookId: ebookId,
      purchasedAt: DateTime.now(),
      amount: amount,
      paymentId: paymentId,
    );
    await _firestore.collection('ebook_purchases').doc(purchaseId).set(purchase.toJson());
  }

  static Future<List<EbookPurchase>> getStudentEbookPurchases(String studentId) async {
    try {
      final snapshot = await _firestore
          .collection('ebook_purchases')
          .where('studentId', isEqualTo: studentId)
          .get();
      return snapshot.docs.map((doc) => EbookPurchase.fromJson(doc.data())).toList();
    } catch (e) {
      print('Error fetching ebook purchases: $e');
      return [];
    }
  }

  // Payment Settings
  static Future<void> updatePaymentSettings(Map<String, dynamic> settings) async {
    await _firestore.collection('settings').doc('payment').set(settings);
  }

  static Future<Map<String, dynamic>?> getPaymentSettings() async {
    try {
      final doc = await _firestore.collection('settings').doc('payment').get();
      return doc.data();
    } catch (e) {
      print('Error fetching payment settings: $e');
      return null;
    }
  }

  // Analytics
  static Future<void> recordAnalytics(String event, Map<String, dynamic> data) async {
    await _firestore.collection('analytics').add({
      'event': event,
      'timestamp': DateTime.now().toIso8601String(),
      ...data,
    });
  }

  static Future<Map<String, dynamic>> getAnalytics() async {
    try {
      final coursesSnapshot = await _firestore.collection('courses').get();
      final ebooksSnapshot = await _firestore.collection('ebooks').get();
      final enrollmentsSnapshot = await _firestore.collection('enrollments').get();
      final purchasesSnapshot = await _firestore.collection('ebook_purchases').get();

      double totalRevenue = 0;
      for (var doc in purchasesSnapshot.docs) {
        totalRevenue += (doc['amount'] ?? 0).toDouble();
      }

      return {
        'totalCourses': coursesSnapshot.docs.length,
        'totalEbooks': ebooksSnapshot.docs.length,
        'totalEnrollments': enrollmentsSnapshot.docs.length,
        'totalEbookPurchases': purchasesSnapshot.docs.length,
        'totalRevenue': totalRevenue,
      };
    } catch (e) {
      print('Error fetching analytics: $e');
      return {};
    }
  }
}
