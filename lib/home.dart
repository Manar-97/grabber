import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fruit/colors.dart';
import 'package:fruit/component/product_card.dart';
import 'package:fruit/model.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  List<String> items = [
    "assets/banners/Slider 1.png",
    "assets/banners/Slider 2.png",
    "assets/banners/Slider 3.png",
  ];

  List<CategoryModel> category = [
    CategoryModel(name: 'Fruits', image: 'assets/category/fruits.png'),
    CategoryModel(name: 'Milk & Egg', image: 'assets/category/egg.png'),
    CategoryModel(name: 'Beverages', image: 'assets/category/bavergas.png'),
    CategoryModel(name: 'Laundry', image: 'assets/category/luandry.png'),
    CategoryModel(name: 'Vegetables', image: 'assets/category/vegatbels.png'),
  ];

  List<ProductModel> product = [
    ProductModel(
      price: '3.99',
      rate: '4',
      rateCount: '287',
      name: 'Banana',
      image: 'assets/fruits/banana.png',
    ),
    ProductModel(
      price: '4.99',
      rate: '5',
      rateCount: '397',
      name: 'Orange',
      image: 'assets/fruits/orange.png',
    ),
    ProductModel(
      price: '2.99',
      rate: '2',
      rateCount: '105',
      name: 'Papper',
      image: 'assets/fruits/papper.png',
    ),
    ProductModel(
      price: '2.99',
      rate: '2',
      rateCount: '105',
      name: 'Egg',
      image: 'assets/category/egg.png',
    ),
    ProductModel(
      price: '2.99',
      rate: '2',
      rateCount: '105',
      name: 'Milk',
      image: 'assets/category/egg.png',
    ),
  ];

  List basketList = [];
  void toggleSelection(ProductModel product) {
    setState(() {
      if (basketList.contains(product)) {
        basketList.remove(product);
      } else {
        basketList.add(product);
      }
    });
  }

  bool isSelected(ProductModel product) => basketList.contains(product);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: SizedBox.shrink(),
        leadingWidth: 0,
        title: Row(
          children: [
            SvgPicture.asset('assets/icons/motor.svg'),
            SizedBox(width: 10),
            Text('61 Hopper Street..', style: TextStyle(fontSize: 18)),
            SizedBox(width: 10),
            Icon(Icons.keyboard_arrow_down_rounded, size: 35),
            Spacer(),
            SvgPicture.asset('assets/icons/basket.svg'),
          ],
        ),
      ),
      body: Column(
        children: [
          ///banner
          CarouselSlider.builder(
            itemCount: items.length,
            itemBuilder:
                (BuildContext context, int itemIndex, int pageViewIndex) =>
                    Image.asset(items[itemIndex]),
            options: CarouselOptions(
              height: MediaQuery.of(context).size.height * 0.25,
              aspectRatio: 1,
              viewportFraction: 0.7,
              autoPlay: true,
              autoPlayAnimationDuration: Duration(seconds: 2),
              autoPlayInterval: Duration(seconds: 2),
              enlargeCenterPage: true,
              autoPlayCurve: Curves.easeInOut,
            ),
          ),

          ///category
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: List.generate(category.length, (index) {
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Column(
                    children: [
                      Container(
                        height: 70,
                        width: 70,
                        decoration: BoxDecoration(
                          color: Colors.grey.shade200,
                          shape: BoxShape.circle,
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(8),
                          child: Image.asset(category[index].image, width: 60),
                        ),
                      ),
                      SizedBox(height: 5),
                      Text(
                        category[index].name,
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                );
              }),
            ),
          ),

          ///
          SizedBox(height: 25),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Fruits',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                ),
                Text(
                  'See all',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: AppColors.mainColor,
                  ),
                ),
              ],
            ),
          ),

          ///products
          SizedBox(height: 15),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: List.generate(product.length, (index) {
                return ProductCard(
                  name: product[index].name,
                  image: product[index].image,
                  price: product[index].price,
                  rate: product[index].rate,
                  rateCount: product[index].rateCount,
                  onTap: () => toggleSelection(product[index]),
                  icon:
                      isSelected(product[index])
                          ? Icon(Icons.delete)
                          : Icon(Icons.add),
                );
              }),
            ),
          ),
          Spacer(),

          ///Cart Widget
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Container(
              width: double.infinity,
              height: MediaQuery.of(context).size.height * 0.1,
              decoration: BoxDecoration(
                color: AppColors.mainColor,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                children: [
                  SizedBox(
                    width: 215,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: basketList.length,
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: const EdgeInsets.only(left: 4),
                          child: Container(
                            width: 50,
                            height: 50,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.white,
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(5),
                              child: Image.asset(basketList[index].image),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  Spacer(),
                  Container(width: 2, height: 40, color: Colors.white),
                  SizedBox(width: 10),
                  Text(
                    'View Basket',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                  SizedBox(width: 10),
                  Badge(
                    label: Text(basketList.length.toString()),
                    child: SvgPicture.asset(
                      'assets/icons/basket.svg',
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(width: 10),
                ],
              ),
            ),
          ),
          SizedBox(height: 10),
        ],
      ),
    );
  }
}
