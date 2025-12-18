.class final Landroid/car/hardware/property/CarPropertyManagerBase$EventCallbackHandler;
.super Landroid/os/Handler;
.source "CarPropertyManagerBase.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/hardware/property/CarPropertyManagerBase;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "EventCallbackHandler"
.end annotation


# static fields
.field private static final MSG_GENERIC_EVENT:I = 0x0

.field private static final MSG_SETTING_GENERIC_EVENT:I = 0x1

.field private static final MSG_VALUE_GENERIC_EVENT:I = 0x2


# instance fields
.field private final mMgr:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/car/hardware/property/CarPropertyManagerBase;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Landroid/car/hardware/property/CarPropertyManagerBase;Landroid/os/Looper;)V
    .locals 1
    .param p1, "mgr"    # Landroid/car/hardware/property/CarPropertyManagerBase;
    .param p2, "looper"    # Landroid/os/Looper;

    .line 96
    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 97
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Landroid/car/hardware/property/CarPropertyManagerBase$EventCallbackHandler;->mMgr:Ljava/lang/ref/WeakReference;

    .line 98
    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 3
    .param p1, "msg"    # Landroid/os/Message;

    .line 102
    iget v0, p1, Landroid/os/Message;->what:I

    if-eqz v0, :cond_2

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    .line 122
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Event type not handled:  "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "EventtCallbackHandler"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 116
    :cond_0
    iget-object v0, p0, Landroid/car/hardware/property/CarPropertyManagerBase$EventCallbackHandler;->mMgr:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/car/hardware/property/CarPropertyManagerBase;

    .line 117
    .local v0, "mgrValuemg":Landroid/car/hardware/property/CarPropertyManagerBase;
    if-eqz v0, :cond_3

    .line 118
    iget v1, p1, Landroid/os/Message;->arg1:I

    iget v2, p1, Landroid/os/Message;->arg2:I

    invoke-static {v0, v1, v2}, Landroid/car/hardware/property/CarPropertyManagerBase;->access$200(Landroid/car/hardware/property/CarPropertyManagerBase;II)V

    goto :goto_0

    .line 110
    .end local v0    # "mgrValuemg":Landroid/car/hardware/property/CarPropertyManagerBase;
    :cond_1
    iget-object v0, p0, Landroid/car/hardware/property/CarPropertyManagerBase$EventCallbackHandler;->mMgr:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/car/hardware/property/CarPropertyManagerBase;

    .line 111
    .local v0, "mgrSetting":Landroid/car/hardware/property/CarPropertyManagerBase;
    if-eqz v0, :cond_3

    .line 112
    iget v1, p1, Landroid/os/Message;->arg1:I

    iget v2, p1, Landroid/os/Message;->arg2:I

    invoke-static {v0, v1, v2}, Landroid/car/hardware/property/CarPropertyManagerBase;->access$100(Landroid/car/hardware/property/CarPropertyManagerBase;II)V

    goto :goto_0

    .line 104
    .end local v0    # "mgrSetting":Landroid/car/hardware/property/CarPropertyManagerBase;
    :cond_2
    iget-object v0, p0, Landroid/car/hardware/property/CarPropertyManagerBase$EventCallbackHandler;->mMgr:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/car/hardware/property/CarPropertyManagerBase;

    .line 105
    .local v0, "mgr":Landroid/car/hardware/property/CarPropertyManagerBase;
    if-eqz v0, :cond_3

    .line 106
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Landroid/car/hardware/property/CarPropertyEvent;

    invoke-static {v0, v1}, Landroid/car/hardware/property/CarPropertyManagerBase;->access$000(Landroid/car/hardware/property/CarPropertyManagerBase;Landroid/car/hardware/property/CarPropertyEvent;)V

    .line 125
    .end local v0    # "mgr":Landroid/car/hardware/property/CarPropertyManagerBase;
    :cond_3
    :goto_0
    return-void
.end method
