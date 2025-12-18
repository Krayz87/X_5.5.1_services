.class public Landroid/car/test/CarLocationTestHelper;
.super Ljava/lang/Object;
.source "CarLocationTestHelper.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static injectLocation(Landroid/location/Location;Landroid/content/Context;)Z
    .locals 2
    .param p0, "location"    # Landroid/location/Location;
    .param p1, "context"    # Landroid/content/Context;

    .line 38
    nop

    .line 39
    const-string/jumbo v0, "location"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/location/LocationManager;

    .line 40
    .local v0, "locationManager":Landroid/location/LocationManager;
    invoke-virtual {v0, p0}, Landroid/location/LocationManager;->injectLocation(Landroid/location/Location;)Z

    move-result v1

    return v1
.end method
