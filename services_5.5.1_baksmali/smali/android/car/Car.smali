.class public final Landroid/car/Car;
.super Ljava/lang/Object;
.source "Car.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/car/Car$FeaturerRequestEnum;,
        Landroid/car/Car$StateTypeEnum;,
        Landroid/car/Car$CarServiceLifecycleListener;,
        Landroid/car/Car$ConnectionType;
    }
.end annotation


# static fields
.field public static final AIR_YFVE_SERVICE:Ljava/lang/String; = "air_yfve"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final APP_FOCUS_SERVICE:Ljava/lang/String; = "app_focus"

.field public static final AUDIO_SERVICE:Ljava/lang/String; = "audio"

.field public static final BLUETOOTH_SERVICE:Ljava/lang/String; = "car_bluetooth"

.field public static final CABIN_SERVICE:Ljava/lang/String; = "cabin"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final CAR_BUGREPORT_SERVICE:Ljava/lang/String; = "car_bugreport"

.field public static final CAR_CATEGORY_NAVIGATION:Ljava/lang/String; = "android.car.cluster.NAVIGATION"

.field public static final CAR_CONFIGURATION_SERVICE:Ljava/lang/String; = "configuration"

.field public static final CAR_DRIVING_STATE_SERVICE:Ljava/lang/String; = "drivingstate"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final CAR_EXTRA_BROWSE_SERVICE_FOR_SESSION:Ljava/lang/String; = "android.media.session.BROWSE_SERVICE"

.field public static final CAR_EXTRA_CLUSTER_ACTIVITY_STATE:Ljava/lang/String; = "android.car.cluster.ClusterActivityState"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final CAR_EXTRA_MEDIA_COMPONENT:Ljava/lang/String; = "android.car.intent.extra.MEDIA_COMPONENT"

.field public static final CAR_EXTRA_MEDIA_PACKAGE:Ljava/lang/String; = "android.car.intent.extra.MEDIA_PACKAGE"
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final CAR_FACE_SERVICE:Ljava/lang/String; = "car_face"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final CAR_INPUT_SERVICE:Ljava/lang/String; = "android.car.input"

.field public static final CAR_INSTRUMENT_CLUSTER_SERVICE:Ljava/lang/String; = "cluster_service"
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final CAR_INTENT_ACTION_MEDIA_TEMPLATE:Ljava/lang/String; = "android.car.intent.action.MEDIA_TEMPLATE"

.field public static final CAR_LIGHTSHOW_SERVICE:Ljava/lang/String; = "car_lightshow"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final CAR_LOCATION_SERVICE:Ljava/lang/String; = "car_location"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final CAR_MEDIA_SERVICE:Ljava/lang/String; = "car_media"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final CAR_NAVIGATION_SERVICE:Ljava/lang/String; = "car_navigation_service"

.field public static final CAR_NOT_CONNECTED_EXCEPTION_MSG:Ljava/lang/String; = "CarNotConnected"

.field public static final CAR_OCCUPANT_ZONE_SERVICE:Ljava/lang/String; = "car_occupant_zone_service"

.field public static final CAR_OTA_SERVICE:Ljava/lang/String; = "car_ota"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final CAR_POWER_YFVE_SERVICE:Ljava/lang/String; = "car_power_yfve"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final CAR_RSEM_SERVICE:Ljava/lang/String; = "car_rsem"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field private static final CAR_SERVICE_BINDER_POLLING_INTERVAL_MS:J = 0x32L

.field private static final CAR_SERVICE_BINDER_POLLING_MAX_RETRY:J = 0x64L

.field public static final CAR_SERVICE_BINDER_SERVICE_NAME:Ljava/lang/String; = "car_service"

.field private static final CAR_SERVICE_BIND_MAX_RETRY:J = 0x14L

.field private static final CAR_SERVICE_BIND_RETRY_INTERVAL_MS:J = 0x1f4L

.field private static final CAR_SERVICE_CLASS:Ljava/lang/String; = "com.android.car.CarService"

.field public static final CAR_SERVICE_INTERFACE_NAME:Ljava/lang/String; = "android.car.ICar"

.field private static final CAR_SERVICE_PACKAGE:Ljava/lang/String; = "com.android.car"

.field public static final CAR_TRUST_AGENT_ENROLLMENT_SERVICE:Ljava/lang/String; = "trust_enroll"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final CAR_USER_SERVICE:Ljava/lang/String; = "car_user_service"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final CAR_UX_RESTRICTION_SERVICE:Ljava/lang/String; = "uxrestriction"

.field public static final CAR_WAIT_TIMEOUT_DO_NOT_WAIT:J = 0x0L

.field public static final CAR_WAIT_TIMEOUT_WAIT_FOREVER:J = -0x1L

.field public static final CAR_WATCHDOG_SERVICE:Ljava/lang/String; = "car_watchdog"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final CONNECTION_TYPE_EMBEDDED:I = 0x5

.field private static final DBG:Z = false

.field public static final DEVICE_YFVE_SERVICE:Ljava/lang/String; = "device_yfve"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final DIAGNOSTIC_SERVICE:Ljava/lang/String; = "diagnostic"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final DRIVERINFO_YFVE_SERVICE:Ljava/lang/String; = "driverinfo_yfve"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final ENERGY_YFVE_SERVICE:Ljava/lang/String; = "energy_yfve"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final FEATURE_REQUEST_ALREADY_IN_THE_STATE:I = 0x1
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final FEATURE_REQUEST_MANDATORY:I = 0x2
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final FEATURE_REQUEST_NOT_EXISTING:I = 0x3
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final FEATURE_REQUEST_SUCCESS:I = 0x0
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final HVAC_SERVICE:Ljava/lang/String; = "hvac"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final INFO_SERVICE:Ljava/lang/String; = "info"

.field public static final LIGHT_YFVE_SERVICE:Ljava/lang/String; = "light_yfve"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final META_DATA_DISTRACTION_OPTIMIZED:Ljava/lang/String; = "distractionOptimized"

.field public static final META_DATA_REQUIRES_CAR_FEATURE:Ljava/lang/String; = "requires-car-feature"

.field public static final OCCUPANT_AWARENESS_SERVICE:Ljava/lang/String; = "occupant_awareness"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final PACKAGE_SERVICE:Ljava/lang/String; = "package"

.field public static final PERMISSION_ADJUST_RANGE_REMAINING:Ljava/lang/String; = "android.car.permission.ADJUST_RANGE_REMAINING"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final PERMISSION_BIND_VMS_CLIENT:Ljava/lang/String; = "android.car.permission.BIND_VMS_CLIENT"

.field public static final PERMISSION_CAR_CONTROL_AUDIO_SETTINGS:Ljava/lang/String; = "android.car.permission.CAR_CONTROL_AUDIO_SETTINGS"

.field public static final PERMISSION_CAR_CONTROL_AUDIO_VOLUME:Ljava/lang/String; = "android.car.permission.CAR_CONTROL_AUDIO_VOLUME"

.field public static final PERMISSION_CAR_DIAGNOSTIC_CLEAR:Ljava/lang/String; = "android.car.permission.CLEAR_CAR_DIAGNOSTICS"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final PERMISSION_CAR_DIAGNOSTIC_READ_ALL:Ljava/lang/String; = "android.car.permission.CAR_DIAGNOSTICS"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final PERMISSION_CAR_DISPLAY_IN_CLUSTER:Ljava/lang/String; = "android.car.permission.CAR_DISPLAY_IN_CLUSTER"

.field public static final PERMISSION_CAR_DRIVING_STATE:Ljava/lang/String; = "android.car.permission.CAR_DRIVING_STATE"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final PERMISSION_CAR_DYNAMICS_STATE:Ljava/lang/String; = "android.car.permission.CAR_DYNAMICS_STATE"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final PERMISSION_CAR_ENGINE_DETAILED:Ljava/lang/String; = "android.car.permission.CAR_ENGINE_DETAILED"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final PERMISSION_CAR_ENROLL_TRUST:Ljava/lang/String; = "android.car.permission.CAR_ENROLL_TRUST"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final PERMISSION_CAR_INFO:Ljava/lang/String; = "android.car.permission.CAR_INFO"

.field public static final PERMISSION_CAR_INSTRUMENT_CLUSTER_CONTROL:Ljava/lang/String; = "android.car.permission.CAR_INSTRUMENT_CLUSTER_CONTROL"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final PERMISSION_CAR_NAVIGATION_MANAGER:Ljava/lang/String; = "android.car.permission.CAR_NAVIGATION_MANAGER"

.field public static final PERMISSION_CAR_POWER:Ljava/lang/String; = "android.car.permission.CAR_POWER"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final PERMISSION_CAR_PROJECTION:Ljava/lang/String; = "android.car.permission.CAR_PROJECTION"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final PERMISSION_CAR_PROJECTION_STATUS:Ljava/lang/String; = "android.car.permission.ACCESS_CAR_PROJECTION_STATUS"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final PERMISSION_CAR_TEST_SERVICE:Ljava/lang/String; = "android.car.permission.CAR_TEST_SERVICE"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final PERMISSION_CAR_UX_RESTRICTIONS_CONFIGURATION:Ljava/lang/String; = "android.car.permission.CAR_UX_RESTRICTIONS_CONFIGURATION"

.field public static final PERMISSION_CONTROL_APP_BLOCKING:Ljava/lang/String; = "android.car.permission.CONTROL_APP_BLOCKING"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final PERMISSION_CONTROL_CAR_CLIMATE:Ljava/lang/String; = "android.car.permission.CONTROL_CAR_CLIMATE"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final PERMISSION_CONTROL_CAR_DOORS:Ljava/lang/String; = "android.car.permission.CONTROL_CAR_DOORS"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final PERMISSION_CONTROL_CAR_FEATURES:Ljava/lang/String; = "android.car.permission.CONTROL_CAR_FEATURES"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final PERMISSION_CONTROL_CAR_MIRRORS:Ljava/lang/String; = "android.car.permission.CONTROL_CAR_MIRRORS"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final PERMISSION_CONTROL_CAR_OCCUPANT_AWARENESS_SYSTEM:Ljava/lang/String; = "android.car.permission.CONTROL_CAR_OCCUPANT_AWARENESS_SYSTEM"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final PERMISSION_CONTROL_CAR_SEATS:Ljava/lang/String; = "android.car.permission.CONTROL_CAR_SEATS"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final PERMISSION_CONTROL_CAR_WINDOWS:Ljava/lang/String; = "android.car.permission.CONTROL_CAR_WINDOWS"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final PERMISSION_CONTROL_DISPLAY_UNITS:Ljava/lang/String; = "android.car.permission.CONTROL_CAR_DISPLAY_UNITS"

.field public static final PERMISSION_CONTROL_ENERGY_PORTS:Ljava/lang/String; = "android.car.permission.CONTROL_CAR_ENERGY_PORTS"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final PERMISSION_CONTROL_EXTERIOR_LIGHTS:Ljava/lang/String; = "android.car.permission.CONTROL_CAR_EXTERIOR_LIGHTS"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final PERMISSION_CONTROL_INTERIOR_LIGHTS:Ljava/lang/String; = "android.car.permission.CONTROL_CAR_INTERIOR_LIGHTS"

.field public static final PERMISSION_ENERGY:Ljava/lang/String; = "android.car.permission.CAR_ENERGY"

.field public static final PERMISSION_ENERGY_PORTS:Ljava/lang/String; = "android.car.permission.CAR_ENERGY_PORTS"

.field public static final PERMISSION_EXTERIOR_ENVIRONMENT:Ljava/lang/String; = "android.car.permission.CAR_EXTERIOR_ENVIRONMENT"

.field public static final PERMISSION_EXTERIOR_LIGHTS:Ljava/lang/String; = "android.car.permission.CAR_EXTERIOR_LIGHTS"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final PERMISSION_IDENTIFICATION:Ljava/lang/String; = "android.car.permission.CAR_IDENTIFICATION"

.field public static final PERMISSION_MILEAGE:Ljava/lang/String; = "android.car.permission.CAR_MILEAGE"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final PERMISSION_MOCK_VEHICLE_HAL:Ljava/lang/String; = "android.car.permission.CAR_MOCK_VEHICLE_HAL"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final PERMISSION_POWERTRAIN:Ljava/lang/String; = "android.car.permission.CAR_POWERTRAIN"

