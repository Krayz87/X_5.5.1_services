.class public Lcom/android/server/systemHMI/SystemHMIManagerService;
.super Landroid/app/systemHMI/ISystemHMIManager$Stub;
.source "SystemHMIManagerService.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;,
        Lcom/android/server/systemHMI/SystemHMIManagerService$SystemHMIDbusActionThreadHandler;,
        Lcom/android/server/systemHMI/SystemHMIManagerService$SystemHMIHandler;,
        Lcom/android/server/systemHMI/SystemHMIManagerService$Lifecycle;
    }
.end annotation


# static fields
.field private static final ADAPTERAPI_DOMAIN:Ljava/lang/String; = "AdapterApi"

.field private static final CAR_NOTIFY_DISPLAY_ID:Ljava/lang/String; = "CAR_NOTIFICATION_DISPLAY_NOTIFY"

.field private static final CAR_NOTIFY_DOMAIN:Ljava/lang/String; = "CarNotify"

.field private static final CONTACTS_DOMAIN:Ljava/lang/String; = "Contacts"

.field private static final CSD_READ_TIME_REQUEST:Ljava/lang/String; = "CSD_READ_TIME_REQUEST"

.field private static final CSD_READ_TIME_RESPONSE:Ljava/lang/String; = "CSD_READ_TIME_RESPONSE"

.field private static final CSD_SCREEN_STATE_CHANGE_CONTROL:Ljava/lang/String; = "CSD_SCREEN_STATE_CHANGE_CONTROL"

.field private static final CSD_SEND_TIME_TO_VIP:Ljava/lang/String; = "CSD_SEND_TIME_TO_VIP"

.field private static final DBUS_CONNECT_STATE_CONNECTED:I = 0x3

.field private static final DBUS_CONNECT_STATE_CONNECTING:I = 0x1

.field private static final DBUS_CONNECT_STATE_DISCONNECTED:I = 0x0

.field private static final DBUS_CONNECT_STATE_DISCONNECTING:I = 0x2

.field private static final DBUS_PSS_DROID_CSD:Ljava/lang/String; = "DBUS.PSS.DROID.CSD"

.field private static final DEBUS_CALLBACK_MSG:I = 0x6

.field private static final DEVICE_SOURCE_TYPE_MUTE_CONTROL:Ljava/lang/String; = "DEVICE_SOURCE_TYPE_MUTE_CONTROL"

.field private static final DEVICE_SOURCE_TYPE_MUTE_NOTIFY:Ljava/lang/String; = "DEVICE_SOURCE_TYPE_MUTE_NOTIFY"

.field private static final DIAG_DOMAIN:Ljava/lang/String; = "Diag"

.field private static final DID_DATA_REQ:Ljava/lang/String; = "diag_req_value"

.field private static final DID_DATA_RESP:Ljava/lang/String; = "systemhmi_resp_value"

.field private static final DVR_DOMAIN:Ljava/lang/String; = "DVR"

.field private static final DVR_ENTER_MODE_ID:Ljava/lang/String; = "DVR_ENTER_MODE_NOTIFY"

.field private static final EYES_TRACK_DOMAIN:Ljava/lang/String; = "EyesTrack"

.field private static final GET_REQUEST_MSG:I = 0x2

.field private static final GLOBAL_DOMAIN:Ljava/lang/String; = "Global"

.field private static final HARD_KEY_DOMAIN:Ljava/lang/String; = "Hardkey"

.field private static final IF_NAME_ADAPTERAPI_IN:Ljava/lang/String; = "cluster.out.to.adapterapi"

.field private static final IF_NAME_ADAPTERAPI_OUT:Ljava/lang/String; = "adapterapi.out.to.cluster"

.field private static final IF_NAME_CAR_NOTIFY_IN:Ljava/lang/String; = "cluster.out.to.car.notify"

.field private static final IF_NAME_CAR_NOTIFY_OUT:Ljava/lang/String; = "car.notify.out.to.cluster"

.field private static final IF_NAME_CONTACTS_NOTIFY_IN:Ljava/lang/String; = "cluster.out.to.contacts"

.field private static final IF_NAME_CONTACTS_NOTIFY_OUT:Ljava/lang/String; = "contacts.out.to.cluster"

.field private static final IF_NAME_DIAG_IN:Ljava/lang/String; = "diag.hmi.response"

.field private static final IF_NAME_DIAG_OUT:Ljava/lang/String; = "diag.hmi.request"

.field private static final IF_NAME_DID_IN:Ljava/lang/String; = "AI.diag.sigout"

.field private static final IF_NAME_DID_OUT:Ljava/lang/String; = "AI.diag.sigin"

.field private static final IF_NAME_DVR_IN:Ljava/lang/String; = "cluster.out.to.dvr"

.field private static final IF_NAME_DVR_OUT:Ljava/lang/String; = "dvr.out.to.cluster"

.field private static final IF_NAME_EYES_TRACK_IN:Ljava/lang/String; = "cluster.out.to.eyes.track"

.field private static final IF_NAME_EYES_TRACK_OUT:Ljava/lang/String; = "eyes.track.out.to.cluster"

.field private static final IF_NAME_GLOBAL_IN:Ljava/lang/String; = "cluster.out.to.la"

.field private static final IF_NAME_GLOBAL_OUT:Ljava/lang/String; = "la.out.to.cluster"

.field private static final IF_NAME_HARD_KEY_IN:Ljava/lang/String; = "qnx.out.to.android.hardkey"

.field private static final IF_NAME_MEDIA_IN:Ljava/lang/String; = "cluster.out.to.media"

.field private static final IF_NAME_MEDIA_OUT:Ljava/lang/String; = "media.out.to.cluster"

.field private static final IF_NAME_NAVI_KEY_IN:Ljava/lang/String; = "cluster.out.to.navi"

.field private static final IF_NAME_NAVI_NOTIFY_IN:Ljava/lang/String; = "cluster.out.to.navi"

.field private static final IF_NAME_NAVI_NOTIFY_OUT:Ljava/lang/String; = "navi.out.to.cluster"

.field private static final IF_NAME_PARKING_IN:Ljava/lang/String; = "cluster.out.to.parking"

.field private static final IF_NAME_PARKING_OUT:Ljava/lang/String; = "parking.out.to.cluster"

.field private static final IF_NAME_PHONE_NOTIFY_IN:Ljava/lang/String; = "cluster.out.to.phone"

.field private static final IF_NAME_PHONE_NOTIFY_OUT:Ljava/lang/String; = "phone.out.to.cluster"

.field private static final IF_NAME_SETTING_IN:Ljava/lang/String; = "cluster.out.to.setting"

.field private static final IF_NAME_SETTING_OUT:Ljava/lang/String; = "setting.out.to.cluster"

.field private static final IF_NAME_SYSTEMHMI_OUT_TO_ANDROID:Ljava/lang/String; = "systemhmi.out.to.android"

.field private static final IF_NAME_SYSTEM_VIP_IN:Ljava/lang/String; = "ipcl.out.to.droid"

.field private static final IF_NAME_SYSTEM_VIP_OUT:Ljava/lang/String; = "ipcl.in.from.droid"

.field private static final IF_NAME_VFC_IN:Ljava/lang/String; = "cluster.out.to.vfc"

.field private static final IF_NAME_VFC_OUT:Ljava/lang/String; = "vfc.out.to.cluster"

.field private static final IF_NAME_VR_NOTIFY_IN:Ljava/lang/String; = "cluster.out.to.vr"

.field private static final IF_NAME_VR_NOTIFY_OUT:Ljava/lang/String; = "vr.out.to.cluster"

.field private static final JSON_DOMAIN_KEY:Ljava/lang/String; = "domain"

.field private static final JSON_ID_KEY:Ljava/lang/String; = "id"

.field private static final JSON_PAYLOAD_KEY:Ljava/lang/String; = "payload"

.field public static final LOG_DEBUG:Z = true

.field private static final MEDIA_DOMAIN:Ljava/lang/String; = "Media"

.field private static final MEDIA_SOURCE_TYPE_SELECTED_CONTROL:Ljava/lang/String; = "MEDIA_SOURCE_TYPE_SELECTED_CONTROL"

.field private static final MEMBER_NAME_SYSTEMHMI_SEND_REMOTE_MSG_TO_ANDROID:Ljava/lang/String; = "SYSTEMHMI_SEND_REMOTE_MSG_TO_ANDROID"

.field private static final MESSAGE_ID_DID:Ljava/lang/String; = "SystemHMI"

.field private static final MESSAGE_ID_VOLUME_CONTROL:Ljava/lang/String; = "VOLUMECONTROL_DATA_VolumeControl_DATA"

.field private static final MESSAGE_ID_VOLUME_PANEL:Ljava/lang/String; = "VOLUMEPANEL_DATA_VolumePanel_DATA"

.field private static final NAVI_DOMAIN:Ljava/lang/String; = "Navi"

.field private static final NAVI_KEY_DOMAIN:Ljava/lang/String; = "Navi"

.field private static final NAVI_ON_OPEN_DEVICE_AND_SERACH_ADDRESS:Ljava/lang/String; = "NAVI_ON_OPEN_DEVICE_AND_SERACH_ADDRESS"

.field private static final PARKING_ACTION_CONTROL:Ljava/lang/String; = "PARKING_ACTION_CONTROL"

.field private static final PARKING_DOMAIN:Ljava/lang/String; = "Parking"

.field private static final PHONE_DOMAIN:Ljava/lang/String; = "Phone"

.field private static final PSS_REQUEST_SIGNAL:Ljava/lang/String; = "Pss.request.signal"

.field private static final PSS_SAVE_DOMAIN:Ljava/lang/String; = "PssSave"

.field public static final RECONNECT_DBUS_MAX_TIME:I = 0x5

.field private static final ROTARY_KNOB_LEFT:I = 0x1

.field private static final ROTARY_KNOB_RIGHT:I = 0x0

.field private static final SETTING_DOMAIN:Ljava/lang/String; = "Setting"

.field private static final SET_REQUEST_MSG:I = 0x1

.field private static final SUBSCRIBE_REQUEST_MSG:I = 0x3

.field private static final SYSTEMHMI_SUPPORT_RECONNECT:Z

.field private static final SYSTEM_VIP_DOMAIN:Ljava/lang/String; = "System_VIP"

.field private static final TAG:Ljava/lang/String; = "SystemHMIManagerService"

.field private static final TIME_DATA_DAY:Ljava/lang/String; = "day"

.field private static final TIME_DATA_HOUR:Ljava/lang/String; = "hour"

.field private static final TIME_DATA_MINUTE:Ljava/lang/String; = "minute"

.field private static final TIME_DATA_MONTH:Ljava/lang/String; = "month"

.field private static final TIME_DATA_SECOND:Ljava/lang/String; = "second"

.field private static final TIME_DATA_YEAR:Ljava/lang/String; = "year"

.field private static final UNSUBSCRIBE_REQUEST_MSG:I = 0x4

.field private static final VFC_DOMAIN:Ljava/lang/String; = "VFC"

.field private static final VR_DOMAIN:Ljava/lang/String; = "VR"

.field private static isDbusRegisteSuccess:Z

.field private static isDbusRegistered:Z

.field private static mFirstConnectedDbus:Z

.field private static projectValue:Ljava/lang/String;


# instance fields
.field private mClientCallback:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/os/RemoteCallbackList<",
            "Landroid/app/systemHMI/ISystemHMICallback;",
            ">;>;"
        }
    .end annotation
.end field

.field private final mContext:Landroid/content/Context;

.field private mDbus:Lcom/yfvet/javadbus/Dbus;

.field private final mDbusCallback:Lcom/yfvet/javadbus/Dbus$DbusCallback;

.field private volatile mDbusConnectState:I

.field private mInterfaceDomain:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mInternalClassSystemHMIAction:Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;

.field private mSystemHMIDbusActionHandlerThread:Landroid/os/HandlerThread;

.field private mSystemHMIDbusActionThreadHandler:Landroid/os/Handler;

.field private mSystemHMIDispatchMsgHandler:Landroid/os/Handler;

.field private mSystemHMIDispatchMsgHandlerThread:Landroid/os/HandlerThread;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 91
    const-string v0, "persist.systemhmi.reconnect"

    const/4 v1, 0x1

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/android/server/systemHMI/SystemHMIManagerService;->SYSTEMHMI_SUPPORT_RECONNECT:Z

    .line 92
    const-string v0, "ro.product.project"

    const-string v1, "DC1E_CN"

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/server/systemHMI/SystemHMIManagerService;->projectValue:Ljava/lang/String;

    .line 211
    const/4 v0, 0x0

    sput-boolean v0, Lcom/android/server/systemHMI/SystemHMIManagerService;->isDbusRegisteSuccess:Z

    .line 228
    sput-boolean v0, Lcom/android/server/systemHMI/SystemHMIManagerService;->mFirstConnectedDbus:Z

    .line 235
    sput-boolean v0, Lcom/android/server/systemHMI/SystemHMIManagerService;->isDbusRegistered:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;

    .line 267
    invoke-direct {p0}, Landroid/app/systemHMI/ISystemHMIManager$Stub;-><init>()V

    .line 94
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/server/systemHMI/SystemHMIManagerService;->mDbus:Lcom/yfvet/javadbus/Dbus;

    .line 222
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/systemHMI/SystemHMIManagerService;->mInterfaceDomain:Ljava/util/Map;

    .line 233
    const/4 v0, 0x0

    iput v0, p0, Lcom/android/server/systemHMI/SystemHMIManagerService;->mDbusConnectState:I

    .line 475
    new-instance v0, Lcom/android/server/systemHMI/SystemHMIManagerService$1;

    invoke-direct {v0, p0}, Lcom/android/server/systemHMI/SystemHMIManagerService$1;-><init>(Lcom/android/server/systemHMI/SystemHMIManagerService;)V

    iput-object v0, p0, Lcom/android/server/systemHMI/SystemHMIManagerService;->mDbusCallback:Lcom/yfvet/javadbus/Dbus$DbusCallback;

    .line 268
    iput-object p1, p0, Lcom/android/server/systemHMI/SystemHMIManagerService;->mContext:Landroid/content/Context;

    .line 269
    invoke-direct {p0}, Lcom/android/server/systemHMI/SystemHMIManagerService;->Init()V

    .line 270
    return-void
