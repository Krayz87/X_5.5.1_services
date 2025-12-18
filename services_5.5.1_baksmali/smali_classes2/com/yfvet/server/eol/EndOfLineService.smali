.class public Lcom/yfvet/server/eol/EndOfLineService;
.super Lcom/android/server/SystemService;
.source "EndOfLineService.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yfvet/server/eol/EndOfLineService$EolBroadcastReceiver;,
        Lcom/yfvet/server/eol/EndOfLineService$ServiceHandler;
    }
.end annotation


# static fields
.field private static final MSG_DIAG_CARDIAG:I = 0xb

.field private static final MSG_EOL_AUDIO:I = 0x8

.field private static final MSG_EOL_BT:I = 0x3

.field private static final MSG_EOL_BT_TIMROUT:I = 0x5

.field private static final MSG_EOL_CAMERA:I = 0x9

.field private static final MSG_EOL_CARDIAG:I = 0xa

.field private static final MSG_EOL_DAB:I = 0xc

.field private static final MSG_EOL_FM:I = 0x6

.field private static final MSG_EOL_MEDIA:I = 0x7

.field private static final MSG_EOL_WIFI:I = 0x2

.field private static final MSG_EOL_WIFI_TIMEOUT:I = 0x4

.field private static final MSG_START:I = 0x1

.field private static final MSG_SYSTEM_DIAG:I = 0xd

.field private static final TAG:Ljava/lang/String; = "EolService"


# instance fields
.field private DBUG:Z

.field public mActivityManager:Landroid/app/ActivityManager;

.field public mAudioManager:Landroid/media/AudioManager;

.field private volatile mBootCompleted:Z

.field private mBroadcastReceiver:Lcom/yfvet/server/eol/EndOfLineService$EolBroadcastReceiver;

.field private mContext:Landroid/content/Context;

.field protected mDbus:Lcom/yfvet/javadbus/Dbus;

.field private mDbusCallback:Lcom/yfvet/javadbus/Dbus$DbusCallback;

.field private volatile mDbusReady:Z

.field private mEolAudioTest:Lcom/yfvet/server/eol/dto/EolAudioTest;

.field private mEolBlueTest:Lcom/yfvet/server/eol/dto/EolBlueTest;

.field private mEolCamTest:Lcom/yfvet/server/eol/dto/EolCamTest;

.field private mEolCdgTest:Lcom/yfvet/server/eol/dto/EolCdiagTest;

.field private mEolDabTest:Lcom/yfvet/server/eol/dto/EolDabTest;

.field private mEolDiagTest:Lcom/yfvet/server/eol/dto/EolDiagTest;

.field private mEolMediaTest:Lcom/yfvet/server/eol/dto/EolMediaTest;

.field private mEolRadioTest:Lcom/yfvet/server/eol/dto/EolRadioTest;

.field private mEolWlanTest:Lcom/yfvet/server/eol/dto/EolWlanTest;

.field private mHandler:Lcom/yfvet/server/eol/EndOfLineService$ServiceHandler;

.field private mHandlerThread:Landroid/os/HandlerThread;

.field public mRadioManager:Landroid/hardware/radio/RadioManager;

.field private mSystemDiagTest:Lcom/yfvet/server/eol/dto/SystemDiagTest;

.field public mWifiManager:Landroid/net/wifi/WifiManager;

