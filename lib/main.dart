import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'viewmodels/guest_viewmodel.dart';
import 'views/guest_view.dart';
import 'views/home_view.dart';
import 'views/product_detail_view.dart';
import 'views/seller_info_view.dart';
import 'views/checkout_view.dart';
import 'views/news_list_view.dart';
import 'views/news_detail_view.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => GuestViewModel()),
      ],
      child: MaterialApp(
        title: 'Mega Mall',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
          useMaterial3: true,
        ),
        debugShowCheckedModeBanner: false,
        home: Consumer<GuestViewModel>(
          builder: (context, viewModel, _) {
            // If user is logged in, show HomeView, otherwise show GuestView
            if (viewModel.isLoggedIn) {
              return HomeView(viewModel: viewModel);
            }
            return GuestView(viewModel: viewModel);
          },
        ),
        routes: {
          '/product-detail': (context) {
            final viewModel = Provider.of<GuestViewModel>(
              context,
              listen: false,
            );
            final product = {
              'id': '1',
              'title': 'Premium Wireless Headphones',
              'price': 1299000,
              'originalPrice': 1699000,
              'imageUrl':
                  'https://via.placeholder.com/300x300?text=Product+Image',
              'rating': 4.5,
              'reviews': 156,
              'description':
                  'High quality wireless headphones with noise cancellation',
            };
            return ProductDetailView(viewModel: viewModel, product: product);
          },
          '/seller-info': (context) {
            final viewModel = Provider.of<GuestViewModel>(
              context,
              listen: false,
            );
            final seller = {
              'id': '1',
              'name': 'Shop Larson Electronic',
              'rating': '4.6',
              'location': 'Jawa Barat, Bandung',
            };
            return SellerInfoView(viewModel: viewModel, seller: seller);
          },
          '/checkout': (context) {
            final viewModel = Provider.of<GuestViewModel>(
              context,
              listen: false,
            );
            return CheckoutView(
              viewModel: viewModel,
              cartItems: [
                {
                  'id': '1',
                  'title': 'Premium Wireless Headphones',
                  'price': 1299000,
                  'imageUrl':
                      'https://via.placeholder.com/300x300?text=Product',
                  'quantity': 1,
                },
                {
                  'id': '2',
                  'title': 'USB Type-C Cable',
                  'price': 59000,
                  'imageUrl': 'https://via.placeholder.com/300x300?text=Cable',
                  'quantity': 2,
                },
              ],
            );
          },
          '/news-list': (context) {
            final viewModel = Provider.of<GuestViewModel>(
              context,
              listen: false,
            );
            return NewsListView(viewModel: viewModel);
          },
          '/news-detail': (context) {
            final viewModel = Provider.of<GuestViewModel>(
              context,
              listen: false,
            );
            final news =
                ModalRoute.of(context)!.settings.arguments
                    as Map<String, dynamic>;
            return NewsDetailView(viewModel: viewModel, news: news);
          },
        },
      ),
    );
  }
}
