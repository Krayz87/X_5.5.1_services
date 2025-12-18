.class public Lcom/android/server/ipcp/IpcpServiceNative;
.super Ljava/lang/Object;
.source "IpcpServiceNative.java"


# static fields
.field private static volatile mInstance:Lcom/android/server/ipcp/IpcpServiceNative;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 37
    const-string/jumbo v0, "ipcp_manager"

    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    .line 38
    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 43
    return-void
.end method

.method public static getInstance()Lcom/android/server/ipcp/IpcpServiceNative;
    .locals 2

    .line 46
    sget-object v0, Lcom/android/server/ipcp/IpcpServiceNative;->mInstance:Lcom/android/server/ipcp/IpcpServiceNative;

    if-nez v0, :cond_1

    .line 47
    const-class v0, Lcom/android/server/ipcp/IpcpServiceNative;

    monitor-enter v0

    .line 48
    :try_start_0
    sget-object v1, Lcom/android/server/ipcp/IpcpServiceNative;->mInstance:Lcom/android/server/ipcp/IpcpServiceNative;

    if-nez v1, :cond_0

    .line 49
    new-instance v1, Lcom/android/server/ipcp/IpcpServiceNative;

    invoke-direct {v1}, Lcom/android/server/ipcp/IpcpServiceNative;-><init>()V

    sput-object v1, Lcom/android/server/ipcp/IpcpServiceNative;->mInstance:Lcom/android/server/ipcp/IpcpServiceNative;

    .line 51
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 53
    :cond_1
    :goto_0
    sget-object v0, Lcom/android/server/ipcp/IpcpServiceNative;->mInstance:Lcom/android/server/ipcp/IpcpServiceNative;

    return-object v0
.end method


# virtual methods
.method public native nativeClientInit(ILandroid/app/ipcp/IpcpClientInitInfo;Ljava/lang/Object;)J
.end method

.method public native nativeClientSendMsg(JLandroid/app/ipcp/IpcpClientMsgInfo;I)Z
.end method

.method public native nativeDestroyHandler(J)Z
.end method

.method public native nativeServerCreateServer(IILandroid/app/ipcp/IpcpServerIpInitInfo;Ljava/lang/Object;)J
.end method

.method public native nativeServerNotificationMessage(JLandroid/app/ipcp/IpcpServerIpInfo;Landroid/app/ipcp/IpcpServerMsgInfo;)Z
.end method
