import 'package:delivery/core/models/addon_resoponse.dart';
import 'package:delivery/core/repositories/store_repository.dart';
import 'package:delivery/features/dashboard/providers/store_id_provider.dart';
import 'package:retrofit/retrofit.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'settings_provider.g.dart';

@Riverpod()
class AddonSettings extends _$AddonSettings {
  @override
  FutureOr<AddonResoponse> build() async {
    final selected = ref.read(selectedProvider);

    return ref
        .read(storeRepositoryProvider)
        .ordersSettings(storeId: selected?.storeId ?? '');
  }

  void emit(AddonResoponse addonResoponse) {
    state = AsyncValue.data(addonResoponse);
  }
}
