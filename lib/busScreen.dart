// Example in a StatefulWidget
import 'package:flutter/material.dart';
import 'package:retrofitdemo/busModel.dart';
import 'package:retrofitdemo/busRepo.dart';
import 'dart:convert';

class BusPage extends StatefulWidget {
  @override
  _BusPageState createState() => _BusPageState();
}

class _BusPageState extends State<BusPage> {
  final BusRepo _busRepository = BusRepo();
  late Future<dynamic> _busFuture;

  @override
  void initState() {
    super.initState();
    _busFuture = _busRepository.fetchUsers();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Buses')),
      body: FutureBuilder<dynamic>(
        future: _busFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          } else if (snapshot.hasData) {
            return ListView.builder(
              itemCount: snapshot.data!.length,
              itemBuilder: (context, index) {
                print("YE: ${snapshot.data![index]}");
                final user = BusModel.fromJson(snapshot.data![index]);
                return ListTile(
                  title: Text(user.numberPlate!),
                  subtitle: Text(user.name!),
                  trailing: IconButton(onPressed: ()async{
                    await _busRepository.deleteBus(id: user.id!);
                  }, icon: Icon(Icons.delete)),
                );
              },
            );
          }
          return Center(child: Text('No users found.'));
        },
      ),
    );
  }
}