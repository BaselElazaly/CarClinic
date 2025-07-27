import 'package:cars_project/shared/cubit/states.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../shared/cubit/cubit.dart';
import '../../shared/styles/styles.dart';

class Product {
  final String imageUrl;
  final String name;
  final String price;

  Product({required this.imageUrl, required this.name, required this.price});
}

class SparePartsScreen extends StatefulWidget {
  const SparePartsScreen({super.key});

  @override
  State<SparePartsScreen> createState() => _SparePartsScreenState();
}

class _SparePartsScreenState extends State<SparePartsScreen> {
  var scaffoldKey = GlobalKey<ScaffoldState>();
  List<Product> products = [
    Product(imageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT99BPEZHCfGFvq2YWLW0RdSeh42R8MpbI0LA&s', name: 'منتج 1', price: '100 ج'),
    Product(imageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT99BPEZHCfGFvq2YWLW0RdSeh42R8MpbI0LA&s', name: 'منتج 2', price: '200 ج'),
    Product(imageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT99BPEZHCfGFvq2YWLW0RdSeh42R8MpbI0LA&s', name: 'منتج 3', price: '300 ج'),
    Product(imageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT99BPEZHCfGFvq2YWLW0RdSeh42R8MpbI0LA&s', name: 'منتج 4', price: '400 ج'),
    Product(imageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT99BPEZHCfGFvq2YWLW0RdSeh42R8MpbI0LA&s', name: 'منتج 1', price: '100 ج'),
    Product(imageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT99BPEZHCfGFvq2YWLW0RdSeh42R8MpbI0LA&s', name: 'منتج 2', price: '200 ج'),
    Product(imageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT99BPEZHCfGFvq2YWLW0RdSeh42R8MpbI0LA&s', name: 'منتج 3', price: '300 ج'),
    Product(imageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT99BPEZHCfGFvq2YWLW0RdSeh42R8MpbI0LA&s', name: 'منتج 4', price: '400 ج'),
    Product(imageUrl: '', name: 'منتج 5', price: '500 ج'),
    Product(imageUrl: '', name: 'منتج 6', price: '600 ج'),
  ];


  @override
  Widget build(BuildContext context) {
    var cubit = AppCubit.get(context);
    double screenHeight = MediaQuery.of(context).size.height;
    double screenWidth = MediaQuery.of(context).size.width;
    return BlocConsumer<AppCubit, AppStates>(
        listener: (context, state) {},
        builder: (context, state) {
          return Scaffold(
            body: SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  children: [
                    SizedBox(height: 20),
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            'قطع الغيار',
                            style: StyleManager.primeStyle.copyWith(
                              fontSize: 20,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        InkWell(
                          onTap: () {
                            Navigator.pop(context);
                          },
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              CircleAvatar(
                                radius: 16,
                                backgroundColor: Color(0xFFF1F5F9),
                              ),
                              Icon(
                                Icons.arrow_forward,
                                size: 20,
                                color: Color(0xFF475569),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 30),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        child: GridView.builder(
                          itemCount: products.length,
                          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            crossAxisSpacing: 20,
                            mainAxisSpacing: 20,
                            childAspectRatio: 0.7,
                          ),
                          itemBuilder: (context, index) {
                            return buildProductCard(products[index]);
                          },
                        ),
                      ),
                    ),
                    SizedBox(height: 30,)
                  ],
                ),
              ),
            ),
          );
        },
    );
  }

  Widget buildProductCard(Product product) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      padding: EdgeInsets.all(8),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: product.imageUrl.isEmpty
                  ? Container(
                color: Color(0xFFF8F8F8),
                alignment: Alignment.center,
                child: SvgPicture.asset(
                  'assets/icons/imageError.svg',
                  height: 40,
                  width: 40,
                ),
              )
                  : Image.network(
                product.imageUrl,
                fit: BoxFit.fill,
                width: double.infinity,
                height: double.infinity,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    color: Color(0xFFF8F8F8),
                    alignment: Alignment.center,
                    child:  SvgPicture.asset(
                      'assets/icons/imageError.svg',
                      height: 40,
                      width: 40,
                    ),
                  );
                },
              ),
            ),
          ),
          SizedBox(height: 10),
          Text(
            product.name,
            style: TextStyle(
              fontWeight: FontWeight.w500,
              fontSize: 14,
              color: Color(0xFF475569),
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 4),
          Text(
            product.price,
            style: TextStyle(
              fontWeight: FontWeight.w500,
              fontSize: 14,
              color: Color(0xFF475569),
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
