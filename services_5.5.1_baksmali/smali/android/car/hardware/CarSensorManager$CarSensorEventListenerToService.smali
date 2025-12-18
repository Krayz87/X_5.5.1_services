.class Landroid/car/hardware/CarSensorManager$CarSensorEventListenerToService;
.super Landroid/car/hardware/ICarSensorEventListener$Stub;
.source "CarSensorManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/hardware/CarSensorManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "CarSensorEventListenerToService"
.end annotation


# instance fields
.field private final mManager:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/car/hardware/CarSensorManager;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/car/hardware/CarSensorManager;)V
    .locals 1
    .param p1, "manager"    # Landroid/car/hardware/CarSensorManager;

    .line 862
    invoke-direct {p0}, Landroid/car/hardware/ICarSensorEventListener$Stub;-><init>()V

    .line 863
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Landroid/car/hardware/CarSensorManager$CarSensorEventListenerToService;->mManager:Ljava/lang/ref/WeakReference;

    .line 864
    return-void
.end method


# virtual methods
.method public onSensorChanged(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/car/hardware/CarSensorEvent;",
            ">;)V"
        }
    .end annotation

    .line 868
    .local p1, "events":Ljava/util/List;, "Ljava/util/List<Landroid/car/hardware/CarSensorEvent;>;"
    iget-object v0, p0, Landroid/car/hardware/CarSensorManager$CarSensorEventListenerToService;->mManager:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/car/hardware/CarSensorManager;

    .line 869
    .local v0, "manager":Landroid/car/hardware/CarSensorManager;
    if-eqz v0, :cond_0

    .line 870
    invoke-static {v0, p1}, Landroid/car/hardware/CarSensorManager;->access$100(Landroid/car/hardware/CarSensorManager;Ljava/util/List;)V

    .line 872
    :cond_0
    return-void
.end method
