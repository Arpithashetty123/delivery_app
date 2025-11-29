import 'package:delivery/core/models/country_code.dart';
import 'package:delivery/core/repositories/store_repository.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'country_data_provider.g.dart';

@Riverpod(keepAlive: true)
FutureOr<List<CountryCodeData>> getCountryList(Ref ref) {
  final res = ref.read(storeRepositoryProvider).getCountryCodes();

  return res;
}