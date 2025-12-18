.class public final Landroid/car/hardware/CarPropertyConfig;
.super Ljava/lang/Object;
.source "CarPropertyConfig.java"

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/car/hardware/CarPropertyConfig$Builder;,
        Landroid/car/hardware/CarPropertyConfig$AreaConfig;,
        Landroid/car/hardware/CarPropertyConfig$VehiclePropertyChangeModeType;,
        Landroid/car/hardware/CarPropertyConfig$VehiclePropertyAccessType;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable;"
    }
.end annotation


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Landroid/car/hardware/CarPropertyConfig;",
            ">;"
        }
    .end annotation
.end field

.field public static final VEHICLE_PROPERTY_ACCESS_NONE:I = 0x0

.field public static final VEHICLE_PROPERTY_ACCESS_READ:I = 0x1

.field public static final VEHICLE_PROPERTY_ACCESS_READ_WRITE:I = 0x3

.field public static final VEHICLE_PROPERTY_ACCESS_WRITE:I = 0x2

.field public static final VEHICLE_PROPERTY_CHANGE_MODE_CONTINUOUS:I = 0x2

.field public static final VEHICLE_PROPERTY_CHANGE_MODE_ONCHANGE:I = 0x1

.field public static final VEHICLE_PROPERTY_CHANGE_MODE_STATIC:I


# instance fields
.field private final mAccess:I

.field private final mAreaType:I

.field private final mChangeMode:I

.field private final mConfigArray:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final mConfigString:Ljava/lang/String;

.field private final mMaxSampleRate:F

.field private final mMinSampleRate:F

.field private final mPropertyId:I

.field private final mSupportedAreas:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Landroid/car/hardware/CarPropertyConfig$AreaConfig<",
            "TT;>;>;"
        }
    .end annotation
.end field

.field private final mType:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "TT;>;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 392
    new-instance v0, Landroid/car/hardware/CarPropertyConfig$1;

    invoke-direct {v0}, Landroid/car/hardware/CarPropertyConfig$1;-><init>()V

    sput-object v0, Landroid/car/hardware/CarPropertyConfig;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor <init>(IIILjava/util/ArrayList;Ljava/lang/String;FFILandroid/util/SparseArray;Ljava/lang/Class;)V
    .locals 0
    .param p1, "access"    # I
    .param p2, "areaType"    # I
    .param p3, "changeMode"    # I
    .param p5, "configString"    # Ljava/lang/String;
    .param p6, "maxSampleRate"    # F
    .param p7, "minSampleRate"    # F
    .param p8, "propertyId"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(III",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;",
            "Ljava/lang/String;",
            "FFI",
            "Landroid/util/SparseArray<",
            "Landroid/car/hardware/CarPropertyConfig$AreaConfig<",
            "TT;>;>;",
            "Ljava/lang/Class<",
            "TT;>;)V"
        }
    .end annotation

    .line 60
    .local p0, "this":Landroid/car/hardware/CarPropertyConfig;, "Landroid/car/hardware/CarPropertyConfig<TT;>;"
    .local p4, "configArray":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    .local p9, "supportedAreas":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Landroid/car/hardware/CarPropertyConfig$AreaConfig<TT;>;>;"
    .local p10, "type":Ljava/lang/Class;, "Ljava/lang/Class<TT;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 61
    iput p1, p0, Landroid/car/hardware/CarPropertyConfig;->mAccess:I

    .line 62
    iput p2, p0, Landroid/car/hardware/CarPropertyConfig;->mAreaType:I

    .line 63
    iput p3, p0, Landroid/car/hardware/CarPropertyConfig;->mChangeMode:I

    .line 64
    iput-object p4, p0, Landroid/car/hardware/CarPropertyConfig;->mConfigArray:Ljava/util/ArrayList;

    .line 65
    iput-object p5, p0, Landroid/car/hardware/CarPropertyConfig;->mConfigString:Ljava/lang/String;

    .line 66
    iput p6, p0, Landroid/car/hardware/CarPropertyConfig;->mMaxSampleRate:F

    .line 67
    iput p7, p0, Landroid/car/hardware/CarPropertyConfig;->mMinSampleRate:F

    .line 68
    iput p8, p0, Landroid/car/hardware/CarPropertyConfig;->mPropertyId:I

    .line 69
    iput-object p9, p0, Landroid/car/hardware/CarPropertyConfig;->mSupportedAreas:Landroid/util/SparseArray;

    .line 70
    iput-object p10, p0, Landroid/car/hardware/CarPropertyConfig;->mType:Ljava/lang/Class;

    .line 71
    return-void
