import 'package:contact/app_colors.dart';
import 'package:contact/images.dart';
import 'package:contact/models/user.dart';
import 'package:contact/ui/Widgets/bottom_sheet.dart';
import 'package:contact/ui/Widgets/user_card.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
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
              SizedBox(height: 23),
              if (users.isNotEmpty)
                Expanded(
                  child: GridView.builder(
                    itemCount: users.length,
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                      childAspectRatio: 0.65,
                    ),
                    itemBuilder: (context, index) {
                      return UserCard(
                        user: users[index],
                        onDelete: () {
                          setState(() {
                            users.removeAt(index);
                          });
                        },
                      );
                    },
                  ),
                ),
              if (users.isEmpty)
                Expanded(
                  child: Center(
                    child: Column(
                      // mainAxisSize: MainAxisSize.min,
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
      floatingActionButton: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          FloatingActionButton.extended(
            backgroundColor: AppColors.white,
            onPressed: () async {
              final user = await BottomSheetWidget.show(context);
              if (user != null) {
                setState(() {
                  users.add(user);
                });
              }
            },
            label: Icon(Icons.add, color: AppColors.darkBlue),
          ),
          if (users.isNotEmpty) ...[
            SizedBox(height: 10),
            FloatingActionButton.extended(
              backgroundColor: AppColors.white,
              onPressed: () {
                setState(() {
                  users.removeAt(users.length - 1);
                });
              },
              label: Icon(Icons.delete, color: Colors.red),
            ),
          ],
        ],
      ),
    );
  }
}
