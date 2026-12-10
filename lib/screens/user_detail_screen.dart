import 'package:flutter/material.dart';
import '../models/user.dart';

class UserDetailScreen extends StatelessWidget {
  final User user;

  const UserDetailScreen({
    super.key,
    required this.user,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail User'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            user.name,
            style: Theme.of(context).textTheme.titleLarge,
          ),
          ListTile(
            title: const Text('Email'),
            subtitle: Text(user.email),
          ),
          ListTile(
            title: const Text('Alamat'),
            subtitle: Text(
              '${user.address.street}, ${user.address.suite}, '
              '${user.address.city}, ${user.address.zipcode}',
            ),
          ),
          ListTile(
            title: const Text('Geo'),
            subtitle: Text(
              'Latitude: ${user.address.geo.lat}\n'
              'Longitude: ${user.address.geo.lng}',
            ),
          ),
          ListTile(
            title: const Text('Perusahaan'),
            subtitle: Text(user.company.name),
          ),
        ],
      ),
    );
  }
}
