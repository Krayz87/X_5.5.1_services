.class Lcom/android/server/stats/pull/StatsPullAtomService$2;
.super Landroid/hardware/face/FaceManager$GetFeatureCallback;
.source "StatsPullAtomService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/server/stats/pull/StatsPullAtomService;->pullFaceSettingsLocked(ILjava/util/List;)I
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/stats/pull/StatsPullAtomService;

.field final synthetic val$userId:I


# direct methods
.method constructor <init>(Lcom/android/server/stats/pull/StatsPullAtomService;I)V
    .locals 0
    .param p1, "this$0"    # Lcom/android/server/stats/pull/StatsPullAtomService;

    .line 3380
    iput-object p1, p0, Lcom/android/server/stats/pull/StatsPullAtomService$2;->this$0:Lcom/android/server/stats/pull/StatsPullAtomService;

    iput p2, p0, Lcom/android/server/stats/pull/StatsPullAtomService$2;->val$userId:I

    invoke-direct {p0}, Landroid/hardware/face/FaceManager$GetFeatureCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onCompleted(ZIZ)V
    .locals 3
    .param p1, "success"    # Z
    .param p2, "feature"    # I
    .param p3, "value"    # Z

    .line 3384
    const/4 v0, 0x1

    if-ne p2, v0, :cond_0

    if-eqz p1, :cond_0

    .line 3386
    iget-object v0, p0, Lcom/android/server/stats/pull/StatsPullAtomService$2;->this$0:Lcom/android/server/stats/pull/StatsPullAtomService;

    invoke-static {v0}, Lcom/android/server/stats/pull/StatsPullAtomService;->access$5800(Lcom/android/server/stats/pull/StatsPullAtomService;)Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 3388
    iget v1, p0, Lcom/android/server/stats/pull/StatsPullAtomService$2;->val$userId:I

    .line 3386
    const-string v2, "face_unlock_attention_required"

    invoke-static {v0, v2, p3, v1}, Landroid/provider/Settings$Secure;->putIntForUser(Landroid/content/ContentResolver;Ljava/lang/String;II)Z

    .line 3390
    :cond_0
    return-void
.end method
