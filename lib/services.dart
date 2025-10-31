import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:mudawanat_aleibadat/src/core/di/injection_container.dart';
import 'package:mudawanat_aleibadat/src/core/extension/extension_platform.dart';
import 'package:mudawanat_aleibadat/src/core/managers/file_manager.dart';
import 'package:mudawanat_aleibadat/src/core/repos/i_local_storage_repo.dart';
import 'package:mudawanat_aleibadat/src/core/utils/app_bloc_observer.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:window_manager/window_manager.dart';

Future<void> initServices() async {
  WidgetsFlutterBinding.ensureInitialized();

  Bloc.observer = AppBlocObserver();

  // Initialize window manager FIRST on desktop to avoid X11 threading issues
  // This must happen before any database operations that might spawn threads
  if (PlatformExtension.isDesktop) {
    await windowManager.ensureInitialized();
  }

  // Initialize database factory based on platform
  // Desktop platforms need sqflite_common_ffi, web uses default (or would need sqflite_common_ffi_web)
  // Mobile platforms use default sqflite implementation
  if (PlatformExtension.isDesktop) {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  }
  // Note: Web platform would need sqflite_common_ffi_web if SQLite is required on web
  // For now, web will use default sqflite which may not work - consider using Hive or IndexedDB for web

  await initHive();
  
  // Initialize dependency injection (this also initializes LocalStorageRepo)
  await initDependencyInjection();
  
  await FileManager.init();

  // Configure window options after database initialization
  if (PlatformExtension.isDesktop) {
    final localStorageRepo = sl<ILocalStorageRepo>();
    final sizeResult = localStorageRepo.desktopWindowSize;
    final Size windowSize = sizeResult.dataOrNull ?? const Size(400, 800);


    final WindowOptions windowOptions = WindowOptions(
      size: windowSize,
      center: true,
    );
    windowManager.waitUntilReadyToShow(windowOptions, () async {
      await windowManager.setTitleBarStyle(
        TitleBarStyle.hidden,
        windowButtonVisibility: false,
      );
      await windowManager.show();
      await windowManager.focus();
    });
  }
}

Future initHive() async {
  await Hive.initFlutter();
  if (!kIsWeb) {
    final dir = await getApplicationSupportDirectory();
    Hive.init(dir.path);
  }
}
