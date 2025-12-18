.class public interface abstract Landroid/car/ota/ICarOTAEventCallback;
.super Ljava/lang/Object;
.source "ICarOTAEventCallback.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/car/ota/ICarOTAEventCallback$Stub;,
        Landroid/car/ota/ICarOTAEventCallback$Default;
    }
.end annotation


# virtual methods
.method public abstract onAssignmentStatusChgMessage(Ljava/lang/String;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract onNewAssignmentRstMessage(Ljava/lang/String;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract onOTASettingChgMessage(I)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method
