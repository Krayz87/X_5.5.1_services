.class Landroid/car/hardware/location/CarLocationManager$CarPropertyEventListenerToBase;
.super Ljava/lang/Object;
.source "CarLocationManager.java"

# interfaces
.implements Landroid/car/hardware/property/CarPropertyManagerBase$CarPropertyEventCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/hardware/location/CarLocationManager;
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
            "Landroid/car/hardware/location/CarLocationManager;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/car/hardware/location/CarLocationManager;)V
    .locals 1
    .param p1, "manager"    # Landroid/car/hardware/location/CarLocationManager;

    .line 194
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 195
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Landroid/car/hardware/location/CarLocationManager$CarPropertyEventListenerToBase;->mManager:Ljava/lang/ref/WeakReference;

    .line 196
    return-void
.end method


# virtual methods
.method public onChangeEvent(Landroid/car/hardware/CarPropertyValue;)V
    .locals 1
    .param p1, "value"    # Landroid/car/hardware/CarPropertyValue;

    .line 200
    iget-object v0, p0, Landroid/car/hardware/location/CarLocationManager$CarPropertyEventListenerToBase;->mManager:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/car/hardware/location/CarLocationManager;

    .line 201
    .local v0, "manager":Landroid/car/hardware/location/CarLocationManager;
    if-eqz v0, :cond_0

    .line 202
    invoke-static {v0, p1}, Landroid/car/hardware/location/CarLocationManager;->access$000(Landroid/car/hardware/location/CarLocationManager;Landroid/car/hardware/CarPropertyValue;)V

    .line 204
    :cond_0
    return-void
.end method

.method public onErrorEvent(II)V
    .locals 1
    .param p1, "propertyId"    # I
    .param p2, "zone"    # I

    .line 208
    iget-object v0, p0, Landroid/car/hardware/location/CarLocationManager$CarPropertyEventListenerToBase;->mManager:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/car/hardware/location/CarLocationManager;

    .line 209
    .local v0, "manager":Landroid/car/hardware/location/CarLocationManager;
    if-eqz v0, :cond_0

    .line 210
    invoke-static {v0, p1, p2}, Landroid/car/hardware/location/CarLocationManager;->access$100(Landroid/car/hardware/location/CarLocationManager;II)V

    .line 212
    :cond_0
    return-void
.end method
