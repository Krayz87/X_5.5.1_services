.class public final Landroid/car/CarBugreportManager;
.super Landroid/car/CarManagerBase;
.source "CarBugreportManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/car/CarBugreportManager$CarBugreportManagerCallbackWrapper;,
        Landroid/car/CarBugreportManager$CarBugreportManagerCallback;
    }
.end annotation


# instance fields
.field private final mService:Landroid/car/ICarBugreportService;


# direct methods
.method public constructor <init>(Landroid/car/Car;Landroid/os/IBinder;)V
    .locals 1
    .param p1, "car"    # Landroid/car/Car;
    .param p2, "service"    # Landroid/os/IBinder;

    .line 154
    invoke-direct {p0, p1}, Landroid/car/CarManagerBase;-><init>(Landroid/car/Car;)V

    .line 155
    invoke-static {p2}, Landroid/car/ICarBugreportService$Stub;->asInterface(Landroid/os/IBinder;)Landroid/car/ICarBugreportService;

    move-result-object v0

    iput-object v0, p0, Landroid/car/CarBugreportManager;->mService:Landroid/car/ICarBugreportService;

    .line 156
    return-void
.end method


# virtual methods
.method public cancelBugreport()V
    .locals 1

    .line 205
    :try_start_0
    iget-object v0, p0, Landroid/car/CarBugreportManager;->mService:Landroid/car/ICarBugreportService;

    invoke-interface {v0}, Landroid/car/ICarBugreportService;->cancelBugreport()V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 208
    goto :goto_0

    .line 206
    :catch_0
    move-exception v0

    .line 207
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {p0, v0}, Landroid/car/CarBugreportManager;->handleRemoteExceptionFromCarService(Landroid/os/RemoteException;)V

    .line 209
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_0
    return-void
.end method

.method public onCarDisconnected()V
    .locals 0

    .line 213
    return-void
.end method

.method public requestBugreport(Landroid/os/ParcelFileDescriptor;Landroid/os/ParcelFileDescriptor;Landroid/car/CarBugreportManager$CarBugreportManagerCallback;)V
    .locals 2
    .param p1, "output"    # Landroid/os/ParcelFileDescriptor;
    .param p2, "extraOutput"    # Landroid/os/ParcelFileDescriptor;
    .param p3, "callback"    # Landroid/car/CarBugreportManager$CarBugreportManagerCallback;

    .line 180
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 181
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 182
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 184
    :try_start_0
    new-instance v0, Landroid/car/CarBugreportManager$CarBugreportManagerCallbackWrapper;

    .line 185
    invoke-virtual {p0}, Landroid/car/CarBugreportManager;->getEventHandler()Landroid/os/Handler;

    move-result-object v1

    invoke-direct {v0, p3, v1}, Landroid/car/CarBugreportManager$CarBugreportManagerCallbackWrapper;-><init>(Landroid/car/CarBugreportManager$CarBugreportManagerCallback;Landroid/os/Handler;)V

    .line 186
    .local v0, "wrapper":Landroid/car/CarBugreportManager$CarBugreportManagerCallbackWrapper;
    iget-object v1, p0, Landroid/car/CarBugreportManager;->mService:Landroid/car/ICarBugreportService;

    invoke-interface {v1, p1, p2, v0}, Landroid/car/ICarBugreportService;->requestBugreport(Landroid/os/ParcelFileDescriptor;Landroid/os/ParcelFileDescriptor;Landroid/car/ICarBugreportCallback;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .end local v0    # "wrapper":Landroid/car/CarBugreportManager$CarBugreportManagerCallbackWrapper;
    goto :goto_0

    .line 191
    :catchall_0
    move-exception v0

    goto :goto_1

    .line 187
    :catch_0
    move-exception v0

    .line 188
    .local v0, "e":Landroid/os/RemoteException;
    :try_start_1
    invoke-virtual {p0, v0}, Landroid/car/CarBugreportManager;->handleRemoteExceptionFromCarService(Landroid/os/RemoteException;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 191
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_0
    invoke-static {p1}, Llibcore/io/IoUtils;->closeQuietly(Ljava/lang/AutoCloseable;)V

    .line 192
    invoke-static {p2}, Llibcore/io/IoUtils;->closeQuietly(Ljava/lang/AutoCloseable;)V

    .line 193
    nop

    .line 194
    return-void

    .line 191
    :goto_1
    invoke-static {p1}, Llibcore/io/IoUtils;->closeQuietly(Ljava/lang/AutoCloseable;)V

    .line 192
    invoke-static {p2}, Llibcore/io/IoUtils;->closeQuietly(Ljava/lang/AutoCloseable;)V

    .line 193
    throw v0
.end method
