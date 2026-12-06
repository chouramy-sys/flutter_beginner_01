import 'package:flutter/material.dart';
import 'package:flutter_beginner_01/components/banner_card_reuseable.dart';
import 'package:flutter_beginner_01/screen/chart_screen.dart';
import 'package:flutter_beginner_01/screen/logInScreen.dart';
import '../components/product_card_reuseable.dart';

final lstBanners=[
  {"image_Url":"https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTwn4pZqqiC8Alve1RsTaKj4aLV6PLuILDNnXFUCaiOF9s-43x4wpbFHgqT&s=10"},
  {"image_Url":"https://www.shutterstock.com/image-vector/elegant-perfume-banner-ads-paper-260nw-1522557359.jpg"},
  {"image_Url":"https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ2M6MEz2YUtPcRwxNmJKzyTQtmo2baZH2CxROqvMP1TMajLJFoRyay5Yo&s=10"},
  {"image_Url":"https://img.magnific.com/free-vector/perfume-deodorant-bottles-water-splash-with-drops_33099-1657.jpg?semt=ais_hybrid&w=740&q=80"},
  {"image_Url":"https://mir-s3-cdn-cf.behance.net/project_modules/1400/f28553153901473.6338205d11c33.png"},
];
final lstProducts = [
  {"name": "Blue Sky Perfume","price":"\$299.00","image_url":"https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRCO9lwY0x78rUT8mbp3UeHKATgPk53deNSnmPyQw8bh-p9BltfqL2gRW8&s=10"},
  {"name": "Blood Diamond Perfume","price":"\$149.00","image_url":"https://aroma360.com/cdn/shop/files/RedScentNotes.jpg?v=1765905502&width=1780"},
  {"name": "Purple Crystal Perfume","price":"\$179.00","image_url":"https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS0OT5xZTEMmzFCW_EjtsOGK9BGveVZbraVRYtG0rFdVg&s=10"},
  {"name": "Blood Diamond Perfume","price":"\$349.00","image_url":"https://aroma360.com/cdn/shop/files/RedScentNotes.jpg?v=1765905502&width=1780"},
  {"name": "Blood Diamond Perfume","price":"\$329.00","image_url":"https://aroma360.com/cdn/shop/files/RedScentNotes.jpg?v=1765905502&width=1780"},
  {"name": "Blood Diamond Perfume","price":"\$221.00","image_url":"https://aroma360.com/cdn/shop/files/RedScentNotes.jpg?v=1765905502&width=1780"},
];

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Color(0xff0F5070),
        title: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.network(
              'https://img.pikbest.com/png-images/20240909/sophisticated-luxury-perfume-logo-gold-letter-m-on-white_10823724.png!sw800',
              width: 50,
            ),
            Text(
              'Perfume House',
              style: TextStyle(
                fontSize: 15,color: Color(0xffF5BE2C)
              ),
            ),SizedBox(height: 10,)
          ],
        ),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {
              print('Notifications clicked');
            },
            icon: Icon(Icons.notifications),color: Colors.white,
          ),
        ],
      ),
        //Header Profile Drawer
      drawer: Drawer(backgroundColor: Colors.white,
        child: Container(
          color: Color(0xffB0E5FF),
          child: ListView(
            children: [
              Center(
                child: DrawerHeader(
                  child: ClipOval(
                    child: Image.network(
                      "https://cdn.leonardo.ai/users/cd05b0d5-5620-433d-9e8d-3fd4851f5054/generations/1f136ae8-20c4-6e50-850e-563fcf2ebf1e/lucid-origin_discord_profile_picture_style_circular_avatar_composition_close-up_human_portrai-0.jpg",
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
              ListTile(
                leading: Icon(Icons.person_outline,color: Color(0xff0F5070) ,),
                title: Text('Information',style: TextStyle(color: Color(0xff0F5070)),),

                // onTap: () {Navigator.push(
                //   context,
                //   MaterialPageRoute(
                //     builder: (context) => test1(),
                //   ),
                // );
                // },
              ),//Information
              ListTile(
                leading: Icon(Icons.favorite_border_outlined,color: Color(0xff0F5070) ,),
                title: Text('Favorite',style: TextStyle(color: Color(0xff0F5070)),),

                // onTap: () {Navigator.push(
                //   context,
                //   MaterialPageRoute(
                //     builder: (context) => test1(),
                //   ),
                // );
                // },
              ),//Favorite
              ListTile(
                leading: Icon(Icons.shopping_cart_outlined,color: Color(0xff0F5070) ,),
                title: Text('Shopping',style: TextStyle(color: Color(0xff0F5070)),),

                // onTap: () {Navigator.push(
                //   context,
                //   MaterialPageRoute(
                //     builder: (context) => test1(),
                //   ),
                // );
                // },
              ),//Shopping
              ListTile(
                leading: Icon(Icons.payment_outlined,color: Color(0xff0F5070) ,),
                title: Text('Payment',style: TextStyle(color: Color(0xff0F5070)),),

                // onTap: () {Navigator.push(
                //   context,
                //   MaterialPageRoute(
                //     builder: (context) => test1(),
                //   ),
                // );
                // },
              ),//Payment
              ListTile(
                leading: Icon(Icons.info_outline,color: Color(0xff0F5070) ,),
                title: Text('About',style: TextStyle(color: Color(0xff0F5070)),),

                // onTap: () {Navigator.push(
                //   context,
                //   MaterialPageRoute(
                //     builder: (context) => test1(),
                //   ),
                // );
                // },
              ),//About
              ListTile(
                leading: Icon(Icons.help_outline,color: Color(0xff0F5070) ,),
                title: Text('Help',style: TextStyle(color: Color(0xff0F5070)),),

                // onTap: () {Navigator.push(
                //   context,
                //   MaterialPageRoute(
                //     builder: (context) => test1(),
                //   ),
                // );
                // },
              ),//Help
              SizedBox(height: 150,),
              Divider(color: Colors.grey, thickness: 1),
              ListTile(
                leading: Icon(Icons.settings_outlined,color: Color(0xff0F5070) ,),
                title: Text('Settings',style: TextStyle(color: Color(0xff0F5070)),),

                // onTap: () {Navigator.push(
                //   context,
                //   MaterialPageRoute(
                //     builder: (context) => test1(),
                //   ),
                // );
                // },
              ),//Setting
              ListTile(
                leading: Icon(Icons.logout_outlined,color: Color(0xff0F5070) ,),
                title: Text('Log out',style: TextStyle(color: Color(0xff0F5070),),),
                      onTap: () {showDialog(context: context,
                      builder: (BuildContext context) {return AlertDialog(
                        title: Text("Logout"),
                        content: Text("Are you sure!! You want to log out??"),
                        actions: [
                          TextButton(onPressed: (){
                            Navigator.pop(context);
                          }, child: Text("Cancel")),
                          TextButton(onPressed: (){
                            Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=> logInScreen()));
                          }, child: Text("Logout")),
                        ],
                      );
                      }
                      );
                }

              )//Log out
            ],
          ),
      ),
    ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
            Row(children: [
                Expanded(
                  child: Container(decoration: BoxDecoration(
                    color: Color(0xffE9EEF5),
                    borderRadius: BorderRadius.circular(30),

                  ),
                      child: Row(
                        children: [
                          Expanded(
                            child: TextField(
                              decoration: InputDecoration(
                                prefixIcon: const Icon(Icons.search),
                                hintText: 'Search...',
                                border: InputBorder.none,
                                contentPadding: const EdgeInsets.symmetric(vertical: 14),
                              ),
                            ),
                          ),
                          TextButton(
                            onPressed: () {},
                            style: TextButton.styleFrom(
                              backgroundColor: const Color(0xffB0E5FF),
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 15),
                              minimumSize: Size.zero, // Removes default button height constraints
                              tapTargetSize: MaterialTapTargetSize.shrinkWrap, // Removes extra outer margin
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(30),
                              ),
                            ),
                            child: const Text('Search',style: TextStyle(color: Color(0xff0F5070)),),
                          ),
                        ],
                      )
                  ),
                ),
              SizedBox(width: 10,),
              ],),
            SizedBox(height: 15,),
              Expanded(
              child: CustomScrollView(
              slivers: [ // Banner
                SliverToBoxAdapter(
                    child: SizedBox(
                    height: 150,
                    child: PageView(
                    children: lstBanners.map((pro) => bannerCardReuseable(
                    imageUrl: pro['image_Url'] ?? "",)).toList(),
                    ),
                  ),
                ),
                  // Text moving to the top
                SliverPersistentHeader(
                  pinned: true,
                  delegate: MyHeaderDelegate(
                    child: Container(
                      color: Theme.of(context).scaffoldBackgroundColor,
                      alignment: Alignment.centerLeft,
                      child: Text("New Arrivals",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 25,
                        ),
                      ),
                    ),
                  ),
                ),
              // Product Grid
                SliverGrid(
                  delegate: SliverChildListDelegate(
                    lstProducts.map((pro) => ProductReduceCard(
                      name: pro['name'] ?? "",
                      price: pro['price'] ?? "",
                      imageUrl: pro['image_url'] ?? "",
                    )).toList(),
                  ),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisExtent: 250,
                  ),
                ),

              ]
            // SizedBox(height: 150,
            //   child: PageView(
            //     children: lstBanners.map((pro) => bannerCardReuseable(
            //       imageUrl: pro['image_Url'] ?? "",
            //     )).toList(),
            //   )
            // ),
            // SizedBox(height: 25,),
            // Text("New Arrivals",style: TextStyle(
            //   fontWeight: FontWeight.bold,
            //   fontSize: 25,),),
            // Expanded(child :GridView(
            //     gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            //         crossAxisCount: 2,
            //         mainAxisExtent: 250
            //       ),

            // ),
            //   ),
    ))],
          ),
        ),
      ),

        bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Color(0xff0F5070),
        selectedItemColor: Colors.grey,
        unselectedItemColor: Colors.white,
        type: BottomNavigationBarType.fixed,
        onTap: (index) {
          if (index == 3) {
            Navigator.push(
              context, MaterialPageRoute(
              builder: (context) => ChartScreen(),
            ),
            );
          }
          },
        items: [
          BottomNavigationBarItem(label: "Home", icon: Icon(Icons.home),),
          BottomNavigationBarItem(label: "Carts", icon: Icon(Icons.shopping_cart)),
          BottomNavigationBarItem(label: "Shop", icon: Icon(Icons.shop)),
          BottomNavigationBarItem(label: "Message", icon: Icon(Icons.message)),
        ],),
    );
  }
}
class MyHeaderDelegate extends SliverPersistentHeaderDelegate {

  final Widget child;
  MyHeaderDelegate({required this.child});
  @override
  double get minExtent => 60;
  @override
  double get maxExtent => 60;
  @override
  Widget build(
      BuildContext context,
      double shrinkOffset,
      bool overlapsContent,
      ) {
    return child;
  }
  @override
  bool shouldRebuild(MyHeaderDelegate oldDelegate) {
    return oldDelegate.child != child;
  }
}

