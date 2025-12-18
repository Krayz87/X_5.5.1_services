.class public final Landroid/car/vms/VmsLayer;
.super Ljava/lang/Object;
.source "VmsLayer.java"

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation runtime Landroid/annotation/SystemApi;
.end annotation


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Landroid/car/vms/VmsLayer;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private mChannel:I

.field private mType:I

.field private mVersion:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 209
    new-instance v0, Landroid/car/vms/VmsLayer$1;

    invoke-direct {v0}, Landroid/car/vms/VmsLayer$1;-><init>()V

    sput-object v0, Landroid/car/vms/VmsLayer;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>(III)V
    .locals 0
    .param p1, "type"    # I
    .param p2, "channel"    # I
    .param p3, "version"    # I

    .line 99
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 100
    iput p1, p0, Landroid/car/vms/VmsLayer;->mType:I

    .line 101
    iput p2, p0, Landroid/car/vms/VmsLayer;->mChannel:I

    .line 102
    iput p3, p0, Landroid/car/vms/VmsLayer;->mVersion:I

    .line 105
    return-void
.end method

.method constructor <init>(Landroid/os/Parcel;)V
    .locals 3
    .param p1, "in"    # Landroid/os/Parcel;

    .line 193
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 197
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 198
    .local v0, "type":I
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 199
    .local v1, "channel":I
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 201
    .local v2, "version":I
    iput v0, p0, Landroid/car/vms/VmsLayer;->mType:I

    .line 202
    iput v1, p0, Landroid/car/vms/VmsLayer;->mChannel:I

    .line 203
    iput v2, p0, Landroid/car/vms/VmsLayer;->mVersion:I

    .line 206
    return-void
.end method

.method private __metadata()V
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 228
    return-void
.end method


# virtual methods
.method public describeContents()I
    .locals 1

    .line 188
    const/4 v0, 0x0

    return v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 5
    .param p1, "o"    # Ljava/lang/Object;

    .line 151
    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    .line 152
    :cond_0
    const/4 v1, 0x0

    if-eqz p1, :cond_3

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_1

    goto :goto_1

    .line 154
    :cond_1
    move-object v2, p1

    check-cast v2, Landroid/car/vms/VmsLayer;

    .line 156
    .local v2, "that":Landroid/car/vms/VmsLayer;
    iget v3, p0, Landroid/car/vms/VmsLayer;->mType:I

    iget v4, v2, Landroid/car/vms/VmsLayer;->mType:I

    if-ne v3, v4, :cond_2

    iget v3, p0, Landroid/car/vms/VmsLayer;->mChannel:I

    iget v4, v2, Landroid/car/vms/VmsLayer;->mChannel:I

    if-ne v3, v4, :cond_2

    iget v3, p0, Landroid/car/vms/VmsLayer;->mVersion:I

    iget v4, v2, Landroid/car/vms/VmsLayer;->mVersion:I

    if-ne v3, v4, :cond_2

    goto :goto_0

    :cond_2
    move v0, v1

    :goto_0
    return v0

    .line 152
    .end local v2    # "that":Landroid/car/vms/VmsLayer;
    :cond_3
    :goto_1
    return v1
.end method

.method public getChannel()I
    .locals 1

    .line 120
    iget v0, p0, Landroid/car/vms/VmsLayer;->mChannel:I

    return v0
.end method

.method public getSubtype()I
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 67
    iget v0, p0, Landroid/car/vms/VmsLayer;->mChannel:I

    return v0
.end method

.method public getType()I
    .locals 1

    .line 112
    iget v0, p0, Landroid/car/vms/VmsLayer;->mType:I

    return v0
.end method

.method public getVersion()I
    .locals 1

    .line 128
    iget v0, p0, Landroid/car/vms/VmsLayer;->mVersion:I

    return v0
.end method

.method public hashCode()I
    .locals 3

    .line 168
    const/4 v0, 0x1

    .line 169
    .local v0, "_hash":I
    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Landroid/car/vms/VmsLayer;->mType:I

    add-int/2addr v1, v2

    .line 170
    .end local v0    # "_hash":I
    .local v1, "_hash":I
    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Landroid/car/vms/VmsLayer;->mChannel:I

    add-int/2addr v0, v2

    .line 171
    .end local v1    # "_hash":I
    .restart local v0    # "_hash":I
    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Landroid/car/vms/VmsLayer;->mVersion:I

    add-int/2addr v1, v2

    .line 172
    .end local v0    # "_hash":I
    .restart local v1    # "_hash":I
    return v1
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 137
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "VmsLayer { type = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Landroid/car/vms/VmsLayer;->mType:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", channel = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Landroid/car/vms/VmsLayer;->mChannel:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", version = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Landroid/car/vms/VmsLayer;->mVersion:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " }"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 1
    .param p1, "dest"    # Landroid/os/Parcel;
    .param p2, "flags"    # I

    .line 181
    iget v0, p0, Landroid/car/vms/VmsLayer;->mType:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 182
    iget v0, p0, Landroid/car/vms/VmsLayer;->mChannel:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 183
    iget v0, p0, Landroid/car/vms/VmsLayer;->mVersion:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 184
    return-void
.end method
