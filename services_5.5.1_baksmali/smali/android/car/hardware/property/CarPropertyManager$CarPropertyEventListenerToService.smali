.class Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventListenerToService;
.super Landroid/car/hardware/property/ICarPropertyEventListener$Stub;
.source "CarPropertyManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/hardware/property/CarPropertyManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "CarPropertyEventListenerToService"
.end annotation


# instance fields
.field private final mMgr:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/car/hardware/property/CarPropertyManager;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Landroid/car/hardware/property/CarPropertyManager;)V
    .locals 1
    .param p1, "mgr"    # Landroid/car/hardware/property/CarPropertyManager;

    .line 292
    invoke-direct {p0}, Landroid/car/hardware/property/ICarPropertyEventListener$Stub;-><init>()V

    .line 293
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventListenerToService;->mMgr:Ljava/lang/ref/WeakReference;

    .line 294
    return-void
.end method


# virtual methods
.method public onEvent(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/car/hardware/property/CarPropertyEvent;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 298
    .local p1, "events":Ljava/util/List;, "Ljava/util/List<Landroid/car/hardware/property/CarPropertyEvent;>;"
    iget-object v0, p0, Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventListenerToService;->mMgr:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/car/hardware/property/CarPropertyManager;

    .line 299
    .local v0, "manager":Landroid/car/hardware/property/CarPropertyManager;
    if-eqz v0, :cond_0

    .line 300
    invoke-static {v0, p1}, Landroid/car/hardware/property/CarPropertyManager;->access$100(Landroid/car/hardware/property/CarPropertyManager;Ljava/util/List;)V

    .line 302
    :cond_0
    return-void
.end method
