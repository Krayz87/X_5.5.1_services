.class public final Lcom/android/server/SystemServer;
.super Ljava/lang/Object;
.source "SystemServer.java"


# static fields
.field private static final ACCESSIBILITY_MANAGER_SERVICE_CLASS:Ljava/lang/String; = "com.android.server.accessibility.AccessibilityManagerService$Lifecycle"

.field private static final ACCOUNT_SERVICE_CLASS:Ljava/lang/String; = "com.android.server.accounts.AccountManagerService$Lifecycle"

.field private static final ADB_SERVICE_CLASS:Ljava/lang/String; = "com.android.server.adb.AdbService$Lifecycle"

.field private static final APPWIDGET_SERVICE_CLASS:Ljava/lang/String; = "com.android.server.appwidget.AppWidgetService"

.field private static final APP_PREDICTION_MANAGER_SERVICE_CLASS:Ljava/lang/String; = "com.android.server.appprediction.AppPredictionManagerService"

.field private static final AUTO_FILL_MANAGER_SERVICE_CLASS:Ljava/lang/String; = "com.android.server.autofill.AutofillManagerService"

.field private static final BACKUP_MANAGER_SERVICE_CLASS:Ljava/lang/String; = "com.android.server.backup.BackupManagerService$Lifecycle"

.field private static final BLOB_STORE_MANAGER_SERVICE_CLASS:Ljava/lang/String; = "com.android.server.blob.BlobStoreManagerService"

.field private static final BLOCK_MAP_FILE:Ljava/lang/String; = "/cache/recovery/block.map"

.field private static final CAR_SERVICE_HELPER_SERVICE_CLASS:Ljava/lang/String; = "com.android.internal.car.CarServiceHelperService"

.field private static final COMPANION_DEVICE_MANAGER_SERVICE_CLASS:Ljava/lang/String; = "com.android.server.companion.CompanionDeviceManagerService"

.field private static final CONTENT_CAPTURE_MANAGER_SERVICE_CLASS:Ljava/lang/String; = "com.android.server.contentcapture.ContentCaptureManagerService"

.field private static final CONTENT_SERVICE_CLASS:Ljava/lang/String; = "com.android.server.content.ContentService$Lifecycle"

.field private static final CONTENT_SUGGESTIONS_SERVICE_CLASS:Ljava/lang/String; = "com.android.server.contentsuggestions.ContentSuggestionsManagerService"

.field private static final DEFAULT_SYSTEM_THEME:I = 0x1030403

.field private static final DEVICE_IDLE_CONTROLLER_CLASS:Ljava/lang/String; = "com.android.server.DeviceIdleController"

.field private static final EARLIEST_SUPPORTED_TIME:J = 0x5265c00L

.field private static final ENCRYPTED_STATE:Ljava/lang/String; = "1"

.field private static final ENCRYPTING_STATE:Ljava/lang/String; = "trigger_restart_min_framework"

.field private static final ETHERNET_SERVICE_CLASS:Ljava/lang/String; = "com.android.server.ethernet.EthernetService"

.field private static final GSI_RUNNING_PROP:Ljava/lang/String; = "ro.gsid.image_running"

.field private static final IOT_SERVICE_CLASS:Ljava/lang/String; = "com.android.things.server.IoTSystemService"

.field private static final JOB_SCHEDULER_SERVICE_CLASS:Ljava/lang/String; = "com.android.server.job.JobSchedulerService"

.field private static final LOCK_SETTINGS_SERVICE_CLASS:Ljava/lang/String; = "com.android.server.locksettings.LockSettingsService$Lifecycle"

.field private static final LOWPAN_SERVICE_CLASS:Ljava/lang/String; = "com.android.server.lowpan.LowpanService"

.field private static final MIDI_SERVICE_CLASS:Ljava/lang/String; = "com.android.server.midi.MidiService$Lifecycle"

.field private static final PERSISTENT_DATA_BLOCK_PROP:Ljava/lang/String; = "ro.frp.pst"

.field private static final PRINT_MANAGER_SERVICE_CLASS:Ljava/lang/String; = "com.android.server.print.PrintManagerService"

.field private static final ROLLBACK_MANAGER_SERVICE_CLASS:Ljava/lang/String; = "com.android.server.rollback.RollbackManagerService"

.field private static final SEARCH_MANAGER_SERVICE_CLASS:Ljava/lang/String; = "com.android.server.search.SearchManagerService$Lifecycle"

.field private static final SLICE_MANAGER_SERVICE_CLASS:Ljava/lang/String; = "com.android.server.slice.SliceManagerService$Lifecycle"

.field private static final SLOW_DELIVERY_THRESHOLD_MS:J = 0xc8L

.field private static final SLOW_DISPATCH_THRESHOLD_MS:J = 0x64L

.field private static final SNAPSHOT_INTERVAL:J = 0x36ee80L

.field private static final START_BLOB_STORE_SERVICE:Ljava/lang/String; = "startBlobStoreManagerService"

.field private static final START_HIDL_SERVICES:Ljava/lang/String; = "StartHidlServices"

.field private static final START_SENSOR_SERVICE:Ljava/lang/String; = "StartSensorService"

.field private static final STATS_COMPANION_APEX_PATH:Ljava/lang/String; = "/apex/com.android.os.statsd/javalib/service-statsd.jar"

.field private static final STATS_COMPANION_LIFECYCLE_CLASS:Ljava/lang/String; = "com.android.server.stats.StatsCompanion$Lifecycle"

.field private static final STATS_PULL_ATOM_SERVICE_CLASS:Ljava/lang/String; = "com.android.server.stats.pull.StatsPullAtomService"

.field private static final STORAGE_MANAGER_SERVICE_CLASS:Ljava/lang/String; = "com.android.server.StorageManagerService$Lifecycle"

.field private static final STORAGE_STATS_SERVICE_CLASS:Ljava/lang/String; = "com.android.server.usage.StorageStatsService$Lifecycle"

.field private static final SYSPROP_START_COUNT:Ljava/lang/String; = "sys.system_server.start_count"

.field private static final SYSPROP_START_ELAPSED:Ljava/lang/String; = "sys.system_server.start_elapsed"

.field private static final SYSPROP_START_UPTIME:Ljava/lang/String; = "sys.system_server.start_uptime"

.field private static final SYSTEMHMI_MANAGER_SERVICE_CLASS:Ljava/lang/String; = "com.android.server.systemHMI.SystemHMIManagerService$Lifecycle"

.field private static final SYSTEM_CAPTIONS_MANAGER_SERVICE_CLASS:Ljava/lang/String; = "com.android.server.systemcaptions.SystemCaptionsManagerService"

.field private static final TAG:Ljava/lang/String; = "SystemServer"

.field private static final TETHERING_CONNECTOR_CLASS:Ljava/lang/String; = "android.net.ITetheringConnector"

.field private static final THERMAL_OBSERVER_CLASS:Ljava/lang/String; = "com.google.android.clockwork.ThermalObserver"

.field private static final TIME_DETECTOR_SERVICE_CLASS:Ljava/lang/String; = "com.android.server.timedetector.TimeDetectorService$Lifecycle"

.field private static final TIME_ZONE_DETECTOR_SERVICE_CLASS:Ljava/lang/String; = "com.android.server.timezonedetector.TimeZoneDetectorService$Lifecycle"

.field private static final TIME_ZONE_RULES_MANAGER_SERVICE_CLASS:Ljava/lang/String; = "com.android.server.timezone.RulesManagerService$Lifecycle"

.field private static final UNCRYPT_PACKAGE_FILE:Ljava/lang/String; = "/cache/recovery/uncrypt_file"

.field private static final USB_SERVICE_CLASS:Ljava/lang/String; = "com.android.server.usb.UsbService$Lifecycle"

.field private static final VOICE_RECOGNITION_MANAGER_SERVICE_CLASS:Ljava/lang/String; = "com.android.server.voiceinteraction.VoiceInteractionManagerService"

.field private static final WALLPAPER_SERVICE_CLASS:Ljava/lang/String; = "com.android.server.wallpaper.WallpaperManagerService$Lifecycle"

.field private static final WEAR_CONNECTIVITY_SERVICE_CLASS:Ljava/lang/String; = "com.android.clockwork.connectivity.WearConnectivityService"

.field private static final WEAR_DISPLAY_SERVICE_CLASS:Ljava/lang/String; = "com.google.android.clockwork.display.WearDisplayService"

.field private static final WEAR_GLOBAL_ACTIONS_SERVICE_CLASS:Ljava/lang/String; = "com.android.clockwork.globalactions.GlobalActionsService"

.field private static final WEAR_LEFTY_SERVICE_CLASS:Ljava/lang/String; = "com.google.android.clockwork.lefty.WearLeftyService"

.field private static final WEAR_POWER_SERVICE_CLASS:Ljava/lang/String; = "com.android.clockwork.power.WearPowerService"

.field private static final WEAR_SIDEKICK_SERVICE_CLASS:Ljava/lang/String; = "com.google.android.clockwork.sidekick.SidekickService"

.field private static final WEAR_TIME_SERVICE_CLASS:Ljava/lang/String; = "com.google.android.clockwork.time.WearTimeService"

.field private static final WIFI_APEX_SERVICE_JAR_PATH:Ljava/lang/String; = "/apex/com.android.wifi/javalib/service-wifi.jar"

.field private static final WIFI_AWARE_SERVICE_CLASS:Ljava/lang/String; = "com.android.server.wifi.aware.WifiAwareService"

.field private static final WIFI_P2P_SERVICE_CLASS:Ljava/lang/String; = "com.android.server.wifi.p2p.WifiP2pService"

.field private static final WIFI_RTT_SERVICE_CLASS:Ljava/lang/String; = "com.android.server.wifi.rtt.RttService"

.field private static final WIFI_SCANNING_SERVICE_CLASS:Ljava/lang/String; = "com.android.server.wifi.scanner.WifiScanningService"

.field private static final WIFI_SERVICE_CLASS:Ljava/lang/String; = "com.android.server.wifi.WifiService"

.field private static final sMaxBinderThreads:I = 0x2f

.field private static sPendingWtfs:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Landroid/util/Pair<",
            "Ljava/lang/String;",
            "Landroid/app/ApplicationErrorReport$CrashInfo;",
            ">;>;"
        }
    .end annotation
.end field


# instance fields
.field private mActivityManagerService:Lcom/android/server/am/ActivityManagerService;

.field private mBlobStoreServiceStart:Ljava/util/concurrent/Future;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/Future<",
            "*>;"
        }
    .end annotation
.end field

.field private mContentResolver:Landroid/content/ContentResolver;

.field private mDataLoaderManagerService:Lcom/android/server/pm/DataLoaderManagerService;

.field private mDisplayManagerService:Lcom/android/server/display/DisplayManagerService;

.field private mEntropyMixer:Lcom/android/server/EntropyMixer;

.field private final mFactoryTestMode:I

.field private mFirstBoot:Z

.field private mIncrementalServiceHandle:J

.field private mOnlyCore:Z

.field private mPackageManager:Landroid/content/pm/PackageManager;

.field private mPackageManagerService:Lcom/android/server/pm/PackageManagerService;

.field private mPowerManagerService:Lcom/android/server/power/PowerManagerService;

.field private mProfilerSnapshotTimer:Ljava/util/Timer;

.field private final mRuntimeRestart:Z

.field private final mRuntimeStartElapsedTime:J

.field private final mRuntimeStartUptime:J

.field private mSensorServiceStart:Ljava/util/concurrent/Future;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/Future<",
            "*>;"
        }
    .end annotation
.end field

.field private final mStartCount:I

.field private mSystemContext:Landroid/content/Context;

.field private mSystemServiceManager:Lcom/android/server/SystemServiceManager;

.field private mWebViewUpdateService:Lcom/android/server/webkit/WebViewUpdateService;

.field private mWindowManagerGlobalLock:Lcom/android/server/wm/WindowManagerGlobalLock;

