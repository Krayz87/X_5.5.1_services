.class public Lcom/android/server/ipcp/IpcpManagerService$JniCallbackEvent;
.super Ljava/lang/Object;
.source "IpcpManagerService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/ipcp/IpcpManagerService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "JniCallbackEvent"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/ipcp/IpcpManagerService;


# direct methods
.method public constructor <init>(Lcom/android/server/ipcp/IpcpManagerService;)V
    .locals 0
    .param p1, "this$0"    # Lcom/android/server/ipcp/IpcpManagerService;

    .line 40
    iput-object p1, p0, Lcom/android/server/ipcp/IpcpManagerService$JniCallbackEvent;->this$0:Lcom/android/server/ipcp/IpcpManagerService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public clientCallBack(Landroid/app/ipcp/ClientCbData;)V
    .locals 4
    .param p1, "data"    # Landroid/app/ipcp/ClientCbData;

    .line 45
    iget-object v0, p0, Lcom/android/server/ipcp/IpcpManagerService$JniCallbackEvent;->this$0:Lcom/android/server/ipcp/IpcpManagerService;

    invoke-static {v0}, Lcom/android/server/ipcp/IpcpManagerService;->access$000(Lcom/android/server/ipcp/IpcpManagerService;)Ljava/util/Map;

    move-result-object v0

    monitor-enter v0

    .line 46
    :try_start_0
    iget-object v1, p0, Lcom/android/server/ipcp/IpcpManagerService$JniCallbackEvent;->this$0:Lcom/android/server/ipcp/IpcpManagerService;

    invoke-static {v1}, Lcom/android/server/ipcp/IpcpManagerService;->access$000(Lcom/android/server/ipcp/IpcpManagerService;)Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .line 47
    .local v1, "iterator":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/util/Map$Entry<Ljava/lang/Long;Landroid/app/ipcp/IIpcpDataCallback;>;>;"
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 48
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 49
    .local v2, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/Long;Landroid/app/ipcp/IIpcpDataCallback;>;"
    monitor-enter v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 51
    :try_start_1
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/app/ipcp/IIpcpDataCallback;

    .line 52
    .local v3, "callback":Landroid/app/ipcp/IIpcpDataCallback;
    invoke-interface {v3, p1}, Landroid/app/ipcp/IIpcpDataCallback;->clientCallBack(Landroid/app/ipcp/ClientCbData;)V
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 57
    .end local v3    # "callback":Landroid/app/ipcp/IIpcpDataCallback;
    goto :goto_1

    .line 58
    :catchall_0
    move-exception v3

    goto :goto_2

    .line 53
    :catch_0
    move-exception v3

    .line 58
    :goto_1
    :try_start_2
    monitor-exit v2

    .line 59
    .end local v2    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/Long;Landroid/app/ipcp/IIpcpDataCallback;>;"
    goto :goto_0

    .line 58
    .restart local v2    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/Long;Landroid/app/ipcp/IIpcpDataCallback;>;"
    :goto_2
    monitor-exit v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .end local p0    # "this":Lcom/android/server/ipcp/IpcpManagerService$JniCallbackEvent;
    .end local p1    # "data":Landroid/app/ipcp/ClientCbData;
    :try_start_3
    throw v3

    .line 60
    .end local v1    # "iterator":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/util/Map$Entry<Ljava/lang/Long;Landroid/app/ipcp/IIpcpDataCallback;>;>;"
    .end local v2    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/Long;Landroid/app/ipcp/IIpcpDataCallback;>;"
    .restart local p0    # "this":Lcom/android/server/ipcp/IpcpManagerService$JniCallbackEvent;
    .restart local p1    # "data":Landroid/app/ipcp/ClientCbData;
    :cond_0
    monitor-exit v0

    .line 61
    return-void

    .line 60
    :catchall_1
    move-exception v1

    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw v1
.end method

.method public serverCallBack(Landroid/app/ipcp/ServerCbData;)V
    .locals 4
    .param p1, "data"    # Landroid/app/ipcp/ServerCbData;

    .line 66
    iget-object v0, p0, Lcom/android/server/ipcp/IpcpManagerService$JniCallbackEvent;->this$0:Lcom/android/server/ipcp/IpcpManagerService;

    invoke-static {v0}, Lcom/android/server/ipcp/IpcpManagerService;->access$100(Lcom/android/server/ipcp/IpcpManagerService;)Ljava/util/Map;

    move-result-object v0

    monitor-enter v0

    .line 67
    :try_start_0
    iget-object v1, p0, Lcom/android/server/ipcp/IpcpManagerService$JniCallbackEvent;->this$0:Lcom/android/server/ipcp/IpcpManagerService;

    invoke-static {v1}, Lcom/android/server/ipcp/IpcpManagerService;->access$100(Lcom/android/server/ipcp/IpcpManagerService;)Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .line 68
    .local v1, "iterator":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/util/Map$Entry<Ljava/lang/Long;Landroid/app/ipcp/IIpcpDataCallback;>;>;"
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 69
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 70
    .local v2, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/Long;Landroid/app/ipcp/IIpcpDataCallback;>;"
    monitor-enter v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 72
    :try_start_1
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/app/ipcp/IIpcpDataCallback;

    .line 73
    .local v3, "callback":Landroid/app/ipcp/IIpcpDataCallback;
    invoke-interface {v3, p1}, Landroid/app/ipcp/IIpcpDataCallback;->serverCallBack(Landroid/app/ipcp/ServerCbData;)V
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 78
    .end local v3    # "callback":Landroid/app/ipcp/IIpcpDataCallback;
    goto :goto_1

    .line 79
    :catchall_0
    move-exception v3

    goto :goto_2

    .line 74
    :catch_0
    move-exception v3

    .line 79
    :goto_1
    :try_start_2
    monitor-exit v2

    .line 80
    .end local v2    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/Long;Landroid/app/ipcp/IIpcpDataCallback;>;"
    goto :goto_0

    .line 79
    .restart local v2    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/Long;Landroid/app/ipcp/IIpcpDataCallback;>;"
    :goto_2
    monitor-exit v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .end local p0    # "this":Lcom/android/server/ipcp/IpcpManagerService$JniCallbackEvent;
    .end local p1    # "data":Landroid/app/ipcp/ServerCbData;
    :try_start_3
    throw v3

    .line 81
    .end local v1    # "iterator":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/util/Map$Entry<Ljava/lang/Long;Landroid/app/ipcp/IIpcpDataCallback;>;>;"
    .end local v2    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/Long;Landroid/app/ipcp/IIpcpDataCallback;>;"
    .restart local p0    # "this":Lcom/android/server/ipcp/IpcpManagerService$JniCallbackEvent;
    .restart local p1    # "data":Landroid/app/ipcp/ServerCbData;
    :cond_0
    monitor-exit v0

    .line 82
    return-void

    .line 81
    :catchall_1
    move-exception v1

    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw v1
.end method
