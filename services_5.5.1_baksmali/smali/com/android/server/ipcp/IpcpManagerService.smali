.class public Lcom/android/server/ipcp/IpcpManagerService;
.super Landroid/app/ipcp/IIpcpManager$Stub;
.source "IpcpManagerService.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/ipcp/IpcpManagerService$JniCallbackEvent;
    }
.end annotation


# static fields
.field private static final DEBUG:Z = false

.field private static final TAG:Ljava/lang/String; = "IpcpManagerService_java"


# instance fields
.field private final mContext:Landroid/content/Context;

.field private mEvent:Lcom/android/server/ipcp/IpcpManagerService$JniCallbackEvent;

.field private final mIpcpClientCallbackMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "Landroid/app/ipcp/IIpcpDataCallback;",
            ">;"
        }
    .end annotation
.end field

.field private final mIpcpserverCallbackMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "Landroid/app/ipcp/IIpcpDataCallback;",
            ">;"
        }
    .end annotation
.end field

.field private mNative:Lcom/android/server/ipcp/IpcpServiceNative;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;

    .line 85
    invoke-direct {p0}, Landroid/app/ipcp/IIpcpManager$Stub;-><init>()V

    .line 35
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/ipcp/IpcpManagerService;->mIpcpClientCallbackMap:Ljava/util/Map;

    .line 37
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/ipcp/IpcpManagerService;->mIpcpserverCallbackMap:Ljava/util/Map;

    .line 38
    new-instance v0, Lcom/android/server/ipcp/IpcpManagerService$JniCallbackEvent;

    invoke-direct {v0, p0}, Lcom/android/server/ipcp/IpcpManagerService$JniCallbackEvent;-><init>(Lcom/android/server/ipcp/IpcpManagerService;)V

    iput-object v0, p0, Lcom/android/server/ipcp/IpcpManagerService;->mEvent:Lcom/android/server/ipcp/IpcpManagerService$JniCallbackEvent;

    .line 86
    iput-object p1, p0, Lcom/android/server/ipcp/IpcpManagerService;->mContext:Landroid/content/Context;

    .line 87
    invoke-direct {p0}, Lcom/android/server/ipcp/IpcpManagerService;->init()V

    .line 88
    const-string v0, "IpcpManagerService_java"

    const-string v1, "IpcpManagerService start"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 89
    return-void
.end method

.method static synthetic access$000(Lcom/android/server/ipcp/IpcpManagerService;)Ljava/util/Map;
    .locals 1
    .param p0, "x0"    # Lcom/android/server/ipcp/IpcpManagerService;

    .line 27
    iget-object v0, p0, Lcom/android/server/ipcp/IpcpManagerService;->mIpcpClientCallbackMap:Ljava/util/Map;

    return-object v0
.end method

.method static synthetic access$100(Lcom/android/server/ipcp/IpcpManagerService;)Ljava/util/Map;
    .locals 1
    .param p0, "x0"    # Lcom/android/server/ipcp/IpcpManagerService;

    .line 27
    iget-object v0, p0, Lcom/android/server/ipcp/IpcpManagerService;->mIpcpserverCallbackMap:Ljava/util/Map;

    return-object v0
.end method

.method private init()V
    .locals 2

    .line 92
    const-string v0, "IpcpManagerService_java"

    const-string v1, "IpcpManagerService start init "

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 93
    invoke-static {}, Lcom/android/server/ipcp/IpcpServiceNative;->getInstance()Lcom/android/server/ipcp/IpcpServiceNative;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/ipcp/IpcpManagerService;->mNative:Lcom/android/server/ipcp/IpcpServiceNative;

    .line 94
    return-void
.end method