.end method

.method synthetic constructor <init>(IIILjava/util/ArrayList;Ljava/lang/String;FFILandroid/util/SparseArray;Ljava/lang/Class;Landroid/car/hardware/CarPropertyConfig$1;)V
    .locals 0
    .param p1, "x0"    # I
    .param p2, "x1"    # I
    .param p3, "x2"    # I
    .param p4, "x3"    # Ljava/util/ArrayList;
    .param p5, "x4"    # Ljava/lang/String;
    .param p6, "x5"    # F
    .param p7, "x6"    # F
    .param p8, "x7"    # I
    .param p9, "x8"    # Landroid/util/SparseArray;
    .param p10, "x9"    # Ljava/lang/Class;
    .param p11, "x10"    # Landroid/car/hardware/CarPropertyConfig$1;

    .line 45
    .local p0, "this":Landroid/car/hardware/CarPropertyConfig;, "Landroid/car/hardware/CarPropertyConfig<TT;>;"
    invoke-direct/range {p0 .. p10}, Landroid/car/hardware/CarPropertyConfig;-><init>(IIILjava/util/ArrayList;Ljava/lang/String;FFILandroid/util/SparseArray;Ljava/lang/Class;)V

    return-void
.end method

.method private constructor <init>(Landroid/os/Parcel;)V
    .locals 7
    .param p1, "in"    # Landroid/os/Parcel;

    .line 364
    .local p0, "this":Landroid/car/hardware/CarPropertyConfig;, "Landroid/car/hardware/CarPropertyConfig<TT;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 365
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/car/hardware/CarPropertyConfig;->mAccess:I

    .line 366
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/car/hardware/CarPropertyConfig;->mAreaType:I

    .line 367
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/car/hardware/CarPropertyConfig;->mChangeMode:I

    .line 368
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 369
    .local v0, "configArraySize":I
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v1, p0, Landroid/car/hardware/CarPropertyConfig;->mConfigArray:Ljava/util/ArrayList;

    .line 370
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    if-ge v1, v0, :cond_0

    .line 371
    iget-object v2, p0, Landroid/car/hardware/CarPropertyConfig;->mConfigArray:Ljava/util/ArrayList;

    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 370
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 373
    .end local v1    # "i":I
    :cond_0
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Landroid/car/hardware/CarPropertyConfig;->mConfigString:Ljava/lang/String;

    .line 374
    invoke-virtual {p1}, Landroid/os/Parcel;->readFloat()F

    move-result v1

    iput v1, p0, Landroid/car/hardware/CarPropertyConfig;->mMaxSampleRate:F

    .line 375
    invoke-virtual {p1}, Landroid/os/Parcel;->readFloat()F

    move-result v1

    iput v1, p0, Landroid/car/hardware/CarPropertyConfig;->mMinSampleRate:F

    .line 376
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    iput v1, p0, Landroid/car/hardware/CarPropertyConfig;->mPropertyId:I

    .line 377
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 378
    .local v1, "areaSize":I
    new-instance v2, Landroid/util/SparseArray;

    invoke-direct {v2, v1}, Landroid/util/SparseArray;-><init>(I)V

    iput-object v2, p0, Landroid/car/hardware/CarPropertyConfig;->mSupportedAreas:Landroid/util/SparseArray;

    .line 379
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_1
    if-ge v2, v1, :cond_1

    .line 380
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 381
    .local v3, "areaId":I
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v4

    invoke-virtual {p1, v4}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;)Landroid/os/Parcelable;

    move-result-object v4

    check-cast v4, Landroid/car/hardware/CarPropertyConfig$AreaConfig;

    .line 382
    .local v4, "area":Landroid/car/hardware/CarPropertyConfig$AreaConfig;, "Landroid/car/hardware/CarPropertyConfig$AreaConfig<TT;>;"
    iget-object v5, p0, Landroid/car/hardware/CarPropertyConfig;->mSupportedAreas:Landroid/util/SparseArray;

    invoke-virtual {v5, v3, v4}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 379
    .end local v3    # "areaId":I
    .end local v4    # "area":Landroid/car/hardware/CarPropertyConfig$AreaConfig;, "Landroid/car/hardware/CarPropertyConfig$AreaConfig<TT;>;"
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 384
    .end local v2    # "i":I
    :cond_1
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 386
    .local v2, "className":Ljava/lang/String;
    :try_start_0
    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    iput-object v3, p0, Landroid/car/hardware/CarPropertyConfig;->mType:Ljava/lang/Class;
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    .line 389
    nop

    .line 390
    return-void

    .line 387
    :catch_0
    move-exception v3

    .line 388
    .local v3, "e":Ljava/lang/ClassNotFoundException;
    new-instance v4, Ljava/lang/IllegalArgumentException;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Class not found: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v4
