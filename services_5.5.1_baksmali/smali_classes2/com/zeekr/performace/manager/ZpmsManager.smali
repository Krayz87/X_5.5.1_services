.class public Lcom/zeekr/performace/manager/ZpmsManager;
.super Ljava/lang/Object;


# static fields
.field private static final OOO00O00OO0O0O0O0OOOOO0OO0O00000000O00O0OO0OOOOOO0OOO000000OOO0OO000OO0OOOOO0O00OO000O0OOOOO000OO000O0OO0O00OO0OOO00O0OO00OO00OOOO00O0OOO0O0O0000O000O0000O0O0O00OOO0000OO00O00000OO00O0O0OO000O00OO0OO00O0OO0O0OO000O0000OOOO00OO000OO00000O000O0O0OOOO00O0OOOOO00O0OOO0O0OO00000000O00000000O000OOOO0OOO00:Ljava/lang/String; = "ZpmsManager"


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const-string v0, "zpmsjni"

    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public native checkCpuCtl(I)I
.end method

.method public native checkCpuSet(I)I
.end method

.method public native comfirmCpuAcquire(I)I
.end method

.method public native dump(I)V
.end method

.method public native getDexOptList()[Ljava/lang/String;
.end method

.method public native getPidByName(Ljava/lang/String;)I
.end method

.method public native getPrio(I)I
.end method

.method public native getTidByName(ILjava/lang/String;)I
.end method

.method public native pingAll(I)I
.end method

.method public native pingBigCores(I)I
.end method

.method public native pingCpu(II)I
.end method

.method public native pingSmallCores(I)I
.end method

.method public native releaseSchedBoost()I
.end method

.method public native removeCpuCtl(I)I
.end method

.method public native removeCpuSet(I)I
.end method

.method public native schedBoost()I
.end method

.method public native setCpuCtl(II)I
.end method

.method public native setCpuSet(II)I
.end method

.method public native setPrio(II)I
.end method
