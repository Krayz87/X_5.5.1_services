.class final Landroid/car/occupantawareness/OccupantAwarenessManager$EventCallbackHandler;
.super Landroid/os/Handler;
.source "OccupantAwarenessManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/occupantawareness/OccupantAwarenessManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "EventCallbackHandler"
.end annotation


# instance fields
.field private final mOccupantAwarenessManager:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/car/occupantawareness/OccupantAwarenessManager;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Landroid/car/occupantawareness/OccupantAwarenessManager;Landroid/os/Looper;)V
    .locals 1
    .param p1, "manager"    # Landroid/car/occupantawareness/OccupantAwarenessManager;
    .param p2, "looper"    # Landroid/os/Looper;

    .line 289
    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 290
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Landroid/car/occupantawareness/OccupantAwarenessManager$EventCallbackHandler;->mOccupantAwarenessManager:Ljava/lang/ref/WeakReference;

    .line 291
    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 4
    .param p1, "msg"    # Landroid/os/Message;

    .line 295
    iget-object v0, p0, Landroid/car/occupantawareness/OccupantAwarenessManager$EventCallbackHandler;->mOccupantAwarenessManager:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/car/occupantawareness/OccupantAwarenessManager;

    .line 296
    .local v0, "mgr":Landroid/car/occupantawareness/OccupantAwarenessManager;
    if-eqz v0, :cond_2

    .line 298
    iget v1, p1, Landroid/os/Message;->what:I

    if-eqz v1, :cond_1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_0

    .line 304
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Landroid/car/occupantawareness/OccupantAwarenessDetection;

    invoke-static {v0, v1}, Landroid/car/occupantawareness/OccupantAwarenessManager;->access$300(Landroid/car/occupantawareness/OccupantAwarenessManager;Landroid/car/occupantawareness/OccupantAwarenessDetection;)V

    .line 305
    goto :goto_0

    .line 308
    :cond_0
    new-instance v1, Ljava/lang/RuntimeException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Unknown message "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p1, Landroid/os/Message;->what:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 300
    :cond_1
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Landroid/car/occupantawareness/SystemStatusEvent;

    invoke-static {v0, v1}, Landroid/car/occupantawareness/OccupantAwarenessManager;->access$200(Landroid/car/occupantawareness/OccupantAwarenessManager;Landroid/car/occupantawareness/SystemStatusEvent;)V

    .line 311
    :cond_2
    :goto_0
    return-void
.end method
