.class Landroid/car/hardware/air/CarAirYfveManager$CarPropertyEventListenerToBase;
.super Ljava/lang/Object;
.source "CarAirYfveManager.java"

# interfaces
.implements Landroid/car/hardware/property/CarPropertyManagerBase$CarPropertyEventCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/hardware/air/CarAirYfveManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "CarPropertyEventListenerToBase"
.end annotation


# instance fields
.field private final mManager:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/car/hardware/air/CarAirYfveManager;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/car/hardware/air/CarAirYfveManager;)V
    .locals 1
    .param p1, "manager"    # Landroid/car/hardware/air/CarAirYfveManager;

    .line 75
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 76
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Landroid/car/hardware/air/CarAirYfveManager$CarPropertyEventListenerToBase;->mManager:Ljava/lang/ref/WeakReference;

    .line 77
    return-void
.end method


# virtual methods
.method public onChangeEvent(Landroid/car/hardware/CarPropertyValue;)V
    .locals 1
    .param p1, "value"    # Landroid/car/hardware/CarPropertyValue;

    .line 81
    iget-object v0, p0, Landroid/car/hardware/air/CarAirYfveManager$CarPropertyEventListenerToBase;->mManager:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/car/hardware/air/CarAirYfveManager;

    .line 82
    .local v0, "manager":Landroid/car/hardware/air/CarAirYfveManager;
    if-eqz v0, :cond_0

    .line 83
    invoke-static {v0, p1}, Landroid/car/hardware/air/CarAirYfveManager;->access$000(Landroid/car/hardware/air/CarAirYfveManager;Landroid/car/hardware/CarPropertyValue;)V

    .line 85
    :cond_0
    return-void
.end method

.method public onErrorEvent(II)V
    .locals 1
    .param p1, "propertyId"    # I
    .param p2, "zone"    # I

    .line 89
    iget-object v0, p0, Landroid/car/hardware/air/CarAirYfveManager$CarPropertyEventListenerToBase;->mManager:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/car/hardware/air/CarAirYfveManager;

    .line 90
    .local v0, "manager":Landroid/car/hardware/air/CarAirYfveManager;
    if-eqz v0, :cond_0

    .line 91
    invoke-static {v0, p1, p2}, Landroid/car/hardware/air/CarAirYfveManager;->access$100(Landroid/car/hardware/air/CarAirYfveManager;II)V

    .line 93
    :cond_0
    return-void
.end method
