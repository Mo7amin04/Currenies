import 'package:flutter/material.dart';

// class CurrencyGridScreen extends StatelessWidget {
//   final List<Map<String, dynamic>> moneyList = List.generate(15, (index) {
//     return {
//       "currency": "Currency $index",
//       "company": "Company $index",
//       "flag": "assets/us_flag.png",
//       "buy": (3.5 + index * 0.1).toStringAsFixed(2),
//       "sell": (3.6 + index * 0.1).toStringAsFixed(2),
//     };
//   });
//
//   final int tablesCount = 3; // عدد الجداول الأفقية
//
//   @override
//   Widget build(BuildContext context) {
//     // تقسيم القائمة إلى 3 جداول فرعية
//     List<List<Map<String, dynamic>>> tables = List.generate(
//       tablesCount,
//           (i) => moneyList
//           .where((_, index) {
//             return index % tablesCount == i;
//           } as bool Function(Object element))
//           .toList(),
//     );
//
//     return Scaffold(
//       appBar: AppBar(title: Text("Currency Exchange Rates")),
//       body: Padding(
//         padding: const EdgeInsets.all(10.0),
//         child: Row(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: tables.map((table) => Expanded(child: buildTable(table))).toList(),
//         ),
//       ),
//     );
//   }
//
//   // 🔹 دالة لإنشاء جدول منفصل
//   Widget buildTable(List<Map<String, dynamic>> dataList) {
//     return Column(
//       children: [
//         // ترويسة الجدول
//         Container(
//           height: 40,
//           color: Colors.grey[400],
//           child: Row(
//             children: [
//               _buildHeaderCell("Country"),
//               _buildHeaderCell("Buy Rate"),
//               _buildHeaderCell("Sell Rate"),
//             ],
//           ),
//         ),
//         SizedBox(height: 10),
//         // GridView لعرض البيانات
//         Expanded(
//           child: GridView.builder(
//             gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//               crossAxisCount: 3, // 3 أعمدة لكل جدول (دولة - شراء - بيع)
//               childAspectRatio: 3, // التحكم بنسبة عرض وارتفاع الخلايا
//               crossAxisSpacing: 5,
//               mainAxisSpacing: 5,
//             ),
//             itemCount: dataList.length * 3, // لكل عملة 3 خلايا
//             itemBuilder: (context, index) {
//               int rowIndex = index ~/ 3; // تحديد الصف الحالي
//               int columnIndex = index % 3; // تحديد العمود الحالي
//               var data = dataList[rowIndex];
//
//               // عرض المعلومات حسب العمود
//               if (columnIndex == 0) {
//                 return _buildCountryCell(data);
//               } else if (columnIndex == 1) {
//                 return _buildRateCell(data["buy"]);
//               } else {
//                 return _buildRateCell(data["sell"]);
//               }
//             },
//           ),
//         ),
//       ],
//     );
//   }
//
//   // 🔹 عنصر ترويسة (Header Cell)
//   Widget _buildHeaderCell(String title) {
//     return Expanded(
//       child: Container(
//         alignment: Alignment.center,
//         decoration: BoxDecoration(
//           border: Border.all(color: Colors.black),
//         ),
//         child: Text(
//           title,
//           style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
//         ),
//       ),
//     );
//   }
//
//   // 🔹 خلية تحتوي على بيانات الدولة
//   Widget _buildCountryCell(Map<String, dynamic> data) {
//     return Container(
//       padding: EdgeInsets.all(8),
//       decoration: BoxDecoration(
//         border: Border.all(color: Colors.grey),
//       ),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//         children: [
//           Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               Text(
//                 data["currency"],
//                 style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
//               ),
//               Text(
//                 data["company"],
//                 style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
//               ),
//             ],
//           ),
//           Image.asset(
//             data["flag"],
//             width: 50,
//             height: 30,
//             fit: BoxFit.cover,
//           ),
//         ],
//       ),
//     );
//   }
//
//   // 🔹 خلية تحتوي على سعر الشراء أو البيع
//   Widget _buildRateCell(dynamic rate) {
//     return Container(
//       decoration: BoxDecoration(
//         border: Border.all(color: Colors.grey),
//       ),
//       alignment: Alignment.center,
//       child: Text(
//         "$rate",
//         style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
//       ),
//     );
//   }
// }
