.class public Landroid/car/hardware/CarSensorEvent$CarInPM25Data;
.super Ljava/lang/Object;
.source "CarSensorEvent.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/hardware/CarSensorEvent;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "CarInPM25Data"
.end annotation


# instance fields
.field public availability:I

.field public pm25:I

.field public timestamp:J


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 879
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Landroid/car/hardware/CarSensorEvent$1;)V
    .locals 0
    .param p1, "x0"    # Landroid/car/hardware/CarSensorEvent$1;

    .line 874
    invoke-direct {p0}, Landroid/car/hardware/CarSensorEvent$CarInPM25Data;-><init>()V

    return-void
.end method
