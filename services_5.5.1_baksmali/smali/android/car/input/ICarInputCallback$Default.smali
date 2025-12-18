.class public Landroid/car/input/ICarInputCallback$Default;
.super Ljava/lang/Object;
.source "ICarInputCallback.java"

# interfaces
.implements Landroid/car/input/ICarInputCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/input/ICarInputCallback;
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

.method public onCaptureStateChanged(I[I)V
    .locals 0
    .param p1, "targetDisplayType"    # I
    .param p2, "activeInputTypes"    # [I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 23
    return-void
.end method

.method public onKeyEvents(ILjava/util/List;)V
    .locals 0
    .param p1, "targetDisplayType"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Landroid/view/KeyEvent;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 17
    .local p2, "keyEvents":Ljava/util/List;, "Ljava/util/List<Landroid/view/KeyEvent;>;"
    return-void
.end method

.method public onRotaryEvents(ILjava/util/List;)V
    .locals 0
    .param p1, "targetDisplayType"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Landroid/car/input/RotaryEvent;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 20
    .local p2, "events":Ljava/util/List;, "Ljava/util/List<Landroid/car/input/RotaryEvent;>;"
    return-void
.end method
