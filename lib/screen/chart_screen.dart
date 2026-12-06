import 'package:flutter/material.dart';
import 'package:flutter_beginner_01/screen/ScreenHome.dart';
import 'package:flutter_beginner_01/screen/logInScreen.dart';

class ChartScreen extends StatelessWidget {
  const ChartScreen({super.key});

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
              'Romance House',
              style: TextStyle(
                  fontSize: 15,color: Colors.white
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

            padding: const EdgeInsets.all(12.0),

            child: Column(
              children: [
                Row(
                  children: [CircleAvatar(
                    backgroundImage: NetworkImage("https://cdn.leonardo.ai/users/cd05b0d5-5620-433d-9e8d-3fd4851f5054/generations/1f136ae8-20c4-6e50-850e-563fcf2ebf1e/lucid-origin_discord_profile_picture_style_circular_avatar_composition_close-up_human_portrai-0.jpg"),
                    radius: 30,
                  ),SizedBox(width: 110),
                    Text("Chat",style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold,)
                    )
                  ],
                ),SizedBox(height: 20),
                TextField(
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: Color(0xffDBDAF2),
                    prefixIcon: Icon(Icons.search,fontWeight: FontWeight.bold),
                    hintText: "Search",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                      borderSide: BorderSide.none
                    ),
                  ),
                ),SizedBox(height: 50),
                ListTile(
                  leading: CircleAvatar(
                    backgroundImage: NetworkImage("https://i.etsystatic.com/15249304/r/il/23f020/6630369074/il_570xN.6630369074_dr8y.jpg"),
                    radius: 25,
                  ),
                  title: Text("Wanda Klein"),
                  subtitle: Text("Hi, your course is very effe ..."),
                  trailing: Column(
                    children: [
                      SizedBox(height: 5),
                      Text("8:30pm"),
                      SizedBox(height: 5),
                      Badge.count(count: 19,
                        backgroundColor: Color(0xff5D59D9),
                      )
                    ],
                  ),
                ),
                ListTile(
                  leading: CircleAvatar(
                    backgroundImage: NetworkImage("https://i.etsystatic.com/15249304/r/il/23f020/6630369074/il_570xN.6630369074_dr8y.jpg"),
                    radius: 25,
                  ),
                  title: Text("Wanda Klein"),
                  subtitle: Text("Hi, your course is very effe ..."),
                  trailing: Column(
                    children: [
                      SizedBox(height: 5),
                      Text("8:30pm"),
                      SizedBox(height: 5),
                      Badge.count(count: 19,
                        backgroundColor: Color(0xff5D59D9),
                      )
                    ],
                  ),
                ),
                ListTile(
                  leading: CircleAvatar(
                    backgroundImage: NetworkImage("https://i.etsystatic.com/15249304/r/il/23f020/6630369074/il_570xN.6630369074_dr8y.jpg"),
                    radius: 25,
                  ),
                  title: Text("Wanda Klein"),
                  subtitle: Text("Hi, your course is very effe ..."),
                  trailing: Column(
                    children: [
                      SizedBox(height: 5),
                      Text("8:30pm"),
                      SizedBox(height: 5),
                      Badge.count(count: 19,
                        backgroundColor: Color(0xff5D59D9),
                      )
                    ],
                  ),
                ),ListTile(
                  leading: CircleAvatar(
                    backgroundImage: NetworkImage("https://i.etsystatic.com/15249304/r/il/23f020/6630369074/il_570xN.6630369074_dr8y.jpg"),
                    radius: 25,
                  ),
                  title: Text("Wanda Klein"),
                  subtitle: Text("Hi, your course is very effe ..."),
                  trailing: Column(
                    children: [
                      SizedBox(height: 5),
                      Text("8:30pm"),
                      SizedBox(height: 5),
                      Badge.count(count: 19,
                        backgroundColor: Color(0xff5D59D9),
                      )
                    ],
                  ),
                ),
                ListTile(
                  leading: CircleAvatar(
                    backgroundImage: NetworkImage("https://i.etsystatic.com/15249304/r/il/23f020/6630369074/il_570xN.6630369074_dr8y.jpg"),
                    radius: 25,
                  ),
                  title: Text("Wanda Klein"),
                  subtitle: Text("Hi, your course is very effe ..."),
                  trailing: Column(
                    children: [
                      SizedBox(height: 5),
                      Text("8:30pm"),
                      SizedBox(height: 5),
                      Badge.count(count: 19,
                        backgroundColor: Color(0xff5D59D9),
                      )
                    ],
                  ),
                ),
                ListTile(
                  leading: CircleAvatar(
                    backgroundImage: NetworkImage("https://i.etsystatic.com/15249304/r/il/23f020/6630369074/il_570xN.6630369074_dr8y.jpg"),
                    radius: 25,
                  ),

                  title: Text("Wanda Klein"),
                  subtitle: Text("Hi, your course is very effe ..."),
                  trailing: Column(
                    children: [
                      SizedBox(height: 5),
                      Text("8:30pm"),
                      SizedBox(height: 5),
                      Badge.count(count: 19,
                        backgroundColor: Color(0xff5D59D9),
                      )
                    ],
                  ),
                ),
              ],
            ),
          )),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Color(0xff0F5070),
        selectedItemColor: Colors.grey,
        unselectedItemColor: Colors.white,
        type: BottomNavigationBarType.fixed,
        onTap: (index) {
          if (index == 0) {
            Navigator.push(
              context, MaterialPageRoute(
              builder: (context) => HomeScreen(),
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