.end method

.method private Init()V
    .locals 3

    .line 390
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "SystemHMIDispatchMsgHandlerThread"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/android/server/systemHMI/SystemHMIManagerService;->mSystemHMIDispatchMsgHandlerThread:Landroid/os/HandlerThread;

    .line 391
    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 392
    new-instance v0, Lcom/android/server/systemHMI/SystemHMIManagerService$SystemHMIHandler;

    iget-object v1, p0, Lcom/android/server/systemHMI/SystemHMIManagerService;->mSystemHMIDispatchMsgHandlerThread:Landroid/os/HandlerThread;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/android/server/systemHMI/SystemHMIManagerService$SystemHMIHandler;-><init>(Lcom/android/server/systemHMI/SystemHMIManagerService;Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/android/server/systemHMI/SystemHMIManagerService;->mSystemHMIDispatchMsgHandler:Landroid/os/Handler;

    .line 395
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "SystemHMIDbusActionHandlerThread"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/android/server/systemHMI/SystemHMIManagerService;->mSystemHMIDbusActionHandlerThread:Landroid/os/HandlerThread;

    .line 396
    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 397
    new-instance v0, Lcom/android/server/systemHMI/SystemHMIManagerService$SystemHMIDbusActionThreadHandler;

    iget-object v1, p0, Lcom/android/server/systemHMI/SystemHMIManagerService;->mSystemHMIDbusActionHandlerThread:Landroid/os/HandlerThread;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/android/server/systemHMI/SystemHMIManagerService$SystemHMIDbusActionThreadHandler;-><init>(Lcom/android/server/systemHMI/SystemHMIManagerService;Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/android/server/systemHMI/SystemHMIManagerService;->mSystemHMIDbusActionThreadHandler:Landroid/os/Handler;

    .line 399
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/systemHMI/SystemHMIManagerService;->mClientCallback:Ljava/util/Map;

    .line 401
    iget-object v0, p0, Lcom/android/server/systemHMI/SystemHMIManagerService;->mInterfaceDomain:Ljava/util/Map;

    const-string v1, "Media"

    const-string v2, "media.out.to.cluster"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 402
    iget-object v0, p0, Lcom/android/server/systemHMI/SystemHMIManagerService;->mInterfaceDomain:Ljava/util/Map;

    const-string v1, "Setting"

    const-string v2, "setting.out.to.cluster"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 403
    iget-object v0, p0, Lcom/android/server/systemHMI/SystemHMIManagerService;->mInterfaceDomain:Ljava/util/Map;

    const-string v1, "Global"

    const-string v2, "la.out.to.cluster"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 404
    iget-object v0, p0, Lcom/android/server/systemHMI/SystemHMIManagerService;->mInterfaceDomain:Ljava/util/Map;

    const-string v1, "CarNotify"

    const-string v2, "car.notify.out.to.cluster"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 405
    iget-object v0, p0, Lcom/android/server/systemHMI/SystemHMIManagerService;->mInterfaceDomain:Ljava/util/Map;

    const-string v1, "DVR"

    const-string v2, "dvr.out.to.cluster"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 406
    iget-object v0, p0, Lcom/android/server/systemHMI/SystemHMIManagerService;->mInterfaceDomain:Ljava/util/Map;

    const-string v1, "Phone"

    const-string v2, "phone.out.to.cluster"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 407
    iget-object v0, p0, Lcom/android/server/systemHMI/SystemHMIManagerService;->mInterfaceDomain:Ljava/util/Map;

    const-string v1, "Contacts"

    const-string v2, "contacts.out.to.cluster"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 408
    iget-object v0, p0, Lcom/android/server/systemHMI/SystemHMIManagerService;->mInterfaceDomain:Ljava/util/Map;

    const-string v1, "Navi"

    const-string v2, "navi.out.to.cluster"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 409
    iget-object v0, p0, Lcom/android/server/systemHMI/SystemHMIManagerService;->mInterfaceDomain:Ljava/util/Map;

    const-string v1, "VR"

    const-string v2, "vr.out.to.cluster"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 410
    iget-object v0, p0, Lcom/android/server/systemHMI/SystemHMIManagerService;->mInterfaceDomain:Ljava/util/Map;

    const-string v1, "Diag"

    const-string v2, "diag.hmi.request"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 411
    iget-object v0, p0, Lcom/android/server/systemHMI/SystemHMIManagerService;->mInterfaceDomain:Ljava/util/Map;

    const-string v1, "EyesTrack"

    const-string v2, "eyes.track.out.to.cluster"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 412
    iget-object v0, p0, Lcom/android/server/systemHMI/SystemHMIManagerService;->mInterfaceDomain:Ljava/util/Map;

    const-string v1, "VFC"

    const-string v2, "vfc.out.to.cluster"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 413
    iget-object v0, p0, Lcom/android/server/systemHMI/SystemHMIManagerService;->mInterfaceDomain:Ljava/util/Map;

    const-string v1, "AdapterApi"

    const-string v2, "adapterapi.out.to.cluster"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 414
    iget-object v0, p0, Lcom/android/server/systemHMI/SystemHMIManagerService;->mInterfaceDomain:Ljava/util/Map;

    const-string v1, "Parking"

    const-string v2, "parking.out.to.cluster"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 415
    iget-object v0, p0, Lcom/android/server/systemHMI/SystemHMIManagerService;->mInterfaceDomain:Ljava/util/Map;

    const-string v1, "System_VIP"

    const-string v2, "ipcl.in.from.droid"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 417
    invoke-static {}, Lcom/yfvet/javadbus/Dbus;->getInstance()Lcom/yfvet/javadbus/Dbus;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/systemHMI/SystemHMIManagerService;->mDbus:Lcom/yfvet/javadbus/Dbus;

    .line 419
    new-instance v0, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;

    invoke-direct {v0, p0}, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;-><init>(Lcom/android/server/systemHMI/SystemHMIManagerService;)V

    iput-object v0, p0, Lcom/android/server/systemHMI/SystemHMIManagerService;->mInternalClassSystemHMIAction:Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;

    .line 420
    return-void
.end method

.method static synthetic access$000()Z
    .locals 1

    .line 86
    sget-boolean v0, Lcom/android/server/systemHMI/SystemHMIManagerService;->isDbusRegistered:Z

    return v0
.end method

.method static synthetic access$002(Z)Z
    .locals 0
    .param p0, "x0"    # Z

    .line 86
    sput-boolean p0, Lcom/android/server/systemHMI/SystemHMIManagerService;->isDbusRegistered:Z

    return p0
.end method

.method static synthetic access$100(Lcom/android/server/systemHMI/SystemHMIManagerService;)V
    .locals 0
    .param p0, "x0"    # Lcom/android/server/systemHMI/SystemHMIManagerService;

    .line 86
    invoke-direct {p0}, Lcom/android/server/systemHMI/SystemHMIManagerService;->registerDbusCallback()V

    return-void
.end method

.method static synthetic access$1000(Lcom/android/server/systemHMI/SystemHMIManagerService;)I
    .locals 1
    .param p0, "x0"    # Lcom/android/server/systemHMI/SystemHMIManagerService;

    .line 86
    iget v0, p0, Lcom/android/server/systemHMI/SystemHMIManagerService;->mDbusConnectState:I

    return v0
.end method

.method static synthetic access$1002(Lcom/android/server/systemHMI/SystemHMIManagerService;I)I
    .locals 0
    .param p0, "x0"    # Lcom/android/server/systemHMI/SystemHMIManagerService;
    .param p1, "x1"    # I

    .line 86
    iput p1, p0, Lcom/android/server/systemHMI/SystemHMIManagerService;->mDbusConnectState:I

    return p1
.end method

.method static synthetic access$1100(Lcom/android/server/systemHMI/SystemHMIManagerService;)Landroid/os/Handler;
    .locals 1
    .param p0, "x0"    # Lcom/android/server/systemHMI/SystemHMIManagerService;

    .line 86
    iget-object v0, p0, Lcom/android/server/systemHMI/SystemHMIManagerService;->mSystemHMIDbusActionThreadHandler:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$1400(Lcom/android/server/systemHMI/SystemHMIManagerService;)Landroid/content/Context;
    .locals 1
    .param p0, "x0"    # Lcom/android/server/systemHMI/SystemHMIManagerService;

    .line 86
    iget-object v0, p0, Lcom/android/server/systemHMI/SystemHMIManagerService;->mContext:Landroid/content/Context;

    return-object v0
.end method

.method static synthetic access$1500(Lcom/android/server/systemHMI/SystemHMIManagerService;)Lcom/yfvet/javadbus/Dbus;
    .locals 1
    .param p0, "x0"    # Lcom/android/server/systemHMI/SystemHMIManagerService;

    .line 86
    iget-object v0, p0, Lcom/android/server/systemHMI/SystemHMIManagerService;->mDbus:Lcom/yfvet/javadbus/Dbus;

    return-object v0
.end method

.method static synthetic access$200(Lcom/android/server/systemHMI/SystemHMIManagerService;)V
    .locals 0
    .param p0, "x0"    # Lcom/android/server/systemHMI/SystemHMIManagerService;

    .line 86
    invoke-direct {p0}, Lcom/android/server/systemHMI/SystemHMIManagerService;->registerOtherService()V

    return-void
.end method

.method static synthetic access$300(Lcom/android/server/systemHMI/SystemHMIManagerService;)V
    .locals 0
    .param p0, "x0"    # Lcom/android/server/systemHMI/SystemHMIManagerService;

    .line 86
    invoke-direct {p0}, Lcom/android/server/systemHMI/SystemHMIManagerService;->doSystemHMIManagerServiceSelfAction()V

    return-void
.end method

.method static synthetic access$400(Lcom/android/server/systemHMI/SystemHMIManagerService;)Landroid/os/Handler;
    .locals 1
    .param p0, "x0"    # Lcom/android/server/systemHMI/SystemHMIManagerService;

    .line 86
    iget-object v0, p0, Lcom/android/server/systemHMI/SystemHMIManagerService;->mSystemHMIDispatchMsgHandler:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$500(Lcom/android/server/systemHMI/SystemHMIManagerService;Ljava/lang/String;Z)V
    .locals 0
    .param p0, "x0"    # Lcom/android/server/systemHMI/SystemHMIManagerService;
    .param p1, "x1"    # Ljava/lang/String;
    .param p2, "x2"    # Z

    .line 86
    invoke-direct {p0, p1, p2}, Lcom/android/server/systemHMI/SystemHMIManagerService;->sendDbusStateDisConnectMsg(Ljava/lang/String;Z)V

    return-void
.end method

.method static synthetic access$600(Lcom/android/server/systemHMI/SystemHMIManagerService;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/android/server/systemHMI/SystemHMIManagerService;
    .param p1, "x1"    # Ljava/lang/String;

    .line 86
    invoke-direct {p0, p1}, Lcom/android/server/systemHMI/SystemHMIManagerService;->handleOnSet(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$700(Lcom/android/server/systemHMI/SystemHMIManagerService;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/android/server/systemHMI/SystemHMIManagerService;
    .param p1, "x1"    # Ljava/lang/String;

    .line 86
    invoke-direct {p0, p1}, Lcom/android/server/systemHMI/SystemHMIManagerService;->handleOnGet(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$800(Lcom/android/server/systemHMI/SystemHMIManagerService;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[B)V
    .locals 0
    .param p0, "x0"    # Lcom/android/server/systemHMI/SystemHMIManagerService;
    .param p1, "x1"    # Ljava/lang/String;
    .param p2, "x2"    # Ljava/lang/String;
    .param p3, "x3"    # Ljava/lang/String;
    .param p4, "x4"    # [B

    .line 86
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/systemHMI/SystemHMIManagerService;->handleDbusCallback(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[B)V

    return-void
.end method

.method static synthetic access$900(Lcom/android/server/systemHMI/SystemHMIManagerService;)V
    .locals 0
    .param p0, "x0"    # Lcom/android/server/systemHMI/SystemHMIManagerService;

    .line 86
    invoke-direct {p0}, Lcom/android/server/systemHMI/SystemHMIManagerService;->addDbusCallback()V

    return-void
.end method

.method private addDbusCallback()V
    .locals 8

    .line 854
    const-string v0, "SystemHMIManagerService"

    const-string v1, " add dbus call back"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 857
    sget-boolean v1, Lcom/android/server/systemHMI/SystemHMIManagerService;->mFirstConnectedDbus:Z

    const-wide/16 v2, 0xc8

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/android/server/systemHMI/SystemHMIManagerService;->mDbus:Lcom/yfvet/javadbus/Dbus;

    if-eqz v1, :cond_1

    .line 859
    :try_start_0
    invoke-virtual {v1}, Lcom/yfvet/javadbus/Dbus;->InitJavaDbus()V

    .line 860
    iget-object v1, p0, Lcom/android/server/systemHMI/SystemHMIManagerService;->mDbus:Lcom/yfvet/javadbus/Dbus;

    invoke-virtual {v1}, Lcom/yfvet/javadbus/Dbus;->SetupJavaDbus()Z

    move-result v1

    .line 861
    .local v1, "setupJavaDbusStatus":Z
    :goto_0
    if-nez v1, :cond_0

    .line 863
    const-string v4, "mDbus.SetupJavaDbus() Failed !!! "

    invoke-static {v0, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 865
    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V

    .line 866
    iget-object v4, p0, Lcom/android/server/systemHMI/SystemHMIManagerService;->mDbus:Lcom/yfvet/javadbus/Dbus;

    invoke-virtual {v4}, Lcom/yfvet/javadbus/Dbus;->SetupJavaDbus()Z

    move-result v4
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    move v1, v4

    goto :goto_0

    .line 870
    .end local v1    # "setupJavaDbusStatus":Z
    :cond_0
    goto :goto_1

    .line 868
    :catch_0
    move-exception v1

    .line 869
    .local v1, "e":Ljava/lang/InterruptedException;
    invoke-virtual {v1}, Ljava/lang/InterruptedException;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 873
    .end local v1    # "e":Ljava/lang/InterruptedException;
    :cond_1
    :goto_1
    const/4 v1, 0x0

    .line 874
    .local v1, "connectTime":I
    iget-object v4, p0, Lcom/android/server/systemHMI/SystemHMIManagerService;->mDbus:Lcom/yfvet/javadbus/Dbus;

    if-eqz v4, :cond_8

    .line 875
    iget-object v5, p0, Lcom/android/server/systemHMI/SystemHMIManagerService;->mDbusCallback:Lcom/yfvet/javadbus/Dbus$DbusCallback;

    const-string v6, "ipcl.out.to.droid"

    invoke-virtual {v4, v6, v5}, Lcom/yfvet/javadbus/Dbus;->AddReceiveCallback(Ljava/lang/String;Lcom/yfvet/javadbus/Dbus$DbusCallback;)Z

    move-result v4

    const/4 v5, 0x1

    if-nez v4, :cond_2

    .line 876
    const-string v4, "AddReceiveCallback failed for interface name: ipcl.out.to.droid"

    invoke-static {v0, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 877
    const/4 v4, 0x0

    sput-boolean v4, Lcom/android/server/systemHMI/SystemHMIManagerService;->isDbusRegisteSuccess:Z

    goto :goto_2

    .line 879
    :cond_2
    const-string v4, " add dbus call back IF_NAME_SYSTEM_VIP_IN success"

    invoke-static {v0, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 880
    sput-boolean v5, Lcom/android/server/systemHMI/SystemHMIManagerService;->isDbusRegisteSuccess:Z

    .line 884
    :cond_3
    :goto_2
    :try_start_1
    iget-object v4, p0, Lcom/android/server/systemHMI/SystemHMIManagerService;->mDbus:Lcom/yfvet/javadbus/Dbus;

    const-string v6, "systemhmi.out.to.android"

    iget-object v7, p0, Lcom/android/server/systemHMI/SystemHMIManagerService;->mDbusCallback:Lcom/yfvet/javadbus/Dbus$DbusCallback;

    invoke-virtual {v4, v6, v7}, Lcom/yfvet/javadbus/Dbus;->AddReceiveCallback(Ljava/lang/String;Lcom/yfvet/javadbus/Dbus$DbusCallback;)Z

    move-result v4

    if-nez v4, :cond_4

    .line 885
    iput v5, p0, Lcom/android/server/systemHMI/SystemHMIManagerService;->mDbusConnectState:I

    .line 887
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "addDbusCallback IF_NAME_SYSTEMHMI_OUT_TO_ANDROID connectTime = "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, ", mFirstConnectedDbus = "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-boolean v6, Lcom/android/server/systemHMI/SystemHMIManagerService;->mFirstConnectedDbus:Z

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 889
    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V

    .line 890
    add-int/lit8 v1, v1, 0x1

    .line 891
    const/4 v4, 0x5

    if-le v1, v4, :cond_3

    .line 892
    iget-object v4, p0, Lcom/android/server/systemHMI/SystemHMIManagerService;->mDbus:Lcom/yfvet/javadbus/Dbus;

    invoke-virtual {v4}, Lcom/yfvet/javadbus/Dbus;->InitJavaDbus()V

    .line 893
    iget-object v4, p0, Lcom/android/server/systemHMI/SystemHMIManagerService;->mDbus:Lcom/yfvet/javadbus/Dbus;

    invoke-virtual {v4}, Lcom/yfvet/javadbus/Dbus;->SetupJavaDbus()Z
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_1

    .line 894
    const/4 v1, 0x0

    goto :goto_2

    .line 899
    :cond_4
    goto :goto_3

    .line 897
    :catch_1
    move-exception v2

    .line 898
    .local v2, "e":Ljava/lang/InterruptedException;
    invoke-virtual {v2}, Ljava/lang/InterruptedException;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 900
    .end local v2    # "e":Ljava/lang/InterruptedException;
    :goto_3
    sput-boolean v5, Lcom/android/server/systemHMI/SystemHMIManagerService;->mFirstConnectedDbus:Z

    .line 901
    const/4 v2, 0x3

    iput v2, p0, Lcom/android/server/systemHMI/SystemHMIManagerService;->mDbusConnectState:I

    .line 903
    iget-object v2, p0, Lcom/android/server/systemHMI/SystemHMIManagerService;->mInternalClassSystemHMIAction:Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;

    invoke-static {v2}, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->access$1200(Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;)V

    .line 905
    iget-object v2, p0, Lcom/android/server/systemHMI/SystemHMIManagerService;->mInternalClassSystemHMIAction:Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;

    invoke-static {v2}, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->access$1300(Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;)V

    .line 907
    iget-object v2, p0, Lcom/android/server/systemHMI/SystemHMIManagerService;->mDbus:Lcom/yfvet/javadbus/Dbus;

    iget-object v3, p0, Lcom/android/server/systemHMI/SystemHMIManagerService;->mDbusCallback:Lcom/yfvet/javadbus/Dbus$DbusCallback;

    const-string v4, "DBUS.PSS.DROID.CSD"

    invoke-virtual {v2, v4, v3}, Lcom/yfvet/javadbus/Dbus;->AddReceiveCallback(Ljava/lang/String;Lcom/yfvet/javadbus/Dbus$DbusCallback;)Z

    move-result v2

    if-nez v2, :cond_5

    .line 909
    const-string v2, "AddReceiveCallback failed for interface name: DBUS.PSS.DROID.CSD"

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_4

    .line 913
    :cond_5
    const-string v2, " add dbus call back DBUS_PSS_DROID_CSD success"

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 916
    :goto_4
    iget-object v2, p0, Lcom/android/server/systemHMI/SystemHMIManagerService;->mDbus:Lcom/yfvet/javadbus/Dbus;

    iget-object v3, p0, Lcom/android/server/systemHMI/SystemHMIManagerService;->mDbusCallback:Lcom/yfvet/javadbus/Dbus$DbusCallback;

    const-string v4, "diag.hmi.response"

    invoke-virtual {v2, v4, v3}, Lcom/yfvet/javadbus/Dbus;->AddReceiveCallback(Ljava/lang/String;Lcom/yfvet/javadbus/Dbus$DbusCallback;)Z

    move-result v2

    if-nez v2, :cond_6

    .line 918
    const-string v2, "AddReceiveCallback failed for interface name: diag.hmi.response"

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_5

    .line 922
    :cond_6
    const-string v2, " add dbus call back IF_NAME_DIAG_IN success"

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 925
    :goto_5
    iget-object v2, p0, Lcom/android/server/systemHMI/SystemHMIManagerService;->mDbus:Lcom/yfvet/javadbus/Dbus;

    iget-object v3, p0, Lcom/android/server/systemHMI/SystemHMIManagerService;->mDbusCallback:Lcom/yfvet/javadbus/Dbus$DbusCallback;

    const-string v4, "AI.diag.sigout"

    invoke-virtual {v2, v4, v3}, Lcom/yfvet/javadbus/Dbus;->AddReceiveCallback(Ljava/lang/String;Lcom/yfvet/javadbus/Dbus$DbusCallback;)Z

    move-result v2

    if-nez v2, :cond_7

    .line 926
    const-string v2, "AddReceiveCallback failed for interface name: AI.diag.sigout"

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_6

    .line 928
    :cond_7
    const-string v2, " add dbus call back IF_NAME_DID_IN success"

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 932
    :goto_6
    const-string v2, "Retry register callback finished"

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_7

    .line 937
    :cond_8
    const-string v2, "mDbus is null"

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 940
    :goto_7
    return-void
.end method

.method private deleteDbusCallback()V
    .locals 3

    .line 948
    iget-object v0, p0, Lcom/android/server/systemHMI/SystemHMIManagerService;->mDbus:Lcom/yfvet/javadbus/Dbus;

    if-eqz v0, :cond_5

    .line 949
    const-string v1, "systemhmi.out.to.android"

    invoke-virtual {v0, v1}, Lcom/yfvet/javadbus/Dbus;->DelReceiveCallback(Ljava/lang/String;)Z

    move-result v0

    const-string v1, "SystemHMIManagerService"

    if-eqz v0, :cond_0

    .line 951
    const-string v0, "deleteDbusCallback iFName = systemhmi.out.to.android success"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 955
    :cond_0
    const-string v0, "deleteDbusCallback iFName = systemhmi.out.to.android failed"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 959
    :goto_0
    iget-object v0, p0, Lcom/android/server/systemHMI/SystemHMIManagerService;->mDbus:Lcom/yfvet/javadbus/Dbus;

    const-string v2, "diag.hmi.response"

    invoke-virtual {v0, v2}, Lcom/yfvet/javadbus/Dbus;->DelReceiveCallback(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 961
    const-string v0, "deleteDbusCallback iFName = diag.hmi.response success"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 965
    :cond_1
    const-string v0, "deleteDbusCallback iFName = diag.hmi.response failed"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 969
    :goto_1
    iget-object v0, p0, Lcom/android/server/systemHMI/SystemHMIManagerService;->mDbus:Lcom/yfvet/javadbus/Dbus;

    const-string v2, "DBUS.PSS.DROID.CSD"

    invoke-virtual {v0, v2}, Lcom/yfvet/javadbus/Dbus;->DelReceiveCallback(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 971
    const-string v0, "deleteDbusCallback iFName = DBUS.PSS.DROID.CSD success"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2

    .line 975
    :cond_2
    const-string v0, "deleteDbusCallback iFName = DBUS.PSS.DROID.CSD failed"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 979
    :goto_2
    iget-object v0, p0, Lcom/android/server/systemHMI/SystemHMIManagerService;->mDbus:Lcom/yfvet/javadbus/Dbus;

    const-string v2, "AI.diag.sigout"

    invoke-virtual {v0, v2}, Lcom/yfvet/javadbus/Dbus;->DelReceiveCallback(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 980
    const-string v0, "deleteDbusCallback iFName = AI.diag.sigout success"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_3

    .line 982
    :cond_3
    const-string v0, "deleteDbusCallback iFName = AI.diag.sigout failed"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 985
    :goto_3
    iget-object v0, p0, Lcom/android/server/systemHMI/SystemHMIManagerService;->mDbus:Lcom/yfvet/javadbus/Dbus;

    const-string v2, "ipcl.out.to.droid"

    invoke-virtual {v0, v2}, Lcom/yfvet/javadbus/Dbus;->DelReceiveCallback(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 986
    const-string v0, "deleteDbusCallback iFName = ipcl.out.to.droid success"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_4

    .line 988
    :cond_4
    const-string v0, "deleteDbusCallback iFName = ipcl.out.to.droid failed"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 991
    :cond_5
    :goto_4
    return-void
.end method

.method private deleteDbusCallback(Ljava/lang/String;)V
    .locals 3
    .param p1, "ifName"    # Ljava/lang/String;

    .line 1000
    iget-object v0, p0, Lcom/android/server/systemHMI/SystemHMIManagerService;->mDbus:Lcom/yfvet/javadbus/Dbus;

    invoke-virtual {v0, p1}, Lcom/yfvet/javadbus/Dbus;->DelReceiveCallback(Ljava/lang/String;)Z

    move-result v0

    const-string v1, "deleteDbusCallback iFName = "

    const-string v2, "SystemHMIManagerService"

    if-eqz v0, :cond_0

    .line 1002
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " success"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 1006
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " failed"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1009
    :goto_0
    return-void
.end method

.method private doSystemHMIManagerServiceSelfAction()V
    .locals 2

    .line 444
    iget-object v0, p0, Lcom/android/server/systemHMI/SystemHMIManagerService;->mInternalClassSystemHMIAction:Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;

    if-eqz v0, :cond_0

    .line 445
    invoke-virtual {v0}, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->doSystemHMISelfAction()V

    goto :goto_0

    .line 448
    :cond_0
    const-string v0, "SystemHMIManagerService"

    const-string v1, " doSystemHMIManagerServiceSelfAction mInternalClassSystemHMIAction == null !!! "

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 450
    :goto_0
    return-void
.end method

.method private handleDbusCallback(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[B)V
    .locals 24
    .param p1, "json"    # Ljava/lang/String;
    .param p2, "ifName"    # Ljava/lang/String;
    .param p3, "mbName"    # Ljava/lang/String;
    .param p4, "payloadByte"    # [B

    .line 687
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    const/4 v6, 0x0

    .line 688
    .local v6, "domain":Ljava/lang/String;
    const/4 v7, 0x0

    .line 689
    .local v7, "messageid":Ljava/lang/String;
    const/4 v8, 0x0

    .line 691
    .local v8, "payload":Lorg/json/JSONObject;
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, " handleDbusCallback ifName: "

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, ", mbName: "

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, ", payloadByte: "

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static/range {p4 .. p4}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v10, "SystemHMIManagerService"

    invoke-static {v10, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 692
    const-string v0, "DBUS.PSS.DROID.CSD"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v11, ", messageid: "

    const-string v12, " handleDbusCallback domain: "

    if-nez v0, :cond_7

    .line 693
    sget-object v0, Lcom/android/server/systemHMI/SystemHMIManagerService;->projectValue:Ljava/lang/String;

    const-string v13, "BX1E_EU"

    invoke-virtual {v0, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v13, "id"

    const-string v14, "domain"

    const-string v15, "payload"

    if-eqz v0, :cond_2

    const-string v0, "ipcl.out.to.droid"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 694
    const-string v0, "CSD_READ_TIME_RESPONSE"

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 695
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    move-object/from16 v16, v6

    .end local v6    # "domain":Ljava/lang/String;
    .local v16, "domain":Ljava/lang/String;
    array-length v6, v5

    if-ge v0, v6, :cond_0

    .line 696
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v17, v7

    .end local v7    # "messageid":Ljava/lang/String;
    .local v17, "messageid":Ljava/lang/String;
    const-string v7, "BX1E_EU handleDbusCallback CSD_READ_TIME_RESPONSE payloadByte["

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, "]: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v7, v5, v0

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v10, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 695
    add-int/lit8 v0, v0, 0x1

    move-object/from16 v6, v16

    move-object/from16 v7, v17

    goto :goto_0

    .end local v17    # "messageid":Ljava/lang/String;
    .restart local v7    # "messageid":Ljava/lang/String;
    :cond_0
    move-object/from16 v17, v7

    .line 698
    .end local v0    # "i":I
    .end local v7    # "messageid":Ljava/lang/String;
    .restart local v17    # "messageid":Ljava/lang/String;
    const-string v6, "System_VIP"

    .line 699
    .end local v16    # "domain":Ljava/lang/String;
    .restart local v6    # "domain":Ljava/lang/String;
    move-object/from16 v7, p3

    .line 701
    .end local v17    # "messageid":Ljava/lang/String;
    .restart local v7    # "messageid":Ljava/lang/String;
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 702
    .local v0, "timeJsonObject":Lorg/json/JSONObject;
    invoke-virtual {v0, v14, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 703
    invoke-virtual {v0, v13, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 704
    new-instance v13, Lorg/json/JSONObject;

    invoke-direct {v13}, Lorg/json/JSONObject;-><init>()V

    .line 706
    .local v13, "timePayloadObject":Lorg/json/JSONObject;
    const/4 v14, 0x0

    aget-byte v14, v5, v14

    and-int/lit16 v14, v14, 0xff

    const/16 v16, 0x1

    aget-byte v16, v5, v16

    const/16 v17, 0x8

    shl-int/lit8 v16, v16, 0x8

    or-int v14, v14, v16

    const/16 v16, 0x2

    aget-byte v16, v5, v16

    const/16 v18, 0x10

    shl-int/lit8 v16, v16, 0x10

    or-int v14, v14, v16

    const/16 v16, 0x3

    aget-byte v16, v5, v16

    shl-int/lit8 v16, v16, 0x18

    or-int v14, v14, v16

    .line 707
    .local v14, "year":I
    const/16 v16, 0x4

    aget-byte v16, v5, v16

    const/16 v19, 0x5

    aget-byte v19, v5, v19

    shl-int/lit8 v19, v19, 0x8

    or-int v16, v16, v19

    const/16 v19, 0x6

    aget-byte v19, v5, v19

    shl-int/lit8 v19, v19, 0x10

    or-int v16, v16, v19

    const/16 v19, 0x7

    aget-byte v19, v5, v19
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_5
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_5

    shl-int/lit8 v19, v19, 0x18

    move-object/from16 v20, v6

    .end local v6    # "domain":Ljava/lang/String;
    .local v20, "domain":Ljava/lang/String;
    or-int v6, v16, v19

    .line 708
    .local v6, "month":I
    :try_start_1
    aget-byte v16, v5, v17

    const/16 v19, 0x9

    aget-byte v19, v5, v19

    shl-int/lit8 v19, v19, 0x8

    or-int v16, v16, v19

    const/16 v19, 0xa

    aget-byte v19, v5, v19

    shl-int/lit8 v19, v19, 0x10

    or-int v16, v16, v19

    const/16 v19, 0xb

    aget-byte v19, v5, v19
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_4
    .catch Ljava/lang/NullPointerException; {:try_start_1 .. :try_end_1} :catch_4

    shl-int/lit8 v19, v19, 0x18

    move-object/from16 v21, v7

    .end local v7    # "messageid":Ljava/lang/String;
    .local v21, "messageid":Ljava/lang/String;
    or-int v7, v16, v19

    .line 709
    .local v7, "day":I
    const/16 v16, 0xc

    :try_start_2
    aget-byte v16, v5, v16

    const/16 v19, 0xd

    aget-byte v19, v5, v19

    shl-int/lit8 v19, v19, 0x8

    or-int v16, v16, v19

    const/16 v19, 0xe

    aget-byte v19, v5, v19

    shl-int/lit8 v19, v19, 0x10

    or-int v16, v16, v19

    const/16 v19, 0xf

    aget-byte v19, v5, v19
    :try_end_2
    .catch Lorg/json/JSONException; {:try_start_2 .. :try_end_2} :catch_3
    .catch Ljava/lang/NullPointerException; {:try_start_2 .. :try_end_2} :catch_3

    shl-int/lit8 v19, v19, 0x18

    move-object/from16 v22, v8

    .end local v8    # "payload":Lorg/json/JSONObject;
    .local v22, "payload":Lorg/json/JSONObject;
    or-int v8, v16, v19

    .line 710
    .local v8, "hour":I
    :try_start_3
    aget-byte v16, v5, v18

    const/16 v19, 0x11

    aget-byte v19, v5, v19

    shl-int/lit8 v19, v19, 0x8

    or-int v16, v16, v19

    const/16 v19, 0x12

    aget-byte v19, v5, v19

    shl-int/lit8 v19, v19, 0x10

    or-int v16, v16, v19

    const/16 v19, 0x13

    aget-byte v19, v5, v19
    :try_end_3
    .catch Lorg/json/JSONException; {:try_start_3 .. :try_end_3} :catch_2
    .catch Ljava/lang/NullPointerException; {:try_start_3 .. :try_end_3} :catch_2

    shl-int/lit8 v19, v19, 0x18

    move-object/from16 v23, v9

    or-int v9, v16, v19

    .line 711
    .local v9, "minute":I
    const/16 v16, 0x14

    :try_start_4
    aget-byte v16, v5, v16

    const/16 v19, 0x15

    aget-byte v19, v5, v19

    shl-int/lit8 v17, v19, 0x8

    or-int v16, v16, v17

    const/16 v17, 0x16

    aget-byte v17, v5, v17

    shl-int/lit8 v17, v17, 0x10

    or-int v16, v16, v17

    const/16 v17, 0x17

    aget-byte v17, v5, v17

    shl-int/lit8 v17, v17, 0x18

    or-int v5, v16, v17

    .line 712
    .local v5, "second":I
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V
    :try_end_4
    .catch Lorg/json/JSONException; {:try_start_4 .. :try_end_4} :catch_1
    .catch Ljava/lang/NullPointerException; {:try_start_4 .. :try_end_4} :catch_1

    move-object/from16 v18, v11

    :try_start_5
    const-string v11, "BX1E_EU handleDbusCallback CSD_READ_TIME_RESPONSE year: "

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v11, ", month: "

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v11, ", day: "

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v11, ", hour: "

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v11, ", minute: "

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v11, ", second: "

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v10, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 713
    const-string v1, "year"

    invoke-virtual {v13, v1, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 714
    const-string v1, "month"

    invoke-virtual {v13, v1, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 715
    const-string v1, "day"

    invoke-virtual {v13, v1, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 716
    const-string v1, "hour"

    invoke-virtual {v13, v1, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 717
    const-string v1, "minute"

    invoke-virtual {v13, v1, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 718
    const-string v1, "second"

    invoke-virtual {v13, v1, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 719
    invoke-virtual {v0, v15, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 720
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1
    :try_end_5
    .catch Lorg/json/JSONException; {:try_start_5 .. :try_end_5} :catch_0
    .catch Ljava/lang/NullPointerException; {:try_start_5 .. :try_end_5} :catch_0

    move-object v0, v1

    .line 724
    .end local v5    # "second":I
    .end local v6    # "month":I
    .end local v7    # "day":I
    .end local v8    # "hour":I
    .end local v9    # "minute":I
    .end local v13    # "timePayloadObject":Lorg/json/JSONObject;
    .end local v14    # "year":I
    .end local p1    # "json":Ljava/lang/String;
    .local v0, "json":Ljava/lang/String;
    move-object v2, v0

    move-object/from16 v5, v18

    move-object/from16 v6, v20

    move-object/from16 v7, v21

    move-object/from16 v8, v22

    goto/16 :goto_5

    .line 721
    .end local v0    # "json":Ljava/lang/String;
    .restart local p1    # "json":Ljava/lang/String;
    :catch_0
    move-exception v0

    goto :goto_2

    :catch_1
    move-exception v0

    goto :goto_1

    :catch_2
    move-exception v0

    move-object/from16 v23, v9

    :goto_1
    move-object/from16 v18, v11

    goto :goto_2

    .end local v22    # "payload":Lorg/json/JSONObject;
    .local v8, "payload":Lorg/json/JSONObject;
    :catch_3
    move-exception v0

    move-object/from16 v22, v8

    move-object/from16 v23, v9

    move-object/from16 v18, v11

    .end local v8    # "payload":Lorg/json/JSONObject;
    .restart local v22    # "payload":Lorg/json/JSONObject;
    goto :goto_2

    .end local v21    # "messageid":Ljava/lang/String;
    .end local v22    # "payload":Lorg/json/JSONObject;
    .local v7, "messageid":Ljava/lang/String;
    .restart local v8    # "payload":Lorg/json/JSONObject;
    :catch_4
    move-exception v0

    move-object/from16 v21, v7

    move-object/from16 v22, v8

    move-object/from16 v23, v9

    move-object/from16 v18, v11

    .end local v7    # "messageid":Ljava/lang/String;
    .end local v8    # "payload":Lorg/json/JSONObject;
    .restart local v21    # "messageid":Ljava/lang/String;
    .restart local v22    # "payload":Lorg/json/JSONObject;
    goto :goto_2

    .end local v20    # "domain":Ljava/lang/String;
    .end local v21    # "messageid":Ljava/lang/String;
    .end local v22    # "payload":Lorg/json/JSONObject;
    .local v6, "domain":Ljava/lang/String;
    .restart local v7    # "messageid":Ljava/lang/String;
    .restart local v8    # "payload":Lorg/json/JSONObject;
    :catch_5
    move-exception v0

    move-object/from16 v20, v6

    move-object/from16 v21, v7

    move-object/from16 v22, v8

    move-object/from16 v23, v9

    move-object/from16 v18, v11

    .line 722
    .end local v6    # "domain":Ljava/lang/String;
    .end local v7    # "messageid":Ljava/lang/String;
    .end local v8    # "payload":Lorg/json/JSONObject;
    .local v0, "e":Ljava/lang/Exception;
    .restart local v20    # "domain":Ljava/lang/String;
    .restart local v21    # "messageid":Ljava/lang/String;
    .restart local v22    # "payload":Lorg/json/JSONObject;
    :goto_2
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 723
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "BX1E_EU handleDbusCallback ipcl.out.to.droid Exception: "

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v10, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 724
    .end local v0    # "e":Ljava/lang/Exception;
    move-object/from16 v5, v18

    move-object/from16 v6, v20

    move-object/from16 v7, v21

    move-object/from16 v8, v22

    goto/16 :goto_5

    .line 694
    .end local v20    # "domain":Ljava/lang/String;
    .end local v21    # "messageid":Ljava/lang/String;
    .end local v22    # "payload":Lorg/json/JSONObject;
    .restart local v6    # "domain":Ljava/lang/String;
    .restart local v7    # "messageid":Ljava/lang/String;
    .restart local v8    # "payload":Lorg/json/JSONObject;
    :cond_1
    move-object/from16 v16, v6

    move-object/from16 v17, v7

    move-object/from16 v22, v8

    move-object/from16 v23, v9

    move-object/from16 v18, v11

    .end local v6    # "domain":Ljava/lang/String;
    .end local v7    # "messageid":Ljava/lang/String;
    .end local v8    # "payload":Lorg/json/JSONObject;
    .restart local v16    # "domain":Ljava/lang/String;
    .restart local v17    # "messageid":Ljava/lang/String;
    .restart local v22    # "payload":Lorg/json/JSONObject;
    move-object/from16 v5, v18

    goto/16 :goto_5

    .line 693
    .end local v16    # "domain":Ljava/lang/String;
    .end local v17    # "messageid":Ljava/lang/String;
    .end local v22    # "payload":Lorg/json/JSONObject;
    .restart local v6    # "domain":Ljava/lang/String;
    .restart local v7    # "messageid":Ljava/lang/String;
    .restart local v8    # "payload":Lorg/json/JSONObject;
    :cond_2
    move-object/from16 v16, v6

    move-object/from16 v17, v7

    move-object/from16 v22, v8

    move-object/from16 v23, v9

    move-object/from16 v18, v11

    .line 726
    .end local v6    # "domain":Ljava/lang/String;
    .end local v7    # "messageid":Ljava/lang/String;
    .end local v8    # "payload":Lorg/json/JSONObject;
    .restart local v16    # "domain":Ljava/lang/String;
    .restart local v17    # "messageid":Ljava/lang/String;
    .restart local v22    # "payload":Lorg/json/JSONObject;
    const-string v0, "AI.diag.sigout"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 727
    const-string v1, "Global"

    .line 728
    .end local v16    # "domain":Ljava/lang/String;
    .local v1, "domain":Ljava/lang/String;
    move-object/from16 v5, p3

    .line 730
    .end local v17    # "messageid":Ljava/lang/String;
    .local v5, "messageid":Ljava/lang/String;
    :try_start_6
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 731
    .local v0, "resultJsonObject":Lorg/json/JSONObject;
    invoke-virtual {v0, v14, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 732
    invoke-virtual {v0, v13, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 733
    new-instance v6, Lorg/json/JSONObject;

    invoke-direct {v6}, Lorg/json/JSONObject;-><init>()V

    .line 734
    .local v6, "didPayloadObject":Lorg/json/JSONObject;
    const-string v7, "diag_req_value"

    invoke-virtual {v6, v7, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 735
    invoke-virtual {v0, v15, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 736
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v7
    :try_end_6
    .catch Lorg/json/JSONException; {:try_start_6 .. :try_end_6} :catch_6
    .catch Ljava/lang/NullPointerException; {:try_start_6 .. :try_end_6} :catch_6

    move-object v0, v7

    .line 740
    .end local v6    # "didPayloadObject":Lorg/json/JSONObject;
    .end local p1    # "json":Ljava/lang/String;
    .local v0, "json":Ljava/lang/String;
    move-object v2, v0

    move-object v6, v1

    move-object v7, v5

    move-object/from16 v5, v18

    move-object/from16 v8, v22

    goto/16 :goto_5

    .line 737
    .end local v0    # "json":Ljava/lang/String;
    .restart local p1    # "json":Ljava/lang/String;
    :catch_6
    move-exception v0

    .line 738
    .local v0, "e":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 739
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, " handleDbusCallback AI.diag.sigout Exception: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v10, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 740
    .end local v0    # "e":Ljava/lang/Exception;
    move-object v6, v1

    move-object v7, v5

    move-object/from16 v5, v18

    move-object/from16 v8, v22

    goto/16 :goto_5

    .line 743
    .end local v1    # "domain":Ljava/lang/String;
    .end local v5    # "messageid":Ljava/lang/String;
    .restart local v16    # "domain":Ljava/lang/String;
    .restart local v17    # "messageid":Ljava/lang/String;
    :cond_3
    :try_start_7
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 744
    .local v0, "jsonObject":Lorg/json/JSONObject;
    invoke-virtual {v0, v14}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1
    :try_end_7
    .catch Lorg/json/JSONException; {:try_start_7 .. :try_end_7} :catch_c

    move-object v6, v1

    .line 745
    .end local v16    # "domain":Ljava/lang/String;
    .local v6, "domain":Ljava/lang/String;
    :try_start_8
    invoke-virtual {v0, v13}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1
    :try_end_8
    .catch Lorg/json/JSONException; {:try_start_8 .. :try_end_8} :catch_b

    move-object v7, v1

    .line 746
    .end local v17    # "messageid":Ljava/lang/String;
    .restart local v7    # "messageid":Ljava/lang/String;
    :try_start_9
    invoke-virtual {v0, v15}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_4

    .line 747
    invoke-virtual {v0, v15}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1
    :try_end_9
    .catch Lorg/json/JSONException; {:try_start_9 .. :try_end_9} :catch_a

    move-object v8, v1

    .line 749
    .end local v22    # "payload":Lorg/json/JSONObject;
    .restart local v8    # "payload":Lorg/json/JSONObject;
    :try_start_a
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_a
    .catch Lorg/json/JSONException; {:try_start_a .. :try_end_a} :catch_8

    move-object/from16 v5, v18

    :try_start_b
    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, ", payload: "

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v10, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_b
    .catch Lorg/json/JSONException; {:try_start_b .. :try_end_b} :catch_7

    goto :goto_3

    .line 756
    .end local v0    # "jsonObject":Lorg/json/JSONObject;
    :catch_7
    move-exception v0

    goto :goto_4

    :catch_8
    move-exception v0

    move-object/from16 v5, v18

    goto :goto_4

    .line 753
    .end local v8    # "payload":Lorg/json/JSONObject;
    .restart local v0    # "jsonObject":Lorg/json/JSONObject;
    .restart local v22    # "payload":Lorg/json/JSONObject;
    :cond_4
    move-object/from16 v5, v18

    :try_start_c
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, ", payload is null"

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v10, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_c
    .catch Lorg/json/JSONException; {:try_start_c .. :try_end_c} :catch_9

    move-object/from16 v8, v22

    .line 767
    .end local v0    # "jsonObject":Lorg/json/JSONObject;
    .end local v22    # "payload":Lorg/json/JSONObject;
    .restart local v8    # "payload":Lorg/json/JSONObject;
    :goto_3
    goto :goto_5

    .line 756
    .end local v8    # "payload":Lorg/json/JSONObject;
    .restart local v22    # "payload":Lorg/json/JSONObject;
    :catch_9
    move-exception v0

    move-object/from16 v8, v22

    goto :goto_4

    :catch_a
    move-exception v0

    move-object/from16 v5, v18

    move-object/from16 v8, v22

    goto :goto_4

    .end local v7    # "messageid":Ljava/lang/String;
    .restart local v17    # "messageid":Ljava/lang/String;
    :catch_b
    move-exception v0

    move-object/from16 v5, v18

    move-object/from16 v7, v17

    move-object/from16 v8, v22

    goto :goto_4

    .end local v6    # "domain":Ljava/lang/String;
    .restart local v16    # "domain":Ljava/lang/String;
    :catch_c
    move-exception v0

    move-object/from16 v5, v18

    move-object/from16 v6, v16

    move-object/from16 v7, v17

    move-object/from16 v8, v22

    .line 757
    .end local v16    # "domain":Ljava/lang/String;
    .end local v17    # "messageid":Ljava/lang/String;
    .end local v22    # "payload":Lorg/json/JSONObject;
    .local v0, "e":Lorg/json/JSONException;
    .restart local v6    # "domain":Ljava/lang/String;
    .restart local v7    # "messageid":Ljava/lang/String;
    .restart local v8    # "payload":Lorg/json/JSONObject;
    :goto_4
    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    .line 759
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, " json error "

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lorg/json/JSONException;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v10, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 761
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, ""

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 762
    .end local v7    # "messageid":Ljava/lang/String;
    .local v1, "messageid":Ljava/lang/String;
    const-string v7, "PARTNUM_VERSION"

    invoke-static {v7, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_6

    move-object v7, v1

    .line 771
    .end local v0    # "e":Lorg/json/JSONException;
    .end local v1    # "messageid":Ljava/lang/String;
    .end local p1    # "json":Ljava/lang/String;
    .local v2, "json":Ljava/lang/String;
    .restart local v7    # "messageid":Ljava/lang/String;
    :goto_5
    move-object/from16 v9, p0

    iget-object v0, v9, Lcom/android/server/systemHMI/SystemHMIManagerService;->mInternalClassSystemHMIAction:Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;

    invoke-virtual {v0, v7, v8}, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->handleDbusCallbackAction(Ljava/lang/String;Lorg/json/JSONObject;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 772
    return-void

    .line 771
    :cond_5
    move-object v1, v6

    move-object/from16 v6, p4

    goto :goto_6

    .line 765
    .end local v2    # "json":Ljava/lang/String;
    .end local v7    # "messageid":Ljava/lang/String;
    .restart local v0    # "e":Lorg/json/JSONException;
    .restart local v1    # "messageid":Ljava/lang/String;
    .restart local p1    # "json":Ljava/lang/String;
    :cond_6
    move-object/from16 v9, p0

    return-void

    .line 775
    .end local v0    # "e":Lorg/json/JSONException;
    .end local v1    # "messageid":Ljava/lang/String;
    .restart local v7    # "messageid":Ljava/lang/String;
    :cond_7
    move-object/from16 v16, v6

    move-object/from16 v17, v7

    move-object/from16 v22, v8

    move-object/from16 v23, v9

    move-object v5, v11

    move-object v9, v1

    .end local v6    # "domain":Ljava/lang/String;
    .end local v7    # "messageid":Ljava/lang/String;
    .end local v8    # "payload":Lorg/json/JSONObject;
    .restart local v16    # "domain":Ljava/lang/String;
    .restart local v17    # "messageid":Ljava/lang/String;
    .restart local v22    # "payload":Lorg/json/JSONObject;
    move-object/from16 v0, p1

    .line 776
    .local v0, "tmpRetString":Ljava/lang/String;
    iget-object v1, v9, Lcom/android/server/systemHMI/SystemHMIManagerService;->mInternalClassSystemHMIAction:Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;

    move-object/from16 v6, p4

    invoke-virtual {v1, v0, v3, v4, v6}, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->receiveDbusDataFromPss(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[B)Z

    move-result v1

    if-eqz v1, :cond_8

    .line 777
    move-object v1, v0

    .line 779
    .end local p1    # "json":Ljava/lang/String;
    .local v1, "json":Ljava/lang/String;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, " handleDbusCallback receiveDbusDataFromPss tmpRetString = "

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v10, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    move-object v2, v1

    move-object/from16 v1, v16

    move-object/from16 v7, v17

    move-object/from16 v8, v22

    goto :goto_6

    .line 776
    .end local v1    # "json":Ljava/lang/String;
    .restart local p1    # "json":Ljava/lang/String;
    :cond_8
    move-object/from16 v1, v16

    move-object/from16 v7, v17

    move-object/from16 v8, v22

    .line 784
    .end local v0    # "tmpRetString":Ljava/lang/String;
    .end local v16    # "domain":Ljava/lang/String;
    .end local v17    # "messageid":Ljava/lang/String;
    .end local v22    # "payload":Lorg/json/JSONObject;
    .end local p1    # "json":Ljava/lang/String;
    .local v1, "domain":Ljava/lang/String;
    .restart local v2    # "json":Ljava/lang/String;
    .restart local v7    # "messageid":Ljava/lang/String;
    .restart local v8    # "payload":Lorg/json/JSONObject;
    :goto_6
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v11, v23

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v10, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 785
    if-eqz v1, :cond_a

    .line 786
    iget-object v0, v9, Lcom/android/server/systemHMI/SystemHMIManagerService;->mClientCallback:Ljava/util/Map;

    invoke-interface {v0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 787
    iget-object v0, v9, Lcom/android/server/systemHMI/SystemHMIManagerService;->mClientCallback:Ljava/util/Map;

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v11, v0

    check-cast v11, Landroid/os/RemoteCallbackList;

    .line 788
    .local v11, "callbackList":Landroid/os/RemoteCallbackList;, "Landroid/os/RemoteCallbackList<Landroid/app/systemHMI/ISystemHMICallback;>;"
    invoke-virtual {v11}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v12

    .line 791
    .local v12, "count":I
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, " handleDbusCallback onReceive count = "

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v13, ", domain: "

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ", result: "

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v10, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 794
    const/4 v0, 0x0

    move v5, v0

    .local v5, "i":I
    :goto_7
    if-ge v5, v12, :cond_9

    .line 796
    :try_start_d
    invoke-virtual {v11, v5}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v0

    check-cast v0, Landroid/app/systemHMI/ISystemHMICallback;

    invoke-interface {v0, v2}, Landroid/app/systemHMI/ISystemHMICallback;->onReceive(Ljava/lang/String;)V
    :try_end_d
    .catch Landroid/os/RemoteException; {:try_start_d .. :try_end_d} :catch_e
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_d} :catch_d

    goto :goto_8

    .line 799
    :catch_d
    move-exception v0

    .line 800
    .local v0, "e":Ljava/lang/Exception;
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "handleDbusCallback DbusCallback All Exception: "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-static {v10, v13}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_9

    .line 797
    .end local v0    # "e":Ljava/lang/Exception;
    :catch_e
    move-exception v0

    .line 798
    .local v0, "e":Landroid/os/RemoteException;
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "handleDbusCallback DbusCallback occur remote exception: "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Landroid/os/RemoteException;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-static {v10, v13}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 801
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_8
    nop

    .line 794
    :goto_9
    add-int/lit8 v5, v5, 0x1

    goto :goto_7

    .line 803
    .end local v5    # "i":I
    :cond_9
    invoke-virtual {v11}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    .line 804
    .end local v11    # "callbackList":Landroid/os/RemoteCallbackList;, "Landroid/os/RemoteCallbackList<Landroid/app/systemHMI/ISystemHMICallback;>;"
    .end local v12    # "count":I
    goto :goto_a

    .line 806
    :cond_a
    const-string v0, "handleDbusCallback domain is null"

    invoke-static {v10, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 808
    :cond_b
    :goto_a
    return-void
.end method

.method private handleOnGet(Ljava/lang/String;)V
    .locals 10
    .param p1, "jsonString"    # Ljava/lang/String;

    .line 636
    const-string v0, "SystemHMIManagerService"

    const/4 v1, 0x0

    .line 637
    .local v1, "domain":Ljava/lang/String;
    const/4 v2, 0x0

    .line 638
    .local v2, "msgId":Ljava/lang/String;
    const/4 v3, 0x0

    .line 640
    .local v3, "result":Ljava/lang/String;
    :try_start_0
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 641
    .local v4, "jsonObj":Lorg/json/JSONObject;
    const-string v5, "domain"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    move-object v1, v5

    .line 642
    const-string v5, "id"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    move-object v2, v5

    .line 644
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "get-> domain: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, ", id: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_1

    .line 651
    nop

    .line 653
    .end local v4    # "jsonObj":Lorg/json/JSONObject;
    const-string v4, ""

    .line 654
    .local v4, "tmpRetStr":Ljava/lang/String;
    iget-object v5, p0, Lcom/android/server/systemHMI/SystemHMIManagerService;->mInternalClassSystemHMIAction:Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;

    invoke-virtual {v5, v2, v4}, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->handleOnGetAction(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_3

    .line 655
    move-object v3, v4

    .line 660
    if-eqz v1, :cond_1

    .line 661
    iget-object v5, p0, Lcom/android/server/systemHMI/SystemHMIManagerService;->mClientCallback:Ljava/util/Map;

    invoke-interface {v5, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    .line 662
    iget-object v5, p0, Lcom/android/server/systemHMI/SystemHMIManagerService;->mClientCallback:Ljava/util/Map;

    invoke-interface {v5, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/os/RemoteCallbackList;

    .line 663
    .local v5, "callbackList":Landroid/os/RemoteCallbackList;, "Landroid/os/RemoteCallbackList<Landroid/app/systemHMI/ISystemHMICallback;>;"
    invoke-virtual {v5}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v6

    .line 664
    .local v6, "count":I
    const/4 v7, 0x0

    .local v7, "i":I
    :goto_0
    if-ge v7, v6, :cond_0

    .line 666
    :try_start_1
    invoke-virtual {v5, v7}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v8

    check-cast v8, Landroid/app/systemHMI/ISystemHMICallback;

    invoke-interface {v8, v3}, Landroid/app/systemHMI/ISystemHMICallback;->getState(Ljava/lang/String;)V
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_0

    .line 671
    goto :goto_1

    .line 667
    :catch_0
    move-exception v8

    .line 669
    .local v8, "e":Landroid/os/RemoteException;
    const-string v9, "get call occur remote exception"

    invoke-static {v0, v9}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 664
    .end local v8    # "e":Landroid/os/RemoteException;
    :goto_1
    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    .line 673
    .end local v7    # "i":I
    :cond_0
    invoke-virtual {v5}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    .line 674
    .end local v5    # "callbackList":Landroid/os/RemoteCallbackList;, "Landroid/os/RemoteCallbackList<Landroid/app/systemHMI/ISystemHMICallback;>;"
    .end local v6    # "count":I
    goto :goto_2

    .line 676
    :cond_1
    const-string v5, "handleOnGet domain is null"

    invoke-static {v0, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 678
    :cond_2
    :goto_2
    return-void

    .line 657
    :cond_3
    return-void

    .line 646
    .end local v4    # "tmpRetStr":Ljava/lang/String;
    :catch_1
    move-exception v4

    .line 648
    .local v4, "e":Lorg/json/JSONException;
    const-string v5, "get call occur json exception"

    invoke-static {v0, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 650
    return-void
.end method

.method private handleOnSet(Ljava/lang/String;)V
    .locals 27
    .param p1, "jsonString"    # Ljava/lang/String;

    .line 552
    move-object/from16 v1, p0

    const-string v0, "BX1E_EU set-> domain: "

    const-string v2, "SystemHMI"

    const-string v3, "payload"

    const-string v4, "SystemHMIManagerService"

    const/4 v5, 0x0

    .line 553
    .local v5, "domain":Ljava/lang/String;
    const/4 v6, 0x0

    .line 554
    .local v6, "msgId":Ljava/lang/String;
    const/4 v7, 0x0

    .line 555
    .local v7, "payload":Lorg/json/JSONObject;
    const/4 v8, 0x0

    .line 556
    .local v8, "pssPayload":Ljava/lang/String;
    const/4 v9, 0x0

    .line 557
    .local v9, "didData":Ljava/lang/String;
    const/4 v10, 0x0

    .line 559
    .local v10, "jsonBytes":[B
    :try_start_0
    new-instance v11, Lorg/json/JSONObject;

    move-object/from16 v12, p1

    invoke-direct {v11, v12}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 560
    .local v11, "jsonObj":Lorg/json/JSONObject;
    const-string v13, "domain"

    invoke-virtual {v11, v13}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    move-object v5, v13

    .line 561
    const-string v13, "id"

    invoke-virtual {v11, v13}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    move-object v6, v13

    .line 563
    invoke-virtual {v11, v3}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v13
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_c

    const-string v14, "set-> domain: "

    const-string v15, ", id: "

    if-nez v13, :cond_4

    .line 564
    :try_start_1
    sget-object v13, Lcom/android/server/systemHMI/SystemHMIManagerService;->projectValue:Ljava/lang/String;
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_c

    move-object/from16 v16, v7

    .end local v7    # "payload":Lorg/json/JSONObject;
    .local v16, "payload":Lorg/json/JSONObject;
    :try_start_2
    const-string v7, "BX1E_EU"

    invoke-virtual {v13, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7
    :try_end_2
    .catch Lorg/json/JSONException; {:try_start_2 .. :try_end_2} :catch_9

    const-string v13, "]: "

    move-object/from16 v17, v8

    .end local v8    # "pssPayload":Ljava/lang/String;
    .local v17, "pssPayload":Ljava/lang/String;
    const-string v8, ", jsonBytes["

    if-eqz v7, :cond_1

    :try_start_3
    const-string v7, "CSD_SEND_TIME_TO_VIP"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_1

    .line 566
    invoke-virtual {v11, v3}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3
    :try_end_3
    .catch Lorg/json/JSONException; {:try_start_3 .. :try_end_3} :catch_4

    move-object v7, v3

    .line 567
    .end local v16    # "payload":Lorg/json/JSONObject;
    .restart local v7    # "payload":Lorg/json/JSONObject;
    :try_start_4
    const-string v3, "year"

    invoke-virtual {v7, v3}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v3

    .line 568
    .local v3, "year":I
    const-string v14, "month"

    invoke-virtual {v7, v14}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v14
    :try_end_4
    .catch Lorg/json/JSONException; {:try_start_4 .. :try_end_4} :catch_3

    .line 569
    .local v14, "month":I
    move-object/from16 v24, v9

    .end local v9    # "didData":Ljava/lang/String;
    .local v24, "didData":Ljava/lang/String;
    :try_start_5
    const-string v9, "day"

    invoke-virtual {v7, v9}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v9
    :try_end_5
    .catch Lorg/json/JSONException; {:try_start_5 .. :try_end_5} :catch_2

    .line 570
    .local v9, "day":I
    move-object/from16 v25, v10

    .end local v10    # "jsonBytes":[B
    .local v25, "jsonBytes":[B
    :try_start_6
    const-string v10, "hour"

    invoke-virtual {v7, v10}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v10

    .line 571
    .local v10, "hour":I
    const-string v12, "minute"

    invoke-virtual {v7, v12}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v12

    .line 572
    .local v12, "minute":I
    const-string v1, "second"

    invoke-virtual {v7, v1}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v1
    :try_end_6
    .catch Lorg/json/JSONException; {:try_start_6 .. :try_end_6} :catch_1

    .line 573
    .local v1, "second":I
    move-object/from16 v16, v7

    .end local v7    # "payload":Lorg/json/JSONObject;
    .restart local v16    # "payload":Lorg/json/JSONObject;
    :try_start_7
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v26, v11

    .end local v11    # "jsonObj":Lorg/json/JSONObject;
    .local v26, "jsonObj":Lorg/json/JSONObject;
    const-string v11, ", year: "

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v11, ", month: "

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v11, ", day: "

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v11, ", hour: "

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v11, ", minute: "

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v11, ", second: "

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v4, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 574
    move/from16 v18, v3

    move/from16 v19, v14

    move/from16 v20, v9

    move/from16 v21, v10

    move/from16 v22, v12

    move/from16 v23, v1

    invoke-static/range {v18 .. v23}, Lcom/android/server/systemHMI/SystemHMIManagerService;->intToBytes(IIIIII)[B

    move-result-object v7
    :try_end_7
    .catch Lorg/json/JSONException; {:try_start_7 .. :try_end_7} :catch_b

    .line 575
    .end local v25    # "jsonBytes":[B
    .local v7, "jsonBytes":[B
    const/4 v11, 0x0

    .local v11, "i":I
    :goto_0
    move/from16 v18, v1

    .end local v1    # "second":I
    .local v18, "second":I
    :try_start_8
    array-length v1, v7

    if-ge v11, v1, :cond_0

    .line 576
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v19, v0

    aget-byte v0, v7, v11

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_8
    .catch Lorg/json/JSONException; {:try_start_8 .. :try_end_8} :catch_0

    .line 575
    add-int/lit8 v11, v11, 0x1

    move/from16 v1, v18

    move-object/from16 v0, v19

    goto :goto_0

    .line 578
    .end local v3    # "year":I
    .end local v9    # "day":I
    .end local v10    # "hour":I
    .end local v11    # "i":I
    .end local v12    # "minute":I
    .end local v14    # "month":I
    .end local v18    # "second":I
    :cond_0
    move-object v10, v7

    move-object/from16 v7, v16

    move-object/from16 v9, v24

    goto/16 :goto_2

    .line 595
    .end local v26    # "jsonObj":Lorg/json/JSONObject;
    :catch_0
    move-exception v0

    move-object v10, v7

    move-object/from16 v7, v16

    move-object/from16 v9, v24

    goto/16 :goto_3

    .end local v16    # "payload":Lorg/json/JSONObject;
    .local v7, "payload":Lorg/json/JSONObject;
    .restart local v25    # "jsonBytes":[B
    :catch_1
    move-exception v0

    move-object/from16 v16, v7

    move-object/from16 v9, v24

    move-object/from16 v10, v25

    .end local v7    # "payload":Lorg/json/JSONObject;
    .restart local v16    # "payload":Lorg/json/JSONObject;
    goto/16 :goto_3

    .end local v16    # "payload":Lorg/json/JSONObject;
    .end local v25    # "jsonBytes":[B
    .restart local v7    # "payload":Lorg/json/JSONObject;
    .local v10, "jsonBytes":[B
    :catch_2
    move-exception v0

    move-object/from16 v16, v7

    move-object/from16 v25, v10

    move-object/from16 v9, v24

    .end local v7    # "payload":Lorg/json/JSONObject;
    .end local v10    # "jsonBytes":[B
    .restart local v16    # "payload":Lorg/json/JSONObject;
    .restart local v25    # "jsonBytes":[B
    goto/16 :goto_3

    .end local v16    # "payload":Lorg/json/JSONObject;
    .end local v24    # "didData":Ljava/lang/String;
    .end local v25    # "jsonBytes":[B
    .restart local v7    # "payload":Lorg/json/JSONObject;
    .local v9, "didData":Ljava/lang/String;
    .restart local v10    # "jsonBytes":[B
    :catch_3
    move-exception v0

    move-object/from16 v16, v7

    move-object/from16 v24, v9

    move-object/from16 v25, v10

    .end local v7    # "payload":Lorg/json/JSONObject;
    .end local v9    # "didData":Ljava/lang/String;
    .end local v10    # "jsonBytes":[B
    .restart local v16    # "payload":Lorg/json/JSONObject;
    .restart local v24    # "didData":Ljava/lang/String;
    .restart local v25    # "jsonBytes":[B
    goto/16 :goto_3

    .end local v24    # "didData":Ljava/lang/String;
    .end local v25    # "jsonBytes":[B
    .restart local v9    # "didData":Ljava/lang/String;
    .restart local v10    # "jsonBytes":[B
    :catch_4
    move-exception v0

    move-object/from16 v24, v9

    move-object/from16 v25, v10

    move-object/from16 v7, v16

    .end local v9    # "didData":Ljava/lang/String;
    .end local v10    # "jsonBytes":[B
    .restart local v24    # "didData":Ljava/lang/String;
    .restart local v25    # "jsonBytes":[B
    goto/16 :goto_3

    .line 564
    .end local v24    # "didData":Ljava/lang/String;
    .end local v25    # "jsonBytes":[B
    .restart local v9    # "didData":Ljava/lang/String;
    .restart local v10    # "jsonBytes":[B
    .local v11, "jsonObj":Lorg/json/JSONObject;
    :cond_1
    move-object/from16 v24, v9

    move-object/from16 v25, v10

    move-object/from16 v26, v11

    .line 578
    .end local v9    # "didData":Ljava/lang/String;
    .end local v10    # "jsonBytes":[B
    .end local v11    # "jsonObj":Lorg/json/JSONObject;
    .restart local v24    # "didData":Ljava/lang/String;
    .restart local v25    # "jsonBytes":[B
    .restart local v26    # "jsonObj":Lorg/json/JSONObject;
    :try_start_9
    invoke-virtual {v6, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 579
    move-object/from16 v0, v26

    .end local v26    # "jsonObj":Lorg/json/JSONObject;
    .local v0, "jsonObj":Lorg/json/JSONObject;
    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1
    :try_end_9
    .catch Lorg/json/JSONException; {:try_start_9 .. :try_end_9} :catch_b

    move-object v7, v1

    .line 580
    .end local v16    # "payload":Lorg/json/JSONObject;
    .restart local v7    # "payload":Lorg/json/JSONObject;
    :try_start_a
    const-string v1, "systemhmi_resp_value"

    invoke-virtual {v7, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1
    :try_end_a
    .catch Lorg/json/JSONException; {:try_start_a .. :try_end_a} :catch_7

    move-object v9, v1

    .line 581
    .end local v24    # "didData":Ljava/lang/String;
    .restart local v9    # "didData":Ljava/lang/String;
    :try_start_b
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ", didData: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v4, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 582
    invoke-virtual {v9}, Ljava/lang/String;->getBytes()[B

    move-result-object v1
    :try_end_b
    .catch Lorg/json/JSONException; {:try_start_b .. :try_end_b} :catch_6

    move-object v10, v1

    .line 583
    .end local v25    # "jsonBytes":[B
    .restart local v10    # "jsonBytes":[B
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_1
    :try_start_c
    array-length v3, v10

    if-ge v1, v3, :cond_2

    .line 584
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v11, v10, v1

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_c
    .catch Lorg/json/JSONException; {:try_start_c .. :try_end_c} :catch_5

    .line 583
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .end local v1    # "i":I
    :cond_2
    goto/16 :goto_2

    .line 595
    .end local v0    # "jsonObj":Lorg/json/JSONObject;
    :catch_5
    move-exception v0

    goto/16 :goto_3

    .end local v10    # "jsonBytes":[B
    .restart local v25    # "jsonBytes":[B
    :catch_6
    move-exception v0

    move-object/from16 v10, v25

    goto/16 :goto_3

    .end local v9    # "didData":Ljava/lang/String;
    .restart local v24    # "didData":Ljava/lang/String;
    :catch_7
    move-exception v0

    move-object/from16 v9, v24

    move-object/from16 v10, v25

    goto/16 :goto_3

    .line 587
    .end local v7    # "payload":Lorg/json/JSONObject;
    .restart local v16    # "payload":Lorg/json/JSONObject;
    .restart local v26    # "jsonObj":Lorg/json/JSONObject;
    :cond_3
    move-object/from16 v0, v26

    .end local v26    # "jsonObj":Lorg/json/JSONObject;
    .restart local v0    # "jsonObj":Lorg/json/JSONObject;
    :try_start_d
    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->getBytes()[B

    move-result-object v1
    :try_end_d
    .catch Lorg/json/JSONException; {:try_start_d .. :try_end_d} :catch_b

    move-object v10, v1

    .line 588
    .end local v25    # "jsonBytes":[B
    .restart local v10    # "jsonBytes":[B
    :try_start_e
    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1
    :try_end_e
    .catch Lorg/json/JSONException; {:try_start_e .. :try_end_e} :catch_a

    move-object v7, v1

    .line 589
    .end local v16    # "payload":Lorg/json/JSONObject;
    .restart local v7    # "payload":Lorg/json/JSONObject;
    :try_start_f
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ", payload: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v4, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_f
    .catch Lorg/json/JSONException; {:try_start_f .. :try_end_f} :catch_8

    move-object/from16 v9, v24

    goto :goto_2

    .line 595
    .end local v0    # "jsonObj":Lorg/json/JSONObject;
    :catch_8
    move-exception v0

    move-object/from16 v9, v24

    goto :goto_3

    .end local v7    # "payload":Lorg/json/JSONObject;
    .end local v17    # "pssPayload":Ljava/lang/String;
    .end local v24    # "didData":Ljava/lang/String;
    .restart local v8    # "pssPayload":Ljava/lang/String;
    .restart local v9    # "didData":Ljava/lang/String;
    .restart local v16    # "payload":Lorg/json/JSONObject;
    :catch_9
    move-exception v0

    move-object/from16 v17, v8

    move-object/from16 v24, v9

    move-object/from16 v25, v10

    move-object/from16 v7, v16

    .end local v8    # "pssPayload":Ljava/lang/String;
    .end local v9    # "didData":Ljava/lang/String;
    .end local v10    # "jsonBytes":[B
    .restart local v17    # "pssPayload":Ljava/lang/String;
    .restart local v24    # "didData":Ljava/lang/String;
    .restart local v25    # "jsonBytes":[B
    goto :goto_3

    .line 592
    .end local v16    # "payload":Lorg/json/JSONObject;
    .end local v17    # "pssPayload":Ljava/lang/String;
    .end local v24    # "didData":Ljava/lang/String;
    .end local v25    # "jsonBytes":[B
    .restart local v7    # "payload":Lorg/json/JSONObject;
    .restart local v8    # "pssPayload":Ljava/lang/String;
    .restart local v9    # "didData":Ljava/lang/String;
    .restart local v10    # "jsonBytes":[B
    .restart local v11    # "jsonObj":Lorg/json/JSONObject;
    :cond_4
    move-object/from16 v16, v7

    move-object/from16 v17, v8

    move-object/from16 v24, v9

    move-object/from16 v25, v10

    move-object v0, v11

    .end local v7    # "payload":Lorg/json/JSONObject;
    .end local v8    # "pssPayload":Ljava/lang/String;
    .end local v9    # "didData":Ljava/lang/String;
    .end local v10    # "jsonBytes":[B
    .end local v11    # "jsonObj":Lorg/json/JSONObject;
    .restart local v0    # "jsonObj":Lorg/json/JSONObject;
    .restart local v16    # "payload":Lorg/json/JSONObject;
    .restart local v17    # "pssPayload":Ljava/lang/String;
    .restart local v24    # "didData":Ljava/lang/String;
    .restart local v25    # "jsonBytes":[B
    :try_start_10
    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->getBytes()[B

    move-result-object v1
    :try_end_10
    .catch Lorg/json/JSONException; {:try_start_10 .. :try_end_10} :catch_b

    move-object v10, v1

    .line 593
    .end local v25    # "jsonBytes":[B
    .restart local v10    # "jsonBytes":[B
    :try_start_11
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " , payload is null"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v4, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_11
    .catch Lorg/json/JSONException; {:try_start_11 .. :try_end_11} :catch_a

    move-object/from16 v7, v16

    move-object/from16 v9, v24

    .line 600
    .end local v0    # "jsonObj":Lorg/json/JSONObject;
    .end local v16    # "payload":Lorg/json/JSONObject;
    .end local v24    # "didData":Ljava/lang/String;
    .restart local v7    # "payload":Lorg/json/JSONObject;
    .restart local v9    # "didData":Ljava/lang/String;
    :goto_2
    goto :goto_4

    .line 595
    .end local v7    # "payload":Lorg/json/JSONObject;
    .end local v9    # "didData":Ljava/lang/String;
    .restart local v16    # "payload":Lorg/json/JSONObject;
    .restart local v24    # "didData":Ljava/lang/String;
    :catch_a
    move-exception v0

    move-object/from16 v7, v16

    move-object/from16 v9, v24

    goto :goto_3

    .end local v10    # "jsonBytes":[B
    .restart local v25    # "jsonBytes":[B
    :catch_b
    move-exception v0

    move-object/from16 v7, v16

    move-object/from16 v9, v24

    move-object/from16 v10, v25

    goto :goto_3

    .end local v16    # "payload":Lorg/json/JSONObject;
    .end local v17    # "pssPayload":Ljava/lang/String;
    .end local v24    # "didData":Ljava/lang/String;
    .end local v25    # "jsonBytes":[B
    .restart local v7    # "payload":Lorg/json/JSONObject;
    .restart local v8    # "pssPayload":Ljava/lang/String;
    .restart local v9    # "didData":Ljava/lang/String;
    .restart local v10    # "jsonBytes":[B
    :catch_c
    move-exception v0

    move-object/from16 v16, v7

    move-object/from16 v17, v8

    move-object/from16 v24, v9

    move-object/from16 v25, v10

    .line 596
    .end local v8    # "pssPayload":Ljava/lang/String;
    .local v0, "e":Lorg/json/JSONException;
    .restart local v17    # "pssPayload":Ljava/lang/String;
    :goto_3
    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    .line 598
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "handleOnSet set call occur json exception e "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lorg/json/JSONException;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v4, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 602
    .end local v0    # "e":Lorg/json/JSONException;
    :goto_4
    move-object/from16 v1, p0

    iget-object v0, v1, Lcom/android/server/systemHMI/SystemHMIManagerService;->mInterfaceDomain:Ljava/util/Map;

    invoke-interface {v0, v5}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 603
    iget-object v0, v1, Lcom/android/server/systemHMI/SystemHMIManagerService;->mDbus:Lcom/yfvet/javadbus/Dbus;

    if-eqz v0, :cond_a

    .line 604
    iget v0, v1, Lcom/android/server/systemHMI/SystemHMIManagerService;->mDbusConnectState:I

    const/4 v3, 0x3

    const-string v8, ", msgId = "

    const-string v11, ", mMber = "

    if-eq v0, v3, :cond_5

    .line 606
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "handleOnSet set  domain = "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v1, Lcom/android/server/systemHMI/SystemHMIManagerService;->mInterfaceDomain:Ljava/util/Map;

    invoke-interface {v3, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " dbus not connect! mDbusConnectState = "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, v1, Lcom/android/server/systemHMI/SystemHMIManagerService;->mDbusConnectState:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 609
    :cond_5
    invoke-virtual {v6, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v2, " success! mDbusConnectState = "

    const-string v3, " failed!"

    const-string v12, ", mDbusConnectState = "

    const-string v13, "handleOnSet set domain = "

    if-eqz v0, :cond_7

    .line 610
    iget-object v0, v1, Lcom/android/server/systemHMI/SystemHMIManagerService;->mDbus:Lcom/yfvet/javadbus/Dbus;

    array-length v8, v10

    const-string v11, "AI.diag.sigin"

    invoke-virtual {v0, v11, v6, v8, v10}, Lcom/yfvet/javadbus/Dbus;->Send(Ljava/lang/String;Ljava/lang/String;I[B)Z

    move-result v0

    const-string v8, ", mMber = AI.diag.sigin, msgId = "

    if-eqz v0, :cond_6

    .line 611
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, v1, Lcom/android/server/systemHMI/SystemHMIManagerService;->mDbusConnectState:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_5

    .line 613
    :cond_6
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, v1, Lcom/android/server/systemHMI/SystemHMIManagerService;->mDbusConnectState:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_5

    .line 616
    :cond_7
    iget-object v0, v1, Lcom/android/server/systemHMI/SystemHMIManagerService;->mDbus:Lcom/yfvet/javadbus/Dbus;

    iget-object v14, v1, Lcom/android/server/systemHMI/SystemHMIManagerService;->mInterfaceDomain:Ljava/util/Map;

    invoke-interface {v14, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/String;

    array-length v15, v10

    invoke-virtual {v0, v14, v6, v15, v10}, Lcom/yfvet/javadbus/Dbus;->Send(Ljava/lang/String;Ljava/lang/String;I[B)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 617
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v1, Lcom/android/server/systemHMI/SystemHMIManagerService;->mInterfaceDomain:Ljava/util/Map;

    invoke-interface {v3, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, v1, Lcom/android/server/systemHMI/SystemHMIManagerService;->mDbusConnectState:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_5

    .line 619
    :cond_8
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v1, Lcom/android/server/systemHMI/SystemHMIManagerService;->mInterfaceDomain:Ljava/util/Map;

    invoke-interface {v2, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, v1, Lcom/android/server/systemHMI/SystemHMIManagerService;->mDbusConnectState:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_5

    .line 624
    :cond_9
    const-string v0, "PssSave"

    invoke-virtual {v5, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a

    .line 625
    iget-object v0, v1, Lcom/android/server/systemHMI/SystemHMIManagerService;->mInternalClassSystemHMIAction:Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;

    invoke-virtual {v0, v5, v6, v7, v10}, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->sendDbusDataForPss(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;[B)Z

    .line 628
    :cond_a
    :goto_5
    return-void
.end method

.method public static intToBytes(IIIIII)[B
    .locals 3
    .param p0, "year"    # I
    .param p1, "month"    # I
    .param p2, "day"    # I
    .param p3, "hour"    # I
    .param p4, "minute"    # I
    .param p5, "second"    # I

    .line 1843
    const/16 v0, 0x18

    new-array v0, v0, [B

    .line 1844
    .local v0, "timeData":[B
    shr-int/lit8 v1, p0, 0x18

    and-int/lit16 v1, v1, 0xff

    int-to-byte v1, v1

    const/4 v2, 0x3

    aput-byte v1, v0, v2

    .line 1845
    shr-int/lit8 v1, p0, 0x10

    and-int/lit16 v1, v1, 0xff

    int-to-byte v1, v1

    const/4 v2, 0x2

    aput-byte v1, v0, v2

    .line 1846
    shr-int/lit8 v1, p0, 0x8

    and-int/lit16 v1, v1, 0xff

    int-to-byte v1, v1

    const/4 v2, 0x1

    aput-byte v1, v0, v2

    .line 1847
    and-int/lit16 v1, p0, 0xff

    int-to-byte v1, v1

    const/4 v2, 0x0

    aput-byte v1, v0, v2

    .line 1849
    shr-int/lit8 v1, p1, 0x18

    and-int/lit16 v1, v1, 0xff

    int-to-byte v1, v1

    const/4 v2, 0x7

    aput-byte v1, v0, v2

    .line 1850
    shr-int/lit8 v1, p1, 0x10

    and-int/lit16 v1, v1, 0xff

    int-to-byte v1, v1

    const/4 v2, 0x6

    aput-byte v1, v0, v2

    .line 1851
    shr-int/lit8 v1, p1, 0x8

    and-int/lit16 v1, v1, 0xff

    int-to-byte v1, v1

    const/4 v2, 0x5

    aput-byte v1, v0, v2

    .line 1852
    and-int/lit16 v1, p1, 0xff

    int-to-byte v1, v1

    const/4 v2, 0x4

    aput-byte v1, v0, v2

    .line 1854
    shr-int/lit8 v1, p2, 0x18

    and-int/lit16 v1, v1, 0xff

    int-to-byte v1, v1

    const/16 v2, 0xb

    aput-byte v1, v0, v2

    .line 1855
    shr-int/lit8 v1, p2, 0x10

    and-int/lit16 v1, v1, 0xff

    int-to-byte v1, v1

    const/16 v2, 0xa

    aput-byte v1, v0, v2

    .line 1856
    shr-int/lit8 v1, p2, 0x8

    and-int/lit16 v1, v1, 0xff

    int-to-byte v1, v1

    const/16 v2, 0x9

    aput-byte v1, v0, v2

    .line 1857
    and-int/lit16 v1, p2, 0xff

    int-to-byte v1, v1

    const/16 v2, 0x8

    aput-byte v1, v0, v2

    .line 1859
    shr-int/lit8 v1, p3, 0x18

    and-int/lit16 v1, v1, 0xff

    int-to-byte v1, v1

    const/16 v2, 0xf

    aput-byte v1, v0, v2

    .line 1860
    shr-int/lit8 v1, p3, 0x10

    and-int/lit16 v1, v1, 0xff

    int-to-byte v1, v1

    const/16 v2, 0xe

    aput-byte v1, v0, v2

    .line 1861
    shr-int/lit8 v1, p3, 0x8

    and-int/lit16 v1, v1, 0xff

    int-to-byte v1, v1

    const/16 v2, 0xd

    aput-byte v1, v0, v2

    .line 1862
    and-int/lit16 v1, p3, 0xff

    int-to-byte v1, v1

    const/16 v2, 0xc

    aput-byte v1, v0, v2

    .line 1864
    shr-int/lit8 v1, p4, 0x18

    and-int/lit16 v1, v1, 0xff

    int-to-byte v1, v1

    const/16 v2, 0x13

    aput-byte v1, v0, v2

    .line 1865
    shr-int/lit8 v1, p4, 0x10

    and-int/lit16 v1, v1, 0xff

    int-to-byte v1, v1

    const/16 v2, 0x12

    aput-byte v1, v0, v2

    .line 1866
    shr-int/lit8 v1, p4, 0x8

    and-int/lit16 v1, v1, 0xff

    int-to-byte v1, v1

    const/16 v2, 0x11

    aput-byte v1, v0, v2

    .line 1867
    and-int/lit16 v1, p4, 0xff

    int-to-byte v1, v1

    const/16 v2, 0x10

    aput-byte v1, v0, v2

    .line 1869
    shr-int/lit8 v1, p5, 0x18

    and-int/lit16 v1, v1, 0xff

    int-to-byte v1, v1

    const/16 v2, 0x17

    aput-byte v1, v0, v2

    .line 1870
    shr-int/lit8 v1, p5, 0x10

    and-int/lit16 v1, v1, 0xff

    int-to-byte v1, v1

    const/16 v2, 0x16

    aput-byte v1, v0, v2

    .line 1871
    shr-int/lit8 v1, p5, 0x8

    and-int/lit16 v1, v1, 0xff

    int-to-byte v1, v1

    const/16 v2, 0x15

    aput-byte v1, v0, v2

    .line 1872
    and-int/lit16 v1, p5, 0xff

    int-to-byte v1, v1

    const/16 v2, 0x14

    aput-byte v1, v0, v2

    .line 1873
    return-object v0
.end method

.method private registerDbusCallback()V
    .locals 2

    .line 429
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, " registerDbusCallback mDbusConnectState = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/systemHMI/SystemHMIManagerService;->mDbusConnectState:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SystemHMIManagerService"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 432
    iget v0, p0, Lcom/android/server/systemHMI/SystemHMIManagerService;->mDbusConnectState:I

    if-nez v0, :cond_0

    .line 433
    iget-object v0, p0, Lcom/android/server/systemHMI/SystemHMIManagerService;->mSystemHMIDbusActionThreadHandler:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    .line 434
    .local v0, "msg":Landroid/os/Message;
    iget-object v1, p0, Lcom/android/server/systemHMI/SystemHMIManagerService;->mSystemHMIDbusActionThreadHandler:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 436
    .end local v0    # "msg":Landroid/os/Message;
    :cond_0
    return-void
.end method

.method private registerOtherService()V
    .locals 1

    .line 472
    iget-object v0, p0, Lcom/android/server/systemHMI/SystemHMIManagerService;->mInternalClassSystemHMIAction:Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;

    invoke-virtual {v0}, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->registerOtherService()V

    .line 473
    return-void
.end method

.method private sendDbusStateDisConnectMsg(Ljava/lang/String;Z)V
    .locals 2
    .param p1, "ifName"    # Ljava/lang/String;
    .param p2, "isReconnect"    # Z

    .line 1013
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "sendDbusStateDisConnectMsg ifName = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " isReconnect = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SystemHMIManagerService"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1016
    if-eqz p2, :cond_0

    const-string v0, "systemhmi.out.to.android"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1017
    iget-object v0, p0, Lcom/android/server/systemHMI/SystemHMIManagerService;->mSystemHMIDbusActionThreadHandler:Landroid/os/Handler;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    .line 1018
    .local v0, "msg":Landroid/os/Message;
    iget-object v1, p0, Lcom/android/server/systemHMI/SystemHMIManagerService;->mSystemHMIDbusActionThreadHandler:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 1020
    .end local v0    # "msg":Landroid/os/Message;
    :cond_0
    return-void
.end method

.method private unRegisterDbusCallback()V
    .locals 2

    .line 459
    const-string v0, "SystemHMIManagerService"

    const-string v1, " unRegisterDbusCallback"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 461
    const/4 v0, 0x0

    iput v0, p0, Lcom/android/server/systemHMI/SystemHMIManagerService;->mDbusConnectState:I

    .line 462
    iget-object v0, p0, Lcom/android/server/systemHMI/SystemHMIManagerService;->mSystemHMIDbusActionThreadHandler:Landroid/os/Handler;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    .line 463
    .local v0, "msg":Landroid/os/Message;
    iget-object v1, p0, Lcom/android/server/systemHMI/SystemHMIManagerService;->mSystemHMIDbusActionThreadHandler:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 464
    return-void
.end method


# virtual methods
.method public get(Ljava/lang/String;)Z
    .locals 3
    .param p1, "jsonString"    # Ljava/lang/String;

    .line 299
    iget-object v0, p0, Lcom/android/server/systemHMI/SystemHMIManagerService;->mSystemHMIDispatchMsgHandler:Landroid/os/Handler;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    .line 300
    .local v0, "msg":Landroid/os/Message;
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    .line 301
    .local v1, "bundle":Landroid/os/Bundle;
    const-string v2, "getJsonString"

    invoke-virtual {v1, v2, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 302
    invoke-virtual {v0, v1}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    .line 303
    iget-object v2, p0, Lcom/android/server/systemHMI/SystemHMIManagerService;->mSystemHMIDispatchMsgHandler:Landroid/os/Handler;

    invoke-virtual {v2, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 305
    const/4 v2, 0x1

    return v2
.end method

.method public set(Ljava/lang/String;)Z
    .locals 8
    .param p1, "jsonString"    # Ljava/lang/String;

    .line 274
    const/4 v0, 0x0

    .line 275
    .local v0, "msgId":Ljava/lang/String;
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    move-result v1

    .line 276
    .local v1, "pid":I
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v2

    .line 277
    .local v2, "tid":I
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "set pid: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ", tid: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ", jsonString: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "SystemHMIManagerService"

    invoke-static {v4, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 279
    const/4 v3, 0x1

    :try_start_0
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 280
    .local v4, "jsonObj":Lorg/json/JSONObject;
    const-string v5, "id"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    move-object v0, v5

    .line 281
    const-string v5, "CSD_READ_TIME_REQUEST"

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    .line 282
    sget-boolean v5, Lcom/android/server/systemHMI/SystemHMIManagerService;->isDbusRegisteSuccess:Z

    if-nez v5, :cond_0

    .line 283
    const/4 v3, 0x0

    return v3

    .line 286
    :cond_0
    iget-object v5, p0, Lcom/android/server/systemHMI/SystemHMIManagerService;->mSystemHMIDispatchMsgHandler:Landroid/os/Handler;

    invoke-virtual {v5, v3}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v5

    .line 287
    .local v5, "msg":Landroid/os/Message;
    new-instance v6, Landroid/os/Bundle;

    invoke-direct {v6}, Landroid/os/Bundle;-><init>()V

    .line 288
    .local v6, "bundle":Landroid/os/Bundle;
    const-string v7, "setJsonString"

    invoke-virtual {v6, v7, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 289
    invoke-virtual {v5, v6}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    .line 290
    iget-object v7, p0, Lcom/android/server/systemHMI/SystemHMIManagerService;->mSystemHMIDispatchMsgHandler:Landroid/os/Handler;

    invoke-virtual {v7, v5}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 293
    nop

    .end local v4    # "jsonObj":Lorg/json/JSONObject;
    .end local v5    # "msg":Landroid/os/Message;
    .end local v6    # "bundle":Landroid/os/Bundle;
    goto :goto_0

    .line 291
    :catch_0
    move-exception v4

    .line 292
    .local v4, "e":Lorg/json/JSONException;
    invoke-virtual {v4}, Lorg/json/JSONException;->printStackTrace()V

    .line 294
    .end local v4    # "e":Lorg/json/JSONException;
    :goto_0
    return v3
.end method

.method public subscribe(Landroid/app/systemHMI/ISystemHMICallback;)Z
    .locals 5
    .param p1, "cb"    # Landroid/app/systemHMI/ISystemHMICallback;

    .line 310
    const/4 v0, 0x0

    .line 312
    .local v0, "domain":Ljava/lang/String;
    const-string v1, "SystemHMIManagerService"

    if-eqz p1, :cond_0

    .line 314
    :try_start_0
    invoke-interface {p1}, Landroid/app/systemHMI/ISystemHMICallback;->getDomainId()Ljava/lang/String;

    move-result-object v2

    move-object v0, v2

    goto :goto_0

    .line 320
    :catch_0
    move-exception v2

    goto :goto_1

    .line 317
    :cond_0
    const-string v2, "ISystemHMICallback is null on subscribe"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 322
    :goto_0
    goto :goto_2

    .line 321
    .local v2, "e":Landroid/os/RemoteException;
    :goto_1
    const-string v3, "subscribe call occur remote exception"

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 324
    .end local v2    # "e":Landroid/os/RemoteException;
    :goto_2
    if-eqz v0, :cond_3

    .line 326
    iget-object v2, p0, Lcom/android/server/systemHMI/SystemHMIManagerService;->mClientCallback:Ljava/util/Map;

    invoke-interface {v2, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 327
    iget-object v2, p0, Lcom/android/server/systemHMI/SystemHMIManagerService;->mClientCallback:Ljava/util/Map;

    invoke-interface {v2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/RemoteCallbackList;

    .local v2, "callbackList":Landroid/os/RemoteCallbackList;, "Landroid/os/RemoteCallbackList<Landroid/app/systemHMI/ISystemHMICallback;>;"
    goto :goto_3

    .line 329
    .end local v2    # "callbackList":Landroid/os/RemoteCallbackList;, "Landroid/os/RemoteCallbackList<Landroid/app/systemHMI/ISystemHMICallback;>;"
    :cond_1
    new-instance v2, Landroid/os/RemoteCallbackList;

    invoke-direct {v2}, Landroid/os/RemoteCallbackList;-><init>()V

    .line 330
    .restart local v2    # "callbackList":Landroid/os/RemoteCallbackList;, "Landroid/os/RemoteCallbackList<Landroid/app/systemHMI/ISystemHMICallback;>;"
    nop

    .line 331
    iget-object v3, p0, Lcom/android/server/systemHMI/SystemHMIManagerService;->mClientCallback:Ljava/util/Map;

    invoke-interface {v3, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 337
    :goto_3
    if-eqz p1, :cond_2

    .line 338
    invoke-virtual {v2, p1}, Landroid/os/RemoteCallbackList;->register(Landroid/os/IInterface;)Z

    .line 340
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, " 292register subscribe success cb = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 343
    .end local v2    # "callbackList":Landroid/os/RemoteCallbackList;, "Landroid/os/RemoteCallbackList<Landroid/app/systemHMI/ISystemHMICallback;>;"
    :cond_2
    goto :goto_4

    .line 344
    :cond_3
    const-string v2, "subscribe domain is null"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 346
    :goto_4
    const/4 v1, 0x1

    return v1
.end method

.method public unsubscribe(Landroid/app/systemHMI/ISystemHMICallback;)Z
    .locals 5
    .param p1, "cb"    # Landroid/app/systemHMI/ISystemHMICallback;

    .line 351
    const/4 v0, 0x0

    .line 353
    .local v0, "domain":Ljava/lang/String;
    const-string v1, "SystemHMIManagerService"

    if-eqz p1, :cond_0

    .line 354
    :try_start_0
    invoke-interface {p1}, Landroid/app/systemHMI/ISystemHMICallback;->getDomainId()Ljava/lang/String;

    move-result-object v2

    move-object v0, v2

    goto :goto_0

    .line 360
    :catch_0
    move-exception v2

    goto :goto_1

    .line 357
    :cond_0
    const-string v2, "ISystemHMICallback is null on unsubscribe"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 364
    :goto_0
    goto :goto_2

    .line 362
    .local v2, "e":Landroid/os/RemoteException;
    :goto_1
    const-string v3, "unsubscribe call occur remote exception"

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 366
    .end local v2    # "e":Landroid/os/RemoteException;
    :goto_2
    if-eqz v0, :cond_2

    .line 368
    iget-object v2, p0, Lcom/android/server/systemHMI/SystemHMIManagerService;->mClientCallback:Ljava/util/Map;

    invoke-interface {v2, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 369
    iget-object v2, p0, Lcom/android/server/systemHMI/SystemHMIManagerService;->mClientCallback:Ljava/util/Map;

    invoke-interface {v2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/RemoteCallbackList;

    .line 370
    .local v2, "callbackList":Landroid/os/RemoteCallbackList;, "Landroid/os/RemoteCallbackList<Landroid/app/systemHMI/ISystemHMICallback;>;"
    if-eqz p1, :cond_1

    .line 371
    invoke-virtual {v2, p1}, Landroid/os/RemoteCallbackList;->unregister(Landroid/os/IInterface;)Z

    .line 373
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, " 321unregister subscribe success cb = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 377
    .end local v2    # "callbackList":Landroid/os/RemoteCallbackList;, "Landroid/os/RemoteCallbackList<Landroid/app/systemHMI/ISystemHMICallback;>;"
    :cond_1
    goto :goto_3

    .line 378
    :cond_2
    const-string v2, "unsubscribe domain is null"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 380
    :goto_3
    const/4 v1, 0x1

    return v1
.end method
