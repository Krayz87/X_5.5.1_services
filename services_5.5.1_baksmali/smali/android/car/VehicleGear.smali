.class public final Landroid/car/VehicleGear;
.super Ljava/lang/Object;
.source "VehicleGear.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/car/VehicleGear$Enum;
    }
.end annotation


# static fields
.field public static final GEAR_DRIVE:I = 0x8

.field public static final GEAR_EIGHTH:I = 0x800

.field public static final GEAR_FIFTH:I = 0x100

.field public static final GEAR_FIRST:I = 0x10

.field public static final GEAR_FOURTH:I = 0x80

.field public static final GEAR_NEUTRAL:I = 0x1

.field public static final GEAR_NINTH:I = 0x1000

.field public static final GEAR_PARK:I = 0x4

.field public static final GEAR_REVERSE:I = 0x2

.field public static final GEAR_SECOND:I = 0x20

.field public static final GEAR_SEVENTH:I = 0x400

.field public static final GEAR_SIXTH:I = 0x200

.field public static final GEAR_THIRD:I = 0x40

.field public static final GEAR_UNKNOWN:I


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 68
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static toString(I)Ljava/lang/String;
    .locals 2
    .param p0, "o"    # I

    .line 75
    if-nez p0, :cond_0

    .line 76
    const-string v0, "GEAR_UNKNOWN"

    return-object v0

    .line 78
    :cond_0
    const/4 v0, 0x1

    if-ne p0, v0, :cond_1

    .line 79
    const-string v0, "GEAR_NEUTRAL"

    return-object v0

    .line 81
    :cond_1
    const/4 v0, 0x2

    if-ne p0, v0, :cond_2

    .line 82
    const-string v0, "GEAR_REVERSE"

    return-object v0

    .line 84
    :cond_2
    const/4 v0, 0x4

    if-ne p0, v0, :cond_3

    .line 85
    const-string v0, "GEAR_PARK"

    return-object v0

    .line 87
    :cond_3
    const/16 v0, 0x8

    if-ne p0, v0, :cond_4

    .line 88
    const-string v0, "GEAR_DRIVE"

    return-object v0

    .line 90
    :cond_4
    const/16 v0, 0x10

    if-ne p0, v0, :cond_5

    .line 91
    const-string v0, "GEAR_FIRST"

    return-object v0

    .line 93
    :cond_5
    const/16 v0, 0x20

    if-ne p0, v0, :cond_6

    .line 94
    const-string v0, "GEAR_SECOND"

    return-object v0

    .line 96
    :cond_6
    const/16 v0, 0x40

    if-ne p0, v0, :cond_7

    .line 97
    const-string v0, "GEAR_THIRD"

    return-object v0

    .line 99
    :cond_7
    const/16 v0, 0x80

    if-ne p0, v0, :cond_8

    .line 100
    const-string v0, "GEAR_FOURTH"

    return-object v0

    .line 102
    :cond_8
    const/16 v0, 0x100

    if-ne p0, v0, :cond_9

    .line 103
    const-string v0, "GEAR_FIFTH"

    return-object v0

    .line 105
    :cond_9
    const/16 v0, 0x200

    if-ne p0, v0, :cond_a

    .line 106
    const-string v0, "GEAR_SIXTH"

    return-object v0

    .line 108
    :cond_a
    const/16 v0, 0x400

    if-ne p0, v0, :cond_b

    .line 109
    const-string v0, "GEAR_SEVENTH"

    return-object v0

    .line 111
    :cond_b
    const/16 v0, 0x800

    if-ne p0, v0, :cond_c

    .line 112
    const-string v0, "GEAR_EIGHTH"

    return-object v0

    .line 114
    :cond_c
    const/16 v0, 0x1000

    if-ne p0, v0, :cond_d

    .line 115
    const-string v0, "GEAR_NINTH"

    return-object v0

    .line 117
    :cond_d
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "0x"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
