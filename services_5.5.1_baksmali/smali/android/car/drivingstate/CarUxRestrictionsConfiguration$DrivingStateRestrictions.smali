.class public final Landroid/car/drivingstate/CarUxRestrictionsConfiguration$DrivingStateRestrictions;
.super Ljava/lang/Object;
.source "CarUxRestrictionsConfiguration.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/drivingstate/CarUxRestrictionsConfiguration;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "DrivingStateRestrictions"
.end annotation


# instance fields
.field private mMode:Ljava/lang/String;

.field private mReqOpt:Z

.field private mRestrictions:I

.field private mSpeedRange:Landroid/car/drivingstate/CarUxRestrictionsConfiguration$Builder$SpeedRange;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 1042
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1043
    const-string v0, "baseline"

    iput-object v0, p0, Landroid/car/drivingstate/CarUxRestrictionsConfiguration$DrivingStateRestrictions;->mMode:Ljava/lang/String;

    .line 1044
    const/4 v0, 0x1

    iput-boolean v0, p0, Landroid/car/drivingstate/CarUxRestrictionsConfiguration$DrivingStateRestrictions;->mReqOpt:Z

    .line 1045
    const/16 v0, 0x1ff

    iput v0, p0, Landroid/car/drivingstate/CarUxRestrictionsConfiguration$DrivingStateRestrictions;->mRestrictions:I

    return-void
.end method

.method static synthetic access$1200(Landroid/car/drivingstate/CarUxRestrictionsConfiguration$DrivingStateRestrictions;)Landroid/car/drivingstate/CarUxRestrictionsConfiguration$Builder$SpeedRange;
    .locals 1
    .param p0, "x0"    # Landroid/car/drivingstate/CarUxRestrictionsConfiguration$DrivingStateRestrictions;

    .line 1042
    iget-object v0, p0, Landroid/car/drivingstate/CarUxRestrictionsConfiguration$DrivingStateRestrictions;->mSpeedRange:Landroid/car/drivingstate/CarUxRestrictionsConfiguration$Builder$SpeedRange;

    return-object v0
.end method

.method static synthetic access$1300(Landroid/car/drivingstate/CarUxRestrictionsConfiguration$DrivingStateRestrictions;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Landroid/car/drivingstate/CarUxRestrictionsConfiguration$DrivingStateRestrictions;

    .line 1042
    iget-object v0, p0, Landroid/car/drivingstate/CarUxRestrictionsConfiguration$DrivingStateRestrictions;->mMode:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$1400(Landroid/car/drivingstate/CarUxRestrictionsConfiguration$DrivingStateRestrictions;)Z
    .locals 1
    .param p0, "x0"    # Landroid/car/drivingstate/CarUxRestrictionsConfiguration$DrivingStateRestrictions;

    .line 1042
    iget-boolean v0, p0, Landroid/car/drivingstate/CarUxRestrictionsConfiguration$DrivingStateRestrictions;->mReqOpt:Z

    return v0
.end method

.method static synthetic access$1500(Landroid/car/drivingstate/CarUxRestrictionsConfiguration$DrivingStateRestrictions;)I
    .locals 1
    .param p0, "x0"    # Landroid/car/drivingstate/CarUxRestrictionsConfiguration$DrivingStateRestrictions;

    .line 1042
    iget v0, p0, Landroid/car/drivingstate/CarUxRestrictionsConfiguration$DrivingStateRestrictions;->mRestrictions:I

    return v0
.end method


# virtual methods
.method public setDistractionOptimizationRequired(Z)Landroid/car/drivingstate/CarUxRestrictionsConfiguration$DrivingStateRestrictions;
    .locals 0
    .param p1, "distractionOptimizationRequired"    # Z

    .line 1054
    iput-boolean p1, p0, Landroid/car/drivingstate/CarUxRestrictionsConfiguration$DrivingStateRestrictions;->mReqOpt:Z

    .line 1055
    return-object p0
.end method

.method public setMode(Ljava/lang/String;)Landroid/car/drivingstate/CarUxRestrictionsConfiguration$DrivingStateRestrictions;
    .locals 1
    .param p1, "mode"    # Ljava/lang/String;

    .line 1073
    const-string/jumbo v0, "mode must not be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-object v0, p1

    check-cast v0, Ljava/lang/String;

    iput-object v0, p0, Landroid/car/drivingstate/CarUxRestrictionsConfiguration$DrivingStateRestrictions;->mMode:Ljava/lang/String;

    .line 1074
    return-object p0
.end method

.method public setRestrictions(I)Landroid/car/drivingstate/CarUxRestrictionsConfiguration$DrivingStateRestrictions;
    .locals 0
    .param p1, "restrictions"    # I

    .line 1064
    iput p1, p0, Landroid/car/drivingstate/CarUxRestrictionsConfiguration$DrivingStateRestrictions;->mRestrictions:I

    .line 1065
    return-object p0
.end method

.method public setSpeedRange(Landroid/car/drivingstate/CarUxRestrictionsConfiguration$Builder$SpeedRange;)Landroid/car/drivingstate/CarUxRestrictionsConfiguration$DrivingStateRestrictions;
    .locals 0
    .param p1, "speedRange"    # Landroid/car/drivingstate/CarUxRestrictionsConfiguration$Builder$SpeedRange;

    .line 1082
    iput-object p1, p0, Landroid/car/drivingstate/CarUxRestrictionsConfiguration$DrivingStateRestrictions;->mSpeedRange:Landroid/car/drivingstate/CarUxRestrictionsConfiguration$Builder$SpeedRange;

    .line 1083
    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 1088
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 1089
    const-string v1, "Mode: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/car/drivingstate/CarUxRestrictionsConfiguration$DrivingStateRestrictions;->mMode:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1090
    const-string v1, ". Requires DO? "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Landroid/car/drivingstate/CarUxRestrictionsConfiguration$DrivingStateRestrictions;->mReqOpt:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 1091
    const-string v1, ". Restrictions: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Landroid/car/drivingstate/CarUxRestrictionsConfiguration$DrivingStateRestrictions;->mRestrictions:I

    invoke-static {v1}, Ljava/lang/Integer;->toBinaryString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1092
    const-string v1, ". SpeedRange: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1093
    iget-object v1, p0, Landroid/car/drivingstate/CarUxRestrictionsConfiguration$DrivingStateRestrictions;->mSpeedRange:Landroid/car/drivingstate/CarUxRestrictionsConfiguration$Builder$SpeedRange;

    if-nez v1, :cond_0

    const-string/jumbo v1, "null"

    goto :goto_0

    :cond_0
    invoke-virtual {v1}, Landroid/car/drivingstate/CarUxRestrictionsConfiguration$Builder$SpeedRange;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1094
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1088
    return-object v0
.end method