.field public utils:Lcom/yfvet/server/eol/dto/EolToolTest;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 4
    .param p1, "context"    # Landroid/content/Context;

    .line 174
    invoke-direct {p0, p1}, Lcom/android/server/SystemService;-><init>(Landroid/content/Context;)V

    .line 61
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/yfvet/server/eol/EndOfLineService;->DBUG:Z

    .line 77
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/yfvet/server/eol/EndOfLineService;->mBootCompleted:Z

    .line 78
    iput-boolean v1, p0, Lcom/yfvet/server/eol/EndOfLineService;->mDbusReady:Z

    .line 100
    new-instance v1, Lcom/yfvet/server/eol/EndOfLineService$EolBroadcastReceiver;

    invoke-direct {v1, p0}, Lcom/yfvet/server/eol/EndOfLineService$EolBroadcastReceiver;-><init>(Lcom/yfvet/server/eol/EndOfLineService;)V

    iput-object v1, p0, Lcom/yfvet/server/eol/EndOfLineService;->mBroadcastReceiver:Lcom/yfvet/server/eol/EndOfLineService$EolBroadcastReceiver;

    .line 102
    new-instance v1, Lcom/yfvet/server/eol/EndOfLineService$1;

    invoke-direct {v1, p0}, Lcom/yfvet/server/eol/EndOfLineService$1;-><init>(Lcom/yfvet/server/eol/EndOfLineService;)V

    iput-object v1, p0, Lcom/yfvet/server/eol/EndOfLineService;->mDbusCallback:Lcom/yfvet/javadbus/Dbus$DbusCallback;

    .line 175
    iput-object p1, p0, Lcom/yfvet/server/eol/EndOfLineService;->mContext:Landroid/content/Context;

    .line 176
    const-string v1, "broadcastradio"

    invoke-virtual {p1, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/radio/RadioManager;

    iput-object v1, p0, Lcom/yfvet/server/eol/EndOfLineService;->mRadioManager:Landroid/hardware/radio/RadioManager;

    .line 178
    iget-object v1, p0, Lcom/yfvet/server/eol/EndOfLineService;->mContext:Landroid/content/Context;

    const-string v2, "audio"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/media/AudioManager;

    iput-object v1, p0, Lcom/yfvet/server/eol/EndOfLineService;->mAudioManager:Landroid/media/AudioManager;

    .line 180
    iget-object v1, p0, Lcom/yfvet/server/eol/EndOfLineService;->mContext:Landroid/content/Context;

    const-string v2, "wifi"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/WifiManager;

    iput-object v1, p0, Lcom/yfvet/server/eol/EndOfLineService;->mWifiManager:Landroid/net/wifi/WifiManager;

    .line 182
    iget-object v1, p0, Lcom/yfvet/server/eol/EndOfLineService;->mContext:Landroid/content/Context;

    const-string v2, "activity"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/ActivityManager;

    iput-object v1, p0, Lcom/yfvet/server/eol/EndOfLineService;->mActivityManager:Landroid/app/ActivityManager;

    .line 183
    new-instance v1, Lcom/yfvet/server/eol/dto/EolToolTest;

    iget-object v2, p0, Lcom/yfvet/server/eol/EndOfLineService;->mWifiManager:Landroid/net/wifi/WifiManager;

    iget-object v3, p0, Lcom/yfvet/server/eol/EndOfLineService;->mContext:Landroid/content/Context;

    invoke-direct {v1, v2, v3}, Lcom/yfvet/server/eol/dto/EolToolTest;-><init>(Landroid/net/wifi/WifiManager;Landroid/content/Context;)V

    iput-object v1, p0, Lcom/yfvet/server/eol/EndOfLineService;->utils:Lcom/yfvet/server/eol/dto/EolToolTest;

    .line 184
    const-string v1, "persist.eol.test"

    const-string v2, "0"

    invoke-static {v1, v2}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 185
    iget-boolean v1, p0, Lcom/yfvet/server/eol/EndOfLineService;->DBUG:Z

    if-eqz v1, :cond_0

    const-string v1, "EolService"

    const-string v2, "EndOfLineService persist.eol.test 0"

    invoke-static {v1, v2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 187
    :cond_0
    new-instance v1, Lcom/yfvet/server/eol/dto/EolMediaTest;

    iget-object v2, p0, Lcom/yfvet/server/eol/EndOfLineService;->mContext:Landroid/content/Context;

    invoke-direct {v1, v2}, Lcom/yfvet/server/eol/dto/EolMediaTest;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/yfvet/server/eol/EndOfLineService;->mEolMediaTest:Lcom/yfvet/server/eol/dto/EolMediaTest;

    .line 188
    new-instance v1, Lcom/yfvet/server/eol/dto/EolWlanTest;

    iget-object v2, p0, Lcom/yfvet/server/eol/EndOfLineService;->mContext:Landroid/content/Context;

    invoke-direct {v1, v2}, Lcom/yfvet/server/eol/dto/EolWlanTest;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/yfvet/server/eol/EndOfLineService;->mEolWlanTest:Lcom/yfvet/server/eol/dto/EolWlanTest;

    .line 189
    new-instance v1, Lcom/yfvet/server/eol/dto/EolBlueTest;

    iget-object v2, p0, Lcom/yfvet/server/eol/EndOfLineService;->mContext:Landroid/content/Context;

    invoke-direct {v1, v2}, Lcom/yfvet/server/eol/dto/EolBlueTest;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/yfvet/server/eol/EndOfLineService;->mEolBlueTest:Lcom/yfvet/server/eol/dto/EolBlueTest;

    .line 190
    new-instance v1, Lcom/yfvet/server/eol/dto/EolAudioTest;

    iget-object v2, p0, Lcom/yfvet/server/eol/EndOfLineService;->mContext:Landroid/content/Context;

    invoke-direct {v1, v2}, Lcom/yfvet/server/eol/dto/EolAudioTest;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/yfvet/server/eol/EndOfLineService;->mEolAudioTest:Lcom/yfvet/server/eol/dto/EolAudioTest;

    .line 191
    new-instance v1, Lcom/yfvet/server/eol/dto/EolCamTest;

    iget-object v2, p0, Lcom/yfvet/server/eol/EndOfLineService;->mContext:Landroid/content/Context;

    invoke-direct {v1, v2}, Lcom/yfvet/server/eol/dto/EolCamTest;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/yfvet/server/eol/EndOfLineService;->mEolCamTest:Lcom/yfvet/server/eol/dto/EolCamTest;

    .line 192
    new-instance v1, Lcom/yfvet/server/eol/dto/EolRadioTest;

    iget-object v2, p0, Lcom/yfvet/server/eol/EndOfLineService;->mContext:Landroid/content/Context;

    invoke-direct {v1, v2}, Lcom/yfvet/server/eol/dto/EolRadioTest;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/yfvet/server/eol/EndOfLineService;->mEolRadioTest:Lcom/yfvet/server/eol/dto/EolRadioTest;

    .line 193
    new-instance v1, Lcom/yfvet/server/eol/dto/EolCdiagTest;

    iget-object v2, p0, Lcom/yfvet/server/eol/EndOfLineService;->mContext:Landroid/content/Context;

    invoke-direct {v1, v2}, Lcom/yfvet/server/eol/dto/EolCdiagTest;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/yfvet/server/eol/EndOfLineService;->mEolCdgTest:Lcom/yfvet/server/eol/dto/EolCdiagTest;

    .line 194
    new-instance v1, Lcom/yfvet/server/eol/dto/EolDiagTest;

    iget-object v2, p0, Lcom/yfvet/server/eol/EndOfLineService;->mContext:Landroid/content/Context;

    invoke-direct {v1, v2}, Lcom/yfvet/server/eol/dto/EolDiagTest;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/yfvet/server/eol/EndOfLineService;->mEolDiagTest:Lcom/yfvet/server/eol/dto/EolDiagTest;

    .line 195
    new-instance v1, Lcom/yfvet/server/eol/dto/EolDabTest;

    iget-object v2, p0, Lcom/yfvet/server/eol/EndOfLineService;->mContext:Landroid/content/Context;

    invoke-direct {v1, v2}, Lcom/yfvet/server/eol/dto/EolDabTest;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/yfvet/server/eol/EndOfLineService;->mEolDabTest:Lcom/yfvet/server/eol/dto/EolDabTest;

    .line 196
    new-instance v1, Lcom/yfvet/server/eol/dto/SystemDiagTest;

    iget-object v2, p0, Lcom/yfvet/server/eol/EndOfLineService;->mContext:Landroid/content/Context;

    invoke-direct {v1, v2}, Lcom/yfvet/server/eol/dto/SystemDiagTest;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/yfvet/server/eol/EndOfLineService;->mSystemDiagTest:Lcom/yfvet/server/eol/dto/SystemDiagTest;

    .line 197
    new-instance v1, Landroid/os/HandlerThread;

    const-string v2, "EOLService"

    invoke-direct {v1, v2}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object v1, p0, Lcom/yfvet/server/eol/EndOfLineService;->mHandlerThread:Landroid/os/HandlerThread;

    .line 198
    invoke-virtual {v1}, Landroid/os/HandlerThread;->start()V

    .line 199
    new-instance v1, Lcom/yfvet/server/eol/EndOfLineService$ServiceHandler;

    iget-object v2, p0, Lcom/yfvet/server/eol/EndOfLineService;->mHandlerThread:Landroid/os/HandlerThread;

    invoke-virtual {v2}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, p0, v2}, Lcom/yfvet/server/eol/EndOfLineService$ServiceHandler;-><init>(Lcom/yfvet/server/eol/EndOfLineService;Landroid/os/Looper;)V

    iput-object v1, p0, Lcom/yfvet/server/eol/EndOfLineService;->mHandler:Lcom/yfvet/server/eol/EndOfLineService$ServiceHandler;

    .line 200
    invoke-virtual {v1, v0}, Lcom/yfvet/server/eol/EndOfLineService$ServiceHandler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    .line 201
    return-void
.end method

.method static synthetic access$000(Lcom/yfvet/server/eol/EndOfLineService;)Z
    .locals 1
    .param p0, "x0"    # Lcom/yfvet/server/eol/EndOfLineService;

    .line 57
    iget-boolean v0, p0, Lcom/yfvet/server/eol/EndOfLineService;->DBUG:Z

    return v0
.end method

.method static synthetic access$100(Lcom/yfvet/server/eol/EndOfLineService;)Lcom/yfvet/server/eol/EndOfLineService$ServiceHandler;
    .locals 1
    .param p0, "x0"    # Lcom/yfvet/server/eol/EndOfLineService;

    .line 57
    iget-object v0, p0, Lcom/yfvet/server/eol/EndOfLineService;->mHandler:Lcom/yfvet/server/eol/EndOfLineService$ServiceHandler;

    return-object v0
.end method

.method static synthetic access$1000(Lcom/yfvet/server/eol/EndOfLineService;)Lcom/yfvet/server/eol/dto/EolDiagTest;
    .locals 1
    .param p0, "x0"    # Lcom/yfvet/server/eol/EndOfLineService;

    .line 57
    iget-object v0, p0, Lcom/yfvet/server/eol/EndOfLineService;->mEolDiagTest:Lcom/yfvet/server/eol/dto/EolDiagTest;

    return-object v0
.end method

.method static synthetic access$1100(Lcom/yfvet/server/eol/EndOfLineService;)Lcom/yfvet/server/eol/dto/EolDabTest;
    .locals 1
    .param p0, "x0"    # Lcom/yfvet/server/eol/EndOfLineService;

    .line 57
    iget-object v0, p0, Lcom/yfvet/server/eol/EndOfLineService;->mEolDabTest:Lcom/yfvet/server/eol/dto/EolDabTest;

    return-object v0
.end method

.method static synthetic access$1200(Lcom/yfvet/server/eol/EndOfLineService;)Lcom/yfvet/server/eol/dto/SystemDiagTest;
    .locals 1
    .param p0, "x0"    # Lcom/yfvet/server/eol/EndOfLineService;

    .line 57
    iget-object v0, p0, Lcom/yfvet/server/eol/EndOfLineService;->mSystemDiagTest:Lcom/yfvet/server/eol/dto/SystemDiagTest;

    return-object v0
.end method

.method static synthetic access$1300(Lcom/yfvet/server/eol/EndOfLineService;)Landroid/content/Context;
    .locals 1
    .param p0, "x0"    # Lcom/yfvet/server/eol/EndOfLineService;

    .line 57
    iget-object v0, p0, Lcom/yfvet/server/eol/EndOfLineService;->mContext:Landroid/content/Context;

    return-object v0
.end method

.method static synthetic access$200(Lcom/yfvet/server/eol/EndOfLineService;)V
    .locals 0
    .param p0, "x0"    # Lcom/yfvet/server/eol/EndOfLineService;

    .line 57
    invoke-direct {p0}, Lcom/yfvet/server/eol/EndOfLineService;->init()V

    return-void
.end method

.method static synthetic access$300(Lcom/yfvet/server/eol/EndOfLineService;)Lcom/yfvet/server/eol/dto/EolWlanTest;
    .locals 1
    .param p0, "x0"    # Lcom/yfvet/server/eol/EndOfLineService;

    .line 57
    iget-object v0, p0, Lcom/yfvet/server/eol/EndOfLineService;->mEolWlanTest:Lcom/yfvet/server/eol/dto/EolWlanTest;

    return-object v0
.end method

.method static synthetic access$400(Lcom/yfvet/server/eol/EndOfLineService;)Lcom/yfvet/server/eol/dto/EolBlueTest;
    .locals 1
    .param p0, "x0"    # Lcom/yfvet/server/eol/EndOfLineService;

    .line 57
    iget-object v0, p0, Lcom/yfvet/server/eol/EndOfLineService;->mEolBlueTest:Lcom/yfvet/server/eol/dto/EolBlueTest;

    return-object v0
.end method

.method static synthetic access$500(Lcom/yfvet/server/eol/EndOfLineService;)Lcom/yfvet/server/eol/dto/EolRadioTest;
    .locals 1
    .param p0, "x0"    # Lcom/yfvet/server/eol/EndOfLineService;

    .line 57
    iget-object v0, p0, Lcom/yfvet/server/eol/EndOfLineService;->mEolRadioTest:Lcom/yfvet/server/eol/dto/EolRadioTest;

    return-object v0
.end method

.method static synthetic access$600(Lcom/yfvet/server/eol/EndOfLineService;)Lcom/yfvet/server/eol/dto/EolMediaTest;
    .locals 1
    .param p0, "x0"    # Lcom/yfvet/server/eol/EndOfLineService;

    .line 57
    iget-object v0, p0, Lcom/yfvet/server/eol/EndOfLineService;->mEolMediaTest:Lcom/yfvet/server/eol/dto/EolMediaTest;

    return-object v0
.end method

.method static synthetic access$700(Lcom/yfvet/server/eol/EndOfLineService;)Lcom/yfvet/server/eol/dto/EolAudioTest;
    .locals 1
    .param p0, "x0"    # Lcom/yfvet/server/eol/EndOfLineService;

    .line 57
    iget-object v0, p0, Lcom/yfvet/server/eol/EndOfLineService;->mEolAudioTest:Lcom/yfvet/server/eol/dto/EolAudioTest;

    return-object v0
.end method

.method static synthetic access$800(Lcom/yfvet/server/eol/EndOfLineService;)Lcom/yfvet/server/eol/dto/EolCamTest;
    .locals 1
    .param p0, "x0"    # Lcom/yfvet/server/eol/EndOfLineService;

    .line 57
    iget-object v0, p0, Lcom/yfvet/server/eol/EndOfLineService;->mEolCamTest:Lcom/yfvet/server/eol/dto/EolCamTest;

    return-object v0
.end method

.method static synthetic access$900(Lcom/yfvet/server/eol/EndOfLineService;)Lcom/yfvet/server/eol/dto/EolCdiagTest;
    .locals 1
    .param p0, "x0"    # Lcom/yfvet/server/eol/EndOfLineService;

    .line 57
    iget-object v0, p0, Lcom/yfvet/server/eol/EndOfLineService;->mEolCdgTest:Lcom/yfvet/server/eol/dto/EolCdiagTest;

    return-object v0
.end method

.method private getTestModeSts()V
    .locals 5

    .line 265
    const/4 v0, 0x1

    new-array v1, v0, [B

    .line 266
    .local v1, "SendData":[B
    const/16 v2, -0x12

    const/4 v3, 0x0

    aput-byte v2, v1, v3

    .line 267
    iget-boolean v2, p0, Lcom/yfvet/server/eol/EndOfLineService;->DBUG:Z

    if-eqz v2, :cond_0

    .line 268
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getTestModeSts SendData = "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v3, v1, v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "EolService"

    invoke-static {v3, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 270
    :cond_0
    iget-object v2, p0, Lcom/yfvet/server/eol/EndOfLineService;->mDbus:Lcom/yfvet/javadbus/Dbus;

    const-string v3, "AI.eol.sigin"

    const-string v4, "car_diag_to_eol"

    invoke-virtual {v2, v3, v4, v0, v1}, Lcom/yfvet/javadbus/Dbus;->Send(Ljava/lang/String;Ljava/lang/String;I[B)Z

    .line 271
    return-void
.end method

.method private init()V
    .locals 4

    .line 203
    const-string v0, "EolService"

    invoke-static {}, Lcom/yfvet/javadbus/Dbus;->getInstance()Lcom/yfvet/javadbus/Dbus;

    move-result-object v1

    iput-object v1, p0, Lcom/yfvet/server/eol/EndOfLineService;->mDbus:Lcom/yfvet/javadbus/Dbus;

    .line 204
    iget-object v2, p0, Lcom/yfvet/server/eol/EndOfLineService;->utils:Lcom/yfvet/server/eol/dto/EolToolTest;

    invoke-virtual {v2, v1}, Lcom/yfvet/server/eol/dto/EolToolTest;->setDbus(Lcom/yfvet/javadbus/Dbus;)V

    .line 205
    iget-object v1, p0, Lcom/yfvet/server/eol/EndOfLineService;->mEolMediaTest:Lcom/yfvet/server/eol/dto/EolMediaTest;

    iget-object v2, p0, Lcom/yfvet/server/eol/EndOfLineService;->mDbus:Lcom/yfvet/javadbus/Dbus;

    invoke-virtual {v1, p0, v2}, Lcom/yfvet/server/eol/dto/EolMediaTest;->setDbus(Lcom/yfvet/server/eol/EndOfLineService;Lcom/yfvet/javadbus/Dbus;)V

    .line 206
    iget-object v1, p0, Lcom/yfvet/server/eol/EndOfLineService;->mEolWlanTest:Lcom/yfvet/server/eol/dto/EolWlanTest;

    iget-object v2, p0, Lcom/yfvet/server/eol/EndOfLineService;->mDbus:Lcom/yfvet/javadbus/Dbus;

    invoke-virtual {v1, p0, v2}, Lcom/yfvet/server/eol/dto/EolWlanTest;->setDbus(Lcom/yfvet/server/eol/EndOfLineService;Lcom/yfvet/javadbus/Dbus;)V

    .line 207
    iget-object v1, p0, Lcom/yfvet/server/eol/EndOfLineService;->mEolBlueTest:Lcom/yfvet/server/eol/dto/EolBlueTest;

    iget-object v2, p0, Lcom/yfvet/server/eol/EndOfLineService;->mDbus:Lcom/yfvet/javadbus/Dbus;

    invoke-virtual {v1, p0, v2}, Lcom/yfvet/server/eol/dto/EolBlueTest;->setDbus(Lcom/yfvet/server/eol/EndOfLineService;Lcom/yfvet/javadbus/Dbus;)V

    .line 208
    iget-object v1, p0, Lcom/yfvet/server/eol/EndOfLineService;->mEolAudioTest:Lcom/yfvet/server/eol/dto/EolAudioTest;

    iget-object v2, p0, Lcom/yfvet/server/eol/EndOfLineService;->mDbus:Lcom/yfvet/javadbus/Dbus;

    invoke-virtual {v1, p0, v2}, Lcom/yfvet/server/eol/dto/EolAudioTest;->setDbus(Lcom/yfvet/server/eol/EndOfLineService;Lcom/yfvet/javadbus/Dbus;)V

    .line 209
    iget-object v1, p0, Lcom/yfvet/server/eol/EndOfLineService;->mEolCamTest:Lcom/yfvet/server/eol/dto/EolCamTest;

    iget-object v2, p0, Lcom/yfvet/server/eol/EndOfLineService;->mDbus:Lcom/yfvet/javadbus/Dbus;

    invoke-virtual {v1, p0, v2}, Lcom/yfvet/server/eol/dto/EolCamTest;->setDbus(Lcom/yfvet/server/eol/EndOfLineService;Lcom/yfvet/javadbus/Dbus;)V

    .line 210
    iget-object v1, p0, Lcom/yfvet/server/eol/EndOfLineService;->mEolRadioTest:Lcom/yfvet/server/eol/dto/EolRadioTest;

    iget-object v2, p0, Lcom/yfvet/server/eol/EndOfLineService;->mDbus:Lcom/yfvet/javadbus/Dbus;

    invoke-virtual {v1, p0, v2}, Lcom/yfvet/server/eol/dto/EolRadioTest;->setDbus(Lcom/yfvet/server/eol/EndOfLineService;Lcom/yfvet/javadbus/Dbus;)V

    .line 211
    iget-object v1, p0, Lcom/yfvet/server/eol/EndOfLineService;->mEolCdgTest:Lcom/yfvet/server/eol/dto/EolCdiagTest;

    iget-object v2, p0, Lcom/yfvet/server/eol/EndOfLineService;->mDbus:Lcom/yfvet/javadbus/Dbus;

    invoke-virtual {v1, p0, v2}, Lcom/yfvet/server/eol/dto/EolCdiagTest;->setDbus(Lcom/yfvet/server/eol/EndOfLineService;Lcom/yfvet/javadbus/Dbus;)V

    .line 212
    iget-object v1, p0, Lcom/yfvet/server/eol/EndOfLineService;->mEolDiagTest:Lcom/yfvet/server/eol/dto/EolDiagTest;

    iget-object v2, p0, Lcom/yfvet/server/eol/EndOfLineService;->mDbus:Lcom/yfvet/javadbus/Dbus;

    invoke-virtual {v1, p0, v2}, Lcom/yfvet/server/eol/dto/EolDiagTest;->setDbus(Lcom/yfvet/server/eol/EndOfLineService;Lcom/yfvet/javadbus/Dbus;)V

    .line 213
    iget-object v1, p0, Lcom/yfvet/server/eol/EndOfLineService;->mEolDabTest:Lcom/yfvet/server/eol/dto/EolDabTest;

    iget-object v2, p0, Lcom/yfvet/server/eol/EndOfLineService;->mDbus:Lcom/yfvet/javadbus/Dbus;

    invoke-virtual {v1, p0, v2}, Lcom/yfvet/server/eol/dto/EolDabTest;->setDbus(Lcom/yfvet/server/eol/EndOfLineService;Lcom/yfvet/javadbus/Dbus;)V

    .line 214
    iget-object v1, p0, Lcom/yfvet/server/eol/EndOfLineService;->mSystemDiagTest:Lcom/yfvet/server/eol/dto/SystemDiagTest;

    iget-object v2, p0, Lcom/yfvet/server/eol/EndOfLineService;->mDbus:Lcom/yfvet/javadbus/Dbus;

    invoke-virtual {v1, p0, v2}, Lcom/yfvet/server/eol/dto/SystemDiagTest;->setDbus(Lcom/yfvet/server/eol/EndOfLineService;Lcom/yfvet/javadbus/Dbus;)V

    .line 216
    :goto_0
    :try_start_0
    iget-object v1, p0, Lcom/yfvet/server/eol/EndOfLineService;->mDbus:Lcom/yfvet/javadbus/Dbus;

    const-string v2, "AI.eol.sigout"

    iget-object v3, p0, Lcom/yfvet/server/eol/EndOfLineService;->mDbusCallback:Lcom/yfvet/javadbus/Dbus$DbusCallback;

    invoke-virtual {v1, v2, v3}, Lcom/yfvet/javadbus/Dbus;->AddReceiveCallback(Ljava/lang/String;Lcom/yfvet/javadbus/Dbus$DbusCallback;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 217
    const-wide/16 v1, 0x3e8

    invoke-static {v1, v2}, Ljava/lang/Thread;->sleep(J)V

    goto :goto_0

    .line 219
    :cond_0
    iget-boolean v1, p0, Lcom/yfvet/server/eol/EndOfLineService;->DBUG:Z

    if-eqz v1, :cond_1

    const-string v1, "dbus is ready->"

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 222
    :cond_1
    goto :goto_1

    .line 220
    :catch_0
    move-exception v1

    .line 221
    .local v1, "ie":Ljava/lang/InterruptedException;
    invoke-virtual {v1}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 223
    .end local v1    # "ie":Ljava/lang/InterruptedException;
    :goto_1
    invoke-direct {p0}, Lcom/yfvet/server/eol/EndOfLineService;->getTestModeSts()V

    .line 225
    new-instance v1, Landroid/content/IntentFilter;

    invoke-direct {v1}, Landroid/content/IntentFilter;-><init>()V

    .line 226
    .local v1, "filter":Landroid/content/IntentFilter;
    const-string v2, "ACTION_CAR_DIAG_RESPONSE_MESSAGE_NOTIFY"

    invoke-virtual {v1, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 227
    iget-object v2, p0, Lcom/yfvet/server/eol/EndOfLineService;->mContext:Landroid/content/Context;

    iget-object v3, p0, Lcom/yfvet/server/eol/EndOfLineService;->mBroadcastReceiver:Lcom/yfvet/server/eol/EndOfLineService$EolBroadcastReceiver;

    invoke-virtual {v2, v3, v1}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 228
    iget-boolean v2, p0, Lcom/yfvet/server/eol/EndOfLineService;->DBUG:Z

    if-eqz v2, :cond_2

    const-string v2, "EolBroadcastReceiver is ready->"

    invoke-static {v0, v2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 229
    :cond_2
    return-void
.end method


# virtual methods
.method public isTopActivity(Ljava/lang/String;)Z
    .locals 7
    .param p1, "value"    # Ljava/lang/String;

    .line 245
    iget-object v0, p0, Lcom/yfvet/server/eol/EndOfLineService;->mContext:Landroid/content/Context;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 247
    iget-object v0, p0, Lcom/yfvet/server/eol/EndOfLineService;->mActivityManager:Landroid/app/ActivityManager;

    if-eqz v0, :cond_1

    .line 248
    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroid/app/ActivityManager;->getRunningTasks(I)Ljava/util/List;

    move-result-object v0

    .line 249
    .local v0, "runningTasks":Ljava/util/List;, "Ljava/util/List<Landroid/app/ActivityManager$RunningTaskInfo;>;"
    if-eqz v0, :cond_1

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    if-eqz v3, :cond_1

    .line 250
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/app/ActivityManager$RunningTaskInfo;

    .line 251
    .local v3, "taskInfo":Landroid/app/ActivityManager$RunningTaskInfo;
    if-eqz v3, :cond_1

    .line 252
    iget-object v4, v3, Landroid/app/ActivityManager$RunningTaskInfo;->topActivity:Landroid/content/ComponentName;

    if-eqz v4, :cond_1

    .line 253
    iget-object v4, v3, Landroid/app/ActivityManager$RunningTaskInfo;->topActivity:Landroid/content/ComponentName;

    invoke-virtual {v4}, Landroid/content/ComponentName;->toString()Ljava/lang/String;

    move-result-object v4

    .line 254
    .local v4, "topActivity":Ljava/lang/String;
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "taskInfo.topActivity : "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v6, "EolService"

    invoke-static {v6, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 255
    if-eqz v4, :cond_0

    invoke-virtual {v4, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_0

    move v1, v2

    :cond_0
    return v1

    .line 261
    .end local v0    # "runningTasks":Ljava/util/List;, "Ljava/util/List<Landroid/app/ActivityManager$RunningTaskInfo;>;"
    .end local v3    # "taskInfo":Landroid/app/ActivityManager$RunningTaskInfo;
    .end local v4    # "topActivity":Ljava/lang/String;
    :cond_1
    return v1
.end method

.method public onBootPhase(I)V
    .locals 1
    .param p1, "phase"    # I

    .line 238
    const/16 v0, 0x3e8

    if-ne p1, v0, :cond_0

    .line 239
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/yfvet/server/eol/EndOfLineService;->mBootCompleted:Z

    .line 241
    :cond_0
    return-void
.end method

.method public onStart()V
    .locals 2

    .line 233
    iget-boolean v0, p0, Lcom/yfvet/server/eol/EndOfLineService;->DBUG:Z

    if-eqz v0, :cond_0

    const-string v0, "EolService"

    const-string v1, "onStart()"

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 234
    :cond_0
    return-void
.end method
