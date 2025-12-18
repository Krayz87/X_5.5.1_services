.class public Landroid/car/hardware/CarSensorEvent$CarLonAcc;
.super Ljava/lang/Object;
.source "CarSensorEvent.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/hardware/CarSensorEvent;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "CarLonAcc"
.end annotation


# instance fields
.field public acc:I

.field public timestamp:J


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 1245
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Landroid/car/hardware/CarSensorEvent$1;)V
    .locals 0
    .param p1, "x0"    # Landroid/car/hardware/CarSensorEvent$1;

    .line 1240
    invoke-direct {p0}, Landroid/car/hardware/CarSensorEvent$CarLonAcc;-><init>()V

    return-void
.end method
