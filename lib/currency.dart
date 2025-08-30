import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class CurrencyPage extends StatelessWidget {
  final String uId;

  CurrencyPage({super.key, required this.uId});

  final FirebaseFirestore firestore = FirebaseFirestore.instance;

  String formatDate(Timestamp timestamp, String a) {
    DateTime date = timestamp.toDate();

    Map<String, String> arabicDays = {
      "Saturday": "السبت",
      "Sunday": "الأحد",
      "Monday": "الإثنين",
      "Tuesday": "الثلاثاء",
      "Wednesday": "الأربعاء",
      "Thursday": "الخميس",
      "Friday": "الجمعة",
    };

    // استخراج اليوم بالإنجليزية ثم استبداله بالعربية
    String englishDay = DateFormat('EEEE').format(date);
    String arabicDay = arabicDays[englishDay] ?? englishDay;

    // تنسيق التاريخ والوقت
    String formattedDate = a != "a"
        ? DateFormat('dd/MM/yyyy - HH:mm').format(date)
        : DateFormat('dd/MM/yyyy - HH:mm a').format(date);

    return "$formattedDate, $arabicDay";
  }

  double fontSize = 16; // الحجم الافتراضي

  @override
  Widget build(BuildContext context) {
    return Scaffold(backgroundColor:Colors.white ,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(60.0),
        child: StreamBuilder<DocumentSnapshot>(
          stream: firestore.collection('Companies').doc(uId).snapshots(),
          builder: (context, snapshot) {
            String title = "تحميل...";
            Color backgroundColor = Colors.green; // اللون الافتراضي

            if (snapshot.hasError) {
              title = "خطأ!";
            } else if (snapshot.hasData && snapshot.data!.exists) {
              title = snapshot.data!.get("name") ?? "لم يتم تحديد اسم";
              backgroundColor =
                  Color(int.parse(snapshot.data!.get("color") ?? "0xFF4CAF50"));
            }
            String logo = "flags/ly.png";

            if (snapshot.hasError) {
              logo = "flags/ly.png";
            } else if (snapshot.hasData && snapshot.data!.exists) {
              logo = snapshot.data!.get("logo") ?? "flags/ly.png";
            }

            if (snapshot.hasData && snapshot.data!.exists) {
              fontSize = (snapshot.data!.get("fontSize") ?? 16).toDouble();
              //fontSize=fontSize;
            }

            return AppBar(
              title: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(title, style: TextStyle(color: Colors.white)),
              ),
              leading: logo == ""
                  ? Padding(
                    padding: const EdgeInsets.only(left: 12.0),
                    child: Image.asset("flags/ly.png"),
                  )
                  : Image.network(logo),
              // Text(title, style: TextStyle(color: Colors.white)),
              actions: [
                if (snapshot.data!.get("lastUpdate") != null)
                  snapshot.data!.get("is24Format") == true
                      ? Text(
                          formatDate(
                              snapshot.data!.get("lastUpdate") as Timestamp,
                              'b'),
                          style: TextStyle(color: Colors.white),
                        )
                      : Text(
                          formatDate(
                              snapshot.data!.get("lastUpdate") as Timestamp,
                              'a'),
                          style: TextStyle(color: Colors.white),
                        ),
                Padding(
                  padding: const EdgeInsets.only(right: 12.0),
                  child: Text(
                    "   : آخر تحديث",
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                        fontWeight: FontWeight.bold),
                  ),
                ),
              ],
              backgroundColor: backgroundColor,
            );
          },
        ),
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: firestore
            .collection('Companies')
            .doc(uId)
            .collection("money")
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text("Error: ${snapshot.error}"));
          } else if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return Center(child: Text("لا يوجد بيانات بعد ...."));
          }

          var moneyList = snapshot.data!.docs;

          return Padding(
            padding: const EdgeInsets.only(left: 10.0,top: 10,right: 10,bottom: 10),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    children: [
                      Container(
                        height: 40,
                        color: Colors.grey[400],
                        child: Row(
                          children: [
                            _buildHeaderCell("العملة"),
                            _buildHeaderCell("سعر البيع"),
                            _buildHeaderCell("سعر الشراء"),
                          ],
                        ),
                      ),
                      SizedBox(height: 10),
                      // GridView
                      Expanded(
                        child: GridView.builder(
                          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 3, // عدد الأعمدة (دولة - شراء - بيع)
                            childAspectRatio: 7, // التحكم بنسبة عرض وارتفاع الخلايا
                            crossAxisSpacing: 2,
                            mainAxisSpacing: 2,
                          ),
                          itemCount: moneyList.length * 3, // لكل عملة 3 خلايا
                          itemBuilder: (context, index) {
                            int rowIndex = index ~/ 3; // تحديد الصف الحالي
                            int columnIndex = index % 3; // تحديد العمود الحالي
                            var data = moneyList[rowIndex];

                            // عرض المعلومات حسب العمود
                            if (columnIndex == 0) {
                              return _buildCountryCell(data);
                            } else if (columnIndex == 1) {
                              return _buildRateCell(data["buy"]);
                            } else {
                              return _buildRateCell(data["sell"]);
                            }
                          },
                        ),
                      ),
                    ],
                  ),
                ),
                Container(width: 400,color: Colors.white,child: Center(child: Text("مساحة إعلانية rrrrr",
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),

          )),)
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildCountryCell(QueryDocumentSnapshot<Object?> data) {
    return Container(
      padding: EdgeInsets.all(8),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey),
      ),
      child: Expanded(
        child: Row(
          //  mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              data["country"],
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            Spacer(flex: 1,),
            Text(
              data["currency"],
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Spacer(),
            Image.asset(
              data["flag"],
              width: 50,
              height: 30,
              fit: BoxFit.fill,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeaderCell(String title) {
    return Expanded(
      child: Container(
        width: 300,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          border: Border.all(color: Colors.black),
        ),
        child: Text(
          title,
          style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }

  Widget _buildRateCell(dynamic rate) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey),
      ),
      alignment: Alignment.center,
      child: Text(
        "$rate",
        style: TextStyle(fontSize: fontSize, fontWeight: FontWeight.bold),
      ),
    );
  }
}
