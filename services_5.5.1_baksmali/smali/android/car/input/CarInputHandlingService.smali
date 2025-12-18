.class public abstract Landroid/car/input/CarInputHandlingService;
.super Landroid/app/Service;
.source "CarInputHandlingService.java"


# annotations
.annotation runtime Landroid/annotation/SystemApi;
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/car/input/CarInputHandlingService$InputFilter;,
        Landroid/car/input/CarInputHandlingService$EventHandler;,
        Landroid/car/input/CarInputHandlingService$InputBinder;
    }
.end annotation


# static fields
.field private static final DBG:Z = false

.field public static final INPUT_CALLBACK_BINDER_CODE:I = 0x1

.field public static final INPUT_CALLBACK_BINDER_KEY:Ljava/lang/String; = "callback_binder"

.field private static final TAG:Ljava/lang/String; = "CAR.L.INPUT"


# instance fields
.field private final mHandledKeys:[Landroid/car/input/CarInputHandlingService$InputFilter;

.field private mInputBinder:Landroid/car/input/CarInputHandlingService$InputBinder;


# direct methods
.method protected constructor <init>([Landroid/car/input/CarInputHandlingService$InputFilter;)V
    .locals 3
    .param p1, "handledKeys"    # [Landroid/car/input/CarInputHandlingService$InputFilter;

    .line 65
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    .line 66
    if-eqz p1, :cond_0

    .line 70
    array-length v0, p1

    new-array v0, v0, [Landroid/car/input/CarInputHandlingService$InputFilter;

    iput-object v0, p0, Landroid/car/input/CarInputHandlingService;->mHandledKeys:[Landroid/car/input/CarInputHandlingService$InputFilter;

    .line 71
    array-length v1, p1

    const/4 v2, 0x0

    invoke-static {p1, v2, v0, v2, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 72
    return-void

    .line 67
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "handledKeys is null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private doCallbackIfPossible(Landroid/os/Bundle;)V
    .locals 4
    .param p1, "extras"    # Landroid/os/Bundle;

    .line 91
    const-string v0, "CAR.L.INPUT"

    if-nez p1, :cond_0

    .line 92
    const-string v1, "doCallbackIfPossible: extras are null"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 93
    return-void

    .line 95
    :cond_0
    const-string v1, "callback_binder"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getBinder(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v1

    .line 96
    .local v1, "callbackBinder":Landroid/os/IBinder;
    if-nez v1, :cond_1

    .line 97
    const-string v2, "doCallbackIfPossible: callback IBinder is null"

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 98
    return-void

    .line 100
    :cond_1
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 101
    .local v0, "dataIn":Landroid/os/Parcel;
    iget-object v2, p0, Landroid/car/input/CarInputHandlingService;->mHandledKeys:[Landroid/car/input/CarInputHandlingService$InputFilter;

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3}, Landroid/os/Parcel;->writeTypedArray([Landroid/os/Parcelable;I)V

    .line 103
    const/4 v2, 0x0

    const/4 v3, 0x1

    :try_start_0
    invoke-interface {v1, v3, v0, v2, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 106
    goto :goto_0

    .line 104
    :catch_0
    move-exception v2

    .line 105
    .local v2, "e":Landroid/os/RemoteException;
    invoke-static {p0, v2}, Landroid/car/Car;->handleRemoteExceptionFromCarService(Landroid/app/Service;Landroid/os/RemoteException;)V

    .line 107
    .end local v2    # "e":Landroid/os/RemoteException;
    :goto_0
    return-void
.end method


# virtual methods
.method protected dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .locals 3
    .param p1, "fd"    # Ljava/io/FileDescriptor;
    .param p2, "writer"    # Ljava/io/PrintWriter;
    .param p3, "args"    # [Ljava/lang/String;

    .line 117
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "**"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 118
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "input binder: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/car/input/CarInputHandlingService;->mInputBinder:Landroid/car/input/CarInputHandlingService$InputBinder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 119
    return-void
.end method

.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 1
    .param p1, "intent"    # Landroid/content/Intent;

    .line 81
    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/car/input/CarInputHandlingService;->doCallbackIfPossible(Landroid/os/Bundle;)V

    .line 83
    iget-object v0, p0, Landroid/car/input/CarInputHandlingService;->mInputBinder:Landroid/car/input/CarInputHandlingService$InputBinder;

    if-nez v0, :cond_0

    .line 84
    new-instance v0, Landroid/car/input/CarInputHandlingService$InputBinder;

    invoke-direct {v0, p0}, Landroid/car/input/CarInputHandlingService$InputBinder;-><init>(Landroid/car/input/CarInputHandlingService;)V

    iput-object v0, p0, Landroid/car/input/CarInputHandlingService;->mInputBinder:Landroid/car/input/CarInputHandlingService$InputBinder;

    .line 87
    :cond_0
    iget-object v0, p0, Landroid/car/input/CarInputHandlingService;->mInputBinder:Landroid/car/input/CarInputHandlingService$InputBinder;

    return-object v0
.end method

.method protected abstract onKeyEvent(Landroid/view/KeyEvent;I)V
.end method
