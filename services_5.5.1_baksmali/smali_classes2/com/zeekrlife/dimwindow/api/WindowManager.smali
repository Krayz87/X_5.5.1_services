.class public interface abstract Lcom/zeekrlife/dimwindow/api/WindowManager;
.super Ljava/lang/Object;
.source "WindowManager.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/zeekrlife/dimwindow/api/WindowManager$Stub;
    }
.end annotation


# virtual methods
.method public abstract createWindowSession()Lcom/zeekrlife/dimwindow/api/DimWindowSession;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method
