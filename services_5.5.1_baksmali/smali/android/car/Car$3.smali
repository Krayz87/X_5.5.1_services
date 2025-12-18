.class Landroid/car/Car$3;
.super Ljava/lang/Object;
.source "Car.java"

# interfaces
.implements Landroid/content/ServiceConnection;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/Car;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Landroid/car/Car;


# direct methods
.method constructor <init>(Landroid/car/Car;)V
    .locals 0
    .param p1, "this$0"    # Landroid/car/Car;

    .line 1016
    iput-object p1, p0, Landroid/car/Car$3;->this$0:Landroid/car/Car;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .locals 5
    .param p1, "name"    # Landroid/content/ComponentName;
    .param p2, "service"    # Landroid/os/IBinder;

    .line 1019
    iget-object v0, p0, Landroid/car/Car$3;->this$0:Landroid/car/Car;

    invoke-static {v0}, Landroid/car/Car;->access$200(Landroid/car/Car;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 1020
    :try_start_0
    invoke-static {p2}, Landroid/car/ICar$Stub;->asInterface(Landroid/os/IBinder;)Landroid/car/ICar;

    move-result-object v1

    .line 1021
    .local v1, "newService":Landroid/car/ICar;
    if-nez v1, :cond_0

    .line 1022
    const-string v2, "CAR.L"

    const-string/jumbo v3, "null binder service"

    new-instance v4, Ljava/lang/RuntimeException;

    invoke-direct {v4}, Ljava/lang/RuntimeException;-><init>()V

    invoke-static {v2, v3, v4}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1023
    monitor-exit v0

    return-void

    .line 1025
    :cond_0
    iget-object v2, p0, Landroid/car/Car$3;->this$0:Landroid/car/Car;

    invoke-static {v2}, Landroid/car/Car;->access$300(Landroid/car/Car;)Landroid/car/ICar;

    move-result-object v2

    if-eqz v2, :cond_1

    iget-object v2, p0, Landroid/car/Car$3;->this$0:Landroid/car/Car;

    invoke-static {v2}, Landroid/car/Car;->access$300(Landroid/car/Car;)Landroid/car/ICar;

    move-result-object v2

    invoke-interface {v2}, Landroid/car/ICar;->asBinder()Landroid/os/IBinder;

    move-result-object v2

    invoke-interface {v1}, Landroid/car/ICar;->asBinder()Landroid/os/IBinder;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 1027
    monitor-exit v0

    return-void

    .line 1029
    :cond_1
    iget-object v2, p0, Landroid/car/Car$3;->this$0:Landroid/car/Car;

    const/4 v3, 0x2

    invoke-static {v2, v3}, Landroid/car/Car;->access$402(Landroid/car/Car;I)I

    .line 1030
    iget-object v2, p0, Landroid/car/Car$3;->this$0:Landroid/car/Car;

    invoke-static {v2, v1}, Landroid/car/Car;->access$302(Landroid/car/Car;Landroid/car/ICar;)Landroid/car/ICar;

    .line 1031
    nop

    .end local v1    # "newService":Landroid/car/ICar;
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1032
    iget-object v0, p0, Landroid/car/Car$3;->this$0:Landroid/car/Car;

    invoke-static {v0}, Landroid/car/Car;->access$500(Landroid/car/Car;)Landroid/car/Car$CarServiceLifecycleListener;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 1033
    iget-object v0, p0, Landroid/car/Car$3;->this$0:Landroid/car/Car;

    invoke-static {v0}, Landroid/car/Car;->access$500(Landroid/car/Car;)Landroid/car/Car$CarServiceLifecycleListener;

    move-result-object v0

    iget-object v1, p0, Landroid/car/Car$3;->this$0:Landroid/car/Car;

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/car/Car$CarServiceLifecycleListener;->onLifecycleChanged(Landroid/car/Car;Z)V

    goto :goto_0

    .line 1034
    :cond_2
    iget-object v0, p0, Landroid/car/Car$3;->this$0:Landroid/car/Car;

    invoke-static {v0}, Landroid/car/Car;->access$600(Landroid/car/Car;)Landroid/content/ServiceConnection;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 1035
    iget-object v0, p0, Landroid/car/Car$3;->this$0:Landroid/car/Car;

    invoke-static {v0}, Landroid/car/Car;->access$600(Landroid/car/Car;)Landroid/content/ServiceConnection;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Landroid/content/ServiceConnection;->onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V

    .line 1037
    :cond_3
    :goto_0
    return-void

    .line 1031
    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method public onServiceDisconnected(Landroid/content/ComponentName;)V
    .locals 3
    .param p1, "name"    # Landroid/content/ComponentName;

    .line 1042
    iget-object v0, p0, Landroid/car/Car$3;->this$0:Landroid/car/Car;

    invoke-static {v0}, Landroid/car/Car;->access$700(Landroid/car/Car;)Landroid/car/CarFeatures;

    move-result-object v0

    invoke-virtual {v0}, Landroid/car/CarFeatures;->resetCache()V

    .line 1043
    iget-object v0, p0, Landroid/car/Car$3;->this$0:Landroid/car/Car;

    invoke-static {v0}, Landroid/car/Car;->access$200(Landroid/car/Car;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 1044
    :try_start_0
    iget-object v1, p0, Landroid/car/Car$3;->this$0:Landroid/car/Car;

    invoke-static {v1}, Landroid/car/Car;->access$400(Landroid/car/Car;)I

    move-result v1

    if-nez v1, :cond_0

    .line 1046
    monitor-exit v0

    return-void

    .line 1048
    :cond_0
    iget-object v1, p0, Landroid/car/Car$3;->this$0:Landroid/car/Car;

    invoke-static {v1}, Landroid/car/Car;->access$800(Landroid/car/Car;)V

    .line 1049
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1050
    iget-object v0, p0, Landroid/car/Car$3;->this$0:Landroid/car/Car;

    invoke-static {v0}, Landroid/car/Car;->access$500(Landroid/car/Car;)Landroid/car/Car$CarServiceLifecycleListener;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 1051
    iget-object v0, p0, Landroid/car/Car$3;->this$0:Landroid/car/Car;

    invoke-static {v0}, Landroid/car/Car;->access$500(Landroid/car/Car;)Landroid/car/Car$CarServiceLifecycleListener;

    move-result-object v0

    iget-object v1, p0, Landroid/car/Car$3;->this$0:Landroid/car/Car;

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/car/Car$CarServiceLifecycleListener;->onLifecycleChanged(Landroid/car/Car;Z)V

    goto :goto_0

    .line 1052
    :cond_1
    iget-object v0, p0, Landroid/car/Car$3;->this$0:Landroid/car/Car;

    invoke-static {v0}, Landroid/car/Car;->access$600(Landroid/car/Car;)Landroid/content/ServiceConnection;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 1053
    iget-object v0, p0, Landroid/car/Car$3;->this$0:Landroid/car/Car;

    invoke-static {v0}, Landroid/car/Car;->access$600(Landroid/car/Car;)Landroid/content/ServiceConnection;

    move-result-object v0

    invoke-interface {v0, p1}, Landroid/content/ServiceConnection;->onServiceDisconnected(Landroid/content/ComponentName;)V

    goto :goto_0

    .line 1056
    :cond_2
    iget-object v0, p0, Landroid/car/Car$3;->this$0:Landroid/car/Car;

    invoke-static {v0}, Landroid/car/Car;->access$900(Landroid/car/Car;)V

    .line 1058
    :goto_0
    return-void

    .line 1049
    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method
