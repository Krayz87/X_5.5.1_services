.class public Lcom/android/car/internal/FeatureUtil;
.super Ljava/lang/Object;
.source "FeatureUtil.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static assertFeature(Z)V
    .locals 2
    .param p0, "featureFlag"    # Z

    .line 28
    if-eqz p0, :cond_0

    .line 31
    return-void

    .line 29
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Feature not enabled"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
