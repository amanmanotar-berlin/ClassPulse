import 'package:cloud_firestore/cloud_firestore.dart';

import 'package:firebase_auth/firebase_auth.dart';

class FirestoreService {

  final FirebaseFirestore firestore =
      FirebaseFirestore.instance;

  final FirebaseAuth auth =
      FirebaseAuth.instance;

  String get userId =>
      auth.currentUser!.uid;

  Future<void> addSubject({

    required String subject,

    required String day,

    required String time,
  }) async {

    await firestore

        .collection('users')

        .doc(userId)

        .collection('subjects')

        .add({

      'subject': subject,

      'day': day,

      'time': time,

      'present': 0,

      'absent': 0,

      'createdAt':
          FieldValue.serverTimestamp(),
    });
  }

  Stream<QuerySnapshot> getSubjects() {

    return firestore

        .collection('users')

        .doc(userId)

        .collection('subjects')

        .orderBy('createdAt')

        .snapshots();
  }

  Future<void> updateAttendance({

    required String docId,

    required int present,

    required int absent,
  }) async {

    await firestore

        .collection('users')

        .doc(userId)

        .collection('subjects')

        .doc(docId)

        .update({

      'present': present,

      'absent': absent,
    });
  }

  Future<void> updateSubject({

    required String docId,

    required String subject,

    required String day,

    required String time,
  }) async {

    await firestore

        .collection('users')

        .doc(userId)

        .collection('subjects')

        .doc(docId)

        .update({

      'subject': subject,

      'day': day,

      'time': time,
    });
  }

  Future<void> deleteSubject(

    String docId,
  ) async {

    await firestore

        .collection('users')

        .doc(userId)

        .collection('subjects')

        .doc(docId)

        .delete();
  }
}