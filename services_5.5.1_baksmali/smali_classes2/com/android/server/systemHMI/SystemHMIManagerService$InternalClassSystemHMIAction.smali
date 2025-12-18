.class public Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;
.super Ljava/lang/Object;
.source "SystemHMIManagerService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/systemHMI/SystemHMIManagerService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xc
    name = "InternalClassSystemHMIAction"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction$SystemHMIServiceReceiver;
    }
.end annotation


# static fields
.field private static final ACTION_DBUS_READY:Ljava/lang/String; = "action.systemhmi.dbus.ready"

.field private static final ACTION_DBUS_READY_READ:Ljava/lang/String; = "action.systemhmi.dbus.ready.read"

.field private static final PSS_BLOCK_ID:Ljava/lang/String; = "PssBlockId"

.field private static final PSS_CLIENT_ID:Ljava/lang/String; = "PssClientId"

.field private static final PSS_DATA:Ljava/lang/String; = "PssData"

.field private static final PSS_DATA_LENGTH:Ljava/lang/String; = "PssDataLength"

.field private static final PSS_DATA_OFFSET:Ljava/lang/String; = "PssDataOffset"

.field private static final PSS_RESULT_STATUS:Ljava/lang/String; = "PssResultStatus"

.field private static final PSS_VERSION_NUMBER:Ljava/lang/String; = "PssVersionNumber"

.field private static final SIGNLREADREQUEST:Ljava/lang/String; = "SignlReadRequest"

.field private static final SIGNLREADRESPONSE:Ljava/lang/String; = "SignlReadResponse"

.field private static final SIGNLWRITEREQUEST:Ljava/lang/String; = "SignlWriteRequest"

.field private static final SIGNLWRITERESPONSE:Ljava/lang/String; = "SignlWriteResponse"

.field private static final START_PARKING_SETTING_APP:Ljava/lang/String; = "ecarx.intent.action.ECARX_PARKING_SETTINGS"

.field private static final STREAM_MIC:I = 0x64


# instance fields
.field private MIC_STATE_HOLD:I

.field private MIC_STATE_IDLE:I

.field private TAG:Ljava/lang/String;

.field private final index:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private mAudioManager:Landroid/media/AudioManager;

.field private mCarNotifyData:Lcom/android/server/systemHMI/data/CarNotifyData;

.field private mDVRData:Lcom/android/server/systemHMI/data/DVRData;

.field private mMediaData:Lcom/android/server/systemHMI/data/MediaData;

.field private mNotificationManager:Landroid/app/NotificationManager;

.field private mOuter:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/android/server/systemHMI/SystemHMIManagerService;",
            ">;"
        }
    .end annotation
.end field

.field private mSystemHMIRecevier:Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction$SystemHMIServiceReceiver;


