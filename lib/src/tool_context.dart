// ignore_for_file: implementation_imports

import 'package:flutterpi_tool/src/fltool/common.dart';
import 'package:flutterpi_tool/src/fltool/globals.dart' as globals;
import 'package:process/process.dart' show ProcessManager;

/// A [ToolContext] that resolves every dependency from the zone-based
/// flutterpi_tool context (the `globals`) at access time.
///
/// Flutter 3.50 made [ToolContext] a required dependency of
/// `FlutterCommandRunner` and of some `FlutterCommand`s. The flutter tool
/// builds its `ToolContext` up-front, but flutterpi_tool constructs its
/// commands and runner before the context zone is entered, and still
/// configures all its dependencies via context overrides.
///
/// Forwarding each getter to the globals keeps both in sync: an override in
/// the context (for example in tests) is always what the flutter tool code
/// sees through the [ToolContext] as well.
class FlutterpiToolContext implements ToolContext {
  @override
  Artifacts get artifacts => globals.artifacts!;

  @override
  BotDetector get botDetector => globals.botDetector;

  @override
  Cache get cache => globals.cache;

  @override
  Config get config => globals.config;

  @override
  CustomDevicesConfig get customDevicesConfig => globals.customDevicesConfig;

  @override
  FileSystemUtils get fileSystemUtils => globals.fsUtils;

  @override
  FlutterVersion get flutterVersion => globals.flutterVersion;

  @override
  FileSystem get fs => globals.fs;

  @override
  Git get git => globals.git;

  @override
  LocalEngineLocator get localEngineLocator =>
      globals.localEngineLocator ?? _fallbackLocalEngineLocator;

  late final _fallbackLocalEngineLocator = LocalEngineLocator(
    platform: platform,
    logger: logger,
    fileSystem: fs,
    flutterRoot: Cache.flutterRoot!,
    userMessages: userMessages,
  );

  @override
  Logger get logger => globals.logger;

  @override
  TestCompilerNativeAssetsBuilder? get nativeAssetsBuilder =>
      globals.nativeAssetsBuilder;

  @override
  OperatingSystemUtils get os => globals.os;

  @override
  OutputPreferences get outputPreferences => globals.outputPreferences;

  @override
  PersistentToolState get persistentToolState =>
      globals.persistentToolState ?? _fallbackPersistentToolState;

  late final _fallbackPersistentToolState = PersistentToolState(
    fileSystem: fs,
    logger: logger,
    platform: platform,
  );

  @override
  Platform get platform => globals.platform;

  @override
  PreRunValidator get preRunValidator => globals.preRunValidator;

  @override
  ProcessInfo get processInfo => globals.processInfo;

  @override
  ProcessManager get processManager => globals.processManager;

  @override
  ProcessUtils get processUtils => globals.processUtils;

  @override
  FlutterProjectFactory get projectFactory => globals.projectFactory;

  @override
  ShutdownHooks get shutdownHooks => globals.shutdownHooks;

  @override
  Signals get signals => globals.signals;

  @override
  Stdio get stdio => globals.stdio;

  @override
  SystemClock get systemClock => globals.systemClock;

  @override
  AnsiTerminal get terminal => globals.terminal;

  @override
  UserMessages get userMessages => globals.userMessages;
}
