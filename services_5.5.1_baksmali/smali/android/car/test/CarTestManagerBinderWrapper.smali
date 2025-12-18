.class public Landroid/car/test/CarTestManagerBinderWrapper;
.super Landroid/car/CarManagerBase;
.source "CarTestManagerBinderWrapper.java"


# instance fields
.field public final binder:Landroid/os/IBinder;


# direct methods
.method public constructor <init>(Landroid/car/Car;Landroid/os/IBinder;)V
    .locals 0
    .param p1, "car"    # Landroid/car/Car;
    .param p2, "binder"    # Landroid/os/IBinder;

    .line 36
    invoke-direct {p0, p1}, Landroid/car/CarManagerBase;-><init>(Landroid/car/Car;)V

    .line 37
    iput-object p2, p0, Landroid/car/test/CarTestManagerBinderWrapper;->binder:Landroid/os/IBinder;

    .line 38
    return-void
.end method

.method public constructor <init>(Landroid/os/IBinder;)V
    .locals 1
    .param p1, "binder"    # Landroid/os/IBinder;

    .line 30
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Landroid/car/CarManagerBase;-><init>(Landroid/car/Car;)V

    .line 31
    iput-object p1, p0, Landroid/car/test/CarTestManagerBinderWrapper;->binder:Landroid/os/IBinder;

    .line 32
    return-void
.end method


# virtual methods
.method public onCarDisconnected()V
    .locals 0

    .line 43
    return-void
.end method