.field private mZygotePreload:Ljava/util/concurrent/Future;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/Future<",
            "*>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 4

    .line 428
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 364
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/android/server/SystemServer;->mIncrementalServiceHandle:J

    .line 430
    invoke-static {}, Landroid/os/FactoryTest;->getMode()I

    move-result v0

    iput v0, p0, Lcom/android/server/SystemServer;->mFactoryTestMode:I

    .line 435
    const-string/jumbo v0, "sys.system_server.start_count"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/android/server/SystemServer;->mStartCount:I

    .line 436
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/server/SystemServer;->mRuntimeStartElapsedTime:J

    .line 437
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/server/SystemServer;->mRuntimeStartUptime:J

    .line 438
    iget-wide v2, p0, Lcom/android/server/SystemServer;->mRuntimeStartElapsedTime:J

    invoke-static {v2, v3, v0, v1}, Landroid/os/Process;->setStartTimes(JJ)V

    .line 444
    const-string/jumbo v0, "sys.boot_completed"

    invoke-static {v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "1"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/server/SystemServer;->mRuntimeRestart:Z

    .line 445
    return-void
.end method

.method private createSystemContext()V
    .locals 3

    .line 723
    invoke-static {}, Landroid/app/ActivityThread;->systemMain()Landroid/app/ActivityThread;

    move-result-object v0

    .line 724
    .local v0, "activityThread":Landroid/app/ActivityThread;
    invoke-virtual {v0}, Landroid/app/ActivityThread;->getSystemContext()Landroid/app/ContextImpl;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/SystemServer;->mSystemContext:Landroid/content/Context;

    .line 725
    const v2, 0x1030403

    invoke-virtual {v1, v2}, Landroid/content/Context;->setTheme(I)V

    .line 727
    invoke-virtual {v0}, Landroid/app/ActivityThread;->getSystemUiContext()Landroid/app/ContextImpl;

    move-result-object v1

    .line 728
    .local v1, "systemUiContext":Landroid/content/Context;
    invoke-virtual {v1, v2}, Landroid/content/Context;->setTheme(I)V

    .line 729
    return-void
.end method

.method private deviceHasConfigString(Landroid/content/Context;I)Z
    .locals 2
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "resId"    # I

    .line 2561
    invoke-virtual {p1, p2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 2562
    .local v0, "serviceName":Ljava/lang/String;
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    return v1
.end method

.method private static handleEarlySystemWtf(Landroid/os/IBinder;Ljava/lang/String;ZLandroid/app/ApplicationErrorReport$ParcelableCrashInfo;I)Z
    .locals 8
    .param p0, "app"    # Landroid/os/IBinder;
    .param p1, "tag"    # Ljava/lang/String;
    .param p2, "system"    # Z
    .param p3, "crashInfo"    # Landroid/app/ApplicationErrorReport$ParcelableCrashInfo;
    .param p4, "immediateCallerPid"    # I

    .line 2640
    const-string/jumbo v0, "system_server"

    .line 2641
    .local v0, "processName":Ljava/lang/String;
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v7

    .line 2643
    .local v7, "myPid":I
    const/16 v1, 0x3e8

    invoke-static {v1}, Landroid/os/UserHandle;->getUserId(I)I

    move-result v1

    iget-object v6, p3, Landroid/app/ApplicationErrorReport$ParcelableCrashInfo;->exceptionMessage:Ljava/lang/String;

    const-string/jumbo v3, "system_server"

    const/4 v4, -0x1

    move v2, v7

    move-object v5, p1

    invoke-static/range {v1 .. v6}, Lcom/android/server/am/EventLogTags;->writeAmWtf(IILjava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    .line 2646
    const/16 v1, 0x50

    const/16 v2, 0x3e8

    const-string/jumbo v4, "system_server"

    const/4 v6, 0x3

    move-object v3, p1

    move v5, v7

    invoke-static/range {v1 .. v6}, Lcom/android/internal/util/FrameworkStatsLog;->write(IILjava/lang/String;Ljava/lang/String;II)V

    .line 2649
    const-class v1, Lcom/android/server/SystemServer;

    monitor-enter v1

    .line 2650
    :try_start_0
    sget-object v2, Lcom/android/server/SystemServer;->sPendingWtfs:Ljava/util/LinkedList;

    if-nez v2, :cond_0

    .line 2651
    new-instance v2, Ljava/util/LinkedList;

    invoke-direct {v2}, Ljava/util/LinkedList;-><init>()V

    sput-object v2, Lcom/android/server/SystemServer;->sPendingWtfs:Ljava/util/LinkedList;

    .line 2653
    :cond_0
    sget-object v2, Lcom/android/server/SystemServer;->sPendingWtfs:Ljava/util/LinkedList;

    new-instance v3, Landroid/util/Pair;

    invoke-direct {v3, p1, p3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v2, v3}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    .line 2654
    monitor-exit v1

    .line 2655
    const/4 v1, 0x0

    return v1

    .line 2654
    :catchall_0
    move-exception v2

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v2
.end method

.method private static native initZygoteChildHeapProfiling()V
.end method

.method private isFirstBootOrUpgrade()Z
    .locals 1

    .line 660
    iget-object v0, p0, Lcom/android/server/SystemServer;->mPackageManagerService:Lcom/android/server/pm/PackageManagerService;

    invoke-virtual {v0}, Lcom/android/server/pm/PackageManagerService;->isFirstBoot()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/android/server/SystemServer;->mPackageManagerService:Lcom/android/server/pm/PackageManagerService;

    invoke-virtual {v0}, Lcom/android/server/pm/PackageManagerService;->isDeviceUpgrading()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method public static synthetic lambda$-CPwHnC0JLmQ1R_LlAGbc_jvNjw(Landroid/os/IBinder;Ljava/lang/String;ZLandroid/app/ApplicationErrorReport$ParcelableCrashInfo;I)Z
    .locals 0

    invoke-static {p0, p1, p2, p3, p4}, Lcom/android/server/SystemServer;->handleEarlySystemWtf(Landroid/os/IBinder;Ljava/lang/String;ZLandroid/app/ApplicationErrorReport$ParcelableCrashInfo;I)Z

    move-result p0

    return p0
.end method

.method static synthetic lambda$startBootstrapServices$0()V
    .locals 2

    .line 968
    invoke-static {}, Lcom/android/server/utils/TimingsTraceAndSlog;->newAsyncLog()Lcom/android/server/utils/TimingsTraceAndSlog;

    move-result-object v0

    .line 969
    .local v0, "traceLog":Lcom/android/server/utils/TimingsTraceAndSlog;
    const-string v1, "StartSensorService"

    invoke-virtual {v0, v1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 970
    invoke-static {}, Lcom/android/server/SystemServer;->startSensorService()V

    .line 971
    invoke-virtual {v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 972
    return-void
.end method

.method static synthetic lambda$startOtherServices$1()V
    .locals 5

    .line 1102
    const-string v0, "SecondaryZygotePreload"

    const-string v1, "SystemServer"

    :try_start_0
    invoke-static {v1, v0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1103
    invoke-static {}, Lcom/android/server/utils/TimingsTraceAndSlog;->newAsyncLog()Lcom/android/server/utils/TimingsTraceAndSlog;

    move-result-object v2

    .line 1104
    .local v2, "traceLog":Lcom/android/server/utils/TimingsTraceAndSlog;
    invoke-virtual {v2, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1105
    sget-object v0, Landroid/os/Process;->ZYGOTE_PROCESS:Landroid/os/ZygoteProcess;

    sget-object v3, Landroid/os/Build;->SUPPORTED_32_BIT_ABIS:[Ljava/lang/String;

    const/4 v4, 0x0

    aget-object v3, v3, v4

    invoke-virtual {v0, v3}, Landroid/os/ZygoteProcess;->preloadDefault(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 1106
    const-string v0, "Unable to preload default resources"

    invoke-static {v1, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1108
    :cond_0
    invoke-virtual {v2}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 1111
    .end local v2    # "traceLog":Lcom/android/server/utils/TimingsTraceAndSlog;
    goto :goto_0

    .line 1109
    :catch_0
    move-exception v0

    .line 1110
    .local v0, "ex":Ljava/lang/Exception;
    const-string v2, "Exception preloading default resources"

    invoke-static {v1, v2, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1112
    .end local v0    # "ex":Ljava/lang/Exception;
    :goto_0
    return-void
.end method

.method static synthetic lambda$startOtherServices$2()V
    .locals 2

    .line 1218
    invoke-static {}, Lcom/android/server/utils/TimingsTraceAndSlog;->newAsyncLog()Lcom/android/server/utils/TimingsTraceAndSlog;

    move-result-object v0

    .line 1219
    .local v0, "traceLog":Lcom/android/server/utils/TimingsTraceAndSlog;
    const-string v1, "StartHidlServices"

    invoke-virtual {v0, v1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1220
    invoke-static {}, Lcom/android/server/SystemServer;->startHidlServices()V

    .line 1221
    invoke-virtual {v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 1222
    return-void
.end method

.method static synthetic lambda$startOtherServices$5(Landroid/os/IBinder;)V
    .locals 3
    .param p0, "service"    # Landroid/os/IBinder;

    .line 2459
    const-string/jumbo v0, "tethering"

    const/4 v1, 0x0

    const/4 v2, 0x6

    invoke-static {v0, p0, v1, v2}, Landroid/os/ServiceManager;->addService(Ljava/lang/String;Landroid/os/IBinder;ZI)V

    .line 2462
    return-void
.end method

.method public static main([Ljava/lang/String;)V
    .locals 1
    .param p0, "args"    # [Ljava/lang/String;

    .line 425
    new-instance v0, Lcom/android/server/SystemServer;

    invoke-direct {v0}, Lcom/android/server/SystemServer;-><init>()V

    invoke-direct {v0}, Lcom/android/server/SystemServer;->run()V

    .line 426
    return-void
.end method

.method private performPendingShutdown()V
    .locals 9

    .line 669
    const-string v0, "SystemServer"

    const-string/jumbo v1, "sys.shutdown.requested"

    const-string v2, ""

    invoke-static {v1, v2}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 671
    .local v1, "shutdownAction":Ljava/lang/String;
    if-eqz v1, :cond_3

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_3

    .line 672
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/16 v4, 0x31

    const/4 v5, 0x1

    if-ne v3, v4, :cond_0

    move v3, v5

    goto :goto_0

    :cond_0
    move v3, v2

    .line 675
    .local v3, "reboot":Z
    :goto_0
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v4

    if-le v4, v5, :cond_1

    .line 676
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v4

    invoke-virtual {v1, v5, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    .local v4, "reason":Ljava/lang/String;
    goto :goto_1

    .line 678
    .end local v4    # "reason":Ljava/lang/String;
    :cond_1
    const/4 v4, 0x0

    .line 686
    .restart local v4    # "reason":Ljava/lang/String;
    :goto_1
    if-eqz v4, :cond_2

    const-string/jumbo v6, "recovery-update"

    invoke-virtual {v4, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_2

    .line 687
    new-instance v6, Ljava/io/File;

    const-string v7, "/cache/recovery/uncrypt_file"

    invoke-direct {v6, v7}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 688
    .local v6, "packageFile":Ljava/io/File;
    invoke-virtual {v6}, Ljava/io/File;->exists()Z

    move-result v7

    if-eqz v7, :cond_2

    .line 689
    const/4 v7, 0x0

    .line 691
    .local v7, "filename":Ljava/lang/String;
    const/4 v8, 0x0

    :try_start_0
    invoke-static {v6, v2, v8}, Landroid/os/FileUtils;->readTextFile(Ljava/io/File;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v2
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    move-object v7, v2

    .line 694
    goto :goto_2

    .line 692
    :catch_0
    move-exception v2

    .line 693
    .local v2, "e":Ljava/io/IOException;
    const-string v8, "Error reading uncrypt package file"

    invoke-static {v0, v8, v2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 696
    .end local v2    # "e":Ljava/io/IOException;
    :goto_2
    if-eqz v7, :cond_2

    const-string v2, "/data"

    invoke-virtual {v7, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 697
    new-instance v2, Ljava/io/File;

    const-string v8, "/cache/recovery/block.map"

    invoke-direct {v2, v8}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_2

    .line 698
    const-string v2, "Can\'t find block map file, uncrypt failed or unexpected runtime restart?"

    invoke-static {v0, v2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 700
    return-void

    .line 705
    .end local v6    # "packageFile":Ljava/io/File;
    .end local v7    # "filename":Ljava/lang/String;
    :cond_2
    new-instance v0, Lcom/android/server/SystemServer$1;

    invoke-direct {v0, p0, v3, v4}, Lcom/android/server/SystemServer$1;-><init>(Lcom/android/server/SystemServer;ZLjava/lang/String;)V

    .line 715
    .local v0, "runnable":Ljava/lang/Runnable;
    invoke-static {}, Lcom/android/server/UiThread;->getHandler()Landroid/os/Handler;

    move-result-object v2

    invoke-static {v2, v0}, Landroid/os/Message;->obtain(Landroid/os/Handler;Ljava/lang/Runnable;)Landroid/os/Message;

    move-result-object v2

    .line 716
    .local v2, "msg":Landroid/os/Message;
    invoke-virtual {v2, v5}, Landroid/os/Message;->setAsynchronous(Z)V

    .line 717
    invoke-static {}, Lcom/android/server/UiThread;->getHandler()Landroid/os/Handler;

    move-result-object v5

    invoke-virtual {v5, v2}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 720
    .end local v0    # "runnable":Ljava/lang/Runnable;
    .end local v2    # "msg":Landroid/os/Message;
    .end local v3    # "reboot":Z
    .end local v4    # "reason":Ljava/lang/String;
    :cond_3
    return-void
.end method

.method private reportWtf(Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 3
    .param p1, "msg"    # Ljava/lang/String;
    .param p2, "e"    # Ljava/lang/Throwable;

    .line 664
    const-string v0, "SystemServer"

    const-string v1, "***********************************************"

    invoke-static {v0, v1}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 665
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "BOOT FAILURE "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1, p2}, Landroid/util/Slog;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 666
    return-void
.end method

.method private run()V
    .locals 22

    .line 448
    move-object/from16 v1, p0

    const-string/jumbo v0, "persist.sys.language"

    const-string/jumbo v2, "persist.sys.timezone"

    const-string v3, "]"

    const-string v4, "SystemServer"

    const-string v5, ""

    new-instance v6, Lcom/android/server/utils/TimingsTraceAndSlog;

    invoke-direct {v6}, Lcom/android/server/utils/TimingsTraceAndSlog;-><init>()V

    .line 450
    .local v6, "t":Lcom/android/server/utils/TimingsTraceAndSlog;
    :try_start_0
    const-string v7, "InitBeforeStartServices"

    invoke-virtual {v6, v7}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 453
    const-string/jumbo v7, "sys.system_server.start_count"

    iget v8, v1, Lcom/android/server/SystemServer;->mStartCount:I

    invoke-static {v8}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 454
    const-string/jumbo v7, "sys.system_server.start_elapsed"

    iget-wide v8, v1, Lcom/android/server/SystemServer;->mRuntimeStartElapsedTime:J

    invoke-static {v8, v9}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 455
    const-string/jumbo v7, "sys.system_server.start_uptime"

    iget-wide v8, v1, Lcom/android/server/SystemServer;->mRuntimeStartUptime:J

    invoke-static {v8, v9}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 457
    const/16 v7, 0xbc3

    const/4 v8, 0x3

    new-array v8, v8, [Ljava/lang/Object;

    iget v9, v1, Lcom/android/server/SystemServer;->mStartCount:I

    .line 458
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    const/4 v10, 0x0

    aput-object v9, v8, v10

    iget-wide v11, v1, Lcom/android/server/SystemServer;->mRuntimeStartUptime:J

    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    const/4 v11, 0x1

    aput-object v9, v8, v11

    const/4 v9, 0x2

    iget-wide v12, v1, Lcom/android/server/SystemServer;->mRuntimeStartElapsedTime:J

    invoke-static {v12, v13}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v12

    aput-object v12, v8, v9

    .line 457
    invoke-static {v7, v8}, Landroid/util/EventLog;->writeEvent(I[Ljava/lang/Object;)I

    .line 467
    const-string/jumbo v7, "ro.build.hint.variant"

    invoke-static {v7, v5}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 468
    .local v7, "hintVariant":Ljava/lang/String;
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Version Hint  Variant: ["

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v4, v8}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 470
    const-string/jumbo v8, "ro.build.hint.version"

    invoke-static {v8, v5}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 471
    .local v8, "hintVersion":Ljava/lang/String;
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "Version Hint  Version: ["

    invoke-virtual {v9, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 479
    invoke-static {v2}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    .line 480
    .local v3, "timezoneProperty":Ljava/lang/String;
    if-eqz v3, :cond_0

    :try_start_1
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v9
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v9, :cond_1

    goto :goto_0

    .line 614
    .end local v3    # "timezoneProperty":Ljava/lang/String;
    .end local v7    # "hintVariant":Ljava/lang/String;
    .end local v8    # "hintVersion":Ljava/lang/String;
    :catchall_0
    move-exception v0

    move-object v9, v6

    goto/16 :goto_2

    .line 481
    .restart local v3    # "timezoneProperty":Ljava/lang/String;
    .restart local v7    # "hintVariant":Ljava/lang/String;
    .restart local v8    # "hintVersion":Ljava/lang/String;
    :cond_0
    :goto_0
    :try_start_2
    const-string v9, "Timezone not set; setting to GMT."

    invoke-static {v4, v9}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 482
    const-string v9, "GMT"

    invoke-static {v2, v9}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 493
    :cond_1
    invoke-static {v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_4

    if-nez v2, :cond_2

    .line 494
    :try_start_3
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/Locale;->toLanguageTag()Ljava/lang/String;

    move-result-object v2

    .line 496
    .local v2, "languageTag":Ljava/lang/String;
    const-string/jumbo v9, "persist.sys.locale"

    invoke-static {v9, v2}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 497
    invoke-static {v0, v5}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 498
    const-string/jumbo v0, "persist.sys.country"

    invoke-static {v0, v5}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 499
    const-string/jumbo v0, "persist.sys.localevar"

    invoke-static {v0, v5}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 503
    .end local v2    # "languageTag":Ljava/lang/String;
    :cond_2
    :try_start_4
    invoke-static {v11}, Landroid/os/Binder;->setWarnOnBlocking(Z)V

    .line 505
    invoke-static {}, Landroid/content/pm/PackageItemInfo;->forceSafeLabels()V

    .line 508
    const-string v0, "FULL"

    sput-object v0, Landroid/database/sqlite/SQLiteGlobal;->sDefaultSyncMode:Ljava/lang/String;

    .line 511
    const/4 v2, 0x0

    invoke-static {v2}, Landroid/database/sqlite/SQLiteCompatibilityWalFlags;->init(Ljava/lang/String;)V

    .line 514
    const-string v0, "Entered the Android system server!"

    invoke-static {v4, v0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 515
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v12

    .line 516
    .local v12, "uptimeMillis":J
    const/16 v0, 0xbc2

    invoke-static {v0, v12, v13}, Landroid/util/EventLog;->writeEvent(IJ)I

    .line 517
    iget-boolean v0, v1, Lcom/android/server/SystemServer;->mRuntimeRestart:Z
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    const/16 v5, 0xf0

    if-nez v0, :cond_3

    .line 518
    const/16 v0, 0x13

    :try_start_5
    invoke-static {v5, v0, v12, v13}, Lcom/android/internal/util/FrameworkStatsLog;->write(IIJ)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 531
    :cond_3
    :try_start_6
    const-string/jumbo v0, "persist.sys.dalvik.vm.lib.2"

    invoke-static {}, Ldalvik/system/VMRuntime;->getRuntime()Ldalvik/system/VMRuntime;

    move-result-object v9

    invoke-virtual {v9}, Ldalvik/system/VMRuntime;->vmLibrary()Ljava/lang/String;

    move-result-object v9

    invoke-static {v0, v9}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 534
    invoke-static {}, Ldalvik/system/VMRuntime;->getRuntime()Ldalvik/system/VMRuntime;

    move-result-object v0

    invoke-virtual {v0}, Ldalvik/system/VMRuntime;->clearGrowthLimit()V

    .line 538
    invoke-static {}, Landroid/os/Build;->ensureFingerprintProperty()V

    .line 542
    invoke-static {v11}, Landroid/os/Environment;->setUserRequired(Z)V

    .line 546
    invoke-static {v11}, Landroid/os/BaseBundle;->setShouldDefuse(Z)V

    .line 549
    invoke-static {v11}, Landroid/os/Parcel;->setStackTraceParceling(Z)V

    .line 552
    invoke-static {v11}, Lcom/android/internal/os/BinderInternal;->disableBackgroundScheduling(Z)V

    .line 555
    const/16 v0, 0x2f

    invoke-static {v0}, Lcom/android/internal/os/BinderInternal;->setMaxThreads(I)V

    .line 558
    const/4 v0, -0x2

    invoke-static {v0}, Landroid/os/Process;->setThreadPriority(I)V

    .line 560
    invoke-static {v10}, Landroid/os/Process;->setCanSelfBackground(Z)V

    .line 561
    invoke-static {}, Landroid/os/Looper;->prepareMainLooper()V

    .line 562
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    const-wide/16 v14, 0x64

    move-object v9, v6

    .end local v6    # "t":Lcom/android/server/utils/TimingsTraceAndSlog;
    .local v9, "t":Lcom/android/server/utils/TimingsTraceAndSlog;
    const-wide/16 v5, 0xc8

    :try_start_7
    invoke-virtual {v0, v14, v15, v5, v6}, Landroid/os/Looper;->setSlowLogThresholdMs(JJ)V

    .line 565
    sput-boolean v11, Landroid/app/SystemServiceRegistry;->sEnableServiceNotFoundWtf:Z

    .line 568
    const-string v0, "android_servers"

    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    .line 571
    invoke-static {}, Lcom/android/server/SystemServer;->initZygoteChildHeapProfiling()V

    .line 574
    sget-boolean v0, Landroid/os/Build;->IS_DEBUGGABLE:Z

    if-eqz v0, :cond_4

    .line 575
    invoke-static {}, Lcom/android/server/SystemServer;->spawnFdLeakCheckThread()V

    .line 580
    :cond_4
    invoke-direct/range {p0 .. p0}, Lcom/android/server/SystemServer;->performPendingShutdown()V

    .line 583
    invoke-direct/range {p0 .. p0}, Lcom/android/server/SystemServer;->createSystemContext()V

    .line 586
    invoke-static {}, Landroid/app/ActivityThread;->initializeMainlineModules()V

    .line 589
    new-instance v0, Lcom/android/server/SystemServiceManager;

    iget-object v5, v1, Lcom/android/server/SystemServer;->mSystemContext:Landroid/content/Context;

    invoke-direct {v0, v5}, Lcom/android/server/SystemServiceManager;-><init>(Landroid/content/Context;)V

    iput-object v0, v1, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    .line 590
    iget-boolean v5, v1, Lcom/android/server/SystemServer;->mRuntimeRestart:Z

    iget-wide v14, v1, Lcom/android/server/SystemServer;->mRuntimeStartElapsedTime:J

    move-object v6, v3

    .end local v3    # "timezoneProperty":Ljava/lang/String;
    .local v6, "timezoneProperty":Ljava/lang/String;
    iget-wide v2, v1, Lcom/android/server/SystemServer;->mRuntimeStartUptime:J

    move-object/from16 v16, v0

    move/from16 v17, v5

    move-wide/from16 v18, v14

    move-wide/from16 v20, v2

    invoke-virtual/range {v16 .. v21}, Lcom/android/server/SystemServiceManager;->setStartInfo(ZJJ)V

    .line 592
    const-class v0, Lcom/android/server/SystemServiceManager;

    iget-object v2, v1, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    invoke-static {v0, v2}, Lcom/android/server/LocalServices;->addService(Ljava/lang/Class;Ljava/lang/Object;)V

    .line 594
    invoke-static {}, Lcom/android/server/SystemServerInitThreadPool;->start()V

    .line 596
    sget-boolean v0, Landroid/os/Build;->IS_DEBUGGABLE:Z
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    const-string v2, "System"

    if-eqz v0, :cond_5

    .line 598
    :try_start_8
    const-string/jumbo v0, "persist.sys.dalvik.jvmtiagent"

    invoke-static {v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    move-object v3, v0

    .line 599
    .local v3, "jvmtiAgent":Ljava/lang/String;
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_5

    .line 600
    const/16 v0, 0x3d

    invoke-virtual {v3, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    move v5, v0

    .line 601
    .local v5, "equalIndex":I
    invoke-virtual {v3, v10, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    move-object v10, v0

    .line 602
    .local v10, "libraryPath":Ljava/lang/String;
    add-int/lit8 v0, v5, 0x1

    .line 603
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v14

    invoke-virtual {v3, v0, v14}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    move-object v14, v0

    .line 606
    .local v14, "parameterList":Ljava/lang/String;
    const/4 v11, 0x0

    :try_start_9
    invoke-static {v10, v14, v11}, Landroid/os/Debug;->attachJvmtiAgent(Ljava/lang/String;Ljava/lang/String;Ljava/lang/ClassLoader;)V
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_0
    .catchall {:try_start_9 .. :try_end_9} :catchall_3

    .line 610
    goto :goto_1

    .line 607
    :catch_0
    move-exception v0

    move-object v15, v0

    move-object v0, v15

    .line 608
    .local v0, "e":Ljava/lang/Exception;
    :try_start_a
    const-string v15, "*************************************************"

    invoke-static {v2, v15}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 609
    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "********** Failed to load jvmti plugin: "

    invoke-virtual {v15, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v2, v11}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_3

    .line 614
    .end local v0    # "e":Ljava/lang/Exception;
    .end local v3    # "jvmtiAgent":Ljava/lang/String;
    .end local v5    # "equalIndex":I
    .end local v6    # "timezoneProperty":Ljava/lang/String;
    .end local v7    # "hintVariant":Ljava/lang/String;
    .end local v8    # "hintVersion":Ljava/lang/String;
    .end local v10    # "libraryPath":Ljava/lang/String;
    .end local v12    # "uptimeMillis":J
    .end local v14    # "parameterList":Ljava/lang/String;
    :cond_5
    :goto_1
    invoke-virtual {v9}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 615
    nop

    .line 618
    sget-object v0, Lcom/android/server/-$$Lambda$SystemServer$-CPwHnC0JLmQ1R_LlAGbc_jvNjw;->INSTANCE:Lcom/android/server/-$$Lambda$SystemServer$-CPwHnC0JLmQ1R_LlAGbc_jvNjw;

    invoke-static {v0}, Lcom/android/internal/os/RuntimeInit;->setDefaultApplicationWtfHandler(Lcom/android/internal/os/RuntimeInit$ApplicationWtfHandler;)V

    .line 622
    :try_start_b
    const-string v0, "StartServices"

    invoke-virtual {v9, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 623
    invoke-direct {v1, v9}, Lcom/android/server/SystemServer;->startBootstrapServices(Lcom/android/server/utils/TimingsTraceAndSlog;)V

    .line 624
    invoke-direct {v1, v9}, Lcom/android/server/SystemServer;->startCoreServices(Lcom/android/server/utils/TimingsTraceAndSlog;)V

    .line 625
    invoke-direct {v1, v9}, Lcom/android/server/SystemServer;->startOtherServices(Lcom/android/server/utils/TimingsTraceAndSlog;)V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_1

    .line 631
    invoke-virtual {v9}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 632
    nop

    .line 634
    const/4 v2, 0x0

    invoke-static {v2}, Landroid/os/StrictMode;->initVmDefaults(Landroid/content/pm/ApplicationInfo;)V

    .line 636
    iget-boolean v0, v1, Lcom/android/server/SystemServer;->mRuntimeRestart:Z

    if-nez v0, :cond_6

    invoke-direct/range {p0 .. p0}, Lcom/android/server/SystemServer;->isFirstBootOrUpgrade()Z

    move-result v0

    if-nez v0, :cond_6

    .line 637
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    .line 638
    .local v2, "uptimeMillis":J
    const/16 v0, 0x14

    const/16 v5, 0xf0

    invoke-static {v5, v0, v2, v3}, Lcom/android/internal/util/FrameworkStatsLog;->write(IIJ)V

    .line 641
    const-wide/32 v5, 0xea60

    .line 642
    .local v5, "maxUptimeMillis":J
    const-wide/32 v7, 0xea60

    cmp-long v0, v2, v7

    if-lez v0, :cond_6

    .line 643
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "SystemServer init took too long. uptimeMillis="

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v7, "SystemServerTiming"

    invoke-static {v7, v0}, Landroid/util/Slog;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 650
    .end local v2    # "uptimeMillis":J
    .end local v5    # "maxUptimeMillis":J
    :cond_6
    invoke-static {}, Ldalvik/system/VMRuntime;->hasBootImageSpaces()Z

    move-result v0

    if-nez v0, :cond_7

    .line 651
    const-string v0, "Runtime is not running with a boot image!"

    invoke-static {v4, v0}, Landroid/util/Slog;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 655
    :cond_7
    invoke-static {}, Landroid/os/Looper;->loop()V

    .line 656
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v2, "Main thread loop unexpectedly exited"

    invoke-direct {v0, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 626
    :catchall_1
    move-exception v0

    .line 627
    .local v0, "ex":Ljava/lang/Throwable;
    :try_start_c
    const-string v3, "******************************************"

    invoke-static {v2, v3}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 628
    const-string v3, "************ Failure starting system services"

    invoke-static {v2, v3, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 629
    nop

    .end local v9    # "t":Lcom/android/server/utils/TimingsTraceAndSlog;
    .end local p0    # "this":Lcom/android/server/SystemServer;
    throw v0
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_2

    .line 631
    .end local v0    # "ex":Ljava/lang/Throwable;
    .restart local v9    # "t":Lcom/android/server/utils/TimingsTraceAndSlog;
    .restart local p0    # "this":Lcom/android/server/SystemServer;
    :catchall_2
    move-exception v0

    invoke-virtual {v9}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 632
    throw v0

    .line 614
    :catchall_3
    move-exception v0

    goto :goto_2

    .end local v9    # "t":Lcom/android/server/utils/TimingsTraceAndSlog;
    .local v6, "t":Lcom/android/server/utils/TimingsTraceAndSlog;
    :catchall_4
    move-exception v0

    move-object v9, v6

    .end local v6    # "t":Lcom/android/server/utils/TimingsTraceAndSlog;
    .restart local v9    # "t":Lcom/android/server/utils/TimingsTraceAndSlog;
    :goto_2
    invoke-virtual {v9}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 615
    throw v0
.end method

.method private static native setIncrementalServiceSystemReady(J)V
.end method

.method private static native spawnFdLeakCheckThread()V
.end method

.method private startAttentionService(Landroid/content/Context;Lcom/android/server/utils/TimingsTraceAndSlog;)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "t"    # Lcom/android/server/utils/TimingsTraceAndSlog;

    .line 2614
    invoke-static {p1}, Lcom/android/server/attention/AttentionManagerService;->isServiceConfigured(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 2615
    const-string v0, "SystemServer"

    const-string v1, "AttentionService is not configured on this device"

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2616
    return-void

    .line 2619
    :cond_0
    const-string v0, "StartAttentionManagerService"

    invoke-virtual {p2, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 2620
    iget-object v0, p0, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    const-class v1, Lcom/android/server/attention/AttentionManagerService;

    invoke-virtual {v0, v1}, Lcom/android/server/SystemServiceManager;->startService(Ljava/lang/Class;)Lcom/android/server/SystemService;

    .line 2621
    invoke-virtual {p2}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 2622
    return-void
.end method

.method private startBootstrapServices(Lcom/android/server/utils/TimingsTraceAndSlog;)V
    .locals 14
    .param p1, "t"    # Lcom/android/server/utils/TimingsTraceAndSlog;

    .line 738
    const-string/jumbo v0, "packagemanagermain"

    const-string/jumbo v1, "moveab"

    const-string/jumbo v2, "startBootstrapServices"

    invoke-virtual {p1, v2}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 742
    const-string v2, "StartWatchdog"

    invoke-virtual {p1, v2}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 743
    invoke-static {}, Lcom/android/server/Watchdog;->getInstance()Lcom/android/server/Watchdog;

    move-result-object v2

    .line 744
    .local v2, "watchdog":Lcom/android/server/Watchdog;
    invoke-virtual {v2}, Lcom/android/server/Watchdog;->start()V

    .line 745
    invoke-virtual {p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 747
    const-string v3, "SystemServer"

    const-string v4, "Reading configuration..."

    invoke-static {v3, v4}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 748
    const-string v4, "ReadingSystemConfig"

    .line 749
    .local v4, "TAG_SYSTEM_CONFIG":Ljava/lang/String;
    const-string v5, "ReadingSystemConfig"

    invoke-virtual {p1, v5}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 750
    sget-object v6, Lcom/android/server/-$$Lambda$YWiwiKm_Qgqb55C6tTuq_n2JzdY;->INSTANCE:Lcom/android/server/-$$Lambda$YWiwiKm_Qgqb55C6tTuq_n2JzdY;

    invoke-static {v6, v5}, Lcom/android/server/SystemServerInitThreadPool;->submit(Ljava/lang/Runnable;Ljava/lang/String;)Ljava/util/concurrent/Future;

    .line 751
    invoke-virtual {p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 755
    const-string v5, "PlatformCompat"

    invoke-virtual {p1, v5}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 756
    new-instance v5, Lcom/android/server/compat/PlatformCompat;

    iget-object v6, p0, Lcom/android/server/SystemServer;->mSystemContext:Landroid/content/Context;

    invoke-direct {v5, v6}, Lcom/android/server/compat/PlatformCompat;-><init>(Landroid/content/Context;)V

    .line 757
    .local v5, "platformCompat":Lcom/android/server/compat/PlatformCompat;
    const-string/jumbo v6, "platform_compat"

    invoke-static {v6, v5}, Landroid/os/ServiceManager;->addService(Ljava/lang/String;Landroid/os/IBinder;)V

    .line 758
    new-instance v6, Lcom/android/server/compat/PlatformCompatNative;

    invoke-direct {v6, v5}, Lcom/android/server/compat/PlatformCompatNative;-><init>(Lcom/android/server/compat/PlatformCompat;)V

    const-string/jumbo v7, "platform_compat_native"

    invoke-static {v7, v6}, Landroid/os/ServiceManager;->addService(Ljava/lang/String;Landroid/os/IBinder;)V

    .line 760
    const/4 v6, 0x0

    new-array v7, v6, [J

    invoke-static {v7}, Landroid/app/AppCompatCallbacks;->install([J)V

    .line 761
    invoke-virtual {p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 766
    const-string v7, "StartFileIntegrityService"

    invoke-virtual {p1, v7}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 767
    iget-object v7, p0, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    const-class v8, Lcom/android/server/security/FileIntegrityService;

    invoke-virtual {v7, v8}, Lcom/android/server/SystemServiceManager;->startService(Ljava/lang/Class;)Lcom/android/server/SystemService;

    .line 768
    invoke-virtual {p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 773
    const-string v7, "StartInstaller"

    invoke-virtual {p1, v7}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 774
    iget-object v7, p0, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    const-class v8, Lcom/android/server/pm/Installer;

    invoke-virtual {v7, v8}, Lcom/android/server/SystemServiceManager;->startService(Ljava/lang/Class;)Lcom/android/server/SystemService;

    move-result-object v7

    check-cast v7, Lcom/android/server/pm/Installer;

    .line 775
    .local v7, "installer":Lcom/android/server/pm/Installer;
    invoke-virtual {p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 779
    const-string v8, "DeviceIdentifiersPolicyService"

    invoke-virtual {p1, v8}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 780
    iget-object v8, p0, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    const-class v9, Lcom/android/server/os/DeviceIdentifiersPolicyService;

    invoke-virtual {v8, v9}, Lcom/android/server/SystemServiceManager;->startService(Ljava/lang/Class;)Lcom/android/server/SystemService;

    .line 781
    invoke-virtual {p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 784
    const-string v8, "UriGrantsManagerService"

    invoke-virtual {p1, v8}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 785
    iget-object v8, p0, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    const-class v9, Lcom/android/server/uri/UriGrantsManagerService$Lifecycle;

    invoke-virtual {v8, v9}, Lcom/android/server/SystemServiceManager;->startService(Ljava/lang/Class;)Lcom/android/server/SystemService;

    .line 786
    invoke-virtual {p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 789
    const-string v8, "StartActivityManager"

    invoke-virtual {p1, v8}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 791
    iget-object v8, p0, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    const-class v9, Lcom/android/server/wm/ActivityTaskManagerService$Lifecycle;

    invoke-virtual {v8, v9}, Lcom/android/server/SystemServiceManager;->startService(Ljava/lang/Class;)Lcom/android/server/SystemService;

    move-result-object v8

    check-cast v8, Lcom/android/server/wm/ActivityTaskManagerService$Lifecycle;

    .line 792
    invoke-virtual {v8}, Lcom/android/server/wm/ActivityTaskManagerService$Lifecycle;->getService()Lcom/android/server/wm/ActivityTaskManagerService;

    move-result-object v8

    .line 793
    .local v8, "atm":Lcom/android/server/wm/ActivityTaskManagerService;
    iget-object v9, p0, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    invoke-static {v9, v8}, Lcom/android/server/am/ActivityManagerService$Lifecycle;->startService(Lcom/android/server/SystemServiceManager;Lcom/android/server/wm/ActivityTaskManagerService;)Lcom/android/server/am/ActivityManagerService;

    move-result-object v9

    iput-object v9, p0, Lcom/android/server/SystemServer;->mActivityManagerService:Lcom/android/server/am/ActivityManagerService;

    .line 795
    iget-object v10, p0, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    invoke-virtual {v9, v10}, Lcom/android/server/am/ActivityManagerService;->setSystemServiceManager(Lcom/android/server/SystemServiceManager;)V

    .line 796
    iget-object v9, p0, Lcom/android/server/SystemServer;->mActivityManagerService:Lcom/android/server/am/ActivityManagerService;

    invoke-virtual {v9, v7}, Lcom/android/server/am/ActivityManagerService;->setInstaller(Lcom/android/server/pm/Installer;)V

    .line 797
    invoke-virtual {v8}, Lcom/android/server/wm/ActivityTaskManagerService;->getGlobalLock()Lcom/android/server/wm/WindowManagerGlobalLock;

    move-result-object v9

    iput-object v9, p0, Lcom/android/server/SystemServer;->mWindowManagerGlobalLock:Lcom/android/server/wm/WindowManagerGlobalLock;

    .line 798
    invoke-virtual {p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 801
    const-string v9, "StartDataLoaderManagerService"

    invoke-virtual {p1, v9}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 802
    iget-object v9, p0, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    const-class v10, Lcom/android/server/pm/DataLoaderManagerService;

    invoke-virtual {v9, v10}, Lcom/android/server/SystemServiceManager;->startService(Ljava/lang/Class;)Lcom/android/server/SystemService;

    move-result-object v9

    check-cast v9, Lcom/android/server/pm/DataLoaderManagerService;

    iput-object v9, p0, Lcom/android/server/SystemServer;->mDataLoaderManagerService:Lcom/android/server/pm/DataLoaderManagerService;

    .line 804
    invoke-virtual {p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 807
    const-string v9, "StartIncrementalService"

    invoke-virtual {p1, v9}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 808
    invoke-static {}, Lcom/android/server/SystemServer;->startIncrementalService()J

    move-result-wide v9

    iput-wide v9, p0, Lcom/android/server/SystemServer;->mIncrementalServiceHandle:J

    .line 809
    invoke-virtual {p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 815
    const-string v9, "StartPowerManager"

    invoke-virtual {p1, v9}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 816
    iget-object v9, p0, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    const-class v10, Lcom/android/server/power/PowerManagerService;

    invoke-virtual {v9, v10}, Lcom/android/server/SystemServiceManager;->startService(Ljava/lang/Class;)Lcom/android/server/SystemService;

    move-result-object v9

    check-cast v9, Lcom/android/server/power/PowerManagerService;

    iput-object v9, p0, Lcom/android/server/SystemServer;->mPowerManagerService:Lcom/android/server/power/PowerManagerService;

    .line 817
    invoke-virtual {p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 819
    const-string v9, "StartThermalManager"

    invoke-virtual {p1, v9}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 820
    iget-object v9, p0, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    const-class v10, Lcom/android/server/power/ThermalManagerService;

    invoke-virtual {v9, v10}, Lcom/android/server/SystemServiceManager;->startService(Ljava/lang/Class;)Lcom/android/server/SystemService;

    .line 821
    invoke-virtual {p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 825
    const-string v9, "InitPowerManagement"

    invoke-virtual {p1, v9}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 826
    iget-object v9, p0, Lcom/android/server/SystemServer;->mActivityManagerService:Lcom/android/server/am/ActivityManagerService;

    invoke-virtual {v9}, Lcom/android/server/am/ActivityManagerService;->initPowerManagement()V

    .line 827
    invoke-virtual {p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 830
    const-string v9, "StartRecoverySystemService"

    invoke-virtual {p1, v9}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 831
    iget-object v9, p0, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    const-class v10, Lcom/android/server/recoverysystem/RecoverySystemService$Lifecycle;

    invoke-virtual {v9, v10}, Lcom/android/server/SystemServiceManager;->startService(Ljava/lang/Class;)Lcom/android/server/SystemService;

    .line 832
    invoke-virtual {p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 837
    iget-object v9, p0, Lcom/android/server/SystemServer;->mSystemContext:Landroid/content/Context;

    invoke-static {v9}, Lcom/android/server/RescueParty;->registerHealthObserver(Landroid/content/Context;)V

    .line 838
    iget-object v9, p0, Lcom/android/server/SystemServer;->mSystemContext:Landroid/content/Context;

    invoke-static {v9}, Lcom/android/server/PackageWatchdog;->getInstance(Landroid/content/Context;)Lcom/android/server/PackageWatchdog;

    move-result-object v9

    invoke-virtual {v9}, Lcom/android/server/PackageWatchdog;->noteBoot()V

    .line 841
    const-string v9, "StartLightsService"

    invoke-virtual {p1, v9}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 842
    iget-object v9, p0, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    const-class v10, Lcom/android/server/lights/LightsService;

    invoke-virtual {v9, v10}, Lcom/android/server/SystemServiceManager;->startService(Ljava/lang/Class;)Lcom/android/server/SystemService;

    .line 843
    invoke-virtual {p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 845
    const-string v9, "StartSidekickService"

    invoke-virtual {p1, v9}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 847
    const-string v9, "config.enable_sidekick_graphics"

    invoke-static {v9, v6}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v9

    if-eqz v9, :cond_0

    .line 848
    iget-object v9, p0, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    const-string v10, "com.google.android.clockwork.sidekick.SidekickService"

    invoke-virtual {v9, v10}, Lcom/android/server/SystemServiceManager;->startService(Ljava/lang/String;)Lcom/android/server/SystemService;

    .line 850
    :cond_0
    invoke-virtual {p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 854
    const-string v9, "StartDisplayManager"

    invoke-virtual {p1, v9}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 855
    iget-object v9, p0, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    const-class v10, Lcom/android/server/display/DisplayManagerService;

    invoke-virtual {v9, v10}, Lcom/android/server/SystemServiceManager;->startService(Ljava/lang/Class;)Lcom/android/server/SystemService;

    move-result-object v9

    check-cast v9, Lcom/android/server/display/DisplayManagerService;

    iput-object v9, p0, Lcom/android/server/SystemServer;->mDisplayManagerService:Lcom/android/server/display/DisplayManagerService;

    .line 856
    invoke-virtual {p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 859
    const-string v9, "WaitForDisplay"

    invoke-virtual {p1, v9}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 860
    iget-object v9, p0, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    const/16 v10, 0x64

    invoke-virtual {v9, p1, v10}, Lcom/android/server/SystemServiceManager;->startBootPhase(Lcom/android/server/utils/TimingsTraceAndSlog;I)V

    .line 861
    invoke-virtual {p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 864
    invoke-static {}, Landroid/sysprop/VoldProperties;->decrypt()Ljava/util/Optional;

    move-result-object v9

    const-string v10, ""

    invoke-virtual {v9, v10}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    .line 865
    .local v9, "cryptState":Ljava/lang/String;
    const-string/jumbo v10, "trigger_restart_min_framework"

    invoke-virtual {v10, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    const/4 v11, 0x1

    if-eqz v10, :cond_1

    .line 866
    const-string v10, "Detected encryption in progress - only parsing core apps"

    invoke-static {v3, v10}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 867
    iput-boolean v11, p0, Lcom/android/server/SystemServer;->mOnlyCore:Z

    goto :goto_0

    .line 868
    :cond_1
    const-string v10, "1"

    invoke-virtual {v10, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_2

    .line 869
    const-string v10, "Device encrypted - only parsing core apps"

    invoke-static {v3, v10}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 870
    iput-boolean v11, p0, Lcom/android/server/SystemServer;->mOnlyCore:Z

    .line 874
    :cond_2
    :goto_0
    iget-boolean v3, p0, Lcom/android/server/SystemServer;->mRuntimeRestart:Z

    const/16 v10, 0xf0

    if-nez v3, :cond_3

    .line 875
    const/16 v3, 0xe

    .line 878
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v12

    .line 875
    invoke-static {v10, v3, v12, v13}, Lcom/android/internal/util/FrameworkStatsLog;->write(IIJ)V

    .line 881
    :cond_3
    const-string v3, "StartPackageManagerService"

    invoke-virtual {p1, v3}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 883
    :try_start_0
    invoke-static {}, Lcom/android/server/Watchdog;->getInstance()Lcom/android/server/Watchdog;

    move-result-object v3

    invoke-virtual {v3, v0}, Lcom/android/server/Watchdog;->pauseWatchingCurrentThread(Ljava/lang/String;)V

    .line 884
    iget-object v3, p0, Lcom/android/server/SystemServer;->mSystemContext:Landroid/content/Context;

    iget v12, p0, Lcom/android/server/SystemServer;->mFactoryTestMode:I

    if-eqz v12, :cond_4

    goto :goto_1

    :cond_4
    move v11, v6

    :goto_1
    iget-boolean v12, p0, Lcom/android/server/SystemServer;->mOnlyCore:Z

    invoke-static {v3, v7, v11, v12}, Lcom/android/server/pm/PackageManagerService;->main(Landroid/content/Context;Lcom/android/server/pm/Installer;ZZ)Lcom/android/server/pm/PackageManagerService;

    move-result-object v3

    iput-object v3, p0, Lcom/android/server/SystemServer;->mPackageManagerService:Lcom/android/server/pm/PackageManagerService;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 887
    invoke-static {}, Lcom/android/server/Watchdog;->getInstance()Lcom/android/server/Watchdog;

    move-result-object v3

    invoke-virtual {v3, v0}, Lcom/android/server/Watchdog;->resumeWatchingCurrentThread(Ljava/lang/String;)V

    .line 888
    nop

    .line 893
    iget-object v0, p0, Lcom/android/server/SystemServer;->mPackageManagerService:Lcom/android/server/pm/PackageManagerService;

    invoke-static {v0}, Lcom/android/server/pm/dex/SystemServerDexLoadReporter;->configureSystemServerDexReporter(Landroid/content/pm/IPackageManager;)V

    .line 895
    iget-object v0, p0, Lcom/android/server/SystemServer;->mPackageManagerService:Lcom/android/server/pm/PackageManagerService;

    invoke-virtual {v0}, Lcom/android/server/pm/PackageManagerService;->isFirstBoot()Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/server/SystemServer;->mFirstBoot:Z

    .line 896
    iget-object v0, p0, Lcom/android/server/SystemServer;->mSystemContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/SystemServer;->mPackageManager:Landroid/content/pm/PackageManager;

    .line 897
    invoke-virtual {p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 898
    iget-boolean v0, p0, Lcom/android/server/SystemServer;->mRuntimeRestart:Z

    if-nez v0, :cond_5

    invoke-direct {p0}, Lcom/android/server/SystemServer;->isFirstBootOrUpgrade()Z

    move-result v0

    if-nez v0, :cond_5

    .line 899
    const/16 v0, 0xf

    .line 902
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v11

    .line 899
    invoke-static {v10, v0, v11, v12}, Lcom/android/internal/util/FrameworkStatsLog;->write(IIJ)V

    .line 907
    :cond_5
    iget-boolean v0, p0, Lcom/android/server/SystemServer;->mOnlyCore:Z

    if-nez v0, :cond_6

    .line 908
    const-string v0, "config.disable_otadexopt"

    invoke-static {v0, v6}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    .line 910
    .local v0, "disableOtaDexopt":Z
    if-nez v0, :cond_6

    .line 911
    const-string v3, "StartOtaDexOptService"

    invoke-virtual {p1, v3}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 913
    :try_start_1
    invoke-static {}, Lcom/android/server/Watchdog;->getInstance()Lcom/android/server/Watchdog;

    move-result-object v3

    invoke-virtual {v3, v1}, Lcom/android/server/Watchdog;->pauseWatchingCurrentThread(Ljava/lang/String;)V

    .line 914
    iget-object v3, p0, Lcom/android/server/SystemServer;->mSystemContext:Landroid/content/Context;

    iget-object v10, p0, Lcom/android/server/SystemServer;->mPackageManagerService:Lcom/android/server/pm/PackageManagerService;

    invoke-static {v3, v10}, Lcom/android/server/pm/OtaDexoptService;->main(Landroid/content/Context;Lcom/android/server/pm/PackageManagerService;)Lcom/android/server/pm/OtaDexoptService;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_2

    .line 915
    :catchall_0
    move-exception v3

    .line 916
    .local v3, "e":Ljava/lang/Throwable;
    :try_start_2
    const-string/jumbo v10, "starting OtaDexOptService"

    invoke-direct {p0, v10, v3}, Lcom/android/server/SystemServer;->reportWtf(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 918
    .end local v3    # "e":Ljava/lang/Throwable;
    :goto_2
    invoke-static {}, Lcom/android/server/Watchdog;->getInstance()Lcom/android/server/Watchdog;

    move-result-object v3

    invoke-virtual {v3, v1}, Lcom/android/server/Watchdog;->resumeWatchingCurrentThread(Ljava/lang/String;)V

    .line 919
    invoke-virtual {p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 920
    goto :goto_3

    .line 918
    :catchall_1
    move-exception v3

    invoke-static {}, Lcom/android/server/Watchdog;->getInstance()Lcom/android/server/Watchdog;

    move-result-object v6

    invoke-virtual {v6, v1}, Lcom/android/server/Watchdog;->resumeWatchingCurrentThread(Ljava/lang/String;)V

    .line 919
    invoke-virtual {p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 920
    throw v3

    .line 924
    .end local v0    # "disableOtaDexopt":Z
    :cond_6
    :goto_3
    const-string v0, "StartUserManagerService"

    invoke-virtual {p1, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 925
    iget-object v0, p0, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    const-class v1, Lcom/android/server/pm/UserManagerService$LifeCycle;

    invoke-virtual {v0, v1}, Lcom/android/server/SystemServiceManager;->startService(Ljava/lang/Class;)Lcom/android/server/SystemService;

    .line 926
    invoke-virtual {p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 929
    const-string v0, "InitAttributerCache"

    invoke-virtual {p1, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 930
    iget-object v0, p0, Lcom/android/server/SystemServer;->mSystemContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/android/server/AttributeCache;->init(Landroid/content/Context;)V

    .line 931
    invoke-virtual {p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 934
    const-string v0, "SetSystemProcess"

    invoke-virtual {p1, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 935
    iget-object v0, p0, Lcom/android/server/SystemServer;->mActivityManagerService:Lcom/android/server/am/ActivityManagerService;

    invoke-virtual {v0}, Lcom/android/server/am/ActivityManagerService;->setSystemProcess()V

    .line 936
    invoke-virtual {p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 940
    const-string v0, "InitWatchdog"

    invoke-virtual {p1, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 941
    iget-object v0, p0, Lcom/android/server/SystemServer;->mSystemContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/android/server/SystemServer;->mActivityManagerService:Lcom/android/server/am/ActivityManagerService;

    invoke-virtual {v2, v0, v1}, Lcom/android/server/Watchdog;->init(Landroid/content/Context;Lcom/android/server/am/ActivityManagerService;)V

    .line 942
    invoke-virtual {p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 946
    iget-object v0, p0, Lcom/android/server/SystemServer;->mDisplayManagerService:Lcom/android/server/display/DisplayManagerService;

    invoke-virtual {v0}, Lcom/android/server/display/DisplayManagerService;->setupSchedulerPolicies()V

    .line 949
    const-string v0, "StartOverlayManagerService"

    invoke-virtual {p1, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 950
    iget-object v0, p0, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    new-instance v1, Lcom/android/server/om/OverlayManagerService;

    iget-object v3, p0, Lcom/android/server/SystemServer;->mSystemContext:Landroid/content/Context;

    invoke-direct {v1, v3}, Lcom/android/server/om/OverlayManagerService;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Lcom/android/server/SystemServiceManager;->startService(Lcom/android/server/SystemService;)V

    .line 951
    invoke-virtual {p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 953
    const-string v0, "StartSensorPrivacyService"

    invoke-virtual {p1, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 954
    iget-object v0, p0, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    new-instance v1, Lcom/android/server/SensorPrivacyService;

    iget-object v3, p0, Lcom/android/server/SystemServer;->mSystemContext:Landroid/content/Context;

    invoke-direct {v1, v3}, Lcom/android/server/SensorPrivacyService;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Lcom/android/server/SystemServiceManager;->startService(Lcom/android/server/SystemService;)V

    .line 955
    invoke-virtual {p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 957
    const-string/jumbo v0, "persist.sys.displayinset.top"

    invoke-static {v0, v6}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v0

    if-lez v0, :cond_7

    .line 959
    iget-object v0, p0, Lcom/android/server/SystemServer;->mActivityManagerService:Lcom/android/server/am/ActivityManagerService;

    invoke-virtual {v0}, Lcom/android/server/am/ActivityManagerService;->updateSystemUiContext()V

    .line 960
    const-class v0, Landroid/hardware/display/DisplayManagerInternal;

    invoke-static {v0}, Lcom/android/server/LocalServices;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/display/DisplayManagerInternal;

    invoke-virtual {v0}, Landroid/hardware/display/DisplayManagerInternal;->onOverlayChanged()V

    .line 967
    :cond_7
    sget-object v0, Lcom/android/server/-$$Lambda$SystemServer$UyrPns7R814g-ZEylCbDKhe8It4;->INSTANCE:Lcom/android/server/-$$Lambda$SystemServer$UyrPns7R814g-ZEylCbDKhe8It4;

    const-string v1, "StartSensorService"

    invoke-static {v0, v1}, Lcom/android/server/SystemServerInitThreadPool;->submit(Ljava/lang/Runnable;Ljava/lang/String;)Ljava/util/concurrent/Future;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/SystemServer;->mSensorServiceStart:Ljava/util/concurrent/Future;

    .line 974
    invoke-virtual {p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 975
    return-void

    .line 887
    :catchall_2
    move-exception v1

    invoke-static {}, Lcom/android/server/Watchdog;->getInstance()Lcom/android/server/Watchdog;

    move-result-object v3

    invoke-virtual {v3, v0}, Lcom/android/server/Watchdog;->resumeWatchingCurrentThread(Ljava/lang/String;)V

    .line 888
    throw v1
.end method

.method private startContentCaptureService(Landroid/content/Context;Lcom/android/server/utils/TimingsTraceAndSlog;)V
    .locals 4
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "t"    # Lcom/android/server/utils/TimingsTraceAndSlog;

    .line 2580
    const/4 v0, 0x0

    .line 2581
    .local v0, "explicitlyEnabled":Z
    const-string v1, "content_capture"

    const-string/jumbo v2, "service_explicitly_enabled"

    invoke-static {v1, v2}, Landroid/provider/DeviceConfig;->getProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 2583
    .local v1, "settings":Ljava/lang/String;
    const-string v2, "SystemServer"

    if-eqz v1, :cond_1

    const-string v3, "default"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_1

    .line 2584
    invoke-static {v1}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v0

    .line 2585
    if-eqz v0, :cond_0

    .line 2586
    const-string v3, "ContentCaptureService explicitly enabled by DeviceConfig"

    invoke-static {v2, v3}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 2588
    :cond_0
    const-string v3, "ContentCaptureService explicitly disabled by DeviceConfig"

    invoke-static {v2, v3}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2589
    return-void

    .line 2594
    :cond_1
    :goto_0
    if-nez v0, :cond_2

    .line 2595
    const v3, 0x10401f6

    invoke-direct {p0, p1, v3}, Lcom/android/server/SystemServer;->deviceHasConfigString(Landroid/content/Context;I)Z

    move-result v3

    if-nez v3, :cond_2

    .line 2596
    const-string v3, "ContentCaptureService disabled because resource is not overlaid"

    invoke-static {v2, v3}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2597
    return-void

    .line 2601
    :cond_2
    const-string v2, "StartContentCaptureService"

    invoke-virtual {p2, v2}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 2602
    iget-object v2, p0, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    const-string v3, "com.android.server.contentcapture.ContentCaptureManagerService"

    invoke-virtual {v2, v3}, Lcom/android/server/SystemServiceManager;->startService(Ljava/lang/String;)Lcom/android/server/SystemService;

    .line 2604
    const-class v2, Lcom/android/server/contentcapture/ContentCaptureManagerInternal;

    .line 2605
    invoke-static {v2}, Lcom/android/server/LocalServices;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/contentcapture/ContentCaptureManagerInternal;

    .line 2606
    .local v2, "ccmi":Lcom/android/server/contentcapture/ContentCaptureManagerInternal;
    if-eqz v2, :cond_3

    iget-object v3, p0, Lcom/android/server/SystemServer;->mActivityManagerService:Lcom/android/server/am/ActivityManagerService;

    if-eqz v3, :cond_3

    .line 2607
    invoke-virtual {v3, v2}, Lcom/android/server/am/ActivityManagerService;->setContentCaptureManager(Lcom/android/server/contentcapture/ContentCaptureManagerInternal;)V

    .line 2610
    :cond_3
    invoke-virtual {p2}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 2611
    return-void
.end method

.method private startCoreServices(Lcom/android/server/utils/TimingsTraceAndSlog;)V
    .locals 2
    .param p1, "t"    # Lcom/android/server/utils/TimingsTraceAndSlog;

    .line 981
    const-string/jumbo v0, "startCoreServices"

    invoke-virtual {p1, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 984
    const-string v0, "StartSystemConfigService"

    invoke-virtual {p1, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 985
    iget-object v0, p0, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    const-class v1, Lcom/android/server/SystemConfigService;

    invoke-virtual {v0, v1}, Lcom/android/server/SystemServiceManager;->startService(Ljava/lang/Class;)Lcom/android/server/SystemService;

    .line 986
    invoke-virtual {p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 988
    const-string v0, "StartBatteryService"

    invoke-virtual {p1, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 990
    iget-object v0, p0, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    const-class v1, Lcom/android/server/BatteryService;

    invoke-virtual {v0, v1}, Lcom/android/server/SystemServiceManager;->startService(Ljava/lang/Class;)Lcom/android/server/SystemService;

    .line 991
    invoke-virtual {p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 994
    const-string v0, "StartUsageService"

    invoke-virtual {p1, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 995
    iget-object v0, p0, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    const-class v1, Lcom/android/server/usage/UsageStatsService;

    invoke-virtual {v0, v1}, Lcom/android/server/SystemServiceManager;->startService(Ljava/lang/Class;)Lcom/android/server/SystemService;

    .line 996
    iget-object v0, p0, Lcom/android/server/SystemServer;->mActivityManagerService:Lcom/android/server/am/ActivityManagerService;

    const-class v1, Landroid/app/usage/UsageStatsManagerInternal;

    .line 997
    invoke-static {v1}, Lcom/android/server/LocalServices;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/usage/UsageStatsManagerInternal;

    .line 996
    invoke-virtual {v0, v1}, Lcom/android/server/am/ActivityManagerService;->setUsageStatsManager(Landroid/app/usage/UsageStatsManagerInternal;)V

    .line 998
    invoke-virtual {p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 1001
    iget-object v0, p0, Lcom/android/server/SystemServer;->mPackageManager:Landroid/content/pm/PackageManager;

    const-string v1, "android.software.webview"

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1002
    const-string v0, "StartWebViewUpdateService"

    invoke-virtual {p1, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1003
    iget-object v0, p0, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    const-class v1, Lcom/android/server/webkit/WebViewUpdateService;

    invoke-virtual {v0, v1}, Lcom/android/server/SystemServiceManager;->startService(Ljava/lang/Class;)Lcom/android/server/SystemService;

    move-result-object v0

    check-cast v0, Lcom/android/server/webkit/WebViewUpdateService;

    iput-object v0, p0, Lcom/android/server/SystemServer;->mWebViewUpdateService:Lcom/android/server/webkit/WebViewUpdateService;

    .line 1004
    invoke-virtual {p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 1008
    :cond_0
    const-string v0, "StartCachedDeviceStateService"

    invoke-virtual {p1, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1009
    iget-object v0, p0, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    const-class v1, Lcom/android/server/CachedDeviceStateService;

    invoke-virtual {v0, v1}, Lcom/android/server/SystemServiceManager;->startService(Ljava/lang/Class;)Lcom/android/server/SystemService;

    .line 1010
    invoke-virtual {p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 1013
    const-string v0, "StartBinderCallsStatsService"

    invoke-virtual {p1, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1014
    iget-object v0, p0, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    const-class v1, Lcom/android/server/BinderCallsStatsService$LifeCycle;

    invoke-virtual {v0, v1}, Lcom/android/server/SystemServiceManager;->startService(Ljava/lang/Class;)Lcom/android/server/SystemService;

    .line 1015
    invoke-virtual {p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 1018
    const-string v0, "StartLooperStatsService"

    invoke-virtual {p1, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1019
    iget-object v0, p0, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    const-class v1, Lcom/android/server/LooperStatsService$Lifecycle;

    invoke-virtual {v0, v1}, Lcom/android/server/SystemServiceManager;->startService(Ljava/lang/Class;)Lcom/android/server/SystemService;

    .line 1020
    invoke-virtual {p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 1023
    const-string v0, "StartRollbackManagerService"

    invoke-virtual {p1, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1024
    iget-object v0, p0, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    const-string v1, "com.android.server.rollback.RollbackManagerService"

    invoke-virtual {v0, v1}, Lcom/android/server/SystemServiceManager;->startService(Ljava/lang/String;)Lcom/android/server/SystemService;

    .line 1025
    invoke-virtual {p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 1028
    const-string v0, "StartBugreportManagerService"

    invoke-virtual {p1, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1029
    iget-object v0, p0, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    const-class v1, Lcom/android/server/os/BugreportManagerService;

    invoke-virtual {v0, v1}, Lcom/android/server/SystemServiceManager;->startService(Ljava/lang/Class;)Lcom/android/server/SystemService;

    .line 1030
    invoke-virtual {p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 1033
    const-string v0, "GpuService"

    invoke-virtual {p1, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1034
    iget-object v0, p0, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    const-class v1, Lcom/android/server/gpu/GpuService;

    invoke-virtual {v0, v1}, Lcom/android/server/SystemServiceManager;->startService(Ljava/lang/Class;)Lcom/android/server/SystemService;

    .line 1035
    invoke-virtual {p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 1037
    invoke-virtual {p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 1038
    return-void
.end method

.method private static native startHidlServices()V
.end method

.method private static native startIncrementalService()J
.end method

.method private startOtherServices(Lcom/android/server/utils/TimingsTraceAndSlog;)V
    .locals 63
    .param p1, "t"    # Lcom/android/server/utils/TimingsTraceAndSlog;

    .line 1044
    move-object/from16 v6, p0

    move-object/from16 v4, p1

    const-string/jumbo v0, "startOtherServices"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1046
    iget-object v3, v6, Lcom/android/server/SystemServer;->mSystemContext:Landroid/content/Context;

    .line 1047
    .local v3, "context":Landroid/content/Context;
    const/4 v1, 0x0

    .line 1048
    .local v1, "vibrator":Lcom/android/server/VibratorService;
    const/16 v18, 0x0

    .line 1049
    .local v18, "ipcpService":Lcom/android/server/ipcp/IpcpManagerService;
    const/4 v2, 0x0

    .line 1050
    .local v2, "dynamicSystem":Lcom/android/server/DynamicSystemService;
    const/4 v5, 0x0

    .line 1051
    .local v5, "storageManager":Landroid/os/storage/IStorageManager;
    const/4 v13, 0x0

    .line 1052
    .local v13, "networkManagement":Lcom/android/server/NetworkManagementService;
    const/4 v14, 0x0

    .line 1053
    .local v14, "ipSecService":Lcom/android/server/IpSecService;
    const/4 v15, 0x0

    .line 1054
    .local v15, "networkStats":Lcom/android/server/net/NetworkStatsService;
    const/16 v16, 0x0

    .line 1055
    .local v16, "networkPolicy":Lcom/android/server/net/NetworkPolicyManagerService;
    const/16 v17, 0x0

    .line 1056
    .local v17, "connectivity":Lcom/android/server/ConnectivityService;
    const/16 v19, 0x0

    .line 1057
    .local v19, "serviceDiscovery":Lcom/android/server/NsdService;
    const/16 v20, 0x0

    .line 1058
    .local v20, "wm":Lcom/android/server/wm/WindowManagerService;
    const/16 v21, 0x0

    .line 1059
    .local v21, "serial":Lcom/android/server/SerialService;
    const/16 v22, 0x0

    .line 1060
    .local v22, "networkTimeUpdater":Lcom/android/server/NetworkTimeUpdateService;
    const/4 v7, 0x0

    .line 1061
    .local v7, "inputManager":Lcom/android/server/input/InputManagerService;
    const/4 v8, 0x0

    .line 1062
    .local v8, "telephonyRegistry":Lcom/android/server/TelephonyRegistry;
    const/4 v9, 0x0

    .line 1063
    .local v9, "consumerIr":Lcom/android/server/ConsumerIrService;
    const/16 v23, 0x0

    .line 1064
    .local v23, "mmsService":Lcom/android/server/MmsServiceBroker;
    const/16 v24, 0x0

    .line 1065
    .local v24, "hardwarePropertiesService":Lcom/android/server/HardwarePropertiesManagerService;
    const/16 v25, 0x0

    .line 1066
    .local v25, "mlocalconfigservice":Lcom/yfvet/localconfigjni/LocalConfigService;
    const/16 v26, 0x0

    .line 1067
    .local v26, "mTopAppChangedService":Landroid/view/TopAppChangedService;
    const/16 v27, 0x0

    .line 1069
    .local v27, "mWindowViewObserverService":Landroid/view/WindowViewObserverService;
    const-string v0, "config.disable_systemtextclassifier"

    const/4 v12, 0x0

    invoke-static {v0, v12}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v28

    .line 1072
    .local v28, "disableSystemTextClassifier":Z
    const-string v0, "config.disable_networktime"

    invoke-static {v0, v12}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v29

    .line 1074
    .local v29, "disableNetworkTime":Z
    const-string v0, "config.disable_cameraservice"

    invoke-static {v0, v12}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v30

    .line 1076
    .local v30, "disableCameraService":Z
    const-string v0, "config.enable_lefty"

    invoke-static {v0, v12}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v31

    .line 1078
    .local v31, "enableLeftyService":Z
    const-string/jumbo v0, "ro.kernel.qemu"

    invoke-static {v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v10, "1"

    invoke-virtual {v0, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v32

    .line 1080
    .local v32, "isEmulator":Z
    invoke-virtual {v3}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const-string v10, "android.hardware.type.watch"

    invoke-virtual {v0, v10}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v33

    .line 1083
    .local v33, "isWatch":Z
    invoke-virtual {v3}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const-string/jumbo v10, "org.chromium.arc"

    invoke-virtual {v0, v10}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v34

    .line 1086
    .local v34, "isArc":Z
    invoke-virtual {v3}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const-string v10, "android.hardware.vr.high_performance"

    invoke-virtual {v0, v10}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v35

    .line 1090
    .local v35, "enableVrService":Z
    sget-boolean v0, Landroid/os/Build;->IS_DEBUGGABLE:Z

    if-eqz v0, :cond_1

    const-string v0, "debug.crash_system"

    invoke-static {v0, v12}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 1091
    :cond_0
    new-instance v0, Ljava/lang/RuntimeException;

    invoke-direct {v0}, Ljava/lang/RuntimeException;-><init>()V

    throw v0

    .line 1095
    :cond_1
    :goto_0
    :try_start_0
    const-string v0, "SecondaryZygotePreload"

    move-object/from16 v36, v0

    .line 1100
    .local v36, "SECONDARY_ZYGOTE_PRELOAD":Ljava/lang/String;
    sget-object v0, Lcom/android/server/-$$Lambda$SystemServer$VBGb9VpEls6bUcVBPwYLtX7qDTs;->INSTANCE:Lcom/android/server/-$$Lambda$SystemServer$VBGb9VpEls6bUcVBPwYLtX7qDTs;

    const-string v10, "SecondaryZygotePreload"

    invoke-static {v0, v10}, Lcom/android/server/SystemServerInitThreadPool;->submit(Ljava/lang/Runnable;Ljava/lang/String;)Ljava/util/concurrent/Future;

    move-result-object v0

    iput-object v0, v6, Lcom/android/server/SystemServer;->mZygotePreload:Ljava/util/concurrent/Future;

    .line 1114
    const-string v0, "StartKeyAttestationApplicationIdProviderService"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1115
    const-string/jumbo v0, "sec_key_att_app_id_provider"

    new-instance v10, Lcom/android/server/security/KeyAttestationApplicationIdProviderService;

    invoke-direct {v10, v3}, Lcom/android/server/security/KeyAttestationApplicationIdProviderService;-><init>(Landroid/content/Context;)V

    invoke-static {v0, v10}, Landroid/os/ServiceManager;->addService(Ljava/lang/String;Landroid/os/IBinder;)V

    .line 1117
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 1119
    const-string v0, "StartKeyChainSystemService"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1120
    iget-object v0, v6, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    const-class v10, Lcom/android/server/security/KeyChainSystemService;

    invoke-virtual {v0, v10}, Lcom/android/server/SystemServiceManager;->startService(Ljava/lang/Class;)Lcom/android/server/SystemService;

    .line 1121
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 1123
    const-string v0, "StartSchedulingPolicyService"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1124
    const-string/jumbo v0, "scheduling_policy"

    new-instance v10, Lcom/android/server/os/SchedulingPolicyService;

    invoke-direct {v10}, Lcom/android/server/os/SchedulingPolicyService;-><init>()V

    invoke-static {v0, v10}, Landroid/os/ServiceManager;->addService(Ljava/lang/String;Landroid/os/IBinder;)V

    .line 1125
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 1127
    const-string v0, "StartTelecomLoaderService"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1128
    iget-object v0, v6, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    const-class v10, Lcom/android/server/telecom/TelecomLoaderService;

    invoke-virtual {v0, v10}, Lcom/android/server/SystemServiceManager;->startService(Ljava/lang/Class;)Lcom/android/server/SystemService;

    .line 1129
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 1131
    const-string v0, "StartTelephonyRegistry"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1132
    new-instance v0, Lcom/android/server/TelephonyRegistry;

    new-instance v10, Lcom/android/server/TelephonyRegistry$ConfigurationProvider;

    invoke-direct {v10}, Lcom/android/server/TelephonyRegistry$ConfigurationProvider;-><init>()V

    invoke-direct {v0, v3, v10}, Lcom/android/server/TelephonyRegistry;-><init>(Landroid/content/Context;Lcom/android/server/TelephonyRegistry$ConfigurationProvider;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4c

    move-object v11, v0

    .line 1134
    .end local v8    # "telephonyRegistry":Lcom/android/server/TelephonyRegistry;
    .local v11, "telephonyRegistry":Lcom/android/server/TelephonyRegistry;
    :try_start_1
    const-string/jumbo v0, "telephony.registry"

    invoke-static {v0, v11}, Landroid/os/ServiceManager;->addService(Ljava/lang/String;Landroid/os/IBinder;)V

    .line 1135
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 1137
    const-string v0, "StartEntropyMixer"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1138
    new-instance v0, Lcom/android/server/EntropyMixer;

    invoke-direct {v0, v3}, Lcom/android/server/EntropyMixer;-><init>(Landroid/content/Context;)V

    iput-object v0, v6, Lcom/android/server/SystemServer;->mEntropyMixer:Lcom/android/server/EntropyMixer;

    .line 1139
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 1141
    invoke-virtual {v3}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iput-object v0, v6, Lcom/android/server/SystemServer;->mContentResolver:Landroid/content/ContentResolver;

    .line 1144
    const-string v0, "StartAccountManagerService"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1145
    iget-object v0, v6, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    const-string v8, "com.android.server.accounts.AccountManagerService$Lifecycle"

    invoke-virtual {v0, v8}, Lcom/android/server/SystemServiceManager;->startService(Ljava/lang/String;)Lcom/android/server/SystemService;

    .line 1146
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 1148
    const-string v0, "StartContentService"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1149
    iget-object v0, v6, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    const-string v8, "com.android.server.content.ContentService$Lifecycle"

    invoke-virtual {v0, v8}, Lcom/android/server/SystemServiceManager;->startService(Ljava/lang/String;)Lcom/android/server/SystemService;

    .line 1150
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 1152
    const-string v0, "InstallSystemProviders"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1153
    iget-object v0, v6, Lcom/android/server/SystemServer;->mActivityManagerService:Lcom/android/server/am/ActivityManagerService;

    invoke-virtual {v0}, Lcom/android/server/am/ActivityManagerService;->installSystemProviders()V

    .line 1155
    invoke-static {}, Landroid/database/sqlite/SQLiteCompatibilityWalFlags;->reset()V

    .line 1156
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 1161
    const-string v0, "StartDropBoxManager"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1162
    iget-object v0, v6, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    const-class v8, Lcom/android/server/DropBoxManagerService;

    invoke-virtual {v0, v8}, Lcom/android/server/SystemServiceManager;->startService(Ljava/lang/Class;)Lcom/android/server/SystemService;

    .line 1163
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 1165
    const-string v0, "StartVibratorService"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1166
    new-instance v0, Lcom/android/server/VibratorService;

    invoke-direct {v0, v3}, Lcom/android/server/VibratorService;-><init>(Landroid/content/Context;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_4b

    move-object v1, v0

    .line 1167
    :try_start_2
    const-string/jumbo v0, "vibrator"

    invoke-static {v0, v1}, Landroid/os/ServiceManager;->addService(Ljava/lang/String;Landroid/os/IBinder;)V

    .line 1168
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 1170
    const-string v0, "StartSystemHMIManagerService"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1171
    iget-object v0, v6, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    const-string v8, "com.android.server.systemHMI.SystemHMIManagerService$Lifecycle"

    invoke-virtual {v0, v8}, Lcom/android/server/SystemServiceManager;->startService(Ljava/lang/String;)Lcom/android/server/SystemService;

    .line 1172
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 1174
    const-string v0, "StartDynamicSystemService"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1175
    new-instance v0, Lcom/android/server/DynamicSystemService;

    invoke-direct {v0, v3}, Lcom/android/server/DynamicSystemService;-><init>(Landroid/content/Context;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_4a

    move-object v2, v0

    .line 1176
    :try_start_3
    const-string v0, "dynamic_system"

    invoke-static {v0, v2}, Landroid/os/ServiceManager;->addService(Ljava/lang/String;Landroid/os/IBinder;)V

    .line 1177
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_49

    .line 1179
    if-nez v33, :cond_2

    .line 1180
    :try_start_4
    const-string v0, "StartConsumerIrService"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1181
    new-instance v0, Lcom/android/server/ConsumerIrService;

    invoke-direct {v0, v3}, Lcom/android/server/ConsumerIrService;-><init>(Landroid/content/Context;)V

    move-object v9, v0

    .line 1182
    const-string v0, "consumer_ir"

    invoke-static {v0, v9}, Landroid/os/ServiceManager;->addService(Ljava/lang/String;Landroid/os/IBinder;)V

    .line 1183
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    move-object/from16 v37, v9

    goto :goto_1

    .line 1283
    .end local v36    # "SECONDARY_ZYGOTE_PRELOAD":Ljava/lang/String;
    :catchall_0
    move-exception v0

    move-object/from16 v62, v3

    move-object v3, v4

    move-object/from16 v38, v5

    move-object v8, v11

    goto/16 :goto_53

    .line 1179
    .restart local v36    # "SECONDARY_ZYGOTE_PRELOAD":Ljava/lang/String;
    :cond_2
    move-object/from16 v37, v9

    .line 1186
    .end local v9    # "consumerIr":Lcom/android/server/ConsumerIrService;
    .local v37, "consumerIr":Lcom/android/server/ConsumerIrService;
    :goto_1
    :try_start_5
    const-string v0, "StartAlarmManagerService"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1187
    iget-object v0, v6, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    new-instance v8, Lcom/android/server/AlarmManagerService;

    invoke-direct {v8, v3}, Lcom/android/server/AlarmManagerService;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v8}, Lcom/android/server/SystemServiceManager;->startService(Lcom/android/server/SystemService;)V

    .line 1188
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 1190
    const-string v0, "StartInputManagerService"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1191
    new-instance v0, Lcom/android/server/input/InputManagerService;

    invoke-direct {v0, v3}, Lcom/android/server/input/InputManagerService;-><init>(Landroid/content/Context;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_48

    move-object v10, v0

    .line 1192
    .end local v7    # "inputManager":Lcom/android/server/input/InputManagerService;
    .local v10, "inputManager":Lcom/android/server/input/InputManagerService;
    :try_start_6
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 1194
    const-string v0, "StartWindowManagerService"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1196
    iget-object v0, v6, Lcom/android/server/SystemServer;->mSensorServiceStart:Ljava/util/concurrent/Future;

    const-string v7, "StartSensorService"

    invoke-static {v0, v7}, Lcom/android/internal/util/ConcurrentUtils;->waitForFutureNoInterrupt(Ljava/util/concurrent/Future;Ljava/lang/String;)Ljava/lang/Object;

    .line 1197
    const/4 v9, 0x0

    iput-object v9, v6, Lcom/android/server/SystemServer;->mSensorServiceStart:Ljava/util/concurrent/Future;

    .line 1198
    iget-boolean v0, v6, Lcom/android/server/SystemServer;->mFirstBoot:Z

    if-nez v0, :cond_3

    const/4 v0, 0x1

    goto :goto_2

    :cond_3
    move v0, v12

    :goto_2
    iget-boolean v7, v6, Lcom/android/server/SystemServer;->mOnlyCore:Z

    new-instance v38, Lcom/android/server/policy/PhoneWindowManager;

    invoke-direct/range {v38 .. v38}, Lcom/android/server/policy/PhoneWindowManager;-><init>()V

    iget-object v8, v6, Lcom/android/server/SystemServer;->mActivityManagerService:Lcom/android/server/am/ActivityManagerService;

    iget-object v8, v8, Lcom/android/server/am/ActivityManagerService;->mActivityTaskManager:Lcom/android/server/wm/ActivityTaskManagerService;
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_47

    move/from16 v40, v7

    move-object v7, v3

    move-object/from16 v41, v2

    move-object/from16 v39, v8

    const/4 v2, 0x1

    .end local v2    # "dynamicSystem":Lcom/android/server/DynamicSystemService;
    .local v41, "dynamicSystem":Lcom/android/server/DynamicSystemService;
    move-object v8, v10

    move-object/from16 v42, v9

    move v9, v0

    move-object v2, v10

    .end local v10    # "inputManager":Lcom/android/server/input/InputManagerService;
    .local v2, "inputManager":Lcom/android/server/input/InputManagerService;
    move/from16 v10, v40

    move-object/from16 v40, v11

    .end local v11    # "telephonyRegistry":Lcom/android/server/TelephonyRegistry;
    .local v40, "telephonyRegistry":Lcom/android/server/TelephonyRegistry;
    move-object/from16 v11, v38

    move-object/from16 v38, v5

    move v5, v12

    .end local v5    # "storageManager":Landroid/os/storage/IStorageManager;
    .local v38, "storageManager":Landroid/os/storage/IStorageManager;
    move-object/from16 v12, v39

    :try_start_7
    invoke-static/range {v7 .. v12}, Lcom/android/server/wm/WindowManagerService;->main(Landroid/content/Context;Lcom/android/server/input/InputManagerService;ZZLcom/android/server/policy/WindowManagerPolicy;Lcom/android/server/wm/ActivityTaskManagerService;)Lcom/android/server/wm/WindowManagerService;

    move-result-object v0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_46

    move-object v10, v0

    .line 1200
    .end local v20    # "wm":Lcom/android/server/wm/WindowManagerService;
    .local v10, "wm":Lcom/android/server/wm/WindowManagerService;
    :try_start_8
    const-string/jumbo v0, "window"

    const/16 v7, 0x11

    invoke-static {v0, v10, v5, v7}, Landroid/os/ServiceManager;->addService(Ljava/lang/String;Landroid/os/IBinder;ZI)V

    .line 1202
    const-string/jumbo v0, "input"

    const/4 v7, 0x1

    invoke-static {v0, v2, v5, v7}, Landroid/os/ServiceManager;->addService(Ljava/lang/String;Landroid/os/IBinder;ZI)V

    .line 1204
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 1206
    const-string v0, "SetWindowManagerService"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1207
    iget-object v0, v6, Lcom/android/server/SystemServer;->mActivityManagerService:Lcom/android/server/am/ActivityManagerService;

    invoke-virtual {v0, v10}, Lcom/android/server/am/ActivityManagerService;->setWindowManager(Lcom/android/server/wm/WindowManagerService;)V

    .line 1208
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 1210
    const-string v0, "WindowManagerServiceOnInitReady"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1211
    invoke-virtual {v10}, Lcom/android/server/wm/WindowManagerService;->onInitReady()V

    .line 1212
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 1217
    sget-object v0, Lcom/android/server/-$$Lambda$SystemServer$NlJmG18aPrQduhRqASIdcn7G0z8;->INSTANCE:Lcom/android/server/-$$Lambda$SystemServer$NlJmG18aPrQduhRqASIdcn7G0z8;

    const-string v7, "StartHidlServices"

    invoke-static {v0, v7}, Lcom/android/server/SystemServerInitThreadPool;->submit(Ljava/lang/Runnable;Ljava/lang/String;)Ljava/util/concurrent/Future;
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_45

    .line 1224
    if-nez v33, :cond_4

    if-eqz v35, :cond_4

    .line 1225
    :try_start_9
    const-string v0, "StartVrManagerService"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1226
    iget-object v0, v6, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    const-class v7, Lcom/android/server/vr/VrManagerService;

    invoke-virtual {v0, v7}, Lcom/android/server/SystemServiceManager;->startService(Ljava/lang/Class;)Lcom/android/server/SystemService;

    .line 1227
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_1

    goto :goto_3

    .line 1283
    .end local v36    # "SECONDARY_ZYGOTE_PRELOAD":Ljava/lang/String;
    :catchall_1
    move-exception v0

    move-object v7, v2

    move-object/from16 v62, v3

    move-object v3, v4

    move-object/from16 v20, v10

    move-object/from16 v9, v37

    move-object/from16 v8, v40

    move-object/from16 v2, v41

    goto/16 :goto_53

    .line 1230
    .restart local v36    # "SECONDARY_ZYGOTE_PRELOAD":Ljava/lang/String;
    :cond_4
    :goto_3
    :try_start_a
    const-string v0, "StartInputManager"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1231
    invoke-virtual {v10}, Lcom/android/server/wm/WindowManagerService;->getInputManagerCallback()Lcom/android/server/wm/InputManagerCallback;

    move-result-object v0

    invoke-virtual {v2, v0}, Lcom/android/server/input/InputManagerService;->setWindowManagerCallbacks(Lcom/android/server/input/InputManagerService$WindowManagerCallbacks;)V

    .line 1232
    invoke-virtual {v2}, Lcom/android/server/input/InputManagerService;->start()V

    .line 1233
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 1236
    const-string v0, "DisplayManagerWindowManagerAndInputReady"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1237
    iget-object v0, v6, Lcom/android/server/SystemServer;->mDisplayManagerService:Lcom/android/server/display/DisplayManagerService;

    invoke-virtual {v0}, Lcom/android/server/display/DisplayManagerService;->windowManagerAndInputReady()V

    .line 1238
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 1240
    iget v0, v6, Lcom/android/server/SystemServer;->mFactoryTestMode:I
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_45

    const/4 v7, 0x1

    if-ne v0, v7, :cond_5

    .line 1241
    :try_start_b
    const-string v0, "SystemServer"

    const-string v7, "No Bluetooth Service (factory test)"

    invoke-static {v0, v7}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_1

    goto :goto_4

    .line 1242
    :cond_5
    :try_start_c
    invoke-virtual {v3}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const-string v7, "android.hardware.bluetooth"

    .line 1243
    invoke-virtual {v0, v7}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v0
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_45

    if-nez v0, :cond_6

    .line 1244
    :try_start_d
    const-string v0, "SystemServer"

    const-string v7, "No Bluetooth Service (Bluetooth Hardware Not Present)"

    invoke-static {v0, v7}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_1

    goto :goto_4

    .line 1246
    :cond_6
    :try_start_e
    const-string v0, "StartBluetoothService"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1247
    iget-object v0, v6, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    const-class v7, Lcom/android/server/BluetoothService;

    invoke-virtual {v0, v7}, Lcom/android/server/SystemServiceManager;->startService(Ljava/lang/Class;)Lcom/android/server/SystemService;

    .line 1248
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 1251
    :goto_4
    const-string v0, "IpConnectivityMetrics"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1252
    iget-object v0, v6, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    const-class v7, Lcom/android/server/connectivity/IpConnectivityMetrics;

    invoke-virtual {v0, v7}, Lcom/android/server/SystemServiceManager;->startService(Ljava/lang/Class;)Lcom/android/server/SystemService;

    .line 1253
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 1255
    const-string v0, "NetworkWatchlistService"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1256
    iget-object v0, v6, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    const-class v7, Lcom/android/server/net/watchlist/NetworkWatchlistService$Lifecycle;

    invoke-virtual {v0, v7}, Lcom/android/server/SystemServiceManager;->startService(Ljava/lang/Class;)Lcom/android/server/SystemService;

    .line 1257
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_45

    .line 1260
    :try_start_f
    invoke-static {}, Lcom/zeekr/performace/service/SVCPlug;->getInstance()Lcom/zeekr/performace/service/SVCPlug;

    move-result-object v0

    .line 1261
    .local v0, "mSVCPlug":Lcom/zeekr/performace/service/SVCPlug;
    invoke-virtual {v0, v3}, Lcom/zeekr/performace/service/SVCPlug;->setContext(Landroid/content/Context;)V

    .line 1262
    invoke-virtual {v0}, Lcom/zeekr/performace/service/SVCPlug;->start()V
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_2

    .line 1265
    .end local v0    # "mSVCPlug":Lcom/zeekr/performace/service/SVCPlug;
    goto :goto_5

    .line 1263
    :catchall_2
    move-exception v0

    .line 1264
    .local v0, "e":Ljava/lang/Throwable;
    :try_start_10
    const-string/jumbo v7, "starting ZEEKR ZPMS Service"

    invoke-direct {v6, v7, v0}, Lcom/android/server/SystemServer;->reportWtf(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1267
    .end local v0    # "e":Ljava/lang/Throwable;
    :goto_5
    const-string v0, "PinnerService"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1268
    iget-object v0, v6, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    const-class v7, Lcom/android/server/PinnerService;

    invoke-virtual {v0, v7}, Lcom/android/server/SystemServiceManager;->startService(Ljava/lang/Class;)Lcom/android/server/SystemService;

    .line 1269
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 1271
    const-string v0, "IorapForwardingService"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1272
    iget-object v0, v6, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    const-class v7, Lcom/google/android/startop/iorap/IorapForwardingService;

    invoke-virtual {v0, v7}, Lcom/android/server/SystemServiceManager;->startService(Ljava/lang/Class;)Lcom/android/server/SystemService;

    .line 1273
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 1275
    const-string v0, "SignedConfigService"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1276
    iget-object v0, v6, Lcom/android/server/SystemServer;->mSystemContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/android/server/signedconfig/SignedConfigService;->registerUpdateReceiver(Landroid/content/Context;)V

    .line 1277
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 1279
    const-string v0, "AppIntegrityService"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1280
    iget-object v0, v6, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    const-class v7, Lcom/android/server/integrity/AppIntegrityManagerService;

    invoke-virtual {v0, v7}, Lcom/android/server/SystemServiceManager;->startService(Ljava/lang/Class;)Lcom/android/server/SystemService;

    .line 1281
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_45

    .line 1287
    .end local v36    # "SECONDARY_ZYGOTE_PRELOAD":Ljava/lang/String;
    nop

    .line 1291
    invoke-virtual {v10}, Lcom/android/server/wm/WindowManagerService;->detectSafeMode()Z

    move-result v12

    .line 1292
    .local v12, "safeMode":Z
    if-eqz v12, :cond_7

    .line 1297
    invoke-virtual {v3}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v7, "airplane_mode_on"

    const/4 v8, 0x1

    invoke-static {v0, v7, v8}, Landroid/provider/Settings$Global;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 1301
    :cond_7
    const/4 v7, 0x0

    .line 1302
    .local v7, "statusBar":Lcom/android/server/statusbar/StatusBarManagerService;
    const/4 v8, 0x0

    .line 1303
    .local v8, "notification":Landroid/app/INotificationManager;
    const/4 v9, 0x0

    .line 1304
    .local v9, "countryDetector":Lcom/android/server/CountryDetectorService;
    const/4 v11, 0x0

    .line 1305
    .local v11, "lockSettings":Lcom/android/internal/widget/ILockSettings;
    const/16 v20, 0x0

    .line 1308
    .local v20, "mediaRouter":Lcom/android/server/media/MediaRouterService;
    iget v0, v6, Lcom/android/server/SystemServer;->mFactoryTestMode:I

    const/4 v5, 0x1

    if-eq v0, v5, :cond_9

    .line 1309
    const-string v0, "StartInputMethodManagerLifecycle"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1310
    sget-boolean v0, Lcom/android/server/inputmethod/InputMethodSystemProperty;->MULTI_CLIENT_IME_ENABLED:Z

    if-eqz v0, :cond_8

    .line 1311
    iget-object v0, v6, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    const-class v5, Lcom/android/server/inputmethod/MultiClientInputMethodManagerService$Lifecycle;

    invoke-virtual {v0, v5}, Lcom/android/server/SystemServiceManager;->startService(Ljava/lang/Class;)Lcom/android/server/SystemService;

    goto :goto_6

    .line 1314
    :cond_8
    iget-object v0, v6, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    const-class v5, Lcom/android/server/inputmethod/InputMethodManagerService$Lifecycle;

    invoke-virtual {v0, v5}, Lcom/android/server/SystemServiceManager;->startService(Ljava/lang/Class;)Lcom/android/server/SystemService;

    .line 1316
    :goto_6
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 1318
    const-string v0, "StartAccessibilityManagerService"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1320
    :try_start_11
    iget-object v0, v6, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    const-string v5, "com.android.server.accessibility.AccessibilityManagerService$Lifecycle"

    invoke-virtual {v0, v5}, Lcom/android/server/SystemServiceManager;->startService(Ljava/lang/String;)Lcom/android/server/SystemService;
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_3

    .line 1323
    goto :goto_7

    .line 1321
    :catchall_3
    move-exception v0

    .line 1322
    .restart local v0    # "e":Ljava/lang/Throwable;
    const-string/jumbo v5, "starting Accessibility Manager"

    invoke-direct {v6, v5, v0}, Lcom/android/server/SystemServer;->reportWtf(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1324
    .end local v0    # "e":Ljava/lang/Throwable;
    :goto_7
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 1327
    :cond_9
    const-string v0, "MakeDisplayReady"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1329
    :try_start_12
    invoke-virtual {v10}, Lcom/android/server/wm/WindowManagerService;->displayReady()V
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_4

    .line 1332
    goto :goto_8

    .line 1330
    :catchall_4
    move-exception v0

    move-object v5, v0

    move-object v0, v5

    .line 1331
    .restart local v0    # "e":Ljava/lang/Throwable;
    const-string/jumbo v5, "making display ready"

    invoke-direct {v6, v5, v0}, Lcom/android/server/SystemServer;->reportWtf(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1333
    .end local v0    # "e":Ljava/lang/Throwable;
    :goto_8
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 1335
    iget v0, v6, Lcom/android/server/SystemServer;->mFactoryTestMode:I

    const/4 v5, 0x1

    if-eq v0, v5, :cond_a

    .line 1336
    const-string/jumbo v0, "system_init.startmountservice"

    invoke-static {v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v5, "0"

    invoke-virtual {v5, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_a

    .line 1337
    const-string v0, "StartStorageManagerService"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1343
    :try_start_13
    iget-object v0, v6, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    const-string v5, "com.android.server.StorageManagerService$Lifecycle"

    invoke-virtual {v0, v5}, Lcom/android/server/SystemServiceManager;->startService(Ljava/lang/String;)Lcom/android/server/SystemService;

    .line 1344
    const-string/jumbo v0, "mount"

    .line 1345
    invoke-static {v0}, Landroid/os/ServiceManager;->getService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    .line 1344
    invoke-static {v0}, Landroid/os/storage/IStorageManager$Stub;->asInterface(Landroid/os/IBinder;)Landroid/os/storage/IStorageManager;

    move-result-object v0
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_5

    .line 1348
    .end local v38    # "storageManager":Landroid/os/storage/IStorageManager;
    .local v0, "storageManager":Landroid/os/storage/IStorageManager;
    move-object v5, v0

    goto :goto_9

    .line 1346
    .end local v0    # "storageManager":Landroid/os/storage/IStorageManager;
    .restart local v38    # "storageManager":Landroid/os/storage/IStorageManager;
    :catchall_5
    move-exception v0

    .line 1347
    .local v0, "e":Ljava/lang/Throwable;
    const-string/jumbo v5, "starting StorageManagerService"

    invoke-direct {v6, v5, v0}, Lcom/android/server/SystemServer;->reportWtf(Ljava/lang/String;Ljava/lang/Throwable;)V

    move-object/from16 v5, v38

    .line 1349
    .end local v0    # "e":Ljava/lang/Throwable;
    .end local v38    # "storageManager":Landroid/os/storage/IStorageManager;
    .restart local v5    # "storageManager":Landroid/os/storage/IStorageManager;
    :goto_9
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 1351
    const-string v0, "StartStorageStatsService"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1353
    :try_start_14
    iget-object v0, v6, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_7

    move-object/from16 v38, v5

    .end local v5    # "storageManager":Landroid/os/storage/IStorageManager;
    .restart local v38    # "storageManager":Landroid/os/storage/IStorageManager;
    :try_start_15
    const-string v5, "com.android.server.usage.StorageStatsService$Lifecycle"

    invoke-virtual {v0, v5}, Lcom/android/server/SystemServiceManager;->startService(Ljava/lang/String;)Lcom/android/server/SystemService;
    :try_end_15
    .catchall {:try_start_15 .. :try_end_15} :catchall_6

    .line 1356
    goto :goto_b

    .line 1354
    :catchall_6
    move-exception v0

    goto :goto_a

    .end local v38    # "storageManager":Landroid/os/storage/IStorageManager;
    .restart local v5    # "storageManager":Landroid/os/storage/IStorageManager;
    :catchall_7
    move-exception v0

    move-object/from16 v38, v5

    .line 1355
    .end local v5    # "storageManager":Landroid/os/storage/IStorageManager;
    .restart local v0    # "e":Ljava/lang/Throwable;
    .restart local v38    # "storageManager":Landroid/os/storage/IStorageManager;
    :goto_a
    const-string/jumbo v5, "starting StorageStatsService"

    invoke-direct {v6, v5, v0}, Lcom/android/server/SystemServer;->reportWtf(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1357
    .end local v0    # "e":Ljava/lang/Throwable;
    :goto_b
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    move-object/from16 v39, v38

    goto :goto_c

    .line 1363
    :cond_a
    move-object/from16 v39, v38

    .end local v38    # "storageManager":Landroid/os/storage/IStorageManager;
    .local v39, "storageManager":Landroid/os/storage/IStorageManager;
    :goto_c
    const-string v0, "StartUiModeManager"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1364
    iget-object v0, v6, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    const-class v5, Lcom/android/server/UiModeManagerService;

    invoke-virtual {v0, v5}, Lcom/android/server/SystemServiceManager;->startService(Ljava/lang/Class;)Lcom/android/server/SystemService;

    .line 1365
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 1367
    iget-boolean v0, v6, Lcom/android/server/SystemServer;->mOnlyCore:Z

    if-nez v0, :cond_b

    .line 1368
    const-string v0, "UpdatePackagesIfNeeded"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1370
    :try_start_16
    invoke-static {}, Lcom/android/server/Watchdog;->getInstance()Lcom/android/server/Watchdog;

    move-result-object v0

    const-string v5, "dexopt"

    invoke-virtual {v0, v5}, Lcom/android/server/Watchdog;->pauseWatchingCurrentThread(Ljava/lang/String;)V

    .line 1371
    iget-object v0, v6, Lcom/android/server/SystemServer;->mPackageManagerService:Lcom/android/server/pm/PackageManagerService;

    invoke-virtual {v0}, Lcom/android/server/pm/PackageManagerService;->updatePackagesIfNeeded()V
    :try_end_16
    .catchall {:try_start_16 .. :try_end_16} :catchall_8

    goto :goto_d

    .line 1372
    :catchall_8
    move-exception v0

    .line 1373
    .restart local v0    # "e":Ljava/lang/Throwable;
    :try_start_17
    const-string/jumbo v5, "update packages"

    invoke-direct {v6, v5, v0}, Lcom/android/server/SystemServer;->reportWtf(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_17
    .catchall {:try_start_17 .. :try_end_17} :catchall_9

    .line 1375
    .end local v0    # "e":Ljava/lang/Throwable;
    :goto_d
    invoke-static {}, Lcom/android/server/Watchdog;->getInstance()Lcom/android/server/Watchdog;

    move-result-object v0

    const-string v5, "dexopt"

    invoke-virtual {v0, v5}, Lcom/android/server/Watchdog;->resumeWatchingCurrentThread(Ljava/lang/String;)V

    .line 1376
    nop

    .line 1377
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    move-object/from16 v44, v7

    goto :goto_e

    .line 1375
    :catchall_9
    move-exception v0

    invoke-static {}, Lcom/android/server/Watchdog;->getInstance()Lcom/android/server/Watchdog;

    move-result-object v5

    move-object/from16 v44, v7

    .end local v7    # "statusBar":Lcom/android/server/statusbar/StatusBarManagerService;
    .local v44, "statusBar":Lcom/android/server/statusbar/StatusBarManagerService;
    const-string v7, "dexopt"

    invoke-virtual {v5, v7}, Lcom/android/server/Watchdog;->resumeWatchingCurrentThread(Ljava/lang/String;)V

    .line 1376
    throw v0

    .line 1367
    .end local v44    # "statusBar":Lcom/android/server/statusbar/StatusBarManagerService;
    .restart local v7    # "statusBar":Lcom/android/server/statusbar/StatusBarManagerService;
    :cond_b
    move-object/from16 v44, v7

    .line 1380
    .end local v7    # "statusBar":Lcom/android/server/statusbar/StatusBarManagerService;
    .restart local v44    # "statusBar":Lcom/android/server/statusbar/StatusBarManagerService;
    :goto_e
    const-string v0, "PerformFstrimIfNeeded"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1382
    :try_start_18
    iget-object v0, v6, Lcom/android/server/SystemServer;->mPackageManagerService:Lcom/android/server/pm/PackageManagerService;

    invoke-virtual {v0}, Lcom/android/server/pm/PackageManagerService;->performFstrimIfNeeded()V
    :try_end_18
    .catchall {:try_start_18 .. :try_end_18} :catchall_a

    .line 1385
    goto :goto_f

    .line 1383
    :catchall_a
    move-exception v0

    .line 1384
    .restart local v0    # "e":Ljava/lang/Throwable;
    const-string/jumbo v5, "performing fstrim"

    invoke-direct {v6, v5, v0}, Lcom/android/server/SystemServer;->reportWtf(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1386
    .end local v0    # "e":Ljava/lang/Throwable;
    :goto_f
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 1388
    iget v0, v6, Lcom/android/server/SystemServer;->mFactoryTestMode:I

    const/4 v5, 0x1

    if-eq v0, v5, :cond_3d

    .line 1389
    const-string v0, "StartLockSettingsService"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1391
    :try_start_19
    iget-object v0, v6, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    const-string v5, "com.android.server.locksettings.LockSettingsService$Lifecycle"

    invoke-virtual {v0, v5}, Lcom/android/server/SystemServiceManager;->startService(Ljava/lang/String;)Lcom/android/server/SystemService;

    .line 1392
    const-string/jumbo v0, "lock_settings"

    .line 1393
    invoke-static {v0}, Landroid/os/ServiceManager;->getService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    .line 1392
    invoke-static {v0}, Lcom/android/internal/widget/ILockSettings$Stub;->asInterface(Landroid/os/IBinder;)Lcom/android/internal/widget/ILockSettings;

    move-result-object v0
    :try_end_19
    .catchall {:try_start_19 .. :try_end_19} :catchall_b

    .line 1396
    .end local v11    # "lockSettings":Lcom/android/internal/widget/ILockSettings;
    .local v0, "lockSettings":Lcom/android/internal/widget/ILockSettings;
    move-object v11, v0

    goto :goto_10

    .line 1394
    .end local v0    # "lockSettings":Lcom/android/internal/widget/ILockSettings;
    .restart local v11    # "lockSettings":Lcom/android/internal/widget/ILockSettings;
    :catchall_b
    move-exception v0

    .line 1395
    .local v0, "e":Ljava/lang/Throwable;
    const-string/jumbo v5, "starting LockSettingsService service"

    invoke-direct {v6, v5, v0}, Lcom/android/server/SystemServer;->reportWtf(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1397
    .end local v0    # "e":Ljava/lang/Throwable;
    :goto_10
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 1399
    const-string/jumbo v0, "ro.frp.pst"

    invoke-static {v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v5, ""

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v5, 0x1

    xor-int/2addr v0, v5

    move v7, v0

    .line 1400
    .local v7, "hasPdb":Z
    const-string/jumbo v0, "ro.gsid.image_running"

    const/4 v5, 0x0

    invoke-static {v0, v5}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v0

    if-lez v0, :cond_c

    const/4 v0, 0x1

    goto :goto_11

    :cond_c
    const/4 v0, 0x0

    :goto_11
    move v5, v0

    .line 1401
    .local v5, "hasGsi":Z
    if-eqz v7, :cond_d

    if-nez v5, :cond_d

    .line 1402
    const-string v0, "StartPersistentDataBlock"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1403
    iget-object v0, v6, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    move/from16 v38, v5

    .end local v5    # "hasGsi":Z
    .local v38, "hasGsi":Z
    const-class v5, Lcom/android/server/PersistentDataBlockService;

    invoke-virtual {v0, v5}, Lcom/android/server/SystemServiceManager;->startService(Ljava/lang/Class;)Lcom/android/server/SystemService;

    .line 1404
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    goto :goto_12

    .line 1401
    .end local v38    # "hasGsi":Z
    .restart local v5    # "hasGsi":Z
    :cond_d
    move/from16 v38, v5

    .line 1407
    .end local v5    # "hasGsi":Z
    .restart local v38    # "hasGsi":Z
    :goto_12
    const-string v0, "StartTestHarnessMode"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1408
    iget-object v0, v6, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    const-class v5, Lcom/android/server/testharness/TestHarnessModeService;

    invoke-virtual {v0, v5}, Lcom/android/server/SystemServiceManager;->startService(Ljava/lang/Class;)Lcom/android/server/SystemService;

    .line 1409
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 1411
    if-nez v7, :cond_e

    invoke-static {}, Lcom/android/server/oemlock/OemLockService;->isHalPresent()Z

    move-result v0

    if-eqz v0, :cond_f

    .line 1413
    :cond_e
    const-string v0, "StartOemLockService"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1414
    iget-object v0, v6, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    const-class v5, Lcom/android/server/oemlock/OemLockService;

    invoke-virtual {v0, v5}, Lcom/android/server/SystemServiceManager;->startService(Ljava/lang/Class;)Lcom/android/server/SystemService;

    .line 1415
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 1418
    :cond_f
    const-string v0, "StartDeviceIdleController"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1419
    iget-object v0, v6, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    const-string v5, "com.android.server.DeviceIdleController"

    invoke-virtual {v0, v5}, Lcom/android/server/SystemServiceManager;->startService(Ljava/lang/String;)Lcom/android/server/SystemService;

    .line 1420
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 1424
    const-string v0, "StartDevicePolicyManager"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1425
    iget-object v0, v6, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    const-class v5, Lcom/android/server/devicepolicy/DevicePolicyManagerService$Lifecycle;

    invoke-virtual {v0, v5}, Lcom/android/server/SystemServiceManager;->startService(Ljava/lang/Class;)Lcom/android/server/SystemService;

    .line 1426
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 1428
    if-nez v33, :cond_10

    .line 1429
    const-string v0, "StartStatusBarManagerService"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1431
    :try_start_1a
    new-instance v0, Lcom/android/server/statusbar/StatusBarManagerService;

    invoke-direct {v0, v3}, Lcom/android/server/statusbar/StatusBarManagerService;-><init>(Landroid/content/Context;)V
    :try_end_1a
    .catchall {:try_start_1a .. :try_end_1a} :catchall_d

    move-object v5, v0

    .line 1432
    .end local v44    # "statusBar":Lcom/android/server/statusbar/StatusBarManagerService;
    .local v5, "statusBar":Lcom/android/server/statusbar/StatusBarManagerService;
    :try_start_1b
    const-string/jumbo v0, "statusbar"

    invoke-static {v0, v5}, Landroid/os/ServiceManager;->addService(Ljava/lang/String;Landroid/os/IBinder;)V
    :try_end_1b
    .catchall {:try_start_1b .. :try_end_1b} :catchall_c

    .line 1435
    goto :goto_14

    .line 1433
    :catchall_c
    move-exception v0

    goto :goto_13

    .end local v5    # "statusBar":Lcom/android/server/statusbar/StatusBarManagerService;
    .restart local v44    # "statusBar":Lcom/android/server/statusbar/StatusBarManagerService;
    :catchall_d
    move-exception v0

    move-object/from16 v5, v44

    .line 1434
    .end local v44    # "statusBar":Lcom/android/server/statusbar/StatusBarManagerService;
    .restart local v0    # "e":Ljava/lang/Throwable;
    .restart local v5    # "statusBar":Lcom/android/server/statusbar/StatusBarManagerService;
    :goto_13
    move-object/from16 v44, v5

    .end local v5    # "statusBar":Lcom/android/server/statusbar/StatusBarManagerService;
    .restart local v44    # "statusBar":Lcom/android/server/statusbar/StatusBarManagerService;
    const-string/jumbo v5, "starting StatusBarManagerService"

    invoke-direct {v6, v5, v0}, Lcom/android/server/SystemServer;->reportWtf(Ljava/lang/String;Ljava/lang/Throwable;)V

    move-object/from16 v5, v44

    .line 1436
    .end local v0    # "e":Ljava/lang/Throwable;
    .end local v44    # "statusBar":Lcom/android/server/statusbar/StatusBarManagerService;
    .restart local v5    # "statusBar":Lcom/android/server/statusbar/StatusBarManagerService;
    :goto_14
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    goto :goto_15

    .line 1428
    .end local v5    # "statusBar":Lcom/android/server/statusbar/StatusBarManagerService;
    .restart local v44    # "statusBar":Lcom/android/server/statusbar/StatusBarManagerService;
    :cond_10
    move-object/from16 v5, v44

    .line 1438
    .end local v44    # "statusBar":Lcom/android/server/statusbar/StatusBarManagerService;
    .restart local v5    # "statusBar":Lcom/android/server/statusbar/StatusBarManagerService;
    :goto_15
    const-string/jumbo v0, "ro.product.project"

    move-object/from16 v44, v5

    .end local v5    # "statusBar":Lcom/android/server/statusbar/StatusBarManagerService;
    .restart local v44    # "statusBar":Lcom/android/server/statusbar/StatusBarManagerService;
    const-string v5, "DC1E_CN"

    invoke-static {v0, v5}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 1439
    .local v5, "value":Ljava/lang/String;
    if-eqz v5, :cond_13

    const-string v0, "BX1E_EU"

    invoke-virtual {v5, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_12

    const-string v0, "BX1E_CN"

    invoke-virtual {v5, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_11

    goto :goto_16

    :cond_11
    move-object/from16 v45, v5

    goto :goto_1b

    .line 1440
    :cond_12
    :goto_16
    const-string v0, "StartTopActivityChangeService"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1442
    :try_start_1c
    new-instance v0, Landroid/view/TopAppChangedService;

    invoke-direct {v0, v3}, Landroid/view/TopAppChangedService;-><init>(Landroid/content/Context;)V
    :try_end_1c
    .catchall {:try_start_1c .. :try_end_1c} :catchall_10

    move-object/from16 v26, v0

    .line 1443
    :try_start_1d
    const-string/jumbo v0, "topactivitychange"
    :try_end_1d
    .catchall {:try_start_1d .. :try_end_1d} :catchall_f

    move-object/from16 v45, v5

    move-object/from16 v5, v26

    .end local v26    # "mTopAppChangedService":Landroid/view/TopAppChangedService;
    .local v5, "mTopAppChangedService":Landroid/view/TopAppChangedService;
    .local v45, "value":Ljava/lang/String;
    :try_start_1e
    invoke-static {v0, v5}, Landroid/os/ServiceManager;->addService(Ljava/lang/String;Landroid/os/IBinder;)V
    :try_end_1e
    .catchall {:try_start_1e .. :try_end_1e} :catchall_e

    .line 1447
    move-object/from16 v26, v5

    goto :goto_18

    .line 1444
    :catchall_e
    move-exception v0

    move-object/from16 v26, v5

    goto :goto_17

    .end local v45    # "value":Ljava/lang/String;
    .local v5, "value":Ljava/lang/String;
    .restart local v26    # "mTopAppChangedService":Landroid/view/TopAppChangedService;
    :catchall_f
    move-exception v0

    move-object/from16 v45, v5

    move-object/from16 v5, v26

    .end local v26    # "mTopAppChangedService":Landroid/view/TopAppChangedService;
    .local v5, "mTopAppChangedService":Landroid/view/TopAppChangedService;
    .restart local v45    # "value":Ljava/lang/String;
    goto :goto_17

    .end local v45    # "value":Ljava/lang/String;
    .local v5, "value":Ljava/lang/String;
    .restart local v26    # "mTopAppChangedService":Landroid/view/TopAppChangedService;
    :catchall_10
    move-exception v0

    move-object/from16 v45, v5

    .line 1445
    .end local v5    # "value":Ljava/lang/String;
    .restart local v0    # "e":Ljava/lang/Throwable;
    .restart local v45    # "value":Ljava/lang/String;
    :goto_17
    const-string v5, "Error Occur, Caution !!!!"

    invoke-virtual {v4, v5}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1446
    const-string/jumbo v5, "starting StartTopActivityChangeService"

    invoke-direct {v6, v5, v0}, Lcom/android/server/SystemServer;->reportWtf(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1448
    .end local v0    # "e":Ljava/lang/Throwable;
    :goto_18
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 1449
    const-string v0, "StartWindowViewObserverService"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1451
    :try_start_1f
    new-instance v0, Landroid/view/WindowViewObserverService;

    invoke-direct {v0, v3}, Landroid/view/WindowViewObserverService;-><init>(Landroid/content/Context;)V
    :try_end_1f
    .catchall {:try_start_1f .. :try_end_1f} :catchall_12

    move-object v5, v0

    .line 1452
    .end local v27    # "mWindowViewObserverService":Landroid/view/WindowViewObserverService;
    .local v5, "mWindowViewObserverService":Landroid/view/WindowViewObserverService;
    :try_start_20
    const-string/jumbo v0, "windowviewobserver"

    invoke-static {v0, v5}, Landroid/os/ServiceManager;->addService(Ljava/lang/String;Landroid/os/IBinder;)V
    :try_end_20
    .catchall {:try_start_20 .. :try_end_20} :catchall_11

    .line 1456
    goto :goto_1a

    .line 1453
    :catchall_11
    move-exception v0

    move-object/from16 v27, v5

    goto :goto_19

    .end local v5    # "mWindowViewObserverService":Landroid/view/WindowViewObserverService;
    .restart local v27    # "mWindowViewObserverService":Landroid/view/WindowViewObserverService;
    :catchall_12
    move-exception v0

    .line 1454
    .restart local v0    # "e":Ljava/lang/Throwable;
    :goto_19
    const-string v5, "Error Occur, Caution !!!!"

    invoke-virtual {v4, v5}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1455
    const-string/jumbo v5, "starting WindowViewObserverService"

    invoke-direct {v6, v5, v0}, Lcom/android/server/SystemServer;->reportWtf(Ljava/lang/String;Ljava/lang/Throwable;)V

    move-object/from16 v5, v27

    .line 1457
    .end local v0    # "e":Ljava/lang/Throwable;
    .end local v27    # "mWindowViewObserverService":Landroid/view/WindowViewObserverService;
    .restart local v5    # "mWindowViewObserverService":Landroid/view/WindowViewObserverService;
    :goto_1a
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    move-object/from16 v27, v5

    goto :goto_1b

    .line 1439
    .end local v45    # "value":Ljava/lang/String;
    .local v5, "value":Ljava/lang/String;
    .restart local v27    # "mWindowViewObserverService":Landroid/view/WindowViewObserverService;
    :cond_13
    move-object/from16 v45, v5

    .line 1459
    .end local v5    # "value":Ljava/lang/String;
    .restart local v45    # "value":Ljava/lang/String;
    :goto_1b
    const-string v0, "StartLocalConfigService"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1461
    :try_start_21
    new-instance v0, Lcom/yfvet/localconfigjni/LocalConfigService;

    invoke-direct {v0, v3}, Lcom/yfvet/localconfigjni/LocalConfigService;-><init>(Landroid/content/Context;)V
    :try_end_21
    .catchall {:try_start_21 .. :try_end_21} :catchall_14

    move-object v5, v0

    .line 1462
    .end local v25    # "mlocalconfigservice":Lcom/yfvet/localconfigjni/LocalConfigService;
    .local v5, "mlocalconfigservice":Lcom/yfvet/localconfigjni/LocalConfigService;
    :try_start_22
    const-string/jumbo v0, "localconfig"

    invoke-static {v0, v5}, Landroid/os/ServiceManager;->addService(Ljava/lang/String;Landroid/os/IBinder;)V
    :try_end_22
    .catchall {:try_start_22 .. :try_end_22} :catchall_13

    .line 1466
    move-object/from16 v25, v5

    goto :goto_1d

    .line 1463
    :catchall_13
    move-exception v0

    move-object/from16 v25, v5

    goto :goto_1c

    .end local v5    # "mlocalconfigservice":Lcom/yfvet/localconfigjni/LocalConfigService;
    .restart local v25    # "mlocalconfigservice":Lcom/yfvet/localconfigjni/LocalConfigService;
    :catchall_14
    move-exception v0

    .line 1464
    .restart local v0    # "e":Ljava/lang/Throwable;
    :goto_1c
    const-string v5, "Error Occur, Caution !!!!"

    invoke-virtual {v4, v5}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1465
    const-string/jumbo v5, "starting LocalConfigService"

    invoke-direct {v6, v5, v0}, Lcom/android/server/SystemServer;->reportWtf(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1467
    .end local v0    # "e":Ljava/lang/Throwable;
    :goto_1d
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 1468
    invoke-direct {v6, v3, v4}, Lcom/android/server/SystemServer;->startContentCaptureService(Landroid/content/Context;Lcom/android/server/utils/TimingsTraceAndSlog;)V

    .line 1469
    invoke-direct {v6, v3, v4}, Lcom/android/server/SystemServer;->startAttentionService(Landroid/content/Context;Lcom/android/server/utils/TimingsTraceAndSlog;)V

    .line 1471
    invoke-direct {v6, v3, v4}, Lcom/android/server/SystemServer;->startSystemCaptionsManagerService(Landroid/content/Context;Lcom/android/server/utils/TimingsTraceAndSlog;)V

    .line 1474
    const v0, 0x10401f0

    invoke-direct {v6, v3, v0}, Lcom/android/server/SystemServer;->deviceHasConfigString(Landroid/content/Context;I)Z

    move-result v0

    if-eqz v0, :cond_14

    .line 1475
    const-string v0, "StartAppPredictionService"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1476
    iget-object v0, v6, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    const-string v5, "com.android.server.appprediction.AppPredictionManagerService"

    invoke-virtual {v0, v5}, Lcom/android/server/SystemServiceManager;->startService(Ljava/lang/String;)Lcom/android/server/SystemService;

    .line 1477
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    goto :goto_1e

    .line 1479
    :cond_14
    const-string v0, "SystemServer"

    const-string v5, "AppPredictionService not defined by OEM"

    invoke-static {v0, v5}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1483
    :goto_1e
    const v0, 0x10401f7

    invoke-direct {v6, v3, v0}, Lcom/android/server/SystemServer;->deviceHasConfigString(Landroid/content/Context;I)Z

    move-result v0

    if-eqz v0, :cond_15

    .line 1484
    const-string v0, "StartContentSuggestionsService"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1485
    iget-object v0, v6, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    const-string v5, "com.android.server.contentsuggestions.ContentSuggestionsManagerService"

    invoke-virtual {v0, v5}, Lcom/android/server/SystemServiceManager;->startService(Ljava/lang/String;)Lcom/android/server/SystemService;

    .line 1486
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    goto :goto_1f

    .line 1488
    :cond_15
    const-string v0, "SystemServer"

    const-string v5, "ContentSuggestionsService not defined by OEM"

    invoke-static {v0, v5}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1491
    :goto_1f
    const-string v0, "InitConnectivityModuleConnector"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1493
    :try_start_23
    invoke-static {}, Landroid/net/ConnectivityModuleConnector;->getInstance()Landroid/net/ConnectivityModuleConnector;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/net/ConnectivityModuleConnector;->init(Landroid/content/Context;)V
    :try_end_23
    .catchall {:try_start_23 .. :try_end_23} :catchall_15

    .line 1496
    goto :goto_20

    .line 1494
    :catchall_15
    move-exception v0

    .line 1495
    .restart local v0    # "e":Ljava/lang/Throwable;
    const-string/jumbo v5, "initializing ConnectivityModuleConnector"

    invoke-direct {v6, v5, v0}, Lcom/android/server/SystemServer;->reportWtf(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1497
    .end local v0    # "e":Ljava/lang/Throwable;
    :goto_20
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 1499
    const-string v0, "InitNetworkStackClient"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1501
    :try_start_24
    invoke-static {}, Landroid/net/NetworkStackClient;->getInstance()Landroid/net/NetworkStackClient;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/NetworkStackClient;->init()V
    :try_end_24
    .catchall {:try_start_24 .. :try_end_24} :catchall_16

    .line 1504
    goto :goto_21

    .line 1502
    :catchall_16
    move-exception v0

    .line 1503
    .restart local v0    # "e":Ljava/lang/Throwable;
    const-string/jumbo v5, "initializing NetworkStackClient"

    invoke-direct {v6, v5, v0}, Lcom/android/server/SystemServer;->reportWtf(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1505
    .end local v0    # "e":Ljava/lang/Throwable;
    :goto_21
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 1507
    const-string v0, "StartNetworkManagementService"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1509
    :try_start_25
    invoke-static {v3}, Lcom/android/server/NetworkManagementService;->create(Landroid/content/Context;)Lcom/android/server/NetworkManagementService;

    move-result-object v0

    move-object v13, v0

    .line 1510
    const-string/jumbo v0, "network_management"

    invoke-static {v0, v13}, Landroid/os/ServiceManager;->addService(Ljava/lang/String;Landroid/os/IBinder;)V
    :try_end_25
    .catchall {:try_start_25 .. :try_end_25} :catchall_17

    .line 1513
    goto :goto_22

    .line 1511
    :catchall_17
    move-exception v0

    .line 1512
    .restart local v0    # "e":Ljava/lang/Throwable;
    const-string/jumbo v5, "starting NetworkManagement Service"

    invoke-direct {v6, v5, v0}, Lcom/android/server/SystemServer;->reportWtf(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1514
    .end local v0    # "e":Ljava/lang/Throwable;
    :goto_22
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 1517
    const-string v0, "StartIpSecService"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1519
    :try_start_26
    invoke-static {v3, v13}, Lcom/android/server/IpSecService;->create(Landroid/content/Context;Landroid/os/INetworkManagementService;)Lcom/android/server/IpSecService;

    move-result-object v0

    move-object v14, v0

    .line 1520
    const-string/jumbo v0, "ipsec"

    invoke-static {v0, v14}, Landroid/os/ServiceManager;->addService(Ljava/lang/String;Landroid/os/IBinder;)V
    :try_end_26
    .catchall {:try_start_26 .. :try_end_26} :catchall_18

    .line 1523
    goto :goto_23

    .line 1521
    :catchall_18
    move-exception v0

    .line 1522
    .restart local v0    # "e":Ljava/lang/Throwable;
    const-string/jumbo v5, "starting IpSec Service"

    invoke-direct {v6, v5, v0}, Lcom/android/server/SystemServer;->reportWtf(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1524
    .end local v0    # "e":Ljava/lang/Throwable;
    :goto_23
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 1526
    const-string v0, "StartTextServicesManager"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1527
    iget-object v0, v6, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    const-class v5, Lcom/android/server/textservices/TextServicesManagerService$Lifecycle;

    invoke-virtual {v0, v5}, Lcom/android/server/SystemServiceManager;->startService(Ljava/lang/Class;)Lcom/android/server/SystemService;

    .line 1528
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 1530
    if-nez v28, :cond_16

    .line 1531
    const-string v0, "StartTextClassificationManagerService"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1532
    iget-object v0, v6, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    const-class v5, Lcom/android/server/textclassifier/TextClassificationManagerService$Lifecycle;

    .line 1533
    invoke-virtual {v0, v5}, Lcom/android/server/SystemServiceManager;->startService(Ljava/lang/Class;)Lcom/android/server/SystemService;

    .line 1534
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 1537
    :cond_16
    const-string v0, "StartNetworkScoreService"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1538
    iget-object v0, v6, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    const-class v5, Lcom/android/server/NetworkScoreService$Lifecycle;

    invoke-virtual {v0, v5}, Lcom/android/server/SystemServiceManager;->startService(Ljava/lang/Class;)Lcom/android/server/SystemService;

    .line 1539
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 1541
    const-string v0, "StartNetworkStatsService"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1543
    :try_start_27
    invoke-static {v3, v13}, Lcom/android/server/net/NetworkStatsService;->create(Landroid/content/Context;Landroid/os/INetworkManagementService;)Lcom/android/server/net/NetworkStatsService;

    move-result-object v0

    move-object v15, v0

    .line 1544
    const-string/jumbo v0, "netstats"

    invoke-static {v0, v15}, Landroid/os/ServiceManager;->addService(Ljava/lang/String;Landroid/os/IBinder;)V
    :try_end_27
    .catchall {:try_start_27 .. :try_end_27} :catchall_19

    .line 1547
    goto :goto_24

    .line 1545
    :catchall_19
    move-exception v0

    .line 1546
    .restart local v0    # "e":Ljava/lang/Throwable;
    const-string/jumbo v5, "starting NetworkStats Service"

    invoke-direct {v6, v5, v0}, Lcom/android/server/SystemServer;->reportWtf(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1548
    .end local v0    # "e":Ljava/lang/Throwable;
    :goto_24
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 1550
    const-string v0, "StartNetworkPolicyManagerService"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1552
    :try_start_28
    new-instance v0, Lcom/android/server/net/NetworkPolicyManagerService;

    iget-object v5, v6, Lcom/android/server/SystemServer;->mActivityManagerService:Lcom/android/server/am/ActivityManagerService;

    invoke-direct {v0, v3, v5, v13}, Lcom/android/server/net/NetworkPolicyManagerService;-><init>(Landroid/content/Context;Landroid/app/IActivityManager;Landroid/os/INetworkManagementService;)V
    :try_end_28
    .catchall {:try_start_28 .. :try_end_28} :catchall_1b

    move-object v5, v0

    .line 1554
    .end local v16    # "networkPolicy":Lcom/android/server/net/NetworkPolicyManagerService;
    .local v5, "networkPolicy":Lcom/android/server/net/NetworkPolicyManagerService;
    :try_start_29
    const-string/jumbo v0, "netpolicy"

    invoke-static {v0, v5}, Landroid/os/ServiceManager;->addService(Ljava/lang/String;Landroid/os/IBinder;)V
    :try_end_29
    .catchall {:try_start_29 .. :try_end_29} :catchall_1a

    .line 1557
    goto :goto_26

    .line 1555
    :catchall_1a
    move-exception v0

    move-object/from16 v16, v5

    goto :goto_25

    .end local v5    # "networkPolicy":Lcom/android/server/net/NetworkPolicyManagerService;
    .restart local v16    # "networkPolicy":Lcom/android/server/net/NetworkPolicyManagerService;
    :catchall_1b
    move-exception v0

    .line 1556
    .restart local v0    # "e":Ljava/lang/Throwable;
    :goto_25
    const-string/jumbo v5, "starting NetworkPolicy Service"

    invoke-direct {v6, v5, v0}, Lcom/android/server/SystemServer;->reportWtf(Ljava/lang/String;Ljava/lang/Throwable;)V

    move-object/from16 v5, v16

    .line 1558
    .end local v0    # "e":Ljava/lang/Throwable;
    .end local v16    # "networkPolicy":Lcom/android/server/net/NetworkPolicyManagerService;
    .restart local v5    # "networkPolicy":Lcom/android/server/net/NetworkPolicyManagerService;
    :goto_26
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 1560
    invoke-virtual {v3}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    move/from16 v46, v7

    .end local v7    # "hasPdb":Z
    .local v46, "hasPdb":Z
    const-string v7, "android.hardware.wifi"

    invoke-virtual {v0, v7}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_17

    .line 1563
    const-string v0, "StartWifi"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1564
    iget-object v0, v6, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    const-string v7, "com.android.server.wifi.WifiService"

    move-object/from16 v47, v8

    .end local v8    # "notification":Landroid/app/INotificationManager;
    .local v47, "notification":Landroid/app/INotificationManager;
    const-string v8, "/apex/com.android.wifi/javalib/service-wifi.jar"

    invoke-virtual {v0, v7, v8}, Lcom/android/server/SystemServiceManager;->startServiceFromJar(Ljava/lang/String;Ljava/lang/String;)Lcom/android/server/SystemService;

    .line 1566
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 1567
    const-string v0, "StartWifiScanning"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1568
    iget-object v0, v6, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    const-string v7, "com.android.server.wifi.scanner.WifiScanningService"

    const-string v8, "/apex/com.android.wifi/javalib/service-wifi.jar"

    invoke-virtual {v0, v7, v8}, Lcom/android/server/SystemServiceManager;->startServiceFromJar(Ljava/lang/String;Ljava/lang/String;)Lcom/android/server/SystemService;

    .line 1570
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    goto :goto_27

    .line 1560
    .end local v47    # "notification":Landroid/app/INotificationManager;
    .restart local v8    # "notification":Landroid/app/INotificationManager;
    :cond_17
    move-object/from16 v47, v8

    .line 1573
    .end local v8    # "notification":Landroid/app/INotificationManager;
    .restart local v47    # "notification":Landroid/app/INotificationManager;
    :goto_27
    invoke-virtual {v3}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const-string v7, "android.hardware.wifi.rtt"

    invoke-virtual {v0, v7}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_18

    .line 1575
    const-string v0, "StartRttService"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1576
    iget-object v0, v6, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    const-string v7, "com.android.server.wifi.rtt.RttService"

    const-string v8, "/apex/com.android.wifi/javalib/service-wifi.jar"

    invoke-virtual {v0, v7, v8}, Lcom/android/server/SystemServiceManager;->startServiceFromJar(Ljava/lang/String;Ljava/lang/String;)Lcom/android/server/SystemService;

    .line 1578
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 1581
    :cond_18
    invoke-virtual {v3}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const-string v7, "android.hardware.wifi.aware"

    invoke-virtual {v0, v7}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_19

    .line 1583
    const-string v0, "StartWifiAware"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1584
    iget-object v0, v6, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    const-string v7, "com.android.server.wifi.aware.WifiAwareService"

    const-string v8, "/apex/com.android.wifi/javalib/service-wifi.jar"

    invoke-virtual {v0, v7, v8}, Lcom/android/server/SystemServiceManager;->startServiceFromJar(Ljava/lang/String;Ljava/lang/String;)Lcom/android/server/SystemService;

    .line 1586
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 1589
    :cond_19
    invoke-virtual {v3}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const-string v7, "android.hardware.wifi.direct"

    invoke-virtual {v0, v7}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1a

    .line 1591
    const-string v0, "StartWifiP2P"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1592
    iget-object v0, v6, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    const-string v7, "com.android.server.wifi.p2p.WifiP2pService"

    const-string v8, "/apex/com.android.wifi/javalib/service-wifi.jar"

    invoke-virtual {v0, v7, v8}, Lcom/android/server/SystemServiceManager;->startServiceFromJar(Ljava/lang/String;Ljava/lang/String;)Lcom/android/server/SystemService;

    .line 1594
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 1597
    :cond_1a
    invoke-virtual {v3}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const-string v7, "android.hardware.lowpan"

    invoke-virtual {v0, v7}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1b

    .line 1599
    const-string v0, "StartLowpan"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1600
    iget-object v0, v6, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    const-string v7, "com.android.server.lowpan.LowpanService"

    invoke-virtual {v0, v7}, Lcom/android/server/SystemServiceManager;->startService(Ljava/lang/String;)Lcom/android/server/SystemService;

    .line 1601
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 1604
    :cond_1b
    iget-object v0, v6, Lcom/android/server/SystemServer;->mPackageManager:Landroid/content/pm/PackageManager;

    const-string v7, "android.hardware.ethernet"

    invoke-virtual {v0, v7}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1c

    iget-object v0, v6, Lcom/android/server/SystemServer;->mPackageManager:Landroid/content/pm/PackageManager;

    .line 1605
    const-string v7, "android.hardware.usb.host"

    invoke-virtual {v0, v7}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1d

    .line 1606
    :cond_1c
    const-string v0, "StartEthernet"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1607
    iget-object v0, v6, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    const-string v7, "com.android.server.ethernet.EthernetService"

    invoke-virtual {v0, v7}, Lcom/android/server/SystemServiceManager;->startService(Ljava/lang/String;)Lcom/android/server/SystemService;

    .line 1608
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 1611
    :cond_1d
    const-string v0, "StartConnectivityService"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1613
    :try_start_2a
    new-instance v0, Lcom/android/server/ConnectivityService;

    invoke-direct {v0, v3, v13, v15, v5}, Lcom/android/server/ConnectivityService;-><init>(Landroid/content/Context;Landroid/os/INetworkManagementService;Landroid/net/INetworkStatsService;Landroid/net/INetworkPolicyManager;)V
    :try_end_2a
    .catchall {:try_start_2a .. :try_end_2a} :catchall_1e

    move-object v7, v0

    .line 1615
    .end local v17    # "connectivity":Lcom/android/server/ConnectivityService;
    .local v7, "connectivity":Lcom/android/server/ConnectivityService;
    :try_start_2b
    const-string v0, "connectivity"
    :try_end_2b
    .catchall {:try_start_2b .. :try_end_2b} :catchall_1d

    const/4 v8, 0x6

    move-object/from16 v48, v9

    const/4 v9, 0x0

    .end local v9    # "countryDetector":Lcom/android/server/CountryDetectorService;
    .local v48, "countryDetector":Lcom/android/server/CountryDetectorService;
    :try_start_2c
    invoke-static {v0, v7, v9, v8}, Landroid/os/ServiceManager;->addService(Ljava/lang/String;Landroid/os/IBinder;ZI)V

    .line 1618
    invoke-virtual {v5, v7}, Lcom/android/server/net/NetworkPolicyManagerService;->bindConnectivityManager(Landroid/net/IConnectivityManager;)V
    :try_end_2c
    .catchall {:try_start_2c .. :try_end_2c} :catchall_1c

    .line 1621
    move-object/from16 v17, v7

    goto :goto_29

    .line 1619
    :catchall_1c
    move-exception v0

    move-object/from16 v17, v7

    goto :goto_28

    .end local v48    # "countryDetector":Lcom/android/server/CountryDetectorService;
    .restart local v9    # "countryDetector":Lcom/android/server/CountryDetectorService;
    :catchall_1d
    move-exception v0

    move-object/from16 v48, v9

    move-object/from16 v17, v7

    .end local v9    # "countryDetector":Lcom/android/server/CountryDetectorService;
    .restart local v48    # "countryDetector":Lcom/android/server/CountryDetectorService;
    goto :goto_28

    .end local v7    # "connectivity":Lcom/android/server/ConnectivityService;
    .end local v48    # "countryDetector":Lcom/android/server/CountryDetectorService;
    .restart local v9    # "countryDetector":Lcom/android/server/CountryDetectorService;
    .restart local v17    # "connectivity":Lcom/android/server/ConnectivityService;
    :catchall_1e
    move-exception v0

    move-object/from16 v48, v9

    .line 1620
    .end local v9    # "countryDetector":Lcom/android/server/CountryDetectorService;
    .restart local v0    # "e":Ljava/lang/Throwable;
    .restart local v48    # "countryDetector":Lcom/android/server/CountryDetectorService;
    :goto_28
    const-string/jumbo v7, "starting Connectivity Service"

    invoke-direct {v6, v7, v0}, Lcom/android/server/SystemServer;->reportWtf(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1622
    .end local v0    # "e":Ljava/lang/Throwable;
    :goto_29
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 1624
    const-string v0, "StartNsdService"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1626
    :try_start_2d
    invoke-static {v3}, Lcom/android/server/NsdService;->create(Landroid/content/Context;)Lcom/android/server/NsdService;

    move-result-object v0
    :try_end_2d
    .catchall {:try_start_2d .. :try_end_2d} :catchall_20

    move-object v7, v0

    .line 1627
    .end local v19    # "serviceDiscovery":Lcom/android/server/NsdService;
    .local v7, "serviceDiscovery":Lcom/android/server/NsdService;
    :try_start_2e
    const-string/jumbo v0, "servicediscovery"

    invoke-static {v0, v7}, Landroid/os/ServiceManager;->addService(Ljava/lang/String;Landroid/os/IBinder;)V
    :try_end_2e
    .catchall {:try_start_2e .. :try_end_2e} :catchall_1f

    .line 1631
    move-object/from16 v19, v7

    goto :goto_2b

    .line 1629
    :catchall_1f
    move-exception v0

    move-object/from16 v19, v7

    goto :goto_2a

    .end local v7    # "serviceDiscovery":Lcom/android/server/NsdService;
    .restart local v19    # "serviceDiscovery":Lcom/android/server/NsdService;
    :catchall_20
    move-exception v0

    .line 1630
    .restart local v0    # "e":Ljava/lang/Throwable;
    :goto_2a
    const-string/jumbo v7, "starting Service Discovery Service"

    invoke-direct {v6, v7, v0}, Lcom/android/server/SystemServer;->reportWtf(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1632
    .end local v0    # "e":Ljava/lang/Throwable;
    :goto_2b
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 1634
    const-string v0, "StartSystemUpdateManagerService"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1636
    :try_start_2f
    const-string/jumbo v0, "system_update"

    new-instance v7, Lcom/android/server/SystemUpdateManagerService;

    invoke-direct {v7, v3}, Lcom/android/server/SystemUpdateManagerService;-><init>(Landroid/content/Context;)V

    invoke-static {v0, v7}, Landroid/os/ServiceManager;->addService(Ljava/lang/String;Landroid/os/IBinder;)V
    :try_end_2f
    .catchall {:try_start_2f .. :try_end_2f} :catchall_21

    .line 1640
    goto :goto_2c

    .line 1638
    :catchall_21
    move-exception v0

    .line 1639
    .restart local v0    # "e":Ljava/lang/Throwable;
    const-string/jumbo v7, "starting SystemUpdateManagerService"

    invoke-direct {v6, v7, v0}, Lcom/android/server/SystemServer;->reportWtf(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1641
    .end local v0    # "e":Ljava/lang/Throwable;
    :goto_2c
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 1643
    const-string v0, "StartUpdateLockService"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1645
    :try_start_30
    const-string/jumbo v0, "updatelock"

    new-instance v7, Lcom/android/server/UpdateLockService;

    invoke-direct {v7, v3}, Lcom/android/server/UpdateLockService;-><init>(Landroid/content/Context;)V

    invoke-static {v0, v7}, Landroid/os/ServiceManager;->addService(Ljava/lang/String;Landroid/os/IBinder;)V
    :try_end_30
    .catchall {:try_start_30 .. :try_end_30} :catchall_22

    .line 1649
    goto :goto_2d

    .line 1647
    :catchall_22
    move-exception v0

    .line 1648
    .restart local v0    # "e":Ljava/lang/Throwable;
    const-string/jumbo v7, "starting UpdateLockService"

    invoke-direct {v6, v7, v0}, Lcom/android/server/SystemServer;->reportWtf(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1650
    .end local v0    # "e":Ljava/lang/Throwable;
    :goto_2d
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 1652
    const-string v0, "StartNotificationManager"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1653
    iget-object v0, v6, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    const-class v7, Lcom/android/server/notification/NotificationManagerService;

    invoke-virtual {v0, v7}, Lcom/android/server/SystemServiceManager;->startService(Ljava/lang/Class;)Lcom/android/server/SystemService;

    .line 1654
    invoke-static {v3}, Lcom/android/internal/notification/SystemNotificationChannels;->removeDeprecated(Landroid/content/Context;)V

    .line 1655
    invoke-static {v3}, Lcom/android/internal/notification/SystemNotificationChannels;->createAll(Landroid/content/Context;)V

    .line 1656
    nop

    .line 1657
    const-string/jumbo v0, "notification"

    invoke-static {v0}, Landroid/os/ServiceManager;->getService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    .line 1656
    invoke-static {v0}, Landroid/app/INotificationManager$Stub;->asInterface(Landroid/os/IBinder;)Landroid/app/INotificationManager;

    move-result-object v8

    .line 1658
    .end local v47    # "notification":Landroid/app/INotificationManager;
    .restart local v8    # "notification":Landroid/app/INotificationManager;
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 1660
    const-string v0, "StartDeviceMonitor"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1661
    iget-object v0, v6, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    const-class v7, Lcom/android/server/storage/DeviceStorageMonitorService;

    invoke-virtual {v0, v7}, Lcom/android/server/SystemServiceManager;->startService(Ljava/lang/Class;)Lcom/android/server/SystemService;

    .line 1662
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 1664
    const-string v0, "StartLocationManagerService"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1665
    iget-object v0, v6, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    const-class v7, Lcom/android/server/location/LocationManagerService$Lifecycle;

    invoke-virtual {v0, v7}, Lcom/android/server/SystemServiceManager;->startService(Ljava/lang/Class;)Lcom/android/server/SystemService;

    .line 1666
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 1668
    const-string v0, "StartCountryDetectorService"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1670
    :try_start_31
    new-instance v0, Lcom/android/server/CountryDetectorService;

    invoke-direct {v0, v3}, Lcom/android/server/CountryDetectorService;-><init>(Landroid/content/Context;)V
    :try_end_31
    .catchall {:try_start_31 .. :try_end_31} :catchall_24

    move-object v9, v0

    .line 1671
    .end local v48    # "countryDetector":Lcom/android/server/CountryDetectorService;
    .restart local v9    # "countryDetector":Lcom/android/server/CountryDetectorService;
    :try_start_32
    const-string v0, "country_detector"

    invoke-static {v0, v9}, Landroid/os/ServiceManager;->addService(Ljava/lang/String;Landroid/os/IBinder;)V
    :try_end_32
    .catchall {:try_start_32 .. :try_end_32} :catchall_23

    .line 1674
    goto :goto_2f

    .line 1672
    :catchall_23
    move-exception v0

    goto :goto_2e

    .end local v9    # "countryDetector":Lcom/android/server/CountryDetectorService;
    .restart local v48    # "countryDetector":Lcom/android/server/CountryDetectorService;
    :catchall_24
    move-exception v0

    move-object/from16 v9, v48

    .line 1673
    .end local v48    # "countryDetector":Lcom/android/server/CountryDetectorService;
    .restart local v0    # "e":Ljava/lang/Throwable;
    .restart local v9    # "countryDetector":Lcom/android/server/CountryDetectorService;
    :goto_2e
    const-string/jumbo v7, "starting Country Detector"

    invoke-direct {v6, v7, v0}, Lcom/android/server/SystemServer;->reportWtf(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1675
    .end local v0    # "e":Ljava/lang/Throwable;
    :goto_2f
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 1677
    const-string v0, "StartTimeDetectorService"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1679
    :try_start_33
    iget-object v0, v6, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    const-string v7, "com.android.server.timedetector.TimeDetectorService$Lifecycle"

    invoke-virtual {v0, v7}, Lcom/android/server/SystemServiceManager;->startService(Ljava/lang/String;)Lcom/android/server/SystemService;
    :try_end_33
    .catchall {:try_start_33 .. :try_end_33} :catchall_25

    .line 1682
    goto :goto_30

    .line 1680
    :catchall_25
    move-exception v0

    .line 1681
    .restart local v0    # "e":Ljava/lang/Throwable;
    const-string/jumbo v7, "starting StartTimeDetectorService service"

    invoke-direct {v6, v7, v0}, Lcom/android/server/SystemServer;->reportWtf(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1683
    .end local v0    # "e":Ljava/lang/Throwable;
    :goto_30
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 1685
    const-string v0, "StartTimeZoneDetectorService"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1687
    :try_start_34
    iget-object v0, v6, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    const-string v7, "com.android.server.timezonedetector.TimeZoneDetectorService$Lifecycle"

    invoke-virtual {v0, v7}, Lcom/android/server/SystemServiceManager;->startService(Ljava/lang/String;)Lcom/android/server/SystemService;
    :try_end_34
    .catchall {:try_start_34 .. :try_end_34} :catchall_26

    .line 1690
    goto :goto_31

    .line 1688
    :catchall_26
    move-exception v0

    .line 1689
    .restart local v0    # "e":Ljava/lang/Throwable;
    const-string/jumbo v7, "starting StartTimeZoneDetectorService service"

    invoke-direct {v6, v7, v0}, Lcom/android/server/SystemServer;->reportWtf(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1691
    .end local v0    # "e":Ljava/lang/Throwable;
    :goto_31
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 1693
    if-nez v33, :cond_1e

    .line 1694
    const-string v0, "StartSearchManagerService"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1696
    :try_start_35
    iget-object v0, v6, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    const-string v7, "com.android.server.search.SearchManagerService$Lifecycle"

    invoke-virtual {v0, v7}, Lcom/android/server/SystemServiceManager;->startService(Ljava/lang/String;)Lcom/android/server/SystemService;
    :try_end_35
    .catchall {:try_start_35 .. :try_end_35} :catchall_27

    .line 1699
    goto :goto_32

    .line 1697
    :catchall_27
    move-exception v0

    .line 1698
    .restart local v0    # "e":Ljava/lang/Throwable;
    const-string/jumbo v7, "starting Search Service"

    invoke-direct {v6, v7, v0}, Lcom/android/server/SystemServer;->reportWtf(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1700
    .end local v0    # "e":Ljava/lang/Throwable;
    :goto_32
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 1703
    :cond_1e
    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v7, 0x111007e

    invoke-virtual {v0, v7}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    if-eqz v0, :cond_1f

    .line 1704
    const-string v0, "StartWallpaperManagerService"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1705
    iget-object v0, v6, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    const-string v7, "com.android.server.wallpaper.WallpaperManagerService$Lifecycle"

    invoke-virtual {v0, v7}, Lcom/android/server/SystemServiceManager;->startService(Ljava/lang/String;)Lcom/android/server/SystemService;

    .line 1706
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    goto :goto_33

    .line 1708
    :cond_1f
    const-string v0, "SystemServer"

    const-string v7, "Wallpaper service disabled by config"

    invoke-static {v0, v7}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1711
    :goto_33
    const-string v0, "StartAudioService"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1712
    if-nez v34, :cond_20

    .line 1713
    iget-object v0, v6, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    const-class v7, Lcom/android/server/audio/AudioService$Lifecycle;

    invoke-virtual {v0, v7}, Lcom/android/server/SystemServiceManager;->startService(Ljava/lang/Class;)Lcom/android/server/SystemService;

    move-object/from16 v16, v5

    move-object/from16 v47, v8

    goto :goto_35

    .line 1715
    :cond_20
    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v7, 0x1040208

    .line 1716
    invoke-virtual {v0, v7}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v7

    .line 1718
    .local v7, "className":Ljava/lang/String;
    :try_start_36
    iget-object v0, v6, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;
    :try_end_36
    .catchall {:try_start_36 .. :try_end_36} :catchall_2a

    move-object/from16 v16, v5

    .end local v5    # "networkPolicy":Lcom/android/server/net/NetworkPolicyManagerService;
    .restart local v16    # "networkPolicy":Lcom/android/server/net/NetworkPolicyManagerService;
    :try_start_37
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_37
    .catchall {:try_start_37 .. :try_end_37} :catchall_29

    move-object/from16 v47, v8

    .end local v8    # "notification":Landroid/app/INotificationManager;
    .restart local v47    # "notification":Landroid/app/INotificationManager;
    :try_start_38
    const-string v8, "$Lifecycle"

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Lcom/android/server/SystemServiceManager;->startService(Ljava/lang/String;)Lcom/android/server/SystemService;
    :try_end_38
    .catchall {:try_start_38 .. :try_end_38} :catchall_28

    .line 1721
    goto :goto_35

    .line 1719
    :catchall_28
    move-exception v0

    goto :goto_34

    .end local v47    # "notification":Landroid/app/INotificationManager;
    .restart local v8    # "notification":Landroid/app/INotificationManager;
    :catchall_29
    move-exception v0

    move-object/from16 v47, v8

    .end local v8    # "notification":Landroid/app/INotificationManager;
    .restart local v47    # "notification":Landroid/app/INotificationManager;
    goto :goto_34

    .end local v16    # "networkPolicy":Lcom/android/server/net/NetworkPolicyManagerService;
    .end local v47    # "notification":Landroid/app/INotificationManager;
    .restart local v5    # "networkPolicy":Lcom/android/server/net/NetworkPolicyManagerService;
    .restart local v8    # "notification":Landroid/app/INotificationManager;
    :catchall_2a
    move-exception v0

    move-object/from16 v16, v5

    move-object/from16 v47, v8

    .line 1720
    .end local v5    # "networkPolicy":Lcom/android/server/net/NetworkPolicyManagerService;
    .end local v8    # "notification":Landroid/app/INotificationManager;
    .restart local v0    # "e":Ljava/lang/Throwable;
    .restart local v16    # "networkPolicy":Lcom/android/server/net/NetworkPolicyManagerService;
    .restart local v47    # "notification":Landroid/app/INotificationManager;
    :goto_34
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v8, "starting "

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v6, v5, v0}, Lcom/android/server/SystemServer;->reportWtf(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1723
    .end local v0    # "e":Ljava/lang/Throwable;
    .end local v7    # "className":Ljava/lang/String;
    :goto_35
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 1725
    const-string v0, "StartSoundTriggerMiddlewareService"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1727
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 1729
    iget-object v0, v6, Lcom/android/server/SystemServer;->mPackageManager:Landroid/content/pm/PackageManager;

    const-string v5, "android.hardware.broadcastradio"

    invoke-virtual {v0, v5}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_21

    .line 1730
    const-string v0, "StartBroadcastRadioService"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1731
    iget-object v0, v6, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    const-class v5, Lcom/android/server/broadcastradio/BroadcastRadioService;

    invoke-virtual {v0, v5}, Lcom/android/server/SystemServiceManager;->startService(Ljava/lang/Class;)Lcom/android/server/SystemService;

    .line 1732
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 1735
    :cond_21
    const-string v0, "StartDockObserver"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1736
    iget-object v0, v6, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    const-class v5, Lcom/android/server/DockObserver;

    invoke-virtual {v0, v5}, Lcom/android/server/SystemServiceManager;->startService(Ljava/lang/Class;)Lcom/android/server/SystemService;

    .line 1737
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 1739
    if-eqz v33, :cond_22

    .line 1740
    const-string v0, "StartThermalObserver"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1741
    iget-object v0, v6, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    const-string v5, "com.google.android.clockwork.ThermalObserver"

    invoke-virtual {v0, v5}, Lcom/android/server/SystemServiceManager;->startService(Ljava/lang/String;)Lcom/android/server/SystemService;

    .line 1742
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 1745
    :cond_22
    const-string v0, "StartWiredAccessoryManager"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1748
    :try_start_39
    new-instance v0, Lcom/android/server/WiredAccessoryManager;

    invoke-direct {v0, v3, v2}, Lcom/android/server/WiredAccessoryManager;-><init>(Landroid/content/Context;Lcom/android/server/input/InputManagerService;)V

    invoke-virtual {v2, v0}, Lcom/android/server/input/InputManagerService;->setWiredAccessoryCallbacks(Lcom/android/server/input/InputManagerService$WiredAccessoryCallbacks;)V
    :try_end_39
    .catchall {:try_start_39 .. :try_end_39} :catchall_2b

    .line 1752
    goto :goto_36

    .line 1750
    :catchall_2b
    move-exception v0

    .line 1751
    .restart local v0    # "e":Ljava/lang/Throwable;
    const-string/jumbo v5, "starting WiredAccessoryManager"

    invoke-direct {v6, v5, v0}, Lcom/android/server/SystemServer;->reportWtf(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1753
    .end local v0    # "e":Ljava/lang/Throwable;
    :goto_36
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 1755
    iget-object v0, v6, Lcom/android/server/SystemServer;->mPackageManager:Landroid/content/pm/PackageManager;

    const-string v5, "android.software.midi"

    invoke-virtual {v0, v5}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_23

    .line 1757
    const-string v0, "StartMidiManager"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1758
    iget-object v0, v6, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    const-string v5, "com.android.server.midi.MidiService$Lifecycle"

    invoke-virtual {v0, v5}, Lcom/android/server/SystemServiceManager;->startService(Ljava/lang/String;)Lcom/android/server/SystemService;

    .line 1759
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 1763
    :cond_23
    const-string v0, "StartAdbService"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1765
    :try_start_3a
    iget-object v0, v6, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    const-string v5, "com.android.server.adb.AdbService$Lifecycle"

    invoke-virtual {v0, v5}, Lcom/android/server/SystemServiceManager;->startService(Ljava/lang/String;)Lcom/android/server/SystemService;
    :try_end_3a
    .catchall {:try_start_3a .. :try_end_3a} :catchall_2c

    .line 1768
    goto :goto_37

    .line 1766
    :catchall_2c
    move-exception v0

    .line 1767
    .restart local v0    # "e":Ljava/lang/Throwable;
    const-string v5, "SystemServer"

    const-string v7, "Failure starting AdbService"

    invoke-static {v5, v7}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1769
    .end local v0    # "e":Ljava/lang/Throwable;
    :goto_37
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 1771
    iget-object v0, v6, Lcom/android/server/SystemServer;->mPackageManager:Landroid/content/pm/PackageManager;

    const-string v5, "android.hardware.usb.host"

    invoke-virtual {v0, v5}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_24

    iget-object v0, v6, Lcom/android/server/SystemServer;->mPackageManager:Landroid/content/pm/PackageManager;

    .line 1772
    const-string v5, "android.hardware.usb.accessory"

    invoke-virtual {v0, v5}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_24

    if-eqz v32, :cond_25

    .line 1776
    :cond_24
    const-string v0, "StartUsbService"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1777
    iget-object v0, v6, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    const-string v5, "com.android.server.usb.UsbService$Lifecycle"

    invoke-virtual {v0, v5}, Lcom/android/server/SystemServiceManager;->startService(Ljava/lang/String;)Lcom/android/server/SystemService;

    .line 1778
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 1781
    :cond_25
    if-nez v33, :cond_26

    .line 1782
    const-string v0, "StartSerialService"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1785
    :try_start_3b
    new-instance v0, Lcom/android/server/SerialService;

    invoke-direct {v0, v3}, Lcom/android/server/SerialService;-><init>(Landroid/content/Context;)V
    :try_end_3b
    .catchall {:try_start_3b .. :try_end_3b} :catchall_2e

    move-object v5, v0

    .line 1786
    .end local v21    # "serial":Lcom/android/server/SerialService;
    .local v5, "serial":Lcom/android/server/SerialService;
    :try_start_3c
    const-string/jumbo v0, "serial"

    invoke-static {v0, v5}, Landroid/os/ServiceManager;->addService(Ljava/lang/String;Landroid/os/IBinder;)V
    :try_end_3c
    .catchall {:try_start_3c .. :try_end_3c} :catchall_2d

    .line 1789
    goto :goto_39

    .line 1787
    :catchall_2d
    move-exception v0

    move-object/from16 v21, v5

    goto :goto_38

    .end local v5    # "serial":Lcom/android/server/SerialService;
    .restart local v21    # "serial":Lcom/android/server/SerialService;
    :catchall_2e
    move-exception v0

    .line 1788
    .restart local v0    # "e":Ljava/lang/Throwable;
    :goto_38
    const-string v5, "SystemServer"

    const-string v7, "Failure starting SerialService"

    invoke-static {v5, v7, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    move-object/from16 v5, v21

    .line 1790
    .end local v0    # "e":Ljava/lang/Throwable;
    .end local v21    # "serial":Lcom/android/server/SerialService;
    .restart local v5    # "serial":Lcom/android/server/SerialService;
    :goto_39
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    move-object/from16 v21, v5

    .line 1793
    .end local v5    # "serial":Lcom/android/server/SerialService;
    .restart local v21    # "serial":Lcom/android/server/SerialService;
    :cond_26
    const-string v0, "StartHardwarePropertiesManagerService"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1795
    :try_start_3d
    new-instance v0, Lcom/android/server/HardwarePropertiesManagerService;

    invoke-direct {v0, v3}, Lcom/android/server/HardwarePropertiesManagerService;-><init>(Landroid/content/Context;)V
    :try_end_3d
    .catchall {:try_start_3d .. :try_end_3d} :catchall_30

    move-object v5, v0

    .line 1796
    .end local v24    # "hardwarePropertiesService":Lcom/android/server/HardwarePropertiesManagerService;
    .local v5, "hardwarePropertiesService":Lcom/android/server/HardwarePropertiesManagerService;
    :try_start_3e
    const-string v0, "hardware_properties"

    invoke-static {v0, v5}, Landroid/os/ServiceManager;->addService(Ljava/lang/String;Landroid/os/IBinder;)V
    :try_end_3e
    .catchall {:try_start_3e .. :try_end_3e} :catchall_2f

    .line 1800
    move-object/from16 v24, v5

    goto :goto_3b

    .line 1798
    :catchall_2f
    move-exception v0

    move-object/from16 v24, v5

    goto :goto_3a

    .end local v5    # "hardwarePropertiesService":Lcom/android/server/HardwarePropertiesManagerService;
    .restart local v24    # "hardwarePropertiesService":Lcom/android/server/HardwarePropertiesManagerService;
    :catchall_30
    move-exception v0

    .line 1799
    .restart local v0    # "e":Ljava/lang/Throwable;
    :goto_3a
    const-string v5, "SystemServer"

    const-string v7, "Failure starting HardwarePropertiesManagerService"

    invoke-static {v5, v7, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1801
    .end local v0    # "e":Ljava/lang/Throwable;
    :goto_3b
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 1803
    const-string v0, "StartTwilightService"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1804
    iget-object v0, v6, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    const-class v5, Lcom/android/server/twilight/TwilightService;

    invoke-virtual {v0, v5}, Lcom/android/server/SystemServiceManager;->startService(Ljava/lang/Class;)Lcom/android/server/SystemService;

    .line 1805
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 1807
    const-string v0, "StartColorDisplay"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1808
    iget-object v0, v6, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    const-class v5, Lcom/android/server/display/color/ColorDisplayService;

    invoke-virtual {v0, v5}, Lcom/android/server/SystemServiceManager;->startService(Ljava/lang/Class;)Lcom/android/server/SystemService;

    .line 1809
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 1812
    const-string v0, "StartJobScheduler"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1813
    iget-object v0, v6, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    const-string v5, "com.android.server.job.JobSchedulerService"

    invoke-virtual {v0, v5}, Lcom/android/server/SystemServiceManager;->startService(Ljava/lang/String;)Lcom/android/server/SystemService;

    .line 1814
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 1816
    const-string v0, "StartSoundTrigger"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1818
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 1820
    const-string v0, "StartTrustManager"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1821
    iget-object v0, v6, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    const-class v5, Lcom/android/server/trust/TrustManagerService;

    invoke-virtual {v0, v5}, Lcom/android/server/SystemServiceManager;->startService(Ljava/lang/Class;)Lcom/android/server/SystemService;

    .line 1822
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 1824
    iget-object v0, v6, Lcom/android/server/SystemServer;->mPackageManager:Landroid/content/pm/PackageManager;

    const-string v5, "android.software.backup"

    invoke-virtual {v0, v5}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_27

    .line 1825
    const-string v0, "StartBackupManager"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1826
    iget-object v0, v6, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    const-string v5, "com.android.server.backup.BackupManagerService$Lifecycle"

    invoke-virtual {v0, v5}, Lcom/android/server/SystemServiceManager;->startService(Ljava/lang/String;)Lcom/android/server/SystemService;

    .line 1827
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 1830
    :cond_27
    iget-object v0, v6, Lcom/android/server/SystemServer;->mPackageManager:Landroid/content/pm/PackageManager;

    const-string v5, "android.software.app_widgets"

    invoke-virtual {v0, v5}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_28

    .line 1831
    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v5, 0x111006c

    invoke-virtual {v0, v5}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    if-eqz v0, :cond_29

    .line 1832
    :cond_28
    const-string v0, "StartAppWidgetService"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1833
    iget-object v0, v6, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    const-string v5, "com.android.server.appwidget.AppWidgetService"

    invoke-virtual {v0, v5}, Lcom/android/server/SystemServiceManager;->startService(Ljava/lang/String;)Lcom/android/server/SystemService;

    .line 1834
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 1838
    :cond_29
    const-string v0, "StartRoleManagerService"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1839
    iget-object v0, v6, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    new-instance v5, Lcom/android/server/role/RoleManagerService;

    iget-object v7, v6, Lcom/android/server/SystemServer;->mSystemContext:Landroid/content/Context;

    new-instance v8, Lcom/android/server/policy/role/LegacyRoleResolutionPolicy;

    invoke-direct {v8, v7}, Lcom/android/server/policy/role/LegacyRoleResolutionPolicy;-><init>(Landroid/content/Context;)V

    invoke-direct {v5, v7, v8}, Lcom/android/server/role/RoleManagerService;-><init>(Landroid/content/Context;Lcom/android/server/role/RoleManagerService$RoleHoldersResolver;)V

    invoke-virtual {v0, v5}, Lcom/android/server/SystemServiceManager;->startService(Lcom/android/server/SystemService;)V

    .line 1841
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 1847
    const-string v0, "StartVoiceRecognitionManager"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1848
    iget-object v0, v6, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    const-string v5, "com.android.server.voiceinteraction.VoiceInteractionManagerService"

    invoke-virtual {v0, v5}, Lcom/android/server/SystemServiceManager;->startService(Ljava/lang/String;)Lcom/android/server/SystemService;

    .line 1849
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 1851
    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-static {v0}, Lcom/android/server/GestureLauncherService;->isGestureLauncherEnabled(Landroid/content/res/Resources;)Z

    move-result v0

    if-eqz v0, :cond_2a

    .line 1852
    const-string v0, "StartGestureLauncher"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1853
    iget-object v0, v6, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    const-class v5, Lcom/android/server/GestureLauncherService;

    invoke-virtual {v0, v5}, Lcom/android/server/SystemServiceManager;->startService(Ljava/lang/Class;)Lcom/android/server/SystemService;

    .line 1854
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 1856
    :cond_2a
    const-string v0, "StartSensorNotification"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1857
    iget-object v0, v6, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    const-class v5, Lcom/android/server/SensorNotificationService;

    invoke-virtual {v0, v5}, Lcom/android/server/SystemServiceManager;->startService(Ljava/lang/Class;)Lcom/android/server/SystemService;

    .line 1858
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 1860
    iget-object v0, v6, Lcom/android/server/SystemServer;->mPackageManager:Landroid/content/pm/PackageManager;

    const-string v5, "android.hardware.context_hub"

    invoke-virtual {v0, v5}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2b

    .line 1861
    const-string v0, "StartContextHubSystemService"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1862
    iget-object v0, v6, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    const-class v5, Lcom/android/server/ContextHubSystemService;

    invoke-virtual {v0, v5}, Lcom/android/server/SystemServiceManager;->startService(Ljava/lang/Class;)Lcom/android/server/SystemService;

    .line 1863
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 1866
    :cond_2b
    const-string v0, "StartDiskStatsService"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1868
    :try_start_3f
    const-string v0, "diskstats"

    new-instance v5, Lcom/android/server/DiskStatsService;

    invoke-direct {v5, v3}, Lcom/android/server/DiskStatsService;-><init>(Landroid/content/Context;)V

    invoke-static {v0, v5}, Landroid/os/ServiceManager;->addService(Ljava/lang/String;Landroid/os/IBinder;)V
    :try_end_3f
    .catchall {:try_start_3f .. :try_end_3f} :catchall_31

    .line 1871
    goto :goto_3c

    .line 1869
    :catchall_31
    move-exception v0

    .line 1870
    .restart local v0    # "e":Ljava/lang/Throwable;
    const-string/jumbo v5, "starting DiskStats Service"

    invoke-direct {v6, v5, v0}, Lcom/android/server/SystemServer;->reportWtf(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1872
    .end local v0    # "e":Ljava/lang/Throwable;
    :goto_3c
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 1873
    const-string v0, "RuntimeService"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1875
    :try_start_40
    const-string/jumbo v0, "runtime"

    new-instance v5, Lcom/android/server/RuntimeService;

    invoke-direct {v5, v3}, Lcom/android/server/RuntimeService;-><init>(Landroid/content/Context;)V

    invoke-static {v0, v5}, Landroid/os/ServiceManager;->addService(Ljava/lang/String;Landroid/os/IBinder;)V
    :try_end_40
    .catchall {:try_start_40 .. :try_end_40} :catchall_32

    .line 1878
    goto :goto_3d

    .line 1876
    :catchall_32
    move-exception v0

    .line 1877
    .restart local v0    # "e":Ljava/lang/Throwable;
    const-string/jumbo v5, "starting RuntimeService"

    invoke-direct {v6, v5, v0}, Lcom/android/server/SystemServer;->reportWtf(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1879
    .end local v0    # "e":Ljava/lang/Throwable;
    :goto_3d
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 1885
    iget-boolean v0, v6, Lcom/android/server/SystemServer;->mOnlyCore:Z

    if-nez v0, :cond_2c

    .line 1886
    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v5, 0x111007d

    invoke-virtual {v0, v5}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    if-eqz v0, :cond_2c

    const/16 v43, 0x1

    goto :goto_3e

    :cond_2c
    const/16 v43, 0x0

    :goto_3e
    move/from16 v5, v43

    .line 1888
    .local v5, "startRulesManagerService":Z
    if-eqz v5, :cond_2d

    .line 1889
    const-string v0, "StartTimeZoneRulesManagerService"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1890
    iget-object v0, v6, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    const-string v7, "com.android.server.timezone.RulesManagerService$Lifecycle"

    invoke-virtual {v0, v7}, Lcom/android/server/SystemServiceManager;->startService(Ljava/lang/String;)Lcom/android/server/SystemService;

    .line 1891
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 1894
    :cond_2d
    if-nez v33, :cond_2e

    if-nez v29, :cond_2e

    .line 1895
    const-string v0, "StartNetworkTimeUpdateService"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1897
    :try_start_41
    new-instance v0, Lcom/android/server/NetworkTimeUpdateService;

    invoke-direct {v0, v3}, Lcom/android/server/NetworkTimeUpdateService;-><init>(Landroid/content/Context;)V
    :try_end_41
    .catchall {:try_start_41 .. :try_end_41} :catchall_34

    move-object v7, v0

    .line 1898
    .end local v22    # "networkTimeUpdater":Lcom/android/server/NetworkTimeUpdateService;
    .local v7, "networkTimeUpdater":Lcom/android/server/NetworkTimeUpdateService;
    :try_start_42
    const-string/jumbo v0, "network_time_update_service"

    invoke-static {v0, v7}, Landroid/os/ServiceManager;->addService(Ljava/lang/String;Landroid/os/IBinder;)V
    :try_end_42
    .catchall {:try_start_42 .. :try_end_42} :catchall_33

    .line 1901
    goto :goto_40

    .line 1899
    :catchall_33
    move-exception v0

    move-object/from16 v22, v7

    goto :goto_3f

    .end local v7    # "networkTimeUpdater":Lcom/android/server/NetworkTimeUpdateService;
    .restart local v22    # "networkTimeUpdater":Lcom/android/server/NetworkTimeUpdateService;
    :catchall_34
    move-exception v0

    .line 1900
    .restart local v0    # "e":Ljava/lang/Throwable;
    :goto_3f
    const-string/jumbo v7, "starting NetworkTimeUpdate service"

    invoke-direct {v6, v7, v0}, Lcom/android/server/SystemServer;->reportWtf(Ljava/lang/String;Ljava/lang/Throwable;)V

    move-object/from16 v7, v22

    .line 1902
    .end local v0    # "e":Ljava/lang/Throwable;
    .end local v22    # "networkTimeUpdater":Lcom/android/server/NetworkTimeUpdateService;
    .restart local v7    # "networkTimeUpdater":Lcom/android/server/NetworkTimeUpdateService;
    :goto_40
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    move-object/from16 v22, v7

    .line 1905
    .end local v7    # "networkTimeUpdater":Lcom/android/server/NetworkTimeUpdateService;
    .restart local v22    # "networkTimeUpdater":Lcom/android/server/NetworkTimeUpdateService;
    :cond_2e
    const-string v0, "EOLService"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1907
    :try_start_43
    const-string v0, "SystemServer"

    const-string v7, "ADD service YFVET EOLService"

    invoke-static {v0, v7}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1908
    iget-object v0, v6, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    const-class v7, Lcom/yfvet/server/eol/EndOfLineService;

    invoke-virtual {v0, v7}, Lcom/android/server/SystemServiceManager;->startService(Ljava/lang/Class;)Lcom/android/server/SystemService;
    :try_end_43
    .catchall {:try_start_43 .. :try_end_43} :catchall_35

    .line 1911
    goto :goto_41

    .line 1909
    :catchall_35
    move-exception v0

    .line 1910
    .restart local v0    # "e":Ljava/lang/Throwable;
    const-string/jumbo v7, "starting EOLService"

    invoke-direct {v6, v7, v0}, Lcom/android/server/SystemServer;->reportWtf(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1912
    .end local v0    # "e":Ljava/lang/Throwable;
    :goto_41
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 1913
    const-string v0, "CertBlacklister"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1915
    :try_start_44
    new-instance v0, Lcom/android/server/CertBlacklister;

    invoke-direct {v0, v3}, Lcom/android/server/CertBlacklister;-><init>(Landroid/content/Context;)V
    :try_end_44
    .catchall {:try_start_44 .. :try_end_44} :catchall_36

    .line 1918
    goto :goto_42

    .line 1916
    :catchall_36
    move-exception v0

    .line 1917
    .restart local v0    # "e":Ljava/lang/Throwable;
    const-string/jumbo v7, "starting CertBlacklister"

    invoke-direct {v6, v7, v0}, Lcom/android/server/SystemServer;->reportWtf(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1919
    .end local v0    # "e":Ljava/lang/Throwable;
    :goto_42
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 1923
    const-string v0, "StartEmergencyAffordanceService"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1924
    iget-object v0, v6, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    const-class v7, Lcom/android/server/emergency/EmergencyAffordanceService;

    invoke-virtual {v0, v7}, Lcom/android/server/SystemServiceManager;->startService(Ljava/lang/Class;)Lcom/android/server/SystemService;

    .line 1925
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 1928
    new-instance v0, Lcom/android/server/-$$Lambda$SystemServer$Y1gEdKr_Hb7K7cbTDAo_WOJ-SYI;

    invoke-direct {v0, v6}, Lcom/android/server/-$$Lambda$SystemServer$Y1gEdKr_Hb7K7cbTDAo_WOJ-SYI;-><init>(Lcom/android/server/SystemServer;)V

    const-string/jumbo v7, "startBlobStoreManagerService"

    invoke-static {v0, v7}, Lcom/android/server/SystemServerInitThreadPool;->submit(Ljava/lang/Runnable;Ljava/lang/String;)Ljava/util/concurrent/Future;

    move-result-object v0

    iput-object v0, v6, Lcom/android/server/SystemServer;->mBlobStoreServiceStart:Ljava/util/concurrent/Future;

    .line 1936
    const-string v0, "StartDreamManager"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1937
    iget-object v0, v6, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    const-class v7, Lcom/android/server/dreams/DreamManagerService;

    invoke-virtual {v0, v7}, Lcom/android/server/SystemServiceManager;->startService(Ljava/lang/Class;)Lcom/android/server/SystemService;

    .line 1938
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 1940
    const-string v0, "AddGraphicsStatsService"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1941
    new-instance v0, Landroid/graphics/GraphicsStatsService;

    invoke-direct {v0, v3}, Landroid/graphics/GraphicsStatsService;-><init>(Landroid/content/Context;)V

    const-string v7, "graphicsstats"

    invoke-static {v7, v0}, Landroid/os/ServiceManager;->addService(Ljava/lang/String;Landroid/os/IBinder;)V

    .line 1943
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 1945
    sget-boolean v0, Lcom/android/server/coverage/CoverageService;->ENABLED:Z

    if-eqz v0, :cond_2f

    .line 1946
    const-string v0, "AddCoverageService"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1947
    new-instance v0, Lcom/android/server/coverage/CoverageService;

    invoke-direct {v0}, Lcom/android/server/coverage/CoverageService;-><init>()V

    const-string v7, "coverage"

    invoke-static {v7, v0}, Landroid/os/ServiceManager;->addService(Ljava/lang/String;Landroid/os/IBinder;)V

    .line 1948
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 1951
    :cond_2f
    iget-object v0, v6, Lcom/android/server/SystemServer;->mPackageManager:Landroid/content/pm/PackageManager;

    const-string v7, "android.software.print"

    invoke-virtual {v0, v7}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_30

    .line 1952
    const-string v0, "StartPrintManager"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1953
    iget-object v0, v6, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    const-string v7, "com.android.server.print.PrintManagerService"

    invoke-virtual {v0, v7}, Lcom/android/server/SystemServiceManager;->startService(Ljava/lang/String;)Lcom/android/server/SystemService;

    .line 1954
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 1957
    :cond_30
    iget-object v0, v6, Lcom/android/server/SystemServer;->mPackageManager:Landroid/content/pm/PackageManager;

    const-string v7, "android.software.companion_device_setup"

    invoke-virtual {v0, v7}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_31

    .line 1958
    const-string v0, "StartCompanionDeviceManager"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1959
    iget-object v0, v6, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    const-string v7, "com.android.server.companion.CompanionDeviceManagerService"

    invoke-virtual {v0, v7}, Lcom/android/server/SystemServiceManager;->startService(Ljava/lang/String;)Lcom/android/server/SystemService;

    .line 1960
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 1963
    :cond_31
    const-string v0, "StartRestrictionManager"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1964
    iget-object v0, v6, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    const-class v7, Lcom/android/server/restrictions/RestrictionsManagerService;

    invoke-virtual {v0, v7}, Lcom/android/server/SystemServiceManager;->startService(Ljava/lang/Class;)Lcom/android/server/SystemService;

    .line 1965
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 1967
    const-string v0, "StartMediaSessionService"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1968
    iget-object v0, v6, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    const-class v7, Lcom/android/server/media/MediaSessionService;

    invoke-virtual {v0, v7}, Lcom/android/server/SystemServiceManager;->startService(Ljava/lang/Class;)Lcom/android/server/SystemService;

    .line 1969
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 1971
    iget-object v0, v6, Lcom/android/server/SystemServer;->mPackageManager:Landroid/content/pm/PackageManager;

    const-string v7, "android.hardware.hdmi.cec"

    invoke-virtual {v0, v7}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_32

    .line 1972
    const-string v0, "StartHdmiControlService"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1973
    iget-object v0, v6, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    const-class v7, Lcom/android/server/hdmi/HdmiControlService;

    invoke-virtual {v0, v7}, Lcom/android/server/SystemServiceManager;->startService(Ljava/lang/Class;)Lcom/android/server/SystemService;

    .line 1974
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 1977
    :cond_32
    iget-object v0, v6, Lcom/android/server/SystemServer;->mPackageManager:Landroid/content/pm/PackageManager;

    const-string v7, "android.software.live_tv"

    invoke-virtual {v0, v7}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_33

    iget-object v0, v6, Lcom/android/server/SystemServer;->mPackageManager:Landroid/content/pm/PackageManager;

    .line 1978
    const-string v7, "android.software.leanback"

    invoke-virtual {v0, v7}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_34

    .line 1979
    :cond_33
    const-string v0, "StartTvInputManager"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1980
    iget-object v0, v6, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    const-class v7, Lcom/android/server/tv/TvInputManagerService;

    invoke-virtual {v0, v7}, Lcom/android/server/SystemServiceManager;->startService(Ljava/lang/Class;)Lcom/android/server/SystemService;

    .line 1981
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 1984
    :cond_34
    iget-object v0, v6, Lcom/android/server/SystemServer;->mPackageManager:Landroid/content/pm/PackageManager;

    const-string v7, "android.hardware.tv.tuner"

    invoke-virtual {v0, v7}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_35

    .line 1985
    const-string v0, "StartTunerResourceManager"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1986
    iget-object v0, v6, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    const-class v7, Lcom/android/server/tv/tunerresourcemanager/TunerResourceManagerService;

    invoke-virtual {v0, v7}, Lcom/android/server/SystemServiceManager;->startService(Ljava/lang/Class;)Lcom/android/server/SystemService;

    .line 1987
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 1990
    :cond_35
    iget-object v0, v6, Lcom/android/server/SystemServer;->mPackageManager:Landroid/content/pm/PackageManager;

    const-string v7, "android.software.picture_in_picture"

    invoke-virtual {v0, v7}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_36

    .line 1991
    const-string v0, "StartMediaResourceMonitor"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1992
    iget-object v0, v6, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    const-class v7, Lcom/android/server/media/MediaResourceMonitorService;

    invoke-virtual {v0, v7}, Lcom/android/server/SystemServiceManager;->startService(Ljava/lang/Class;)Lcom/android/server/SystemService;

    .line 1993
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 1996
    :cond_36
    iget-object v0, v6, Lcom/android/server/SystemServer;->mPackageManager:Landroid/content/pm/PackageManager;

    const-string v7, "android.software.leanback"

    invoke-virtual {v0, v7}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_37

    .line 1997
    const-string v0, "StartTvRemoteService"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1998
    iget-object v0, v6, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    const-class v7, Lcom/android/server/tv/TvRemoteService;

    invoke-virtual {v0, v7}, Lcom/android/server/SystemServiceManager;->startService(Ljava/lang/Class;)Lcom/android/server/SystemService;

    .line 1999
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 2002
    :cond_37
    const-string v0, "StartMediaRouterService"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 2004
    :try_start_45
    new-instance v0, Lcom/android/server/media/MediaRouterService;

    invoke-direct {v0, v3}, Lcom/android/server/media/MediaRouterService;-><init>(Landroid/content/Context;)V
    :try_end_45
    .catchall {:try_start_45 .. :try_end_45} :catchall_38

    move-object v7, v0

    .line 2005
    .end local v20    # "mediaRouter":Lcom/android/server/media/MediaRouterService;
    .local v7, "mediaRouter":Lcom/android/server/media/MediaRouterService;
    :try_start_46
    const-string/jumbo v0, "media_router"

    invoke-static {v0, v7}, Landroid/os/ServiceManager;->addService(Ljava/lang/String;Landroid/os/IBinder;)V
    :try_end_46
    .catchall {:try_start_46 .. :try_end_46} :catchall_37

    .line 2008
    move-object/from16 v20, v7

    goto :goto_44

    .line 2006
    :catchall_37
    move-exception v0

    move-object/from16 v20, v7

    goto :goto_43

    .end local v7    # "mediaRouter":Lcom/android/server/media/MediaRouterService;
    .restart local v20    # "mediaRouter":Lcom/android/server/media/MediaRouterService;
    :catchall_38
    move-exception v0

    .line 2007
    .restart local v0    # "e":Ljava/lang/Throwable;
    :goto_43
    const-string/jumbo v7, "starting MediaRouterService"

    invoke-direct {v6, v7, v0}, Lcom/android/server/SystemServer;->reportWtf(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 2009
    .end local v0    # "e":Ljava/lang/Throwable;
    :goto_44
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 2011
    iget-object v0, v6, Lcom/android/server/SystemServer;->mPackageManager:Landroid/content/pm/PackageManager;

    .line 2012
    const-string v7, "android.hardware.biometrics.face"

    invoke-virtual {v0, v7}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v7

    .line 2013
    .local v7, "hasFeatureFace":Z
    iget-object v0, v6, Lcom/android/server/SystemServer;->mPackageManager:Landroid/content/pm/PackageManager;

    .line 2014
    const-string v8, "android.hardware.biometrics.iris"

    invoke-virtual {v0, v8}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v8

    .line 2015
    .local v8, "hasFeatureIris":Z
    iget-object v0, v6, Lcom/android/server/SystemServer;->mPackageManager:Landroid/content/pm/PackageManager;

    .line 2016
    move/from16 v43, v5

    .end local v5    # "startRulesManagerService":Z
    .local v43, "startRulesManagerService":Z
    const-string v5, "android.hardware.fingerprint"

    invoke-virtual {v0, v5}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v5

    .line 2018
    .local v5, "hasFeatureFingerprint":Z
    if-eqz v7, :cond_38

    .line 2019
    const-string v0, "StartFaceSensor"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 2020
    iget-object v0, v6, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    move/from16 v48, v7

    .end local v7    # "hasFeatureFace":Z
    .local v48, "hasFeatureFace":Z
    const-class v7, Lcom/android/server/biometrics/face/FaceService;

    invoke-virtual {v0, v7}, Lcom/android/server/SystemServiceManager;->startService(Ljava/lang/Class;)Lcom/android/server/SystemService;

    .line 2021
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    goto :goto_45

    .line 2018
    .end local v48    # "hasFeatureFace":Z
    .restart local v7    # "hasFeatureFace":Z
    :cond_38
    move/from16 v48, v7

    .line 2024
    .end local v7    # "hasFeatureFace":Z
    .restart local v48    # "hasFeatureFace":Z
    :goto_45
    if-eqz v8, :cond_39

    .line 2025
    const-string v0, "StartIrisSensor"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 2026
    iget-object v0, v6, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    const-class v7, Lcom/android/server/biometrics/iris/IrisService;

    invoke-virtual {v0, v7}, Lcom/android/server/SystemServiceManager;->startService(Ljava/lang/Class;)Lcom/android/server/SystemService;

    .line 2027
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 2030
    :cond_39
    if-eqz v5, :cond_3a

    .line 2031
    const-string v0, "StartFingerprintSensor"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 2032
    iget-object v0, v6, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    const-class v7, Lcom/android/server/biometrics/fingerprint/FingerprintService;

    invoke-virtual {v0, v7}, Lcom/android/server/SystemServiceManager;->startService(Ljava/lang/Class;)Lcom/android/server/SystemService;

    .line 2033
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 2037
    :cond_3a
    const-string v0, "StartBiometricService"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 2038
    iget-object v0, v6, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    const-class v7, Lcom/android/server/biometrics/BiometricService;

    invoke-virtual {v0, v7}, Lcom/android/server/SystemServiceManager;->startService(Ljava/lang/Class;)Lcom/android/server/SystemService;

    .line 2039
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 2041
    const-string v0, "StartAuthService"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 2042
    iget-object v0, v6, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    const-class v7, Lcom/android/server/biometrics/AuthService;

    invoke-virtual {v0, v7}, Lcom/android/server/SystemServiceManager;->startService(Ljava/lang/Class;)Lcom/android/server/SystemService;

    .line 2043
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 2046
    const-string v0, "StartBackgroundDexOptService"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 2048
    :try_start_47
    invoke-static {v3}, Lcom/android/server/pm/BackgroundDexOptService;->schedule(Landroid/content/Context;)V
    :try_end_47
    .catchall {:try_start_47 .. :try_end_47} :catchall_39

    .line 2051
    goto :goto_46

    .line 2049
    :catchall_39
    move-exception v0

    move-object v7, v0

    move-object v0, v7

    .line 2050
    .restart local v0    # "e":Ljava/lang/Throwable;
    const-string/jumbo v7, "starting StartBackgroundDexOptService"

    invoke-direct {v6, v7, v0}, Lcom/android/server/SystemServer;->reportWtf(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 2052
    .end local v0    # "e":Ljava/lang/Throwable;
    :goto_46
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 2054
    if-nez v33, :cond_3b

    .line 2057
    const-string v0, "StartDynamicCodeLoggingService"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 2059
    :try_start_48
    invoke-static {v3}, Lcom/android/server/pm/DynamicCodeLoggingService;->schedule(Landroid/content/Context;)V
    :try_end_48
    .catchall {:try_start_48 .. :try_end_48} :catchall_3a

    .line 2062
    goto :goto_47

    .line 2060
    :catchall_3a
    move-exception v0

    move-object v7, v0

    move-object v0, v7

    .line 2061
    .restart local v0    # "e":Ljava/lang/Throwable;
    const-string/jumbo v7, "starting DynamicCodeLoggingService"

    invoke-direct {v6, v7, v0}, Lcom/android/server/SystemServer;->reportWtf(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 2063
    .end local v0    # "e":Ljava/lang/Throwable;
    :goto_47
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 2066
    :cond_3b
    if-nez v33, :cond_3c

    .line 2067
    const-string v0, "StartPruneInstantAppsJobService"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 2069
    :try_start_49
    invoke-static {v3}, Lcom/android/server/PruneInstantAppsJobService;->schedule(Landroid/content/Context;)V
    :try_end_49
    .catchall {:try_start_49 .. :try_end_49} :catchall_3b

    .line 2072
    goto :goto_48

    .line 2070
    :catchall_3b
    move-exception v0

    move-object v7, v0

    move-object v0, v7

    .line 2071
    .restart local v0    # "e":Ljava/lang/Throwable;
    const-string v7, "StartPruneInstantAppsJobService"

    invoke-direct {v6, v7, v0}, Lcom/android/server/SystemServer;->reportWtf(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 2073
    .end local v0    # "e":Ljava/lang/Throwable;
    :goto_48
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 2077
    :cond_3c
    const-string v0, "StartShortcutServiceLifecycle"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 2078
    iget-object v0, v6, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    const-class v7, Lcom/android/server/pm/ShortcutService$Lifecycle;

    invoke-virtual {v0, v7}, Lcom/android/server/SystemServiceManager;->startService(Ljava/lang/Class;)Lcom/android/server/SystemService;

    .line 2079
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 2081
    const-string v0, "StartLauncherAppsService"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 2082
    iget-object v0, v6, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    const-class v7, Lcom/android/server/pm/LauncherAppsService;

    invoke-virtual {v0, v7}, Lcom/android/server/SystemServiceManager;->startService(Ljava/lang/Class;)Lcom/android/server/SystemService;

    .line 2083
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 2085
    const-string v0, "StartCrossProfileAppsService"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 2086
    iget-object v0, v6, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    const-class v7, Lcom/android/server/pm/CrossProfileAppsService;

    invoke-virtual {v0, v7}, Lcom/android/server/SystemServiceManager;->startService(Ljava/lang/Class;)Lcom/android/server/SystemService;

    .line 2087
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 2089
    const-string v0, "StartPeopleService"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 2090
    iget-object v0, v6, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    const-class v7, Lcom/android/server/people/PeopleService;

    invoke-virtual {v0, v7}, Lcom/android/server/SystemServiceManager;->startService(Ljava/lang/Class;)Lcom/android/server/SystemService;

    .line 2091
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    move-object/from16 v48, v9

    move-object/from16 v43, v11

    move-object/from16 v45, v13

    move-object/from16 v46, v14

    move-object/from16 v49, v15

    move-object/from16 v50, v17

    move-object/from16 v51, v19

    move-object/from16 v52, v20

    move-object/from16 v53, v21

    move-object/from16 v54, v22

    move-object/from16 v55, v24

    move-object/from16 v56, v25

    move-object/from16 v57, v26

    move-object/from16 v58, v27

    move-object/from16 v20, v16

    goto :goto_49

    .line 1388
    .end local v5    # "hasFeatureFingerprint":Z
    .end local v38    # "hasGsi":Z
    .end local v43    # "startRulesManagerService":Z
    .end local v45    # "value":Ljava/lang/String;
    .end local v46    # "hasPdb":Z
    .end local v47    # "notification":Landroid/app/INotificationManager;
    .end local v48    # "hasFeatureFace":Z
    .local v8, "notification":Landroid/app/INotificationManager;
    :cond_3d
    move-object/from16 v47, v8

    move-object/from16 v48, v9

    .end local v8    # "notification":Landroid/app/INotificationManager;
    .end local v9    # "countryDetector":Lcom/android/server/CountryDetectorService;
    .restart local v47    # "notification":Landroid/app/INotificationManager;
    .local v48, "countryDetector":Lcom/android/server/CountryDetectorService;
    move-object/from16 v43, v11

    move-object/from16 v45, v13

    move-object/from16 v46, v14

    move-object/from16 v49, v15

    move-object/from16 v50, v17

    move-object/from16 v51, v19

    move-object/from16 v52, v20

    move-object/from16 v53, v21

    move-object/from16 v54, v22

    move-object/from16 v55, v24

    move-object/from16 v56, v25

    move-object/from16 v57, v26

    move-object/from16 v58, v27

    move-object/from16 v20, v16

    .line 2094
    .end local v11    # "lockSettings":Lcom/android/internal/widget/ILockSettings;
    .end local v13    # "networkManagement":Lcom/android/server/NetworkManagementService;
    .end local v14    # "ipSecService":Lcom/android/server/IpSecService;
    .end local v15    # "networkStats":Lcom/android/server/net/NetworkStatsService;
    .end local v16    # "networkPolicy":Lcom/android/server/net/NetworkPolicyManagerService;
    .end local v17    # "connectivity":Lcom/android/server/ConnectivityService;
    .end local v19    # "serviceDiscovery":Lcom/android/server/NsdService;
    .end local v21    # "serial":Lcom/android/server/SerialService;
    .end local v22    # "networkTimeUpdater":Lcom/android/server/NetworkTimeUpdateService;
    .end local v24    # "hardwarePropertiesService":Lcom/android/server/HardwarePropertiesManagerService;
    .end local v25    # "mlocalconfigservice":Lcom/yfvet/localconfigjni/LocalConfigService;
    .end local v26    # "mTopAppChangedService":Landroid/view/TopAppChangedService;
    .end local v27    # "mWindowViewObserverService":Landroid/view/WindowViewObserverService;
    .local v20, "networkPolicy":Lcom/android/server/net/NetworkPolicyManagerService;
    .local v43, "lockSettings":Lcom/android/internal/widget/ILockSettings;
    .local v45, "networkManagement":Lcom/android/server/NetworkManagementService;
    .local v46, "ipSecService":Lcom/android/server/IpSecService;
    .local v49, "networkStats":Lcom/android/server/net/NetworkStatsService;
    .local v50, "connectivity":Lcom/android/server/ConnectivityService;
    .local v51, "serviceDiscovery":Lcom/android/server/NsdService;
    .local v52, "mediaRouter":Lcom/android/server/media/MediaRouterService;
    .local v53, "serial":Lcom/android/server/SerialService;
    .local v54, "networkTimeUpdater":Lcom/android/server/NetworkTimeUpdateService;
    .local v55, "hardwarePropertiesService":Lcom/android/server/HardwarePropertiesManagerService;
    .local v56, "mlocalconfigservice":Lcom/yfvet/localconfigjni/LocalConfigService;
    .local v57, "mTopAppChangedService":Landroid/view/TopAppChangedService;
    .local v58, "mWindowViewObserverService":Landroid/view/WindowViewObserverService;
    :goto_49
    if-nez v33, :cond_3e

    .line 2095
    const-string v0, "StartMediaProjectionManager"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 2096
    iget-object v0, v6, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    const-class v5, Lcom/android/server/media/projection/MediaProjectionManagerService;

    invoke-virtual {v0, v5}, Lcom/android/server/SystemServiceManager;->startService(Ljava/lang/Class;)Lcom/android/server/SystemService;

    .line 2097
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 2100
    :cond_3e
    if-eqz v33, :cond_40

    .line 2102
    const-string v0, "StartWearPowerService"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 2103
    iget-object v0, v6, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    const-string v5, "com.android.clockwork.power.WearPowerService"

    invoke-virtual {v0, v5}, Lcom/android/server/SystemServiceManager;->startService(Ljava/lang/String;)Lcom/android/server/SystemService;

    .line 2104
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 2106
    const-string v0, "StartWearConnectivityService"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 2107
    iget-object v0, v6, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    const-string v5, "com.android.clockwork.connectivity.WearConnectivityService"

    invoke-virtual {v0, v5}, Lcom/android/server/SystemServiceManager;->startService(Ljava/lang/String;)Lcom/android/server/SystemService;

    .line 2108
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 2110
    const-string v0, "StartWearDisplayService"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 2111
    iget-object v0, v6, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    const-string v5, "com.google.android.clockwork.display.WearDisplayService"

    invoke-virtual {v0, v5}, Lcom/android/server/SystemServiceManager;->startService(Ljava/lang/String;)Lcom/android/server/SystemService;

    .line 2112
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 2114
    const-string v0, "StartWearTimeService"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 2115
    iget-object v0, v6, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    const-string v5, "com.google.android.clockwork.time.WearTimeService"

    invoke-virtual {v0, v5}, Lcom/android/server/SystemServiceManager;->startService(Ljava/lang/String;)Lcom/android/server/SystemService;

    .line 2116
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 2118
    if-eqz v31, :cond_3f

    .line 2119
    const-string v0, "StartWearLeftyService"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 2120
    iget-object v0, v6, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    const-string v5, "com.google.android.clockwork.lefty.WearLeftyService"

    invoke-virtual {v0, v5}, Lcom/android/server/SystemServiceManager;->startService(Ljava/lang/String;)Lcom/android/server/SystemService;

    .line 2121
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 2124
    :cond_3f
    const-string v0, "StartWearGlobalActionsService"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 2125
    iget-object v0, v6, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    const-string v5, "com.android.clockwork.globalactions.GlobalActionsService"

    invoke-virtual {v0, v5}, Lcom/android/server/SystemServiceManager;->startService(Ljava/lang/String;)Lcom/android/server/SystemService;

    .line 2126
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 2129
    :cond_40
    iget-object v0, v6, Lcom/android/server/SystemServer;->mPackageManager:Landroid/content/pm/PackageManager;

    const-string v5, "android.software.slices_disabled"

    invoke-virtual {v0, v5}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_41

    .line 2130
    const-string v0, "StartSliceManagerService"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 2131
    iget-object v0, v6, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    const-string v5, "com.android.server.slice.SliceManagerService$Lifecycle"

    invoke-virtual {v0, v5}, Lcom/android/server/SystemServiceManager;->startService(Ljava/lang/String;)Lcom/android/server/SystemService;

    .line 2132
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 2135
    :cond_41
    if-nez v30, :cond_42

    .line 2136
    const-string v0, "StartCameraServiceProxy"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 2137
    iget-object v0, v6, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    const-class v5, Lcom/android/server/camera/CameraServiceProxy;

    invoke-virtual {v0, v5}, Lcom/android/server/SystemServiceManager;->startService(Ljava/lang/Class;)Lcom/android/server/SystemService;

    .line 2138
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 2141
    :cond_42
    invoke-virtual {v3}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const-string v5, "android.hardware.type.embedded"

    invoke-virtual {v0, v5}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_43

    .line 2142
    const-string v0, "StartIoTSystemService"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 2143
    iget-object v0, v6, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    const-string v5, "com.android.things.server.IoTSystemService"

    invoke-virtual {v0, v5}, Lcom/android/server/SystemServiceManager;->startService(Ljava/lang/String;)Lcom/android/server/SystemService;

    .line 2144
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 2148
    :cond_43
    const-string v0, "StartStatsCompanion"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 2149
    iget-object v0, v6, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    const-string v5, "com.android.server.stats.StatsCompanion$Lifecycle"

    const-string v7, "/apex/com.android.os.statsd/javalib/service-statsd.jar"

    invoke-virtual {v0, v5, v7}, Lcom/android/server/SystemServiceManager;->startServiceFromJar(Ljava/lang/String;Ljava/lang/String;)Lcom/android/server/SystemService;

    .line 2151
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 2154
    const-string v0, "StartStatsPullAtomService"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 2155
    iget-object v0, v6, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    const-string v5, "com.android.server.stats.pull.StatsPullAtomService"

    invoke-virtual {v0, v5}, Lcom/android/server/SystemServiceManager;->startService(Ljava/lang/String;)Lcom/android/server/SystemService;

    .line 2156
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 2159
    const-string v0, "StartIncidentCompanionService"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 2160
    iget-object v0, v6, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    const-class v5, Lcom/android/server/incident/IncidentCompanionService;

    invoke-virtual {v0, v5}, Lcom/android/server/SystemServiceManager;->startService(Ljava/lang/Class;)Lcom/android/server/SystemService;

    .line 2161
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 2163
    if-eqz v12, :cond_44

    .line 2164
    iget-object v0, v6, Lcom/android/server/SystemServer;->mActivityManagerService:Lcom/android/server/am/ActivityManagerService;

    invoke-virtual {v0}, Lcom/android/server/am/ActivityManagerService;->enterSafeMode()V

    .line 2168
    :cond_44
    const-string v0, "StartMmsService"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 2169
    iget-object v0, v6, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    const-class v5, Lcom/android/server/MmsServiceBroker;

    invoke-virtual {v0, v5}, Lcom/android/server/SystemServiceManager;->startService(Ljava/lang/Class;)Lcom/android/server/SystemService;

    move-result-object v0

    move-object/from16 v59, v0

    check-cast v59, Lcom/android/server/MmsServiceBroker;

    .line 2170
    .end local v23    # "mmsService":Lcom/android/server/MmsServiceBroker;
    .local v59, "mmsService":Lcom/android/server/MmsServiceBroker;
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 2172
    iget-object v0, v6, Lcom/android/server/SystemServer;->mPackageManager:Landroid/content/pm/PackageManager;

    const-string v5, "android.software.autofill"

    invoke-virtual {v0, v5}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_45

    .line 2173
    const-string v0, "StartAutoFillService"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 2174
    iget-object v0, v6, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    const-string v5, "com.android.server.autofill.AutofillManagerService"

    invoke-virtual {v0, v5}, Lcom/android/server/SystemServiceManager;->startService(Ljava/lang/String;)Lcom/android/server/SystemService;

    .line 2175
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 2179
    :cond_45
    const-string v0, "StartClipboardService"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 2180
    iget-object v0, v6, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    const-class v5, Lcom/android/server/clipboard/ClipboardService;

    invoke-virtual {v0, v5}, Lcom/android/server/SystemServiceManager;->startService(Ljava/lang/Class;)Lcom/android/server/SystemService;

    .line 2181
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 2183
    const-string v0, "AppServiceManager"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 2184
    iget-object v0, v6, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    const-class v5, Lcom/android/server/appbinding/AppBindingService$Lifecycle;

    invoke-virtual {v0, v5}, Lcom/android/server/SystemServiceManager;->startService(Ljava/lang/Class;)Lcom/android/server/SystemService;

    .line 2185
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 2189
    const-string v0, "MakeVibratorServiceReady"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 2191
    :try_start_4a
    invoke-virtual {v1}, Lcom/android/server/VibratorService;->systemReady()V
    :try_end_4a
    .catchall {:try_start_4a .. :try_end_4a} :catchall_3c

    .line 2194
    goto :goto_4a

    .line 2192
    :catchall_3c
    move-exception v0

    move-object v5, v0

    move-object v0, v5

    .line 2193
    .restart local v0    # "e":Ljava/lang/Throwable;
    const-string/jumbo v5, "making Vibrator Service ready"

    invoke-direct {v6, v5, v0}, Lcom/android/server/SystemServer;->reportWtf(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 2195
    .end local v0    # "e":Ljava/lang/Throwable;
    :goto_4a
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 2197
    const-string v0, "MakeLockSettingsServiceReady"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 2198
    if-eqz v43, :cond_46

    .line 2200
    :try_start_4b
    invoke-interface/range {v43 .. v43}, Lcom/android/internal/widget/ILockSettings;->systemReady()V
    :try_end_4b
    .catchall {:try_start_4b .. :try_end_4b} :catchall_3d

    .line 2203
    goto :goto_4b

    .line 2201
    :catchall_3d
    move-exception v0

    move-object v5, v0

    move-object v0, v5

    .line 2202
    .restart local v0    # "e":Ljava/lang/Throwable;
    const-string/jumbo v5, "making Lock Settings Service ready"

    invoke-direct {v6, v5, v0}, Lcom/android/server/SystemServer;->reportWtf(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 2205
    .end local v0    # "e":Ljava/lang/Throwable;
    :cond_46
    :goto_4b
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 2208
    const-string v0, "StartBootPhaseLockSettingsReady"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 2209
    iget-object v0, v6, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    const/16 v5, 0x1e0

    invoke-virtual {v0, v4, v5}, Lcom/android/server/SystemServiceManager;->startBootPhase(Lcom/android/server/utils/TimingsTraceAndSlog;I)V

    .line 2210
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 2212
    const-string v0, "StartBootPhaseSystemServicesReady"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 2213
    iget-object v0, v6, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    const/16 v5, 0x1f4

    invoke-virtual {v0, v4, v5}, Lcom/android/server/SystemServiceManager;->startBootPhase(Lcom/android/server/utils/TimingsTraceAndSlog;I)V

    .line 2214
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 2216
    const-string v0, "MakeWindowManagerServiceReady"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 2218
    :try_start_4c
    invoke-virtual {v10}, Lcom/android/server/wm/WindowManagerService;->systemReady()V
    :try_end_4c
    .catchall {:try_start_4c .. :try_end_4c} :catchall_3e

    .line 2221
    goto :goto_4c

    .line 2219
    :catchall_3e
    move-exception v0

    move-object v5, v0

    move-object v0, v5

    .line 2220
    .restart local v0    # "e":Ljava/lang/Throwable;
    const-string/jumbo v5, "making Window Manager Service ready"

    invoke-direct {v6, v5, v0}, Lcom/android/server/SystemServer;->reportWtf(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 2222
    .end local v0    # "e":Ljava/lang/Throwable;
    :goto_4c
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 2225
    const-class v5, Lcom/android/server/SystemService;

    monitor-enter v5

    .line 2226
    :try_start_4d
    sget-object v0, Lcom/android/server/SystemServer;->sPendingWtfs:Ljava/util/LinkedList;
    :try_end_4d
    .catchall {:try_start_4d .. :try_end_4d} :catchall_43

    if-eqz v0, :cond_47

    .line 2227
    :try_start_4e
    iget-object v0, v6, Lcom/android/server/SystemServer;->mActivityManagerService:Lcom/android/server/am/ActivityManagerService;

    sget-object v7, Lcom/android/server/SystemServer;->sPendingWtfs:Ljava/util/LinkedList;

    invoke-virtual {v0, v7}, Lcom/android/server/am/ActivityManagerService;->schedulePendingSystemServerWtfs(Ljava/util/LinkedList;)V

    .line 2228
    sput-object v42, Lcom/android/server/SystemServer;->sPendingWtfs:Ljava/util/LinkedList;
    :try_end_4e
    .catchall {:try_start_4e .. :try_end_4e} :catchall_3f

    goto :goto_4d

    .line 2230
    :catchall_3f
    move-exception v0

    move-object/from16 v60, v1

    move-object/from16 v61, v2

    move-object/from16 v62, v3

    move-object v3, v4

    move-object/from16 v42, v10

    move/from16 v36, v12

    goto/16 :goto_52

    :cond_47
    :goto_4d
    :try_start_4f
    monitor-exit v5
    :try_end_4f
    .catchall {:try_start_4f .. :try_end_4f} :catchall_43

    .line 2232
    if-eqz v12, :cond_48

    .line 2233
    iget-object v0, v6, Lcom/android/server/SystemServer;->mActivityManagerService:Lcom/android/server/am/ActivityManagerService;

    invoke-virtual {v0}, Lcom/android/server/am/ActivityManagerService;->showSafeModeOverlay()V

    .line 2239
    :cond_48
    const/4 v5, 0x0

    invoke-virtual {v10, v5}, Lcom/android/server/wm/WindowManagerService;->computeNewConfiguration(I)Landroid/content/res/Configuration;

    move-result-object v15

    .line 2240
    .local v15, "config":Landroid/content/res/Configuration;
    new-instance v0, Landroid/util/DisplayMetrics;

    invoke-direct {v0}, Landroid/util/DisplayMetrics;-><init>()V

    move-object v14, v0

    .line 2241
    .local v14, "metrics":Landroid/util/DisplayMetrics;
    invoke-virtual {v3}, Landroid/content/Context;->getDisplay()Landroid/view/Display;

    move-result-object v0

    invoke-virtual {v0, v14}, Landroid/view/Display;->getMetrics(Landroid/util/DisplayMetrics;)V

    .line 2242
    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, v15, v14}, Landroid/content/res/Resources;->updateConfiguration(Landroid/content/res/Configuration;Landroid/util/DisplayMetrics;)V

    .line 2245
    invoke-virtual {v3}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v19

    .line 2246
    .local v19, "systemTheme":Landroid/content/res/Resources$Theme;
    invoke-virtual/range {v19 .. v19}, Landroid/content/res/Resources$Theme;->getChangingConfigurations()I

    move-result v0

    if-eqz v0, :cond_49

    .line 2247
    invoke-virtual/range {v19 .. v19}, Landroid/content/res/Resources$Theme;->rebase()V

    .line 2250
    :cond_49
    const-string v0, "MakePowerManagerServiceReady"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 2253
    :try_start_50
    iget-object v0, v6, Lcom/android/server/SystemServer;->mPowerManagerService:Lcom/android/server/power/PowerManagerService;

    iget-object v7, v6, Lcom/android/server/SystemServer;->mActivityManagerService:Lcom/android/server/am/ActivityManagerService;

    invoke-virtual {v7}, Lcom/android/server/am/ActivityManagerService;->getAppOpsService()Lcom/android/internal/app/IAppOpsService;

    move-result-object v7

    invoke-virtual {v0, v7}, Lcom/android/server/power/PowerManagerService;->systemReady(Lcom/android/internal/app/IAppOpsService;)V
    :try_end_50
    .catchall {:try_start_50 .. :try_end_50} :catchall_40

    .line 2256
    goto :goto_4e

    .line 2254
    :catchall_40
    move-exception v0

    .line 2255
    .restart local v0    # "e":Ljava/lang/Throwable;
    const-string/jumbo v7, "making Power Manager Service ready"

    invoke-direct {v6, v7, v0}, Lcom/android/server/SystemServer;->reportWtf(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 2257
    .end local v0    # "e":Ljava/lang/Throwable;
    :goto_4e
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 2260
    const-string v0, "StartPermissionPolicyService"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 2261
    iget-object v0, v6, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    const-class v7, Lcom/android/server/policy/PermissionPolicyService;

    invoke-virtual {v0, v7}, Lcom/android/server/SystemServiceManager;->startService(Ljava/lang/Class;)Lcom/android/server/SystemService;

    .line 2262
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 2264
    const-string v0, "MakePackageManagerServiceReady"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 2265
    iget-object v0, v6, Lcom/android/server/SystemServer;->mPackageManagerService:Lcom/android/server/pm/PackageManagerService;

    invoke-virtual {v0}, Lcom/android/server/pm/PackageManagerService;->systemReady()V

    .line 2266
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 2268
    const-string v0, "MakeDisplayManagerServiceReady"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 2271
    :try_start_51
    iget-object v0, v6, Lcom/android/server/SystemServer;->mDisplayManagerService:Lcom/android/server/display/DisplayManagerService;

    iget-boolean v7, v6, Lcom/android/server/SystemServer;->mOnlyCore:Z

    invoke-virtual {v0, v12, v7}, Lcom/android/server/display/DisplayManagerService;->systemReady(ZZ)V
    :try_end_51
    .catchall {:try_start_51 .. :try_end_51} :catchall_41

    .line 2274
    goto :goto_4f

    .line 2272
    :catchall_41
    move-exception v0

    .line 2273
    .restart local v0    # "e":Ljava/lang/Throwable;
    const-string/jumbo v7, "making Display Manager Service ready"

    invoke-direct {v6, v7, v0}, Lcom/android/server/SystemServer;->reportWtf(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 2275
    .end local v0    # "e":Ljava/lang/Throwable;
    :goto_4f
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 2277
    iget-object v0, v6, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    invoke-virtual {v0, v12}, Lcom/android/server/SystemServiceManager;->setSafeMode(Z)V

    .line 2280
    const-string v0, "StartDeviceSpecificServices"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 2281
    iget-object v0, v6, Lcom/android/server/SystemServer;->mSystemContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v7, 0x107002c

    invoke-virtual {v0, v7}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v13

    .line 2283
    .local v13, "classes":[Ljava/lang/String;
    array-length v7, v13

    :goto_50
    if-ge v5, v7, :cond_4a

    aget-object v8, v13, v5

    .line 2284
    .local v8, "className":Ljava/lang/String;
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "StartDeviceSpecificServices "

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 2286
    :try_start_52
    iget-object v0, v6, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    invoke-virtual {v0, v8}, Lcom/android/server/SystemServiceManager;->startService(Ljava/lang/String;)Lcom/android/server/SystemService;
    :try_end_52
    .catchall {:try_start_52 .. :try_end_52} :catchall_42

    .line 2289
    goto :goto_51

    .line 2287
    :catchall_42
    move-exception v0

    .line 2288
    .restart local v0    # "e":Ljava/lang/Throwable;
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v11, "starting "

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-direct {v6, v9, v0}, Lcom/android/server/SystemServer;->reportWtf(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 2290
    .end local v0    # "e":Ljava/lang/Throwable;
    :goto_51
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 2283
    .end local v8    # "className":Ljava/lang/String;
    add-int/lit8 v5, v5, 0x1

    goto :goto_50

    .line 2292
    :cond_4a
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 2294
    const-string v0, "StartBootPhaseDeviceSpecificServicesReady"

    invoke-virtual {v4, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 2295
    iget-object v0, v6, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    const/16 v5, 0x208

    invoke-virtual {v0, v4, v5}, Lcom/android/server/SystemServiceManager;->startBootPhase(Lcom/android/server/utils/TimingsTraceAndSlog;I)V

    .line 2296
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 2298
    iget-object v0, v6, Lcom/android/server/SystemServer;->mBlobStoreServiceStart:Ljava/util/concurrent/Future;

    const-string/jumbo v5, "startBlobStoreManagerService"

    invoke-static {v0, v5}, Lcom/android/internal/util/ConcurrentUtils;->waitForFutureNoInterrupt(Ljava/util/concurrent/Future;Ljava/lang/String;)Ljava/lang/Object;

    .line 2302
    move-object/from16 v8, v45

    .line 2303
    .local v8, "networkManagementF":Lcom/android/server/NetworkManagementService;
    move-object/from16 v11, v49

    .line 2304
    .local v11, "networkStatsF":Lcom/android/server/net/NetworkStatsService;
    move-object/from16 v9, v20

    .line 2305
    .local v9, "networkPolicyF":Lcom/android/server/net/NetworkPolicyManagerService;
    move-object/from16 v7, v50

    .line 2306
    .local v7, "connectivityF":Lcom/android/server/ConnectivityService;
    move/from16 v36, v12

    .end local v12    # "safeMode":Z
    .local v36, "safeMode":Z
    move-object/from16 v12, v48

    .line 2307
    .local v12, "countryDetectorF":Lcom/android/server/CountryDetectorService;
    move-object/from16 v21, v13

    .end local v13    # "classes":[Ljava/lang/String;
    .local v21, "classes":[Ljava/lang/String;
    move-object/from16 v13, v54

    .line 2308
    .local v13, "networkTimeUpdaterF":Lcom/android/server/NetworkTimeUpdateService;
    move-object/from16 v22, v14

    .end local v14    # "metrics":Landroid/util/DisplayMetrics;
    .local v22, "metrics":Landroid/util/DisplayMetrics;
    move-object v14, v2

    .line 2309
    .local v14, "inputManagerF":Lcom/android/server/input/InputManagerService;
    move-object/from16 v23, v15

    .end local v15    # "config":Landroid/content/res/Configuration;
    .local v23, "config":Landroid/content/res/Configuration;
    move-object/from16 v15, v40

    .line 2310
    .local v15, "telephonyRegistryF":Lcom/android/server/TelephonyRegistry;
    move-object/from16 v16, v52

    .line 2311
    .local v16, "mediaRouterF":Lcom/android/server/media/MediaRouterService;
    move-object/from16 v17, v59

    .line 2312
    .local v17, "mmsServiceF":Lcom/android/server/MmsServiceBroker;
    move-object/from16 v42, v10

    .end local v10    # "wm":Lcom/android/server/wm/WindowManagerService;
    .local v42, "wm":Lcom/android/server/wm/WindowManagerService;
    move-object/from16 v10, v46

    .line 2313
    .local v10, "ipSecServiceF":Lcom/android/server/IpSecService;
    move-object/from16 v5, v42

    .line 2320
    .local v5, "windowManagerF":Lcom/android/server/wm/WindowManagerService;
    iget-object v0, v6, Lcom/android/server/SystemServer;->mActivityManagerService:Lcom/android/server/am/ActivityManagerService;

    move-object/from16 v24, v0

    new-instance v0, Lcom/android/server/-$$Lambda$SystemServer$c50amMOcae1K0NdkHHoWNGvSMJQ;

    move-object/from16 v60, v1

    .end local v1    # "vibrator":Lcom/android/server/VibratorService;
    .local v60, "vibrator":Lcom/android/server/VibratorService;
    move-object v1, v0

    move-object/from16 v61, v2

    .end local v2    # "inputManager":Lcom/android/server/input/InputManagerService;
    .local v61, "inputManager":Lcom/android/server/input/InputManagerService;
    move-object/from16 v2, p0

    move-object/from16 v62, v3

    .end local v3    # "context":Landroid/content/Context;
    .local v62, "context":Landroid/content/Context;
    move-object/from16 v3, p1

    move-object/from16 v4, v62

    move/from16 v6, v36

    invoke-direct/range {v1 .. v17}, Lcom/android/server/-$$Lambda$SystemServer$c50amMOcae1K0NdkHHoWNGvSMJQ;-><init>(Lcom/android/server/SystemServer;Lcom/android/server/utils/TimingsTraceAndSlog;Landroid/content/Context;Lcom/android/server/wm/WindowManagerService;ZLcom/android/server/ConnectivityService;Lcom/android/server/NetworkManagementService;Lcom/android/server/net/NetworkPolicyManagerService;Lcom/android/server/IpSecService;Lcom/android/server/net/NetworkStatsService;Lcom/android/server/CountryDetectorService;Lcom/android/server/NetworkTimeUpdateService;Lcom/android/server/input/InputManagerService;Lcom/android/server/TelephonyRegistry;Lcom/android/server/media/MediaRouterService;Lcom/android/server/MmsServiceBroker;)V

    move-object/from16 v1, v24

    invoke-virtual {v1, v0, v3}, Lcom/android/server/am/ActivityManagerService;->systemReady(Ljava/lang/Runnable;Lcom/android/server/utils/TimingsTraceAndSlog;)V

    .line 2557
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 2558
    return-void

    .line 2230
    .end local v5    # "windowManagerF":Lcom/android/server/wm/WindowManagerService;
    .end local v7    # "connectivityF":Lcom/android/server/ConnectivityService;
    .end local v8    # "networkManagementF":Lcom/android/server/NetworkManagementService;
    .end local v9    # "networkPolicyF":Lcom/android/server/net/NetworkPolicyManagerService;
    .end local v11    # "networkStatsF":Lcom/android/server/net/NetworkStatsService;
    .end local v13    # "networkTimeUpdaterF":Lcom/android/server/NetworkTimeUpdateService;
    .end local v14    # "inputManagerF":Lcom/android/server/input/InputManagerService;
    .end local v15    # "telephonyRegistryF":Lcom/android/server/TelephonyRegistry;
    .end local v16    # "mediaRouterF":Lcom/android/server/media/MediaRouterService;
    .end local v17    # "mmsServiceF":Lcom/android/server/MmsServiceBroker;
    .end local v19    # "systemTheme":Landroid/content/res/Resources$Theme;
    .end local v21    # "classes":[Ljava/lang/String;
    .end local v22    # "metrics":Landroid/util/DisplayMetrics;
    .end local v23    # "config":Landroid/content/res/Configuration;
    .end local v36    # "safeMode":Z
    .end local v42    # "wm":Lcom/android/server/wm/WindowManagerService;
    .end local v60    # "vibrator":Lcom/android/server/VibratorService;
    .end local v61    # "inputManager":Lcom/android/server/input/InputManagerService;
    .end local v62    # "context":Landroid/content/Context;
    .restart local v1    # "vibrator":Lcom/android/server/VibratorService;
    .restart local v2    # "inputManager":Lcom/android/server/input/InputManagerService;
    .restart local v3    # "context":Landroid/content/Context;
    .local v10, "wm":Lcom/android/server/wm/WindowManagerService;
    .local v12, "safeMode":Z
    :catchall_43
    move-exception v0

    move-object/from16 v60, v1

    move-object/from16 v61, v2

    move-object/from16 v62, v3

    move-object v3, v4

    move-object/from16 v42, v10

    move/from16 v36, v12

    .end local v1    # "vibrator":Lcom/android/server/VibratorService;
    .end local v2    # "inputManager":Lcom/android/server/input/InputManagerService;
    .end local v3    # "context":Landroid/content/Context;
    .end local v10    # "wm":Lcom/android/server/wm/WindowManagerService;
    .end local v12    # "safeMode":Z
    .restart local v36    # "safeMode":Z
    .restart local v42    # "wm":Lcom/android/server/wm/WindowManagerService;
    .restart local v60    # "vibrator":Lcom/android/server/VibratorService;
    .restart local v61    # "inputManager":Lcom/android/server/input/InputManagerService;
    .restart local v62    # "context":Landroid/content/Context;
    :goto_52
    :try_start_53
    monitor-exit v5
    :try_end_53
    .catchall {:try_start_53 .. :try_end_53} :catchall_44

    throw v0

    :catchall_44
    move-exception v0

    goto :goto_52

    .line 1283
    .end local v20    # "networkPolicy":Lcom/android/server/net/NetworkPolicyManagerService;
    .end local v36    # "safeMode":Z
    .end local v39    # "storageManager":Landroid/os/storage/IStorageManager;
    .end local v42    # "wm":Lcom/android/server/wm/WindowManagerService;
    .end local v43    # "lockSettings":Lcom/android/internal/widget/ILockSettings;
    .end local v44    # "statusBar":Lcom/android/server/statusbar/StatusBarManagerService;
    .end local v45    # "networkManagement":Lcom/android/server/NetworkManagementService;
    .end local v46    # "ipSecService":Lcom/android/server/IpSecService;
    .end local v47    # "notification":Landroid/app/INotificationManager;
    .end local v48    # "countryDetector":Lcom/android/server/CountryDetectorService;
    .end local v49    # "networkStats":Lcom/android/server/net/NetworkStatsService;
    .end local v50    # "connectivity":Lcom/android/server/ConnectivityService;
    .end local v51    # "serviceDiscovery":Lcom/android/server/NsdService;
    .end local v52    # "mediaRouter":Lcom/android/server/media/MediaRouterService;
    .end local v53    # "serial":Lcom/android/server/SerialService;
    .end local v54    # "networkTimeUpdater":Lcom/android/server/NetworkTimeUpdateService;
    .end local v55    # "hardwarePropertiesService":Lcom/android/server/HardwarePropertiesManagerService;
    .end local v56    # "mlocalconfigservice":Lcom/yfvet/localconfigjni/LocalConfigService;
    .end local v57    # "mTopAppChangedService":Landroid/view/TopAppChangedService;
    .end local v58    # "mWindowViewObserverService":Landroid/view/WindowViewObserverService;
    .end local v59    # "mmsService":Lcom/android/server/MmsServiceBroker;
    .end local v60    # "vibrator":Lcom/android/server/VibratorService;
    .end local v61    # "inputManager":Lcom/android/server/input/InputManagerService;
    .end local v62    # "context":Landroid/content/Context;
    .restart local v1    # "vibrator":Lcom/android/server/VibratorService;
    .restart local v2    # "inputManager":Lcom/android/server/input/InputManagerService;
    .restart local v3    # "context":Landroid/content/Context;
    .restart local v10    # "wm":Lcom/android/server/wm/WindowManagerService;
    .local v13, "networkManagement":Lcom/android/server/NetworkManagementService;
    .local v14, "ipSecService":Lcom/android/server/IpSecService;
    .local v15, "networkStats":Lcom/android/server/net/NetworkStatsService;
    .local v16, "networkPolicy":Lcom/android/server/net/NetworkPolicyManagerService;
    .local v17, "connectivity":Lcom/android/server/ConnectivityService;
    .local v19, "serviceDiscovery":Lcom/android/server/NsdService;
    .local v21, "serial":Lcom/android/server/SerialService;
    .local v22, "networkTimeUpdater":Lcom/android/server/NetworkTimeUpdateService;
    .local v23, "mmsService":Lcom/android/server/MmsServiceBroker;
    .restart local v24    # "hardwarePropertiesService":Lcom/android/server/HardwarePropertiesManagerService;
    .restart local v25    # "mlocalconfigservice":Lcom/yfvet/localconfigjni/LocalConfigService;
    .restart local v26    # "mTopAppChangedService":Landroid/view/TopAppChangedService;
    .restart local v27    # "mWindowViewObserverService":Landroid/view/WindowViewObserverService;
    .local v38, "storageManager":Landroid/os/storage/IStorageManager;
    :catchall_45
    move-exception v0

    move-object/from16 v60, v1

    move-object/from16 v61, v2

    move-object/from16 v62, v3

    move-object v3, v4

    move-object/from16 v42, v10

    move-object/from16 v9, v37

    move-object/from16 v8, v40

    move-object/from16 v2, v41

    move-object/from16 v20, v42

    move-object/from16 v7, v61

    .end local v1    # "vibrator":Lcom/android/server/VibratorService;
    .end local v2    # "inputManager":Lcom/android/server/input/InputManagerService;
    .end local v3    # "context":Landroid/content/Context;
    .end local v10    # "wm":Lcom/android/server/wm/WindowManagerService;
    .restart local v42    # "wm":Lcom/android/server/wm/WindowManagerService;
    .restart local v60    # "vibrator":Lcom/android/server/VibratorService;
    .restart local v61    # "inputManager":Lcom/android/server/input/InputManagerService;
    .restart local v62    # "context":Landroid/content/Context;
    goto/16 :goto_53

    .end local v42    # "wm":Lcom/android/server/wm/WindowManagerService;
    .end local v60    # "vibrator":Lcom/android/server/VibratorService;
    .end local v61    # "inputManager":Lcom/android/server/input/InputManagerService;
    .end local v62    # "context":Landroid/content/Context;
    .restart local v1    # "vibrator":Lcom/android/server/VibratorService;
    .restart local v2    # "inputManager":Lcom/android/server/input/InputManagerService;
    .restart local v3    # "context":Landroid/content/Context;
    .local v20, "wm":Lcom/android/server/wm/WindowManagerService;
    :catchall_46
    move-exception v0

    move-object/from16 v60, v1

    move-object/from16 v61, v2

    move-object/from16 v62, v3

    move-object v3, v4

    move-object/from16 v9, v37

    move-object/from16 v8, v40

    move-object/from16 v2, v41

    move-object/from16 v7, v61

    .end local v1    # "vibrator":Lcom/android/server/VibratorService;
    .end local v2    # "inputManager":Lcom/android/server/input/InputManagerService;
    .end local v3    # "context":Landroid/content/Context;
    .restart local v60    # "vibrator":Lcom/android/server/VibratorService;
    .restart local v61    # "inputManager":Lcom/android/server/input/InputManagerService;
    .restart local v62    # "context":Landroid/content/Context;
    goto/16 :goto_53

    .end local v38    # "storageManager":Landroid/os/storage/IStorageManager;
    .end local v40    # "telephonyRegistry":Lcom/android/server/TelephonyRegistry;
    .end local v41    # "dynamicSystem":Lcom/android/server/DynamicSystemService;
    .end local v60    # "vibrator":Lcom/android/server/VibratorService;
    .end local v61    # "inputManager":Lcom/android/server/input/InputManagerService;
    .end local v62    # "context":Landroid/content/Context;
    .restart local v1    # "vibrator":Lcom/android/server/VibratorService;
    .local v2, "dynamicSystem":Lcom/android/server/DynamicSystemService;
    .restart local v3    # "context":Landroid/content/Context;
    .local v5, "storageManager":Landroid/os/storage/IStorageManager;
    .local v10, "inputManager":Lcom/android/server/input/InputManagerService;
    .local v11, "telephonyRegistry":Lcom/android/server/TelephonyRegistry;
    :catchall_47
    move-exception v0

    move-object/from16 v60, v1

    move-object/from16 v41, v2

    move-object/from16 v62, v3

    move-object v3, v4

    move-object/from16 v38, v5

    move-object/from16 v61, v10

    move-object/from16 v40, v11

    move-object/from16 v9, v37

    move-object/from16 v8, v40

    move-object/from16 v7, v61

    .end local v1    # "vibrator":Lcom/android/server/VibratorService;
    .end local v2    # "dynamicSystem":Lcom/android/server/DynamicSystemService;
    .end local v3    # "context":Landroid/content/Context;
    .end local v5    # "storageManager":Landroid/os/storage/IStorageManager;
    .end local v10    # "inputManager":Lcom/android/server/input/InputManagerService;
    .end local v11    # "telephonyRegistry":Lcom/android/server/TelephonyRegistry;
    .restart local v38    # "storageManager":Landroid/os/storage/IStorageManager;
    .restart local v40    # "telephonyRegistry":Lcom/android/server/TelephonyRegistry;
    .restart local v41    # "dynamicSystem":Lcom/android/server/DynamicSystemService;
    .restart local v60    # "vibrator":Lcom/android/server/VibratorService;
    .restart local v61    # "inputManager":Lcom/android/server/input/InputManagerService;
    .restart local v62    # "context":Landroid/content/Context;
    goto :goto_53

    .end local v38    # "storageManager":Landroid/os/storage/IStorageManager;
    .end local v40    # "telephonyRegistry":Lcom/android/server/TelephonyRegistry;
    .end local v41    # "dynamicSystem":Lcom/android/server/DynamicSystemService;
    .end local v60    # "vibrator":Lcom/android/server/VibratorService;
    .end local v61    # "inputManager":Lcom/android/server/input/InputManagerService;
    .end local v62    # "context":Landroid/content/Context;
    .restart local v1    # "vibrator":Lcom/android/server/VibratorService;
    .restart local v2    # "dynamicSystem":Lcom/android/server/DynamicSystemService;
    .restart local v3    # "context":Landroid/content/Context;
    .restart local v5    # "storageManager":Landroid/os/storage/IStorageManager;
    .local v7, "inputManager":Lcom/android/server/input/InputManagerService;
    .restart local v11    # "telephonyRegistry":Lcom/android/server/TelephonyRegistry;
    :catchall_48
    move-exception v0

    move-object/from16 v60, v1

    move-object/from16 v41, v2

    move-object/from16 v62, v3

    move-object v3, v4

    move-object/from16 v38, v5

    move-object/from16 v40, v11

    move-object/from16 v9, v37

    move-object/from16 v8, v40

    .end local v1    # "vibrator":Lcom/android/server/VibratorService;
    .end local v2    # "dynamicSystem":Lcom/android/server/DynamicSystemService;
    .end local v3    # "context":Landroid/content/Context;
    .end local v5    # "storageManager":Landroid/os/storage/IStorageManager;
    .end local v11    # "telephonyRegistry":Lcom/android/server/TelephonyRegistry;
    .restart local v38    # "storageManager":Landroid/os/storage/IStorageManager;
    .restart local v40    # "telephonyRegistry":Lcom/android/server/TelephonyRegistry;
    .restart local v41    # "dynamicSystem":Lcom/android/server/DynamicSystemService;
    .restart local v60    # "vibrator":Lcom/android/server/VibratorService;
    .restart local v62    # "context":Landroid/content/Context;
    goto :goto_53

    .end local v37    # "consumerIr":Lcom/android/server/ConsumerIrService;
    .end local v38    # "storageManager":Landroid/os/storage/IStorageManager;
    .end local v40    # "telephonyRegistry":Lcom/android/server/TelephonyRegistry;
    .end local v41    # "dynamicSystem":Lcom/android/server/DynamicSystemService;
    .end local v60    # "vibrator":Lcom/android/server/VibratorService;
    .end local v62    # "context":Landroid/content/Context;
    .restart local v1    # "vibrator":Lcom/android/server/VibratorService;
    .restart local v2    # "dynamicSystem":Lcom/android/server/DynamicSystemService;
    .restart local v3    # "context":Landroid/content/Context;
    .restart local v5    # "storageManager":Landroid/os/storage/IStorageManager;
    .local v9, "consumerIr":Lcom/android/server/ConsumerIrService;
    .restart local v11    # "telephonyRegistry":Lcom/android/server/TelephonyRegistry;
    :catchall_49
    move-exception v0

    move-object/from16 v60, v1

    move-object/from16 v41, v2

    move-object/from16 v62, v3

    move-object v3, v4

    move-object/from16 v38, v5

    move-object/from16 v40, v11

    move-object/from16 v8, v40

    .end local v1    # "vibrator":Lcom/android/server/VibratorService;
    .end local v2    # "dynamicSystem":Lcom/android/server/DynamicSystemService;
    .end local v3    # "context":Landroid/content/Context;
    .end local v5    # "storageManager":Landroid/os/storage/IStorageManager;
    .end local v11    # "telephonyRegistry":Lcom/android/server/TelephonyRegistry;
    .restart local v38    # "storageManager":Landroid/os/storage/IStorageManager;
    .restart local v40    # "telephonyRegistry":Lcom/android/server/TelephonyRegistry;
    .restart local v41    # "dynamicSystem":Lcom/android/server/DynamicSystemService;
    .restart local v60    # "vibrator":Lcom/android/server/VibratorService;
    .restart local v62    # "context":Landroid/content/Context;
    goto :goto_53

    .end local v38    # "storageManager":Landroid/os/storage/IStorageManager;
    .end local v40    # "telephonyRegistry":Lcom/android/server/TelephonyRegistry;
    .end local v41    # "dynamicSystem":Lcom/android/server/DynamicSystemService;
    .end local v60    # "vibrator":Lcom/android/server/VibratorService;
    .end local v62    # "context":Landroid/content/Context;
    .restart local v1    # "vibrator":Lcom/android/server/VibratorService;
    .restart local v2    # "dynamicSystem":Lcom/android/server/DynamicSystemService;
    .restart local v3    # "context":Landroid/content/Context;
    .restart local v5    # "storageManager":Landroid/os/storage/IStorageManager;
    .restart local v11    # "telephonyRegistry":Lcom/android/server/TelephonyRegistry;
    :catchall_4a
    move-exception v0

    move-object/from16 v60, v1

    move-object/from16 v62, v3

    move-object v3, v4

    move-object/from16 v38, v5

    move-object/from16 v40, v11

    move-object/from16 v8, v40

    .end local v1    # "vibrator":Lcom/android/server/VibratorService;
    .end local v3    # "context":Landroid/content/Context;
    .end local v5    # "storageManager":Landroid/os/storage/IStorageManager;
    .end local v11    # "telephonyRegistry":Lcom/android/server/TelephonyRegistry;
    .restart local v38    # "storageManager":Landroid/os/storage/IStorageManager;
    .restart local v40    # "telephonyRegistry":Lcom/android/server/TelephonyRegistry;
    .restart local v60    # "vibrator":Lcom/android/server/VibratorService;
    .restart local v62    # "context":Landroid/content/Context;
    goto :goto_53

    .end local v38    # "storageManager":Landroid/os/storage/IStorageManager;
    .end local v40    # "telephonyRegistry":Lcom/android/server/TelephonyRegistry;
    .end local v60    # "vibrator":Lcom/android/server/VibratorService;
    .end local v62    # "context":Landroid/content/Context;
    .restart local v1    # "vibrator":Lcom/android/server/VibratorService;
    .restart local v3    # "context":Landroid/content/Context;
    .restart local v5    # "storageManager":Landroid/os/storage/IStorageManager;
    .restart local v11    # "telephonyRegistry":Lcom/android/server/TelephonyRegistry;
    :catchall_4b
    move-exception v0

    move-object/from16 v62, v3

    move-object v3, v4

    move-object/from16 v38, v5

    move-object/from16 v40, v11

    move-object/from16 v8, v40

    .end local v3    # "context":Landroid/content/Context;
    .end local v5    # "storageManager":Landroid/os/storage/IStorageManager;
    .end local v11    # "telephonyRegistry":Lcom/android/server/TelephonyRegistry;
    .restart local v38    # "storageManager":Landroid/os/storage/IStorageManager;
    .restart local v40    # "telephonyRegistry":Lcom/android/server/TelephonyRegistry;
    .restart local v62    # "context":Landroid/content/Context;
    goto :goto_53

    .end local v38    # "storageManager":Landroid/os/storage/IStorageManager;
    .end local v40    # "telephonyRegistry":Lcom/android/server/TelephonyRegistry;
    .end local v62    # "context":Landroid/content/Context;
    .restart local v3    # "context":Landroid/content/Context;
    .restart local v5    # "storageManager":Landroid/os/storage/IStorageManager;
    .local v8, "telephonyRegistry":Lcom/android/server/TelephonyRegistry;
    :catchall_4c
    move-exception v0

    move-object/from16 v62, v3

    move-object v3, v4

    move-object/from16 v38, v5

    .line 1284
    .end local v3    # "context":Landroid/content/Context;
    .end local v5    # "storageManager":Landroid/os/storage/IStorageManager;
    .restart local v0    # "e":Ljava/lang/Throwable;
    .restart local v38    # "storageManager":Landroid/os/storage/IStorageManager;
    .restart local v62    # "context":Landroid/content/Context;
    :goto_53
    const-string v4, "System"

    const-string v5, "******************************************"

    invoke-static {v4, v5}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1285
    const-string v4, "System"

    const-string v5, "************ Failure starting core service"

    invoke-static {v4, v5}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1286
    throw v0
.end method

.method private static native startSensorService()V
.end method

.method private startSystemCaptionsManagerService(Landroid/content/Context;Lcom/android/server/utils/TimingsTraceAndSlog;)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "t"    # Lcom/android/server/utils/TimingsTraceAndSlog;

    .line 2567
    const v0, 0x1040200

    invoke-direct {p0, p1, v0}, Lcom/android/server/SystemServer;->deviceHasConfigString(Landroid/content/Context;I)Z

    move-result v0

    if-nez v0, :cond_0

    .line 2568
    const-string v0, "SystemServer"

    const-string v1, "SystemCaptionsManagerService disabled because resource is not overlaid"

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2569
    return-void

    .line 2572
    :cond_0
    const-string v0, "StartSystemCaptionsManagerService"

    invoke-virtual {p2, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 2573
    iget-object v0, p0, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    const-string v1, "com.android.server.systemcaptions.SystemCaptionsManagerService"

    invoke-virtual {v0, v1}, Lcom/android/server/SystemServiceManager;->startService(Ljava/lang/String;)Lcom/android/server/SystemService;

    .line 2574
    invoke-virtual {p2}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 2575
    return-void
.end method

.method private static startSystemUi(Landroid/content/Context;Lcom/android/server/wm/WindowManagerService;)V
    .locals 3
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "windowManager"    # Lcom/android/server/wm/WindowManagerService;

    .line 2625
    const-class v0, Landroid/content/pm/PackageManagerInternal;

    invoke-static {v0}, Lcom/android/server/LocalServices;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/pm/PackageManagerInternal;

    .line 2626
    .local v0, "pm":Landroid/content/pm/PackageManagerInternal;
    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1}, Landroid/content/Intent;-><init>()V

    .line 2627
    .local v1, "intent":Landroid/content/Intent;
    invoke-virtual {v0}, Landroid/content/pm/PackageManagerInternal;->getSystemUiServiceComponent()Landroid/content/ComponentName;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 2628
    const/16 v2, 0x100

    invoke-virtual {v1, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 2630
    sget-object v2, Landroid/os/UserHandle;->SYSTEM:Landroid/os/UserHandle;

    invoke-virtual {p0, v1, v2}, Landroid/content/Context;->startServiceAsUser(Landroid/content/Intent;Landroid/os/UserHandle;)Landroid/content/ComponentName;

    .line 2631
    invoke-virtual {p1}, Lcom/android/server/wm/WindowManagerService;->onSystemUiStarted()V

    .line 2632
    return-void
.end method


# virtual methods
.method public synthetic lambda$startOtherServices$3$SystemServer()V
    .locals 3

    .line 1929
    invoke-static {}, Lcom/android/server/utils/TimingsTraceAndSlog;->newAsyncLog()Lcom/android/server/utils/TimingsTraceAndSlog;

    move-result-object v0

    .line 1930
    .local v0, "traceLog":Lcom/android/server/utils/TimingsTraceAndSlog;
    const-string/jumbo v1, "startBlobStoreManagerService"

    invoke-virtual {v0, v1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1931
    iget-object v1, p0, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    const-string v2, "com.android.server.blob.BlobStoreManagerService"

    invoke-virtual {v1, v2}, Lcom/android/server/SystemServiceManager;->startService(Ljava/lang/String;)Lcom/android/server/SystemService;

    .line 1932
    invoke-virtual {v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 1933
    return-void
.end method

.method public synthetic lambda$startOtherServices$4$SystemServer()V
    .locals 3

    .line 2339
    const-string v0, "SystemServer"

    const-string v1, "WebViewFactoryPreparation"

    invoke-static {v0, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2340
    invoke-static {}, Lcom/android/server/utils/TimingsTraceAndSlog;->newAsyncLog()Lcom/android/server/utils/TimingsTraceAndSlog;

    move-result-object v0

    .line 2341
    .local v0, "traceLog":Lcom/android/server/utils/TimingsTraceAndSlog;
    invoke-virtual {v0, v1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 2342
    iget-object v1, p0, Lcom/android/server/SystemServer;->mZygotePreload:Ljava/util/concurrent/Future;

    const-string v2, "Zygote preload"

    invoke-static {v1, v2}, Lcom/android/internal/util/ConcurrentUtils;->waitForFutureNoInterrupt(Ljava/util/concurrent/Future;Ljava/lang/String;)Ljava/lang/Object;

    .line 2343
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/android/server/SystemServer;->mZygotePreload:Ljava/util/concurrent/Future;

    .line 2344
    iget-object v1, p0, Lcom/android/server/SystemServer;->mWebViewUpdateService:Lcom/android/server/webkit/WebViewUpdateService;

    invoke-virtual {v1}, Lcom/android/server/webkit/WebViewUpdateService;->prepareWebViewInSystemServer()V

    .line 2345
    invoke-virtual {v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 2346
    return-void
.end method

.method public synthetic lambda$startOtherServices$6$SystemServer(Lcom/android/server/utils/TimingsTraceAndSlog;Landroid/content/Context;Lcom/android/server/wm/WindowManagerService;ZLcom/android/server/ConnectivityService;Lcom/android/server/NetworkManagementService;Lcom/android/server/net/NetworkPolicyManagerService;Lcom/android/server/IpSecService;Lcom/android/server/net/NetworkStatsService;Lcom/android/server/CountryDetectorService;Lcom/android/server/NetworkTimeUpdateService;Lcom/android/server/input/InputManagerService;Lcom/android/server/TelephonyRegistry;Lcom/android/server/media/MediaRouterService;Lcom/android/server/MmsServiceBroker;)V
    .locals 13
    .param p1, "t"    # Lcom/android/server/utils/TimingsTraceAndSlog;
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "windowManagerF"    # Lcom/android/server/wm/WindowManagerService;
    .param p4, "safeMode"    # Z
    .param p5, "connectivityF"    # Lcom/android/server/ConnectivityService;
    .param p6, "networkManagementF"    # Lcom/android/server/NetworkManagementService;
    .param p7, "networkPolicyF"    # Lcom/android/server/net/NetworkPolicyManagerService;
    .param p8, "ipSecServiceF"    # Lcom/android/server/IpSecService;
    .param p9, "networkStatsF"    # Lcom/android/server/net/NetworkStatsService;
    .param p10, "countryDetectorF"    # Lcom/android/server/CountryDetectorService;
    .param p11, "networkTimeUpdaterF"    # Lcom/android/server/NetworkTimeUpdateService;
    .param p12, "inputManagerF"    # Lcom/android/server/input/InputManagerService;
    .param p13, "telephonyRegistryF"    # Lcom/android/server/TelephonyRegistry;
    .param p14, "mediaRouterF"    # Lcom/android/server/media/MediaRouterService;
    .param p15, "mmsServiceF"    # Lcom/android/server/MmsServiceBroker;

    .line 2321
    move-object v1, p0

    move-object v2, p1

    move-object/from16 v3, p5

    move-object/from16 v4, p7

    const-string v0, "SystemServer"

    const-string v5, "Making services ready"

    invoke-static {v0, v5}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2322
    const-string v0, "StartActivityManagerReadyPhase"

    invoke-virtual {p1, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 2323
    iget-object v0, v1, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    const/16 v5, 0x226

    invoke-virtual {v0, p1, v5}, Lcom/android/server/SystemServiceManager;->startBootPhase(Lcom/android/server/utils/TimingsTraceAndSlog;I)V

    .line 2324
    invoke-virtual {p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 2325
    const-string v0, "StartObservingNativeCrashes"

    invoke-virtual {p1, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 2327
    :try_start_0
    iget-object v0, v1, Lcom/android/server/SystemServer;->mActivityManagerService:Lcom/android/server/am/ActivityManagerService;

    invoke-virtual {v0}, Lcom/android/server/am/ActivityManagerService;->startObservingNativeCrashes()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2330
    goto :goto_0

    .line 2328
    :catchall_0
    move-exception v0

    .line 2329
    .local v0, "e":Ljava/lang/Throwable;
    const-string/jumbo v5, "observing native crashes"

    invoke-direct {p0, v5, v0}, Lcom/android/server/SystemServer;->reportWtf(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 2331
    .end local v0    # "e":Ljava/lang/Throwable;
    :goto_0
    invoke-virtual {p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 2335
    const-string v5, "WebViewFactoryPreparation"

    .line 2336
    .local v5, "WEBVIEW_PREPARATION":Ljava/lang/String;
    const/4 v0, 0x0

    .line 2337
    .local v0, "webviewPrep":Ljava/util/concurrent/Future;, "Ljava/util/concurrent/Future<*>;"
    iget-boolean v6, v1, Lcom/android/server/SystemServer;->mOnlyCore:Z

    const-string v7, "WebViewFactoryPreparation"

    if-nez v6, :cond_0

    iget-object v6, v1, Lcom/android/server/SystemServer;->mWebViewUpdateService:Lcom/android/server/webkit/WebViewUpdateService;

    if-eqz v6, :cond_0

    .line 2338
    new-instance v6, Lcom/android/server/-$$Lambda$SystemServer$72PvntN28skIthlRYR9w5EhsdX8;

    invoke-direct {v6, p0}, Lcom/android/server/-$$Lambda$SystemServer$72PvntN28skIthlRYR9w5EhsdX8;-><init>(Lcom/android/server/SystemServer;)V

    invoke-static {v6, v7}, Lcom/android/server/SystemServerInitThreadPool;->submit(Ljava/lang/Runnable;Ljava/lang/String;)Ljava/util/concurrent/Future;

    move-result-object v0

    move-object v6, v0

    goto :goto_1

    .line 2349
    :cond_0
    move-object v6, v0

    .end local v0    # "webviewPrep":Ljava/util/concurrent/Future;, "Ljava/util/concurrent/Future<*>;"
    .local v6, "webviewPrep":Ljava/util/concurrent/Future;, "Ljava/util/concurrent/Future<*>;"
    :goto_1
    iget-object v0, v1, Lcom/android/server/SystemServer;->mPackageManager:Landroid/content/pm/PackageManager;

    const-string v8, "android.hardware.type.automotive"

    invoke-virtual {v0, v8}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 2350
    const-string v0, "StartCarServiceHelperService"

    invoke-virtual {p1, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 2351
    iget-object v0, v1, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    const-string v8, "com.android.internal.car.CarServiceHelperService"

    invoke-virtual {v0, v8}, Lcom/android/server/SystemServiceManager;->startService(Ljava/lang/String;)Lcom/android/server/SystemService;

    .line 2352
    invoke-virtual {p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 2355
    :cond_1
    const-string v0, "StartSystemUI"

    invoke-virtual {p1, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 2357
    :try_start_1
    invoke-static/range {p2 .. p3}, Lcom/android/server/SystemServer;->startSystemUi(Landroid/content/Context;Lcom/android/server/wm/WindowManagerService;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 2360
    goto :goto_2

    .line 2358
    :catchall_1
    move-exception v0

    move-object v8, v0

    move-object v0, v8

    .line 2359
    .local v0, "e":Ljava/lang/Throwable;
    const-string/jumbo v8, "starting System UI"

    invoke-direct {p0, v8, v0}, Lcom/android/server/SystemServer;->reportWtf(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 2361
    .end local v0    # "e":Ljava/lang/Throwable;
    :goto_2
    invoke-virtual {p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 2367
    if-eqz p4, :cond_2

    .line 2368
    const-string v0, "EnableAirplaneModeInSafeMode"

    invoke-virtual {p1, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 2370
    const/4 v0, 0x1

    :try_start_2
    invoke-virtual {v3, v0}, Lcom/android/server/ConnectivityService;->setAirplaneMode(Z)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 2373
    goto :goto_3

    .line 2371
    :catchall_2
    move-exception v0

    move-object v8, v0

    move-object v0, v8

    .line 2372
    .restart local v0    # "e":Ljava/lang/Throwable;
    const-string v8, "enabling Airplane Mode during Safe Mode bootup"

    invoke-direct {p0, v8, v0}, Lcom/android/server/SystemServer;->reportWtf(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 2374
    .end local v0    # "e":Ljava/lang/Throwable;
    :goto_3
    invoke-virtual {p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 2376
    :cond_2
    const-string v0, "MakeNetworkManagementServiceReady"

    invoke-virtual {p1, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 2378
    if-eqz p6, :cond_3

    .line 2379
    :try_start_3
    invoke-virtual/range {p6 .. p6}, Lcom/android/server/NetworkManagementService;->systemReady()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    goto :goto_4

    .line 2381
    :catchall_3
    move-exception v0

    move-object v8, v0

    move-object v0, v8

    .line 2382
    .restart local v0    # "e":Ljava/lang/Throwable;
    const-string/jumbo v8, "making Network Managment Service ready"

    invoke-direct {p0, v8, v0}, Lcom/android/server/SystemServer;->reportWtf(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_5

    .line 2383
    .end local v0    # "e":Ljava/lang/Throwable;
    :cond_3
    :goto_4
    nop

    .line 2384
    :goto_5
    const/4 v0, 0x0

    .line 2385
    .local v0, "networkPolicyInitReadySignal":Ljava/util/concurrent/CountDownLatch;
    if-eqz v4, :cond_4

    .line 2386
    nop

    .line 2387
    invoke-virtual/range {p7 .. p7}, Lcom/android/server/net/NetworkPolicyManagerService;->networkScoreAndNetworkManagementServiceReady()Ljava/util/concurrent/CountDownLatch;

    move-result-object v0

    move-object v8, v0

    goto :goto_6

    .line 2385
    :cond_4
    move-object v8, v0

    .line 2389
    .end local v0    # "networkPolicyInitReadySignal":Ljava/util/concurrent/CountDownLatch;
    .local v8, "networkPolicyInitReadySignal":Ljava/util/concurrent/CountDownLatch;
    :goto_6
    invoke-virtual {p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 2390
    const-string v0, "MakeIpSecServiceReady"

    invoke-virtual {p1, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 2392
    if-eqz p8, :cond_5

    .line 2393
    :try_start_4
    invoke-virtual/range {p8 .. p8}, Lcom/android/server/IpSecService;->systemReady()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    goto :goto_7

    .line 2395
    :catchall_4
    move-exception v0

    move-object v9, v0

    move-object v0, v9

    .line 2396
    .local v0, "e":Ljava/lang/Throwable;
    const-string/jumbo v9, "making IpSec Service ready"

    invoke-direct {p0, v9, v0}, Lcom/android/server/SystemServer;->reportWtf(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_8

    .line 2397
    .end local v0    # "e":Ljava/lang/Throwable;
    :cond_5
    :goto_7
    nop

    .line 2398
    :goto_8
    invoke-virtual {p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 2399
    const-string v0, "MakeNetworkStatsServiceReady"

    invoke-virtual {p1, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 2401
    if-eqz p9, :cond_6

    .line 2402
    :try_start_5
    invoke-virtual/range {p9 .. p9}, Lcom/android/server/net/NetworkStatsService;->systemReady()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_5

    goto :goto_9

    .line 2404
    :catchall_5
    move-exception v0

    move-object v9, v0

    move-object v0, v9

    .line 2405
    .restart local v0    # "e":Ljava/lang/Throwable;
    const-string/jumbo v9, "making Network Stats Service ready"

    invoke-direct {p0, v9, v0}, Lcom/android/server/SystemServer;->reportWtf(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_a

    .line 2406
    .end local v0    # "e":Ljava/lang/Throwable;
    :cond_6
    :goto_9
    nop

    .line 2407
    :goto_a
    invoke-virtual {p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 2408
    const-string v0, "MakeConnectivityServiceReady"

    invoke-virtual {p1, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 2410
    if-eqz v3, :cond_7

    .line 2411
    :try_start_6
    invoke-virtual/range {p5 .. p5}, Lcom/android/server/ConnectivityService;->systemReady()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_6

    goto :goto_b

    .line 2413
    :catchall_6
    move-exception v0

    move-object v9, v0

    move-object v0, v9

    .line 2414
    .restart local v0    # "e":Ljava/lang/Throwable;
    const-string/jumbo v9, "making Connectivity Service ready"

    invoke-direct {p0, v9, v0}, Lcom/android/server/SystemServer;->reportWtf(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_c

    .line 2415
    .end local v0    # "e":Ljava/lang/Throwable;
    :cond_7
    :goto_b
    nop

    .line 2416
    :goto_c
    invoke-virtual {p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 2417
    const-string v0, "MakeNetworkPolicyServiceReady"

    invoke-virtual {p1, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 2419
    if-eqz v4, :cond_8

    .line 2420
    :try_start_7
    invoke-virtual {v4, v8}, Lcom/android/server/net/NetworkPolicyManagerService;->systemReady(Ljava/util/concurrent/CountDownLatch;)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_7

    goto :goto_d

    .line 2422
    :catchall_7
    move-exception v0

    move-object v9, v0

    move-object v0, v9

    .line 2423
    .restart local v0    # "e":Ljava/lang/Throwable;
    const-string/jumbo v9, "making Network Policy Service ready"

    invoke-direct {p0, v9, v0}, Lcom/android/server/SystemServer;->reportWtf(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_e

    .line 2424
    .end local v0    # "e":Ljava/lang/Throwable;
    :cond_8
    :goto_d
    nop

    .line 2425
    :goto_e
    invoke-virtual {p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 2428
    iget-object v0, v1, Lcom/android/server/SystemServer;->mPackageManagerService:Lcom/android/server/pm/PackageManagerService;

    invoke-virtual {v0}, Lcom/android/server/pm/PackageManagerService;->waitForAppDataPrepared()V

    .line 2432
    const-string v0, "PhaseThirdPartyAppsCanStart"

    invoke-virtual {p1, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 2434
    if-eqz v6, :cond_9

    .line 2435
    invoke-static {v6, v7}, Lcom/android/internal/util/ConcurrentUtils;->waitForFutureNoInterrupt(Ljava/util/concurrent/Future;Ljava/lang/String;)Ljava/lang/Object;

    .line 2437
    :cond_9
    iget-object v0, v1, Lcom/android/server/SystemServer;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    const/16 v7, 0x258

    invoke-virtual {v0, p1, v7}, Lcom/android/server/SystemServiceManager;->startBootPhase(Lcom/android/server/utils/TimingsTraceAndSlog;I)V

    .line 2438
    invoke-virtual {p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 2440
    const-string v0, "StartNetworkStack"

    invoke-virtual {p1, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 2447
    :try_start_8
    invoke-static {}, Landroid/net/NetworkStackClient;->getInstance()Landroid/net/NetworkStackClient;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/NetworkStackClient;->start()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_8

    .line 2450
    goto :goto_f

    .line 2448
    :catchall_8
    move-exception v0

    .line 2449
    .restart local v0    # "e":Ljava/lang/Throwable;
    const-string/jumbo v7, "starting Network Stack"

    invoke-direct {p0, v7, v0}, Lcom/android/server/SystemServer;->reportWtf(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 2451
    .end local v0    # "e":Ljava/lang/Throwable;
    :goto_f
    invoke-virtual {p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 2453
    const-string v0, "StartTethering"

    invoke-virtual {p1, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 2456
    :try_start_9
    invoke-static {}, Landroid/net/ConnectivityModuleConnector;->getInstance()Landroid/net/ConnectivityModuleConnector;

    move-result-object v0

    const-string v7, "android.net.ITetheringConnector"

    const-string v9, "android.permission.MAINLINE_NETWORK_STACK"

    sget-object v10, Lcom/android/server/-$$Lambda$SystemServer$zn6ji6g70a_qrK5QZEPCaarZSik;->INSTANCE:Lcom/android/server/-$$Lambda$SystemServer$zn6ji6g70a_qrK5QZEPCaarZSik;

    invoke-virtual {v0, v7, v9, v10}, Landroid/net/ConnectivityModuleConnector;->startModuleService(Ljava/lang/String;Ljava/lang/String;Landroid/net/ConnectivityModuleConnector$ModuleServiceCallback;)V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_9

    .line 2465
    goto :goto_10

    .line 2463
    :catchall_9
    move-exception v0

    .line 2464
    .restart local v0    # "e":Ljava/lang/Throwable;
    const-string/jumbo v7, "starting Tethering"

    invoke-direct {p0, v7, v0}, Lcom/android/server/SystemServer;->reportWtf(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 2466
    .end local v0    # "e":Ljava/lang/Throwable;
    :goto_10
    invoke-virtual {p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 2468
    const-string v0, "MakeCountryDetectionServiceReady"

    invoke-virtual {p1, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 2470
    if-eqz p10, :cond_a

    .line 2471
    :try_start_a
    invoke-virtual/range {p10 .. p10}, Lcom/android/server/CountryDetectorService;->systemRunning()V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_a

    goto :goto_11

    .line 2473
    :catchall_a
    move-exception v0

    move-object v7, v0

    move-object v0, v7

    .line 2474
    .restart local v0    # "e":Ljava/lang/Throwable;
    const-string v7, "Notifying CountryDetectorService running"

    invoke-direct {p0, v7, v0}, Lcom/android/server/SystemServer;->reportWtf(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_12

    .line 2475
    .end local v0    # "e":Ljava/lang/Throwable;
    :cond_a
    :goto_11
    nop

    .line 2476
    :goto_12
    invoke-virtual {p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 2477
    const-string v0, "MakeNetworkTimeUpdateReady"

    invoke-virtual {p1, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 2479
    if-eqz p11, :cond_b

    .line 2480
    :try_start_b
    invoke-virtual/range {p11 .. p11}, Lcom/android/server/NetworkTimeUpdateService;->systemRunning()V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_b

    goto :goto_13

    .line 2482
    :catchall_b
    move-exception v0

    move-object v7, v0

    move-object v0, v7

    .line 2483
    .restart local v0    # "e":Ljava/lang/Throwable;
    const-string v7, "Notifying NetworkTimeService running"

    invoke-direct {p0, v7, v0}, Lcom/android/server/SystemServer;->reportWtf(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_14

    .line 2484
    .end local v0    # "e":Ljava/lang/Throwable;
    :cond_b
    :goto_13
    nop

    .line 2485
    :goto_14
    invoke-virtual {p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 2486
    const-string v0, "MakeInputManagerServiceReady"

    invoke-virtual {p1, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 2489
    if-eqz p12, :cond_c

    .line 2490
    :try_start_c
    invoke-virtual/range {p12 .. p12}, Lcom/android/server/input/InputManagerService;->systemRunning()V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_c

    goto :goto_15

    .line 2492
    :catchall_c
    move-exception v0

    move-object v7, v0

    move-object v0, v7

    .line 2493
    .restart local v0    # "e":Ljava/lang/Throwable;
    const-string v7, "Notifying InputManagerService running"

    invoke-direct {p0, v7, v0}, Lcom/android/server/SystemServer;->reportWtf(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_16

    .line 2494
    .end local v0    # "e":Ljava/lang/Throwable;
    :cond_c
    :goto_15
    nop

    .line 2495
    :goto_16
    invoke-virtual {p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 2496
    const-string v0, "MakeTelephonyRegistryReady"

    invoke-virtual {p1, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 2498
    if-eqz p13, :cond_d

    .line 2499
    :try_start_d
    invoke-virtual/range {p13 .. p13}, Lcom/android/server/TelephonyRegistry;->systemRunning()V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_d

    goto :goto_17

    .line 2501
    :catchall_d
    move-exception v0

    move-object v7, v0

    move-object v0, v7

    .line 2502
    .restart local v0    # "e":Ljava/lang/Throwable;
    const-string v7, "Notifying TelephonyRegistry running"

    invoke-direct {p0, v7, v0}, Lcom/android/server/SystemServer;->reportWtf(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_18

    .line 2503
    .end local v0    # "e":Ljava/lang/Throwable;
    :cond_d
    :goto_17
    nop

    .line 2504
    :goto_18
    invoke-virtual {p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 2505
    const-string v0, "MakeMediaRouterServiceReady"

    invoke-virtual {p1, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 2507
    if-eqz p14, :cond_e

    .line 2508
    :try_start_e
    invoke-virtual/range {p14 .. p14}, Lcom/android/server/media/MediaRouterService;->systemRunning()V
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_e

    goto :goto_19

    .line 2510
    :catchall_e
    move-exception v0

    move-object v7, v0

    move-object v0, v7

    .line 2511
    .restart local v0    # "e":Ljava/lang/Throwable;
    const-string v7, "Notifying MediaRouterService running"

    invoke-direct {p0, v7, v0}, Lcom/android/server/SystemServer;->reportWtf(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_1a

    .line 2512
    .end local v0    # "e":Ljava/lang/Throwable;
    :cond_e
    :goto_19
    nop

    .line 2513
    :goto_1a
    invoke-virtual {p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 2514
    const-string v0, "MakeMmsServiceReady"

    invoke-virtual {p1, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 2516
    if-eqz p15, :cond_f

    .line 2517
    :try_start_f
    invoke-virtual/range {p15 .. p15}, Lcom/android/server/MmsServiceBroker;->systemRunning()V
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_f

    goto :goto_1b

    .line 2519
    :catchall_f
    move-exception v0

    move-object v7, v0

    move-object v0, v7

    .line 2520
    .restart local v0    # "e":Ljava/lang/Throwable;
    const-string v7, "Notifying MmsService running"

    invoke-direct {p0, v7, v0}, Lcom/android/server/SystemServer;->reportWtf(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_1c

    .line 2521
    .end local v0    # "e":Ljava/lang/Throwable;
    :cond_f
    :goto_1b
    nop

    .line 2522
    :goto_1c
    invoke-virtual {p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 2524
    const-string v0, "IncidentDaemonReady"

    invoke-virtual {p1, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 2528
    :try_start_10
    const-string v0, "incident"

    .line 2529
    invoke-static {v0}, Landroid/os/ServiceManager;->getService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    .line 2528
    invoke-static {v0}, Landroid/os/IIncidentManager$Stub;->asInterface(Landroid/os/IBinder;)Landroid/os/IIncidentManager;

    move-result-object v0

    .line 2530
    .local v0, "incident":Landroid/os/IIncidentManager;
    if-eqz v0, :cond_10

    .line 2531
    invoke-interface {v0}, Landroid/os/IIncidentManager;->systemRunning()V
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_10

    .line 2535
    .end local v0    # "incident":Landroid/os/IIncidentManager;
    :cond_10
    goto :goto_1d

    .line 2533
    :catchall_10
    move-exception v0

    .line 2534
    .local v0, "e":Ljava/lang/Throwable;
    const-string v7, "Notifying incident daemon running"

    invoke-direct {p0, v7, v0}, Lcom/android/server/SystemServer;->reportWtf(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 2536
    .end local v0    # "e":Ljava/lang/Throwable;
    :goto_1d
    invoke-virtual {p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 2538
    iget-wide v9, v1, Lcom/android/server/SystemServer;->mIncrementalServiceHandle:J

    const-wide/16 v11, 0x0

    cmp-long v0, v9, v11

    if-eqz v0, :cond_11

    .line 2539
    const-string v0, "MakeIncrementalServiceReady"

    invoke-virtual {p1, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 2540
    iget-wide v9, v1, Lcom/android/server/SystemServer;->mIncrementalServiceHandle:J

    invoke-static {v9, v10}, Lcom/android/server/SystemServer;->setIncrementalServiceSystemReady(J)V

    .line 2541
    invoke-virtual {p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 2544
    :cond_11
    const-string/jumbo v0, "ro.product.project"

    const-string v7, "DC1E_CN"

    invoke-static {v0, v7}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 2545
    .local v7, "value":Ljava/lang/String;
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Start tsRadioInitRunnable, value = "

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 2546
    if-eqz v7, :cond_14

    const-string v0, "DC1E_EU"

    invoke-virtual {v7, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_13

    const-string v0, "BX1E_EU"

    invoke-virtual {v7, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_12

    goto :goto_1e

    :cond_12
    move-object v9, p2

    goto :goto_20

    .line 2548
    :cond_13
    :goto_1e
    :try_start_11
    new-instance v0, Lcom/ts/base/internal/TsRadioInitRunnable;
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_12

    move-object v9, p2

    :try_start_12
    invoke-direct {v0, p2}, Lcom/ts/base/internal/TsRadioInitRunnable;-><init>(Landroid/content/Context;)V

    .line 2549
    .local v0, "tsRadioInitRunnable":Lcom/ts/base/internal/TsRadioInitRunnable;
    invoke-virtual {v0}, Lcom/ts/base/internal/TsRadioInitRunnable;->run()V
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_11

    .line 2552
    .end local v0    # "tsRadioInitRunnable":Lcom/ts/base/internal/TsRadioInitRunnable;
    goto :goto_20

    .line 2550
    :catchall_11
    move-exception v0

    goto :goto_1f

    :catchall_12
    move-exception v0

    move-object v9, p2

    .line 2551
    .local v0, "e":Ljava/lang/Throwable;
    :goto_1f
    const-string v10, "Notifying TsRadioInitRunnable daemon running"

    invoke-direct {p0, v10, v0}, Lcom/android/server/SystemServer;->reportWtf(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_20

    .line 2546
    .end local v0    # "e":Ljava/lang/Throwable;
    :cond_14
    move-object v9, p2

    .line 2554
    :goto_20
    invoke-virtual {p1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceEnd()V

    .line 2555
    return-void
.end method
