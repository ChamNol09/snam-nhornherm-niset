// lib/models/mock_data.dart

const String baseImageUrl = 'https://picsum.photos/id/';

final List<Map<String, dynamic>> mockListings = [
  {
    'id': '1',
    'title': 'បន្ទប់ជួលទំនើប តែកែវ',
    'location': 'ទឹកល្អក់ ២, ទួលគោក',
    'price': 85,
    'currency': '\$',
    'period': '/ខែ',
    'image': 'https://images.unsplash.com/photo-1522708323590-d24dbb6b0267?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80',
    'rating': 4.8,
    'reviewsCount': 52,
    'distance': '500m ពី RUPP',
    'amenities': ['Wi-Fi', 'ម៉ាស៊ីនត្រជាក់', 'ចំណតម៉ូតូ', 'បន្ទប់ទឹកក្នុង'],
    'status': 'available',
    'type': 'room',
    'ownerId': 'owner1',
  },
  {
    'id': '2',
    'title': 'ខុនដូនីស្សិត VIP',
    'location': 'សង្កាត់បឹងកក់ ១',
    'price': 120,
    'currency': '\$',
    'period': '/ខែ',
    'image': 'https://images.unsplash.com/photo-1598928506311-c55ded91a20c?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80',
    'rating': 5.0,
    'reviewsCount': 28,
    'distance': '1.2km ពី IFL',
    'amenities': ['Wi-Fi', 'ម៉ាស៊ីនត្រជាក់', 'គ្រឿងសង្ហារឹមពេញ', 'សុវត្ថិភាព 24h'],
    'status': 'available',
    'type': 'condo',
    'ownerId': 'owner1',
  },
  {
    'id': '3',
    'title': 'ផ្ទះជួលសាមគ្គី',
    'location': 'ទឹកល្អក់ ៣',
    'price': 60,
    'currency': '\$',
    'period': '/ខែ',
    'image': 'https://images.unsplash.com/photo-1555854877-bab0e564b8d5?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80',
    'rating': 4.5,
    'reviewsCount': 41,
    'distance': '800m ពី RUPP',
    'amenities': ['Wi-Fi', 'ចំណតម៉ូតូ', 'ផ្ទះបាយរួម'],
    'status': 'available',
    'type': 'house',
    'ownerId': 'owner2',
  },
];

final List<Map<String, dynamic>> mockUsers = [
  {
    'id': 'user1',
    'name': 'សុខ វិសាល',
    'role': 'student',
    'avatar': 'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?ixlib=rb-1.2.1&auto=format&fit=facearea&facepad=2&w=256&h=256&q=80',
    'university': 'RUPP',
    'phone': '012 345 678',
  },
  {
    'id': 'owner1',
    'name': 'ពូ សុខា',
    'role': 'landlord',
    'avatar': 'https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?ixlib=rb-1.2.1&auto=format&fit=facearea&facepad=2&w=256&h=256&q=80',
    'verified': true,
  },
];

final List<Map<String, dynamic>> mockBookingRequests = [
  {
    'id': 'req1',
    'userId': 'user1',
    'userName': 'កញ្ញា រតនា',
    'userAvatar': 'https://randomuser.me/api/portraits/women/44.jpg',
    'listingId': '1',
    'listingTitle': 'បន្ទប់ជួលទំនើប តែកែវ',
    'type': 'viewing',
    'date': '2024-01-14',
    'time': '17:00',
    'message': 'សួស្តីបង! ខ្ញុំចាប់អារម្មណ៍បន្ទប់នេះ...',
    'status': 'pending',
    'timestamp': '10 នាទីមុន',
  },
  {
    'id': 'req2',
    'userId': 'user2',
    'userName': 'តារា វិបុល',
    'userAvatar': 'https://randomuser.me/api/portraits/men/32.jpg',
    'listingId': '2',
    'listingTitle': 'ខុនដូនីស្សិត VIP',
    'type': 'booking',
    'date': '2024-01-15',
    'time': '10:00',
    'message': 'ខ្ញុំចង់កក់ទុក ១ ខែសិន...',
    'status': 'pending',
    'timestamp': '1 ម៉ោងមុន',
  },
];

final List<Map<String, dynamic>> mockChats = [
  {
    'id': 'chat1',
    'otherUserId': 'owner1',
    'otherUserName': 'ពូ សុខា',
    'otherUserAvatar': 'https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?ixlib=rb-1.2.1&auto=format&fit=facearea&facepad=2&w=256&h=256&q=80',
    'lastMessage': 'ប្អូនអាចមកមើលបន្ទប់បាននៅល្ងាចនេះ...',
    'timestamp': '10:30 ព្រឹក',
    'unreadCount': 2,
    'isOnline': true,
  },
  {
    'id': 'chat2',
    'otherUserId': 'user3',
    'otherUserName': 'មីង ធីតា',
    'otherUserAvatar': 'https://images.unsplash.com/photo-1544005313-94ddf0286df2?ixlib=rb-1.2.1&auto=format&fit=facearea&facepad=2&w=256&h=256&q=80',
    'lastMessage': 'អរគុណច្រើនក្មួយ',
    'timestamp': 'ម្សិលមិញ',
    'unreadCount': 0,
    'isOnline': false,
  },
];

final List<Map<String, dynamic>> mockMessages = [
  {
    'id': 'msg1',
    'chatId': 'chat1',
    'senderId': 'owner1',
    'text': 'សួស្តីក្មួយ! តើក្មួយចង់មកមើលបន្ទប់ម៉ោងប៉ុន្មានដែរ?',
    'timestamp': '09:15 ព្រឹក',
    'isMine': false,
  },
  {
    'id': 'msg2',
    'chatId': 'chat1',
    'senderId': 'user1',
    'text': 'បាទពូ ខ្ញុំទំនេរនៅម៉ោង ៥ ល្ងាច។',
    'timestamp': '09:20 ព្រឹក',
    'isMine': true,
  },
];

final List<Map<String, dynamic>> mockNotifications = [
  {
    'id': 'notif1',
    'title': 'សំណើត្រូវបានទទួលយក',
    'body': 'ម្ចាស់ផ្ទះ "ពូ សុខា" បានយល់ព្រមសំណើសុំមើលបន្ទប់របស់អ្នកហើយ។',
    'time': '10 នាទីមុន',
    'type': 'booking',
    'read': false,
  },
];

final List<String> mockAmenities = [
  'Wi-Fi',
  'ម៉ាស៊ីនត្រជាក់',
  'ចំណតម៉ូតូ',
  'បន្ទប់ទឹកក្នុង',
  'ផ្ទះបាយ',
  'សុវត្ថិភាព 24h',
];

final List<Map<String, dynamic>> mockReviews = [
  {
    'id': 'rev1',
    'userName': 'ចរិយា',
    'avatar': 'https://randomuser.me/api/portraits/women/65.jpg',
    'rating': 5,
    'text': 'បន្ទប់ស្អាតដូចក្នុងរូប។ ម្ចាស់ផ្ទះរួសរាយរាក់ទាក់។',
    'time': '2 ថ្ងៃមុន',
  },
];

final List<Map<String, dynamic>> mockFavorites = [
  {
    'id': 'fav1',
    'listingId': '1',
    'title': 'បន្ទប់ជួលទំនើប តែកែវ',
    'price': 85,
    'image': 'https://images.unsplash.com/photo-1522708323590-d24dbb6b0267?ixlib=rb-4.0.3&auto=format&fit=crop&w=400&q=80',
  },
];