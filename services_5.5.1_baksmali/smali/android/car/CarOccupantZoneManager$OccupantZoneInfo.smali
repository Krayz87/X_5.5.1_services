.class public final Landroid/car/CarOccupantZoneManager$OccupantZoneInfo;
.super Ljava/lang/Object;
.source "CarOccupantZoneManager.java"

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/CarOccupantZoneManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "OccupantZoneInfo"
.end annotation


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Landroid/car/CarOccupantZoneManager$OccupantZoneInfo;",
            ">;"
        }
    .end annotation
.end field

.field public static final INVALID_ZONE_ID:I = -0x1


# instance fields
.field public final occupantType:I

.field public final seat:I

.field public zoneId:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 197
    new-instance v0, Landroid/car/CarOccupantZoneManager$OccupantZoneInfo$1;

    invoke-direct {v0}, Landroid/car/CarOccupantZoneManager$OccupantZoneInfo$1;-><init>()V

    sput-object v0, Landroid/car/CarOccupantZoneManager$OccupantZoneInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>(III)V
    .locals 0
    .param p1, "zoneId"    # I
    .param p2, "occupantType"    # I
    .param p3, "seat"    # I

    .line 150
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 151
    iput p1, p0, Landroid/car/CarOccupantZoneManager$OccupantZoneInfo;->zoneId:I

    .line 152
    iput p2, p0, Landroid/car/CarOccupantZoneManager$OccupantZoneInfo;->occupantType:I

    .line 153
    iput p3, p0, Landroid/car/CarOccupantZoneManager$OccupantZoneInfo;->seat:I

    .line 154
    return-void
.end method

.method public constructor <init>(Landroid/os/Parcel;)V
    .locals 1
    .param p1, "in"    # Landroid/os/Parcel;

    .line 157
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 158
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/car/CarOccupantZoneManager$OccupantZoneInfo;->zoneId:I

    .line 159
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/car/CarOccupantZoneManager$OccupantZoneInfo;->occupantType:I

    .line 160
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/car/CarOccupantZoneManager$OccupantZoneInfo;->seat:I

    .line 161
    return-void
.end method


# virtual methods
.method public describeContents()I
    .locals 1

    .line 165
    const/4 v0, 0x0

    return v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 5
    .param p1, "other"    # Ljava/lang/Object;

    .line 177
    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    .line 178
    return v0

    .line 180
    :cond_0
    instance-of v1, p1, Landroid/car/CarOccupantZoneManager$OccupantZoneInfo;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    .line 181
    return v2

    .line 183
    :cond_1
    move-object v1, p1

    check-cast v1, Landroid/car/CarOccupantZoneManager$OccupantZoneInfo;

    .line 184
    .local v1, "that":Landroid/car/CarOccupantZoneManager$OccupantZoneInfo;
    iget v3, p0, Landroid/car/CarOccupantZoneManager$OccupantZoneInfo;->zoneId:I

    iget v4, v1, Landroid/car/CarOccupantZoneManager$OccupantZoneInfo;->zoneId:I

    if-ne v3, v4, :cond_2

    iget v3, p0, Landroid/car/CarOccupantZoneManager$OccupantZoneInfo;->occupantType:I

    iget v4, v1, Landroid/car/CarOccupantZoneManager$OccupantZoneInfo;->occupantType:I

    if-ne v3, v4, :cond_2

    iget v3, p0, Landroid/car/CarOccupantZoneManager$OccupantZoneInfo;->seat:I

    iget v4, v1, Landroid/car/CarOccupantZoneManager$OccupantZoneInfo;->seat:I

    if-ne v3, v4, :cond_2

    goto :goto_0

    :cond_2
    move v0, v2

    :goto_0
    return v0
.end method

.method public hashCode()I
    .locals 3

    .line 190
    const/16 v0, 0x17

    .line 191
    .local v0, "hash":I
    mul-int/lit8 v1, v0, 0x11

    iget v2, p0, Landroid/car/CarOccupantZoneManager$OccupantZoneInfo;->zoneId:I

    add-int/2addr v1, v2

    .line 192
    .end local v0    # "hash":I
    .local v1, "hash":I
    mul-int/lit8 v0, v1, 0x11

    iget v2, p0, Landroid/car/CarOccupantZoneManager$OccupantZoneInfo;->occupantType:I

    add-int/2addr v0, v2

    .line 193
    .end local v1    # "hash":I
    .restart local v0    # "hash":I
    mul-int/lit8 v1, v0, 0x11

    iget v2, p0, Landroid/car/CarOccupantZoneManager$OccupantZoneInfo;->seat:I

    add-int/2addr v1, v2

    .line 194
    .end local v0    # "hash":I
    .restart local v1    # "hash":I
    return v1
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 210
    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v1, 0x40

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 211
    .local v0, "b":Ljava/lang/StringBuilder;
    const-string v1, "OccupantZoneInfo{zoneId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 212
    iget v1, p0, Landroid/car/CarOccupantZoneManager$OccupantZoneInfo;->zoneId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 213
    const-string v1, " type="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 214
    iget v1, p0, Landroid/car/CarOccupantZoneManager$OccupantZoneInfo;->occupantType:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 215
    const-string v1, " seat="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 216
    iget v1, p0, Landroid/car/CarOccupantZoneManager$OccupantZoneInfo;->seat:I

    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 217
    const-string/jumbo v1, "}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 218
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 1
    .param p1, "dest"    # Landroid/os/Parcel;
    .param p2, "flags"    # I

    .line 170
    iget v0, p0, Landroid/car/CarOccupantZoneManager$OccupantZoneInfo;->zoneId:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 171
    iget v0, p0, Landroid/car/CarOccupantZoneManager$OccupantZoneInfo;->occupantType:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 172
    iget v0, p0, Landroid/car/CarOccupantZoneManager$OccupantZoneInfo;->seat:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 173
    return-void
.end method
