.class public final Landroid/car/VehicleAreaSeat;
.super Ljava/lang/Object;
.source "VehicleAreaSeat.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/car/VehicleAreaSeat$Enum;
    }
.end annotation


# static fields
.field public static final SEAT_ROW_1_CENTER:I = 0x2

.field public static final SEAT_ROW_1_LEFT:I = 0x1

.field public static final SEAT_ROW_1_RIGHT:I = 0x4

.field public static final SEAT_ROW_2_CENTER:I = 0x20

.field public static final SEAT_ROW_2_LEFT:I = 0x10

.field public static final SEAT_ROW_2_RIGHT:I = 0x40

.field public static final SEAT_ROW_3_CENTER:I = 0x200

.field public static final SEAT_ROW_3_LEFT:I = 0x100

.field public static final SEAT_ROW_3_RIGHT:I = 0x400

.field public static final SEAT_UNKNOWN:I = 0x0

.field public static final SIDE_CENTER:I = 0x0

.field public static final SIDE_LEFT:I = -0x1

.field public static final SIDE_RIGHT:I = 0x1


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 77
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static fromRowAndSide(II)I
    .locals 3
    .param p0, "rowNumber"    # I
    .param p1, "side"    # I

    .line 94
    const/4 v0, 0x0

    const/4 v1, 0x1

    if-lt p0, v1, :cond_3

    const/4 v2, 0x3

    if-le p0, v2, :cond_0

    goto :goto_1

    .line 97
    :cond_0
    const/4 v2, -0x1

    if-lt p1, v2, :cond_2

    if-le p1, v1, :cond_1

    goto :goto_0

    .line 100
    :cond_1
    const/4 v0, 0x1

    .line 101
    .local v0, "seat":I
    add-int/lit8 v1, p0, -0x1

    mul-int/lit8 v1, v1, 0x4

    shl-int/2addr v0, v1

    .line 102
    add-int/lit8 v1, p1, 0x1

    shl-int/2addr v0, v1

    .line 103
    return v0

    .line 98
    .end local v0    # "seat":I
    :cond_2
    :goto_0
    return v0

    .line 95
    :cond_3
    :goto_1
    return v0
.end method
