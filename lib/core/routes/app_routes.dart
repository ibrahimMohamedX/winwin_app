import 'package:WinWin/Modules/auth/domain/entities/user_entitie.dart';
import 'package:WinWin/Modules/auth/presentation/pages/login_screen.dart';
import 'package:WinWin/Modules/auth/presentation/pages/signup_screen.dart';
import 'package:WinWin/Modules/categories/domain/entitie/product_entite.dart';
import 'package:WinWin/Modules/categories/presentation/pages/category_screen.dart';
import 'package:WinWin/Modules/categories/presentation/pages/categorytype_screen.dart';
import 'package:WinWin/Modules/categories/presentation/pages/product_screen.dart';
import 'package:WinWin/Modules/chat/presentation/screens/message_screen.dart';
import 'package:WinWin/Modules/home/presentation/pages/about_screen.dart';
import 'package:WinWin/Modules/home/presentation/pages/flashsale_screen.dart';
import 'package:WinWin/Modules/home/presentation/pages/howwork_screen.dart';
import 'package:WinWin/Modules/main/presentation/pages/main_screen.dart';
import 'package:WinWin/Modules/onboarding/presentation/pages/onboard_screen.dart';
import 'package:WinWin/Modules/profile/presentation/pages/acount_screen.dart';
import 'package:WinWin/Modules/profile/presentation/pages/profile_screen.dart';
import 'package:go_router/go_router.dart';
import 'package:WinWin/Modules/splash/presentation/pages/splash_screen.dart';

class AppRoutes {
  //
  static const String splash = '/splash';
  static const String login = '/login';
  static const String signup = '/signup';
  static const String onboarding = '/onboarding';
  static const String main = '/main';
  static const String flash = '/flash';
  static const String categories = '/categories';
  static const String cateforyType = '/cateforyType';
  static const String product = '/product';
  static const String message = '/message';
  static const String acount = '/acount';
  static const String aboutus = '/aboutus';
  static const String profile = '/profile';
  static const String howwork = '/howwork';

  //
  static final routes = GoRouter(
    initialLocation: splash,
    routes: [
      // spash screen
      GoRoute(path: splash, builder: (context, state) => const SplashScreen()),
      // login
      GoRoute(path: login, builder: (context, state) => const LoginScreen()),
      // signup
      GoRoute(path: signup, builder: (context, state) => const SignupScreen()),
      // onboard screen
      GoRoute(
        path: onboarding,
        builder: (context, state) => const OnboardScreen(),
      ),
      // main screen
      GoRoute(path: main, builder: (context, state) => const MainScreen()),
      // FlashSale screen
      GoRoute(path: flash, builder: (context, state) => const FlashSale()),
      // categories screen
      GoRoute(
        path: categories,
        builder: (context, state) => const CategoryScreen(),
      ),
      // categoryType screen
      GoRoute(
        path: cateforyType,
        builder: (context, state) =>
            CategorytypeScreen(title: state.extra as String),
      ),
      // product
      GoRoute(
        path: product,
        builder: (context, state) =>
            ProductScreen(product: state.extra as ProductEntite),
      ),
      // message
      GoRoute(
        path: message,
        builder: (context, state) {
          final Map<String, dynamic> extra =
              state.extra as Map<String, dynamic>;

          return MessageScreen(
            other_side_id: extra['other_side_id'] as SellerEntitiy,
            chat_room_id: extra['chatRoomId'] as String,
          );
        },
      ),
      // acount
      GoRoute(path: acount, builder: (context, state) => const AcountScreen()),
      // profile
      GoRoute(
        path: profile,
        builder: (context, state) =>
            ProfileScreen(seller: state.extra as SellerEntitiy),
      ),
      // aboutus
      GoRoute(
        path: aboutus,
        builder: (context, state) => const AboutUsScreen(),
      ),
      // howwork
      GoRoute(
        path: howwork,
        builder: (context, state) => const HowworkScreen(),
      ),
    ],
  );
}
