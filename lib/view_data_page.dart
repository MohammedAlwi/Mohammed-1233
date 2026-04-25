import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class ViewDataPage extends StatelessWidget {
  const ViewDataPage({super.key});

  @override
  Widget build(BuildContext context) {
    const Color goldColor = Color(0xFFD4AF37);
    const Color greenColor = Color(0xFF2E7D32);

    return Scaffold(
      appBar: AppBar(
        title: const Text('عرض البيانات من فايربيس'),
        centerTitle: true,
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection('users_data')
            .orderBy('timestamp', descending: true)
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return const Center(child: Text('حدث خطأ ما'));
          }

          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator(color: greenColor));
          }

          if (snapshot.data!.docs.isEmpty) {
            return const Center(
              child: Text(
                'لا توجد بيانات حالياً',
                style: TextStyle(fontSize: 18, color: Colors.grey),
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(10),
            itemCount: snapshot.data!.docs.length,
            itemBuilder: (context, index) {
              var data = snapshot.data!.docs[index].data() as Map<String, dynamic>;
              
              return Card(
                elevation: 4,
                margin: const EdgeInsets.symmetric(vertical: 8),
                shape: RoundedRectangleBorder(
                  side: const BorderSide(color: goldColor, width: 1),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: ListTile(
                  leading: const CircleAvatar(
                    backgroundColor: greenColor,
                    child: Icon(Icons.person, color: goldColor),
                  ),
                  title: Text(
                    data['name'] ?? 'بدون اسم',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: greenColor,
                    ),
                  ),
                  subtitle: Text(data['message'] ?? ''),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: goldColor),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
