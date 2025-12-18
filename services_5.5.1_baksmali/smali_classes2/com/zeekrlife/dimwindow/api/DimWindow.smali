.class public interface abstract Lcom/zeekrlife/dimwindow/api/DimWindow;
.super Ljava/lang/Object;
.source "DimWindow.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/zeekrlife/dimwindow/api/DimWindow$Stub;
    }
.end annotation


# virtual methods
.method public abstract delDimWindowFocusCallback(Lcom/zeekrlife/dimwindow/api/DimWindowCallback;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract release()V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract requestFocus()V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract setDimWindowFocusCallback(Lcom/zeekrlife/dimwindow/api/DimWindowCallback;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method
