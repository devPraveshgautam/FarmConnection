import 'package:farmer_chat/controller/splash_controller.dart';
import 'package:farmer_chat/view/pages/guide_page.dart';
import 'package:farmer_chat/view/pages/home_page.dart';
import 'package:farmer_chat/view/pages/login_page.dart';
import 'package:flutter/material.dart';
import 'package:get_storage/get_storage.dart';
import 'package:get_x/get.dart';
import 'package:google_fonts/google_fonts.dart';

void main() async{
  await GetStorage.init();
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(SplashController());
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      
      theme: ThemeData(
        textTheme: GoogleFonts.montserratTextTheme(Theme.of(context).textTheme),
        
        appBarTheme: AppBarTheme(
          titleTextStyle: GoogleFonts.montserrat(fontSize: 20, fontWeight: FontWeight.bold,),
          backgroundColor: Colors.green,
          foregroundColor: Colors.black,
          elevation: 0,
        ),
        colorSchemeSeed: Colors.green,
      ),
      themeMode: ThemeMode.system,
      initialRoute: controller.box.read("onboardingScreen") == true?"/login" :"/guide",
      getPages: [
        GetPage(name: "/guide", page: () => GuidePage()),
        GetPage(name: "/home", page: () => HomePage()),
        GetPage(name: "/login", page: () => LoginPage()),
      ],
    );
  }
}
