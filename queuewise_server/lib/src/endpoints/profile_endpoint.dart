import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/queue_helpers.dart';

/// Endpoint for reading and updating the signed-in user's campus profile.
class ProfileEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  /// Returns the current user's [CampusUser] profile, creating one on first access.
  Future<CampusUser> getMyProfile(Session session) async {
    return requireCampusUser(session);
  }

  /// Updates the current user's display name and campus ID.
  Future<CampusUser> updateMyProfile(
    Session session, {
    required String fullName,
    required String campusId,
  }) async {
    final trimmedName = fullName.trim();
    final trimmedCampusId = campusId.trim();
    if (trimmedName.isEmpty || trimmedCampusId.isEmpty) {
      throw QueueException(
        message: 'Full name and campus ID cannot be empty.',
        code: 'invalid_profile',
      );
    }

    final user = await requireCampusUser(session);
    return CampusUser.db.updateRow(
      session,
      user.copyWith(
        fullName: trimmedName,
        campusId: trimmedCampusId,
      ),
    );
  }
}
