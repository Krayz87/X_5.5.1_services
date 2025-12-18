.class public interface abstract Lcom/zeekrlife/dimwindow/api/WindowSessionCallback;
.super Ljava/lang/Object;
.source "WindowSessionCallback.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/zeekrlife/dimwindow/api/WindowSessionCallback$Stub;
    }
.end annotation


# virtual methods
.method public abstract onRequestPermissionCallback(Z)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method
