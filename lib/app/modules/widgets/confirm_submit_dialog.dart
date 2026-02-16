import 'package:flutter/material.dart';
import 'package:get/get.dart';

void showConfirmSubmitDialog() {
  Get.dialog(
    Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      child: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [

            CircleAvatar(
              radius: 30,
              backgroundColor: Colors.blue.shade100,
              child: Icon(Icons.description, color: Colors.blue),
            ),

            SizedBox(height: 16),

            Text(
              "I hereby certify that my data entries are true and correct.",
              textAlign: TextAlign.center,
            ),

            SizedBox(height: 8),

            Text(
              "This will finalize your logs and cannot be undone.",
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.red),
            ),

            SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                Get.back();
                Get.snackbar(
                  "Success",
                  "Log Submitted Successfully",
                  backgroundColor: Colors.green,
                  colorText: Colors.white,
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
              child: Text("Agree - Submit"),
            ),

            SizedBox(height: 10),

            OutlinedButton(
              onPressed: () => Get.back(),
              child: Text("Not Ready - Cancel"),
            ),
          ],
        ),
      ),
    ),
  );
}
