.class public final Landroid/car/app/CarActivityView;
.super Landroid/app/ActivityView;
.source "CarActivityView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/car/app/CarActivityView$CarActivityViewCallback;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String;


# instance fields
.field private mCar:Landroid/car/Car;

.field private volatile mUserActivityViewCallback:Landroid/app/ActivityView$StateCallback;

.field private mUxRestrictionsManager:Landroid/car/drivingstate/CarUxRestrictionsManager;

.field private mVirtualDisplayId:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 37
    const-class v0, Landroid/car/app/CarActivityView;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Landroid/car/app/CarActivityView;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;

    .line 48
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Landroid/car/app/CarActivityView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 49
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "attrs"    # Landroid/util/AttributeSet;

    .line 52
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Landroid/car/app/CarActivityView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 53
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "attrs"    # Landroid/util/AttributeSet;
    .param p3, "defStyle"    # I

    .line 56
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, p3, v0}, Landroid/car/app/CarActivityView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;IZ)V

    .line 57
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;IZ)V
    .locals 6
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "attrs"    # Landroid/util/AttributeSet;
    .param p3, "defStyle"    # I
    .param p4, "singleTaskInstance"    # Z

    .line 61
    const/4 v5, 0x1

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move v4, p4

    invoke-direct/range {v0 .. v5}, Landroid/app/ActivityView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;IZZ)V

    .line 45
    const/4 v0, -0x1

    iput v0, p0, Landroid/car/app/CarActivityView;->mVirtualDisplayId:I

    .line 62
    new-instance v0, Landroid/car/app/CarActivityView$CarActivityViewCallback;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Landroid/car/app/CarActivityView$CarActivityViewCallback;-><init>(Landroid/car/app/CarActivityView;Landroid/car/app/CarActivityView$1;)V

    invoke-super {p0, v0}, Landroid/app/ActivityView;->setCallback(Landroid/app/ActivityView$StateCallback;)V

    .line 63
    return-void
.end method

.method static synthetic access$100(Landroid/car/app/CarActivityView;)I
    .locals 1
    .param p0, "x0"    # Landroid/car/app/CarActivityView;

    .line 35
    iget v0, p0, Landroid/car/app/CarActivityView;->mVirtualDisplayId:I

    return v0
.end method

.method static synthetic access$102(Landroid/car/app/CarActivityView;I)I
    .locals 0
    .param p0, "x0"    # Landroid/car/app/CarActivityView;
    .param p1, "x1"    # I

    .line 35
    iput p1, p0, Landroid/car/app/CarActivityView;->mVirtualDisplayId:I

    return p1
.end method

.method static synthetic access$200(Landroid/car/app/CarActivityView;)Landroid/car/drivingstate/CarUxRestrictionsManager;
    .locals 1
    .param p0, "x0"    # Landroid/car/app/CarActivityView;

    .line 35
    iget-object v0, p0, Landroid/car/app/CarActivityView;->mUxRestrictionsManager:Landroid/car/drivingstate/CarUxRestrictionsManager;

    return-object v0
.end method

.method static synthetic access$300(Landroid/car/app/CarActivityView;)Landroid/content/Context;
    .locals 1
    .param p0, "x0"    # Landroid/car/app/CarActivityView;

    .line 35
    iget-object v0, p0, Landroid/car/app/CarActivityView;->mContext:Landroid/content/Context;

    return-object v0
.end method

.method static synthetic access$400(Landroid/car/drivingstate/CarUxRestrictionsManager;II)V
    .locals 0
    .param p0, "x0"    # Landroid/car/drivingstate/CarUxRestrictionsManager;
    .param p1, "x1"    # I
    .param p2, "x2"    # I

    .line 35
    invoke-static {p0, p1, p2}, Landroid/car/app/CarActivityView;->reportPhysicalDisplayId(Landroid/car/drivingstate/CarUxRestrictionsManager;II)V

    return-void
.end method

.method static synthetic access$500(Landroid/car/app/CarActivityView;)Landroid/app/ActivityView$StateCallback;
    .locals 1
    .param p0, "x0"    # Landroid/car/app/CarActivityView;

    .line 35
    iget-object v0, p0, Landroid/car/app/CarActivityView;->mUserActivityViewCallback:Landroid/app/ActivityView$StateCallback;

    return-object v0
.end method

