.class Landroid/car/user/CarUserManager$3;
.super Lcom/android/internal/infra/AndroidFuture;
.source "CarUserManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Landroid/car/user/CarUserManager;->setUserIdentificationAssociation([I[I)Lcom/android/internal/infra/AndroidFuture;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/android/internal/infra/AndroidFuture<",
        "Landroid/car/user/UserIdentificationAssociationResponse;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Landroid/car/user/CarUserManager;

.field final synthetic val$types:[I

.field final synthetic val$values:[I


# direct methods
.method constructor <init>(Landroid/car/user/CarUserManager;[I[I)V
    .locals 0
    .param p1, "this$0"    # Landroid/car/user/CarUserManager;

    .line 487
    iput-object p1, p0, Landroid/car/user/CarUserManager$3;->this$0:Landroid/car/user/CarUserManager;

    iput-object p2, p0, Landroid/car/user/CarUserManager$3;->val$types:[I

    iput-object p3, p0, Landroid/car/user/CarUserManager$3;->val$values:[I

    invoke-direct {p0}, Lcom/android/internal/infra/AndroidFuture;-><init>()V

    return-void
.end method


# virtual methods
.method protected onCompleted(Landroid/car/user/UserIdentificationAssociationResponse;Ljava/lang/Throwable;)V
    .locals 4
    .param p1, "result"    # Landroid/car/user/UserIdentificationAssociationResponse;
    .param p2, "err"    # Ljava/lang/Throwable;

    .line 491
    if-eqz p1, :cond_2

    .line 492
    invoke-virtual {p1}, Landroid/car/user/UserIdentificationAssociationResponse;->getValues()[I

    move-result-object v0

    .line 494
    .local v0, "rawValues":[I
    if-eqz v0, :cond_1

    .line 495
    array-length v1, v0

    new-array v1, v1, [Ljava/lang/Object;

    .line 496
    .local v1, "loggedValues":[Ljava/lang/Object;
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    array-length v3, v0

    if-ge v2, v3, :cond_0

    .line 497
    aget v3, v0, v2

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v1, v2

    .line 496
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 499
    .end local v2    # "i":I
    :cond_0
    const v2, 0x24aa3

    invoke-static {v2, v1}, Landroid/util/EventLog;->writeEvent(I[Ljava/lang/Object;)I

    .line 502
    .end local v0    # "rawValues":[I
    .end local v1    # "loggedValues":[Ljava/lang/Object;
    :cond_1
    goto :goto_1

    .line 503
    :cond_2
    invoke-static {}, Landroid/car/user/CarUserManager;->access$000()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "setUserIdentificationAssociation("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Landroid/car/user/CarUserManager$3;->val$types:[I

    invoke-static {v2}, Ljava/util/Arrays;->toString([I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Landroid/car/user/CarUserManager$3;->val$values:[I

    .line 504
    invoke-static {v2}, Ljava/util/Arrays;->toString([I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ") failed: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 503
    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 506
    :goto_1
    invoke-super {p0, p1, p2}, Lcom/android/internal/infra/AndroidFuture;->onCompleted(Ljava/lang/Object;Ljava/lang/Throwable;)V

    .line 507
    return-void
.end method

.method protected bridge synthetic onCompleted(Ljava/lang/Object;Ljava/lang/Throwable;)V
    .locals 0

    .line 487
    check-cast p1, Landroid/car/user/UserIdentificationAssociationResponse;

    invoke-virtual {p0, p1, p2}, Landroid/car/user/CarUserManager$3;->onCompleted(Landroid/car/user/UserIdentificationAssociationResponse;Ljava/lang/Throwable;)V

    return-void
.end method
