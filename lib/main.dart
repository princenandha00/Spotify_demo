import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:path_provider/path_provider.dart';
import 'package:spotify_app/core/configs/themes/app_theme.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:spotify_app/firebase_options.dart';
import 'package:spotify_app/presentation/bottom_navigation_bar/bloc/bottom_nav_cubit.dart';
import 'package:spotify_app/presentation/bottom_navigation_bar/pages/bottom_nav.dart';
import 'package:spotify_app/presentation/choose_Mode/bloc/mode_bloc.dart';
import 'package:spotify_app/presentation/home/bloc/news_song_cubit.dart';
import 'package:spotify_app/presentation/home/bloc/play_list_cubit.dart';
import 'package:spotify_app/presentation/profile/block/favorite_songs_cubit.dart';
import 'package:spotify_app/presentation/splash/pages/splash.dart';
import 'package:spotify_app/service_locator.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  HydratedBloc.storage = await HydratedStorage.build(
    storageDirectory: kIsWeb
        ? HydratedStorageDirectory.web
        : HydratedStorageDirectory((await getTemporaryDirectory()).path),
  );
  await initilizeDependecies();
  runApp( const MyApp());
}
class MyApp extends StatelessWidget {

  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {

    return MultiBlocProvider(

      providers: [

        BlocProvider(
          create: (context) => ModeBloc(),
        ),

        BlocProvider(
          create: (_) => BottomNavCubit(),
        ),

        BlocProvider(
          create: (_) => NewsSongCubit()
            ..getNewsSongs(),
        ),

        BlocProvider(
          create: (_) => PlayListCubit()
            ..getPlayList(),
        ),

        BlocProvider(
          create: (_) => FavoriteSongsCubit()
            ..getFavoriteSongs(),
        ),

      ],

      child: BlocBuilder<ModeBloc, ModeState>(

        builder: (context, state) {

          return MaterialApp(

            title: 'Flutter Demo',

            debugShowCheckedModeBanner: false,

            themeMode: state is darkThemeState
                ? ThemeMode.dark
                : ThemeMode.light,

            theme: AppTheme.lightTheme,

            darkTheme: AppTheme.darkTheme,

            home: FirebaseAuth.instance.currentUser != null
                ? BottomNavBar()
                : SplashPage(),
          );
        },
      ),
    );
  }
}