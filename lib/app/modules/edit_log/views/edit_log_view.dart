import 'package:fleetcare_eld/app/core/values/app_colors.dart';
import 'package:fleetcare_eld/app/global_widgets/custom_text.dart';
import 'package:fleetcare_eld/app/modules/daily_log/widgets/hos_daily_graph.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../controllers/edit_log_controller.dart';

class EditLogView extends GetView<EditLogController> {
  const EditLogView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
  backgroundColor: AppColors.primary, // ya Colors.blue
  elevation: 0,  
  centerTitle: true, // 🔥 YE IMPORTANT HAI
   automaticallyImplyLeading: false, // 🔥 VERY IMPORTANT
  leading: IconButton(
    icon: Icon(Icons.arrow_back, color: Colors.white),
    onPressed: () => Get.back(), // Back button functionality using Getx
  ),
  title: Text(
    "Edit Log",
    style: TextStyle(
      color: Colors.white,
      fontWeight: FontWeight.w600,
    ),
  ),
),

      body: SingleChildScrollView(
        child: Column(
          children: [

            /// DATE SECTION
            Container(
              margin: EdgeInsets.all(16),
              padding: EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  // 📅 Date Header
                  Container(
                    padding: EdgeInsets.symmetric(vertical: 8.h, horizontal: 8.w),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        IconButton(
                          onPressed: () {},
                          icon: Icon(Icons.chevron_left, size: 24.spMin),
                        ),
                        CustomText(
                          "Sunday, Oct 19th, 2025",
                          fontWeight: FontWeight.bold,
                          fontSize: 17.spMin, // Increased
                        ),
                        IconButton(
                          onPressed: () {},
                          icon: Icon(Icons.chevron_right, size: 24.spMin),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 16.h),

                  // 📊 Graph
                  const HosDailyGraph(),
                  SizedBox(height: 16.h),
                ],
              ),
            ),

            /// START TIME
            buildListTile("Start time of edit", "12:00 AM"),

            /// END TIME
            buildListTile("End time of edit", "05:32 AM"),

            SizedBox(height: 10),

            /// STATUS GRID
            Container(
              margin: EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: GridView.count(
                crossAxisCount: 3,
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                childAspectRatio: 1.1,
                children: [
                  buildStatus("OFF", Icons.power_settings_new, Colors.red),
                  buildStatus("SB", Icons.nightlight_round, Colors.blue),
                  buildStatus("ON", Icons.check_circle, Colors.green),
                  buildStatus("D", Icons.local_shipping, Colors.purple),
                  buildStatus("PC", Icons.person, Colors.orange),
                  buildStatus("OFF", Icons.warning, Colors.redAccent),
                ],
              ),
            ),

            SizedBox(height: 16),

            /// ADD REMARK
            buildListTile("Add Remark", "Required", isRequired: true),

            /// LOCATION
            buildListTile("Location", ""),

            SizedBox(height: 20),

            /// SUBMIT BUTTON
            Container(
              margin: EdgeInsets.symmetric(horizontal: 16),
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30)),
                ),
                child: Text("Certify and Submit", style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.white)),
              ),
            ),

            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget buildListTile(String title, String subtitle,
      {bool isRequired = false}) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      padding: EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title),
                if (subtitle.isNotEmpty)
                  Text(
                    subtitle,
                    style: TextStyle(
                      color: isRequired ? Colors.red : Colors.grey,
                    ),
                  ),
              ]),
          Icon(Icons.arrow_forward_ios, size: 16)
        ],
      ),
    );
  }

  Widget buildStatus(String title, IconData icon, Color color) {
    return Container(
      decoration: BoxDecoration(
        border: Border(
          right: BorderSide(color: Colors.grey.shade300),
          bottom: BorderSide(color: Colors.grey.shade300),
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircleAvatar(
            backgroundColor: color.withAlpha((0.2 * 255).round()),
            child: Icon(icon, color: color),
          ),
          SizedBox(height: 6),
          Text(title),
        ],
      ),
    );
  }
}
