import 'package:flutter/material.dart';
import 'package:belajar_flutter1/models/users_models.dart';

class UserDetailPage extends StatelessWidget {
  final Users user;

  const UserDetailPage({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: Text(user.name),
        centerTitle: true,
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Center(
            child: CircleAvatar(
              radius: 40,
              child: Text(
                user.name[0],
                style: const TextStyle(fontSize: 32),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Center(
            child: Text(
              user.name,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Center(
            child: Text(
              '@${user.username}',
              style: const TextStyle(color: Colors.white70),
            ),
          ),
          const SizedBox(height: 24),
          _section('Kontak', [
            _item(Icons.email, 'Email', user.email),
            _item(Icons.phone, 'Telepon', user.phone),
            _item(Icons.language, 'Website', user.website),
          ]),
          _section('Alamat', [
            _item(Icons.home, 'Jalan', '${user.address.street}, ${user.address.suite}'),
            _item(Icons.location_city, 'Kota', user.address.city),
            _item(Icons.markunread_mailbox, 'Kode Pos', user.address.zipcode),
            _item(Icons.map, 'Koordinat', '${user.address.geo.lat}, ${user.address.geo.lng}'),
          ]),
          _section('Perusahaan', [
            _item(Icons.business, 'Nama', user.company.name),
            _item(Icons.format_quote, 'Catchphrase', user.company.catchPhrase),
            _item(Icons.work, 'BS', user.company.bs),
          ]),
        ],
      ),
    );
  }

  Widget _section(String title, List<Widget> children) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Card(
        color: Colors.grey[900],
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const Divider(color: Colors.white24),
              ...children,
            ],
          ),
        ),
      ),
    );
  }

  Widget _item(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: Colors.white54, size: 20),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(color: Colors.white54, fontSize: 12),
                ),
                Text(
                  value,
                  style: const TextStyle(color: Colors.white),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}