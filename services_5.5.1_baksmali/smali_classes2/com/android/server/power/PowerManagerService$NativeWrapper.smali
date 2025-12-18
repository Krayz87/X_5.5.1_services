.class public Lcom/android/server/power/PowerManagerService$NativeWrapper;
.super Ljava/lang/Object;
.source "PowerManagerService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/power/PowerManagerService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "NativeWrapper"
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 706
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public nativeAcquireSuspendBlocker(Ljava/lang/String;)V
    .locals 0
    .param p1, "name"    # Ljava/lang/String;

    .line 714
    invoke-static {p1}, Lcom/android/server/power/PowerManagerService;->access$600(Ljava/lang/String;)V

    .line 715
    return-void
.end method

.method public nativeForceSuspend()Z
    .locals 1

    .line 754
    invoke-static {}, Lcom/android/server/power/PowerManagerService;->access$1400()Z

    move-result v0

    return v0
.end method

.method public nativeInit(Lcom/android/server/power/PowerManagerService;)V
    .locals 0
    .param p1, "service"    # Lcom/android/server/power/PowerManagerService;

    .line 709
    invoke-static {p1}, Lcom/android/server/power/PowerManagerService;->access$500(Lcom/android/server/power/PowerManagerService;)V

    .line 710
    return-void
.end method

.method public nativeReleaseSuspendBlocker(Ljava/lang/String;)V
    .locals 0
    .param p1, "name"    # Ljava/lang/String;

    .line 719
    invoke-static {p1}, Lcom/android/server/power/PowerManagerService;->access$700(Ljava/lang/String;)V

    .line 720
    return-void
.end method

.method public nativeSendPowerHint(II)V
    .locals 0
    .param p1, "hintId"    # I
    .param p2, "data"    # I

    .line 734
    invoke-static {p1, p2}, Lcom/android/server/power/PowerManagerService;->access$1000(II)V

    .line 735
    return-void
.end method

.method public nativeSetAutoSuspend(Z)V
    .locals 0
    .param p1, "enable"    # Z

    .line 729
    invoke-static {p1}, Lcom/android/server/power/PowerManagerService;->access$900(Z)V

    .line 730
    return-void
.end method

.method public nativeSetFeature(II)V
    .locals 0
    .param p1, "featureId"    # I
    .param p2, "data"    # I

    .line 749
    invoke-static {p1, p2}, Lcom/android/server/power/PowerManagerService;->access$1300(II)V

    .line 750
    return-void
.end method

.method public nativeSetInteractive(Z)V
    .locals 0
    .param p1, "enable"    # Z

    .line 724
    invoke-static {p1}, Lcom/android/server/power/PowerManagerService;->access$800(Z)V

    .line 725
    return-void
.end method

.method public nativeSetPowerBoost(II)V
    .locals 0
    .param p1, "boost"    # I
    .param p2, "durationMs"    # I

    .line 739
    invoke-static {p1, p2}, Lcom/android/server/power/PowerManagerService;->access$1100(II)V

    .line 740
    return-void
.end method

.method public nativeSetPowerMode(IZ)Z
    .locals 1
    .param p1, "mode"    # I
    .param p2, "enabled"    # Z

    .line 744
    invoke-static {p1, p2}, Lcom/android/server/power/PowerManagerService;->access$1200(IZ)Z

    move-result v0

    return v0
.end method
