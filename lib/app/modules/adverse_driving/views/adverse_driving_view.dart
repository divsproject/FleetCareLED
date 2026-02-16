import 'package:fleetcare_eld/app/core/values/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AdverseDrivingView extends StatelessWidget {
  const AdverseDrivingView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,

      /// 🔵 APP BAR
      appBar: AppBar(
        backgroundColor: const Color(0xFF2E9BCB),
        elevation: 0,
        centerTitle: true,
        automaticallyImplyLeading: false,

        title: const Text(
          "Edit Log",
          style: TextStyle(
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Get.back(),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit, color: Colors.white),
            onPressed: () {},
          ),
        ],
      ),

      /// 🔽 BODY
      body: Column(
        children: [

          /// 🔷 TOP WHITE CARD
          Container(
            margin: const EdgeInsets.all(16),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [

                Text(
                  "Adverse Driving (USA)",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),

                SizedBox(height: 8),

                Text(
                  "If you have encountered unforeseen weather or severe road & traffic conditions, describe the conditions in the remark below.",
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),

          /// 🔷 FORM CARD
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 16),
            padding: const EdgeInsets.symmetric(vertical: 8),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              children: [

                buildTile(
                  title: "Current Status",
                  subtitle: "Adverse Driving (USA)",
                ),

                const Divider(height: 1),

                buildTile(
                  title: "Date",
                  subtitle: "Sunday, Oct 19th, 2025",
                ),

                const Divider(height: 1),

                buildTile(
                  title: "Time",
                  subtitle: "Required",
                  isRequired: true,
                ),

                const Divider(height: 1),

                buildTile(
                  title: "Add Remark",
                  subtitle: "Required",
                  isRequired: true,
                ),
              ],
            ),
          ),

          const Spacer(),

          /// 🔷 CLAIM BUTTON
          Container(
            margin: const EdgeInsets.all(16),
            width: double.infinity,
            height: 52,
            child: ElevatedButton(
              onPressed: () {
                showConfirmDialog();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF2E9BCB),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
              child: const Text(
                "Claim",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.white),
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// 🔹 TILE WIDGET
  static Widget buildTile({
    required String title,
    required String subtitle,
    bool isRequired = false,
  }) {
    return InkWell(
      onTap: () {},
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [

            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(fontSize: 14),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: 13,
                    color: isRequired ? Colors.red : Colors.grey,
                  ),
                ),
              ],
            ),

            const Icon(Icons.arrow_forward_ios, size: 16),
          ],
        ),
      ),
    );
  }

  /// 🔹 CONFIRM DIALOG
  static void showConfirmDialog() {
    Get.dialog(
      Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [

              CircleAvatar(
                radius: 30,
                backgroundColor: Colors.blue.shade100,
                child: const Icon(Icons.description,
                    color: Color(0xFF2E9BCB)),
              ),

              const SizedBox(height: 16),

              const Text(
                "I hereby certify that my data entries and my record of duty status for these periods are true and correct.",
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 8),

              const Text(
                "This will finalize your logs for these days and cannot be undone",
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.red),
              ),

              const SizedBox(height: 20),

              ElevatedButton(
                onPressed: () {
                  Get.back();
                  Get.snackbar(
                    "Success",
                    "Log Submitted Successfully",
                    snackPosition: SnackPosition.TOP,
                    backgroundColor: const Color.fromARGB(255, 136, 172, 197), // 🔥 Light blue
                    colorText: Colors.black,
                    margin: const EdgeInsets.all(12),
                    borderRadius: 16,
                    duration: const Duration(seconds: 3),
                    icon: const Icon(Icons.check_circle, color: Colors.blue)
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                child: const Text("Agree - Submit",
                    style: TextStyle(fontSize: 16, color: Colors.white)),
              ),

              const SizedBox(height: 10),

              OutlinedButton(
                onPressed: () => Get.back(),
                child: const Text("Not Ready - Cancel"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
