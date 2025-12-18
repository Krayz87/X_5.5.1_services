.class public final Landroid/car/projection/ProjectionStatus$Builder;
.super Ljava/lang/Object;
.source "ProjectionStatus.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/projection/ProjectionStatus;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private mExtras:Landroid/os/Bundle;

.field private mMobileDevices:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/car/projection/ProjectionStatus$MobileDevice;",
            ">;"
        }
    .end annotation
.end field

.field private final mPackageName:Ljava/lang/String;

.field private final mState:I

.field private mTransport:I


# direct methods
.method private constructor <init>(Ljava/lang/String;I)V
    .locals 3
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "state"    # I

    .line 192
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 188
    const/4 v0, 0x0

    iput v0, p0, Landroid/car/projection/ProjectionStatus$Builder;->mTransport:I

    .line 189
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroid/car/projection/ProjectionStatus$Builder;->mMobileDevices:Ljava/util/List;

    .line 193
    if-eqz p1, :cond_1

    .line 196
    if-ltz p2, :cond_0

    const/4 v0, 0x3

    if-gt p2, v0, :cond_0

    .line 199
    iput-object p1, p0, Landroid/car/projection/ProjectionStatus$Builder;->mPackageName:Ljava/lang/String;

    .line 200
    iput p2, p0, Landroid/car/projection/ProjectionStatus$Builder;->mState:I

    .line 201
    return-void

    .line 197
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Invalid projection state: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 194
    :cond_1
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Package name can\'t be null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method synthetic constructor <init>(Ljava/lang/String;ILandroid/car/projection/ProjectionStatus$1;)V
    .locals 0
    .param p1, "x0"    # Ljava/lang/String;
    .param p2, "x1"    # I
    .param p3, "x2"    # Landroid/car/projection/ProjectionStatus$1;

    .line 185
    invoke-direct {p0, p1, p2}, Landroid/car/projection/ProjectionStatus$Builder;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method static synthetic access$100(Landroid/car/projection/ProjectionStatus$Builder;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Landroid/car/projection/ProjectionStatus$Builder;

    .line 185
    iget-object v0, p0, Landroid/car/projection/ProjectionStatus$Builder;->mPackageName:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$200(Landroid/car/projection/ProjectionStatus$Builder;)I
    .locals 1
    .param p0, "x0"    # Landroid/car/projection/ProjectionStatus$Builder;

    .line 185
    iget v0, p0, Landroid/car/projection/ProjectionStatus$Builder;->mState:I

    return v0
.end method

.method static synthetic access$300(Landroid/car/projection/ProjectionStatus$Builder;)I
    .locals 1
    .param p0, "x0"    # Landroid/car/projection/ProjectionStatus$Builder;

    .line 185
    iget v0, p0, Landroid/car/projection/ProjectionStatus$Builder;->mTransport:I

    return v0
.end method

.method static synthetic access$400(Landroid/car/projection/ProjectionStatus$Builder;)Ljava/util/List;
    .locals 1
    .param p0, "x0"    # Landroid/car/projection/ProjectionStatus$Builder;

    .line 185
    iget-object v0, p0, Landroid/car/projection/ProjectionStatus$Builder;->mMobileDevices:Ljava/util/List;

    return-object v0
.end method

.method static synthetic access$500(Landroid/car/projection/ProjectionStatus$Builder;)Landroid/os/Bundle;
    .locals 1
    .param p0, "x0"    # Landroid/car/projection/ProjectionStatus$Builder;

    .line 185
    iget-object v0, p0, Landroid/car/projection/ProjectionStatus$Builder;->mExtras:Landroid/os/Bundle;

    return-object v0
.end method


# virtual methods
.method public addMobileDevice(Landroid/car/projection/ProjectionStatus$MobileDevice;)Landroid/car/projection/ProjectionStatus$Builder;
    .locals 1
    .param p1, "mobileDevice"    # Landroid/car/projection/ProjectionStatus$MobileDevice;

    .line 222
    iget-object v0, p0, Landroid/car/projection/ProjectionStatus$Builder;->mMobileDevices:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 223
    return-object p0
.end method

.method public build()Landroid/car/projection/ProjectionStatus;
    .locals 2

    .line 240
    new-instance v0, Landroid/car/projection/ProjectionStatus;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Landroid/car/projection/ProjectionStatus;-><init>(Landroid/car/projection/ProjectionStatus$Builder;Landroid/car/projection/ProjectionStatus$1;)V

    return-object v0
.end method

.method public setExtras(Landroid/os/Bundle;)Landroid/car/projection/ProjectionStatus$Builder;
    .locals 0
    .param p1, "extras"    # Landroid/os/Bundle;

    .line 234
    iput-object p1, p0, Landroid/car/projection/ProjectionStatus$Builder;->mExtras:Landroid/os/Bundle;

    .line 235
    return-object p0
.end method

.method public setProjectionTransport(I)Landroid/car/projection/ProjectionStatus$Builder;
    .locals 0
    .param p1, "transport"    # I

    .line 210
    invoke-static {p1}, Landroid/car/projection/ProjectionStatus;->access$700(I)V

    .line 211
    iput p1, p0, Landroid/car/projection/ProjectionStatus$Builder;->mTransport:I

    .line 212
    return-object p0
.end method
