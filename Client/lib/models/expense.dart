import 'package:flutter/material.dart';

enum ExpenseCategory {
  food(Icons.restaurant, Colors.orange),
  travel(Icons.flight, Colors.blue),
  shopping(Icons.shopping_bag, Colors.purple),
  others(Icons.more_horiz, Colors.grey);

  final IconData icon;
  final Color color;
  const ExpenseCategory(this.icon, this.color);

  static ExpenseCategory fromString(String category) {
    return ExpenseCategory.values.firstWhere(
      (e) => e.name.toLowerCase() == category.toLowerCase(),
      orElse: () => ExpenseCategory.others,
    );
  }
}

class Expense {
  final String id;
  final String title;
  final double amount;
  final DateTime date;
  final ExpenseCategory category;
  final String? description;

  Expense({
    required this.id,
    required this.title,
    required this.amount,
    required this.date,
    required this.category,
    this.description,
  });

  factory Expense.fromJson(Map<String, dynamic> json) {
    return Expense(
      id: json['_id'] ?? '',
      title: json['title'] ?? '',
      amount: (json['amount'] as num?)?.toDouble() ?? 0.0,
      date: json['date'] != null ? DateTime.parse(json['date']) : DateTime.now(),
      category: ExpenseCategory.fromString(json['category'] ?? 'others'),
      description: json['description'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'amount': amount,
      'category': category.name[0].toUpperCase() + category.name.substring(1),
      'date': date.toIso8601String(),
      'description': description,
    };
  }
}
