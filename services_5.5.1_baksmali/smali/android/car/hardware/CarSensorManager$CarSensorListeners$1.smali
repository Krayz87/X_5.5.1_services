.class Landroid/car/hardware/CarSensorManager$CarSensorListeners$1;
.super Ljava/lang/Object;
.source "CarSensorManager.java"

# interfaces
.implements Ljava/util/function/Consumer;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Landroid/car/hardware/CarSensorManager$CarSensorListeners;->onSensorChanged(Landroid/car/hardware/CarSensorEvent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/function/Consumer<",
        "Landroid/car/hardware/CarSensorManager$OnSensorChangedListener;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$1:Landroid/car/hardware/CarSensorManager$CarSensorListeners;

.field final synthetic val$event:Landroid/car/hardware/CarSensorEvent;


# direct methods
.method constructor <init>(Landroid/car/hardware/CarSensorManager$CarSensorListeners;Landroid/car/hardware/CarSensorEvent;)V
    .locals 0
    .param p1, "this$1"    # Landroid/car/hardware/CarSensorManager$CarSensorListeners;

    .line 892
    iput-object p1, p0, Landroid/car/hardware/CarSensorManager$CarSensorListeners$1;->this$1:Landroid/car/hardware/CarSensorManager$CarSensorListeners;

    iput-object p2, p0, Landroid/car/hardware/CarSensorManager$CarSensorListeners$1;->val$event:Landroid/car/hardware/CarSensorEvent;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public accept(Landroid/car/hardware/CarSensorManager$OnSensorChangedListener;)V
    .locals 1
    .param p1, "listener"    # Landroid/car/hardware/CarSensorManager$OnSensorChangedListener;

    .line 895
    iget-object v0, p0, Landroid/car/hardware/CarSensorManager$CarSensorListeners$1;->val$event:Landroid/car/hardware/CarSensorEvent;

    invoke-interface {p1, v0}, Landroid/car/hardware/CarSensorManager$OnSensorChangedListener;->onSensorChanged(Landroid/car/hardware/CarSensorEvent;)V

    .line 896
    return-void
.end method

.method public bridge synthetic accept(Ljava/lang/Object;)V
    .locals 0

    .line 892
    check-cast p1, Landroid/car/hardware/CarSensorManager$OnSensorChangedListener;

    invoke-virtual {p0, p1}, Landroid/car/hardware/CarSensorManager$CarSensorListeners$1;->accept(Landroid/car/hardware/CarSensorManager$OnSensorChangedListener;)V

    return-void
.end method
