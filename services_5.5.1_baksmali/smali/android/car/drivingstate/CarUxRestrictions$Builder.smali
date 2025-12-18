.class public Landroid/car/drivingstate/CarUxRestrictions$Builder;
.super Ljava/lang/Object;
.source "CarUxRestrictions.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/drivingstate/CarUxRestrictions;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation


# instance fields
.field private final mActiveRestrictions:I

.field private mMaxContentDepth:I

.field private mMaxCumulativeContentItems:I

.field private mMaxStringLength:I

.field private final mRequiresDistractionOptimization:Z

.field private final mTimeStamp:J


# direct methods
.method public constructor <init>(ZIJ)V
    .locals 1
    .param p1, "reqOpt"    # Z
    .param p2, "restrictions"    # I
    .param p3, "time"    # J

    .line 180
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 176
    const/16 v0, 0x78

    iput v0, p0, Landroid/car/drivingstate/CarUxRestrictions$Builder;->mMaxStringLength:I

    .line 177
    const/16 v0, 0x15

    iput v0, p0, Landroid/car/drivingstate/CarUxRestrictions$Builder;->mMaxCumulativeContentItems:I

    .line 178
    const/4 v0, 0x3

    iput v0, p0, Landroid/car/drivingstate/CarUxRestrictions$Builder;->mMaxContentDepth:I

    .line 181
    iput-boolean p1, p0, Landroid/car/drivingstate/CarUxRestrictions$Builder;->mRequiresDistractionOptimization:Z

    .line 182
    iput p2, p0, Landroid/car/drivingstate/CarUxRestrictions$Builder;->mActiveRestrictions:I

    .line 183
    iput-wide p3, p0, Landroid/car/drivingstate/CarUxRestrictions$Builder;->mTimeStamp:J

    .line 184
    return-void
.end method

.method static synthetic access$200(Landroid/car/drivingstate/CarUxRestrictions$Builder;)J
    .locals 2
    .param p0, "x0"    # Landroid/car/drivingstate/CarUxRestrictions$Builder;

    .line 170
    iget-wide v0, p0, Landroid/car/drivingstate/CarUxRestrictions$Builder;->mTimeStamp:J

    return-wide v0
.end method

.method static synthetic access$300(Landroid/car/drivingstate/CarUxRestrictions$Builder;)I
    .locals 1
    .param p0, "x0"    # Landroid/car/drivingstate/CarUxRestrictions$Builder;

    .line 170
    iget v0, p0, Landroid/car/drivingstate/CarUxRestrictions$Builder;->mActiveRestrictions:I

    return v0
.end method

.method static synthetic access$400(Landroid/car/drivingstate/CarUxRestrictions$Builder;)Z
    .locals 1
    .param p0, "x0"    # Landroid/car/drivingstate/CarUxRestrictions$Builder;

    .line 170
    iget-boolean v0, p0, Landroid/car/drivingstate/CarUxRestrictions$Builder;->mRequiresDistractionOptimization:Z

    return v0
.end method

.method static synthetic access$500(Landroid/car/drivingstate/CarUxRestrictions$Builder;)I
    .locals 1
    .param p0, "x0"    # Landroid/car/drivingstate/CarUxRestrictions$Builder;

    .line 170
    iget v0, p0, Landroid/car/drivingstate/CarUxRestrictions$Builder;->mMaxStringLength:I

    return v0
.end method

.method static synthetic access$600(Landroid/car/drivingstate/CarUxRestrictions$Builder;)I
    .locals 1
    .param p0, "x0"    # Landroid/car/drivingstate/CarUxRestrictions$Builder;

    .line 170
    iget v0, p0, Landroid/car/drivingstate/CarUxRestrictions$Builder;->mMaxCumulativeContentItems:I

    return v0
.end method

.method static synthetic access$700(Landroid/car/drivingstate/CarUxRestrictions$Builder;)I
    .locals 1
    .param p0, "x0"    # Landroid/car/drivingstate/CarUxRestrictions$Builder;

    .line 170
    iget v0, p0, Landroid/car/drivingstate/CarUxRestrictions$Builder;->mMaxContentDepth:I

    return v0
.end method


# virtual methods
.method public build()Landroid/car/drivingstate/CarUxRestrictions;
    .locals 2

    .line 217
    new-instance v0, Landroid/car/drivingstate/CarUxRestrictions;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Landroid/car/drivingstate/CarUxRestrictions;-><init>(Landroid/car/drivingstate/CarUxRestrictions$Builder;Landroid/car/drivingstate/CarUxRestrictions$1;)V

    return-object v0
.end method

.method public setMaxContentDepth(I)Landroid/car/drivingstate/CarUxRestrictions$Builder;
    .locals 0
    .param p1, "depth"    # I

    .line 209
    iput p1, p0, Landroid/car/drivingstate/CarUxRestrictions$Builder;->mMaxContentDepth:I

    .line 210
    return-object p0
.end method

.method public setMaxCumulativeContentItems(I)Landroid/car/drivingstate/CarUxRestrictions$Builder;
    .locals 0
    .param p1, "number"    # I

    .line 200
    iput p1, p0, Landroid/car/drivingstate/CarUxRestrictions$Builder;->mMaxCumulativeContentItems:I

    .line 201
    return-object p0
.end method

.method public setMaxStringLength(I)Landroid/car/drivingstate/CarUxRestrictions$Builder;
    .locals 0
    .param p1, "length"    # I

    .line 191
    iput p1, p0, Landroid/car/drivingstate/CarUxRestrictions$Builder;->mMaxStringLength:I

    .line 192
    return-object p0
.end method
