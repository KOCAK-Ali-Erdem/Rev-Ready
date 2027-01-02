import 'package:firestore_odm/firestore_odm.dart';

import 'models/bike.dart';
import 'models/favorite.dart';
import 'models/maintenance.dart';
import 'models/mileage_reading.dart';
import 'models/user_bike.dart';

part 'schema.g.dart';

class AppSchema extends FirestoreSchema {
  const AppSchema();
}

@Schema()
@Collection<Bike>('bikes')
@Collection<UserBike>('users/*/bikes')
@Collection<Maintenance>('users/*/bikes/*/maintenances')
@Collection<MileageReading>('users/*/bikes/*/readings')
@Collection<Favorite>('users/*/favorites')
const appSchema = AppSchema();
