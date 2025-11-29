import 'package:delivery/core/models/addon_resoponse.dart';
import 'package:delivery/core/models/country_code.dart';
import 'package:delivery/core/providers/dio_provider.dart';
import 'package:dio/dio.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:retrofit/retrofit.dart';

part 'store_repository.g.dart';

final storeRepositoryProvider =
    Provider((ref) => StoreRepository(ref.read(dioProvider)));

@RestApi()
abstract class StoreRepository {
  factory StoreRepository(Dio dio) = _StoreRepository;

  @GET('/stores/country-codes')
  Future<List<CountryCodeData>> getCountryCodes();

  @GET('/delivery/orders/settings')
  Future<AddonResoponse> ordersSettings({
    @Header('Store-Id') required String storeId,
  });
}
