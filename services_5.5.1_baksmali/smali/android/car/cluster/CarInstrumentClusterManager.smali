.class public Landroid/car/cluster/CarInstrumentClusterManager;
.super Landroid/car/CarManagerBase;
.source "CarInstrumentClusterManager.java"


# annotations
.annotation runtime Landroid/annotation/SystemApi;
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/car/cluster/CarInstrumentClusterManager$Callback;
    }
.end annotation

.annotation runtime Ljava/lang/Deprecated;
.end annotation


# static fields
.field public static final CATEGORY_NAVIGATION:Ljava/lang/String; = "android.car.cluster.NAVIGATION"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final KEY_EXTRA_ACTIVITY_STATE:Ljava/lang/String; = "android.car.cluster.ClusterActivityState"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/car/Car;Landroid/os/IBinder;)V
    .locals 0
    .param p1, "car"    # Landroid/car/Car;
    .param p2, "service"    # Landroid/os/IBinder;

    .line 110
    invoke-direct {p0, p1}, Landroid/car/CarManagerBase;-><init>(Landroid/car/Car;)V

    .line 112
    return-void
.end method


# virtual methods
.method public onCarDisconnected()V
    .locals 0

    .line 135
    return-void
.end method

.method public registerCallback(Ljava/lang/String;Landroid/car/cluster/CarInstrumentClusterManager$Callback;)V
    .locals 0
    .param p1, "category"    # Ljava/lang/String;
    .param p2, "callback"    # Landroid/car/cluster/CarInstrumentClusterManager$Callback;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 91
    return-void
.end method

.method public startActivity(Landroid/content/Intent;)V
    .locals 0
    .param p1, "intent"    # Landroid/content/Intent;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 73
    return-void
.end method

.method public unregisterCallback(Landroid/car/cluster/CarInstrumentClusterManager$Callback;)V
    .locals 0
    .param p1, "callback"    # Landroid/car/cluster/CarInstrumentClusterManager$Callback;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 106
    return-void
.end method
