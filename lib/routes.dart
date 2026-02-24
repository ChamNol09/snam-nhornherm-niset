// lib/routes.dart
import 'package:flutter/material.dart';

import 'screens/splash_screen.dart';
import 'screens/login_screen.dart';
import 'screens/register_screen.dart';
import 'screens/choose_role_screen.dart';
import 'screens/otp_verification_screen.dart';
import 'screens/student_home_screen.dart';
import 'screens/landlord_dashboard_screen.dart';
import 'screens/listing_detail_screen.dart';
import 'screens/booking_request_screen.dart';
import 'screens/booking_status_screen.dart';
import 'screens/search_results_screen.dart';
import 'screens/filters_screen.dart';
import 'screens/map_view_screen.dart';
import 'screens/chat_list_screen.dart';
import 'screens/chat_detail_screen.dart';
import 'screens/favorites_screen.dart';
import 'screens/student_profile_screen.dart';
import 'screens/landlord_profile_screen.dart';
import 'screens/settings_screen.dart';
import 'screens/notifications_screen.dart';
import 'screens/my_listings_screen.dart';
import 'screens/add_listing_screen.dart';
import 'screens/edit_listing_screen.dart';
import 'screens/booking_requests_screen.dart';
import 'screens/request_detail_screen.dart';
import 'screens/change_password_screen.dart';
import 'screens/language_screen.dart';
import 'screens/help_center_screen.dart';
import 'screens/faq_screen.dart';
import 'screens/contact_support_screen.dart';
import 'screens/edit_profile_screen.dart';
import 'screens/verification_screen.dart';
import 'screens/university_selection_screen.dart';
import 'screens/roommate_finder_screen.dart';
import 'screens/roommate_profile_screen.dart';
import 'screens/owner_reviews_screen.dart';
import 'screens/reviews_screen.dart';
import 'screens/forgot_password_screen.dart';
import 'screens/reset_password_screen.dart';
import 'screens/listing_preview_screen.dart';
import 'screens/delete_account_screen.dart';
import 'screens/earnings_screen.dart';
import 'screens/success_screen.dart';
import 'screens/upgrade_screen.dart';
import 'screens/payment_method_screen.dart';
import 'screens/session_expired_screen.dart';
import 'screens/no_internet_screen.dart';
import 'screens/error_screen.dart';
import 'screens/empty_state_screen.dart';
import 'screens/loading_screen.dart';
import 'screens/pause_listing_screen.dart';
import 'screens/report_screen.dart';
import 'screens/terms_screen.dart';
import 'screens/privacy_screen.dart';
import 'screens/image_viewer_screen.dart';
import 'screens/listing_gallery_screen.dart';

class Routes {
  static Map<String, WidgetBuilder> getRoutes() {
    return {
      '/splash': (context) => const SplashScreen(),
      '/login': (context) => const LoginScreen(),
      '/register': (context) => const RegisterScreen(),
      '/choose-role': (context) => const ChooseRoleScreen(),
      '/otp-verification': (context) => const OtpVerificationScreen(),
      '/student-home': (context) => const StudentHomeScreen(),
      '/landlord-dashboard': (context) => const LandlordDashboardScreen(),
      '/listing-detail': (context) => const ListingDetailScreen(),
      '/booking-request': (context) => const BookingRequestScreen(),
      '/booking-status': (context) => const BookingStatusScreen(),
      '/search-results': (context) => const SearchResultsScreen(),
      '/filters': (context) => const FiltersScreen(),
      '/map-view': (context) => const MapViewScreen(),
      '/chat-list': (context) => const ChatListScreen(),
      '/chat-detail': (context) => const ChatDetailScreen(),
      '/favorites': (context) => const FavoritesScreen(),
      '/student-profile': (context) => const StudentProfileScreen(),
      '/landlord-profile': (context) => const LandlordProfileScreen(),
      '/settings': (context) => const SettingsScreen(),
      '/notifications': (context) => const NotificationsScreen(),
      '/my-listings': (context) => const MyListingsScreen(),
      '/add-listing': (context) => const AddListingScreen(),
      '/edit-listing': (context) => const EditListingScreen(),
      '/booking-requests': (context) => const BookingRequestsScreen(),
      '/request-detail': (context) => const RequestDetailScreen(),
      '/change-password': (context) => const ChangePasswordScreen(),
      '/language': (context) => const LanguageScreen(),
      '/help-center': (context) => const HelpCenterScreen(),
      '/faq': (context) => const FaqScreen(),
      '/contact-support': (context) => const ContactSupportScreen(),
      '/edit-profile': (context) => const EditProfileScreen(),
      '/verification': (context) => const VerificationScreen(),
      '/university-selection': (context) => const UniversitySelectionScreen(),
      '/roommate-finder': (context) => const RoommateFinderScreen(),
      '/roommate-profile': (context) => const RoommateProfileScreen(),
      '/owner-reviews': (context) => const OwnerReviewsScreen(),
      '/reviews': (context) => const ReviewsScreen(),
      '/forgot-password': (context) => const ForgotPasswordScreen(),
      '/reset-password': (context) => const ResetPasswordScreen(),
      '/listing-preview': (context) => const ListingPreviewScreen(),
      '/delete-account': (context) => const DeleteAccountScreen(),
      '/earnings': (context) => const EarningsScreen(),
      '/success': (context) => const SuccessScreen(),
      '/upgrade': (context) => const UpgradeScreen(),
      '/payment-method': (context) => const PaymentMethodScreen(),
      '/session-expired': (context) => const SessionExpiredScreen(),
      '/no-internet': (context) => const NoInternetScreen(),
      '/error': (context) => const ErrorScreen(),
      '/empty-state': (context) => const EmptyStateScreen(),
      '/loading': (context) => const LoadingScreen(),
      '/pause-listing': (context) => const PauseListingScreen(),
      '/report': (context) => const ReportScreen(),
      '/terms': (context) => const TermsScreen(),
      '/privacy': (context) => const PrivacyScreen(),
      '/image-viewer': (context) => const ImageViewerScreen(),
      '/listing-gallery': (context) => const ListingGalleryScreen(),
    };
  }
}