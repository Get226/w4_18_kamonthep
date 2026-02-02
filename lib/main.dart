import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'firebase_options.dart';
import 'package:firebase_core/firebase_core.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Add Snack'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final _snackNameCtrl = TextEditingController();
  final _snackTypeCtrl = TextEditingController();
  final _snackPriceCtrl = TextEditingController();

  void addsnack() async {
    String _name = _snackNameCtrl.text;
    String _price = _snackPriceCtrl.text;
    String _type = _snackTypeCtrl.text;
    print("test111188844 : $_name ! $_type ! $_price");

    try {
      await FirebaseFirestore.instance.collection("snacks").add({
        "snackname": _name,
        "snacktype": _type,
        "snackPrice": _price,
      });

      _snackPriceCtrl.clear();
      _snackTypeCtrl.clear();
      _snackNameCtrl.clear();
    } catch (e) {
      print("error :  $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.lightBlue,
      appBar: AppBar(
        backgroundColor: Colors.indigo,
        title: Text(widget.title),
      ),
      body: Center(
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.all(10),
              child: TextField(
                decoration: InputDecoration(
                  labelText: "ชื่อ",labelStyle: TextStyle(fontSize: 12),
                  fillColor: Colors.grey[50],
                  filled: true,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                controller: _snackNameCtrl,
              ),
            ),
            Container(
              padding: EdgeInsets.all(10),
              child: TextField(
                decoration: InputDecoration(
                  labelText: "ประเภท",labelStyle: TextStyle(fontSize: 12),
                  fillColor: Colors.grey[50],
                  filled: true,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                controller: _snackTypeCtrl,
              ),
            ),
            Container(
              padding: EdgeInsets.all(10),
              child: TextField(
              decoration: InputDecoration(
                labelText: "ราคา",labelStyle: TextStyle(fontSize: 12),
                fillColor: Colors.grey[50],
                filled: true,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              controller: _snackPriceCtrl,
            ),),
            Container(
             width: 400,

              child: ElevatedButton(onPressed: () => addsnack(),style: ElevatedButton.styleFrom(backgroundColor: Colors.blueAccent,foregroundColor: Colors.white), child: Text("บันทึก")),),

            Expanded(
              child: StreamBuilder(
                stream: FirebaseFirestore.instance
                    .collection("snacks")
                    .snapshots(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return Center(child: CircularProgressIndicator());
                  }
                  if (snapshot.hasError) {
                    return Center(child: Text(snapshot.error.toString()));
                  }

                  final doc = snapshot.data!.docs;

                  return GridView.builder(
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 10,
                      mainAxisSpacing: 10,
                    ),
                    itemCount: doc.length,
                    itemBuilder: (context, index) {
                      final snacks = doc[index];
                      final s = snacks.data();

                      return InkWell(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => SnackDetailPage(snack: s),
                            ),
                          );
                        },
                        child: Card(child: Text(s['snackname'])),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class SnackDetailPage extends StatelessWidget {
  final snack;
  const SnackDetailPage({super.key, required this.snack});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.cyan,
      appBar: AppBar(title: Text("รายละเอียดขนม"),backgroundColor: Colors.blueAccent,),
      body: Center(
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.all(10),
              child: Text(snack['snackname'],style: TextStyle(fontSize: 50),),),
            Container(
              padding: EdgeInsets.all(10),child:Text(snack['snacktype'],style: TextStyle(fontSize: 50),), ),
            Container(padding: EdgeInsets.all(10),child:Text(snack['snackPrice'],style: TextStyle(fontSize: 50),), ),

          ],
        ),
      ),
    );
  }
}
