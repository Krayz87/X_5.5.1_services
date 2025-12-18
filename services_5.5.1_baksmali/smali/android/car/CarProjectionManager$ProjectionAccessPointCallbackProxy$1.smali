.class Landroid/car/CarProjectionManager$ProjectionAccessPointCallbackProxy$1;
.super Landroid/os/Handler;
.source "CarProjectionManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Landroid/car/CarProjectionManager$ProjectionAccessPointCallbackProxy;-><init>(Landroid/car/CarProjectionManager;Landroid/os/Looper;Landroid/car/CarProjectionManager$ProjectionAccessPointCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Landroid/car/CarProjectionManager$ProjectionAccessPointCallbackProxy;

.field final synthetic val$callback:Landroid/car/CarProjectionManager$ProjectionAccessPointCallback;


# direct methods
.method constructor <init>(Landroid/car/CarProjectionManager$ProjectionAccessPointCallbackProxy;Landroid/os/Looper;Landroid/car/CarProjectionManager$ProjectionAccessPointCallback;)V
    .locals 0
    .param p1, "this$0"    # Landroid/car/CarProjectionManager$ProjectionAccessPointCallbackProxy;
    .param p2, "arg0"    # Landroid/os/Looper;

    .line 762
    iput-object p1, p0, Landroid/car/CarProjectionManager$ProjectionAccessPointCallbackProxy$1;->this$0:Landroid/car/CarProjectionManager$ProjectionAccessPointCallbackProxy;

    iput-object p3, p0, Landroid/car/CarProjectionManager$ProjectionAccessPointCallbackProxy$1;->val$callback:Landroid/car/CarProjectionManager$ProjectionAccessPointCallback;

    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 6
    .param p1, "msg"    # Landroid/os/Message;

    .line 765
    invoke-static {}, Landroid/car/CarProjectionManager;->access$200()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Landroid/car/CarProjectionManager$ProjectionAccessPointCallbackProxy;->access$300()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "handle message what: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p1, Landroid/os/Message;->what:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " msg: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 767
    iget-object v0, p0, Landroid/car/CarProjectionManager$ProjectionAccessPointCallbackProxy$1;->this$0:Landroid/car/CarProjectionManager$ProjectionAccessPointCallbackProxy;

    invoke-static {v0}, Landroid/car/CarProjectionManager$ProjectionAccessPointCallbackProxy;->access$400(Landroid/car/CarProjectionManager$ProjectionAccessPointCallbackProxy;)Ljava/lang/ref/WeakReference;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/car/CarProjectionManager;

    .line 768
    .local v0, "manager":Landroid/car/CarProjectionManager;
    if-nez v0, :cond_0

    .line 769
    invoke-static {}, Landroid/car/CarProjectionManager;->access$200()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Landroid/car/CarProjectionManager$ProjectionAccessPointCallbackProxy;->access$300()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "handle message post GC"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 770
    return-void

    .line 773
    :cond_0
    iget v1, p1, Landroid/os/Message;->what:I

    const/4 v2, 0x2

    if-eqz v1, :cond_3

    const/4 v3, 0x1

    if-eq v1, v3, :cond_2

    if-eq v1, v2, :cond_1

    .line 794
    invoke-static {}, Landroid/car/CarProjectionManager;->access$200()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Landroid/car/CarProjectionManager$ProjectionAccessPointCallbackProxy;->access$300()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string/jumbo v3, "unhandled message.  type: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p1, Landroid/os/Message;->what:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 788
    :cond_1
    iget v1, p1, Landroid/os/Message;->arg1:I

    .line 789
    .local v1, "reasonCode":I
    invoke-static {}, Landroid/car/CarProjectionManager;->access$200()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Landroid/car/CarProjectionManager$ProjectionAccessPointCallbackProxy;->access$300()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "failed to start.  reason: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 791
    iget-object v2, p0, Landroid/car/CarProjectionManager$ProjectionAccessPointCallbackProxy$1;->val$callback:Landroid/car/CarProjectionManager$ProjectionAccessPointCallback;

    invoke-virtual {v2, v1}, Landroid/car/CarProjectionManager$ProjectionAccessPointCallback;->onFailed(I)V

    .line 792
    goto :goto_0

    .line 784
    .end local v1    # "reasonCode":I
    :cond_2
    invoke-static {}, Landroid/car/CarProjectionManager;->access$200()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Landroid/car/CarProjectionManager$ProjectionAccessPointCallbackProxy;->access$300()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "hotspot stopped"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 785
    iget-object v1, p0, Landroid/car/CarProjectionManager$ProjectionAccessPointCallbackProxy$1;->val$callback:Landroid/car/CarProjectionManager$ProjectionAccessPointCallback;

    invoke-virtual {v1}, Landroid/car/CarProjectionManager$ProjectionAccessPointCallback;->onStopped()V

    .line 786
    goto :goto_0

    .line 775
    :cond_3
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Landroid/net/wifi/SoftApConfiguration;

    .line 776
    .local v1, "config":Landroid/net/wifi/SoftApConfiguration;
    if-nez v1, :cond_4

    .line 777
    invoke-static {}, Landroid/car/CarProjectionManager;->access$200()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Landroid/car/CarProjectionManager$ProjectionAccessPointCallbackProxy;->access$300()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "config cannot be null."

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 778
    iget-object v3, p0, Landroid/car/CarProjectionManager$ProjectionAccessPointCallbackProxy$1;->val$callback:Landroid/car/CarProjectionManager$ProjectionAccessPointCallback;

    invoke-virtual {v3, v2}, Landroid/car/CarProjectionManager$ProjectionAccessPointCallback;->onFailed(I)V

    .line 779
    return-void

    .line 781
    :cond_4
    iget-object v2, p0, Landroid/car/CarProjectionManager$ProjectionAccessPointCallbackProxy$1;->val$callback:Landroid/car/CarProjectionManager$ProjectionAccessPointCallback;

    invoke-virtual {v2, v1}, Landroid/car/CarProjectionManager$ProjectionAccessPointCallback;->onStarted(Landroid/net/wifi/SoftApConfiguration;)V

    .line 782
    nop

    .line 796
    .end local v1    # "config":Landroid/net/wifi/SoftApConfiguration;
    :goto_0
    return-void
.end method
