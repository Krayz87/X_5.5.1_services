.class public Landroid/car/hardware/property/ICarPropertyCallbackEventListener$Default;
.super Ljava/lang/Object;
.source "ICarPropertyCallbackEventListener.java"

# interfaces
.implements Landroid/car/hardware/property/ICarPropertyCallbackEventListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/hardware/property/ICarPropertyCallbackEventListener;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Default"
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .locals 1

    .line 24
    const/4 v0, 0x0

    return-object v0
.end method

.method public onEvent(Landroid/car/hardware/property/CarPropertyEvent;)V
    .locals 0
    .param p1, "event"    # Landroid/car/hardware/property/CarPropertyEvent;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 21
    return-void
.end method