.end method

.method synthetic constructor <init>(Landroid/os/Parcel;Landroid/car/hardware/CarPropertyConfig$1;)V
    .locals 0
    .param p1, "x0"    # Landroid/os/Parcel;
    .param p2, "x1"    # Landroid/car/hardware/CarPropertyConfig$1;

    .line 45
    .local p0, "this":Landroid/car/hardware/CarPropertyConfig;, "Landroid/car/hardware/CarPropertyConfig<TT;>;"
    invoke-direct {p0, p1}, Landroid/car/hardware/CarPropertyConfig;-><init>(Landroid/os/Parcel;)V

    return-void
.end method

.method public static newBuilder(Ljava/lang/Class;II)Landroid/car/hardware/CarPropertyConfig$Builder;
    .locals 7
    .param p1, "propertyId"    # I
    .param p2, "areaType"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;II)",
            "Landroid/car/hardware/CarPropertyConfig$Builder<",
            "TT;>;"
        }
    .end annotation

    .line 506
    .local p0, "type":Ljava/lang/Class;, "Ljava/lang/Class<TT;>;"
    new-instance v6, Landroid/car/hardware/CarPropertyConfig$Builder;

    const/4 v1, 0x0

    const/4 v5, 0x0

    move-object v0, v6

    move v2, p2

    move v3, p1

    move-object v4, p0

    invoke-direct/range {v0 .. v5}, Landroid/car/hardware/CarPropertyConfig$Builder;-><init>(IIILjava/lang/Class;Landroid/car/hardware/CarPropertyConfig$1;)V

    return-object v6
.end method

.method public static newBuilder(Ljava/lang/Class;III)Landroid/car/hardware/CarPropertyConfig$Builder;
    .locals 7
    .param p1, "propertyId"    # I
    .param p2, "areaType"    # I
    .param p3, "areaCapacity"    # I
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;III)",
            "Landroid/car/hardware/CarPropertyConfig$Builder<",
            "TT;>;"
        }
    .end annotation

    .line 495
    .local p0, "type":Ljava/lang/Class;, "Ljava/lang/Class<TT;>;"
    new-instance v6, Landroid/car/hardware/CarPropertyConfig$Builder;

    const/4 v5, 0x0

    move-object v0, v6

    move v1, p3

    move v2, p2

    move v3, p1

    move-object v4, p0

    invoke-direct/range {v0 .. v5}, Landroid/car/hardware/CarPropertyConfig$Builder;-><init>(IIILjava/lang/Class;Landroid/car/hardware/CarPropertyConfig$1;)V

    return-object v6
.end method


# virtual methods
.method public describeContents()I
    .locals 1

    .line 338
    .local p0, "this":Landroid/car/hardware/CarPropertyConfig;, "Landroid/car/hardware/CarPropertyConfig<TT;>;"
    const/4 v0, 0x0

    return v0
.end method

.method public getAccess()I
    .locals 1

    .line 121
    .local p0, "this":Landroid/car/hardware/CarPropertyConfig;, "Landroid/car/hardware/CarPropertyConfig<TT;>;"
    iget v0, p0, Landroid/car/hardware/CarPropertyConfig;->mAccess:I

    return v0