# virtual methods
.method public clientInit(ILandroid/app/ipcp/IpcpClientInitInfo;Landroid/app/ipcp/IIpcpDataCallback;)J
    .locals 5
    .param p1, "serviceId"    # I
    .param p2, "info"    # Landroid/app/ipcp/IpcpClientInitInfo;
    .param p3, "callback"    # Landroid/app/ipcp/IIpcpDataCallback;

    .line 101
    iget-object v0, p0, Lcom/android/server/ipcp/IpcpManagerService;->mNative:Lcom/android/server/ipcp/IpcpServiceNative;

    iget-object v1, p0, Lcom/android/server/ipcp/IpcpManagerService;->mEvent:Lcom/android/server/ipcp/IpcpManagerService$JniCallbackEvent;

    invoke-virtual {v0, p1, p2, v1}, Lcom/android/server/ipcp/IpcpServiceNative;->nativeClientInit(ILandroid/app/ipcp/IpcpClientInitInfo;Ljava/lang/Object;)J

    move-result-wide v0

    .line 102
    .local v0, "handler":J
    iget-object v2, p0, Lcom/android/server/ipcp/IpcpManagerService;->mIpcpClientCallbackMap:Ljava/util/Map;

    monitor-enter v2

    .line 103
    :try_start_0
    iget-object v3, p0, Lcom/android/server/ipcp/IpcpManagerService;->mIpcpClientCallbackMap:Ljava/util/Map;

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 104
    monitor-exit v2

    return-wide v0

    .line 106
    :cond_0
    iget-object v3, p0, Lcom/android/server/ipcp/IpcpManagerService;->mIpcpClientCallbackMap:Ljava/util/Map;

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-interface {v3, v4, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 108
    monitor-exit v2

    .line 109
    return-wide v0

    .line 108
    :catchall_0
    move-exception v3

    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v3
.end method

.method public destoryHandler(J)Z
    .locals 3
    .param p1, "handler"    # J

    .line 149
    iget-object v0, p0, Lcom/android/server/ipcp/IpcpManagerService;->mIpcpClientCallbackMap:Ljava/util/Map;

    monitor-enter v0

    .line 150
    :try_start_0
    iget-object v1, p0, Lcom/android/server/ipcp/IpcpManagerService;->mIpcpClientCallbackMap:Ljava/util/Map;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 151
    iget-object v1, p0, Lcom/android/server/ipcp/IpcpManagerService;->mIpcpClientCallbackMap:Ljava/util/Map;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 153
    :cond_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 154
    iget-object v1, p0, Lcom/android/server/ipcp/IpcpManagerService;->mIpcpserverCallbackMap:Ljava/util/Map;

    monitor-enter v1

    .line 155
    :try_start_1
    iget-object v0, p0, Lcom/android/server/ipcp/IpcpManagerService;->mIpcpserverCallbackMap:Ljava/util/Map;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 156
    iget-object v0, p0, Lcom/android/server/ipcp/IpcpManagerService;->mIpcpserverCallbackMap:Ljava/util/Map;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 158
    :cond_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 159
    iget-object v0, p0, Lcom/android/server/ipcp/IpcpManagerService;->mNative:Lcom/android/server/ipcp/IpcpServiceNative;

    invoke-virtual {v0, p1, p2}, Lcom/android/server/ipcp/IpcpServiceNative;->nativeDestroyHandler(J)Z

    move-result v0

    return v0

    .line 158
    :catchall_0
    move-exception v0

    :try_start_2
    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v0

    .line 153
    :catchall_1
    move-exception v1

    :try_start_3
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw v1
.end method

.method public notifyMessage(JLandroid/app/ipcp/IpcpServerIpInfo;Landroid/app/ipcp/IpcpServerMsgInfo;)V
    .locals 1
    .param p1, "handler"    # J
    .param p3, "serverIpInfo"    # Landroid/app/ipcp/IpcpServerIpInfo;
    .param p4, "serverMsgInfo"    # Landroid/app/ipcp/IpcpServerMsgInfo;

    .line 141
    iget-object v0, p0, Lcom/android/server/ipcp/IpcpManagerService;->mNative:Lcom/android/server/ipcp/IpcpServiceNative;

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/android/server/ipcp/IpcpServiceNative;->nativeServerNotificationMessage(JLandroid/app/ipcp/IpcpServerIpInfo;Landroid/app/ipcp/IpcpServerMsgInfo;)Z

    .line 142
    return-void
.end method

.method public sendMessage(JLandroid/app/ipcp/IpcpClientMsgInfo;I)V
    .locals 1
    .param p1, "handler"    # J
    .param p3, "clientMsgInfo"    # Landroid/app/ipcp/IpcpClientMsgInfo;
    .param p4, "protocalType"    # I

    .line 117
    iget-object v0, p0, Lcom/android/server/ipcp/IpcpManagerService;->mNative:Lcom/android/server/ipcp/IpcpServiceNative;

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/android/server/ipcp/IpcpServiceNative;->nativeClientSendMsg(JLandroid/app/ipcp/IpcpClientMsgInfo;I)Z

    .line 118
    return-void
.end method

.method public serverInit(IILandroid/app/ipcp/IpcpServerIpInitInfo;Landroid/app/ipcp/IIpcpDataCallback;)J
    .locals 5
    .param p1, "proType"    # I
    .param p2, "serviceId"    # I
    .param p3, "serverIpInitInfo"    # Landroid/app/ipcp/IpcpServerIpInitInfo;
    .param p4, "callback"    # Landroid/app/ipcp/IIpcpDataCallback;

    .line 125
    iget-object v0, p0, Lcom/android/server/ipcp/IpcpManagerService;->mNative:Lcom/android/server/ipcp/IpcpServiceNative;

    iget-object v1, p0, Lcom/android/server/ipcp/IpcpManagerService;->mEvent:Lcom/android/server/ipcp/IpcpManagerService$JniCallbackEvent;

    invoke-virtual {v0, p1, p2, p3, v1}, Lcom/android/server/ipcp/IpcpServiceNative;->nativeServerCreateServer(IILandroid/app/ipcp/IpcpServerIpInitInfo;Ljava/lang/Object;)J

    move-result-wide v0

    .line 126
    .local v0, "handler":J
    iget-object v2, p0, Lcom/android/server/ipcp/IpcpManagerService;->mIpcpserverCallbackMap:Ljava/util/Map;

    monitor-enter v2

    .line 127
    :try_start_0
    iget-object v3, p0, Lcom/android/server/ipcp/IpcpManagerService;->mIpcpserverCallbackMap:Ljava/util/Map;

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 128
    monitor-exit v2

    return-wide v0

    .line 130
    :cond_0
    iget-object v3, p0, Lcom/android/server/ipcp/IpcpManagerService;->mIpcpserverCallbackMap:Ljava/util/Map;

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-interface {v3, v4, p4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 132
    monitor-exit v2

    .line 133
    return-wide v0

    .line 132
    :catchall_0
    move-exception v3

    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v3
.end method
