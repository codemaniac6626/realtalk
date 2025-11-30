import 'package:cloud_firestore/cloud_firestore.dart';
export 'package:cloud_firestore/cloud_firestore.dart' hide FirebaseFirestore;

enum FollowActions { follow, un_follow }
enum SaveActions { save, un_save }

class Store {
  static FirebaseFirestore get instance {
    return FirebaseFirestore.instance;
  }

  static Future updateUserFollowingStatus(
    String loggedInUserId,
    String followedUserId,
    FollowActions action,
  ) async {
    CollectionReference users = Store.instance.collection('users');
    WriteBatch batch = Store.instance.batch();

    var loggedInUserRef = users.doc(loggedInUserId);
    var followedUserRef = users.doc(followedUserId);
    FieldValue Function(List) operationToPerform;

    if (action == FollowActions.follow) {
      operationToPerform = FieldValue.arrayUnion;
    } else if (action == FollowActions.un_follow) {
      operationToPerform = FieldValue.arrayRemove;
    }

    batch.update(
      loggedInUserRef,
      {
        'following': operationToPerform([followedUserId])
      },
    );

    batch.update(
      followedUserRef,
      {
        'followers': operationToPerform([loggedInUserId])
      },
    );
    await batch.commit();
  }

  static Future updatePostSavedStatus(
    String loggedInUserId,
    String postId,
    SaveActions action,
  ) async {
    CollectionReference users = Store.instance.collection('users');
    CollectionReference posts = Store.instance.collection('posts');
    WriteBatch batch = Store.instance.batch();

    var loggedInUserRef = users.doc(loggedInUserId);
    var postRef = posts.doc(postId);
    FieldValue Function(List) operationToPerform;

    if (action == SaveActions.save) {
      operationToPerform = FieldValue.arrayUnion;
    } else if (action == SaveActions.un_save) {
      operationToPerform = FieldValue.arrayRemove;
    }

    batch.update(
      loggedInUserRef,
      {
        'savedPosts': operationToPerform([postId])
      },
    );

    batch.update(
      postRef,
      {
        'savedBy': operationToPerform([loggedInUserId])
      },
    );
    await batch.commit();
  }
}
