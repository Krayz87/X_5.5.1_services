.class public final Landroid/car/CarBluetoothManager;
.super Landroid/car/CarManagerBase;
.source "CarBluetoothManager.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "CarBluetoothManager"


# instance fields
.field private final mService:Landroid/car/ICarBluetooth;


# direct methods
.method public constructor <init>(Landroid/car/Car;Landroid/os/IBinder;)V
    .locals 1
    .param p1, "car"    # Landroid/car/Car;
    .param p2, "service"    # Landroid/os/IBinder;

    .line 61
    invoke-direct {p0, p1}, Landroid/car/CarManagerBase;-><init>(Landroid/car/Car;)V

    .line 62
    invoke-static {p2}, Landroid/car/ICarBluetooth$Stub;->asInterface(Landroid/os/IBinder;)Landroid/car/ICarBluetooth;

    move-result-object v0

    iput-object v0, p0, Landroid/car/CarBluetoothManager;->mService:Landroid/car/ICarBluetooth;

    .line 63
    return-void
.end method


# virtual methods
.method public connectDevices()V
    .locals 1

    .line 49
    :try_start_0
    iget-object v0, p0, Landroid/car/CarBluetoothManager;->mService:Landroid/car/ICarBluetooth;

    invoke-interface {v0}, Landroid/car/ICarBluetooth;->connectDevices()V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 52
    goto :goto_0

    .line 50
    :catch_0
    move-exception v0

    .line 51
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {p0, v0}, Landroid/car/CarBluetoothManager;->handleRemoteExceptionFromCarService(Landroid/os/RemoteException;)V

    .line 53
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_0
    return-void
.end method

.method public onCarDisconnected()V
    .locals 0

    .line 67
    return-void
.end method
