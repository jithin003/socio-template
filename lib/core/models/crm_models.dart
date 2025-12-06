// Lead Model
class LeadModel {
  final String id;
  final String name;
  final String email;
  final String phone;
  final String status; // New, Contacted, Qualified, Lost, Closed
  final double budget;
  final DateTime lastActive;

  LeadModel({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.status,
    required this.budget,
    required this.lastActive,
  });
}

// Task/Activity Model
class TaskModel {
  final String id;
  final String title;
  final String description;
  final DateTime dueDate;
  final String type; // Call, Email, Meeting, Showing
  final bool isCompleted;

  TaskModel({
    required this.id,
    required this.title,
    required this.description,
    required this.dueDate,
    required this.type,
    this.isCompleted = false,
  });
}

// Contact Model
class ContactModel {
  final String id;
  final String name;
  final String role; // Buyer, Seller, Agent, Vendor
  final String phone;
  final String email;
  final String company;

  ContactModel({
    required this.id,
    required this.name,
    required this.role,
    required this.phone,
    required this.email,
    required this.company,
  });
}
