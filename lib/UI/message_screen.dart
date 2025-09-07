import 'package:flutter/material.dart';

class MessageScreen extends StatelessWidget {
  final String appBarTitle;
  final String messageTitle;
  final String messageBody;

  const MessageScreen({
    Key? key,
    required this.appBarTitle,
    required this.messageTitle,
    required this.messageBody,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: Text(appBarTitle,style: TextStyle(color: Colors.white),),
        centerTitle: true,
        elevation: 2,
        backgroundColor: Colors.deepPurple,
      ),
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(20),
          child: Card(
            elevation: 8,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: Padding(
              padding:  EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                     Icon(Icons.notifications,
                          size: 28, color: Colors.deepPurple),
                       SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          messageTitle,
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                      ),
                    ],
                  ),
                 Divider(height: 30, thickness: 1),
                  Text(
                    messageBody,
                    style: TextStyle(
                      fontSize: 18,
                      height: 1.5,
                      color: Colors.black54,
                    ),
                  ),
                   SizedBox(height: 20),
                  Align(
                    alignment: Alignment.centerRight,
                    child: ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.deepPurple,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 20, vertical: 12),
                      ),
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.arrow_back,color: Colors.white,),
                      label: const Text("Back",style: TextStyle(color: Colors.white),),
                    ),
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
