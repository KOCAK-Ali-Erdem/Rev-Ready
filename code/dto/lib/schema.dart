import 'package:firestore_odm/firestore_odm.dart';

import 'models/bike.dart';
import 'models/maintenance.dart';
import 'models/user_bike.dart';

part 'schema.g.dart';

class AppSchema extends FirestoreSchema {
  const AppSchema();
}

@Schema()
@Collection<Bike>('bikes')
@Collection<UserBike>('users/*/bikes')
@Collection<Maintenance>('users/*/bikes/*/maintenances')
const appSchema = AppSchema();
