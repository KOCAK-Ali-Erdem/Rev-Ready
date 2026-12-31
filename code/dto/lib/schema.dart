import 'package:firestore_odm/firestore_odm.dart';

import 'models/bike.dart';

part 'schema.g.dart';

class AppSchema extends FirestoreSchema {
  const AppSchema();
}

@Schema()
@Collection<Bike>('bikes')
const appSchema = AppSchema();