# direct methods
.method public constructor <init>(Lcom/android/server/systemHMI/SystemHMIManagerService;)V
    .locals 3
    .param p1, "service"    # Lcom/android/server/systemHMI/SystemHMIManagerService;

    .line 1058
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1023
    const-string v0, "InternalClassSystemHMIAction"

    iput-object v0, p0, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->TAG:Ljava/lang/String;

    .line 1030
    const/4 v0, 0x1

    iput v0, p0, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->MIC_STATE_HOLD:I

    .line 1031
    const/4 v0, 0x2

    iput v0, p0, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->MIC_STATE_IDLE:I

    .line 1039
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->index:Ljava/util/ArrayList;

    .line 1059
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->mOuter:Ljava/lang/ref/WeakReference;

    .line 1060
    new-instance v0, Lcom/android/server/systemHMI/data/CarNotifyData;

    invoke-direct {v0}, Lcom/android/server/systemHMI/data/CarNotifyData;-><init>()V

    iput-object v0, p0, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->mCarNotifyData:Lcom/android/server/systemHMI/data/CarNotifyData;

    .line 1061
    new-instance v0, Lcom/android/server/systemHMI/data/DVRData;

    invoke-direct {v0}, Lcom/android/server/systemHMI/data/DVRData;-><init>()V

    iput-object v0, p0, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->mDVRData:Lcom/android/server/systemHMI/data/DVRData;

    .line 1062
    new-instance v0, Lcom/android/server/systemHMI/data/MediaData;

    invoke-direct {v0}, Lcom/android/server/systemHMI/data/MediaData;-><init>()V

    iput-object v0, p0, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->mMediaData:Lcom/android/server/systemHMI/data/MediaData;

    .line 1064
    new-instance v0, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction$SystemHMIServiceReceiver;

    invoke-direct {v0, p0}, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction$SystemHMIServiceReceiver;-><init>(Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;)V

    iput-object v0, p0, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->mSystemHMIRecevier:Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction$SystemHMIServiceReceiver;

    .line 1065
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 1066
    .local v0, "filter":Landroid/content/IntentFilter;
    const-string v1, "android.bluetooth.headsetclient.profile.action.AG_CALL_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 1067
    const-string v1, "android.media.STREAM_MUTE_CHANGED_ACTION"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 1068
    iget-object v1, p0, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->mOuter:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/systemHMI/SystemHMIManagerService;

    invoke-static {v1}, Lcom/android/server/systemHMI/SystemHMIManagerService;->access$1400(Lcom/android/server/systemHMI/SystemHMIManagerService;)Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->mSystemHMIRecevier:Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction$SystemHMIServiceReceiver;

    invoke-virtual {v1, v2, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 1069
    return-void
.end method

.method private ReplayMuteStatus(Ljava/lang/String;Ljava/lang/String;III)V
    .locals 5
    .param p1, "domain"    # Ljava/lang/String;
    .param p2, "message"    # Ljava/lang/String;
    .param p3, "sourceType"    # I
    .param p4, "isMix"    # I
    .param p5, "isMute"    # I

    .line 1720
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 1721
    .local v0, "jsonObject":Lorg/json/JSONObject;
    const-string v1, "domain"

    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1722
    const-string v1, "id"

    invoke-virtual {v0, v1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1723
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 1724
    .local v1, "payload":Lorg/json/JSONObject;
    const-string v2, "sourceType"

    invoke-virtual {v1, v2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1725
    const-string v2, "isMix"

    invoke-virtual {v1, v2, p4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1726
    const-string v2, "isMute"

    invoke-virtual {v1, v2, p5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1727
    const-string v2, "payload"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1728
    iget-object v2, p0, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->mOuter:Ljava/lang/ref/WeakReference;

    invoke-virtual {v2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/systemHMI/SystemHMIManagerService;

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/android/server/systemHMI/SystemHMIManagerService;->set(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 1730
    iget-object v2, p0, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "ReplayMuteStatus set json success jsonObject="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 1734
    :cond_0
    iget-object v2, p0, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "ReplayMuteStatus set json failed jsonObject="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1739
    .end local v0    # "jsonObject":Lorg/json/JSONObject;
    .end local v1    # "payload":Lorg/json/JSONObject;
    :goto_0
    goto :goto_1

    .line 1737
    :catch_0
    move-exception v0

    .line 1738
    .local v0, "e":Lorg/json/JSONException;
    iget-object v1, p0, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "ReplayMuteStatus json error"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1740
    .end local v0    # "e":Lorg/json/JSONException;
    :goto_1
    return-void
.end method

.method static synthetic access$1200(Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;)V
    .locals 0
    .param p0, "x0"    # Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;

    .line 1022
    invoke-direct {p0}, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->sendDbusReady()V

    return-void
.end method

.method static synthetic access$1300(Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;)V
    .locals 0
    .param p0, "x0"    # Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;

    .line 1022
    invoke-direct {p0}, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->readDbusReady()V

    return-void
.end method

.method static synthetic access$1600(Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;)Ljava/lang/ref/WeakReference;
    .locals 1
    .param p0, "x0"    # Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;

    .line 1022
    iget-object v0, p0, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->mOuter:Ljava/lang/ref/WeakReference;

    return-object v0
.end method

.method static synthetic access$1700(Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;

    .line 1022
    iget-object v0, p0, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$1800(Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;Ljava/lang/String;Ljava/lang/String;III)V
    .locals 0
    .param p0, "x0"    # Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;
    .param p1, "x1"    # Ljava/lang/String;
    .param p2, "x2"    # Ljava/lang/String;
    .param p3, "x3"    # I
    .param p4, "x4"    # I
    .param p5, "x5"    # I

    .line 1022
    invoke-direct/range {p0 .. p5}, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->ReplayMuteStatus(Ljava/lang/String;Ljava/lang/String;III)V

    return-void
.end method

.method public static byteArrayToInt([B)I
    .locals 4
    .param p0, "b"    # [B

    .line 1176
    const/4 v0, 0x3

    aget-byte v0, p0, v0

    const/4 v1, 0x2

    aget-byte v1, p0, v1

    const/4 v2, 0x1

    aget-byte v2, p0, v2

    const/4 v3, 0x0

    aget-byte v3, p0, v3

    invoke-static {v0, v1, v2, v3}, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->getIntFromBytes(BBBB)I

    move-result v0

    return v0
.end method

.method public static bytesToInt([B)I
    .locals 3
    .param p0, "bytes"    # [B

    .line 1199
    const/4 v0, 0x0

    .line 1200
    .local v0, "result":I
    const/4 v1, 0x0

    aget-byte v1, p0, v1

    shl-int/lit8 v1, v1, 0x8

    const v2, 0xff00

    and-int/2addr v1, v2

    const/4 v2, 0x1

    aget-byte v2, p0, v2

    and-int/lit16 v2, v2, 0xff

    or-int v0, v1, v2

    .line 1201
    return v0
.end method

.method public static getIntFromBytes(BBBB)I
    .locals 2
    .param p0, "high_h"    # B
    .param p1, "high_l"    # B
    .param p2, "low_h"    # B
    .param p3, "low_l"    # B

    .line 1167
    and-int/lit16 v0, p0, 0xff

    shl-int/lit8 v0, v0, 0x18

    and-int/lit16 v1, p1, 0xff

    shl-int/lit8 v1, v1, 0x10

    or-int/2addr v0, v1

    and-int/lit16 v1, p2, 0xff

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    and-int/lit16 v1, p3, 0xff

    or-int/2addr v0, v1

    return v0
.end method

.method public static intToByte4(I)[B
    .locals 3
    .param p0, "i"    # I

    .line 1185
    const/4 v0, 0x4

    new-array v0, v0, [B

    .line 1186
    .local v0, "targets":[B
    shr-int/lit8 v1, p0, 0x18

    and-int/lit16 v1, v1, 0xff

    int-to-byte v1, v1

    const/4 v2, 0x3

    aput-byte v1, v0, v2

    .line 1187
    shr-int/lit8 v1, p0, 0x10

    and-int/lit16 v1, v1, 0xff

    int-to-byte v1, v1

    const/4 v2, 0x2

    aput-byte v1, v0, v2

    .line 1188
    shr-int/lit8 v1, p0, 0x8

    and-int/lit16 v1, v1, 0xff

    int-to-byte v1, v1

    const/4 v2, 0x1

    aput-byte v1, v0, v2

    .line 1189
    and-int/lit16 v1, p0, 0xff

    int-to-byte v1, v1

    const/4 v2, 0x0

    aput-byte v1, v0, v2

    .line 1190
    return-object v0
.end method

.method private readDbusReady()V
    .locals 3

    .line 1802
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 1803
    .local v0, "intent":Landroid/content/Intent;
    const-string v1, "action.systemhmi.dbus.ready.read"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 1805
    const/high16 v1, 0x10000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 1807
    iget-object v1, p0, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->mOuter:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/systemHMI/SystemHMIManagerService;

    invoke-static {v1}, Lcom/android/server/systemHMI/SystemHMIManagerService;->access$1400(Lcom/android/server/systemHMI/SystemHMIManagerService;)Landroid/content/Context;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;Ljava/lang/String;)V

    .line 1809
    iget-object v1, p0, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->TAG:Ljava/lang/String;

    const-string v2, "readDbusReady()"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1811
    return-void
.end method

.method private sendDbusReady()V
    .locals 3

    .line 1786
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 1787
    .local v0, "intent":Landroid/content/Intent;
    const-string v1, "action.systemhmi.dbus.ready"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 1789
    const/high16 v1, 0x10000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 1791
    iget-object v1, p0, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->mOuter:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/systemHMI/SystemHMIManagerService;

    invoke-static {v1}, Lcom/android/server/systemHMI/SystemHMIManagerService;->access$1400(Lcom/android/server/systemHMI/SystemHMIManagerService;)Landroid/content/Context;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;Ljava/lang/String;)V

    .line 1793
    iget-object v1, p0, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->TAG:Ljava/lang/String;

    const-string v2, "qliu: sendDbusReady()"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1795
    return-void
.end method

.method private startNaviAppAndSearchAdress(I)Z
    .locals 4
    .param p1, "mode"    # I

    .line 1828
    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    .line 1829
    new-instance v1, Landroid/content/Intent;

    const-string v2, "com.ecarx.hud.navi.GO_SERVICE_AREA"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 1830
    .local v1, "intent":Landroid/content/Intent;
    const-string v2, "com.ecarx.naviwidget"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 1831
    iget-object v2, p0, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->mOuter:Ljava/lang/ref/WeakReference;

    invoke-virtual {v2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/systemHMI/SystemHMIManagerService;

    invoke-static {v2}, Lcom/android/server/systemHMI/SystemHMIManagerService;->access$1400(Lcom/android/server/systemHMI/SystemHMIManagerService;)Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    .line 1833
    iget-object v2, p0, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->TAG:Ljava/lang/String;

    const-string v3, "NAVI_ON_OPEN_DEVICE_AND_SERACH_ADDRESS_INTENT"

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1835
    return v0

    .line 1837
    .end local v1    # "intent":Landroid/content/Intent;
    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method private startParkingSettingApp()V
    .locals 4

    .line 1816
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 1817
    .local v0, "intent":Landroid/content/Intent;
    new-instance v1, Landroid/content/ComponentName;

    const-string v2, "com.geely.pma.settings"

    const-string v3, "com.geely.pma.settings.SettingsActivity"

    invoke-direct {v1, v2, v3}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 1818
    .local v1, "setting":Landroid/content/ComponentName;
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 1819
    const-string v2, "ecarx.intent.action.ECARX_PARKING_SETTINGS"

    invoke-virtual {v0, v2}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 1820
    const/high16 v2, 0x10000000

    invoke-virtual {v0, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 1821
    iget-object v2, p0, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->mOuter:Ljava/lang/ref/WeakReference;

    invoke-virtual {v2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/systemHMI/SystemHMIManagerService;

    invoke-static {v2}, Lcom/android/server/systemHMI/SystemHMIManagerService;->access$1400(Lcom/android/server/systemHMI/SystemHMIManagerService;)Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 1823
    iget-object v2, p0, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->TAG:Ljava/lang/String;

    const-string v3, "START_PARKING_SETTING_APP"

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1825
    return-void
.end method


# virtual methods
.method public buildValue(Ljava/lang/String;)Ljava/util/Collection;
    .locals 9
    .param p1, "pssData"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Collection<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 1129
    const-string v0, "["

    const-string v1, ""

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "]"

    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    .line 1131
    .local v0, "oringal":Ljava/lang/String;
    iget-object v1, p0, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "buildValue:  oringal     "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1133
    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 1134
    .local v1, "split":[Ljava/lang/String;
    array-length v2, v1

    .line 1136
    .local v2, "length":I
    iget-object v3, p0, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "buildValue: length:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1138
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 1140
    .local v3, "dataContainer":Ljava/util/Collection;, "Ljava/util/Collection<Ljava/lang/Object;>;"
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_0
    if-ge v4, v2, :cond_2

    .line 1141
    :try_start_0
    aget-object v5, v1, v4

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    .line 1143
    .local v5, "value":Ljava/lang/String;
    iget-object v6, p0, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "buildValue: i---> "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, "    value:-->"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1145
    const-string v6, "false"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_0

    .line 1146
    const/4 v6, 0x0

    invoke-static {v6}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    invoke-interface {v3, v6}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 1147
    :cond_0
    const-string v6, "true"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    .line 1148
    const/4 v6, 0x1

    invoke-static {v6}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    invoke-interface {v3, v6}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 1150
    :cond_1
    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6

    .line 1151
    .local v6, "result":I
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v3, v7}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 1140
    .end local v5    # "value":Ljava/lang/String;
    .end local v6    # "result":I
    :goto_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 1154
    .end local v4    # "i":I
    :catch_0
    move-exception v4

    .line 1155
    .local v4, "e":Ljava/lang/Exception;
    iget-object v5, p0, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "buildValue error ! error is "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1156
    invoke-interface {v3}, Ljava/util/Collection;->clear()V

    goto :goto_2

    .line 1157
    .end local v4    # "e":Ljava/lang/Exception;
    :cond_2
    nop

    .line 1158
    :goto_2
    return-object v3
.end method

.method public doSystemHMISelfAction()V
    .locals 11

    .line 1101
    iget-object v0, p0, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->mAudioManager:Landroid/media/AudioManager;

    if-eqz v0, :cond_0

    .line 1102
    invoke-virtual {v0}, Landroid/media/AudioManager;->isMicrophoneMute()Z

    move-result v0

    .line 1103
    .local v0, "tmpMicMuteMode":Z
    const/16 v4, 0x64

    const/4 v5, 0x0

    const-string v2, "Global"

    const-string v3, "DEVICE_SOURCE_TYPE_MUTE_NOTIFY"

    move-object v1, p0

    move v6, v0

    invoke-direct/range {v1 .. v6}, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->ReplayMuteStatus(Ljava/lang/String;Ljava/lang/String;III)V

    .line 1105
    iget-object v1, p0, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->mAudioManager:Landroid/media/AudioManager;

    const/4 v2, 0x2

    invoke-virtual {v1, v2}, Landroid/media/AudioManager;->isStreamMute(I)Z

    move-result v1

    .line 1106
    .local v1, "tmpRingMuteMode":Z
    const/4 v6, 0x2

    const/4 v7, 0x0

    const-string v4, "Global"

    const-string v5, "DEVICE_SOURCE_TYPE_MUTE_NOTIFY"

    move-object v3, p0

    move v8, v1

    invoke-direct/range {v3 .. v8}, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->ReplayMuteStatus(Ljava/lang/String;Ljava/lang/String;III)V

    .line 1108
    iget-object v2, p0, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->mAudioManager:Landroid/media/AudioManager;

    const/4 v3, 0x3

    invoke-virtual {v2, v3}, Landroid/media/AudioManager;->isStreamMute(I)Z

    move-result v2

    .line 1109
    .local v2, "tmpMusicMuteMode":Z
    const/4 v7, 0x3

    const/4 v8, 0x0

    const-string v5, "Global"

    const-string v6, "DEVICE_SOURCE_TYPE_MUTE_NOTIFY"

    move-object v4, p0

    move v9, v2

    invoke-direct/range {v4 .. v9}, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->ReplayMuteStatus(Ljava/lang/String;Ljava/lang/String;III)V

    .line 1111
    iget-object v3, p0, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->mAudioManager:Landroid/media/AudioManager;

    const/16 v4, 0xf

    invoke-virtual {v3, v4}, Landroid/media/AudioManager;->isStreamMute(I)Z

    move-result v3

    .line 1112
    .local v3, "tmpNaviMuteMode":Z
    const/16 v8, 0xf

    const/4 v9, 0x0

    const-string v6, "Global"

    const-string v7, "DEVICE_SOURCE_TYPE_MUTE_NOTIFY"

    move-object v5, p0

    move v10, v3

    invoke-direct/range {v5 .. v10}, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->ReplayMuteStatus(Ljava/lang/String;Ljava/lang/String;III)V

    .line 1113
    .end local v0    # "tmpMicMuteMode":Z
    .end local v1    # "tmpRingMuteMode":Z
    .end local v2    # "tmpMusicMuteMode":Z
    .end local v3    # "tmpNaviMuteMode":Z
    goto :goto_0

    .line 1115
    :cond_0
    iget-object v0, p0, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->TAG:Ljava/lang/String;

    const-string v1, " doSystemHMIManagerServiceSelfAction mInternalClassSystemHMIAction == null !!! "

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1117
    :goto_0
    return-void
.end method

.method public handleDbusCallbackAction(Ljava/lang/String;Lorg/json/JSONObject;)Z
    .locals 19
    .param p1, "messageid"    # Ljava/lang/String;
    .param p2, "payload"    # Lorg/json/JSONObject;

    .line 1489
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    const-string v0, "SystemHMIID"

    const-string v4, "screen_on_timestamp"

    const-string v5, ""

    new-instance v6, Lcom/android/gson/Gson;

    invoke-direct {v6}, Lcom/android/gson/Gson;-><init>()V

    .line 1490
    .local v6, "gson":Lcom/android/gson/Gson;
    iget-object v7, v1, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->TAG:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "handleDbusCallbackAction messageid: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, ", payload: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1491
    const/4 v7, 0x0

    if-eqz v2, :cond_14

    .line 1492
    const/4 v8, -0x1

    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->hashCode()I

    move-result v9

    const/4 v11, 0x1

    sparse-switch v9, :sswitch_data_0

    :cond_0
    goto :goto_0

    :sswitch_0
    const-string v9, "PARKING_ACTION_CONTROL"

    invoke-virtual {v2, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_0

    const/4 v8, 0x4

    goto :goto_0

    :sswitch_1
    const-string v9, "DEVICE_SOURCE_TYPE_MUTE_CONTROL"

    invoke-virtual {v2, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_0

    const/4 v8, 0x3

    goto :goto_0

    :sswitch_2
    const-string v9, "CSD_SCREEN_STATE_CHANGE_CONTROL"

    invoke-virtual {v2, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_0

    const/4 v8, 0x5

    goto :goto_0

    :sswitch_3
    const-string v9, "CAR_NOTIFICATION_DISPLAY_NOTIFY"

    invoke-virtual {v2, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_0

    move v8, v7

    goto :goto_0

    :sswitch_4
    const-string v9, "MEDIA_SOURCE_TYPE_SELECTED_CONTROL"

    invoke-virtual {v2, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_0

    const/4 v8, 0x2

    goto :goto_0

    :sswitch_5
    const-string v9, "NAVI_ON_OPEN_DEVICE_AND_SERACH_ADDRESS"

    invoke-virtual {v2, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_0

    const/4 v8, 0x6

    goto :goto_0

    :sswitch_6
    const-string v9, "DVR_ENTER_MODE_NOTIFY"

    invoke-virtual {v2, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_0

    move v8, v11

    :goto_0
    const-string v9, " update media notify failed "

    const-string v12, "sourceType"

    const-string v13, " payload = "

    packed-switch v8, :pswitch_data_0

    .line 1691
    iget-object v0, v1, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "handleDbusCallbackAction defaul messageid:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1693
    const/4 v3, 0x0

    return v3

    .line 1674
    :pswitch_0
    if-eqz v3, :cond_1

    .line 1675
    :try_start_0
    const-string v0, "mode"

    invoke-virtual {v3, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    .line 1677
    .local v0, "mode":I
    iget-object v4, v1, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "handleDbusCallbackAction NAVI_ON_OPEN_DEVICE_AND_SERACH_ADDRESS mode = "

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1678
    invoke-direct {v1, v0}, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->startNaviAppAndSearchAdress(I)Z

    move-result v4

    return v4

    .line 1681
    .end local v0    # "mode":I
    :cond_1
    iget-object v0, v1, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->TAG:Ljava/lang/String;

    const-string v4, "handleDbusCallbackAction NAVI_ON_OPEN_DEVICE_AND_SERACH_ADDRESS payload is null"

    invoke-static {v0, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 1687
    goto :goto_1

    .line 1684
    :catch_0
    move-exception v0

    .line 1686
    .local v0, "e":Ljava/lang/Exception;
    iget-object v4, v1, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "handleDbusCallbackAction NAVI_ON_OPEN_DEVICE_AND_SERACH_ADDRESS "

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1688
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_1
    return v7

    .line 1650
    :pswitch_1
    if-eqz v3, :cond_3

    .line 1651
    :try_start_1
    const-string v0, "state"

    invoke-virtual {v3, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    .line 1653
    .local v0, "state":I
    iget-object v5, v1, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->TAG:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "handleDbusCallbackAction CSD_SCREEN_STATE_CHANGE_CONTROL state = "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v5, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1654
    if-ne v0, v11, :cond_2

    .line 1656
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    .line 1658
    .local v8, "time":J
    iget-object v5, v1, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->TAG:Ljava/lang/String;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "handleDbusCallbackAction CSD_SCREEN_STATE_CHANGE_CONTROL time = "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v5, v10}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1659
    iget-object v5, v1, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->mOuter:Ljava/lang/ref/WeakReference;

    invoke-virtual {v5}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/server/systemHMI/SystemHMIManagerService;

    invoke-static {v5}, Lcom/android/server/systemHMI/SystemHMIManagerService;->access$1400(Lcom/android/server/systemHMI/SystemHMIManagerService;)Landroid/content/Context;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v5

    const-wide/16 v10, 0x0

    invoke-static {v10, v11}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v10

    invoke-static {v5, v4, v10}, Landroid/provider/Settings$Secure;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    .line 1660
    iget-object v5, v1, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->mOuter:Ljava/lang/ref/WeakReference;

    invoke-virtual {v5}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/server/systemHMI/SystemHMIManagerService;

    invoke-static {v5}, Lcom/android/server/systemHMI/SystemHMIManagerService;->access$1400(Lcom/android/server/systemHMI/SystemHMIManagerService;)Landroid/content/Context;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v5

    invoke-static {v8, v9}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v10

    invoke-static {v5, v4, v10}, Landroid/provider/Settings$Secure;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    .line 1662
    .end local v0    # "state":I
    .end local v8    # "time":J
    :cond_2
    goto :goto_2

    .line 1664
    :cond_3
    iget-object v0, v1, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->TAG:Ljava/lang/String;

    const-string v4, "handleDbusCallbackAction CSD_SCREEN_STATE_CHANGE_CONTROL payload is null"

    invoke-static {v0, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 1670
    :goto_2
    goto :goto_3

    .line 1667
    :catch_1
    move-exception v0

    .line 1669
    .local v0, "e":Ljava/lang/Exception;
    iget-object v4, v1, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "handleDbusCallbackAction CSD_SCREEN_STATE_CHANGE_CONTROL "

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1671
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_3
    return v7

    .line 1631
    :pswitch_2
    if-eqz v3, :cond_5

    .line 1632
    :try_start_2
    const-string v0, "action"

    invoke-virtual {v3, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    .line 1634
    .local v0, "action":I
    iget-object v4, v1, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "handleDbusCallbackAction PARKING_ACTION_CONTROL action = "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1635
    if-nez v0, :cond_4

    .line 1636
    invoke-direct/range {p0 .. p0}, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->startParkingSettingApp()V

    .line 1638
    .end local v0    # "action":I
    :cond_4
    goto :goto_4

    .line 1640
    :cond_5
    iget-object v0, v1, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->TAG:Ljava/lang/String;

    const-string v4, "handleDbusCallbackAction PARKING_ACTION_CONTROL payload is null"

    invoke-static {v0, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    .line 1646
    :goto_4
    goto :goto_5

    .line 1643
    :catch_2
    move-exception v0

    .line 1645
    .local v0, "e":Ljava/lang/Exception;
    iget-object v4, v1, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "handleDbusCallbackAction PARKING_ACTION_CONTROL "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1647
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_5
    return v11

    .line 1592
    :pswitch_3
    if-eqz v3, :cond_e

    .line 1593
    :try_start_3
    invoke-virtual {v3, v12}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    .line 1594
    .local v0, "sourceType":I
    const-string v4, "isMute"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v4

    .line 1595
    .local v4, "isMute":I
    const-string v5, "isMix"

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v5

    .line 1596
    .local v5, "isMix":I
    iget-object v8, v1, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->mAudioManager:Landroid/media/AudioManager;

    if-nez v8, :cond_6

    .line 1598
    iget-object v7, v1, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->TAG:Ljava/lang/String;

    const-string v8, " DEVICE_SOURCE_TYPE_MUTE_CONTROL mAudioManager is null"

    invoke-static {v7, v8}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1600
    return v11

    .line 1602
    :cond_6
    const/16 v8, 0x64

    if-ne v5, v11, :cond_a

    .line 1603
    if-ne v0, v8, :cond_8

    .line 1604
    iget-object v8, v1, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->mAudioManager:Landroid/media/AudioManager;

    if-nez v4, :cond_7

    move v10, v7

    goto :goto_6

    :cond_7
    move v10, v11

    :goto_6
    invoke-virtual {v8, v10}, Landroid/media/AudioManager;->setMicrophoneMute(Z)V

    goto :goto_a

    .line 1606
    :cond_8
    iget-object v8, v1, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->mAudioManager:Landroid/media/AudioManager;

    if-nez v4, :cond_9

    move v10, v7

    goto :goto_7

    :cond_9
    move v10, v11

    :goto_7
    invoke-virtual {v8, v0, v10}, Landroid/media/AudioManager;->setStreamMute(IZ)V

    goto :goto_a

    .line 1609
    :cond_a
    if-ne v0, v8, :cond_c

    .line 1610
    iget-object v8, v1, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->mAudioManager:Landroid/media/AudioManager;

    if-nez v4, :cond_b

    move v10, v7

    goto :goto_8

    :cond_b
    move v10, v11

    :goto_8
    invoke-virtual {v8, v10}, Landroid/media/AudioManager;->setMicrophoneMute(Z)V

    goto :goto_a

    .line 1612
    :cond_c
    iget-object v8, v1, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->mAudioManager:Landroid/media/AudioManager;

    if-nez v4, :cond_d

    move v10, v7

    goto :goto_9

    :cond_d
    move v10, v11

    :goto_9
    invoke-virtual {v8, v0, v10}, Landroid/media/AudioManager;->setStreamMute(IZ)V

    .line 1615
    .end local v0    # "sourceType":I
    .end local v4    # "isMute":I
    .end local v5    # "isMix":I
    :goto_a
    goto :goto_b

    .line 1617
    :cond_e
    iget-object v0, v1, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->TAG:Ljava/lang/String;

    const-string v4, " set media mute filed payload is null"

    invoke-static {v0, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1621
    :goto_b
    iget-object v0, v1, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, " recive media mute notify payload = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {p2 .. p2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_3

    .line 1623
    return v7

    .line 1624
    :catch_3
    move-exception v0

    .line 1626
    .local v0, "e":Ljava/lang/Exception;
    iget-object v4, v1, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1627
    return v11

    .line 1573
    .end local v0    # "e":Ljava/lang/Exception;
    :pswitch_4
    if-eqz v3, :cond_f

    .line 1574
    :try_start_4
    invoke-virtual {v3, v12}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    .line 1575
    .local v0, "sourceType":I
    iget-object v4, v1, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->mMediaData:Lcom/android/server/systemHMI/data/MediaData;

    invoke-virtual {v4, v0}, Lcom/android/server/systemHMI/data/MediaData;->setSourceType(I)V

    .line 1576
    .end local v0    # "sourceType":I
    goto :goto_c

    .line 1578
    :cond_f
    iget-object v0, v1, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->TAG:Ljava/lang/String;

    const-string v4, " set media data filed payload is null"

    invoke-static {v0, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1582
    :goto_c
    iget-object v0, v1, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, " recive media notify  ="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v1, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->mMediaData:Lcom/android/server/systemHMI/data/MediaData;

    invoke-virtual {v6, v5}, Lcom/android/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {p2 .. p2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_4

    .line 1584
    return v7

    .line 1585
    :catch_4
    move-exception v0

    .line 1587
    .local v0, "e":Ljava/lang/Exception;
    iget-object v4, v1, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1588
    return v11

    .line 1554
    .end local v0    # "e":Ljava/lang/Exception;
    :pswitch_5
    if-eqz v3, :cond_10

    .line 1555
    :try_start_5
    const-string v0, "Record_Mode"

    invoke-virtual {v3, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    .line 1556
    .local v0, "recordMode":I
    iget-object v4, v1, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->mDVRData:Lcom/android/server/systemHMI/data/DVRData;

    invoke-virtual {v4, v0}, Lcom/android/server/systemHMI/data/DVRData;->setRecord_Mode(I)V

    .line 1557
    .end local v0    # "recordMode":I
    goto :goto_d

    .line 1559
    :cond_10
    iget-object v0, v1, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->TAG:Ljava/lang/String;

    const-string v4, " set DVR data filed payload is null"

    invoke-static {v0, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1563
    :goto_d
    iget-object v0, v1, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, " recive mDVRData notify  ="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v1, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->mDVRData:Lcom/android/server/systemHMI/data/DVRData;

    invoke-virtual {v6, v5}, Lcom/android/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {p2 .. p2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_5

    .line 1565
    return v7

    .line 1566
    :catch_5
    move-exception v0

    .line 1568
    .local v0, "e":Ljava/lang/Exception;
    iget-object v4, v1, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, " update mDVRData notify failed "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1569
    return v11

    .line 1495
    .end local v0    # "e":Ljava/lang/Exception;
    :pswitch_6
    if-eqz v3, :cond_13

    .line 1496
    :try_start_6
    const-string v4, "Notification_Id"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v4

    .line 1497
    .local v4, "notifyId":I
    const-string v8, "Symbol_Id"

    invoke-virtual {v3, v8}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v8

    .line 1498
    .local v8, "symbolId":I
    const-string v9, "Text_Id"

    invoke-virtual {v3, v9}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v9

    .line 1500
    .local v9, "textId":I
    iget-object v12, v1, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->mCarNotifyData:Lcom/android/server/systemHMI/data/CarNotifyData;

    invoke-virtual {v12, v4}, Lcom/android/server/systemHMI/data/CarNotifyData;->setNotification_Id(I)V

    .line 1501
    iget-object v12, v1, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->mCarNotifyData:Lcom/android/server/systemHMI/data/CarNotifyData;

    invoke-virtual {v12, v8}, Lcom/android/server/systemHMI/data/CarNotifyData;->setSymbol_Id(I)V

    .line 1502
    iget-object v12, v1, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->mCarNotifyData:Lcom/android/server/systemHMI/data/CarNotifyData;

    invoke-virtual {v12, v9}, Lcom/android/server/systemHMI/data/CarNotifyData;->setText_Id(I)V

    .line 1503
    new-instance v12, Landroid/app/Notification$Builder;

    iget-object v14, v1, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->mOuter:Ljava/lang/ref/WeakReference;

    invoke-virtual {v14}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lcom/android/server/systemHMI/SystemHMIManagerService;

    invoke-static {v14}, Lcom/android/server/systemHMI/SystemHMIManagerService;->access$1400(Lcom/android/server/systemHMI/SystemHMIManagerService;)Landroid/content/Context;

    move-result-object v14

    invoke-direct {v12, v14}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;)V

    .line 1504
    .local v12, "builder":Landroid/app/Notification$Builder;
    new-instance v14, Landroid/os/Bundle;

    invoke-direct {v14}, Landroid/os/Bundle;-><init>()V

    .line 1505
    .local v14, "extras":Landroid/os/Bundle;
    invoke-static {}, Lcom/android/server/systemHMI/data/CarNotificationInfoManager;->getInstance()Lcom/android/server/systemHMI/data/CarNotificationInfoManager;

    move-result-object v15

    invoke-virtual {v15, v4}, Lcom/android/server/systemHMI/data/CarNotificationInfoManager;->getCarNotificationInfo(I)Lcom/android/server/systemHMI/data/CarNotificationInfo;

    move-result-object v15

    .line 1506
    .local v15, "carNotificationInfo":Lcom/android/server/systemHMI/data/CarNotificationInfo;
    iget-object v11, v1, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->TAG:Ljava/lang/String;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "handleDbusCallbackAction carNotificationInfo: "

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v11, v7}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_6

    .line 1507
    const-string v7, "CarNotification"

    const-string v11, "CONTENT"

    const-string v10, "TITLE"

    const-string v3, "CAR"

    move/from16 v16, v8

    .end local v8    # "symbolId":I
    .local v16, "symbolId":I
    const-string v8, "TYPE"

    if-eqz v15, :cond_11

    .line 1508
    :try_start_7
    invoke-virtual {v14, v8, v3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 1509
    invoke-virtual {v15}, Lcom/android/server/systemHMI/data/CarNotificationInfo;->getNotification_Title()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v14, v10, v3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 1510
    invoke-virtual {v15}, Lcom/android/server/systemHMI/data/CarNotificationInfo;->getNotification_Content()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v14, v11, v3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 1511
    invoke-virtual {v15}, Lcom/android/server/systemHMI/data/CarNotificationInfo;->getNotification_Title()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v12, v3}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v3

    .line 1512
    const v5, 0x108008a

    invoke-virtual {v3, v5}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object v3

    .line 1513
    invoke-virtual {v15}, Lcom/android/server/systemHMI/data/CarNotificationInfo;->getNotification_Content()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v3

    invoke-virtual {v3, v14}, Landroid/app/Notification$Builder;->setExtras(Landroid/os/Bundle;)Landroid/app/Notification$Builder;

    move-result-object v3

    .line 1514
    invoke-virtual {v3, v7}, Landroid/app/Notification$Builder;->setGroup(Ljava/lang/String;)Landroid/app/Notification$Builder;

    move-result-object v3

    .line 1515
    const/4 v5, 0x0

    invoke-virtual {v3, v5}, Landroid/app/Notification$Builder;->setGroupSummary(Z)Landroid/app/Notification$Builder;

    move/from16 v17, v9

    move-object/from16 v18, v15

    goto :goto_e

    .line 1518
    :cond_11
    move/from16 v17, v9

    .end local v9    # "textId":I
    .local v17, "textId":I
    iget-object v9, v1, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->TAG:Ljava/lang/String;

    move-object/from16 v18, v15

    .end local v15    # "carNotificationInfo":Lcom/android/server/systemHMI/data/CarNotificationInfo;
    .local v18, "carNotificationInfo":Lcom/android/server/systemHMI/data/CarNotificationInfo;
    const-string v15, "carNotificationInfo is null"

    invoke-static {v9, v15}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1519
    invoke-virtual {v14, v8, v3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 1520
    invoke-virtual {v14, v10, v5}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 1521
    invoke-virtual {v14, v11, v5}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 1522
    invoke-virtual {v12, v5}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v3

    .line 1523
    const v8, 0x108008a

    invoke-virtual {v3, v8}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object v3

    .line 1524
    invoke-virtual {v3, v5}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v3

    invoke-virtual {v3, v14}, Landroid/app/Notification$Builder;->setExtras(Landroid/os/Bundle;)Landroid/app/Notification$Builder;

    move-result-object v3

    .line 1525
    invoke-virtual {v3, v7}, Landroid/app/Notification$Builder;->setGroup(Ljava/lang/String;)Landroid/app/Notification$Builder;

    move-result-object v3

    .line 1526
    const/4 v5, 0x0

    invoke-virtual {v3, v5}, Landroid/app/Notification$Builder;->setGroupSummary(Z)Landroid/app/Notification$Builder;

    .line 1529
    :goto_e
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v5, 0x1a

    if-lt v3, v5, :cond_12

    .line 1530
    new-instance v3, Landroid/app/NotificationChannel;

    const-string v5, "SystemHMIName"

    const/4 v7, 0x3

    invoke-direct {v3, v0, v5, v7}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    .line 1531
    .local v3, "notificationChannel":Landroid/app/NotificationChannel;
    iget-object v5, v1, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->mNotificationManager:Landroid/app/NotificationManager;

    invoke-virtual {v5, v3}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    .line 1532
    invoke-virtual {v12, v0}, Landroid/app/Notification$Builder;->setChannelId(Ljava/lang/String;)Landroid/app/Notification$Builder;

    .line 1534
    .end local v3    # "notificationChannel":Landroid/app/NotificationChannel;
    :cond_12
    iget-object v0, v1, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->mNotificationManager:Landroid/app/NotificationManager;

    invoke-virtual {v12}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object v3

    invoke-virtual {v0, v4, v3}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V

    .line 1536
    iget-object v0, v1, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->TAG:Ljava/lang/String;

    const-string v3, " recive car notify mCarNotifyData and send car notify success"

    invoke-static {v0, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1538
    nop

    .end local v4    # "notifyId":I
    .end local v12    # "builder":Landroid/app/Notification$Builder;
    .end local v14    # "extras":Landroid/os/Bundle;
    .end local v16    # "symbolId":I
    .end local v17    # "textId":I
    .end local v18    # "carNotificationInfo":Lcom/android/server/systemHMI/data/CarNotificationInfo;
    goto :goto_f

    .line 1540
    :cond_13
    iget-object v0, v1, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->TAG:Ljava/lang/String;

    const-string v3, " set carnotify data filed payload is null"

    invoke-static {v0, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1544
    :goto_f
    iget-object v0, v1, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, " recive car notify mCarNotifyData ="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v1, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->mCarNotifyData:Lcom/android/server/systemHMI/data/CarNotifyData;

    invoke-virtual {v6, v4}, Lcom/android/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {p2 .. p2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_6

    .line 1550
    const/4 v3, 0x0

    goto :goto_10

    .line 1546
    :catch_6
    move-exception v0

    .line 1548
    .restart local v0    # "e":Ljava/lang/Exception;
    iget-object v3, v1, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, " update car notify failed "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1549
    const/4 v3, 0x1

    return v3

    .line 1491
    .end local v0    # "e":Ljava/lang/Exception;
    :cond_14
    move v3, v7

    .line 1696
    :goto_10
    return v3

    nop

    :sswitch_data_0
    .sparse-switch
        -0x3608aa21 -> :sswitch_6
        -0xa4894e2 -> :sswitch_5
        0x1c6e8775 -> :sswitch_4
        0x41705d4f -> :sswitch_3
        0x4b171f44 -> :sswitch_2
        0x4e8eeca1 -> :sswitch_1
        0x79507fbb -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public handleOnGetAction(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 11
    .param p1, "msgId"    # Ljava/lang/String;
    .param p2, "result"    # Ljava/lang/String;

    .line 1427
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    const v1, -0x3608aa21

    const-string v2, "CAR_NOTIFICATION_DISPLAY_NOTIFY"

    const-string v3, "MEDIA_SOURCE_TYPE_SELECTED_CONTROL"

    const-string v4, "DVR_ENTER_MODE_NOTIFY"

    const/4 v5, 0x2

    const/4 v6, 0x1

    const/4 v7, 0x0

    if-eq v0, v1, :cond_3

    const v1, 0x1c6e8775

    if-eq v0, v1, :cond_2

    const v1, 0x41705d4f

    if-eq v0, v1, :cond_1

    :cond_0
    goto :goto_0

    :cond_1
    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    move v0, v7

    goto :goto_1

    :cond_2
    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    move v0, v5

    goto :goto_1

    :cond_3
    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    move v0, v6

    goto :goto_1

    :goto_0
    const/4 v0, -0x1

    :goto_1
    const-string v1, "payload"

    const-string v8, "id"

    const-string v9, "domain"

    const-string v10, ", error = "

    if-eqz v0, :cond_6

    const-string v2, "msgId"

    if-eq v0, v6, :cond_5

    if-eq v0, v5, :cond_4

    goto/16 :goto_2

    .line 1460
    :cond_4
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 1461
    .local v0, "jsonResult":Lorg/json/JSONObject;
    const-string v4, "Media"

    invoke-virtual {v0, v9, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1462
    invoke-virtual {v0, v8, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1463
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    .line 1464
    .local v3, "tempJson":Lorg/json/JSONObject;
    const-string v4, "sourceType"

    iget-object v5, p0, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->mMediaData:Lcom/android/server/systemHMI/data/MediaData;

    invoke-virtual {v5}, Lcom/android/server/systemHMI/data/MediaData;->getSourceType()I

    move-result v5

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1465
    invoke-virtual {v0, v1, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1466
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    move-object p2, v1

    .line 1470
    .end local v0    # "jsonResult":Lorg/json/JSONObject;
    .end local v3    # "tempJson":Lorg/json/JSONObject;
    goto/16 :goto_2

    .line 1467
    :catch_0
    move-exception v0

    .line 1468
    .local v0, "e":Lorg/json/JSONException;
    iget-object v1, p0, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lorg/json/JSONException;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1469
    return v7

    .line 1446
    .end local v0    # "e":Lorg/json/JSONException;
    :cond_5
    :try_start_1
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 1447
    .local v0, "jsonResult":Lorg/json/JSONObject;
    const-string v3, "DVR"

    invoke-virtual {v0, v9, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1448
    invoke-virtual {v0, v8, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1449
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    .line 1450
    .local v3, "tempjson":Lorg/json/JSONObject;
    const-string v4, "Record_Mode"

    iget-object v5, p0, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->mDVRData:Lcom/android/server/systemHMI/data/DVRData;

    invoke-virtual {v5}, Lcom/android/server/systemHMI/data/DVRData;->getRecord_Mode()I

    move-result v5

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1451
    invoke-virtual {v0, v1, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1452
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_1

    move-object p2, v1

    .line 1456
    .end local v0    # "jsonResult":Lorg/json/JSONObject;
    .end local v3    # "tempjson":Lorg/json/JSONObject;
    goto :goto_2

    .line 1453
    :catch_1
    move-exception v0

    .line 1454
    .local v0, "e":Lorg/json/JSONException;
    iget-object v1, p0, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lorg/json/JSONException;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1455
    return v7

    .line 1430
    .end local v0    # "e":Lorg/json/JSONException;
    :cond_6
    :try_start_2
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 1431
    .local v0, "jsonResult":Lorg/json/JSONObject;
    const-string v3, "CarNotify"

    invoke-virtual {v0, v9, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1432
    invoke-virtual {v0, v8, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1433
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    .line 1434
    .local v2, "tempJson":Lorg/json/JSONObject;
    const-string v3, "Notification_Id"

    iget-object v4, p0, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->mCarNotifyData:Lcom/android/server/systemHMI/data/CarNotifyData;

    invoke-virtual {v4}, Lcom/android/server/systemHMI/data/CarNotifyData;->getNotification_Id()I

    move-result v4

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1435
    const-string v3, "Symbol_Id"

    iget-object v4, p0, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->mCarNotifyData:Lcom/android/server/systemHMI/data/CarNotifyData;

    invoke-virtual {v4}, Lcom/android/server/systemHMI/data/CarNotifyData;->getSymbol_Id()I

    move-result v4

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1436
    const-string v3, "Text_Id"

    iget-object v4, p0, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->mCarNotifyData:Lcom/android/server/systemHMI/data/CarNotifyData;

    invoke-virtual {v4}, Lcom/android/server/systemHMI/data/CarNotifyData;->getText_Id()I

    move-result v4

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1437
    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1438
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1
    :try_end_2
    .catch Lorg/json/JSONException; {:try_start_2 .. :try_end_2} :catch_2

    move-object p2, v1

    .line 1442
    .end local v0    # "jsonResult":Lorg/json/JSONObject;
    .end local v2    # "tempJson":Lorg/json/JSONObject;
    nop

    .line 1475
    :goto_2
    if-eqz p2, :cond_7

    .line 1477
    iget-object v0, p0, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " msgId = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " result = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1480
    :cond_7
    return v6

    .line 1439
    :catch_2
    move-exception v0

    .line 1440
    .local v0, "e":Lorg/json/JSONException;
    iget-object v1, p0, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "msgId = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lorg/json/JSONException;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1441
    return v7
.end method

.method public receiveDbusDataFromPss(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[B)Z
    .locals 17
    .param p1, "json"    # Ljava/lang/String;
    .param p2, "ifName"    # Ljava/lang/String;
    .param p3, "mbName"    # Ljava/lang/String;
    .param p4, "payloadByte"    # [B

    .line 1358
    move-object/from16 v1, p0

    move-object/from16 v2, p3

    move-object/from16 v3, p4

    const-string v0, " recieve read response dataByte:"

    const-string v4, "DBUS.PSS.DROID.CSD"

    move-object/from16 v5, p2

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    const/4 v6, 0x1

    if-eqz v4, :cond_5

    .line 1359
    const-string v4, "PssSave"

    .line 1360
    .local v4, "domain":Ljava/lang/String;
    move-object/from16 v7, p3

    .line 1362
    .local v7, "messageid":Ljava/lang/String;
    const/4 v8, 0x0

    :try_start_0
    new-instance v9, Lorg/json/JSONObject;

    invoke-direct {v9}, Lorg/json/JSONObject;-><init>()V

    .line 1363
    .local v9, "resultJsonObject":Lorg/json/JSONObject;
    const-string v10, "domain"

    invoke-virtual {v9, v10, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1364
    const-string v10, "id"

    invoke-virtual {v9, v10, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1365
    new-instance v10, Lorg/json/JSONObject;

    invoke-direct {v10}, Lorg/json/JSONObject;-><init>()V

    .line 1366
    .local v10, "pssPayloadObject":Lorg/json/JSONObject;
    const-string v11, "SignlWriteResponse"

    invoke-virtual {v2, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_2

    const-string v12, "payload"

    const-string v13, "PssResultStatus"

    const-string v14, "PssBlockId"

    if-eqz v11, :cond_0

    .line 1368
    :try_start_1
    iget-object v0, v1, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->TAG:Ljava/lang/String;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, " recieve write response payload:"

    invoke-virtual {v11, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static/range {p4 .. p4}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v11, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v0, v11}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1370
    aget-byte v0, v3, v8

    invoke-virtual {v10, v14, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1371
    aget-byte v0, v3, v6

    invoke-virtual {v10, v13, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1372
    invoke-virtual {v9, v12, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1373
    invoke-virtual {v9}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/NullPointerException; {:try_start_1 .. :try_end_1} :catch_0

    move-object/from16 v16, v4

    .end local p1    # "json":Ljava/lang/String;
    .local v0, "json":Ljava/lang/String;
    goto/16 :goto_3

    .line 1409
    .end local v0    # "json":Ljava/lang/String;
    .end local v9    # "resultJsonObject":Lorg/json/JSONObject;
    .end local v10    # "pssPayloadObject":Lorg/json/JSONObject;
    .restart local p1    # "json":Ljava/lang/String;
    :catch_0
    move-exception v0

    move-object/from16 v16, v4

    goto/16 :goto_4

    .line 1374
    .restart local v9    # "resultJsonObject":Lorg/json/JSONObject;
    .restart local v10    # "pssPayloadObject":Lorg/json/JSONObject;
    :cond_0
    :try_start_2
    const-string v11, "SignlReadResponse"

    invoke-virtual {v2, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_4

    .line 1376
    iget-object v11, v1, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->TAG:Ljava/lang/String;

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, " recieve read response payload:"

    invoke-virtual {v15, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static/range {p4 .. p4}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v15, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v11, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1378
    const/4 v6, 0x7

    new-array v6, v6, [B

    .line 1379
    .local v6, "head":[B
    array-length v11, v3

    array-length v15, v6

    sub-int/2addr v11, v15

    new-array v11, v11, [B

    .line 1380
    .local v11, "dataByte":[B
    aget-byte v15, v3, v8

    invoke-virtual {v10, v14, v15}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1381
    const/4 v14, 0x1

    aget-byte v15, v3, v14

    invoke-virtual {v10, v13, v15}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1382
    const-string v13, "PssVersionNumber"

    const/4 v14, 0x2

    aget-byte v14, v3, v14

    invoke-virtual {v10, v13, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1383
    const-string v13, "PssDataOffset"

    const/4 v14, 0x3

    aget-byte v14, v3, v14

    shl-int/lit8 v14, v14, 0x8

    const v15, 0xff00

    and-int/2addr v14, v15

    const/4 v8, 0x4

    aget-byte v15, v3, v8

    and-int/lit16 v15, v15, 0xff

    or-int/2addr v14, v15

    invoke-virtual {v10, v13, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1384
    const-string v13, "PssDataLength"

    const/4 v14, 0x5

    aget-byte v14, v3, v14

    shl-int/lit8 v14, v14, 0x8

    const v15, 0xff00

    and-int/2addr v14, v15

    const/4 v15, 0x6

    aget-byte v15, v3, v15

    and-int/lit16 v15, v15, 0xff

    or-int/2addr v14, v15

    invoke-virtual {v10, v13, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1385
    array-length v13, v6

    array-length v14, v11

    const/4 v15, 0x0

    invoke-static {v3, v13, v11, v15, v14}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1387
    iget-object v13, v1, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->TAG:Ljava/lang/String;

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v14, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v11}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-static {v13, v14}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1390
    array-length v13, v11

    div-int/2addr v13, v8

    .line 1391
    .local v13, "bodyLenth":I
    new-instance v14, Ljava/util/ArrayList;

    invoke-direct {v14}, Ljava/util/ArrayList;-><init>()V

    .line 1392
    .local v14, "realData":Ljava/util/Collection;, "Ljava/util/Collection<Ljava/lang/Object;>;"
    const/4 v15, 0x0

    .local v15, "i":I
    :goto_0
    if-ge v15, v13, :cond_3

    .line 1393
    new-array v2, v8, [B
    :try_end_2
    .catch Lorg/json/JSONException; {:try_start_2 .. :try_end_2} :catch_2
    .catch Ljava/lang/NullPointerException; {:try_start_2 .. :try_end_2} :catch_2

    .line 1394
    .local v2, "temp":[B
    mul-int/lit8 v3, v15, 0x4

    move-object/from16 v16, v4

    const/4 v4, 0x0

    .end local v4    # "domain":Ljava/lang/String;
    .local v16, "domain":Ljava/lang/String;
    :try_start_3
    invoke-static {v11, v3, v2, v4, v8}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1395
    invoke-static {v2}, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->byteArrayToInt([B)I

    move-result v3

    .line 1396
    .local v3, "result":I
    iget-object v4, v1, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->index:Ljava/util/ArrayList;

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v4, v8}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 1397
    const/4 v4, 0x1

    if-ne v3, v4, :cond_1

    const/4 v4, 0x1

    goto :goto_1

    :cond_1
    const/4 v4, 0x0

    :goto_1
    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    invoke-interface {v14, v4}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 1399
    :cond_2
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v14, v4}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 1392
    .end local v2    # "temp":[B
    .end local v3    # "result":I
    :goto_2
    add-int/lit8 v15, v15, 0x1

    move-object/from16 v2, p3

    move-object/from16 v3, p4

    move-object/from16 v4, v16

    const/4 v8, 0x4

    goto :goto_0

    .end local v16    # "domain":Ljava/lang/String;
    .restart local v4    # "domain":Ljava/lang/String;
    :cond_3
    move-object/from16 v16, v4

    .line 1403
    .end local v4    # "domain":Ljava/lang/String;
    .end local v15    # "i":I
    .restart local v16    # "domain":Ljava/lang/String;
    iget-object v2, v1, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1405
    const-string v0, "PssData"

    invoke-virtual {v14}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v10, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1406
    invoke-virtual {v9, v12, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1407
    invoke-virtual {v9}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_3
    .catch Lorg/json/JSONException; {:try_start_3 .. :try_end_3} :catch_1
    .catch Ljava/lang/NullPointerException; {:try_start_3 .. :try_end_3} :catch_1

    .end local p1    # "json":Ljava/lang/String;
    .restart local v0    # "json":Ljava/lang/String;
    goto :goto_3

    .line 1409
    .end local v0    # "json":Ljava/lang/String;
    .end local v6    # "head":[B
    .end local v9    # "resultJsonObject":Lorg/json/JSONObject;
    .end local v10    # "pssPayloadObject":Lorg/json/JSONObject;
    .end local v11    # "dataByte":[B
    .end local v13    # "bodyLenth":I
    .end local v14    # "realData":Ljava/util/Collection;, "Ljava/util/Collection<Ljava/lang/Object;>;"
    .restart local p1    # "json":Ljava/lang/String;
    :catch_1
    move-exception v0

    goto :goto_4

    .line 1374
    .end local v16    # "domain":Ljava/lang/String;
    .restart local v4    # "domain":Ljava/lang/String;
    .restart local v9    # "resultJsonObject":Lorg/json/JSONObject;
    .restart local v10    # "pssPayloadObject":Lorg/json/JSONObject;
    :cond_4
    move-object/from16 v16, v4

    .end local v4    # "domain":Ljava/lang/String;
    .restart local v16    # "domain":Ljava/lang/String;
    move-object/from16 v0, p1

    .line 1415
    .end local v9    # "resultJsonObject":Lorg/json/JSONObject;
    .end local v10    # "pssPayloadObject":Lorg/json/JSONObject;
    .end local p1    # "json":Ljava/lang/String;
    .restart local v0    # "json":Ljava/lang/String;
    :goto_3
    goto :goto_5

    .line 1409
    .end local v0    # "json":Ljava/lang/String;
    .end local v16    # "domain":Ljava/lang/String;
    .restart local v4    # "domain":Ljava/lang/String;
    .restart local p1    # "json":Ljava/lang/String;
    :catch_2
    move-exception v0

    move-object/from16 v16, v4

    .line 1410
    .end local v4    # "domain":Ljava/lang/String;
    .local v0, "e":Ljava/lang/Exception;
    .restart local v16    # "domain":Ljava/lang/String;
    :goto_4
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 1412
    iget-object v2, v1, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, " receiveDbusDataFromPss Exception: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1414
    const/4 v2, 0x0

    return v2

    .line 1358
    .end local v0    # "e":Ljava/lang/Exception;
    .end local v7    # "messageid":Ljava/lang/String;
    .end local v16    # "domain":Ljava/lang/String;
    :cond_5
    move-object/from16 v0, p1

    .line 1417
    .end local p1    # "json":Ljava/lang/String;
    .local v0, "json":Ljava/lang/String;
    :goto_5
    const/4 v2, 0x1

    return v2
.end method

.method public registerOtherService()V
    .locals 2

    .line 1077
    iget-object v0, p0, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->mOuter:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/systemHMI/SystemHMIManagerService;

    invoke-static {v0}, Lcom/android/server/systemHMI/SystemHMIManagerService;->access$1400(Lcom/android/server/systemHMI/SystemHMIManagerService;)Landroid/content/Context;

    move-result-object v0

    const-string v1, "notification"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    iput-object v0, p0, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->mNotificationManager:Landroid/app/NotificationManager;

    .line 1078
    iget-object v0, p0, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->mOuter:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/systemHMI/SystemHMIManagerService;

    invoke-static {v0}, Lcom/android/server/systemHMI/SystemHMIManagerService;->access$1400(Lcom/android/server/systemHMI/SystemHMIManagerService;)Landroid/content/Context;

    move-result-object v0

    const-string v1, "audio"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioManager;

    iput-object v0, p0, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->mAudioManager:Landroid/media/AudioManager;

    .line 1083
    return-void
.end method

.method public sendDbusDataForPss(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;[B)Z
    .locals 30
    .param p1, "domain"    # Ljava/lang/String;
    .param p2, "msgId"    # Ljava/lang/String;
    .param p3, "payload"    # Lorg/json/JSONObject;
    .param p4, "jsonBytes"    # [B

    .line 1219
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    const-string v0, " "

    const-string v5, "SignlWriteRequest"

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    const-string v6, "PssDataLength"

    const-string v7, "PssDataOffset"

    const-string v8, " jsonBytes:"

    const-string v9, " id="

    const-string v10, " send pss save  massage success domain = "

    const-string v11, "Pss.request.signal"

    const-string v12, "PssBlockId"

    const-string v13, "PssClientId"

    const-string v15, "failed!"

    const-string v14, "set call for "

    move-object/from16 v17, v15

    const/16 v18, 0x2

    const/16 v19, 0x3

    const/16 v20, 0x1

    if-eqz v5, :cond_7

    .line 1220
    iget-object v5, v1, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->mOuter:Ljava/lang/ref/WeakReference;

    invoke-virtual {v5}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/server/systemHMI/SystemHMIManagerService;

    invoke-static {v5}, Lcom/android/server/systemHMI/SystemHMIManagerService;->access$1500(Lcom/android/server/systemHMI/SystemHMIManagerService;)Lcom/yfvet/javadbus/Dbus;

    move-result-object v5

    if-eqz v5, :cond_6

    .line 1221
    const/4 v5, 0x0

    .local v5, "clientId":I
    const/16 v22, 0x0

    .local v22, "block":I
    const/16 v23, 0x0

    .local v23, "version":I
    const/16 v24, 0x0

    .local v24, "offset":I
    const/16 v25, 0x0

    .line 1222
    .local v25, "length":I
    const/4 v15, 0x7

    new-array v15, v15, [B

    .line 1226
    .local v15, "head":[B
    :try_start_0
    invoke-virtual {v4, v13}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v13

    int-to-byte v13, v13

    const/16 v26, 0x0

    aput-byte v13, v15, v26

    .line 1228
    invoke-virtual {v4, v12}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v12

    int-to-byte v12, v12

    aput-byte v12, v15, v20

    .line 1230
    const-string v12, "PssVersionNumber"

    invoke-virtual {v4, v12}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v12

    int-to-byte v12, v12

    aput-byte v12, v15, v18

    .line 1232
    invoke-virtual {v4, v7}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v7

    move/from16 v24, v7

    .line 1233
    invoke-static/range {v24 .. v24}, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->intToByte4(I)[B

    move-result-object v7

    aget-byte v7, v7, v20

    aput-byte v7, v15, v19

    .line 1234
    invoke-static/range {v24 .. v24}, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->intToByte4(I)[B

    move-result-object v7

    const/4 v12, 0x0

    aget-byte v7, v7, v12

    const/4 v12, 0x4

    aput-byte v7, v15, v12

    .line 1236
    iget-object v7, v1, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->TAG:Ljava/lang/String;

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "sendDbusDataForPss send write request offset value head[3][4]:"

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v13, v15, v19

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_2

    move/from16 v27, v5

    const/4 v13, 0x4

    .end local v5    # "clientId":I
    .local v27, "clientId":I
    :try_start_1
    aget-byte v5, v15, v13

    invoke-virtual {v12, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v7, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1239
    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v5

    move/from16 v25, v5

    .line 1240
    invoke-static/range {v25 .. v25}, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->intToByte4(I)[B

    move-result-object v5

    aget-byte v5, v5, v20

    const/4 v6, 0x5

    aput-byte v5, v15, v6

    .line 1241
    invoke-static/range {v25 .. v25}, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->intToByte4(I)[B

    move-result-object v5

    const/4 v6, 0x0

    aget-byte v5, v5, v6

    const/4 v6, 0x6

    aput-byte v5, v15, v6

    .line 1243
    iget-object v5, v1, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "sendDbusDataForPss send write request length value head[5][6]:"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v7, 0x5

    aget-byte v7, v15, v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v0, 0x6

    aget-byte v0, v15, v0

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1246
    const-string v0, "PssData"

    invoke-virtual {v4, v0}, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 1248
    .local v0, "pssData":Ljava/lang/String;
    iget-object v5, v1, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, " send write request dataArray value:"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1250
    invoke-virtual {v1, v0}, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->buildValue(Ljava/lang/String;)Ljava/util/Collection;

    move-result-object v5

    .line 1251
    .local v5, "dataArray":Ljava/util/Collection;, "Ljava/util/Collection<Ljava/lang/Object;>;"
    invoke-interface {v5}, Ljava/util/Collection;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_0

    .line 1252
    const/4 v6, 0x0

    return v6

    .line 1254
    :cond_0
    invoke-interface {v5}, Ljava/util/Collection;->size()I

    move-result v6

    const/4 v7, 0x4

    mul-int/2addr v6, v7

    .line 1255
    .local v6, "bodyLength":I
    array-length v7, v15

    add-int/2addr v7, v6

    new-array v7, v7, [B

    .line 1256
    .local v7, "sendByte":[B
    array-length v12, v15

    const/4 v13, 0x0

    invoke-static {v15, v13, v7, v13, v12}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1257
    new-array v12, v6, [B

    .line 1258
    .local v12, "bodyData":[B
    invoke-interface {v5}, Ljava/util/Collection;->toArray()[Ljava/lang/Object;

    move-result-object v13

    .line 1259
    .local v13, "objects":[Ljava/lang/Object;
    move-object/from16 v16, v0

    .end local v0    # "pssData":Ljava/lang/String;
    .local v16, "pssData":Ljava/lang/String;
    iget-object v0, v1, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->index:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 1260
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    move-object/from16 v18, v5

    .end local v5    # "dataArray":Ljava/util/Collection;, "Ljava/util/Collection<Ljava/lang/Object;>;"
    .local v18, "dataArray":Ljava/util/Collection;, "Ljava/util/Collection<Ljava/lang/Object;>;"
    array-length v5, v13

    if-ge v0, v5, :cond_4

    .line 1261
    aget-object v5, v13, v0

    .line 1262
    .local v5, "object":Ljava/lang/Object;
    move/from16 v19, v6

    .end local v6    # "bodyLength":I
    .local v19, "bodyLength":I
    instance-of v6, v5, Ljava/lang/Integer;

    if-eqz v6, :cond_1

    .line 1263
    move-object v6, v5

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    .line 1264
    .local v6, "value":I
    invoke-static {v6}, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->intToByte4(I)[B

    move-result-object v21
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_1

    move-object/from16 v28, v21

    .line 1265
    .local v28, "sourceData":[B
    move/from16 v21, v6

    .end local v6    # "value":I
    .local v21, "value":I
    mul-int/lit8 v6, v0, 0x4

    move-object/from16 v29, v13

    move-object/from16 v13, v28

    const/4 v4, 0x4

    move-object/from16 v28, v14

    const/4 v14, 0x0

    .end local v28    # "sourceData":[B
    .local v13, "sourceData":[B
    .local v29, "objects":[Ljava/lang/Object;
    :try_start_2
    invoke-static {v13, v14, v12, v6, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1267
    iget-object v4, v1, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->TAG:Ljava/lang/String;

    const-string v6, "handleOnSet: >>4 byte  1>>"

    invoke-static {v4, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1269
    nop

    .end local v13    # "sourceData":[B
    .end local v21    # "value":I
    goto :goto_2

    .end local v29    # "objects":[Ljava/lang/Object;
    .local v13, "objects":[Ljava/lang/Object;
    :cond_1
    move-object/from16 v29, v13

    move-object/from16 v28, v14

    .end local v13    # "objects":[Ljava/lang/Object;
    .restart local v29    # "objects":[Ljava/lang/Object;
    instance-of v4, v5, Ljava/lang/Boolean;

    if-eqz v4, :cond_3

    .line 1270
    move-object v4, v5

    check-cast v4, Ljava/lang/Boolean;

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    .line 1271
    .local v4, "result":Z
    iget-object v6, v1, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->index:Ljava/util/ArrayList;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-virtual {v6, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1272
    if-eqz v4, :cond_2

    move/from16 v6, v20

    goto :goto_1

    :cond_2
    const/4 v6, 0x0

    :goto_1
    invoke-static {v6}, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->intToByte4(I)[B

    move-result-object v6

    .line 1273
    .local v6, "sourData":[B
    mul-int/lit8 v13, v0, 0x4

    move/from16 v21, v4

    const/4 v4, 0x0

    const/4 v14, 0x4

    .end local v4    # "result":Z
    .local v21, "result":Z
    invoke-static {v6, v4, v12, v13, v14}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1275
    iget-object v4, v1, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->TAG:Ljava/lang/String;

    const-string v13, "handleOnSet: >>4 byte  2>>"

    invoke-static {v4, v13}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1260
    .end local v5    # "object":Ljava/lang/Object;
    .end local v6    # "sourData":[B
    .end local v21    # "result":Z
    :cond_3
    :goto_2
    add-int/lit8 v0, v0, 0x1

    move-object/from16 v4, p3

    move-object/from16 v5, v18

    move/from16 v6, v19

    move-object/from16 v14, v28

    move-object/from16 v13, v29

    goto :goto_0

    .end local v19    # "bodyLength":I
    .end local v29    # "objects":[Ljava/lang/Object;
    .local v6, "bodyLength":I
    .restart local v13    # "objects":[Ljava/lang/Object;
    :cond_4
    move/from16 v19, v6

    move-object/from16 v29, v13

    move-object/from16 v28, v14

    .line 1279
    .end local v0    # "i":I
    .end local v6    # "bodyLength":I
    .end local v13    # "objects":[Ljava/lang/Object;
    .restart local v19    # "bodyLength":I
    .restart local v29    # "objects":[Ljava/lang/Object;
    array-length v0, v15

    array-length v4, v12

    const/4 v5, 0x0

    invoke-static {v12, v5, v7, v0, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    :try_end_2
    .catch Lorg/json/JSONException; {:try_start_2 .. :try_end_2} :catch_0

    .line 1280
    move-object v0, v7

    .line 1288
    .end local v7    # "sendByte":[B
    .end local v12    # "bodyData":[B
    .end local v16    # "pssData":Ljava/lang/String;
    .end local v18    # "dataArray":Ljava/util/Collection;, "Ljava/util/Collection<Ljava/lang/Object;>;"
    .end local v19    # "bodyLength":I
    .end local v29    # "objects":[Ljava/lang/Object;
    .end local p4    # "jsonBytes":[B
    .local v0, "jsonBytes":[B
    nop

    .line 1290
    iget-object v4, v1, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->mOuter:Ljava/lang/ref/WeakReference;

    invoke-virtual {v4}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/server/systemHMI/SystemHMIManagerService;

    invoke-static {v4}, Lcom/android/server/systemHMI/SystemHMIManagerService;->access$1500(Lcom/android/server/systemHMI/SystemHMIManagerService;)Lcom/yfvet/javadbus/Dbus;

    move-result-object v4

    array-length v5, v0

    invoke-virtual {v4, v11, v3, v5, v0}, Lcom/yfvet/javadbus/Dbus;->Send(Ljava/lang/String;Ljava/lang/String;I[B)Z

    move-result v4

    if-eqz v4, :cond_5

    .line 1292
    iget-object v4, v1, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_3

    .line 1296
    :cond_5
    iget-object v4, v1, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v14, v28

    invoke-virtual {v5, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v6, v17

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1299
    .end local v15    # "head":[B
    .end local v22    # "block":I
    .end local v23    # "version":I
    .end local v24    # "offset":I
    .end local v25    # "length":I
    .end local v27    # "clientId":I
    :goto_3
    move-object/from16 v15, p3

    goto/16 :goto_7

    .line 1282
    .end local v0    # "jsonBytes":[B
    .restart local v15    # "head":[B
    .restart local v22    # "block":I
    .restart local v23    # "version":I
    .restart local v24    # "offset":I
    .restart local v25    # "length":I
    .restart local v27    # "clientId":I
    .restart local p4    # "jsonBytes":[B
    :catch_0
    move-exception v0

    move-object/from16 v6, v17

    move-object/from16 v14, v28

    goto :goto_4

    :catch_1
    move-exception v0

    move-object/from16 v6, v17

    goto :goto_4

    .end local v27    # "clientId":I
    .local v5, "clientId":I
    :catch_2
    move-exception v0

    move/from16 v27, v5

    move-object/from16 v6, v17

    .line 1283
    .end local v5    # "clientId":I
    .local v0, "e":Lorg/json/JSONException;
    .restart local v27    # "clientId":I
    :goto_4
    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    .line 1285
    iget-object v4, v1, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lorg/json/JSONException;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1287
    const/4 v4, 0x0

    return v4

    .line 1220
    .end local v0    # "e":Lorg/json/JSONException;
    .end local v15    # "head":[B
    .end local v22    # "block":I
    .end local v23    # "version":I
    .end local v24    # "offset":I
    .end local v25    # "length":I
    .end local v27    # "clientId":I
    :cond_6
    move-object/from16 v15, p3

    goto/16 :goto_6

    .line 1300
    :cond_7
    move-object/from16 v4, v17

    const-string v0, "SignlReadRequest"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a

    .line 1301
    iget-object v0, v1, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->mOuter:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/systemHMI/SystemHMIManagerService;

    invoke-static {v0}, Lcom/android/server/systemHMI/SystemHMIManagerService;->access$1500(Lcom/android/server/systemHMI/SystemHMIManagerService;)Lcom/yfvet/javadbus/Dbus;

    move-result-object v0

    if-eqz v0, :cond_9

    .line 1302
    const/4 v5, 0x0

    .restart local v5    # "clientId":I
    const/4 v15, 0x0

    .local v15, "block":I
    const/16 v17, 0x0

    .local v17, "version":I
    const/16 v22, 0x0

    .local v22, "offset":I
    const/16 v23, 0x0

    .line 1304
    .local v23, "length":I
    move/from16 v21, v5

    const/4 v0, 0x6

    .end local v5    # "clientId":I
    .local v21, "clientId":I
    new-array v5, v0, [B

    .line 1308
    .local v5, "head":[B
    move/from16 v24, v15

    move-object/from16 v15, p3

    .end local v15    # "block":I
    .local v24, "block":I
    :try_start_3
    invoke-virtual {v15, v13}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    int-to-byte v0, v0

    const/4 v13, 0x0

    aput-byte v0, v5, v13

    .line 1310
    invoke-virtual {v15, v12}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    int-to-byte v0, v0

    aput-byte v0, v5, v20

    .line 1312
    invoke-virtual {v15, v7}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    move/from16 v22, v0

    .line 1313
    invoke-static/range {v22 .. v22}, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->intToByte4(I)[B

    move-result-object v0

    aget-byte v0, v0, v18

    aput-byte v0, v5, v18

    .line 1314
    invoke-static/range {v22 .. v22}, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->intToByte4(I)[B

    move-result-object v0

    aget-byte v0, v0, v19

    aput-byte v0, v5, v19

    .line 1316
    invoke-virtual {v15, v6}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    move/from16 v23, v0

    .line 1317
    invoke-static/range {v23 .. v23}, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->intToByte4(I)[B

    move-result-object v0

    aget-byte v0, v0, v18

    const/4 v6, 0x4

    aput-byte v0, v5, v6

    .line 1318
    invoke-static/range {v23 .. v23}, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->intToByte4(I)[B

    move-result-object v0

    aget-byte v0, v0, v19

    const/4 v6, 0x5

    aput-byte v0, v5, v6

    .line 1320
    iget-object v0, v1, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, " send read request  head:"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v5}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v0, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3
    .catch Lorg/json/JSONException; {:try_start_3 .. :try_end_3} :catch_3

    .line 1326
    move-object v0, v5

    .line 1330
    .end local p4    # "jsonBytes":[B
    .local v0, "jsonBytes":[B
    goto :goto_5

    .line 1328
    .end local v0    # "jsonBytes":[B
    .restart local p4    # "jsonBytes":[B
    :catch_3
    move-exception v0

    .line 1329
    .local v0, "e":Lorg/json/JSONException;
    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    move-object/from16 v0, p4

    .line 1332
    .end local p4    # "jsonBytes":[B
    .local v0, "jsonBytes":[B
    :goto_5
    iget-object v6, v1, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->mOuter:Ljava/lang/ref/WeakReference;

    invoke-virtual {v6}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/android/server/systemHMI/SystemHMIManagerService;

    invoke-static {v6}, Lcom/android/server/systemHMI/SystemHMIManagerService;->access$1500(Lcom/android/server/systemHMI/SystemHMIManagerService;)Lcom/yfvet/javadbus/Dbus;

    move-result-object v6

    array-length v7, v0

    invoke-virtual {v6, v11, v3, v7, v0}, Lcom/yfvet/javadbus/Dbus;->Send(Ljava/lang/String;Ljava/lang/String;I[B)Z

    move-result v6

    if-eqz v6, :cond_8

    .line 1334
    iget-object v4, v1, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v4, v6}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1342
    .end local v5    # "head":[B
    .end local v17    # "version":I
    .end local v21    # "clientId":I
    .end local v22    # "offset":I
    .end local v23    # "length":I
    .end local v24    # "block":I
    goto :goto_7

    .line 1338
    .restart local v5    # "head":[B
    .restart local v17    # "version":I
    .restart local v21    # "clientId":I
    .restart local v22    # "offset":I
    .restart local v23    # "length":I
    .restart local v24    # "block":I
    :cond_8
    iget-object v6, v1, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v6, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1340
    const/4 v4, 0x0

    return v4

    .line 1301
    .end local v0    # "jsonBytes":[B
    .end local v5    # "head":[B
    .end local v17    # "version":I
    .end local v21    # "clientId":I
    .end local v22    # "offset":I
    .end local v23    # "length":I
    .end local v24    # "block":I
    .restart local p4    # "jsonBytes":[B
    :cond_9
    move-object/from16 v15, p3

    .line 1349
    :goto_6
    move-object/from16 v0, p4

    .end local p4    # "jsonBytes":[B
    .restart local v0    # "jsonBytes":[B
    :goto_7
    return v20

    .line 1345
    .end local v0    # "jsonBytes":[B
    .restart local p4    # "jsonBytes":[B
    :cond_a
    move-object/from16 v15, p3

    const/4 v4, 0x0

    iget-object v0, v1, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->TAG:Ljava/lang/String;

    const-string v5, " not find msgId"

    invoke-static {v0, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1347
    return v4
.end method

.method public unRegisterOtherService()V
    .locals 0

    .line 1092
    return-void
.end method
