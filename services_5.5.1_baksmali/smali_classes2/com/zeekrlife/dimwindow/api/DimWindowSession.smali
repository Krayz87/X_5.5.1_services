.class public interface abstract Lcom/zeekrlife/dimwindow/api/DimWindowSession;
.super Ljava/lang/Object;
.source "DimWindowSession.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/zeekrlife/dimwindow/api/DimWindowSession$Stub;
    }
.end annotation


# virtual methods
.method public abstract checkPermission(I)Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract close()V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract createDimWindow(I)Lcom/zeekrlife/dimwindow/api/DimWindow;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract createDimWindowWithName(Ljava/lang/String;I)Lcom/zeekrlife/dimwindow/api/DimWindow;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract postGroupByPriority(Lcom/zeekrlife/dimwindow/api/DimWindow;I)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract releasePermission(I)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract requestPermissionForDimWindow(ILcom/zeekrlife/dimwindow/api/WindowSessionCallback;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method
