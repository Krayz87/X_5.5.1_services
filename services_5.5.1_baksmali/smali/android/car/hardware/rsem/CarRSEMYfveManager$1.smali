.class Landroid/car/hardware/rsem/CarRSEMYfveManager$1;
.super Ljava/lang/Object;
.source "CarRSEMYfveManager.java"

# interfaces
.implements Landroid/car/hardware/property/CarPropertyManagerBase$CarPropertyEventCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Landroid/car/hardware/rsem/CarRSEMYfveManager;->registerCallback(Landroid/car/hardware/rsem/CarRSEMYfveManager$CarRSEMYfveCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Landroid/car/hardware/rsem/CarRSEMYfveManager;


# direct methods
.method constructor <init>(Landroid/car/hardware/rsem/CarRSEMYfveManager;)V
    .locals 0
    .param p1, "this$0"    # Landroid/car/hardware/rsem/CarRSEMYfveManager;

    .line 302
    iput-object p1, p0, Landroid/car/hardware/rsem/CarRSEMYfveManager$1;->this$0:Landroid/car/hardware/rsem/CarRSEMYfveManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onChangeEvent(Landroid/car/hardware/CarPropertyValue;)V
    .locals 4
    .param p1, "value"    # Landroid/car/hardware/CarPropertyValue;

    .line 305
    iget-object v0, p0, Landroid/car/hardware/rsem/CarRSEMYfveManager$1;->this$0:Landroid/car/hardware/rsem/CarRSEMYfveManager;

    invoke-static {v0}, Landroid/car/hardware/rsem/CarRSEMYfveManager;->access$000(Landroid/car/hardware/rsem/CarRSEMYfveManager;)[Landroid/car/hardware/rsem/CarRSEMYfveManager$CarRSEMYfveCallback;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, v0, v2

    .line 306
    .local v3, "listener":Landroid/car/hardware/rsem/CarRSEMYfveManager$CarRSEMYfveCallback;
    invoke-interface {v3, p1}, Landroid/car/hardware/rsem/CarRSEMYfveManager$CarRSEMYfveCallback;->onChangeEvent(Landroid/car/hardware/CarPropertyValue;)V

    .line 305
    .end local v3    # "listener":Landroid/car/hardware/rsem/CarRSEMYfveManager$CarRSEMYfveCallback;
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 308
    :cond_0
    return-void
.end method

.method public onErrorEvent(II)V
    .locals 4
    .param p1, "propertyId"    # I
    .param p2, "zone"    # I

    .line 312
    iget-object v0, p0, Landroid/car/hardware/rsem/CarRSEMYfveManager$1;->this$0:Landroid/car/hardware/rsem/CarRSEMYfveManager;

    invoke-static {v0}, Landroid/car/hardware/rsem/CarRSEMYfveManager;->access$000(Landroid/car/hardware/rsem/CarRSEMYfveManager;)[Landroid/car/hardware/rsem/CarRSEMYfveManager$CarRSEMYfveCallback;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, v0, v2

    .line 313
    .local v3, "listener":Landroid/car/hardware/rsem/CarRSEMYfveManager$CarRSEMYfveCallback;
    invoke-interface {v3, p1, p2}, Landroid/car/hardware/rsem/CarRSEMYfveManager$CarRSEMYfveCallback;->onErrorEvent(II)V

    .line 312
    .end local v3    # "listener":Landroid/car/hardware/rsem/CarRSEMYfveManager$CarRSEMYfveCallback;
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 315
    :cond_0
    return-void
.end method
