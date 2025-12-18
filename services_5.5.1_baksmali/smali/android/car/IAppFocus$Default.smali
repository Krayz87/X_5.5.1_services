.class public Landroid/car/IAppFocus$Default;
.super Ljava/lang/Object;
.source "IAppFocus.java"

# interfaces
.implements Landroid/car/IAppFocus;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/IAppFocus;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Default"
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public abandonAppFocus(Landroid/car/IAppFocusOwnershipCallback;I)V
    .locals 0
    .param p1, "callback"    # Landroid/car/IAppFocusOwnershipCallback;
    .param p2, "appType"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 34
    return-void
.end method

.method public asBinder()Landroid/os/IBinder;
    .locals 1

    .line 37
    const/4 v0, 0x0

    return-object v0
.end method

.method public getActiveAppTypes()[I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 19
    const/4 v0, 0x0

    return-object v0
.end method

.method public isOwningFocus(Landroid/car/IAppFocusOwnershipCallback;I)Z
    .locals 1
    .param p1, "callback"    # Landroid/car/IAppFocusOwnershipCallback;
    .param p2, "appType"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 24
    const/4 v0, 0x0

    return v0
.end method

.method public registerFocusListener(Landroid/car/IAppFocusListener;I)V
    .locals 0
    .param p1, "callback"    # Landroid/car/IAppFocusListener;
    .param p2, "appType"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 13
    return-void
.end method

.method public requestAppFocus(Landroid/car/IAppFocusOwnershipCallback;I)I
    .locals 1
    .param p1, "callback"    # Landroid/car/IAppFocusOwnershipCallback;
    .param p2, "appType"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 29
    const/4 v0, 0x0

    return v0
.end method

.method public unregisterFocusListener(Landroid/car/IAppFocusListener;I)V
    .locals 0
    .param p1, "callback"    # Landroid/car/IAppFocusListener;
    .param p2, "appType"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 16
    return-void
.end method