.field public static final PERMISSION_READ_CAR_OCCUPANT_AWARENESS_STATE:Ljava/lang/String; = "android.car.permission.READ_CAR_OCCUPANT_AWARENESS_STATE"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final PERMISSION_READ_CAR_VENDOR_PERMISSION_INFO:Ljava/lang/String; = "android.car.permission.READ_CAR_VENDOR_PERMISSION_INFO"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final PERMISSION_READ_DISPLAY_UNITS:Ljava/lang/String; = "android.car.permission.READ_CAR_DISPLAY_UNITS"

.field public static final PERMISSION_READ_INTERIOR_LIGHTS:Ljava/lang/String; = "android.car.permission.READ_CAR_INTERIOR_LIGHTS"

.field public static final PERMISSION_READ_STEERING_STATE:Ljava/lang/String; = "android.car.permission.READ_CAR_STEERING"

.field public static final PERMISSION_RECEIVE_CAR_AUDIO_DUCKING_EVENTS:Ljava/lang/String; = "android.car.permission.RECEIVE_CAR_AUDIO_DUCKING_EVENTS"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final PERMISSION_SPEED:Ljava/lang/String; = "android.car.permission.CAR_SPEED"

.field public static final PERMISSION_STORAGE_MONITORING:Ljava/lang/String; = "android.car.permission.STORAGE_MONITORING"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final PERMISSION_TIRES:Ljava/lang/String; = "android.car.permission.CAR_TIRES"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final PERMISSION_USE_CAR_WATCHDOG:Ljava/lang/String; = "android.car.permission.USE_CAR_WATCHDOG"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final PERMISSION_VENDOR_EXTENSION:Ljava/lang/String; = "android.car.permission.CAR_VENDOR_EXTENSION"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final PERMISSION_VMS_PUBLISHER:Ljava/lang/String; = "android.car.permission.VMS_PUBLISHER"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final PERMISSION_VMS_SUBSCRIBER:Ljava/lang/String; = "android.car.permission.VMS_SUBSCRIBER"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final POWER_SERVICE:Ljava/lang/String; = "power"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final PROJECTION_SERVICE:Ljava/lang/String; = "projection"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final PROPERTY_SERVICE:Ljava/lang/String; = "property"

.field public static final SENSOR_SERVICE:Ljava/lang/String; = "sensor"
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final SETTING_YFVE_SERVICE:Ljava/lang/String; = "setting_yfve"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field private static final STATE_CONNECTED:I = 0x2

.field private static final STATE_CONNECTING:I = 0x1

.field private static final STATE_DISCONNECTED:I = 0x0

.field public static final STORAGE_MONITORING_SERVICE:Ljava/lang/String; = "storage_monitoring"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final TEST_SERVICE:Ljava/lang/String; = "car-service-test"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final TPMS_YFVE_SERVICE:Ljava/lang/String; = "tpms_yfve"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final VEHICLE_MAP_SERVICE:Ljava/lang/String; = "vehicle_map_service"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final VENDOR_EXTENSION_SERVICE:Ljava/lang/String; = "vendor_extension"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final VMS_SUBSCRIBER_SERVICE:Ljava/lang/String; = "vehicle_map_subscriber_service"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final WPC_YFVE_SERVICE:Ljava/lang/String; = "wpc_yfve"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field private static mCarLightShowEventHandler:Landroid/os/Handler;

.field private static mCarLightShowHandlerThread:Landroid/os/HandlerThread;

.field private static mCarLocationEventHandler:Landroid/os/Handler;

.field private static mCarLocationHandlerThread:Landroid/os/HandlerThread;


# instance fields
.field private mConnectionRetryCount:I

.field private final mConnectionRetryFailedRunnable:Ljava/lang/Runnable;

.field private final mConnectionRetryRunnable:Ljava/lang/Runnable;

.field private mConnectionState:I

.field private final mConstructionStack:Ljava/lang/Exception;

.field private final mContext:Landroid/content/Context;

.field private final mEventHandler:Landroid/os/Handler;

.field private final mFeatures:Landroid/car/CarFeatures;

.field private final mLock:Ljava/lang/Object;

.field private final mMainThreadEventHandler:Landroid/os/Handler;

.field private mService:Landroid/car/ICar;

.field private mServiceBound:Z

.field private final mServiceConnectionListener:Landroid/content/ServiceConnection;

.field private final mServiceConnectionListenerClient:Landroid/content/ServiceConnection;

.field private final mServiceMap:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Landroid/car/CarManagerBase;",
            ">;"
        }
    .end annotation
.end field

.field private final mStatusChangeCallback:Landroid/car/Car$CarServiceLifecycleListener;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 416
    const/4 v0, 0x0

    sput-object v0, Landroid/car/Car;->mCarLightShowEventHandler:Landroid/os/Handler;

    .line 418
    sput-object v0, Landroid/car/Car;->mCarLightShowHandlerThread:Landroid/os/HandlerThread;

    .line 420
    sput-object v0, Landroid/car/Car;->mCarLocationEventHandler:Landroid/os/Handler;

    .line 422
    sput-object v0, Landroid/car/Car;->mCarLocationHandlerThread:Landroid/os/HandlerThread;

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;Landroid/car/ICar;Landroid/content/ServiceConnection;Landroid/car/Car$CarServiceLifecycleListener;Landroid/os/Handler;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "service"    # Landroid/car/ICar;
    .param p3, "serviceConnectionListener"    # Landroid/content/ServiceConnection;
    .param p4, "statusChangeListener"    # Landroid/car/Car$CarServiceLifecycleListener;
    .param p5, "handler"    # Landroid/os/Handler;

    .line 1360
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 987
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Landroid/car/Car;->mLock:Ljava/lang/Object;

    .line 1000
    new-instance v0, Landroid/car/Car$1;

    invoke-direct {v0, p0}, Landroid/car/Car$1;-><init>(Landroid/car/Car;)V

    iput-object v0, p0, Landroid/car/Car;->mConnectionRetryRunnable:Ljava/lang/Runnable;

    .line 1007
    new-instance v0, Landroid/car/Car$2;

    invoke-direct {v0, p0}, Landroid/car/Car$2;-><init>(Landroid/car/Car;)V

    iput-object v0, p0, Landroid/car/Car;->mConnectionRetryFailedRunnable:Ljava/lang/Runnable;

    .line 1015
    new-instance v0, Landroid/car/Car$3;

    invoke-direct {v0, p0}, Landroid/car/Car$3;-><init>(Landroid/car/Car;)V

    iput-object v0, p0, Landroid/car/Car;->mServiceConnectionListener:Landroid/content/ServiceConnection;

    .line 1068
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Landroid/car/Car;->mServiceMap:Ljava/util/HashMap;

    .line 1076
    new-instance v0, Landroid/car/CarFeatures;

    invoke-direct {v0}, Landroid/car/CarFeatures;-><init>()V

    iput-object v0, p0, Landroid/car/Car;->mFeatures:Landroid/car/CarFeatures;

    .line 1361
    iput-object p1, p0, Landroid/car/Car;->mContext:Landroid/content/Context;

    .line 1362
    invoke-static {p5}, Landroid/car/Car;->determineEventHandler(Landroid/os/Handler;)Landroid/os/Handler;

    move-result-object v0

    iput-object v0, p0, Landroid/car/Car;->mEventHandler:Landroid/os/Handler;

    .line 1363
    invoke-static {v0}, Landroid/car/Car;->determineMainThreadEventHandler(Landroid/os/Handler;)Landroid/os/Handler;

    move-result-object v0

    iput-object v0, p0, Landroid/car/Car;->mMainThreadEventHandler:Landroid/os/Handler;

    .line 1365
    iput-object p2, p0, Landroid/car/Car;->mService:Landroid/car/ICar;

    .line 1366
    if-eqz p2, :cond_0

    .line 1367
    const/4 v0, 0x2

    iput v0, p0, Landroid/car/Car;->mConnectionState:I

    goto :goto_0

    .line 1369
    :cond_0
    const/4 v0, 0x0

    iput v0, p0, Landroid/car/Car;->mConnectionState:I

    .line 1371
    :goto_0
    iput-object p3, p0, Landroid/car/Car;->mServiceConnectionListenerClient:Landroid/content/ServiceConnection;

    .line 1372
    iput-object p4, p0, Landroid/car/Car;->mStatusChangeCallback:Landroid/car/Car$CarServiceLifecycleListener;

    .line 1375
    if-nez p3, :cond_1

    if-nez p4, :cond_1

    .line 1376
    new-instance v0, Ljava/lang/RuntimeException;

    invoke-direct {v0}, Ljava/lang/RuntimeException;-><init>()V

    iput-object v0, p0, Landroid/car/Car;->mConstructionStack:Ljava/lang/Exception;

    goto :goto_1

    .line 1378
    :cond_1
    const/4 v0, 0x0

    iput-object v0, p0, Landroid/car/Car;->mConstructionStack:Ljava/lang/Exception;

    .line 1380
    :goto_1
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/car/ICar;Landroid/os/Handler;)V
    .locals 6
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "service"    # Landroid/car/ICar;
    .param p3, "handler"    # Landroid/os/Handler;

    .line 1387
    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v5, p3

    invoke-direct/range {v0 .. v5}, Landroid/car/Car;-><init>(Landroid/content/Context;Landroid/car/ICar;Landroid/content/ServiceConnection;Landroid/car/Car$CarServiceLifecycleListener;Landroid/os/Handler;)V

    .line 1389
    return-void
.end method

.method static synthetic access$000(Landroid/car/Car;)V
    .locals 0
    .param p0, "x0"    # Landroid/car/Car;

    .line 110
    invoke-direct {p0}, Landroid/car/Car;->startCarService()V

    return-void
.end method

.method static synthetic access$100(Landroid/car/Car;)Landroid/content/ServiceConnection;
    .locals 1
    .param p0, "x0"    # Landroid/car/Car;

    .line 110
    iget-object v0, p0, Landroid/car/Car;->mServiceConnectionListener:Landroid/content/ServiceConnection;

    return-object v0
.end method

.method static synthetic access$200(Landroid/car/Car;)Ljava/lang/Object;
    .locals 1
    .param p0, "x0"    # Landroid/car/Car;

    .line 110
    iget-object v0, p0, Landroid/car/Car;->mLock:Ljava/lang/Object;

    return-object v0
.end method

.method static synthetic access$300(Landroid/car/Car;)Landroid/car/ICar;
    .locals 1
    .param p0, "x0"    # Landroid/car/Car;

    .line 110
    iget-object v0, p0, Landroid/car/Car;->mService:Landroid/car/ICar;

    return-object v0
.end method

.method static synthetic access$302(Landroid/car/Car;Landroid/car/ICar;)Landroid/car/ICar;
    .locals 0
    .param p0, "x0"    # Landroid/car/Car;
    .param p1, "x1"    # Landroid/car/ICar;

    .line 110
    iput-object p1, p0, Landroid/car/Car;->mService:Landroid/car/ICar;

    return-object p1
.end method

.method static synthetic access$400(Landroid/car/Car;)I
    .locals 1
    .param p0, "x0"    # Landroid/car/Car;

    .line 110
    iget v0, p0, Landroid/car/Car;->mConnectionState:I

    return v0
.end method

.method static synthetic access$402(Landroid/car/Car;I)I
    .locals 0
    .param p0, "x0"    # Landroid/car/Car;
    .param p1, "x1"    # I

    .line 110
    iput p1, p0, Landroid/car/Car;->mConnectionState:I

    return p1
.end method

.method static synthetic access$500(Landroid/car/Car;)Landroid/car/Car$CarServiceLifecycleListener;
    .locals 1
    .param p0, "x0"    # Landroid/car/Car;

    .line 110
    iget-object v0, p0, Landroid/car/Car;->mStatusChangeCallback:Landroid/car/Car$CarServiceLifecycleListener;

    return-object v0
.end method

.method static synthetic access$600(Landroid/car/Car;)Landroid/content/ServiceConnection;
    .locals 1
    .param p0, "x0"    # Landroid/car/Car;

    .line 110
    iget-object v0, p0, Landroid/car/Car;->mServiceConnectionListenerClient:Landroid/content/ServiceConnection;

    return-object v0
.end method

.method static synthetic access$700(Landroid/car/Car;)Landroid/car/CarFeatures;
    .locals 1
    .param p0, "x0"    # Landroid/car/Car;

    .line 110
    iget-object v0, p0, Landroid/car/Car;->mFeatures:Landroid/car/CarFeatures;

    return-object v0
.end method

