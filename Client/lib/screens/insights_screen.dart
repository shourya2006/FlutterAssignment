import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../models/expense.dart';

class InsightsScreen extends StatefulWidget {
  const InsightsScreen({super.key});

  @override
  State<InsightsScreen> createState() => _InsightsScreenState();
}

class _InsightsScreenState extends State<InsightsScreen> {
  late Future<Map<String, dynamic>> _insightsFuture;

  static const String apiUrl = 'http://10.0.2.2:5001/api/expense/insights';

  @override
  void initState() {
    super.initState();
    _fetchInsightsLocally();
  }

  void _fetchInsightsLocally() {
    setState(() {
      _insightsFuture = _getInsightsFromServer();
    });
  }

  Future<Map<String, dynamic>> _getInsightsFromServer() async {
    try {
      final response = await http.get(Uri.parse(apiUrl));
      if (response.statusCode == 200) {
        return json.decode(response.body);
      } else {
        throw Exception('Server Error: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Could not fetch insights. Is the server on?');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Insights'),
        actions: [
          IconButton(icon: const Icon(Icons.refresh), onPressed: _fetchInsightsLocally),
        ],
      ),
      body: FutureBuilder<Map<String, dynamic>>(
        future: _insightsFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text(snapshot.error.toString()));
          }

          final data = snapshot.data!;
          final double totalSpend = (data['totalSpend'] as num).toDouble();
          final List categoryWise = data['categoryWise'];
          final List insights = data['insights'];

          return SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Card(
                  color: Colors.blue.shade50,
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      children: [
                        const Text('Total Budget Spent', style: TextStyle(fontSize: 16)),
                        const SizedBox(height: 8),
                        Text('\$${totalSpend.toStringAsFixed(2)}', 
                          style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.blue)),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 32),
                
                if (insights.isNotEmpty) ...[
                  const Text('Smart Tips', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 12),
                  ...insights.map((msg) => ListTile(
                    leading: const Icon(Icons.tips_and_updates, color: Colors.orange),
                    title: Text(msg),
                  )),
                  const SizedBox(height: 24),
                ],

                const Text('Where it goes...', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                const SizedBox(height: 16),
                ...categoryWise.map((entry) {
                  final category = ExpenseCategory.fromString(entry['_id']);
                  final double amount = (entry['total'] as num).toDouble();
                  final double percentage = totalSpend > 0 ? amount / totalSpend : 0.0;

                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(category.name.toUpperCase(), style: const TextStyle(fontWeight: FontWeight.bold)),
                            Text('\$${amount.toStringAsFixed(2)} (${(percentage * 100).toStringAsFixed(0)}%)'),
                          ],
                        ),
                        const SizedBox(height: 8),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: LinearProgressIndicator(
                            value: percentage,
                            minHeight: 8,
                            backgroundColor: Colors.grey.shade200,
                            color: category.color,
                          ),
                        ),
                      ],
                    ),
                  );
                }),
              ],
            ),
          );
        },
      ),
    );
  }
}
