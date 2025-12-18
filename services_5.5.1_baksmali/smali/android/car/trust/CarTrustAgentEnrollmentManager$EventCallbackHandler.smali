.class final Landroid/car/trust/CarTrustAgentEnrollmentManager$EventCallbackHandler;
.super Landroid/os/Handler;
.source "CarTrustAgentEnrollmentManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/trust/CarTrustAgentEnrollmentManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "EventCallbackHandler"
.end annotation


# instance fields
.field private final mEnrollmentManager:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/car/trust/CarTrustAgentEnrollmentManager;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Landroid/car/trust/CarTrustAgentEnrollmentManager;Landroid/os/Looper;)V
    .locals 1
    .param p1, "manager"    # Landroid/car/trust/CarTrustAgentEnrollmentManager;
    .param p2, "looper"    # Landroid/os/Looper;

    .line 604
    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 605
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Landroid/car/trust/CarTrustAgentEnrollmentManager$EventCallbackHandler;->mEnrollmentManager:Ljava/lang/ref/WeakReference;

    .line 606
    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 3
    .param p1, "message"    # Landroid/os/Message;

    .line 610
    iget-object v0, p0, Landroid/car/trust/CarTrustAgentEnrollmentManager$EventCallbackHandler;->mEnrollmentManager:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/car/trust/CarTrustAgentEnrollmentManager;

    .line 611
    .local v0, "enrollmentManager":Landroid/car/trust/CarTrustAgentEnrollmentManager;
    if-nez v0, :cond_0

    .line 612
    return-void

    .line 614
    :cond_0
    iget v1, p1, Landroid/os/Message;->what:I

    packed-switch v1, :pswitch_data_0

    .line 629
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unknown message:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p1, Landroid/os/Message;->what:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "CarTrustEnrollMgr"

    invoke-static {v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 626
    :pswitch_0
    invoke-static {v0, p1}, Landroid/car/trust/CarTrustAgentEnrollmentManager;->access$200(Landroid/car/trust/CarTrustAgentEnrollmentManager;Landroid/os/Message;)V

    .line 627
    goto :goto_0

    .line 619
    :pswitch_1
    invoke-static {v0, p1}, Landroid/car/trust/CarTrustAgentEnrollmentManager;->access$100(Landroid/car/trust/CarTrustAgentEnrollmentManager;Landroid/os/Message;)V

    .line 620
    nop

    .line 632
    :goto_0
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method
