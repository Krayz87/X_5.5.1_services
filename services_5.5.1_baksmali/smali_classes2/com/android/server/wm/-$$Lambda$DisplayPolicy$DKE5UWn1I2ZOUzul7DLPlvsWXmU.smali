.class public final synthetic Lcom/android/server/wm/-$$Lambda$DisplayPolicy$DKE5UWn1I2ZOUzul7DLPlvsWXmU;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wm/DisplayPolicy;

.field public final synthetic f$1:I

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:I

.field public final synthetic f$4:[Lcom/android/internal/view/AppearanceRegion;

.field public final synthetic f$5:Z

.field public final synthetic f$6:Z

.field public final synthetic f$7:Z

.field public final synthetic f$8:Landroid/util/Pair;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wm/DisplayPolicy;ILjava/lang/String;I[Lcom/android/internal/view/AppearanceRegion;ZZZLandroid/util/Pair;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wm/-$$Lambda$DisplayPolicy$DKE5UWn1I2ZOUzul7DLPlvsWXmU;->f$0:Lcom/android/server/wm/DisplayPolicy;

    iput p2, p0, Lcom/android/server/wm/-$$Lambda$DisplayPolicy$DKE5UWn1I2ZOUzul7DLPlvsWXmU;->f$1:I

    iput-object p3, p0, Lcom/android/server/wm/-$$Lambda$DisplayPolicy$DKE5UWn1I2ZOUzul7DLPlvsWXmU;->f$2:Ljava/lang/String;

    iput p4, p0, Lcom/android/server/wm/-$$Lambda$DisplayPolicy$DKE5UWn1I2ZOUzul7DLPlvsWXmU;->f$3:I

    iput-object p5, p0, Lcom/android/server/wm/-$$Lambda$DisplayPolicy$DKE5UWn1I2ZOUzul7DLPlvsWXmU;->f$4:[Lcom/android/internal/view/AppearanceRegion;

    iput-boolean p6, p0, Lcom/android/server/wm/-$$Lambda$DisplayPolicy$DKE5UWn1I2ZOUzul7DLPlvsWXmU;->f$5:Z

    iput-boolean p7, p0, Lcom/android/server/wm/-$$Lambda$DisplayPolicy$DKE5UWn1I2ZOUzul7DLPlvsWXmU;->f$6:Z

    iput-boolean p8, p0, Lcom/android/server/wm/-$$Lambda$DisplayPolicy$DKE5UWn1I2ZOUzul7DLPlvsWXmU;->f$7:Z

    iput-object p9, p0, Lcom/android/server/wm/-$$Lambda$DisplayPolicy$DKE5UWn1I2ZOUzul7DLPlvsWXmU;->f$8:Landroid/util/Pair;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 9

    iget-object v0, p0, Lcom/android/server/wm/-$$Lambda$DisplayPolicy$DKE5UWn1I2ZOUzul7DLPlvsWXmU;->f$0:Lcom/android/server/wm/DisplayPolicy;

    iget v1, p0, Lcom/android/server/wm/-$$Lambda$DisplayPolicy$DKE5UWn1I2ZOUzul7DLPlvsWXmU;->f$1:I

    iget-object v2, p0, Lcom/android/server/wm/-$$Lambda$DisplayPolicy$DKE5UWn1I2ZOUzul7DLPlvsWXmU;->f$2:Ljava/lang/String;

    iget v3, p0, Lcom/android/server/wm/-$$Lambda$DisplayPolicy$DKE5UWn1I2ZOUzul7DLPlvsWXmU;->f$3:I

    iget-object v4, p0, Lcom/android/server/wm/-$$Lambda$DisplayPolicy$DKE5UWn1I2ZOUzul7DLPlvsWXmU;->f$4:[Lcom/android/internal/view/AppearanceRegion;

    iget-boolean v5, p0, Lcom/android/server/wm/-$$Lambda$DisplayPolicy$DKE5UWn1I2ZOUzul7DLPlvsWXmU;->f$5:Z

    iget-boolean v6, p0, Lcom/android/server/wm/-$$Lambda$DisplayPolicy$DKE5UWn1I2ZOUzul7DLPlvsWXmU;->f$6:Z

    iget-boolean v7, p0, Lcom/android/server/wm/-$$Lambda$DisplayPolicy$DKE5UWn1I2ZOUzul7DLPlvsWXmU;->f$7:Z

    iget-object v8, p0, Lcom/android/server/wm/-$$Lambda$DisplayPolicy$DKE5UWn1I2ZOUzul7DLPlvsWXmU;->f$8:Landroid/util/Pair;

    invoke-virtual/range {v0 .. v8}, Lcom/android/server/wm/DisplayPolicy;->lambda$updateSystemUiVisibilityLw$14$DisplayPolicy(ILjava/lang/String;I[Lcom/android/internal/view/AppearanceRegion;ZZZLandroid/util/Pair;)V

    return-void
.end method