.method static synthetic access$800(Landroid/car/Car;)V
    .locals 0
    .param p0, "x0"    # Landroid/car/Car;

    .line 110
    invoke-direct {p0}, Landroid/car/Car;->handleCarDisconnectLocked()V

    return-void
.end method

.method static synthetic access$900(Landroid/car/Car;)V
    .locals 0
    .param p0, "x0"    # Landroid/car/Car;

    .line 110
    invoke-direct {p0}, Landroid/car/Car;->finishClient()V

    return-void
.end method

.method private static assertNonNullContext(Landroid/content/Context;)V
    .locals 2
    .param p0, "context"    # Landroid/content/Context;

    .line 1339
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1340
    instance-of v0, p0, Landroid/content/ContextWrapper;

    if-eqz v0, :cond_1

    move-object v0, p0

    check-cast v0, Landroid/content/ContextWrapper;

    .line 1341
    invoke-virtual {v0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 1342
    :cond_0
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "ContextWrapper with null base passed as Context, forgot to set base Context?"

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1345
    :cond_1
    :goto_0
    return-void
.end method

.method public static checkCarNotConnectedExceptionFromCarService(Ljava/lang/IllegalStateException;)V
    .locals 2
    .param p0, "e"    # Ljava/lang/IllegalStateException;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/car/CarNotConnectedException;,
            Ljava/lang/IllegalStateException;
        }
    .end annotation

    .line 1985
    invoke-virtual {p0}, Ljava/lang/IllegalStateException;->getMessage()Ljava/lang/String;

    move-result-object v0

    .line 1986
    .local v0, "message":Ljava/lang/String;
    const-string v1, "CarNotConnected"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1987
    new-instance v1, Landroid/car/CarNotConnectedException;

    invoke-direct {v1}, Landroid/car/CarNotConnectedException;-><init>()V

    throw v1

    .line 1989
    :cond_0
    throw p0
.end method

