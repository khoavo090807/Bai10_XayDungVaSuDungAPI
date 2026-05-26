import 'package:flutter/material.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ColoredBox(
        color: Colors.lightBlue,
        child: SafeArea(
          child: Column(
            children: [
              const SizedBox(height: 8),
              const CircleAvatar(
                radius: 32,
                backgroundColor: Colors.white,
                child: Icon(Icons.account_circle, size: 48),
              ),
              const SizedBox(height: 8),
              const Text(
                'Vũ Văn Vinh',
                style: TextStyle(color: Colors.white, fontSize: 16),
              ),
              const Text(
                'vinhvv@huit.edu.vn',
                style: TextStyle(color: Colors.white70),
              ),
              const SizedBox(height: 12),
              ListTile(
                leading: const Icon(Icons.store, color: Colors.white),
                title: const Text('Cửa hàng',
                    style: TextStyle(color: Colors.white)),
                onTap: () {
                  Navigator.of(context).pop();
                  Navigator.of(context)
                      .pushNamedAndRemoveUntil('/shop', (r) => false);
                },
              ),
              ListTile(
                leading: const Icon(Icons.shopping_cart, color: Colors.white),
                title: const Text('Giỏ hàng',
                    style: TextStyle(color: Colors.white)),
                onTap: () {
                  Navigator.of(context).pop();
                  Navigator.of(context).pushNamed('/cart');
                },
              ),
              ListTile(
                leading: const Icon(Icons.logout, color: Colors.white),
                title:
                    const Text('Thoát', style: TextStyle(color: Colors.white)),
                onTap: () {
                  Navigator.of(context).pop();
                  Navigator.of(context)
                      .pushNamedAndRemoveUntil('/', (r) => false);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
