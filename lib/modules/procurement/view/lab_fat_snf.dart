import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:kanha_bmc/core/globalWidgets/custom_app_bar.dart';
import 'package:kanha_bmc/modules/procurement/controllers/lab_fat_snf_controller.dart';
import 'package:kanha_bmc/res/colors.dart';

class LabFatSnfFormScreen extends StatefulWidget {
  const LabFatSnfFormScreen({super.key});

  @override
  State<LabFatSnfFormScreen> createState() => _TruckArrivalFormScreenState();
}

class _TruckArrivalFormScreenState extends State<LabFatSnfFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final LabFatSnfController controller = Get.put(LabFatSnfController());

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: ProcCustomAppBar(title: 'Lab (FAT/SNF)'),
        body: Form(
          key: _formKey, // Associate the form key here
          child: OrientationBuilder(
            builder: (context, orientation) {
              final isPortrait = orientation == Orientation.portrait;
              final double padding = Get.width * 0.04;

              return Obx(() {
                // controller.currentDate.value = DateFormat('yyyy-MM-dd').format(DateTime.now());
                // controller.currentTime.value=   DateFormat('HH:mm').format(DateTime.now());
                return Padding(
                  padding: EdgeInsets.symmetric(vertical: 5, horizontal: 0),
                  child: isPortrait
                      ? _buildPortraitLayout(padding)
                      : _buildLandscapeLayout(padding),
                );
              });
            },
          ),
        ),
      ),
    );
  }

  // First Form Widget
  Widget buildFirstForm() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 15),
      child: Column(
        children: [
          DropdownButtonFormField<String>(
            value:
                controller.dockCollData.contains(controller.selectedDockNo.value)
                    ? controller.selectedDockNo.value
                    : null, // Ensure value is in the list
            // decoration: const InputDecoration(labelText: 'Select Dock'),
            // hint: const Text("Select Dock No"),
            decoration: const InputDecoration(
                labelText: 'Select Dock No',
                border: OutlineInputBorder(),
                labelStyle:
                    TextStyle(color: CustomColors.appColor), // Label text color
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                      color:
                          CustomColors.appColor), // Border color when not focused
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                      color: CustomColors.appColor,
                      width: 1), // Border color when focused
                )),
            onChanged: (newValue) {
              if (newValue != null) {
                controller.selectedDockNo.value = newValue;
              }
            },
            items:
                controller.dockCollData.map<DropdownMenuItem<String>>((dockNo) {
              return DropdownMenuItem<String>(
                value: dockNo.toString(),
                child: Text(dockNo.toString()),
              );
            }).toList(),
            validator: (value) =>
                value == null || value.isEmpty ? 'Please select Dock Type' : null,
          ),
          SizedBox(height: Get.height * 0.02),
          Obx(() => TextFormField(
                readOnly: true,
                controller: TextEditingController(
                  text: DateFormat('yyyy-MM-dd')
                      .format(controller.selectedDate.value),
                ),
                decoration: InputDecoration(
                  labelText: 'Select Date',
                  border: OutlineInputBorder(),
                  labelStyle:
                      TextStyle(color: CustomColors.appColor), // Label text color
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(
                        color: CustomColors
                            .appColor), // Border color when not focused
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide:
                        BorderSide(color: CustomColors.appColor, width: 1),
                  ),
                  suffixIcon: IconButton(
                    icon: Icon(Icons.calendar_today),
                    onPressed: () => controller.pickDate(context),
                  ),
                ),
                validator: (value) =>
                    value!.isEmpty ? 'Please select a date' : null,
              )),
          SizedBox(height: Get.height * 0.02),
          Obx(
            () => TextFormField(
              readOnly: true,
              controller: TextEditingController(text: controller.timeShift.value),
              decoration: InputDecoration(
                  labelText: 'Shift',
                  border: OutlineInputBorder(),
                  labelStyle:
                      TextStyle(color: CustomColors.appColor), // Label text color
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(
                        color: CustomColors
                            .appColor), // Border color when not focused
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(
                        color: CustomColors.appColor,
                        width: 1), // Border color when focused
                  )),
              onTap: () => controller.selectShift(context),
              validator: (value) =>
                  value!.isEmpty ? 'Please select a shift' : null,
            ),
          ),
          SizedBox(height: Get.height * 0.02),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              padding: EdgeInsets.symmetric(
                  horizontal: Get.width * 0.07, vertical: Get.height * 0.01),
              shape:
                  RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              backgroundColor: CustomColors.appGreenButtomColor,
            ),
            onPressed: () {
              if (_formKey.currentState!.validate()) {
                controller.isForm1Visible.value = false;
              } else {
                Get.snackbar('Error', 'Please select all fields',
                    snackPosition: SnackPosition.BOTTOM);
              }
            },
            child: Text('Go',
                style: TextStyle(fontSize: 20, color: CustomColors.bgColor)),
          ),
          SizedBox(height: Get.height * 0.02),
        ],
      ),
    );
  }

  Widget buildSecondForm() {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 15),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Obx(() => Text(
                      controller.currentDate.value,
                      style: TextStyle(
                        fontSize: 18,
                        //fontWeight: FontWeight.w800
                      ),
                    )),
                Obx(() => Text(
                      controller.timeShift.value,
                      style: TextStyle(
                        fontSize: 18,
                        //fontWeight: FontWeight.w800
                      ),
                    )),
              ],
            ),
            Card(
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          spacing: 33,
                          children: [
                            SizedBox(height: Get.height * 0.011),
                            Text(
                              'Fat%',
                              style: TextStyle(
                                  fontWeight: FontWeight.w600, fontSize: 20),
                            ),
                            Text(
                              'SNF%',
                              style: TextStyle(
                                  fontWeight: FontWeight.w600, fontSize: 20),
                            ),
                            Text(
                              'CLR  ',
                              style: TextStyle(
                                  fontWeight: FontWeight.w600, fontSize: 20),
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          spacing: 5,
                          children: [
                            Text(
                              'MA1',
                              style: TextStyle(
                                  fontWeight: FontWeight.w600, fontSize: 20),
                            ),
                            Container(
                                color: Colors.grey.shade400,
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Text(
                                    'Sample1',
                                    style: TextStyle(
                                        fontWeight: FontWeight.w600,
                                        fontSize: 20),
                                  ),
                                )),
                            SizedBox(
                              width: Get.width * .2,
                              child: TextFormField(
                                controller: controller.fatMA1,
                                decoration: InputDecoration(
                                  //labelText: "User",
                                  fillColor: Colors.white,
                                  filled: true,
                                  labelStyle: TextStyle(
                                      color: CustomColors
                                          .appColor), // Label text color
                                  enabledBorder: OutlineInputBorder(
                                    borderSide: BorderSide(
                                        color: CustomColors
                                            .appColor), // Border color when not focused
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderSide: BorderSide(
                                        color: CustomColors.appColor,
                                        width: 1), // Border color when focused
                                  ),
                                  // prefixIcon: const Icon(Icons.person),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(8.0),
                                  ),
                                ),
                                // validator: (value) => value!.isEmpty ? 'Please Enter Fat' : null,
                              ),
                            ),
                            SizedBox(
                              width: Get.width * .2,
                              child: TextFormField(
                                controller: controller.snfMA1,
                                decoration: InputDecoration(
                                  // labelText: "User",
                                  fillColor: Colors.white,
                                  labelStyle: TextStyle(
                                      color: CustomColors
                                          .appColor), // Label text color
                                  enabledBorder: OutlineInputBorder(
                                    borderSide: BorderSide(
                                        color: CustomColors
                                            .appColor), // Border color when not focused
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderSide: BorderSide(
                                        color: CustomColors.appColor,
                                        width: 1), // Border color when focused
                                  ),
                                  filled: true,
                                  // prefixIcon: const Icon(Icons.person),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(8.0),
                                  ),
                                ),
                                //  validator: (value) => value!.isEmpty ? 'Please Enter SNF' : null,
                              ),
                            ),
                            SizedBox(
                              width: Get.width * .2,
                              child: TextFormField(
                                controller: controller.clrMA1,
                                decoration: InputDecoration(
                                  // labelText: "User",
                                  fillColor: Colors.white,
                                  labelStyle: TextStyle(
                                      color: CustomColors
                                          .appColor), // Label text color
                                  enabledBorder: OutlineInputBorder(
                                    borderSide: BorderSide(
                                        color: CustomColors
                                            .appColor), // Border color when not focused
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderSide: BorderSide(
                                        color: CustomColors.appColor,
                                        width: 1), // Border color when focused
                                  ),
                                  filled: true,
                                  // prefixIcon: const Icon(Icons.person),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(8.0),
                                  ),
                                ),
                                //  validator: (value) => value!.isEmpty ? 'Please Enter CLR' : null,
                              ),
                            ),
                            // ElevatedButton(
                            //   style: ElevatedButton.styleFrom(
                            //     padding: EdgeInsets.symmetric(
                            //       horizontal: Get.width * 0.01,
                            //       vertical: Get.height * 0.01,
                            //     ),
                            //     shape: RoundedRectangleBorder(
                            //       borderRadius: BorderRadius.circular(10),
                            //     ),
                            //     backgroundColor: CustomColors.appGreenButtomColor,
                            //   ),
                            //   onPressed: () {
                            //     if (controller.sample1Tested.value == "0") {
                            //       controller.fatMA1.text != "" &&
                            //               controller.snfMA1.text != "" &&
                            //               controller.clrMA1.text != ""
                            //           ? Future.wait(
                            //                   [controller.updateAndMoveToLast(0)])
                            //               .then((_) {
                            //               _formKey.currentState!.reset();
                            //             })
                            //           : ScaffoldMessenger.of(context)
                            //               .showSnackBar(
                            //               SnackBar(
                            //                 content: Text(
                            //                   "Fill Sample 1  ***  ${controller.fatMA1.text == "" ? "Fat" : controller.snfMA1.text == "" ? "SNF" : controller.clrMA1.text == "" ? "CLR" : "Form"}  ***",
                            //                 ),
                            //                 behavior: SnackBarBehavior
                            //                     .floating, // Optional: Makes it floating
                            //                 duration: Duration(
                            //                     seconds:
                            //                         2), // Optional: Adjust duration
                            //                 backgroundColor:
                            //                     Colors.red, // Change to any color
                            //               ),
                            //             );
                            //     } else {
                            //       ScaffoldMessenger.of(context)
                            //           .showSnackBar(SnackBar(
                            //         content: Text(
                            //           "Already Tested",
                            //         ),
                            //         behavior: SnackBarBehavior
                            //             .floating, // Optional: Makes it floating
                            //         duration: Duration(
                            //             seconds: 2), // Optional: Adjust duration
                            //         backgroundColor:
                            //             Colors.green, // Change to any color
                            //       ));
                            //     }
                            //   },
                            //   child: Text('Save (F2)',
                            //       style: TextStyle(
                            //           fontSize: 17, color: CustomColors.bgColor)),
                            // ),
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                padding: EdgeInsets.symmetric(
                                  horizontal: Get.width * 0.01,
                                  vertical: Get.height * 0.01,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                backgroundColor: CustomColors.appGreenButtomColor,
                              ),
                              onPressed: () {
                                // Validate form fields first
                                if (controller.fatMA1.text.isNotEmpty &&
                                    controller.snfMA1.text.isNotEmpty &&
                                    controller.clrMA1.text.isNotEmpty) {

                                  // Check if there are untested odd samples
                                  if (controller.hasUntestedOddSamples()) {
                                    // Update odd-numbered samples
                                    controller.updateOddSamples().then((_) {
                                      _formKey.currentState?.reset();
                                    });
                                  } else {
                                    // No untested odd samples available
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text("No untested odd-numbered samples available"),
                                        behavior: SnackBarBehavior.floating,
                                        duration: Duration(seconds: 2),
                                        backgroundColor: Colors.orange,
                                      ),
                                    );
                                  }
                                } else {
                                  // Show validation error
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(
                                        "Fill Sample 1  ***  ${controller.fatMA1.text.isEmpty ? "Fat" : controller.snfMA1.text.isEmpty ? "SNF" : controller.clrMA1.text.isEmpty ? "CLR" : "Form"}  ***",
                                      ),
                                      behavior: SnackBarBehavior.floating,
                                      duration: Duration(seconds: 2),
                                      backgroundColor: Colors.red,
                                    ),
                                  );
                                }
                              },
                              child: Text('Save (F2)',
                                  style: TextStyle(fontSize: 17, color: CustomColors.bgColor)),
                            ),
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                padding: EdgeInsets.symmetric(
                                  horizontal: Get.width * 0.01,
                                  vertical: Get.height * 0.01,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                backgroundColor: CustomColors.appRedButtomColor, // Different color for skip
                              ),
                              onPressed: () {
                                // Check if there are untested odd samples
                                if (controller.hasUntestedOddSamples()) {
                                  // Skip odd-numbered samples with default values
                                  controller.skipOddSamples().then((_) {
                                    _formKey.currentState?.reset();
                                  });
                                } else {
                                  // No untested odd samples available
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text("No untested odd-numbered samples available"),
                                      behavior: SnackBarBehavior.floating,
                                      duration: Duration(seconds: 2),
                                      backgroundColor: CustomColors.appRedButtomColor,
                                    ),
                                  );
                                }
                              },
                              child: Text('Skip (F3)',
                                  style: TextStyle(fontSize: 17, color: CustomColors.bgColor)),
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          spacing: 5,
                          children: [
                            Text(
                              'MA2',
                              style: TextStyle(
                                  fontWeight: FontWeight.w600, fontSize: 20),
                            ),
                            Container(
                                color: Colors.grey.shade400,
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Text(
                                    'Sample2',
                                    style: TextStyle(
                                        fontWeight: FontWeight.w600,
                                        fontSize: 20),
                                  ),
                                )),
                            SizedBox(
                              width: Get.width * .2,
                              child: TextFormField(
                                controller: controller.fatMA2,
                                decoration: InputDecoration(
                                  //labelText: "User",
                                  fillColor: Colors.white,
                                  filled: true,
                                  labelStyle: TextStyle(
                                      color: CustomColors
                                          .appColor), // Label text color
                                  enabledBorder: OutlineInputBorder(
                                    borderSide: BorderSide(
                                        color: CustomColors
                                            .appColor), // Border color when not focused
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderSide: BorderSide(
                                        color: CustomColors.appColor,
                                        width: 1), // Border color when focused
                                  ),
                                  // prefixIcon: const Icon(Icons.person),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(8.0),
                                  ),
                                ),
                                //   validator: (value) => value!.isEmpty ? 'Please Enter  Fat' : null,
                              ),
                            ),
                            SizedBox(
                              width: Get.width * .2,
                              child: TextFormField(
                                controller: controller.snfMA2,
                                decoration: InputDecoration(
                                  // labelText: "User",
                                  fillColor: Colors.white,
                                  labelStyle: TextStyle(
                                      color: CustomColors
                                          .appColor), // Label text color
                                  enabledBorder: OutlineInputBorder(
                                    borderSide: BorderSide(
                                        color: CustomColors
                                            .appColor), // Border color when not focused
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderSide: BorderSide(
                                        color: CustomColors.appColor,
                                        width: 1), // Border color when focused
                                  ),
                                  filled: true,
                                  //prefixIcon: const Icon(Icons.person),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(8.0),
                                  ),
                                ),
                                //   validator: (value) => value!.isEmpty ? 'Please Enter  SNF' : null,
                              ),
                            ),
                            SizedBox(
                              width: Get.width * .2,
                              child: TextFormField(
                                controller: controller.clrMA2,
                                decoration: InputDecoration(
                                  // labelText: "User",
                                  fillColor: Colors.white,
                                  labelStyle: TextStyle(
                                      color: CustomColors
                                          .appColor), // Label text color
                                  enabledBorder: OutlineInputBorder(
                                    borderSide: BorderSide(
                                        color: CustomColors
                                            .appColor), // Border color when not focused
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderSide: BorderSide(
                                        color: CustomColors.appColor,
                                        width: 1), // Border color when focused
                                  ),
                                  filled: true,
                                  // prefixIcon: const Icon(Icons.person),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(8.0),
                                  ),
                                ),
                                //    validator: (value) => value!.isEmpty ? 'Please Enter CLR' : null,
                              ),
                            ),
                            // ElevatedButton(
                            //   style: ElevatedButton.styleFrom(
                            //     padding: EdgeInsets.symmetric(
                            //       horizontal: Get.width * 0.01,
                            //       vertical: Get.height * 0.01,
                            //     ),
                            //     shape: RoundedRectangleBorder(
                            //       borderRadius: BorderRadius.circular(10),
                            //     ),
                            //     backgroundColor: CustomColors.appGreenButtomColor,
                            //   ),
                            //   onPressed: () {
                            //     if (controller.sample2Tested.value == "0") {
                            //       controller.fatMA2.text != "" &&
                            //               controller.snfMA2.text != "" &&
                            //               controller.clrMA2.text != ""
                            //           ? Future.wait(
                            //                   [controller.updateAndMoveToLast(1)])
                            //               .then((_) {
                            //               _formKey.currentState!.reset();
                            //             })
                            //           : ScaffoldMessenger.of(context)
                            //               .showSnackBar(
                            //               SnackBar(
                            //                 content: Text(
                            //                   "Fill Sample 2  ***  ${controller.fatMA2.text == "" ? "Fat" : controller.snfMA2.text == "" ? "SNF" : controller.clrMA2.text == "" ? "CLR" : "Form"}  ***",
                            //                 ),
                            //                 behavior: SnackBarBehavior
                            //                     .floating, // Optional: Makes it floating
                            //                 duration: Duration(
                            //                     seconds:
                            //                         2), // Optional: Adjust duration
                            //                 backgroundColor:
                            //                     Colors.red, // Change to any color
                            //               ),
                            //             );
                            //     } else {
                            //       ScaffoldMessenger.of(context)
                            //           .showSnackBar(SnackBar(
                            //         content: Text(
                            //           "Already Tested",
                            //         ),
                            //         behavior: SnackBarBehavior
                            //             .floating, // Optional: Makes it floating
                            //         duration: Duration(
                            //             seconds: 2), // Optional: Adjust duration
                            //         backgroundColor:
                            //             Colors.green, // Change to any color
                            //       ));
                            //     }
                            //   },
                            //   child: Text('Save(F8)',
                            //       style: TextStyle(
                            //           fontSize: 17, color: CustomColors.bgColor)),
                            // ),
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                padding: EdgeInsets.symmetric(
                                  horizontal: Get.width * 0.01,
                                  vertical: Get.height * 0.01,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                backgroundColor: CustomColors.appGreenButtomColor,
                              ),
                              onPressed: () {
                                // Validate form fields first
                                if (controller.fatMA2.text.isNotEmpty &&
                                    controller.snfMA2.text.isNotEmpty &&
                                    controller.clrMA2.text.isNotEmpty) {

                                  // Check if there are untested even samples
                                  if (controller.hasUntestedEvenSamples()) {
                                    // Update even-numbered samples
                                    controller.updateEvenSamples().then((_) {
                                      _formKey.currentState?.reset();
                                    });
                                  } else {
                                    // No untested even samples available
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text("No untested even-numbered samples available"),
                                        behavior: SnackBarBehavior.floating,
                                        duration: Duration(seconds: 2),
                                        backgroundColor: Colors.orange,
                                      ),
                                    );
                                  }
                                } else {
                                  // Show validation error
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(
                                        "Fill Sample 2  ***  ${controller.fatMA2.text.isEmpty ? "Fat" : controller.snfMA2.text.isEmpty ? "SNF" : controller.clrMA2.text.isEmpty ? "CLR" : "Form"}  ***",
                                      ),
                                      behavior: SnackBarBehavior.floating,
                                      duration: Duration(seconds: 2),
                                      backgroundColor: Colors.red,
                                    ),
                                  );
                                }
                              },
                              child: Text('Save(F8)',
                                  style: TextStyle(fontSize: 17, color: CustomColors.bgColor)),
                            ),
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                padding: EdgeInsets.symmetric(
                                  horizontal: Get.width * 0.01,
                                  vertical: Get.height * 0.01,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                backgroundColor: CustomColors.appRedButtomColor, // Different color for skip
                              ),
                              onPressed: () {
                                // Check if there are untested even samples
                                if (controller.hasUntestedEvenSamples()) {
                                  // Skip even-numbered samples with default values
                                  controller.skipEvenSamples().then((_) {
                                    _formKey.currentState?.reset();
                                  });
                                } else {
                                  // No untested even samples available
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text("No untested even-numbered samples available"),
                                      behavior: SnackBarBehavior.floating,
                                      duration: Duration(seconds: 2),
                                      backgroundColor: CustomColors.appRedButtomColor,
                                    ),
                                  );
                                }
                              },
                              child: Text('Skip (F4)',
                                  style: TextStyle(fontSize: 17, color: CustomColors.bgColor)),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: Get.height * 0.01),
                  Text('Press F3,F4 for sample skip',
                      style:
                          TextStyle(fontSize: 17, fontWeight: FontWeight.w800)),
                  SizedBox(height: Get.height * 0.01),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPortraitLayout(double padding) {
    return SingleChildScrollView(
      child: Column(
        children: [
          controller.isForm1Visible.value
              ? buildFirstForm()
              : buildSecondForm(),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: SingleChildScrollView(
              scrollDirection: Axis.vertical,
              child: buildDataTable(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLandscapeLayout(double padding) {
    return SingleChildScrollView(
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Container(
                  //color:Colors.red,
                  width: Get.width * .4,
                  child: Column(
                    children: [
                      controller.isForm1Visible.value
                          ? buildFirstForm()
                          : buildSecondForm(),
                      // SizedBox(height: Get.width * 0.01),

                      // SizedBox(height: Get.width * 0.01),

                      SizedBox(height: Get.width * 0.01),
                      // _buildButtons(),
                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: buildDataTable(),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),

          // Making Data Table more adaptable in Landscape
        ],
      ),
    );
  }

  Widget buildDataTable() {
    return Obx(() => SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: DataTable(
          headingRowColor: WidgetStateProperty.all(CustomColors.appColor),
          headingTextStyle: const TextStyle(
              color: Colors.white, fontWeight: FontWeight.bold),
          // columnSpacing: 12,
          // dataRowMinHeight: 20,
          // dataRowMaxHeight: 40,
          // headingRowHeight: 33,
          columns: const [
            DataColumn(label: Text('Sample No.')),
            DataColumn(label: Text('Tested')),
            DataColumn(label: Text('Fat %')),
            DataColumn(label: Text('Snf %')),
            DataColumn(label: Text('Clr %')),
          ],
          rows: List.generate(controller.labFatSnfDBData.length, (index) {
            final data = controller.labFatSnfDBData[index];
            final isGrey = index % 2 == 0;
            return DataRow(
              color: WidgetStateProperty.all(
                  isGrey ? Colors.white : Colors.grey[200]),
              cells: [
                DataCell(Center(child: Text("${data["sampleId"]}"))),
                DataCell(Center(child: Text("${data["isTested"]}"))),
                DataCell(Center(
                    child: Text("${data['fat'] == "" ? 0.0 : data['fat']}"))),
                DataCell(Center(
                    child: Text("${data['snf'] == "" ? 0.0 : data['snf']}"))),
                DataCell(Center(
                    child: Text("${data['lr'] == "" ? 0.0 : data['lr']}"))),
              ],
            );
          }),
        )));
  }
}