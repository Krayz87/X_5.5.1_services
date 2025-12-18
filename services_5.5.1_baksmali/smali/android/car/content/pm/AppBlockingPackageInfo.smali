.class public final Landroid/car/content/pm/AppBlockingPackageInfo;
.super Ljava/lang/Object;
.source "AppBlockingPackageInfo.java"

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation runtime Landroid/annotation/SystemApi;
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/car/content/pm/AppBlockingPackageInfo$ConstructorFlags;
    }
.end annotation


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Landroid/car/content/pm/AppBlockingPackageInfo;",
            ">;"
        }
    .end annotation
.end field

.field public static final FLAG_SYSTEM_APP:I = 0x1

.field public static final FLAG_WHOLE_ACTIVITY:I = 0x2


# instance fields
.field public final activities:[Ljava/lang/String;

.field public final flags:I

.field public final maxRevisionCode:I

.field public final minRevisionCode:I

.field public final packageName:Ljava/lang/String;

.field public final signatures:[Landroid/content/pm/Signature;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 124
    new-instance v0, Landroid/car/content/pm/AppBlockingPackageInfo$1;

    invoke-direct {v0}, Landroid/car/content/pm/AppBlockingPackageInfo$1;-><init>()V

    sput-object v0, Landroid/car/content/pm/AppBlockingPackageInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>(Landroid/os/Parcel;)V
    .locals 1
    .param p1, "in"    # Landroid/os/Parcel;

    .line 99
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 100
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Landroid/car/content/pm/AppBlockingPackageInfo;->packageName:Ljava/lang/String;

    .line 101
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/car/content/pm/AppBlockingPackageInfo;->flags:I

    .line 102
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/car/content/pm/AppBlockingPackageInfo;->minRevisionCode:I

    .line 103
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/car/content/pm/AppBlockingPackageInfo;->maxRevisionCode:I

    .line 104
    sget-object v0, Landroid/content/pm/Signature;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->createTypedArray(Landroid/os/Parcelable$Creator;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Landroid/content/pm/Signature;

    iput-object v0, p0, Landroid/car/content/pm/AppBlockingPackageInfo;->signatures:[Landroid/content/pm/Signature;

    .line 105
    invoke-virtual {p1}, Landroid/os/Parcel;->createStringArray()[Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Landroid/car/content/pm/AppBlockingPackageInfo;->activities:[Ljava/lang/String;

    .line 106
    invoke-virtual {p0}, Landroid/car/content/pm/AppBlockingPackageInfo;->verify()V

    .line 107
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;III[Landroid/content/pm/Signature;[Ljava/lang/String;)V
    .locals 2
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "minRevisionCode"    # I
    .param p3, "maxRevisionCode"    # I
    .param p4, "flags"    # I
    .param p5, "signatures"    # [Landroid/content/pm/Signature;
    .param p6, "activities"    # [Ljava/lang/String;

    .line 86
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 87
    if-eqz p1, :cond_0

    .line 90
    iput-object p1, p0, Landroid/car/content/pm/AppBlockingPackageInfo;->packageName:Ljava/lang/String;

    .line 91
    iput p4, p0, Landroid/car/content/pm/AppBlockingPackageInfo;->flags:I

    .line 92
    iput p2, p0, Landroid/car/content/pm/AppBlockingPackageInfo;->minRevisionCode:I

    .line 93
    iput p3, p0, Landroid/car/content/pm/AppBlockingPackageInfo;->maxRevisionCode:I

    .line 94
    iput-object p5, p0, Landroid/car/content/pm/AppBlockingPackageInfo;->signatures:[Landroid/content/pm/Signature;

    .line 95
    iput-object p6, p0, Landroid/car/content/pm/AppBlockingPackageInfo;->activities:[Ljava/lang/String;

    .line 96
    invoke-virtual {p0}, Landroid/car/content/pm/AppBlockingPackageInfo;->verify()V

    .line 97
    return-void

    .line 88
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string/jumbo v1, "packageName cannot be null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public describeContents()I
    .locals 1

    .line 111
    const/4 v0, 0x0

    return v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 5
    .param p1, "obj"    # Ljava/lang/Object;

    .line 177
    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    .line 178
    return v0

    .line 180
    :cond_0
    const/4 v1, 0x0

    if-nez p1, :cond_1

    .line 181
    return v1

    .line 183
    :cond_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_2

    .line 184
    return v1

    .line 186
    :cond_2
    move-object v2, p1

    check-cast v2, Landroid/car/content/pm/AppBlockingPackageInfo;

    .line 187
    .local v2, "other":Landroid/car/content/pm/AppBlockingPackageInfo;
    iget-object v3, p0, Landroid/car/content/pm/AppBlockingPackageInfo;->activities:[Ljava/lang/String;

    iget-object v4, v2, Landroid/car/content/pm/AppBlockingPackageInfo;->activities:[Ljava/lang/String;

    invoke-static {v3, v4}, Ljava/util/Arrays;->equals([Ljava/lang/Object;[Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3

    .line 188
    return v1

    .line 190
    :cond_3
    iget v3, p0, Landroid/car/content/pm/AppBlockingPackageInfo;->flags:I

    iget v4, v2, Landroid/car/content/pm/AppBlockingPackageInfo;->flags:I

    if-eq v3, v4, :cond_4

    .line 191
    return v1

    .line 193
    :cond_4
    iget v3, p0, Landroid/car/content/pm/AppBlockingPackageInfo;->maxRevisionCode:I

    iget v4, v2, Landroid/car/content/pm/AppBlockingPackageInfo;->maxRevisionCode:I

    if-eq v3, v4, :cond_5

    .line 194
    return v1

    .line 196
    :cond_5
    iget v3, p0, Landroid/car/content/pm/AppBlockingPackageInfo;->minRevisionCode:I

    iget v4, v2, Landroid/car/content/pm/AppBlockingPackageInfo;->minRevisionCode:I

    if-eq v3, v4, :cond_6

    .line 197
    return v1

    .line 199
    :cond_6
    iget-object v3, p0, Landroid/car/content/pm/AppBlockingPackageInfo;->packageName:Ljava/lang/String;

    if-nez v3, :cond_7

    .line 200
    iget-object v3, v2, Landroid/car/content/pm/AppBlockingPackageInfo;->packageName:Ljava/lang/String;

    if-eqz v3, :cond_8

    .line 201
    return v1

    .line 203
    :cond_7
    iget-object v4, v2, Landroid/car/content/pm/AppBlockingPackageInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_8

    .line 204
    return v1

    .line 206
    :cond_8
    iget-object v3, p0, Landroid/car/content/pm/AppBlockingPackageInfo;->signatures:[Landroid/content/pm/Signature;

    iget-object v4, v2, Landroid/car/content/pm/AppBlockingPackageInfo;->signatures:[Landroid/content/pm/Signature;

    invoke-static {v3, v4}, Ljava/util/Arrays;->equals([Ljava/lang/Object;[Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_9

    .line 207
    return v1

    .line 209
    :cond_9
    return v0
.end method

.method public hashCode()I
    .locals 4

    .line 164
    const/16 v0, 0x1f

    .line 165
    .local v0, "prime":I
    const/4 v1, 0x1

    .line 166
    .local v1, "result":I
    mul-int/lit8 v2, v1, 0x1f

    iget-object v3, p0, Landroid/car/content/pm/AppBlockingPackageInfo;->activities:[Ljava/lang/String;

    invoke-static {v3}, Ljava/util/Arrays;->hashCode([Ljava/lang/Object;)I

    move-result v3

    add-int/2addr v2, v3

    .line 167
    .end local v1    # "result":I
    .local v2, "result":I
    mul-int/lit8 v1, v2, 0x1f

    iget v3, p0, Landroid/car/content/pm/AppBlockingPackageInfo;->flags:I

    add-int/2addr v1, v3

    .line 168
    .end local v2    # "result":I
    .restart local v1    # "result":I
    mul-int/lit8 v2, v1, 0x1f

    iget v3, p0, Landroid/car/content/pm/AppBlockingPackageInfo;->maxRevisionCode:I

    add-int/2addr v2, v3

    .line 169
    .end local v1    # "result":I
    .restart local v2    # "result":I
    mul-int/lit8 v1, v2, 0x1f

    iget v3, p0, Landroid/car/content/pm/AppBlockingPackageInfo;->minRevisionCode:I

    add-int/2addr v1, v3

    .line 170
    .end local v2    # "result":I
    .restart local v1    # "result":I
    mul-int/lit8 v2, v1, 0x1f

    iget-object v3, p0, Landroid/car/content/pm/AppBlockingPackageInfo;->packageName:Ljava/lang/String;

    if-nez v3, :cond_0

    const/4 v3, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v3

    :goto_0
    add-int/2addr v2, v3

    .line 171
    .end local v1    # "result":I
    .restart local v2    # "result":I
    mul-int/lit8 v1, v2, 0x1f

    iget-object v3, p0, Landroid/car/content/pm/AppBlockingPackageInfo;->signatures:[Landroid/content/pm/Signature;

    invoke-static {v3}, Ljava/util/Arrays;->hashCode([Ljava/lang/Object;)I

    move-result v3

    add-int/2addr v1, v3

    .line 172
    .end local v2    # "result":I
    .restart local v1    # "result":I
    return v1
.end method

.method public isActivityCovered(Ljava/lang/String;)Z
    .locals 7
    .param p1, "className"    # Ljava/lang/String;

    .line 148
    iget v0, p0, Landroid/car/content/pm/AppBlockingPackageInfo;->flags:I

    and-int/lit8 v0, v0, 0x2

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 149
    return v1

    .line 151
    :cond_0
    iget-object v0, p0, Landroid/car/content/pm/AppBlockingPackageInfo;->activities:[Ljava/lang/String;

    const/4 v2, 0x0

    if-nez v0, :cond_1

    .line 152
    return v2

    .line 154
    :cond_1
    array-length v3, v0

    move v4, v2

    :goto_0
    if-ge v4, v3, :cond_3

    aget-object v5, v0, v4

    .line 155
    .local v5, "activityName":Ljava/lang/String;
    invoke-virtual {v5, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_2

    .line 156
    return v1

    .line 154
    .end local v5    # "activityName":Ljava/lang/String;
    :cond_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 159
    :cond_3
    return v2
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 214
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "AppBlockingPackageInfo [packageName="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/car/content/pm/AppBlockingPackageInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", flags="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Landroid/car/content/pm/AppBlockingPackageInfo;->flags:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", minRevisionCode="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Landroid/car/content/pm/AppBlockingPackageInfo;->minRevisionCode:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", maxRevisionCode="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Landroid/car/content/pm/AppBlockingPackageInfo;->maxRevisionCode:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", signatures="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/car/content/pm/AppBlockingPackageInfo;->signatures:[Landroid/content/pm/Signature;

    .line 216
    invoke-static {v1}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", activities="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/car/content/pm/AppBlockingPackageInfo;->activities:[Ljava/lang/String;

    .line 217
    invoke-static {v1}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 214
    return-object v0
.end method

.method public verify()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    .line 140
    iget-object v0, p0, Landroid/car/content/pm/AppBlockingPackageInfo;->signatures:[Landroid/content/pm/Signature;

    if-nez v0, :cond_1

    iget v0, p0, Landroid/car/content/pm/AppBlockingPackageInfo;->flags:I

    and-int/lit8 v0, v0, 0x1

    if-eqz v0, :cond_0

    goto :goto_0

    .line 141
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Only system package with FLAG_SYSTEM_APP can have null signatures"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 144
    :cond_1
    :goto_0
    return-void
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 2
    .param p1, "dest"    # Landroid/os/Parcel;
    .param p2, "flags"    # I

    .line 116
    iget-object v0, p0, Landroid/car/content/pm/AppBlockingPackageInfo;->packageName:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 117
    iget v0, p0, Landroid/car/content/pm/AppBlockingPackageInfo;->flags:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 118
    iget v0, p0, Landroid/car/content/pm/AppBlockingPackageInfo;->minRevisionCode:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 119
    iget v0, p0, Landroid/car/content/pm/AppBlockingPackageInfo;->maxRevisionCode:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 120
    iget-object v0, p0, Landroid/car/content/pm/AppBlockingPackageInfo;->signatures:[Landroid/content/pm/Signature;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeTypedArray([Landroid/os/Parcelable;I)V

    .line 121
    iget-object v0, p0, Landroid/car/content/pm/AppBlockingPackageInfo;->activities:[Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeStringArray([Ljava/lang/String;)V

    .line 122
    return-void
.end method
