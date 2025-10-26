import 'package:flutter/material.dart';
import 'package:flutter_app/bloc/cubit/login_cubit.dart';
import 'package:flutter_app/bloc/get_admin_by_Id/cubit_get_admin_by_Id.dart';
import 'package:flutter_app/bloc/get_all_admin/cubit_get_all_admin.dart';
import 'package:flutter_app/pages/AddConsultant.dart';

import 'package:flutter_app/pages/flash_screen.dart';
import 'package:flutter_app/pages/home.dart';
import 'package:flutter_app/pages/my_home.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';

import 'bloc/GetAllCoursesinDashboard/cubitGetAllCoursesinDashboard.dart';
import 'shared/bloc_observer/bloc_observer.dart';
import 'shared/network/local/Cach_Helper/CacheHelper.dart';
import 'shared/network/local/Dio_Helper/Dio_Healper.dart';
import 'test_cal/homeScreen.dart';


void main()async  {

   WidgetsFlutterBinding.ensureInitialized();
   Bloc.observer = MyBlocObserver();
  DioHelper.init();
    await CachHelper.init();
  runApp(const MyApp());
}


class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {

    return MultiBlocProvider(
      providers: [
      // BlocProvider(create: (context) => getAllAdminCubit()..getAllAdminData()),
        BlocProvider(create: (context) => LoginCubit()..login()),


      ],

      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Flutter App',
        home: Scaffold(
          body:FlashScreen(),
//FlashScreen
        ),
      ),
    );
  }//Add_Consultant
}