.end method

.method public getAreaCount()I
    .locals 1

    .line 240
    .local p0, "this":Landroid/car/hardware/CarPropertyConfig;, "Landroid/car/hardware/CarPropertyConfig<TT;>;"
    iget-object v0, p0, Landroid/car/hardware/CarPropertyConfig;->mSupportedAreas:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v0

    return v0
.end method

.method public getAreaIds()[I
    .locals 3

    .line 264
    .local p0, "this":Landroid/car/hardware/CarPropertyConfig;, "Landroid/car/hardware/CarPropertyConfig<TT;>;"
    iget-object v0, p0, Landroid/car/hardware/CarPropertyConfig;->mSupportedAreas:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v0

    new-array v0, v0, [I

    .line 265
    .local v0, "areaIds":[I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    array-length v2, v0

    if-ge v1, v2, :cond_0

    .line 266
    iget-object v2, p0, Landroid/car/hardware/CarPropertyConfig;->mSupportedAreas:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v2

    aput v2, v0, v1

    .line 265
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 268
    .end local v1    # "i":I
    :cond_0
    return-object v0
.end method

.method public getAreaType()I
    .locals 1

    .line 139
    .local p0, "this":Landroid/car/hardware/CarPropertyConfig;, "Landroid/car/hardware/CarPropertyConfig<TT;>;"
    iget v0, p0, Landroid/car/hardware/CarPropertyConfig;->mAreaType:I

    return v0
.end method

.method public getChangeMode()I
    .locals 1

    .line 155
    .local p0, "this":Landroid/car/hardware/CarPropertyConfig;, "Landroid/car/hardware/CarPropertyConfig<TT;>;"
    iget v0, p0, Landroid/car/hardware/CarPropertyConfig;->mChangeMode:I

    return v0
.end method

.method public getConfigArray()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 165
    .local p0, "this":Landroid/car/hardware/CarPropertyConfig;, "Landroid/car/hardware/CarPropertyConfig<TT;>;"
    iget-object v0, p0, Landroid/car/hardware/CarPropertyConfig;->mConfigArray:Ljava/util/ArrayList;

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public getConfigString()Ljava/lang/String;
    .locals 1

    .line 175
    .local p0, "this":Landroid/car/hardware/CarPropertyConfig;, "Landroid/car/hardware/CarPropertyConfig<TT;>;"
    iget-object v0, p0, Landroid/car/hardware/CarPropertyConfig;->mConfigString:Ljava/lang/String;

    return-object v0
.end method

.method public getFirstAndOnlyAreaId()I
    .locals 3

    .line 277
    .local p0, "this":Landroid/car/hardware/CarPropertyConfig;, "Landroid/car/hardware/CarPropertyConfig<TT;>;"
    iget-object v0, p0, Landroid/car/hardware/CarPropertyConfig;->mSupportedAreas:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 281
    iget-object v0, p0, Landroid/car/hardware/CarPropertyConfig;->mSupportedAreas:Landroid/util/SparseArray;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v0

    return v0

    .line 278
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Expected one and only area in this property. Prop: 0x"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Landroid/car/hardware/CarPropertyConfig;->mPropertyId:I

    .line 279
    invoke-static {v2}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getMaxSampleRate()F
    .locals 1

    .line 184
    .local p0, "this":Landroid/car/hardware/CarPropertyConfig;, "Landroid/car/hardware/CarPropertyConfig<TT;>;"
    iget v0, p0, Landroid/car/hardware/CarPropertyConfig;->mMaxSampleRate:F

    return v0
.end method

.method public getMaxValue()Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 332
    .local p0, "this":Landroid/car/hardware/CarPropertyConfig;, "Landroid/car/hardware/CarPropertyConfig<TT;>;"
    iget-object v0, p0, Landroid/car/hardware/CarPropertyConfig;->mSupportedAreas:Landroid/util/SparseArray;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/car/hardware/CarPropertyConfig$AreaConfig;

    .line 333
    .local v0, "area":Landroid/car/hardware/CarPropertyConfig$AreaConfig;, "Landroid/car/hardware/CarPropertyConfig$AreaConfig<TT;>;"
    if-nez v0, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Landroid/car/hardware/CarPropertyConfig$AreaConfig;->getMaxValue()Ljava/lang/Object;

    move-result-object v1

    :goto_0
    return-object v1
.end method

.method public getMaxValue(I)Ljava/lang/Object;
    .locals 2
    .param p1, "areaId"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TT;"
        }
    .end annotation

    .line 312
    .local p0, "this":Landroid/car/hardware/CarPropertyConfig;, "Landroid/car/hardware/CarPropertyConfig<TT;>;"
    iget-object v0, p0, Landroid/car/hardware/CarPropertyConfig;->mSupportedAreas:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/car/hardware/CarPropertyConfig$AreaConfig;

    .line 313
    .local v0, "area":Landroid/car/hardware/CarPropertyConfig$AreaConfig;, "Landroid/car/hardware/CarPropertyConfig$AreaConfig<TT;>;"
    if-nez v0, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Landroid/car/hardware/CarPropertyConfig$AreaConfig;->getMaxValue()Ljava/lang/Object;

    move-result-object v1

    :goto_0
    return-object v1
.end method

.method public getMinSampleRate()F
    .locals 1

    .line 193
    .local p0, "this":Landroid/car/hardware/CarPropertyConfig;, "Landroid/car/hardware/CarPropertyConfig<TT;>;"
    iget v0, p0, Landroid/car/hardware/CarPropertyConfig;->mMinSampleRate:F

    return v0
.end method

.method public getMinValue()Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 322
    .local p0, "this":Landroid/car/hardware/CarPropertyConfig;, "Landroid/car/hardware/CarPropertyConfig<TT;>;"
    iget-object v0, p0, Landroid/car/hardware/CarPropertyConfig;->mSupportedAreas:Landroid/util/SparseArray;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/car/hardware/CarPropertyConfig$AreaConfig;

    .line 323
    .local v0, "area":Landroid/car/hardware/CarPropertyConfig$AreaConfig;, "Landroid/car/hardware/CarPropertyConfig$AreaConfig<TT;>;"
    if-nez v0, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Landroid/car/hardware/CarPropertyConfig$AreaConfig;->getMinValue()Ljava/lang/Object;

    move-result-object v1

    :goto_0
    return-object v1
.end method

.method public getMinValue(I)Ljava/lang/Object;
    .locals 2
    .param p1, "areaId"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TT;"
        }
    .end annotation

    .line 301
    .local p0, "this":Landroid/car/hardware/CarPropertyConfig;, "Landroid/car/hardware/CarPropertyConfig<TT;>;"
    iget-object v0, p0, Landroid/car/hardware/CarPropertyConfig;->mSupportedAreas:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/car/hardware/CarPropertyConfig$AreaConfig;

    .line 302
    .local v0, "area":Landroid/car/hardware/CarPropertyConfig$AreaConfig;, "Landroid/car/hardware/CarPropertyConfig$AreaConfig<TT;>;"
    if-nez v0, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Landroid/car/hardware/CarPropertyConfig$AreaConfig;->getMinValue()Ljava/lang/Object;

    move-result-object v1

    :goto_0
    return-object v1
.end method

.method public getPropertyId()I
    .locals 1

    .line 200
    .local p0, "this":Landroid/car/hardware/CarPropertyConfig;, "Landroid/car/hardware/CarPropertyConfig<TT;>;"
    iget v0, p0, Landroid/car/hardware/CarPropertyConfig;->mPropertyId:I

    return v0
.end method

.method public getPropertyType()Ljava/lang/Class;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Class<",
            "TT;>;"
        }
    .end annotation

    .line 223
    .local p0, "this":Landroid/car/hardware/CarPropertyConfig;, "Landroid/car/hardware/CarPropertyConfig<TT;>;"
    iget-object v0, p0, Landroid/car/hardware/CarPropertyConfig;->mType:Ljava/lang/Class;

    return-object v0
