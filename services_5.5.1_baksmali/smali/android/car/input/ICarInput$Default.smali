.class public Landroid/car/input/ICarInput$Default;
.super Ljava/lang/Object;
.source "ICarInput.java"

# interfaces
.implements Landroid/car/input/ICarInput;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/input/ICarInput;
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

    .line 26
    const/4 v0, 0x0

    return-object v0
.end method

.method public releaseInputEventCapture(Landroid/car/input/ICarInputCallback;I)V
    .locals 0
    .param p1, "callback"    # Landroid/car/input/ICarInputCallback;
    .param p2, "targetDisplayType"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 23
    return-void
.end method

.method public requestInputEventCapture(Landroid/car/input/ICarInputCallback;I[II)I
    .locals 1
    .param p1, "callback"    # Landroid/car/input/ICarInputCallback;
    .param p2, "targetDisplayType"    # I
    .param p3, "inputTypes"    # [I
    .param p4, "requestFlags"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 18
    const/4 v0, 0x0

    return v0
.end method
