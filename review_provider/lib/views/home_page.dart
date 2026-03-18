import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:review_provider/viewmodels/data_provider.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController textCntrl = TextEditingController();
  @override
  Widget build(BuildContext context) {
    final provider = context.watch<DataProvider>();
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.lightBlue,
        title: Text("Home Page"),
      ),
      body: Stack(
        children: [
          Column(
            children: [
              Padding(
                padding: EdgeInsets.all(16),
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: textCntrl,
                        decoration: InputDecoration(
                          border: OutlineInputBorder(),
                          labelText: "Type Something",
                        ),
                      ),
                    ),
                    SizedBox(width: 10),
                    ElevatedButton(
                      onPressed: () {
                        if (textCntrl.text.trim().isNotEmpty) {
                          provider.updateData(textCntrl.text);
                          textCntrl.clear();
                        }
                      },
                      child: Text("Save"),
                    ),
                  ],
                ),
              ),
              Consumer<DataProvider>(
                builder: (context, provider, _) {
                  return provider.data.isEmpty
                      ? Expanded(child: Center(child: Text("No Data Found")))
                      : Expanded(
                          child: ListView.builder(
                            itemCount: provider.data.length,
                            itemBuilder: (context, index) {
                              return Card(
                                margin: EdgeInsets.all(16),
                                child: ListTile(
                                  title: Text(provider.data[index]),
                                ),
                              );
                            },
                          ),
                        );
                },
              ),
            ],
          ),
          Consumer<DataProvider>(
            builder: (context, provider, _) {
              return provider.isLoading
                  ? Container(
                      color: Colors.black.withOpacity(0.2),
                      child: Center(child: CircularProgressIndicator()),
                    )
                  : SizedBox.shrink();
            },
          ),
        ],
      ),
    );
  }
}