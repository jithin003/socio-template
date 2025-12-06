import 'dart:async';
import '../models/post_model.dart';
import '../models/product_model.dart';
import '../models/real_estate_model.dart';
import '../models/crm_models.dart';

class DummyService {
  Future<List<PostModel>> getPosts() async {
    await Future.delayed(const Duration(milliseconds: 800));
    return List.generate(10, (index) => PostModel(
      id: 'post_$index',
      userName: 'User ${index + 1}',
      userAvatar: 'https://i.pravatar.cc/150?u=$index',
      content: 'This is a sample post content for item $index. #flutter #template',
      imageUrl: index % 2 == 0 ? 'https://picsum.photos/seed/$index/500/300' : null,
      likes: index * 12,
      comments: index * 2,
      timestamp: DateTime.now().subtract(Duration(minutes: index * 15)),
    ));
  }

  Future<List<ProductModel>> getProducts() async {
    await Future.delayed(const Duration(milliseconds: 800));
    return List.generate(10, (index) => ProductModel(
      id: 'prod_$index',
      name: 'Product Item ${index + 1}',
      description: 'High quality product capable of doing amazing things.',
      price: (index + 1) * 25.0,
      imageUrl: 'https://picsum.photos/seed/prod$index/300/300',
      rating: 4.5,
    ));
  }
  
  Future<List<RealEstateModel>> getProperties() async {
    await Future.delayed(const Duration(milliseconds: 800));
    return List.generate(8, (index) => RealEstateModel(
      id: 'prop_$index',
      title: 'Modern House ${index + 1}',
      location: 'Beverly Hills, CA',
      price: (index + 5) * 100000.0,
      imageUrl: 'https://picsum.photos/seed/house$index/600/400',
      beds: (index % 3) + 2,
      baths: (index % 2) + 1,
      areaSqFt: 1500 + (index * 200),
    ));
  }

  // CRM Mocks
  Future<List<LeadModel>> getLeads() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return List.generate(10, (index) => LeadModel(
      id: 'lead_$index',
      name: 'Lead Person $index',
      email: 'lead$index@example.com',
      phone: '555-010$index',
      status: ['New', 'Contacted', 'Qualified'][index % 3],
      budget: 500000.0 + (index * 50000),
      lastActive: DateTime.now().subtract(Duration(days: index)),
    ));
  }

  Future<List<TaskModel>> getTasks() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return List.generate(5, (index) => TaskModel(
      id: 'task_$index',
      title: 'Follow up with Lead $index',
      description: 'Discuss property preferences and budget.',
      dueDate: DateTime.now().add(Duration(days: index)),
      type: ['Call', 'Email', 'Meeting'][index % 3],
      isCompleted: index == 0,
    ));
  }

  Future<List<ContactModel>> getContacts() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return List.generate(8, (index) => ContactModel(
      id: 'contact_$index',
      name: 'Contact Name $index',
      role: ['Buyer', 'Seller', 'Vendor'][index % 3],
      phone: '555-020$index',
      email: 'contact$index@example.com',
      company: 'Company $index',
    ));
  }
}
