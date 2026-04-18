import 'package:flutter/material.dart';

class GlycemieScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF1E1E2F),
      body: Center(
        child: Container(
          width: 350,
          padding: EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(30),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              // 🔵 Title
              Text(
                "Glucose Monitoring",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),

              SizedBox(height: 10),

              // 🔵 Button
              Container(
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.blue,
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Text(
                  "+ Add Glucose Entry",
                  style: TextStyle(color: Colors.white),
                ),
              ),

              SizedBox(height: 20),

              // 🔵 Segments
              Row(
                children: [
                  _segment("Daily", true),
                  _segment("Weekly", false),
                  _segment("Monthly", false),
                ],
              ),

              SizedBox(height: 20),

              // 🔵 Chart placeholder
              Container(
                height: 120,
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Center(child: Text("Chart")),
              ),

              SizedBox(height: 20),

              // 🔵 Stats
              Row(
                children: [
                  _statCard("Current", "110"),
                  _statCard("Average", "115"),
                  _statCard("Range", "95-145"),
                ],
              ),

              SizedBox(height: 20),

              // 🔵 Alert
              Container(
                padding: EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.orange[100],
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  children: [
                    Icon(Icons.warning, color: Colors.orange),
                    SizedBox(width: 10),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Trend Alert"),
                        Text("Likely spike in 3 hours"),
                      ],
                    )
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // 🔹 Segment Widget
  Widget _segment(String text, bool active) {
    return Container(
      margin: EdgeInsets.only(right: 8),
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: active ? Colors.white : Colors.grey[300],
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(text),
    );
  }

  // 🔹 Stat Card
  Widget _statCard(String title, String value) {
    return Expanded(
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 4),
        padding: EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Colors.grey[100],
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          children: [
            Text(title),
            SizedBox(height: 5),
            Text(
              value,
              style: TextStyle(fontSize: 18),
            ),
          ],
        ),
      ),
    );
  }
}