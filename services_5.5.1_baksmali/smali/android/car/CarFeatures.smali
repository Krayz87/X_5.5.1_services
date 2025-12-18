.class public final Landroid/car/CarFeatures;
.super Ljava/lang/Object;
.source "CarFeatures.java"


# static fields
.field public static FEATURE_CAR_USER_NOTICE_SERVICE:Ljava/lang/String;


# instance fields
.field private final mCachedFeatures:Landroid/util/ArrayMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArrayMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 48
    const-string v0, "com.android.car.user.CarUserNoticeService"

    sput-object v0, Landroid/car/CarFeatures;->FEATURE_CAR_USER_NOTICE_SERVICE:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 53
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Landroid/car/CarFeatures;->mCachedFeatures:Landroid/util/ArrayMap;

    return-void
.end method


# virtual methods
.method isFeatureEnabled(Landroid/car/ICar;Ljava/lang/String;)Z
    .locals 4
    .param p1, "service"    # Landroid/car/ICar;
    .param p2, "featureName"    # Ljava/lang/String;

    .line 58
    iget-object v0, p0, Landroid/car/CarFeatures;->mCachedFeatures:Landroid/util/ArrayMap;

    monitor-enter v0

    .line 59
    :try_start_0
    iget-object v1, p0, Landroid/car/CarFeatures;->mCachedFeatures:Landroid/util/ArrayMap;

    invoke-virtual {v1, p2}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    .line 60
    .local v1, "supported":Ljava/lang/Boolean;
    if-eqz v1, :cond_0

    .line 61
    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    monitor-exit v0

    return v2

    .line 63
    .end local v1    # "supported":Ljava/lang/Boolean;
    :cond_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 66
    :try_start_1
    invoke-interface {p1, p2}, Landroid/car/ICar;->isFeatureEnabled(Ljava/lang/String;)Z

    move-result v0

    .line 67
    .local v0, "supported":Z
    iget-object v1, p0, Landroid/car/CarFeatures;->mCachedFeatures:Landroid/util/ArrayMap;

    monitor-enter v1
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_0

    .line 68
    :try_start_2
    iget-object v2, p0, Landroid/car/CarFeatures;->mCachedFeatures:Landroid/util/ArrayMap;

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-virtual {v2, p2, v3}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 69
    monitor-exit v1

    .line 70
    return v0

    .line 69
    :catchall_0
    move-exception v2

    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .end local p0    # "this":Landroid/car/CarFeatures;
    .end local p1    # "service":Landroid/car/ICar;
    .end local p2    # "featureName":Ljava/lang/String;
    :try_start_3
    throw v2
    :try_end_3
    .catch Landroid/os/RemoteException; {:try_start_3 .. :try_end_3} :catch_0

    .line 71
    .end local v0    # "supported":Z
    .restart local p0    # "this":Landroid/car/CarFeatures;
    .restart local p1    # "service":Landroid/car/ICar;
    .restart local p2    # "featureName":Ljava/lang/String;
    :catch_0
    move-exception v0

    .line 74
    const/4 v0, 0x0

    return v0

    .line 63
    :catchall_1
    move-exception v1

    :try_start_4
    monitor-exit v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    throw v1
.end method

.method resetCache()V
    .locals 2

    .line 79
    iget-object v0, p0, Landroid/car/CarFeatures;->mCachedFeatures:Landroid/util/ArrayMap;

    monitor-enter v0

    .line 80
    :try_start_0
    iget-object v1, p0, Landroid/car/CarFeatures;->mCachedFeatures:Landroid/util/ArrayMap;

    invoke-virtual {v1}, Landroid/util/ArrayMap;->clear()V

    .line 81
    monitor-exit v0

    .line 82
    return-void

    .line 81
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method
