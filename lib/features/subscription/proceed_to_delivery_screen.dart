import 'package:delivery/core/models/confirm_order_product.dart';
import 'package:delivery/core/models/pickup_responce.dart';
import 'package:delivery/core/models/subscription_product_data.dart';
import 'package:delivery/core/repositories/subscription_repository.dart';
import 'package:delivery/features/components/loading_button_text_wrapper.dart';
import 'package:delivery/features/dashboard/providers/store_id_provider.dart';
import 'package:delivery/features/dashboard/providers/subscription_schedule_provider.dart';
import 'package:delivery/features/dashboard/widgets/subscription_schedule_view.dart';
import 'package:delivery/features/subscription/providers/get_customer_data_provider.dart';
import 'package:delivery/features/subscription/widgets/flexibox_product_dialogue.dart';
import 'package:delivery/features/subscription/widgets/pick_up_item.dart';
import 'package:delivery/features/subscription/widgets/pickup_point.dart';
import 'package:delivery/utils/extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class ConfirmPickupArguments {
  final List<PickupResponceData> responceData;
  final List<String> selectedOrderIds;
  final SubscriptionProductData productData;

  ConfirmPickupArguments({
    required this.responceData,
    required this.selectedOrderIds,
    required this.productData,
  });
}


class ConfirmPickupScreen extends HookConsumerWidget {
  @override
  final ConfirmPickupArguments confirmPickupArguments;
 
  ConfirmPickupScreen(
      {super.key, required this.confirmPickupArguments, });

  Widget build(BuildContext context, WidgetRef ref) {
    final loading = useState<bool>(false);
    final selectedProducts = StateProvider<List<ConfirmOrderProduct>?>(
      (ref) => null,
    );
    final selectedScheduleId = ref.watch(selectedScheduleIdProvider);
    final selectedProductIds = useState<List<String>>([]);
        final date = ref.read(dateTimeRangeProvider).start;

    final isToday = DateTime.now().year == date.year &&
        DateTime.now().month == date.month &&
        DateTime.now().day == date.day;

    return Scaffold(
      appBar: AppBar(
        title: Text('Pickup'),
        leading: BackButton(
          onPressed: () {
            context.pop();
             ref.refresh(subscriptionScheduleProvider);
      ref.refresh(getProductProvider(
          scheduleId: selectedScheduleId ?? '',
          date: ref.read(dateTimeRangeProvider).start));
              
  
          },
        ),
      ),
      body: Column(
        children: [
          PickupPoint(
            address: "${confirmPickupArguments. productData.pickupPoints.address}",
            latitude: confirmPickupArguments. productData.pickupPoints.coordinates.lat,
            longitude:confirmPickupArguments. productData.pickupPoints.coordinates.lng,
          ),
          Expanded(
            child: ListView(
              children: [
                ...List.generate(
                 confirmPickupArguments. responceData.length,
                  (index) => PickupItem(
                    showCheckbox: false,
                    imageUrl:confirmPickupArguments. responceData[index].images.isNotEmpty
                        ? confirmPickupArguments. responceData[index].images[0]
                        : 'https://via.placeholder.com/50',
                    title: confirmPickupArguments.responceData[index].name,
                    quantity:confirmPickupArguments. responceData[index].productQuantity ?? 1,
                    
                     size:confirmPickupArguments. responceData[index].flexiboxData == 
                            null || confirmPickupArguments. responceData[index].flexiboxData!.isEmpty
                        ? Text(
                          confirmPickupArguments.  responceData[index].variation?.name ??
                                "")
                        : InkWell(
                            onTap: () {
                              showDialog(context: context, builder: (context) {
                                return FlexiboxProductsDialouge(flexiboxProductsData: confirmPickupArguments.responceData[index].flexiboxData,);
                              },);
                            },
                            child: Text("View products", style: context.style.bodySmall?.copyWith(decoration: TextDecoration.underline),),
                          ),
                    checked: false,
                    onChecked: (p0) {
                      
                    },
                   
                  ),
                ),
              ],
            ),
          ),
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed:isToday
                  
                  ? () async {
                    loading.value = true;

                    await ref.read(subscriptionRepositoryProvider).listByIds(
                        ref.read(selectedProvider)!.storeId,
                      confirmPickupArguments.  selectedOrderIds ?? []);
                    context.push('/deliveryScreen',
                        extra: confirmPickupArguments. productData.deliveryRoutes.id);

                    loading.value = false;
                    print("Selected products: $selectedProducts");
                  } :
                   () {
                          // Show error message when trying to confirm with a future date
                          context.message(
                              "Future Deliveries will be accessible tomorrow");
                        },
                  
                
                  style: FilledButton.styleFrom(
                    padding: EdgeInsets.symmetric(vertical: 16.0),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8.0),
                    ),
                    minimumSize: Size.zero,
                  ),
                  child: LoadingButtonTextWrapper(
                    loading: loading.value,
                    child: Text(
                      'Proceed to Delivery',
                      textAlign: TextAlign.center,
                      overflow: TextOverflow.ellipsis,
                      maxLines: 2,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
