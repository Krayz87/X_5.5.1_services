.class final Landroid/car/trust/CarTrustAgentEnrollmentManager$ListenerToEnrollmentService;
.super Landroid/car/trust/ICarTrustAgentEnrollmentCallback$Stub;
.source "CarTrustAgentEnrollmentManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/trust/CarTrustAgentEnrollmentManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "ListenerToEnrollmentService"
.end annotation


# instance fields
.field private final mMgr:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/car/trust/CarTrustAgentEnrollmentManager;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Landroid/car/trust/CarTrustAgentEnrollmentManager;)V
    .locals 1
    .param p1, "mgr"    # Landroid/car/trust/CarTrustAgentEnrollmentManager;

    .line 447
    invoke-direct {p0}, Landroid/car/trust/ICarTrustAgentEnrollmentCallback$Stub;-><init>()V

    .line 448
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Landroid/car/trust/CarTrustAgentEnrollmentManager$ListenerToEnrollmentService;->mMgr:Ljava/lang/ref/WeakReference;

    .line 449
    return-void
.end method


# virtual methods
.method public onAuthStringAvailable(Landroid/bluetooth/BluetoothDevice;Ljava/lang/String;)V
    .locals 6
    .param p1, "device"    # Landroid/bluetooth/BluetoothDevice;
    .param p2, "authString"    # Ljava/lang/String;

    .line 471
    iget-object v0, p0, Landroid/car/trust/CarTrustAgentEnrollmentManager$ListenerToEnrollmentService;->mMgr:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/car/trust/CarTrustAgentEnrollmentManager;

    .line 472
    .local v0, "enrollmentManager":Landroid/car/trust/CarTrustAgentEnrollmentManager;
    if-nez v0, :cond_0

    .line 473
    return-void

    .line 475
    :cond_0
    invoke-static {v0}, Landroid/car/trust/CarTrustAgentEnrollmentManager;->access$000(Landroid/car/trust/CarTrustAgentEnrollmentManager;)Landroid/os/Handler;

    move-result-object v1

    .line 476
    invoke-static {v0}, Landroid/car/trust/CarTrustAgentEnrollmentManager;->access$000(Landroid/car/trust/CarTrustAgentEnrollmentManager;)Landroid/os/Handler;

    move-result-object v2

    const/4 v3, 0x5

    new-instance v4, Landroid/car/trust/CarTrustAgentEnrollmentManager$AuthInfo;

    const/4 v5, 0x0

    invoke-direct {v4, p1, p2, v5}, Landroid/car/trust/CarTrustAgentEnrollmentManager$AuthInfo;-><init>(Landroid/bluetooth/BluetoothDevice;Ljava/lang/String;I)V

    invoke-virtual {v2, v3, v4}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v2

    .line 475
    invoke-virtual {v1, v2}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 478
    return-void
.end method

.method public onEnrollmentHandshakeFailure(Landroid/bluetooth/BluetoothDevice;I)V
    .locals 6
    .param p1, "device"    # Landroid/bluetooth/BluetoothDevice;
    .param p2, "errorCode"    # I

    .line 457
    iget-object v0, p0, Landroid/car/trust/CarTrustAgentEnrollmentManager$ListenerToEnrollmentService;->mMgr:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/car/trust/CarTrustAgentEnrollmentManager;

    .line 458
    .local v0, "enrollmentManager":Landroid/car/trust/CarTrustAgentEnrollmentManager;
    if-nez v0, :cond_0

    .line 459
    return-void

    .line 461
    :cond_0
    invoke-static {v0}, Landroid/car/trust/CarTrustAgentEnrollmentManager;->access$000(Landroid/car/trust/CarTrustAgentEnrollmentManager;)Landroid/os/Handler;

    move-result-object v1

    .line 462
    invoke-static {v0}, Landroid/car/trust/CarTrustAgentEnrollmentManager;->access$000(Landroid/car/trust/CarTrustAgentEnrollmentManager;)Landroid/os/Handler;

    move-result-object v2

    const/4 v3, 0x4

    new-instance v4, Landroid/car/trust/CarTrustAgentEnrollmentManager$AuthInfo;

    const/4 v5, 0x0

    invoke-direct {v4, p1, v5, p2}, Landroid/car/trust/CarTrustAgentEnrollmentManager$AuthInfo;-><init>(Landroid/bluetooth/BluetoothDevice;Ljava/lang/String;I)V

    invoke-virtual {v2, v3, v4}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v2

    .line 461
    invoke-virtual {v1, v2}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 464
    return-void
.end method

