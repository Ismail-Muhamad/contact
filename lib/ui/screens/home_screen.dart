import 'package:contact/app_colors.dart';
import 'package:contact/images.dart';
import 'package:contact/ui/Widgets/bottom_sheet.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool isShowBottomSheet = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkBlue,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              const Row(
                children: [
                  Image(
                    image: AssetImage(Images.route),
                    height: 40,
                    color: AppColors.white,
                  ),
                ],
              ),
              Expanded(
                child: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Image.asset(Images.load),
                      const Text(
                        "There is No Contacts Added Here",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: AppColors.white,
                          fontWeight: FontWeight.w500,
                          fontSize: 20,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: AppColors.white,
        onPressed: () {
          bottomSheet(context);
        },
        label: Icon(Icons.add),
      ),
    );
  }
}
//
// Future<dynamic> bottomSheet(context) {
//   return showModalBottomSheet(
//     context: context,
//     isScrollControlled: true,
//     backgroundColor: Colors.transparent,
//     builder: (_) {
//       return Container(
//         height: MediaQuery.of(context).size.height * 0.55,
//         width: double.infinity,
//         padding: const EdgeInsets.all(16),
//         decoration: const BoxDecoration(
//           color: AppColors.darkBlue,
//           borderRadius: BorderRadius.vertical(top: Radius.circular(40)),
//         ),
//         child: Column(
//           // TODO اعمل هنا الكود
//         ),
//       );
//     },
//   );
// }
