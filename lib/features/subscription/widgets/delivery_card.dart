import 'package:delivery/color_schemes.g.dart';
import 'package:delivery/features/components/outlined_card.dart';
import 'package:delivery/utils/assets.dart';
import 'package:delivery/utils/extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:url_launcher/url_launcher_string.dart';

class DeliveryCard extends StatelessWidget {
  final int index;
  final String name;
  final double lat;
  final double long;
  final String mobile;

  DeliveryCard({
    Key? key,
    required this.index,
    required this.name,
    required this.lat,
    required this.mobile,
    required this.long,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return OutlinedCard(
      margin: EdgeInsets.symmetric(vertical: 4),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              '$index. $name',
              style: context.style.titleMedium,
            ),
            Row(
              children: [
                IconButton(
                  icon: Icon(Icons.location_on_outlined, color: customGreen),
                  onPressed: () {
                    context.launchMapRoute(lat, long);
                  },
                ),
                IconButton(
                  icon: Icon(Icons.phone_outlined, color: customGreen),
                  onPressed: () async {
                    await launchUrlString('tel:$mobile');
                  },
                ),
                SvgPicture.asset(
                  IconAssets.arrow,
                  width: 16,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
