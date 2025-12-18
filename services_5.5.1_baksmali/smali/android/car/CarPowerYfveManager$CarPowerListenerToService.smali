.class Landroid/car/CarPowerYfveManager$CarPowerListenerToService;
.super Landroid/car/ICarPowerListener$Stub;
.source "CarPowerYfveManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/CarPowerYfveManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "CarPowerListenerToService"
.end annotation


# instance fields
.field private final mManager:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/car/CarPowerYfveManager;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic this$0:Landroid/car/CarPowerYfveManager;


# direct methods
.method public constructor <init>(Landroid/car/CarPowerYfveManager;Landroid/car/CarPowerYfveManager;)V
    .locals 0
    .param p2, "manager"    # Landroid/car/CarPowerYfveManager;

    .line 222
    iput-object p1, p0, Landroid/car/CarPowerYfveManager$CarPowerListenerToService;->this$0:Landroid/car/CarPowerYfveManager;

    invoke-direct {p0}, Landroid/car/ICarPowerListener$Stub;-><init>()V

    .line 223
    new-instance p1, Ljava/lang/ref/WeakReference;

    invoke-direct {p1, p2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object p1, p0, Landroid/car/CarPowerYfveManager$CarPowerListenerToService;->mManager:Ljava/lang/ref/WeakReference;

    .line 224
    return-void
.end method


# virtual methods
.method public onPowerCarModeStateChanged(I)V
    .locals 3
    .param p1, "state"    # I

    .line 252
    iget-object v0, p0, Landroid/car/CarPowerYfveManager$CarPowerListenerToService;->mManager:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/car/CarPowerYfveManager;

    .line 253
    .local v0, "manager":Landroid/car/CarPowerYfveManager;
    if-eqz v0, :cond_0

    .line 254
    invoke-static {v0}, Landroid/car/CarPowerYfveManager;->access$100(Landroid/car/CarPowerYfveManager;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Landroid/car/CarPowerYfveManager$CarPowerListenerToService$3;

    invoke-direct {v2, p0, p1}, Landroid/car/CarPowerYfveManager$CarPowerListenerToService$3;-><init>(Landroid/car/CarPowerYfveManager$CarPowerListenerToService;I)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 261
    :cond_0
    return-void
.end method

.method public onPowerSysStateChangeComplete(I)V
    .locals 3
    .param p1, "state"    # I

    .line 240
    iget-object v0, p0, Landroid/car/CarPowerYfveManager$CarPowerListenerToService;->mManager:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/car/CarPowerYfveManager;

    .line 241
    .local v0, "manager":Landroid/car/CarPowerYfveManager;
    if-eqz v0, :cond_0

    .line 242
    invoke-static {v0}, Landroid/car/CarPowerYfveManager;->access$100(Landroid/car/CarPowerYfveManager;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Landroid/car/CarPowerYfveManager$CarPowerListenerToService$2;

    invoke-direct {v2, p0, p1}, Landroid/car/CarPowerYfveManager$CarPowerListenerToService$2;-><init>(Landroid/car/CarPowerYfveManager$CarPowerListenerToService;I)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 249
    :cond_0
    return-void
.end method

.method public onPowerSysStateChangeStart(I)V
    .locals 3
    .param p1, "state"    # I

    .line 228
    iget-object v0, p0, Landroid/car/CarPowerYfveManager$CarPowerListenerToService;->mManager:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/car/CarPowerYfveManager;

    .line 229
    .local v0, "manager":Landroid/car/CarPowerYfveManager;
    if-eqz v0, :cond_0

    .line 230
    invoke-static {v0}, Landroid/car/CarPowerYfveManager;->access$100(Landroid/car/CarPowerYfveManager;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Landroid/car/CarPowerYfveManager$CarPowerListenerToService$1;

    invoke-direct {v2, p0, p1}, Landroid/car/CarPowerYfveManager$CarPowerListenerToService$1;-><init>(Landroid/car/CarPowerYfveManager$CarPowerListenerToService;I)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 237
    :cond_0
    return-void
.end method

.method public onPowerUsageModeStateChanged(I)V
    .locals 3
    .param p1, "state"    # I

    .line 264
    iget-object v0, p0, Landroid/car/CarPowerYfveManager$CarPowerListenerToService;->mManager:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/car/CarPowerYfveManager;

    .line 265
    .local v0, "manager":Landroid/car/CarPowerYfveManager;
    if-eqz v0, :cond_0

    .line 266
    invoke-static {v0}, Landroid/car/CarPowerYfveManager;->access$100(Landroid/car/CarPowerYfveManager;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Landroid/car/CarPowerYfveManager$CarPowerListenerToService$4;

    invoke-direct {v2, p0, p1}, Landroid/car/CarPowerYfveManager$CarPowerListenerToService$4;-><init>(Landroid/car/CarPowerYfveManager$CarPowerListenerToService;I)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 273
    :cond_0
    return-void
.end method
