import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(home: NumberScreen()));
}

class MyApp extends StatelessWidget {
  // inisialisasi
  final int year;
  final String name;

  // constraktor (tempat untuk menerima data)
  MyApp({required this.year, required this.name});

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.amber, title: Text("Pertemuan4")),
      body: Center(child: Text('$name, $year')),
    );
  }
}

class NumberScreen extends StatefulWidget {
  const NumberScreen({super.key});

  @override
  State<NumberScreen> createState() => _NumberScreenState();
}

class _NumberScreenState extends State<NumberScreen> {
  String name = 'produk 1';
  String photo = 'https://picsum.photos/seed/picsum/200/300';
  int qty = 0;
  int price = 2000;
  @override
  Widget build(BuildContext context) {
    int totalPrice = qty * price;
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.amber, title: Text("Pertemuan4")),
      body: Column(
        children: [
          Card(
            child: Padding(
              padding: EdgeInsets.all(10),
              child: Row(
                children: [
                  Expanded(
                    flex: 20,
                    child: Column(
                      crossAxisAlignment: .start,
                      children: [
                        Text(name, style: TextStyle(fontWeight: .bold)),
                        Image.network(
                          photo,
                          height: 100,
                          width: 100,
                          fit: BoxFit.cover,
                        ),
                        Text("Rp $price"),
                        Text("Rp $totalPrice"),
                      ],
                    ),
                  ),
                  Expanded(
                    flex: 6,
                    child: Row(
                      children: [
                        IconButton(
                          onPressed: () {
                            if (qty > 0) {
                              setState(() {
                                qty--;
                              });
                            }
                          },
                          icon: Icon(Icons.remove),
                        ),

                        Text(qty.toString()),
                        IconButton(
                          onPressed: () {
                            setState(() {
                              qty++;
                            });
                          },
                          icon: Icon(Icons.add),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}