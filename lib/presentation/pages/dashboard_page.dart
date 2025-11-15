import 'transaction_detail_page.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/escrow_provider.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard - TEST'),
        backgroundColor: Colors.green, // Different color to confirm it loads
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.dashboard,
              size: 80,
              color: Colors.green,
            ),
            const SizedBox(height: 20),
            const Text(
              'DASHBOARD LOADED!',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.green,
              ),
            ),
            const SizedBox(height: 20),
            Consumer<EscrowProvider>(
              builder: (context, provider, child) {
                final user = provider.currentUser;
                return Column(
                  children: [
                    Text('User: ${user?.name ?? "No user"}'),
                    Text('Email: ${user?.email ?? "No email"}'),
                  ],
                );
              },
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('Go Back to Login'),
            ),
          ],
        ),
      ),
    );
  }
}