.method private static reportPhysicalDisplayId(Landroid/car/drivingstate/CarUxRestrictionsManager;II)V
    .locals 3
    .param p0, "manager"    # Landroid/car/drivingstate/CarUxRestrictionsManager;
    .param p1, "virtualDisplayId"    # I
    .param p2, "physicalDisplayId"    # I

    .line 75
    sget-object v0, Landroid/car/app/CarActivityView;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "reportPhysicalDisplayId: virtualDisplayId="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", physicalDisplayId="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 77
    const/4 v0, -0x1

    if-ne p1, v0, :cond_0

    .line 78
    sget-object v0, Landroid/car/app/CarActivityView;->TAG:Ljava/lang/String;

    const-string v1, "No virtual display to report"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 79
    return-void

    .line 81
    :cond_0
    if-nez p0, :cond_1

    .line 82
    sget-object v0, Landroid/car/app/CarActivityView;->TAG:Ljava/lang/String;

    const-string v1, "CarUxRestrictionsManager is not ready yet"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 83
    return-void

    .line 85
    :cond_1
    invoke-virtual {p0, p1, p2}, Landroid/car/drivingstate/CarUxRestrictionsManager;->reportVirtualDisplayToPhysicalDisplay(II)V

    .line 86
    return-void
.end method


# virtual methods
.method public synthetic lambda$onAttachedToWindow$0$CarActivityView(Landroid/car/Car;Z)V
    .locals 3
    .param p1, "car"    # Landroid/car/Car;
    .param p2, "ready"    # Z

    .line 152
    if-nez p2, :cond_0

    return-void

    .line 153
    :cond_0
    const-string/jumbo v0, "uxrestriction"

    invoke-virtual {p1, v0}, Landroid/car/Car;->getCarManager(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/car/drivingstate/CarUxRestrictionsManager;

    iput-object v0, p0, Landroid/car/app/CarActivityView;->mUxRestrictionsManager:Landroid/car/drivingstate/CarUxRestrictionsManager;

    .line 155
    iget v1, p0, Landroid/car/app/CarActivityView;->mVirtualDisplayId:I

    const/4 v2, -0x1

    if-eq v1, v2, :cond_1

    .line 158
    iget-object v2, p0, Landroid/car/app/CarActivityView;->mContext:Landroid/content/Context;

    .line 159
    invoke-virtual {v2}, Landroid/content/Context;->getDisplayId()I

    move-result v2

    .line 158
    invoke-static {v0, v1, v2}, Landroid/car/app/CarActivityView;->reportPhysicalDisplayId(Landroid/car/drivingstate/CarUxRestrictionsManager;II)V

    .line 161
    :cond_1
    return-void
.end method

.method protected onAttachedToWindow()V
    .locals 5

    .line 146
    invoke-super {p0}, Landroid/app/ActivityView;->onAttachedToWindow()V

    .line 147
    iget-object v0, p0, Landroid/car/app/CarActivityView;->mContext:Landroid/content/Context;

    new-instance v1, Landroid/car/app/-$$Lambda$CarActivityView$MxqQl3q8OCsOuebHhBjc2WecV6g;

    invoke-direct {v1, p0}, Landroid/car/app/-$$Lambda$CarActivityView$MxqQl3q8OCsOuebHhBjc2WecV6g;-><init>(Landroid/car/app/CarActivityView;)V

    const/4 v2, 0x0

    const-wide/16 v3, 0x0

    invoke-static {v0, v2, v3, v4, v1}, Landroid/car/Car;->createCar(Landroid/content/Context;Landroid/os/Handler;JLandroid/car/Car$CarServiceLifecycleListener;)Landroid/car/Car;

    move-result-object v0

    iput-object v0, p0, Landroid/car/app/CarActivityView;->mCar:Landroid/car/Car;

    .line 162
    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 1

    .line 166
    invoke-super {p0}, Landroid/app/ActivityView;->onDetachedFromWindow()V

    .line 167
    iget-object v0, p0, Landroid/car/app/CarActivityView;->mCar:Landroid/car/Car;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/car/Car;->disconnect()V

    .line 168
    :cond_0
    return-void
.end method

.method public setCallback(Landroid/app/ActivityView$StateCallback;)V
    .locals 2
    .param p1, "callback"    # Landroid/app/ActivityView$StateCallback;

    .line 67
    iput-object p1, p0, Landroid/car/app/CarActivityView;->mUserActivityViewCallback:Landroid/app/ActivityView$StateCallback;

    .line 68
    invoke-virtual {p0}, Landroid/car/app/CarActivityView;->getVirtualDisplayId()I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    if-eqz p1, :cond_0

    .line 69
    invoke-virtual {p1, p0}, Landroid/app/ActivityView$StateCallback;->onActivityViewReady(Landroid/app/ActivityView;)V

    .line 71
    :cond_0
    return-void
.end method