.end method

.method public hasArea(I)Z
    .locals 1
    .param p1, "areaId"    # I

    .line 291
    .local p0, "this":Landroid/car/hardware/CarPropertyConfig;, "Landroid/car/hardware/CarPropertyConfig<TT;>;"
    iget-object v0, p0, Landroid/car/hardware/CarPropertyConfig;->mSupportedAreas:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->indexOfKey(I)I

    move-result v0

    if-ltz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isGlobalProperty()Z
    .locals 1

    .line 231
    .local p0, "this":Landroid/car/hardware/CarPropertyConfig;, "Landroid/car/hardware/CarPropertyConfig<TT;>;"
    iget v0, p0, Landroid/car/hardware/CarPropertyConfig;->mAreaType:I

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 407
    .local p0, "this":Landroid/car/hardware/CarPropertyConfig;, "Landroid/car/hardware/CarPropertyConfig<TT;>;"
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "CarPropertyConfig{mPropertyId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Landroid/car/hardware/CarPropertyConfig;->mPropertyId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mAccess="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Landroid/car/hardware/CarPropertyConfig;->mAccess:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mAreaType="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Landroid/car/hardware/CarPropertyConfig;->mAreaType:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mChangeMode="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Landroid/car/hardware/CarPropertyConfig;->mChangeMode:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mConfigArray="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/car/hardware/CarPropertyConfig;->mConfigArray:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mConfigString="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/car/hardware/CarPropertyConfig;->mConfigString:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mMaxSampleRate="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Landroid/car/hardware/CarPropertyConfig;->mMaxSampleRate:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, ", mMinSampleRate="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Landroid/car/hardware/CarPropertyConfig;->mMinSampleRate:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, ", mSupportedAreas="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/car/hardware/CarPropertyConfig;->mSupportedAreas:Landroid/util/SparseArray;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mType="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/car/hardware/CarPropertyConfig;->mType:Ljava/lang/Class;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 2
    .param p1, "dest"    # Landroid/os/Parcel;
    .param p2, "flags"    # I

    .line 344
    .local p0, "this":Landroid/car/hardware/CarPropertyConfig;, "Landroid/car/hardware/CarPropertyConfig<TT;>;"
    iget v0, p0, Landroid/car/hardware/CarPropertyConfig;->mAccess:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 345
    iget v0, p0, Landroid/car/hardware/CarPropertyConfig;->mAreaType:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 346
    iget v0, p0, Landroid/car/hardware/CarPropertyConfig;->mChangeMode:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 347
    iget-object v0, p0, Landroid/car/hardware/CarPropertyConfig;->mConfigArray:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 348
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget-object v1, p0, Landroid/car/hardware/CarPropertyConfig;->mConfigArray:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 349
    iget-object v1, p0, Landroid/car/hardware/CarPropertyConfig;->mConfigArray:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 348
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 351
    .end local v0    # "i":I
    :cond_0
    iget-object v0, p0, Landroid/car/hardware/CarPropertyConfig;->mConfigString:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 352
    iget v0, p0, Landroid/car/hardware/CarPropertyConfig;->mMaxSampleRate:F

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeFloat(F)V

    .line 353
    iget v0, p0, Landroid/car/hardware/CarPropertyConfig;->mMinSampleRate:F

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeFloat(F)V

    .line 354
    iget v0, p0, Landroid/car/hardware/CarPropertyConfig;->mPropertyId:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 355
    iget-object v0, p0, Landroid/car/hardware/CarPropertyConfig;->mSupportedAreas:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 356
    const/4 v0, 0x0

    .restart local v0    # "i":I
    :goto_1
    iget-object v1, p0, Landroid/car/hardware/CarPropertyConfig;->mSupportedAreas:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 357
    iget-object v1, p0, Landroid/car/hardware/CarPropertyConfig;->mSupportedAreas:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v1

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 358
    iget-object v1, p0, Landroid/car/hardware/CarPropertyConfig;->mSupportedAreas:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Parcelable;

    invoke-virtual {p1, v1, p2}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    .line 356
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 360
    .end local v0    # "i":I
    :cond_1
    iget-object v0, p0, Landroid/car/hardware/CarPropertyConfig;->mType:Ljava/lang/Class;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 361
    return-void
.end method