.method private constructCarManager(Ljava/lang/String;Landroid/os/IBinder;)Landroid/car/CarManagerBase;
    .locals 7
    .param p1, "className"    # Ljava/lang/String;
    .param p2, "binder"    # Landroid/os/IBinder;

    .line 1929
    :try_start_0
    iget-object v0, p0, Landroid/car/Car;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    .line 1930
    .local v0, "loader":Ljava/lang/ClassLoader;
    invoke-virtual {v0, p1}, Ljava/lang/ClassLoader;->loadClass(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 1931
    .local v1, "managerClass":Ljava/lang/Class;
    const/4 v2, 0x2

    new-array v3, v2, [Ljava/lang/Class;

    const-class v4, Landroid/car/Car;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    const-class v4, Landroid/os/IBinder;

    const/4 v6, 0x1

    aput-object v4, v3, v6

    invoke-virtual {v1, v3}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v3

    .line 1932
    .local v3, "constructor":Ljava/lang/reflect/Constructor;
    new-array v2, v2, [Ljava/lang/Object;

    aput-object p0, v2, v5

    aput-object p2, v2, v6

    invoke-virtual {v3, v2}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/car/CarManagerBase;
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/NoSuchMethodException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/InstantiationException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1933
    .local v2, "manager":Landroid/car/CarManagerBase;
    return-object v2

    .line 1934
    .end local v0    # "loader":Ljava/lang/ClassLoader;
    .end local v1    # "managerClass":Ljava/lang/Class;
    .end local v2    # "manager":Landroid/car/CarManagerBase;
    .end local v3    # "constructor":Ljava/lang/reflect/Constructor;
    :catch_0
    move-exception v0

    .line 1936
    .local v0, "e":Ljava/lang/ReflectiveOperationException;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Cannot construct CarManager, class:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "CAR.L"

    invoke-static {v2, v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1937
    const/4 v1, 0x0

    return-object v1
.end method

.method public static createCar(Landroid/content/Context;)Landroid/car/Car;
    .locals 1
    .param p0, "context"    # Landroid/content/Context;

    .line 1140
    const/4 v0, 0x0

    check-cast v0, Landroid/os/Handler;

    invoke-static {p0, v0}, Landroid/car/Car;->createCar(Landroid/content/Context;Landroid/os/Handler;)Landroid/car/Car;

    move-result-object v0

    return-object v0
.end method

.method public static createCar(Landroid/content/Context;Landroid/content/ServiceConnection;)Landroid/car/Car;
    .locals 1
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "serviceConnectionListener"    # Landroid/content/ServiceConnection;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1125
    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/car/Car;->createCar(Landroid/content/Context;Landroid/content/ServiceConnection;Landroid/os/Handler;)Landroid/car/Car;

    move-result-object v0

    return-object v0
.end method

.method public static createCar(Landroid/content/Context;Landroid/content/ServiceConnection;Landroid/os/Handler;)Landroid/car/Car;
    .locals 9
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "serviceConnectionListener"    # Landroid/content/ServiceConnection;
    .param p2, "handler"    # Landroid/os/Handler;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1098
    invoke-static {p0}, Landroid/car/Car;->assertNonNullContext(Landroid/content/Context;)V

    .line 1099
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const-string v1, "android.hardware.type.automotive"

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 1100
    const-string v0, "CAR.L"

    const-string v2, "FEATURE_AUTOMOTIVE not declared while android.car is used"

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1101
    return-object v1

    .line 1104
    :cond_0
    :try_start_0
    new-instance v0, Landroid/car/Car;

    const/4 v5, 0x0

    const/4 v7, 0x0

    move-object v3, v0

    move-object v4, p0

    move-object v6, p1

    move-object v8, p2

    invoke-direct/range {v3 .. v8}, Landroid/car/Car;-><init>(Landroid/content/Context;Landroid/car/ICar;Landroid/content/ServiceConnection;Landroid/car/Car$CarServiceLifecycleListener;Landroid/os/Handler;)V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 1106
    :catch_0
    move-exception v0

    .line 1109
    return-object v1
.end method

.method public static createCar(Landroid/content/Context;Landroid/os/Handler;)Landroid/car/Car;
    .locals 11
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "handler"    # Landroid/os/Handler;

    .line 1159
    invoke-static {p0}, Landroid/car/Car;->assertNonNullContext(Landroid/content/Context;)V

    .line 1160
    const/4 v0, 0x0

    .line 1161
    .local v0, "car":Landroid/car/Car;
    const/4 v1, 0x0

    .line 1162
    .local v1, "service":Landroid/os/IBinder;
    const/4 v2, 0x0

    .line 1163
    .local v2, "started":Z
    const/4 v3, 0x0

    .line 1165
    .local v3, "retryCount":I
    :goto_0
    const-string v4, "car_service"

    invoke-static {v4}, Landroid/os/ServiceManager;->getService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v1

    .line 1166
    if-nez v0, :cond_0

    .line 1168
    new-instance v10, Landroid/car/Car;

    invoke-static {v1}, Landroid/car/ICar$Stub;->asInterface(Landroid/os/IBinder;)Landroid/car/ICar;

    move-result-object v6

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v4, v10

    move-object v5, p0

    move-object v9, p1

    invoke-direct/range {v4 .. v9}, Landroid/car/Car;-><init>(Landroid/content/Context;Landroid/car/ICar;Landroid/content/ServiceConnection;Landroid/car/Car$CarServiceLifecycleListener;Landroid/os/Handler;)V

    move-object v0, v10

    .line 1171
    :cond_0
    const-wide/16 v4, 0x32

    if-eqz v1, :cond_3

    .line 1172
    if-nez v2, :cond_1

    .line 1174
    invoke-direct {v0}, Landroid/car/Car;->startCarService()V

    .line 1175
    return-object v0

    .line 1200
    :cond_1
    monitor-enter v0

    .line 1201
    :try_start_0
    iget-object v6, v0, Landroid/car/Car;->mService:Landroid/car/ICar;

    if-nez v6, :cond_2

    .line 1202
    invoke-static {v1}, Landroid/car/ICar$Stub;->asInterface(Landroid/os/IBinder;)Landroid/car/ICar;

    move-result-object v6

    iput-object v6, v0, Landroid/car/Car;->mService:Landroid/car/ICar;

    .line 1203
    const-string v6, "CAR.L"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v8, "waited for car_service (ms):"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    int-to-long v8, v3

    mul-long/2addr v8, v4

    invoke-virtual {v7, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/RuntimeException;

    invoke-direct {v5}, Ljava/lang/RuntimeException;-><init>()V

    invoke-static {v6, v4, v5}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1208
    :cond_2
    const/4 v4, 0x2

    iput v4, v0, Landroid/car/Car;->mConnectionState:I

    .line 1209
    monitor-exit v0

    .line 1210
    return-object v0

    .line 1209
    :catchall_0
    move-exception v4

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v4

    .line 1179
    :cond_3
    if-nez v2, :cond_4

    .line 1180
    invoke-direct {v0}, Landroid/car/Car;->startCarService()V

    .line 1181
    const/4 v2, 0x1

    .line 1183
    :cond_4
    add-int/lit8 v3, v3, 0x1

    .line 1184
    int-to-long v6, v3

    const-wide/16 v8, 0x64

    cmp-long v6, v6, v8

    const/4 v7, 0x0

    if-lez v6, :cond_5

    .line 1185
    new-instance v4, Ljava/lang/RuntimeException;

    invoke-direct {v4}, Ljava/lang/RuntimeException;-><init>()V

    const-string v5, "CAR.L"

    const-string v6, "cannot get car_service, waited for car service (ms):5000"

    invoke-static {v5, v6, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1189
    return-object v7

    .line 1192
    :cond_5
    :try_start_1
    invoke-static {v4, v5}, Ljava/lang/Thread;->sleep(J)V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0

    .line 1197
    goto :goto_0

    .line 1193
    :catch_0
    move-exception v4

    .line 1194
    .local v4, "e":Ljava/lang/InterruptedException;
    new-instance v5, Ljava/lang/RuntimeException;

    invoke-direct {v5}, Ljava/lang/RuntimeException;-><init>()V

    const-string v6, "CAR.L"

    const-string/jumbo v8, "interrupted while waiting for car_service"

    invoke-static {v6, v8, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1196
    return-object v7
.end method

.method public static createCar(Landroid/content/Context;Landroid/os/Handler;JLandroid/car/Car$CarServiceLifecycleListener;)Landroid/car/Car;
    .locals 20
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "handler"    # Landroid/os/Handler;
    .param p2, "waitTimeoutMs"    # J
    .param p4, "statusChangeListener"    # Landroid/car/Car$CarServiceLifecycleListener;

    .line 1257
    move-wide/from16 v1, p2

    invoke-static/range {p0 .. p0}, Landroid/car/Car;->assertNonNullContext(Landroid/content/Context;)V

    .line 1258
    invoke-static/range {p4 .. p4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1259
    const/4 v0, 0x0

    .line 1260
    .local v0, "car":Landroid/car/Car;
    const/4 v3, 0x0

    .line 1261
    .local v3, "service":Landroid/os/IBinder;
    const/4 v4, 0x0

    .line 1262
    .local v4, "started":Z
    const/4 v5, 0x0

    .line 1263
    .local v5, "retryCount":I
    const-wide/16 v6, 0x0

    .line 1264
    .local v6, "maxRetryCount":J
    const-wide/16 v8, 0x0

    cmp-long v10, v1, v8

    const-wide/16 v11, 0x32

    if-lez v10, :cond_0

    .line 1265
    div-long v6, v1, v11

    .line 1267
    cmp-long v10, v6, v8

    if-nez v10, :cond_0

    .line 1268
    const-wide/16 v6, 0x1

    .line 1271
    :cond_0
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v10

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v13

    if-ne v10, v13, :cond_1

    const/4 v10, 0x1

    goto :goto_0

    :cond_1
    const/4 v10, 0x0

    .line 1273
    .local v10, "isMainThread":Z
    :goto_0
    const-string v13, "car_service"

    invoke-static {v13}, Landroid/os/ServiceManager;->getService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v3

    .line 1274
    if-nez v0, :cond_2

    .line 1276
    new-instance v19, Landroid/car/Car;

    invoke-static {v3}, Landroid/car/ICar$Stub;->asInterface(Landroid/os/IBinder;)Landroid/car/ICar;

    move-result-object v15

    const/16 v16, 0x0

    move-object/from16 v13, v19

    move-object/from16 v14, p0

    move-object/from16 v17, p4

    move-object/from16 v18, p1

    invoke-direct/range {v13 .. v18}, Landroid/car/Car;-><init>(Landroid/content/Context;Landroid/car/ICar;Landroid/content/ServiceConnection;Landroid/car/Car$CarServiceLifecycleListener;Landroid/os/Handler;)V

    move-object/from16 v0, v19

    move-object v13, v0

    goto :goto_1

    .line 1274
    :cond_2
    move-object v13, v0

    .line 1279
    .end local v0    # "car":Landroid/car/Car;
    .local v13, "car":Landroid/car/Car;
    :goto_1
    if-eqz v3, :cond_5

    .line 1280
    if-nez v4, :cond_3

    .line 1281
    invoke-direct {v13, v10}, Landroid/car/Car;->dispatchCarReadyToMainThread(Z)V

    .line 1284
    invoke-direct {v13}, Landroid/car/Car;->startCarService()V

    .line 1285
    return-object v13

    .line 1319
    :cond_3
    iget-object v14, v13, Landroid/car/Car;->mLock:Ljava/lang/Object;

    monitor-enter v14

    .line 1320
    :try_start_0
    const-string v0, "CAR.L"

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v9, "waited for car_service (ms):"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-wide v15, v6

    .end local v6    # "maxRetryCount":J
    .local v15, "maxRetryCount":J
    int-to-long v6, v5

    mul-long/2addr v6, v11

    :try_start_1
    invoke-virtual {v8, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/RuntimeException;

    invoke-direct {v7}, Ljava/lang/RuntimeException;-><init>()V

    invoke-static {v0, v6, v7}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1325
    iget-object v0, v13, Landroid/car/Car;->mService:Landroid/car/ICar;

    if-eqz v0, :cond_4

    .line 1326
    monitor-exit v14

    return-object v13

    .line 1331
    :cond_4
    invoke-static {v3}, Landroid/car/ICar$Stub;->asInterface(Landroid/os/IBinder;)Landroid/car/ICar;

    move-result-object v0

    iput-object v0, v13, Landroid/car/Car;->mService:Landroid/car/ICar;

    .line 1332
    const/4 v0, 0x2

    iput v0, v13, Landroid/car/Car;->mConnectionState:I

    .line 1333
    monitor-exit v14
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 1334
    invoke-direct {v13, v10}, Landroid/car/Car;->dispatchCarReadyToMainThread(Z)V

    .line 1335
    return-object v13

    .line 1333
    .end local v15    # "maxRetryCount":J
    .restart local v6    # "maxRetryCount":J
    :catchall_0
    move-exception v0

    move-wide v15, v6

    .end local v6    # "maxRetryCount":J
    .restart local v15    # "maxRetryCount":J
    :goto_2
    :try_start_2
    monitor-exit v14
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw v0

    :catchall_1
    move-exception v0

    goto :goto_2

    .line 1290
    .end local v15    # "maxRetryCount":J
    .restart local v6    # "maxRetryCount":J
    :cond_5
    move-wide v15, v6

    .end local v6    # "maxRetryCount":J
    .restart local v15    # "maxRetryCount":J
    if-nez v4, :cond_6

    .line 1291
    invoke-direct {v13}, Landroid/car/Car;->startCarService()V

    .line 1292
    const/4 v0, 0x1

    move v4, v0

    .line 1294
    :cond_6
    add-int/lit8 v5, v5, 0x1

    .line 1295
    cmp-long v0, v1, v8

    if-gez v0, :cond_7

    int-to-long v6, v5

    const-wide/16 v17, 0x64

    cmp-long v0, v6, v17

    if-ltz v0, :cond_7

    int-to-long v6, v5

    rem-long v6, v6, v17

    cmp-long v0, v6, v8

    if-nez v0, :cond_7

    .line 1298
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "car_service not ready, waited for car service (ms):"

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    int-to-long v6, v5

    mul-long/2addr v6, v11

    invoke-virtual {v0, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v6, Ljava/lang/RuntimeException;

    invoke-direct {v6}, Ljava/lang/RuntimeException;-><init>()V

    const-string v7, "CAR.L"

    invoke-static {v7, v0, v6}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_3

    .line 1301
    :cond_7
    cmp-long v0, v1, v8

    if-ltz v0, :cond_9

    int-to-long v6, v5

    cmp-long v0, v6, v15

    if-lez v0, :cond_9

    .line 1302
    cmp-long v0, v1, v8

    if-lez v0, :cond_8

    .line 1303
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "car_service not ready, waited for car service (ms):"

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v6, Ljava/lang/RuntimeException;

    invoke-direct {v6}, Ljava/lang/RuntimeException;-><init>()V

    const-string v7, "CAR.L"

    invoke-static {v7, v0, v6}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1307
    :cond_8
    return-object v13

    .line 1311
    :cond_9
    :goto_3
    :try_start_3
    invoke-static {v11, v12}, Ljava/lang/Thread;->sleep(J)V
    :try_end_3
    .catch Ljava/lang/InterruptedException; {:try_start_3 .. :try_end_3} :catch_0

    .line 1316
    move-object v0, v13

    move-wide v6, v15

    goto/16 :goto_0

    .line 1312
    :catch_0
    move-exception v0

    move-object v6, v0

    move-object v0, v6

    .line 1313
    .local v0, "e":Ljava/lang/InterruptedException;
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Thread;->interrupt()V

    .line 1314
    new-instance v6, Ljava/lang/RuntimeException;

    invoke-direct {v6}, Ljava/lang/RuntimeException;-><init>()V

    const-string v7, "CAR.L"

    const-string/jumbo v8, "interrupted"

    invoke-static {v7, v8, v6}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1315
    return-object v13
.end method

.method private createCarManagerLocked(Ljava/lang/String;Landroid/os/IBinder;)Landroid/car/CarManagerBase;
    .locals 5
    .param p1, "serviceName"    # Ljava/lang/String;
    .param p2, "binder"    # Landroid/os/IBinder;

    .line 1751
    const/4 v0, 0x0

    .line 1752
    .local v0, "manager":Landroid/car/CarManagerBase;
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v1

    const-string/jumbo v2, "vehicle_map_service"

    sparse-switch v1, :sswitch_data_0

    :cond_0
    goto/16 :goto_0

    :sswitch_0
    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x10

    goto/16 :goto_1

    :sswitch_1
    const-string v1, "configuration"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x17

    goto/16 :goto_1

    :sswitch_2
    const-string/jumbo v1, "trust_enroll"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x19

    goto/16 :goto_1

    :sswitch_3
    const-string v1, "app_focus"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x3

    goto/16 :goto_1

    :sswitch_4
    const-string v1, "car_bugreport"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x1b

    goto/16 :goto_1

    :sswitch_5
    const-string v1, "android.car.input"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x1e

    goto/16 :goto_1

    :sswitch_6
    const-string v1, "cluster_service"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0xe

    goto/16 :goto_1

    :sswitch_7
    const-string v1, "car_watchdog"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x1d

    goto/16 :goto_1

    :sswitch_8
    const-string v1, "car_lightshow"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x24

    goto/16 :goto_1

    :sswitch_9
    const-string/jumbo v1, "uxrestriction"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x15

    goto/16 :goto_1

    :sswitch_a
    const-string v1, "car_user_service"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x1c

    goto/16 :goto_1

    :sswitch_b
    const-string v1, "car_ota"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x18

    goto/16 :goto_1

    :sswitch_c
    const-string/jumbo v1, "setting_yfve"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x28

    goto/16 :goto_1

    :sswitch_d
    const-string/jumbo v1, "vehicle_map_subscriber_service"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x11

    goto/16 :goto_1

    :sswitch_e
    const-string/jumbo v1, "wpc_yfve"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x2a

    goto/16 :goto_1

    :sswitch_f
    const-string/jumbo v1, "power"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0xa

    goto/16 :goto_1

    :sswitch_10
    const-string v1, "cabin"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x7

    goto/16 :goto_1

    :sswitch_11
    const-string v1, "audio"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x0

    goto/16 :goto_1

    :sswitch_12
    const-string/jumbo v1, "info"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x2

    goto/16 :goto_1

    :sswitch_13
    const-string v1, "hvac"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x9

    goto/16 :goto_1

    :sswitch_14
    const-string v1, "car_rsem"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x27

    goto/16 :goto_1

    :sswitch_15
    const-string v1, "car_face"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x23

    goto/16 :goto_1

    :sswitch_16
    const-string/jumbo v1, "light_yfve"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x25

    goto/16 :goto_1

    :sswitch_17
    const-string/jumbo v1, "tpms_yfve"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x29

    goto/16 :goto_1

    :sswitch_18
    const-string/jumbo v1, "storage_monitoring"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x13

    goto/16 :goto_1

    :sswitch_19
    const-string v1, "car_media"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x1a

    goto/16 :goto_1

    :sswitch_1a
    const-string v1, "car_occupant_zone_service"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x5

    goto/16 :goto_1

    :sswitch_1b
    const-string v1, "drivingstate"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x14

    goto/16 :goto_1

    :sswitch_1c
    const-string v1, "driverinfo_yfve"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x21

    goto/16 :goto_1

    :sswitch_1d
    const-string v1, "car-service-test"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0xf

    goto/16 :goto_1

    :sswitch_1e
    const-string v1, "air_yfve"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x1f

    goto/16 :goto_1

    :sswitch_1f
    const-string/jumbo v1, "package"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x4

    goto/16 :goto_1

    :sswitch_20
    const-string/jumbo v1, "vendor_extension"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0xd

    goto/16 :goto_1

    :sswitch_21
    const-string/jumbo v1, "sensor"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    goto/16 :goto_1

    :sswitch_22
    const-string/jumbo v1, "property"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0xc

    goto :goto_1

    :sswitch_23
    const-string v1, "device_yfve"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x20

    goto :goto_1

    :sswitch_24
    const-string v1, "car_location"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x26

    goto :goto_1

    :sswitch_25
    const-string v1, "diagnostic"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x8

    goto :goto_1

    :sswitch_26
    const-string/jumbo v1, "occupant_awareness"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x16

    goto :goto_1

    :sswitch_27
    const-string v1, "energy_yfve"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x22

    goto :goto_1

    :sswitch_28
    const-string v1, "car_navigation_service"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x6

    goto :goto_1

    :sswitch_29
    const-string v1, "car_bluetooth"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x12

    goto :goto_1

    :sswitch_2a
    const-string/jumbo v1, "projection"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0xb

    goto :goto_1

    :goto_0
    const/4 v1, -0x1

    :goto_1
    packed-switch v1, :pswitch_data_0

    .line 1907
    const/4 v1, 0x0

    .local v1, "className":Ljava/lang/String;
    goto/16 :goto_2

    .line 1903
    .end local v1    # "className":Ljava/lang/String;
    :pswitch_0
    new-instance v1, Landroid/car/hardware/wpc/CarWPCYfveManager;

    iget-object v2, p0, Landroid/car/Car;->mEventHandler:Landroid/os/Handler;

    invoke-direct {v1, p0, p2, v2}, Landroid/car/hardware/wpc/CarWPCYfveManager;-><init>(Landroid/car/Car;Landroid/os/IBinder;Landroid/os/Handler;)V

    move-object v0, v1

    .line 1904
    goto/16 :goto_3

    .line 1900
    :pswitch_1
    new-instance v1, Landroid/car/hardware/tpms/CarTPMSYfveManager;

    iget-object v2, p0, Landroid/car/Car;->mEventHandler:Landroid/os/Handler;

    invoke-direct {v1, p0, p2, v2}, Landroid/car/hardware/tpms/CarTPMSYfveManager;-><init>(Landroid/car/Car;Landroid/os/IBinder;Landroid/os/Handler;)V

    move-object v0, v1

    .line 1901
    goto/16 :goto_3

    .line 1897
    :pswitch_2
    new-instance v1, Landroid/car/hardware/setting/CarSettingYfveManager;

    iget-object v2, p0, Landroid/car/Car;->mEventHandler:Landroid/os/Handler;

    invoke-direct {v1, p0, p2, v2}, Landroid/car/hardware/setting/CarSettingYfveManager;-><init>(Landroid/car/Car;Landroid/os/IBinder;Landroid/os/Handler;)V

    move-object v0, v1

    .line 1898
    goto/16 :goto_3

    .line 1894
    :pswitch_3
    new-instance v1, Landroid/car/hardware/rsem/CarRSEMYfveManager;

    iget-object v2, p0, Landroid/car/Car;->mEventHandler:Landroid/os/Handler;

    invoke-direct {v1, p0, p2, v2}, Landroid/car/hardware/rsem/CarRSEMYfveManager;-><init>(Landroid/car/Car;Landroid/os/IBinder;Landroid/os/Handler;)V

    move-object v0, v1

    .line 1895
    goto/16 :goto_3

    .line 1881
    :pswitch_4
    sget-object v1, Landroid/car/Car;->mCarLocationHandlerThread:Landroid/os/HandlerThread;

    if-nez v1, :cond_1

    .line 1882
    new-instance v1, Landroid/os/HandlerThread;

    const-string v2, "CarLocation"

    invoke-direct {v1, v2}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    sput-object v1, Landroid/car/Car;->mCarLocationHandlerThread:Landroid/os/HandlerThread;

    .line 1884
    :cond_1
    sget-object v1, Landroid/car/Car;->mCarLocationHandlerThread:Landroid/os/HandlerThread;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->isAlive()Z

    move-result v1

    if-nez v1, :cond_2

    .line 1885
    sget-object v1, Landroid/car/Car;->mCarLocationHandlerThread:Landroid/os/HandlerThread;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->start()V

    .line 1887
    :cond_2
    sget-object v1, Landroid/car/Car;->mCarLocationEventHandler:Landroid/os/Handler;

    if-nez v1, :cond_3

    .line 1888
    new-instance v1, Landroid/os/Handler;

    sget-object v2, Landroid/car/Car;->mCarLocationHandlerThread:Landroid/os/HandlerThread;

    invoke-virtual {v2}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v1, Landroid/car/Car;->mCarLocationEventHandler:Landroid/os/Handler;

    .line 1890
    :cond_3
    new-instance v1, Landroid/car/hardware/location/CarLocationManager;

    sget-object v2, Landroid/car/Car;->mCarLocationEventHandler:Landroid/os/Handler;

    invoke-direct {v1, p0, p2, v2}, Landroid/car/hardware/location/CarLocationManager;-><init>(Landroid/car/Car;Landroid/os/IBinder;Landroid/os/Handler;)V

    move-object v0, v1

    .line 1892
    goto/16 :goto_3

    .line 1878
    :pswitch_5
    new-instance v1, Landroid/car/hardware/light/CarLightYfveManager;

    iget-object v2, p0, Landroid/car/Car;->mEventHandler:Landroid/os/Handler;

    invoke-direct {v1, p0, p2, v2}, Landroid/car/hardware/light/CarLightYfveManager;-><init>(Landroid/car/Car;Landroid/os/IBinder;Landroid/os/Handler;)V

    move-object v0, v1

    .line 1879
    goto/16 :goto_3

    .line 1865
    :pswitch_6
    sget-object v1, Landroid/car/Car;->mCarLightShowHandlerThread:Landroid/os/HandlerThread;

    if-nez v1, :cond_4

    .line 1866
    new-instance v1, Landroid/os/HandlerThread;

    const-string v2, "CarLightShow"

    invoke-direct {v1, v2}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    sput-object v1, Landroid/car/Car;->mCarLightShowHandlerThread:Landroid/os/HandlerThread;

    .line 1868
    :cond_4
    sget-object v1, Landroid/car/Car;->mCarLightShowHandlerThread:Landroid/os/HandlerThread;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->isAlive()Z

    move-result v1

    if-nez v1, :cond_5

    .line 1869
    sget-object v1, Landroid/car/Car;->mCarLightShowHandlerThread:Landroid/os/HandlerThread;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->start()V

    .line 1871
    :cond_5
    sget-object v1, Landroid/car/Car;->mCarLightShowEventHandler:Landroid/os/Handler;

    if-nez v1, :cond_6

    .line 1872
    new-instance v1, Landroid/os/Handler;

    sget-object v2, Landroid/car/Car;->mCarLightShowHandlerThread:Landroid/os/HandlerThread;

    invoke-virtual {v2}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v1, Landroid/car/Car;->mCarLightShowEventHandler:Landroid/os/Handler;

    .line 1874
    :cond_6
    new-instance v1, Landroid/car/hardware/light/CarLightShowManager;

    sget-object v2, Landroid/car/Car;->mCarLightShowEventHandler:Landroid/os/Handler;

    invoke-direct {v1, p0, p2, v2}, Landroid/car/hardware/light/CarLightShowManager;-><init>(Landroid/car/Car;Landroid/os/IBinder;Landroid/os/Handler;)V

    move-object v0, v1

    .line 1876
    goto/16 :goto_3

    .line 1862
    :pswitch_7
    new-instance v1, Landroid/car/hardware/face/CarFaceManger;

    iget-object v2, p0, Landroid/car/Car;->mEventHandler:Landroid/os/Handler;

    invoke-direct {v1, p0, p2, v2}, Landroid/car/hardware/face/CarFaceManger;-><init>(Landroid/car/Car;Landroid/os/IBinder;Landroid/os/Handler;)V

    move-object v0, v1

    .line 1863
    goto/16 :goto_3

    .line 1859
    :pswitch_8
    new-instance v1, Landroid/car/hardware/energy/CarEnergyYfveManager;

    iget-object v2, p0, Landroid/car/Car;->mEventHandler:Landroid/os/Handler;

    invoke-direct {v1, p0, p2, v2}, Landroid/car/hardware/energy/CarEnergyYfveManager;-><init>(Landroid/car/Car;Landroid/os/IBinder;Landroid/os/Handler;)V

    move-object v0, v1

    .line 1860
    goto/16 :goto_3

    .line 1856
    :pswitch_9
    new-instance v1, Landroid/car/hardware/driverinfo/CarDriverinfoYfveManager;

    iget-object v2, p0, Landroid/car/Car;->mEventHandler:Landroid/os/Handler;

    invoke-direct {v1, p0, p2, v2}, Landroid/car/hardware/driverinfo/CarDriverinfoYfveManager;-><init>(Landroid/car/Car;Landroid/os/IBinder;Landroid/os/Handler;)V

    move-object v0, v1

    .line 1857
    goto/16 :goto_3

    .line 1853
    :pswitch_a
    new-instance v1, Landroid/car/hardware/device/CarDeviceYfveManager;

    iget-object v2, p0, Landroid/car/Car;->mEventHandler:Landroid/os/Handler;

    invoke-direct {v1, p0, p2, v2}, Landroid/car/hardware/device/CarDeviceYfveManager;-><init>(Landroid/car/Car;Landroid/os/IBinder;Landroid/os/Handler;)V

    move-object v0, v1

    .line 1854
    goto/16 :goto_3

    .line 1850
    :pswitch_b
    new-instance v1, Landroid/car/hardware/air/CarAirYfveManager;

    iget-object v2, p0, Landroid/car/Car;->mEventHandler:Landroid/os/Handler;

    invoke-direct {v1, p0, p2, v2}, Landroid/car/hardware/air/CarAirYfveManager;-><init>(Landroid/car/Car;Landroid/os/IBinder;Landroid/os/Handler;)V

    move-object v0, v1

    .line 1851
    goto/16 :goto_3

    .line 1847
    :pswitch_c
    new-instance v1, Landroid/car/input/CarInputManager;

    invoke-direct {v1, p0, p2}, Landroid/car/input/CarInputManager;-><init>(Landroid/car/Car;Landroid/os/IBinder;)V

    move-object v0, v1

    .line 1848
    goto/16 :goto_3

    .line 1844
    :pswitch_d
    new-instance v1, Landroid/car/watchdog/CarWatchdogManager;

    invoke-direct {v1, p0, p2}, Landroid/car/watchdog/CarWatchdogManager;-><init>(Landroid/car/Car;Landroid/os/IBinder;)V

    move-object v0, v1

    .line 1845
    goto/16 :goto_3

    .line 1841
    :pswitch_e
    new-instance v1, Landroid/car/user/CarUserManager;

    invoke-direct {v1, p0, p2}, Landroid/car/user/CarUserManager;-><init>(Landroid/car/Car;Landroid/os/IBinder;)V

    move-object v0, v1

    .line 1842
    goto/16 :goto_3

    .line 1838
    :pswitch_f
    new-instance v1, Landroid/car/CarBugreportManager;

    invoke-direct {v1, p0, p2}, Landroid/car/CarBugreportManager;-><init>(Landroid/car/Car;Landroid/os/IBinder;)V

    move-object v0, v1

    .line 1839
    goto/16 :goto_3

    .line 1835
    :pswitch_10
    new-instance v1, Landroid/car/media/CarMediaManager;

    invoke-direct {v1, p0, p2}, Landroid/car/media/CarMediaManager;-><init>(Landroid/car/Car;Landroid/os/IBinder;)V

    move-object v0, v1

    .line 1836
    goto/16 :goto_3

    .line 1832
    :pswitch_11
    new-instance v1, Landroid/car/trust/CarTrustAgentEnrollmentManager;

    invoke-direct {v1, p0, p2}, Landroid/car/trust/CarTrustAgentEnrollmentManager;-><init>(Landroid/car/Car;Landroid/os/IBinder;)V

    move-object v0, v1

    .line 1833
    goto/16 :goto_3

    .line 1829
    :pswitch_12
    new-instance v1, Landroid/car/ota/CarOTAManager;

    iget-object v2, p0, Landroid/car/Car;->mContext:Landroid/content/Context;

    iget-object v3, p0, Landroid/car/Car;->mEventHandler:Landroid/os/Handler;

    invoke-direct {v1, p0, p2, v2, v3}, Landroid/car/ota/CarOTAManager;-><init>(Landroid/car/Car;Landroid/os/IBinder;Landroid/content/Context;Landroid/os/Handler;)V

    move-object v0, v1

    .line 1830
    goto/16 :goto_3

    .line 1826
    :pswitch_13
    new-instance v1, Landroid/car/settings/CarConfigurationManager;

    invoke-direct {v1, p0, p2}, Landroid/car/settings/CarConfigurationManager;-><init>(Landroid/car/Car;Landroid/os/IBinder;)V

    move-object v0, v1

    .line 1827
    goto/16 :goto_3

    .line 1823
    :pswitch_14
    new-instance v1, Landroid/car/occupantawareness/OccupantAwarenessManager;

    invoke-direct {v1, p0, p2}, Landroid/car/occupantawareness/OccupantAwarenessManager;-><init>(Landroid/car/Car;Landroid/os/IBinder;)V

    move-object v0, v1

    .line 1824
    goto/16 :goto_3

    .line 1820
    :pswitch_15
    new-instance v1, Landroid/car/drivingstate/CarUxRestrictionsManager;

    invoke-direct {v1, p0, p2}, Landroid/car/drivingstate/CarUxRestrictionsManager;-><init>(Landroid/car/Car;Landroid/os/IBinder;)V

    move-object v0, v1

    .line 1821
    goto/16 :goto_3

    .line 1817
    :pswitch_16
    new-instance v1, Landroid/car/drivingstate/CarDrivingStateManager;

    invoke-direct {v1, p0, p2}, Landroid/car/drivingstate/CarDrivingStateManager;-><init>(Landroid/car/Car;Landroid/os/IBinder;)V

    move-object v0, v1

    .line 1818
    goto/16 :goto_3

    .line 1814
    :pswitch_17
    new-instance v1, Landroid/car/storagemonitoring/CarStorageMonitoringManager;

    invoke-direct {v1, p0, p2}, Landroid/car/storagemonitoring/CarStorageMonitoringManager;-><init>(Landroid/car/Car;Landroid/os/IBinder;)V

    move-object v0, v1

    .line 1815
    goto/16 :goto_3

    .line 1811
    :pswitch_18
    new-instance v1, Landroid/car/CarBluetoothManager;

    invoke-direct {v1, p0, p2}, Landroid/car/CarBluetoothManager;-><init>(Landroid/car/Car;Landroid/os/IBinder;)V

    move-object v0, v1

    .line 1812
    goto/16 :goto_3

    .line 1807
    :pswitch_19
    nop

    .line 1808
    invoke-virtual {p0, v2}, Landroid/car/Car;->getCarManager(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/car/vms/VmsClientManager;

    .line 1807
    invoke-static {p0, v1}, Landroid/car/vms/VmsSubscriberManager;->wrap(Landroid/car/Car;Landroid/car/vms/VmsClientManager;)Landroid/car/vms/VmsSubscriberManager;

    move-result-object v0

    .line 1809
    goto/16 :goto_3

    .line 1804
    :pswitch_1a
    new-instance v1, Landroid/car/vms/VmsClientManager;

    invoke-direct {v1, p0, p2}, Landroid/car/vms/VmsClientManager;-><init>(Landroid/car/Car;Landroid/os/IBinder;)V

    move-object v0, v1

    .line 1805
    goto/16 :goto_3

    .line 1801
    :pswitch_1b
    new-instance v1, Landroid/car/test/CarTestManagerBinderWrapper;

    invoke-direct {v1, p0, p2}, Landroid/car/test/CarTestManagerBinderWrapper;-><init>(Landroid/car/Car;Landroid/os/IBinder;)V

    move-object v0, v1

    .line 1802
    goto/16 :goto_3

    .line 1796
    :pswitch_1c
    new-instance v1, Landroid/car/cluster/CarInstrumentClusterManager;

    invoke-direct {v1, p0, p2}, Landroid/car/cluster/CarInstrumentClusterManager;-><init>(Landroid/car/Car;Landroid/os/IBinder;)V

    move-object v0, v1

    .line 1797
    goto/16 :goto_3

    .line 1793
    :pswitch_1d
    new-instance v1, Landroid/car/hardware/CarVendorExtensionManager;

    invoke-direct {v1, p0, p2}, Landroid/car/hardware/CarVendorExtensionManager;-><init>(Landroid/car/Car;Landroid/os/IBinder;)V

    move-object v0, v1

    .line 1794
    goto/16 :goto_3

    .line 1790
    :pswitch_1e
    new-instance v1, Landroid/car/hardware/property/CarPropertyManager;

    invoke-static {p2}, Landroid/car/hardware/property/ICarProperty$Stub;->asInterface(Landroid/os/IBinder;)Landroid/car/hardware/property/ICarProperty;

    move-result-object v2

    invoke-direct {v1, p0, v2}, Landroid/car/hardware/property/CarPropertyManager;-><init>(Landroid/car/Car;Landroid/car/hardware/property/ICarProperty;)V

    move-object v0, v1

    .line 1791
    goto/16 :goto_3

    .line 1787
    :pswitch_1f
    new-instance v1, Landroid/car/CarProjectionManager;

    invoke-direct {v1, p0, p2}, Landroid/car/CarProjectionManager;-><init>(Landroid/car/Car;Landroid/os/IBinder;)V

    move-object v0, v1

    .line 1788
    goto/16 :goto_3

    .line 1784
    :pswitch_20
    new-instance v1, Landroid/car/hardware/power/CarPowerManager;

    invoke-direct {v1, p0, p2}, Landroid/car/hardware/power/CarPowerManager;-><init>(Landroid/car/Car;Landroid/os/IBinder;)V

    move-object v0, v1

    .line 1785
    goto/16 :goto_3

    .line 1781
    :pswitch_21
    new-instance v1, Landroid/car/hardware/hvac/CarHvacManager;

    iget-object v2, p0, Landroid/car/Car;->mContext:Landroid/content/Context;

    iget-object v3, p0, Landroid/car/Car;->mEventHandler:Landroid/os/Handler;

    invoke-direct {v1, p0, p2, v2, v3}, Landroid/car/hardware/hvac/CarHvacManager;-><init>(Landroid/car/Car;Landroid/os/IBinder;Landroid/content/Context;Landroid/os/Handler;)V

    move-object v0, v1

    .line 1782
    goto/16 :goto_3

    .line 1778
    :pswitch_22
    new-instance v1, Landroid/car/diagnostic/CarDiagnosticManager;

    invoke-direct {v1, p0, p2}, Landroid/car/diagnostic/CarDiagnosticManager;-><init>(Landroid/car/Car;Landroid/os/IBinder;)V

    move-object v0, v1

    .line 1779
    goto/16 :goto_3

    .line 1775
    :pswitch_23
    new-instance v1, Landroid/car/hardware/cabin/CarCabinManager;

    iget-object v2, p0, Landroid/car/Car;->mContext:Landroid/content/Context;

    iget-object v3, p0, Landroid/car/Car;->mEventHandler:Landroid/os/Handler;

    invoke-direct {v1, p0, p2, v2, v3}, Landroid/car/hardware/cabin/CarCabinManager;-><init>(Landroid/car/Car;Landroid/os/IBinder;Landroid/content/Context;Landroid/os/Handler;)V

    move-object v0, v1

    .line 1776
    goto/16 :goto_3

    .line 1772
    :pswitch_24
    new-instance v1, Landroid/car/navigation/CarNavigationStatusManager;

    invoke-direct {v1, p0, p2}, Landroid/car/navigation/CarNavigationStatusManager;-><init>(Landroid/car/Car;Landroid/os/IBinder;)V

    move-object v0, v1

    .line 1773
    goto :goto_3

    .line 1769
    :pswitch_25
    new-instance v1, Landroid/car/CarOccupantZoneManager;

    invoke-direct {v1, p0, p2}, Landroid/car/CarOccupantZoneManager;-><init>(Landroid/car/Car;Landroid/os/IBinder;)V

    move-object v0, v1

    .line 1770
    goto :goto_3

    .line 1766
    :pswitch_26
    new-instance v1, Landroid/car/content/pm/CarPackageManager;

    invoke-direct {v1, p0, p2}, Landroid/car/content/pm/CarPackageManager;-><init>(Landroid/car/Car;Landroid/os/IBinder;)V

    move-object v0, v1

    .line 1767
    goto :goto_3

    .line 1763
    :pswitch_27
    new-instance v1, Landroid/car/CarAppFocusManager;

    invoke-direct {v1, p0, p2}, Landroid/car/CarAppFocusManager;-><init>(Landroid/car/Car;Landroid/os/IBinder;)V

    move-object v0, v1

    .line 1764
    goto :goto_3

    .line 1760
    :pswitch_28
    new-instance v1, Landroid/car/CarInfoManager;

    invoke-direct {v1, p0, p2}, Landroid/car/CarInfoManager;-><init>(Landroid/car/Car;Landroid/os/IBinder;)V

    move-object v0, v1

    .line 1761
    goto :goto_3

    .line 1757
    :pswitch_29
    new-instance v1, Landroid/car/hardware/CarSensorManager;

    iget-object v2, p0, Landroid/car/Car;->mContext:Landroid/content/Context;

    iget-object v3, p0, Landroid/car/Car;->mEventHandler:Landroid/os/Handler;

    invoke-direct {v1, p0, p2, v2, v3}, Landroid/car/hardware/CarSensorManager;-><init>(Landroid/car/Car;Landroid/os/IBinder;Landroid/content/Context;Landroid/os/Handler;)V

    move-object v0, v1

    .line 1758
    goto :goto_3

    .line 1754
    :pswitch_2a
    new-instance v1, Landroid/car/media/CarAudioManager;

    invoke-direct {v1, p0, p2}, Landroid/car/media/CarAudioManager;-><init>(Landroid/car/Car;Landroid/os/IBinder;)V

    move-object v0, v1

    .line 1755
    goto :goto_3

    .line 1909
    .restart local v1    # "className":Ljava/lang/String;
    :goto_2
    const/4 v2, 0x0

    :try_start_0
    iget-object v3, p0, Landroid/car/Car;->mService:Landroid/car/ICar;

    invoke-interface {v3, p1}, Landroid/car/ICar;->getCarManagerClassForFeature(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    move-object v1, v3

    .line 1913
    nop

    .line 1914
    if-nez v1, :cond_7

    .line 1915
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Cannot construct CarManager for service:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " : no class defined"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "CAR.L"

    invoke-static {v4, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1917
    return-object v2

    .line 1919
    :cond_7
    invoke-direct {p0, v1, p2}, Landroid/car/Car;->constructCarManager(Ljava/lang/String;Landroid/os/IBinder;)Landroid/car/CarManagerBase;

    move-result-object v0

    .line 1922
    .end local v1    # "className":Ljava/lang/String;
    :goto_3
    return-object v0

    .line 1910
    .restart local v1    # "className":Ljava/lang/String;
    :catch_0
    move-exception v3

    .line 1911
    .local v3, "e":Landroid/os/RemoteException;
    invoke-virtual {p0, v3}, Landroid/car/Car;->handleRemoteExceptionFromCarService(Landroid/os/RemoteException;)V

    .line 1912
    return-object v2

    :sswitch_data_0
    .sparse-switch
        -0x756b35b1 -> :sswitch_2a
        -0x6e917bfd -> :sswitch_29
        -0x6e7fee2b -> :sswitch_28
        -0x6c61962d -> :sswitch_27
        -0x5d57624d -> :sswitch_26
        -0x5c432459 -> :sswitch_25
        -0x5c3c2040 -> :sswitch_24
        -0x5bf4513b -> :sswitch_23
        -0x3b32222b -> :sswitch_22
        -0x35ffac46 -> :sswitch_21
        -0x341b3df8 -> :sswitch_20
        -0x301acbba -> :sswitch_1f
        -0x2943f3af -> :sswitch_1e
        -0x23f279fd -> :sswitch_1d
        -0x218c4bbb -> :sswitch_1c
        -0x1a8272d6 -> :sswitch_1b
        -0x185b51c7 -> :sswitch_1a
        -0x1664dc47 -> :sswitch_19
        -0xf701374 -> :sswitch_18
        -0xec24087 -> :sswitch_17
        -0xc6c2ffb -> :sswitch_16
        -0xbc2c18 -> :sswitch_15
        -0xb673cc -> :sswitch_14
        0x310db0 -> :sswitch_13
        0x3164ae -> :sswitch_12
        0x58d9bd6 -> :sswitch_11
        0x5a0abe9 -> :sswitch_10
        0x65e8905 -> :sswitch_f
        0x1cc8d4f1 -> :sswitch_e
        0x1d05dc14 -> :sswitch_d
        0x1ed0ab0b -> :sswitch_c
        0x21025431 -> :sswitch_b
        0x3022a0cc -> :sswitch_a
        0x401b9149 -> :sswitch_9
        0x45005668 -> :sswitch_8
        0x52f29a18 -> :sswitch_7
        0x6201e570 -> :sswitch_6
        0x62822071 -> :sswitch_5
        0x691dedfd -> :sswitch_4
        0x6d19553a -> :sswitch_3
        0x70ba7c6d -> :sswitch_2
        0x733374f6 -> :sswitch_1
        0x77ee823f -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2a
        :pswitch_29
        :pswitch_28
        :pswitch_27
        :pswitch_26
        :pswitch_25
        :pswitch_24
        :pswitch_23
        :pswitch_22
        :pswitch_21
        :pswitch_20
        :pswitch_1f
        :pswitch_1e
        :pswitch_1d
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static determineEventHandler(Landroid/os/Handler;)Landroid/os/Handler;
    .locals 2
    .param p0, "handler"    # Landroid/os/Handler;

    .line 1397
    if-nez p0, :cond_0

    .line 1398
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    .line 1399
    .local v0, "looper":Landroid/os/Looper;
    new-instance v1, Landroid/os/Handler;

    invoke-direct {v1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    move-object p0, v1

    .line 1401
    .end local v0    # "looper":Landroid/os/Looper;
    :cond_0
    return-object p0
.end method

.method private static determineMainThreadEventHandler(Landroid/os/Handler;)Landroid/os/Handler;
    .locals 2
    .param p0, "eventHandler"    # Landroid/os/Handler;

    .line 1392
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    .line 1393
    .local v0, "mainLooper":Landroid/os/Looper;
    invoke-virtual {p0}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v1

    if-ne v1, v0, :cond_0

    move-object v1, p0

    goto :goto_0

    :cond_0
    new-instance v1, Landroid/os/Handler;

    invoke-direct {v1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    :goto_0
    return-object v1
.end method

.method private dispatchCarReadyToMainThread(Z)V
    .locals 2
    .param p1, "isMainThread"    # Z

    .line 1348
    if-eqz p1, :cond_0

    .line 1349
    iget-object v0, p0, Landroid/car/Car;->mStatusChangeCallback:Landroid/car/Car$CarServiceLifecycleListener;

    const/4 v1, 0x1

    invoke-interface {v0, p0, v1}, Landroid/car/Car$CarServiceLifecycleListener;->onLifecycleChanged(Landroid/car/Car;Z)V

    goto :goto_0

    .line 1352
    :cond_0
    iget-object v0, p0, Landroid/car/Car;->mMainThreadEventHandler:Landroid/os/Handler;

    new-instance v1, Landroid/car/-$$Lambda$Car$Y2U0t8cCv-IWFLzW1mxSSFa_QVc;

    invoke-direct {v1, p0}, Landroid/car/-$$Lambda$Car$Y2U0t8cCv-IWFLzW1mxSSFa_QVc;-><init>(Landroid/car/Car;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1355
    :goto_0
    return-void
.end method

.method private finishClient()V
    .locals 3

    .line 1697
    iget-object v0, p0, Landroid/car/Car;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_3

    .line 1700
    instance-of v1, v0, Landroid/app/Activity;

    if-eqz v1, :cond_1

    .line 1701
    check-cast v0, Landroid/app/Activity;

    .line 1702
    .local v0, "activity":Landroid/app/Activity;
    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v1

    if-nez v1, :cond_0

    .line 1703
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Car service crashed, client not handling it, finish Activity, created from "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Landroid/car/Car;->mConstructionStack:Ljava/lang/Exception;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "CAR.L"

    invoke-static {v2, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1706
    invoke-virtual {v0}, Landroid/app/Activity;->finish()V

    .line 1708
    :cond_0
    return-void

    .line 1709
    .end local v0    # "activity":Landroid/app/Activity;
    :cond_1
    instance-of v1, v0, Landroid/app/Service;

    if-eqz v1, :cond_2

    .line 1710
    check-cast v0, Landroid/app/Service;

    .line 1711
    .local v0, "service":Landroid/app/Service;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Landroid/app/Service;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ","

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Landroid/car/Car;->killClient(Ljava/lang/String;)V

    .line 1712
    .end local v0    # "service":Landroid/app/Service;
    goto :goto_0

    .line 1713
    :cond_2
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Landroid/car/Car;->killClient(Ljava/lang/String;)V

    .line 1715
    :goto_0
    return-void

    .line 1698
    :cond_3
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Car service has crashed, null Context"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private handleCarDisconnectLocked()V
    .locals 2

    .line 1424
    iget v0, p0, Landroid/car/Car;->mConnectionState:I

    if-nez v0, :cond_0

    .line 1426
    return-void

    .line 1428
    :cond_0
    iget-object v0, p0, Landroid/car/Car;->mEventHandler:Landroid/os/Handler;

    iget-object v1, p0, Landroid/car/Car;->mConnectionRetryRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1429
    iget-object v0, p0, Landroid/car/Car;->mMainThreadEventHandler:Landroid/os/Handler;

    iget-object v1, p0, Landroid/car/Car;->mConnectionRetryFailedRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1430
    const/4 v0, 0x0

    iput v0, p0, Landroid/car/Car;->mConnectionRetryCount:I

    .line 1431
    invoke-direct {p0}, Landroid/car/Car;->tearDownCarManagersLocked()V

    .line 1432
    const/4 v1, 0x0

    iput-object v1, p0, Landroid/car/Car;->mService:Landroid/car/ICar;

    .line 1433
    iput v0, p0, Landroid/car/Car;->mConnectionState:I

    .line 1434
    return-void
.end method

.method public static handleRemoteExceptionFromCarService(Landroid/app/Service;Landroid/os/RemoteException;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0
    .param p0, "service"    # Landroid/app/Service;
    .param p1, "e"    # Landroid/os/RemoteException;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Landroid/app/Service;",
            "Landroid/os/RemoteException;",
            "TT;)TT;"
        }
    .end annotation

    .line 1729
    .local p2, "returnValue":Ljava/lang/Object;, "TT;"
    invoke-static {p0, p1}, Landroid/car/Car;->handleRemoteExceptionFromCarService(Landroid/app/Service;Landroid/os/RemoteException;)V

    .line 1730
    return-object p2
.end method

.method public static handleRemoteExceptionFromCarService(Landroid/app/Service;Landroid/os/RemoteException;)V
    .locals 4
    .param p0, "service"    # Landroid/app/Service;
    .param p1, "e"    # Landroid/os/RemoteException;

    .line 1735
    instance-of v0, p1, Landroid/os/TransactionTooLargeException;

    const-string v1, ","

    const-string v2, "CAR.L"

    if-nez v0, :cond_0

    .line 1742
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Car service has crashed, client:"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1743
    invoke-virtual {p0}, Landroid/app/Service;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1744
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1742
    invoke-static {v2, v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1745
    invoke-virtual {p0}, Landroid/app/Service;->stopSelf()V

    .line 1747
    return-void

    .line 1736
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Car service threw TransactionTooLargeException, client:"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1737
    invoke-virtual {p0}, Landroid/app/Service;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1738
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1736
    invoke-static {v2, v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1739
    new-instance v0, Landroid/car/CarTransactionException;

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    .line 1740
    invoke-virtual {p0}, Landroid/app/Service;->getPackageName()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    const/4 v2, 0x1

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    const-string v2, "Car service threw TransactionTooLargeException, client: %s, %s"

    invoke-direct {v0, p1, v2, v1}, Landroid/car/CarTransactionException;-><init>(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    throw v0
.end method

.method public static hideCarNotConnectedExceptionFromCarService(Ljava/lang/IllegalStateException;)V
    .locals 2
    .param p0, "e"    # Ljava/lang/IllegalStateException;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalStateException;
        }
    .end annotation

    .line 1996
    invoke-virtual {p0}, Ljava/lang/IllegalStateException;->getMessage()Ljava/lang/String;

    move-result-object v0

    .line 1997
    .local v0, "message":Ljava/lang/String;
    const-string v1, "CarNotConnected"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1998
    return-void

    .line 2000
    :cond_0
    throw p0
.end method

.method private killClient(Ljava/lang/String;)V
    .locals 3
    .param p1, "clientInfo"    # Ljava/lang/String;

    .line 1718
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "**Car service has crashed. Client("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ") is not handling it. Client should use Car.createCar(..., CarServiceLifecycleListener, ...) to handle it properly. Check pritned callstack to check where other version of Car.createCar() was called. Killing the client process**"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Landroid/car/Car;->mConstructionStack:Ljava/lang/Exception;

    const-string v2, "CAR.L"

    invoke-static {v2, v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1723
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v0

    invoke-static {v0}, Landroid/os/Process;->killProcess(I)V

    .line 1724
    return-void
.end method

.method private startCarService()V
    .locals 7

    .line 1942
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 1943
    .local v0, "intent":Landroid/content/Intent;
    const-string v1, "com.android.car"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 1944
    const-string v1, "android.car.ICar"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 1945
    iget-object v1, p0, Landroid/car/Car;->mContext:Landroid/content/Context;

    iget-object v2, p0, Landroid/car/Car;->mServiceConnectionListener:Landroid/content/ServiceConnection;

    sget-object v3, Landroid/os/UserHandle;->CURRENT_OR_SELF:Landroid/os/UserHandle;

    const/4 v4, 0x1

    invoke-virtual {v1, v0, v2, v4, v3}, Landroid/content/Context;->bindServiceAsUser(Landroid/content/Intent;Landroid/content/ServiceConnection;ILandroid/os/UserHandle;)Z

    move-result v1

    .line 1947
    .local v1, "bound":Z
    iget-object v2, p0, Landroid/car/Car;->mLock:Ljava/lang/Object;

    monitor-enter v2

    .line 1948
    if-nez v1, :cond_1

    .line 1949
    :try_start_0
    iget v3, p0, Landroid/car/Car;->mConnectionRetryCount:I

    add-int/2addr v3, v4

    iput v3, p0, Landroid/car/Car;->mConnectionRetryCount:I

    .line 1950
    int-to-long v3, v3

    const-wide/16 v5, 0x14

    cmp-long v3, v3, v5

    if-lez v3, :cond_0

    .line 1951
    const-string v3, "CAR.L"

    const-string v4, "cannot bind to car service after max retry"

    invoke-static {v3, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1952
    iget-object v3, p0, Landroid/car/Car;->mMainThreadEventHandler:Landroid/os/Handler;

    iget-object v4, p0, Landroid/car/Car;->mConnectionRetryFailedRunnable:Ljava/lang/Runnable;

    invoke-virtual {v3, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_0

    .line 1954
    :cond_0
    iget-object v3, p0, Landroid/car/Car;->mEventHandler:Landroid/os/Handler;

    iget-object v4, p0, Landroid/car/Car;->mConnectionRetryRunnable:Ljava/lang/Runnable;

    const-wide/16 v5, 0x1f4

    invoke-virtual {v3, v4, v5, v6}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_0

    .line 1958
    :cond_1
    iget-object v3, p0, Landroid/car/Car;->mEventHandler:Landroid/os/Handler;

    iget-object v5, p0, Landroid/car/Car;->mConnectionRetryRunnable:Ljava/lang/Runnable;

    invoke-virtual {v3, v5}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1959
    iget-object v3, p0, Landroid/car/Car;->mMainThreadEventHandler:Landroid/os/Handler;

    iget-object v5, p0, Landroid/car/Car;->mConnectionRetryFailedRunnable:Ljava/lang/Runnable;

    invoke-virtual {v3, v5}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1960
    const/4 v3, 0x0

    iput v3, p0, Landroid/car/Car;->mConnectionRetryCount:I

    .line 1961
    iput-boolean v4, p0, Landroid/car/Car;->mServiceBound:Z

    .line 1963
    :goto_0
    monitor-exit v2

    .line 1964
    return-void

    .line 1963
    :catchall_0
    move-exception v3

    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v3
.end method

.method private tearDownCarManagersLocked()V
    .locals 2

    .line 1968
    iget-object v0, p0, Landroid/car/Car;->mServiceMap:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/car/CarManagerBase;

    .line 1969
    .local v1, "manager":Landroid/car/CarManagerBase;
    invoke-virtual {v1}, Landroid/car/CarManagerBase;->onCarDisconnected()V

    .line 1970
    .end local v1    # "manager":Landroid/car/CarManagerBase;
    goto :goto_0

    .line 1971
    :cond_0
    iget-object v0, p0, Landroid/car/Car;->mServiceMap:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    .line 1972
    return-void
.end method


# virtual methods
.method public connect()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalStateException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1414
    iget-object v0, p0, Landroid/car/Car;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1415
    :try_start_0
    iget v1, p0, Landroid/car/Car;->mConnectionState:I

    if-nez v1, :cond_0

    .line 1418
    const/4 v1, 0x1

    iput v1, p0, Landroid/car/Car;->mConnectionState:I

    .line 1419
    invoke-direct {p0}, Landroid/car/Car;->startCarService()V

    .line 1420
    monitor-exit v0

    .line 1421
    return-void

    .line 1416
    :cond_0
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "already connected or connecting"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Landroid/car/Car;
    throw v1

    .line 1420
    .restart local p0    # "this":Landroid/car/Car;
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public disableFeature(Ljava/lang/String;)I
    .locals 3
    .param p1, "featureName"    # Ljava/lang/String;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 1585
    iget-object v0, p0, Landroid/car/Car;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1586
    :try_start_0
    iget-object v1, p0, Landroid/car/Car;->mService:Landroid/car/ICar;

    const/4 v2, 0x3

    if-nez v1, :cond_0

    .line 1587
    monitor-exit v0

    return v2

    .line 1589
    :cond_0
    iget-object v1, p0, Landroid/car/Car;->mService:Landroid/car/ICar;

    .line 1590
    .local v1, "service":Landroid/car/ICar;
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1592
    :try_start_1
    invoke-interface {v1, p1}, Landroid/car/ICar;->disableFeature(Ljava/lang/String;)I

    move-result v0
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_0

    return v0

    .line 1593
    :catch_0
    move-exception v0

    .line 1594
    .local v0, "e":Landroid/os/RemoteException;
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {p0, v0, v2}, Landroid/car/Car;->handleRemoteExceptionFromCarService(Landroid/os/RemoteException;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    return v2

    .line 1590
    .end local v0    # "e":Landroid/os/RemoteException;
    .end local v1    # "service":Landroid/car/ICar;
    :catchall_0
    move-exception v1

    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1
.end method

.method public disconnect()V
    .locals 3

    .line 1442
    iget-object v0, p0, Landroid/car/Car;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1443
    :try_start_0
    invoke-direct {p0}, Landroid/car/Car;->handleCarDisconnectLocked()V

    .line 1444
    iget-boolean v1, p0, Landroid/car/Car;->mServiceBound:Z

    if-eqz v1, :cond_0

    .line 1445
    iget-object v1, p0, Landroid/car/Car;->mContext:Landroid/content/Context;

    iget-object v2, p0, Landroid/car/Car;->mServiceConnectionListener:Landroid/content/ServiceConnection;

    invoke-virtual {v1, v2}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V

    .line 1446
    const/4 v1, 0x0

    iput-boolean v1, p0, Landroid/car/Car;->mServiceBound:Z

    .line 1448
    :cond_0
    monitor-exit v0

    .line 1449
    return-void

    .line 1448
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public enableFeature(Ljava/lang/String;)I
    .locals 3
    .param p1, "featureName"    # Ljava/lang/String;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 1559
    iget-object v0, p0, Landroid/car/Car;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1560
    :try_start_0
    iget-object v1, p0, Landroid/car/Car;->mService:Landroid/car/ICar;

    const/4 v2, 0x3

    if-nez v1, :cond_0

    .line 1561
    monitor-exit v0

    return v2

    .line 1563
    :cond_0
    iget-object v1, p0, Landroid/car/Car;->mService:Landroid/car/ICar;

    .line 1564
    .local v1, "service":Landroid/car/ICar;
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1566
    :try_start_1
    invoke-interface {v1, p1}, Landroid/car/ICar;->enableFeature(Ljava/lang/String;)I

    move-result v0
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_0

    return v0

    .line 1567
    :catch_0
    move-exception v0

    .line 1568
    .local v0, "e":Landroid/os/RemoteException;
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {p0, v0, v2}, Landroid/car/Car;->handleRemoteExceptionFromCarService(Landroid/os/RemoteException;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    return v2

    .line 1564
    .end local v0    # "e":Landroid/os/RemoteException;
    .end local v1    # "service":Landroid/car/ICar;
    :catchall_0
    move-exception v1

    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1
.end method

.method public getAllEnabledFeatures()Ljava/util/List;
    .locals 3
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1608
    iget-object v0, p0, Landroid/car/Car;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1609
    :try_start_0
    iget-object v1, p0, Landroid/car/Car;->mService:Landroid/car/ICar;

    if-nez v1, :cond_0

    .line 1610
    sget-object v1, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    monitor-exit v0

    return-object v1

    .line 1612
    :cond_0
    iget-object v1, p0, Landroid/car/Car;->mService:Landroid/car/ICar;

    .line 1613
    .local v1, "service":Landroid/car/ICar;
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1615
    :try_start_1
    invoke-interface {v1}, Landroid/car/ICar;->getAllEnabledFeatures()Ljava/util/List;

    move-result-object v0
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_0

    return-object v0

    .line 1616
    :catch_0
    move-exception v0

    .line 1617
    .local v0, "e":Landroid/os/RemoteException;
    sget-object v2, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    invoke-virtual {p0, v0, v2}, Landroid/car/Car;->handleRemoteExceptionFromCarService(Landroid/os/RemoteException;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    return-object v2

    .line 1613
    .end local v0    # "e":Landroid/os/RemoteException;
    .end local v1    # "service":Landroid/car/ICar;
    :catchall_0
    move-exception v1

    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1
.end method

.method public getAllPendingDisabledFeatures()Ljava/util/List;
    .locals 3
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1631
    iget-object v0, p0, Landroid/car/Car;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1632
    :try_start_0
    iget-object v1, p0, Landroid/car/Car;->mService:Landroid/car/ICar;

    if-nez v1, :cond_0

    .line 1633
    sget-object v1, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    monitor-exit v0

    return-object v1

    .line 1635
    :cond_0
    iget-object v1, p0, Landroid/car/Car;->mService:Landroid/car/ICar;

    .line 1636
    .local v1, "service":Landroid/car/ICar;
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1638
    :try_start_1
    invoke-interface {v1}, Landroid/car/ICar;->getAllPendingDisabledFeatures()Ljava/util/List;

    move-result-object v0
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_0

    return-object v0

    .line 1639
    :catch_0
    move-exception v0

    .line 1640
    .local v0, "e":Landroid/os/RemoteException;
    sget-object v2, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    invoke-virtual {p0, v0, v2}, Landroid/car/Car;->handleRemoteExceptionFromCarService(Landroid/os/RemoteException;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    return-object v2

    .line 1636
    .end local v0    # "e":Landroid/os/RemoteException;
    .end local v1    # "service":Landroid/car/ICar;
    :catchall_0
    move-exception v1

    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1
.end method

.method public getAllPendingEnabledFeatures()Ljava/util/List;
    .locals 3
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1654
    iget-object v0, p0, Landroid/car/Car;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1655
    :try_start_0
    iget-object v1, p0, Landroid/car/Car;->mService:Landroid/car/ICar;

    if-nez v1, :cond_0

    .line 1656
    sget-object v1, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    monitor-exit v0

    return-object v1

    .line 1658
    :cond_0
    iget-object v1, p0, Landroid/car/Car;->mService:Landroid/car/ICar;

    .line 1659
    .local v1, "service":Landroid/car/ICar;
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1661
    :try_start_1
    invoke-interface {v1}, Landroid/car/ICar;->getAllPendingEnabledFeatures()Ljava/util/List;

    move-result-object v0
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_0

    return-object v0

    .line 1662
    :catch_0
    move-exception v0

    .line 1663
    .local v0, "e":Landroid/os/RemoteException;
    sget-object v2, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    invoke-virtual {p0, v0, v2}, Landroid/car/Car;->handleRemoteExceptionFromCarService(Landroid/os/RemoteException;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    return-object v2

    .line 1659
    .end local v0    # "e":Landroid/os/RemoteException;
    .end local v1    # "service":Landroid/car/ICar;
    :catchall_0
    move-exception v1

    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1
.end method

.method public getCarConnectionType()I
    .locals 1

    .line 1524
    const/4 v0, 0x5

    return v0
.end method

.method public getCarManager(Ljava/lang/String;)Ljava/lang/Object;
    .locals 7
    .param p1, "serviceName"    # Ljava/lang/String;

    .line 1489
    iget-object v0, p0, Landroid/car/Car;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1490
    :try_start_0
    iget-object v1, p0, Landroid/car/Car;->mService:Landroid/car/ICar;

    const/4 v2, 0x0

    if-nez v1, :cond_0

    .line 1491
    const-string v1, "CAR.L"

    const-string v3, "getCarManager not working while car service not ready"

    invoke-static {v1, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1492
    monitor-exit v0

    return-object v2

    .line 1494
    :cond_0
    iget-object v1, p0, Landroid/car/Car;->mServiceMap:Ljava/util/HashMap;

    invoke-virtual {v1, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/car/CarManagerBase;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1495
    .local v1, "manager":Landroid/car/CarManagerBase;
    if-nez v1, :cond_3

    .line 1497
    :try_start_1
    iget-object v3, p0, Landroid/car/Car;->mService:Landroid/car/ICar;

    invoke-interface {v3, p1}, Landroid/car/ICar;->getCarService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v3

    .line 1498
    .local v3, "binder":Landroid/os/IBinder;
    if-nez v3, :cond_1

    .line 1499
    const-string v4, "CAR.L"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "getCarManager could not get binder for service:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1501
    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    return-object v2

    .line 1503
    :cond_1
    :try_start_3
    invoke-direct {p0, p1, v3}, Landroid/car/Car;->createCarManagerLocked(Ljava/lang/String;Landroid/os/IBinder;)Landroid/car/CarManagerBase;

    move-result-object v4

    move-object v1, v4

    .line 1504
    if-nez v1, :cond_2

    .line 1505
    const-string v4, "CAR.L"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "getCarManager could not create manager for service:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3
    .catch Landroid/os/RemoteException; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 1507
    :try_start_4
    monitor-exit v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    return-object v2

    .line 1509
    :cond_2
    :try_start_5
    iget-object v2, p0, Landroid/car/Car;->mServiceMap:Ljava/util/HashMap;

    invoke-virtual {v2, p1, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_5} :catch_0
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 1512
    .end local v3    # "binder":Landroid/os/IBinder;
    goto :goto_0

    .line 1510
    :catch_0
    move-exception v2

    .line 1511
    .local v2, "e":Landroid/os/RemoteException;
    :try_start_6
    invoke-virtual {p0, v2}, Landroid/car/Car;->handleRemoteExceptionFromCarService(Landroid/os/RemoteException;)V

    .line 1514
    .end local v2    # "e":Landroid/os/RemoteException;
    :cond_3
    :goto_0
    monitor-exit v0

    .line 1515
    return-object v1

    .line 1514
    .end local v1    # "manager":Landroid/car/CarManagerBase;
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    throw v1
.end method

.method public getContext()Landroid/content/Context;
    .locals 1

    .line 1669
    iget-object v0, p0, Landroid/car/Car;->mContext:Landroid/content/Context;

    return-object v0
.end method

.method public getEventHandler()Landroid/os/Handler;
    .locals 1

    .line 1675
    iget-object v0, p0, Landroid/car/Car;->mEventHandler:Landroid/os/Handler;

    return-object v0
.end method

.method public getServiceConnectionListener()Landroid/content/ServiceConnection;
    .locals 1

    .line 1475
    iget-object v0, p0, Landroid/car/Car;->mServiceConnectionListener:Landroid/content/ServiceConnection;

    return-object v0
.end method

.method public handleRemoteExceptionFromCarService(Landroid/os/RemoteException;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0
    .param p1, "e"    # Landroid/os/RemoteException;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Landroid/os/RemoteException;",
            "TT;)TT;"
        }
    .end annotation

    .line 1681
    .local p2, "returnValue":Ljava/lang/Object;, "TT;"
    invoke-virtual {p0, p1}, Landroid/car/Car;->handleRemoteExceptionFromCarService(Landroid/os/RemoteException;)V

    .line 1682
    return-object p2
.end method

.method handleRemoteExceptionFromCarService(Landroid/os/RemoteException;)V
    .locals 3
    .param p1, "e"    # Landroid/os/RemoteException;

    .line 1687
    instance-of v0, p1, Landroid/os/TransactionTooLargeException;

    const-string v1, "CAR.L"

    if-nez v0, :cond_0

    .line 1691
    const-string v0, "Car service has crashed"

    invoke-static {v1, v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1693
    return-void

    .line 1688
    :cond_0
    const-string v0, "Car service threw TransactionTooLargeException"

    invoke-static {v1, v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1689
    new-instance v0, Landroid/car/CarTransactionException;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    const-string v2, "Car service threw TransactionTooLargException"

    invoke-direct {v0, p1, v2, v1}, Landroid/car/CarTransactionException;-><init>(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    throw v0
.end method

.method public isConnected()Z
    .locals 2

    .line 1457
    iget-object v0, p0, Landroid/car/Car;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1458
    :try_start_0
    iget-object v1, p0, Landroid/car/Car;->mService:Landroid/car/ICar;

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    monitor-exit v0

    return v1

    .line 1459
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public isConnecting()Z
    .locals 3

    .line 1467
    iget-object v0, p0, Landroid/car/Car;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1468
    :try_start_0
    iget v1, p0, Landroid/car/Car;->mConnectionState:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    monitor-exit v0

    return v2

    .line 1469
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public isFeatureEnabled(Ljava/lang/String;)Z
    .locals 2
    .param p1, "featureName"    # Ljava/lang/String;

    .line 1537
    iget-object v0, p0, Landroid/car/Car;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1538
    :try_start_0
    iget-object v1, p0, Landroid/car/Car;->mService:Landroid/car/ICar;

    if-nez v1, :cond_0

    .line 1539
    const/4 v1, 0x0

    monitor-exit v0

    return v1

    .line 1541
    :cond_0
    iget-object v1, p0, Landroid/car/Car;->mService:Landroid/car/ICar;

    .line 1542
    .local v1, "service":Landroid/car/ICar;
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1543
    iget-object v0, p0, Landroid/car/Car;->mFeatures:Landroid/car/CarFeatures;

    invoke-virtual {v0, v1, p1}, Landroid/car/CarFeatures;->isFeatureEnabled(Landroid/car/ICar;Ljava/lang/String;)Z

    move-result v0

    return v0

    .line 1542
    .end local v1    # "service":Landroid/car/ICar;
    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method public synthetic lambda$dispatchCarReadyToMainThread$0$Car()V
    .locals 2

    .line 1353
    iget-object v0, p0, Landroid/car/Car;->mStatusChangeCallback:Landroid/car/Car$CarServiceLifecycleListener;

    const/4 v1, 0x1

    invoke-interface {v0, p0, v1}, Landroid/car/Car$CarServiceLifecycleListener;->onLifecycleChanged(Landroid/car/Car;Z)V

    return-void
.end method
