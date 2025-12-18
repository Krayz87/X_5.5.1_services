.class Landroid/car/diagnostic/CarDiagnosticManager$CarDiagnosticListeners;
.super Lcom/android/car/internal/CarRatedListeners;
.source "CarDiagnosticManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/diagnostic/CarDiagnosticManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "CarDiagnosticListeners"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/android/car/internal/CarRatedListeners<",
        "Landroid/car/diagnostic/CarDiagnosticManager$OnDiagnosticEventListener;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Landroid/car/diagnostic/CarDiagnosticManager;


# direct methods
.method constructor <init>(Landroid/car/diagnostic/CarDiagnosticManager;I)V
    .locals 0
    .param p2, "rate"    # I

    .line 362
    iput-object p1, p0, Landroid/car/diagnostic/CarDiagnosticManager$CarDiagnosticListeners;->this$0:Landroid/car/diagnostic/CarDiagnosticManager;

    .line 363
    invoke-direct {p0, p2}, Lcom/android/car/internal/CarRatedListeners;-><init>(I)V

    .line 364
    return-void
.end method


# virtual methods
.method onDiagnosticEvent(Landroid/car/diagnostic/CarDiagnosticEvent;)V
    .locals 7
    .param p1, "event"    # Landroid/car/diagnostic/CarDiagnosticEvent;

    .line 368
    iget-wide v0, p1, Landroid/car/diagnostic/CarDiagnosticEvent;->timestamp:J

    .line 369
    .local v0, "updateTime":J
    iget-wide v2, p0, Landroid/car/diagnostic/CarDiagnosticManager$CarDiagnosticListeners;->mLastUpdateTime:J

    cmp-long v2, v0, v2

    if-gez v2, :cond_0

    .line 370
    const-string v2, "CAR.L.DIAGNOSTIC"

    const-string v3, "dropping old data"

    invoke-static {v2, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 371
    return-void

    .line 373
    :cond_0
    iput-wide v0, p0, Landroid/car/diagnostic/CarDiagnosticManager$CarDiagnosticListeners;->mLastUpdateTime:J

    .line 374
    iget-object v2, p0, Landroid/car/diagnostic/CarDiagnosticManager$CarDiagnosticListeners;->this$0:Landroid/car/diagnostic/CarDiagnosticManager;

    invoke-static {v2}, Landroid/car/diagnostic/CarDiagnosticManager;->access$200(Landroid/car/diagnostic/CarDiagnosticManager;)Lcom/android/car/internal/CarPermission;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/car/internal/CarPermission;->checkGranted()Z

    move-result v2

    .line 375
    .local v2, "hasVendorExtensionPermission":Z
    if-eqz v2, :cond_1

    .line 376
    move-object v3, p1

    goto :goto_0

    .line 377
    :cond_1
    invoke-virtual {p1}, Landroid/car/diagnostic/CarDiagnosticEvent;->withVendorSensorsRemoved()Landroid/car/diagnostic/CarDiagnosticEvent;

    move-result-object v3

    :goto_0
    nop

    .line 379
    .local v3, "eventToDispatch":Landroid/car/diagnostic/CarDiagnosticEvent;
    iget-object v4, p0, Landroid/car/diagnostic/CarDiagnosticManager$CarDiagnosticListeners;->this$0:Landroid/car/diagnostic/CarDiagnosticManager;

    invoke-static {v4}, Landroid/car/diagnostic/CarDiagnosticManager;->access$000(Landroid/car/diagnostic/CarDiagnosticManager;)Landroid/util/SparseArray;

    move-result-object v4

    monitor-enter v4

    .line 380
    :try_start_0
    new-instance v5, Ljava/util/ArrayList;

    invoke-virtual {p0}, Landroid/car/diagnostic/CarDiagnosticManager$CarDiagnosticListeners;->getListeners()Ljava/util/Collection;

    move-result-object v6

    invoke-direct {v5, v6}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 381
    .local v5, "listeners":Ljava/util/List;, "Ljava/util/List<Landroid/car/diagnostic/CarDiagnosticManager$OnDiagnosticEventListener;>;"
    monitor-exit v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 382
    new-instance v4, Landroid/car/diagnostic/CarDiagnosticManager$CarDiagnosticListeners$1;

    invoke-direct {v4, p0, v3}, Landroid/car/diagnostic/CarDiagnosticManager$CarDiagnosticListeners$1;-><init>(Landroid/car/diagnostic/CarDiagnosticManager$CarDiagnosticListeners;Landroid/car/diagnostic/CarDiagnosticEvent;)V

    invoke-interface {v5, v4}, Ljava/util/List;->forEach(Ljava/util/function/Consumer;)V

    .line 389
    return-void

    .line 381
    .end local v5    # "listeners":Ljava/util/List;, "Ljava/util/List<Landroid/car/diagnostic/CarDiagnosticManager$OnDiagnosticEventListener;>;"
    :catchall_0
    move-exception v5

    :try_start_1
    monitor-exit v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v5
.end method
