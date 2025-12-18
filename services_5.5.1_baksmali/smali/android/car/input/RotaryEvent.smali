.class public final Landroid/car/input/RotaryEvent;
.super Ljava/lang/Object;
.source "RotaryEvent.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Landroid/car/input/RotaryEvent;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final mClockwise:Z

.field private final mInputType:I

.field private final mUptimeMillisForClicks:[J


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 241
    new-instance v0, Landroid/car/input/RotaryEvent$1;

    invoke-direct {v0}, Landroid/car/input/RotaryEvent$1;-><init>()V

    sput-object v0, Landroid/car/input/RotaryEvent;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>(IZ[J)V
    .locals 2
    .param p1, "inputType"    # I
    .param p2, "clockwise"    # Z
    .param p3, "uptimeMillisForClicks"    # [J

    .line 128
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 129
    iput p1, p0, Landroid/car/input/RotaryEvent;->mInputType:I

    .line 130
    const-class v0, Landroid/car/input/CarInputManager$InputTypeEnum;

    const/4 v1, 0x0

    invoke-static {v0, v1, p1}, Lcom/android/internal/util/AnnotationValidations;->validate(Ljava/lang/Class;Ljava/lang/annotation/Annotation;I)V

    .line 132
    iput-boolean p2, p0, Landroid/car/input/RotaryEvent;->mClockwise:Z

    .line 133
    iput-object p3, p0, Landroid/car/input/RotaryEvent;->mUptimeMillisForClicks:[J

    .line 134
    const-class v0, Landroid/annotation/NonNull;

    invoke-static {v0, v1, p3}, Lcom/android/internal/util/AnnotationValidations;->validate(Ljava/lang/Class;Landroid/annotation/NonNull;Ljava/lang/Object;)V

    .line 138
    return-void
.end method

.method constructor <init>(Landroid/os/Parcel;)V
    .locals 6
    .param p1, "in"    # Landroid/os/Parcel;

    .line 220
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 224
    invoke-virtual {p1}, Landroid/os/Parcel;->readByte()B

    move-result v0

    .line 225
    .local v0, "flg":B
    and-int/lit8 v1, v0, 0x2

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 226
    .local v1, "clockwise":Z
    :goto_0
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 227
    .local v2, "inputType":I
    invoke-virtual {p1}, Landroid/os/Parcel;->createLongArray()[J

    move-result-object v3

    .line 229
    .local v3, "uptimeMillisForClicks":[J
    iput v2, p0, Landroid/car/input/RotaryEvent;->mInputType:I

    .line 230
    const-class v4, Landroid/car/input/CarInputManager$InputTypeEnum;

    const/4 v5, 0x0

    invoke-static {v4, v5, v2}, Lcom/android/internal/util/AnnotationValidations;->validate(Ljava/lang/Class;Ljava/lang/annotation/Annotation;I)V

    .line 232
    iput-boolean v1, p0, Landroid/car/input/RotaryEvent;->mClockwise:Z

    .line 233
    iput-object v3, p0, Landroid/car/input/RotaryEvent;->mUptimeMillisForClicks:[J

    .line 234
    const-class v4, Landroid/annotation/NonNull;

    invoke-static {v4, v5, v3}, Lcom/android/internal/util/AnnotationValidations;->validate(Ljava/lang/Class;Landroid/annotation/NonNull;Ljava/lang/Object;)V

    .line 238
    return-void
.end method

.method private __metadata()V
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 260
    return-void
.end method


# virtual methods
.method public describeContents()I
    .locals 1

    .line 215
    const/4 v0, 0x0

    return v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 5
    .param p1, "o"    # Ljava/lang/Object;

    .line 176
    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    .line 177
    :cond_0
    const/4 v1, 0x0

    if-eqz p1, :cond_3

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_1

    goto :goto_1

    .line 179
    :cond_1
    move-object v2, p1

    check-cast v2, Landroid/car/input/RotaryEvent;

    .line 181
    .local v2, "that":Landroid/car/input/RotaryEvent;
    iget v3, p0, Landroid/car/input/RotaryEvent;->mInputType:I

    iget v4, v2, Landroid/car/input/RotaryEvent;->mInputType:I

    if-ne v3, v4, :cond_2

    iget-boolean v3, p0, Landroid/car/input/RotaryEvent;->mClockwise:Z

    iget-boolean v4, v2, Landroid/car/input/RotaryEvent;->mClockwise:Z

    if-ne v3, v4, :cond_2

    iget-object v3, p0, Landroid/car/input/RotaryEvent;->mUptimeMillisForClicks:[J

    iget-object v4, v2, Landroid/car/input/RotaryEvent;->mUptimeMillisForClicks:[J

    .line 184
    invoke-static {v3, v4}, Ljava/util/Arrays;->equals([J[J)Z

    move-result v3

    if-eqz v3, :cond_2

    goto :goto_0

    :cond_2
    move v0, v1

    .line 181
    :goto_0
    return v0

    .line 177
    .end local v2    # "that":Landroid/car/input/RotaryEvent;
    :cond_3
    :goto_1
    return v1
.end method

.method public getInputType()I
    .locals 1

    .line 146
    iget v0, p0, Landroid/car/input/RotaryEvent;->mInputType:I

    return v0
.end method

.method public getNumberOfClicks()I
    .locals 1

    .line 64
    iget-object v0, p0, Landroid/car/input/RotaryEvent;->mUptimeMillisForClicks:[J

    array-length v0, v0

    return v0
.end method

.method public getUptimeMillisForClick(I)J
    .locals 2
    .param p1, "clickIndex"    # I

    .line 77
    iget-object v0, p0, Landroid/car/input/RotaryEvent;->mUptimeMillisForClicks:[J

    aget-wide v0, v0, p1

    return-wide v0
.end method

.method public getUptimeMillisForClicks()[J
    .locals 1

    .line 166
    iget-object v0, p0, Landroid/car/input/RotaryEvent;->mUptimeMillisForClicks:[J

    return-object v0
.end method

.method public hashCode()I
    .locals 3

    .line 193
    const/4 v0, 0x1

    .line 194
    .local v0, "_hash":I
    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Landroid/car/input/RotaryEvent;->mInputType:I

    add-int/2addr v1, v2

    .line 195
    .end local v0    # "_hash":I
    .local v1, "_hash":I
    mul-int/lit8 v0, v1, 0x1f

    iget-boolean v2, p0, Landroid/car/input/RotaryEvent;->mClockwise:Z

    invoke-static {v2}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v2

    add-int/2addr v0, v2

    .line 196
    .end local v1    # "_hash":I
    .restart local v0    # "_hash":I
    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Landroid/car/input/RotaryEvent;->mUptimeMillisForClicks:[J

    invoke-static {v2}, Ljava/util/Arrays;->hashCode([J)I

    move-result v2

    add-int/2addr v1, v2

    .line 197
    .end local v0    # "_hash":I
    .restart local v1    # "_hash":I
    return v1
.end method

.method public isClockwise()Z
    .locals 1

    .line 154
    iget-boolean v0, p0, Landroid/car/input/RotaryEvent;->mClockwise:Z

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 82
    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v1, 0x80

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 83
    const-string v1, "RotaryEvent{"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 84
    const-string/jumbo v1, "mInputType:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Landroid/car/input/RotaryEvent;->mInputType:I

    .line 85
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 86
    const-string v1, ",mClockwise:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Landroid/car/input/RotaryEvent;->mClockwise:Z

    .line 87
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 88
    const-string v1, ",mUptimeMillisForClicks:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/car/input/RotaryEvent;->mUptimeMillisForClicks:[J

    .line 89
    invoke-static {v1}, Ljava/util/Arrays;->toString([J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 90
    const-string/jumbo v1, "}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 91
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 82
    return-object v0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 2
    .param p1, "dest"    # Landroid/os/Parcel;
    .param p2, "flags"    # I

    .line 206
    const/4 v0, 0x0

    .line 207
    .local v0, "flg":B
    iget-boolean v1, p0, Landroid/car/input/RotaryEvent;->mClockwise:Z

    if-eqz v1, :cond_0

    or-int/lit8 v1, v0, 0x2

    int-to-byte v0, v1

    .line 208
    :cond_0
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeByte(B)V

    .line 209
    iget v1, p0, Landroid/car/input/RotaryEvent;->mInputType:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 210
    iget-object v1, p0, Landroid/car/input/RotaryEvent;->mUptimeMillisForClicks:[J

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeLongArray([J)V

    .line 211
    return-void
.end method