.method public onEscrowTokenActiveStateChanged(JZ)V
    .locals 4
    .param p1, "handle"    # J
    .param p3, "active"    # Z

    .line 520
    iget-object v0, p0, Landroid/car/trust/CarTrustAgentEnrollmentManager$ListenerToEnrollmentService;->mMgr:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/car/trust/CarTrustAgentEnrollmentManager;

    .line 521
    .local v0, "enrollmentManager":Landroid/car/trust/CarTrustAgentEnrollmentManager;
    if-nez v0, :cond_0

    .line 522
    return-void

    .line 524
    :cond_0
    invoke-static {v0}, Landroid/car/trust/CarTrustAgentEnrollmentManager;->access$000(Landroid/car/trust/CarTrustAgentEnrollmentManager;)Landroid/os/Handler;

    move-result-object v1

    const/4 v2, 0x7

    invoke-virtual {v1, v2}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    .line 526
    .local v1, "message":Landroid/os/Message;
    new-instance v2, Landroid/os/Bundle;

    invoke-direct {v2}, Landroid/os/Bundle;-><init>()V

    .line 527
    .local v2, "data":Landroid/os/Bundle;
    const-string v3, "handle"

    invoke-virtual {v2, v3, p1, p2}, Landroid/os/Bundle;->putLong(Ljava/lang/String;J)V

    .line 528
    const-string v3, "active"

    invoke-virtual {v2, v3, p3}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 529
    invoke-virtual {v1, v2}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    .line 530
    invoke-static {v0}, Landroid/car/trust/CarTrustAgentEnrollmentManager;->access$000(Landroid/car/trust/CarTrustAgentEnrollmentManager;)Landroid/os/Handler;

    move-result-object v3

    invoke-virtual {v3, v1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 531
    return-void
.end method

.method public onEscrowTokenAdded(J)V
    .locals 4
    .param p1, "handle"    # J

    .line 486
    iget-object v0, p0, Landroid/car/trust/CarTrustAgentEnrollmentManager$ListenerToEnrollmentService;->mMgr:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/car/trust/CarTrustAgentEnrollmentManager;

    .line 487
    .local v0, "enrollmentManager":Landroid/car/trust/CarTrustAgentEnrollmentManager;
    if-nez v0, :cond_0

    .line 488
    return-void

    .line 490
    :cond_0
    invoke-static {v0}, Landroid/car/trust/CarTrustAgentEnrollmentManager;->access$000(Landroid/car/trust/CarTrustAgentEnrollmentManager;)Landroid/os/Handler;

    move-result-object v1

    const/4 v2, 0x6

    invoke-virtual {v1, v2}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    .line 492
    .local v1, "message":Landroid/os/Message;
    new-instance v2, Landroid/os/Bundle;

    invoke-direct {v2}, Landroid/os/Bundle;-><init>()V

    .line 493
    .local v2, "data":Landroid/os/Bundle;
    const-string v3, "handle"

    invoke-virtual {v2, v3, p1, p2}, Landroid/os/Bundle;->putLong(Ljava/lang/String;J)V

    .line 494
    invoke-virtual {v1, v2}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    .line 495
    invoke-static {v0}, Landroid/car/trust/CarTrustAgentEnrollmentManager;->access$000(Landroid/car/trust/CarTrustAgentEnrollmentManager;)Landroid/os/Handler;

    move-result-object v3

    invoke-virtual {v3, v1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 496
    return-void
.end method

.method public onEscrowTokenRemoved(J)V
    .locals 4
    .param p1, "handle"    # J

    .line 503
    iget-object v0, p0, Landroid/car/trust/CarTrustAgentEnrollmentManager$ListenerToEnrollmentService;->mMgr:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/car/trust/CarTrustAgentEnrollmentManager;

    .line 504
    .local v0, "enrollmentManager":Landroid/car/trust/CarTrustAgentEnrollmentManager;
    if-nez v0, :cond_0

    .line 505
    return-void

    .line 507
    :cond_0
    invoke-static {v0}, Landroid/car/trust/CarTrustAgentEnrollmentManager;->access$000(Landroid/car/trust/CarTrustAgentEnrollmentManager;)Landroid/os/Handler;

    move-result-object v1

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    .line 509
    .local v1, "message":Landroid/os/Message;
    new-instance v2, Landroid/os/Bundle;

    invoke-direct {v2}, Landroid/os/Bundle;-><init>()V

    .line 510
    .local v2, "data":Landroid/os/Bundle;
    const-string v3, "handle"

    invoke-virtual {v2, v3, p1, p2}, Landroid/os/Bundle;->putLong(Ljava/lang/String;J)V

    .line 511
    invoke-virtual {v1, v2}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    .line 512
    invoke-static {v0}, Landroid/car/trust/CarTrustAgentEnrollmentManager;->access$000(Landroid/car/trust/CarTrustAgentEnrollmentManager;)Landroid/os/Handler;

    move-result-object v3

    invoke-virtual {v3, v1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 513
    return-void
.end method
