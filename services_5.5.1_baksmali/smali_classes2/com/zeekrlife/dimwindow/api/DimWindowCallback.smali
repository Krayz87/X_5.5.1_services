.class public interface abstract Lcom/zeekrlife/dimwindow/api/DimWindowCallback;
.super Ljava/lang/Object;
.source "DimWindowCallback.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/zeekrlife/dimwindow/api/DimWindowCallback$Stub;
    }
.end annotation


# virtual methods
.method public abstract onDimWindowFocus(Z)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method
