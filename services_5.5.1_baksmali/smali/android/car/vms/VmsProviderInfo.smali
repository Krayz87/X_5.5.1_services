.class public Landroid/car/vms/VmsProviderInfo;
.super Ljava/lang/Object;
.source "VmsProviderInfo.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Landroid/car/vms/VmsProviderInfo;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final mDescription:[B


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 125
    new-instance v0, Landroid/car/vms/VmsProviderInfo$1;

    invoke-direct {v0}, Landroid/car/vms/VmsProviderInfo$1;-><init>()V

    sput-object v0, Landroid/car/vms/VmsProviderInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method protected constructor <init>(Landroid/os/Parcel;)V
    .locals 2
    .param p1, "in"    # Landroid/os/Parcel;

    .line 112
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 116
    invoke-virtual {p1}, Landroid/os/Parcel;->readByte()B

    move-result v0

    .line 117
    .local v0, "flg":B
    and-int/lit8 v1, v0, 0x1

    if-nez v1, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v1

    .line 119
    .local v1, "description":[B
    :goto_0
    iput-object v1, p0, Landroid/car/vms/VmsProviderInfo;->mDescription:[B

    .line 122
    return-void
.end method

.method public constructor <init>([B)V
    .locals 0
    .param p1, "description"    # [B

    .line 55
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 56
    iput-object p1, p0, Landroid/car/vms/VmsProviderInfo;->mDescription:[B

    .line 59
    return-void
.end method

.method private __metadata()V
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 144
    return-void
.end method


# virtual methods
.method public describeContents()I
    .locals 1

    .line 107
    const/4 v0, 0x0

    return v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 3
    .param p1, "o"    # Ljava/lang/Object;

    .line 73
    if-ne p0, p1, :cond_0

    const/4 v0, 0x1

    return v0

    .line 74
    :cond_0
    if-eqz p1, :cond_2

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    if-eq v0, v1, :cond_1

    goto :goto_0

    .line 76
    :cond_1
    move-object v0, p1

    check-cast v0, Landroid/car/vms/VmsProviderInfo;

    .line 78
    .local v0, "that":Landroid/car/vms/VmsProviderInfo;
    iget-object v1, p0, Landroid/car/vms/VmsProviderInfo;->mDescription:[B

    iget-object v2, v0, Landroid/car/vms/VmsProviderInfo;->mDescription:[B

    .line 79
    invoke-static {v1, v2}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v1

    .line 78
    return v1

    .line 74
    .end local v0    # "that":Landroid/car/vms/VmsProviderInfo;
    :cond_2
    :goto_0
    const/4 v0, 0x0

    return v0
.end method

.method public getDescription()[B
    .locals 1

    .line 63
    iget-object v0, p0, Landroid/car/vms/VmsProviderInfo;->mDescription:[B

    return-object v0
.end method

.method public hashCode()I
    .locals 3

    .line 88
    const/4 v0, 0x1

    .line 89
    .local v0, "_hash":I
    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Landroid/car/vms/VmsProviderInfo;->mDescription:[B

    invoke-static {v2}, Ljava/util/Arrays;->hashCode([B)I

    move-result v2

    add-int/2addr v1, v2

    .line 90
    .end local v0    # "_hash":I
    .local v1, "_hash":I
    return v1
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 2
    .param p1, "dest"    # Landroid/os/Parcel;
    .param p2, "flags"    # I

    .line 99
    const/4 v0, 0x0

    .line 100
    .local v0, "flg":B
    iget-object v1, p0, Landroid/car/vms/VmsProviderInfo;->mDescription:[B

    if-eqz v1, :cond_0

    or-int/lit8 v1, v0, 0x1

    int-to-byte v0, v1

    .line 101
    :cond_0
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeByte(B)V

    .line 102
    iget-object v1, p0, Landroid/car/vms/VmsProviderInfo;->mDescription:[B

    if-eqz v1, :cond_1

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 103
    :cond_1
    return-void
.end method
