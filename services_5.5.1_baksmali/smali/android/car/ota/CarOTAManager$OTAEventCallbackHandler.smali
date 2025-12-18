.class final Landroid/car/ota/CarOTAManager$OTAEventCallbackHandler;
.super Landroid/os/Handler;
.source "CarOTAManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/ota/CarOTAManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "OTAEventCallbackHandler"
.end annotation


# instance fields
.field private final mOTAMgr:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/car/ota/CarOTAManager;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/car/ota/CarOTAManager;Landroid/os/Looper;)V
    .locals 1
    .param p1, "manager"    # Landroid/car/ota/CarOTAManager;
    .param p2, "looper"    # Landroid/os/Looper;

    .line 306
    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 307
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Landroid/car/ota/CarOTAManager$OTAEventCallbackHandler;->mOTAMgr:Ljava/lang/ref/WeakReference;

    .line 308
    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 1
    .param p1, "msg"    # Landroid/os/Message;

    .line 312
    iget-object v0, p0, Landroid/car/ota/CarOTAManager$OTAEventCallbackHandler;->mOTAMgr:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/car/ota/CarOTAManager;

    .line 313
    .local v0, "mgr":Landroid/car/ota/CarOTAManager;
    nop

    .line 316
    return-void
.end method
