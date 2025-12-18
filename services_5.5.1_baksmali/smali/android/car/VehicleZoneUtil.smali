.class public final Landroid/car/VehicleZoneUtil;
.super Ljava/lang/Object;
.source "VehicleZoneUtil.java"


# annotations
.annotation runtime Landroid/annotation/SystemApi;
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 121
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getFirstZone(I)I
    .locals 2
    .param p0, "zones"    # I

    .line 69
    if-nez p0, :cond_0

    .line 70
    const/4 v0, 0x0

    return v0

    .line 72
    :cond_0
    add-int/lit8 v0, p0, -0x1

    and-int/2addr v0, p0

    .line 74
    .local v0, "xorFlag":I
    xor-int v1, p0, v0

    return v1
.end method

.method public static getNextZone(II)I
    .locals 3
    .param p0, "zones"    # I
    .param p1, "startingZone"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    .line 87
    add-int/lit8 v0, p1, -0x1

    and-int/2addr v0, p1

    if-nez v0, :cond_0

    if-eqz p1, :cond_0

    .line 94
    shl-int/lit8 v0, p1, 0x1

    .line 95
    .local v0, "mask":I
    add-int/lit8 v0, v0, -0x1

    .line 96
    not-int v0, v0

    .line 97
    and-int v1, p0, v0

    invoke-static {v1}, Landroid/car/VehicleZoneUtil;->getFirstZone(I)I

    move-result v1

    return v1

    .line 88
    .end local v0    # "mask":I
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Starting zone should represent only one bit flag: 0x"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 90
    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static getNumberOfZones(I)I
    .locals 2
    .param p0, "zones"    # I

    .line 55
    const/4 v0, 0x0

    .line 56
    .local v0, "numZones":I
    :goto_0
    if-eqz p0, :cond_0

    .line 57
    add-int/lit8 v1, p0, -0x1

    and-int/2addr p0, v1

    .line 58
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 60
    :cond_0
    return v0
.end method

.method public static listAllZones(I)[I
    .locals 6
    .param p0, "zones"    # I

    .line 105
    invoke-static {p0}, Landroid/car/VehicleZoneUtil;->getNumberOfZones(I)I

    move-result v0

    .line 106
    .local v0, "numberOfZones":I
    new-array v1, v0, [I

    .line 107
    .local v1, "list":[I
    if-nez v0, :cond_0

    .line 108
    return-object v1

    .line 111
    :cond_0
    const/4 v2, 0x0

    .line 112
    .local v2, "arrayIndex":I
    :goto_0
    if-eqz p0, :cond_1

    .line 113
    add-int/lit8 v3, p0, -0x1

    and-int/2addr v3, p0

    .line 114
    .local v3, "xorFlag":I
    xor-int v4, p0, v3

    .line 115
    .local v4, "zone":I
    add-int/lit8 v5, v2, 0x1

    .end local v2    # "arrayIndex":I
    .local v5, "arrayIndex":I
    aput v4, v1, v2

    .line 116
    move p0, v3

    .line 117
    .end local v3    # "xorFlag":I
    .end local v4    # "zone":I
    move v2, v5

    goto :goto_0

    .line 118
    .end local v5    # "arrayIndex":I
    .restart local v2    # "arrayIndex":I
    :cond_1
    return-object v1
.end method

.method public static zoneToIndex(II)I
    .locals 3
    .param p0, "zones"    # I
    .param p1, "zone"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    .line 37
    if-eqz p1, :cond_1

    and-int v0, p1, p0

    if-ne v0, p1, :cond_1

    add-int/lit8 v0, p1, -0x1

    and-int/2addr v0, p1

    if-nez v0, :cond_1

    .line 43
    const/4 v0, -0x1

    .line 44
    .local v0, "index":I
    :goto_0
    and-int v1, p1, p0

    if-eqz v1, :cond_0

    .line 45
    add-int/lit8 v0, v0, 0x1

    .line 46
    add-int/lit8 v1, p0, -0x1

    and-int/2addr p0, v1

    goto :goto_0

    .line 48
    :cond_0
    return v0

    .line 40
    .end local v0    # "index":I
    :cond_1
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Invalid zones 0x"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " or zone 0x"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 41
    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
