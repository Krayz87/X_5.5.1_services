.class public Landroid/car/IExperimentalCar$Default;
.super Ljava/lang/Object;
.source "IExperimentalCar.java"

# interfaces
.implements Landroid/car/IExperimentalCar;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/IExperimentalCar;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Default"
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .locals 1

    .line 23
    const/4 v0, 0x0

    return-object v0
.end method

.method public init(Landroid/car/IExperimentalCarHelper;Ljava/util/List;)V
    .locals 0
    .param p1, "helper"    # Landroid/car/IExperimentalCarHelper;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/car/IExperimentalCarHelper;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 20
    .local p2, "enabledFeatures":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    return-void
.end method
