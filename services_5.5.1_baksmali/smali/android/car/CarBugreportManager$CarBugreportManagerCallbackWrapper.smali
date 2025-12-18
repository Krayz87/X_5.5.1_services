.class final Landroid/car/CarBugreportManager$CarBugreportManagerCallbackWrapper;
.super Landroid/car/ICarBugreportCallback$Stub;
.source "CarBugreportManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/CarBugreportManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "CarBugreportManagerCallbackWrapper"
.end annotation


# instance fields
.field private final mWeakCallback:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/car/CarBugreportManager$CarBugreportManagerCallback;",
            ">;"
        }
    .end annotation
.end field

.field private final mWeakHandler:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/os/Handler;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Landroid/car/CarBugreportManager$CarBugreportManagerCallback;Landroid/os/Handler;)V
    .locals 1
    .param p1, "callback"    # Landroid/car/CarBugreportManager$CarBugreportManagerCallback;
    .param p2, "handler"    # Landroid/os/Handler;

    .line 115
    invoke-direct {p0}, Landroid/car/ICarBugreportCallback$Stub;-><init>()V

    .line 116
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Landroid/car/CarBugreportManager$CarBugreportManagerCallbackWrapper;->mWeakCallback:Ljava/lang/ref/WeakReference;

    .line 117
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Landroid/car/CarBugreportManager$CarBugreportManagerCallbackWrapper;->mWeakHandler:Ljava/lang/ref/WeakReference;

    .line 118
    return-void
.end method

.method static synthetic lambda$onError$1(Landroid/car/CarBugreportManager$CarBugreportManagerCallback;I)V
    .locals 0
    .param p0, "callback"    # Landroid/car/CarBugreportManager$CarBugreportManagerCallback;
    .param p1, "errorCode"    # I

    .line 134
    invoke-virtual {p0, p1}, Landroid/car/CarBugreportManager$CarBugreportManagerCallback;->onError(I)V

    return-void
.end method

.method static synthetic lambda$onProgress$0(Landroid/car/CarBugreportManager$CarBugreportManagerCallback;F)V
    .locals 0
    .param p0, "callback"    # Landroid/car/CarBugreportManager$CarBugreportManagerCallback;
    .param p1, "progress"    # F

    .line 125
    invoke-virtual {p0, p1}, Landroid/car/CarBugreportManager$CarBugreportManagerCallback;->onProgress(F)V

    return-void
.end method


# virtual methods
.method public onError(I)V
    .locals 3
    .param p1, "errorCode"    # I

    .line 131
    iget-object v0, p0, Landroid/car/CarBugreportManager$CarBugreportManagerCallbackWrapper;->mWeakCallback:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/car/CarBugreportManager$CarBugreportManagerCallback;

    .line 132
    .local v0, "callback":Landroid/car/CarBugreportManager$CarBugreportManagerCallback;
    iget-object v1, p0, Landroid/car/CarBugreportManager$CarBugreportManagerCallbackWrapper;->mWeakHandler:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Handler;

    .line 133
    .local v1, "handler":Landroid/os/Handler;
    if-eqz v1, :cond_0

    if-eqz v0, :cond_0

    .line 134
    new-instance v2, Landroid/car/-$$Lambda$CarBugreportManager$CarBugreportManagerCallbackWrapper$6ynqvb6TW8a-N8urXMTzbjfrmsk;

    invoke-direct {v2, v0, p1}, Landroid/car/-$$Lambda$CarBugreportManager$CarBugreportManagerCallbackWrapper$6ynqvb6TW8a-N8urXMTzbjfrmsk;-><init>(Landroid/car/CarBugreportManager$CarBugreportManagerCallback;I)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 136
    :cond_0
    return-void
.end method

.method public onFinished()V
    .locals 3

    .line 140
    iget-object v0, p0, Landroid/car/CarBugreportManager$CarBugreportManagerCallbackWrapper;->mWeakCallback:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/car/CarBugreportManager$CarBugreportManagerCallback;

    .line 141
    .local v0, "callback":Landroid/car/CarBugreportManager$CarBugreportManagerCallback;
    iget-object v1, p0, Landroid/car/CarBugreportManager$CarBugreportManagerCallbackWrapper;->mWeakHandler:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Handler;

    .line 142
    .local v1, "handler":Landroid/os/Handler;
    if-eqz v1, :cond_0

    if-eqz v0, :cond_0

    .line 143
    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Landroid/car/-$$Lambda$xrCRTzZqIh_Vz-aS3bmIqYgze-s;

    invoke-direct {v2, v0}, Landroid/car/-$$Lambda$xrCRTzZqIh_Vz-aS3bmIqYgze-s;-><init>(Landroid/car/CarBugreportManager$CarBugreportManagerCallback;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 145
    :cond_0
    return-void
.end method

.method public onProgress(F)V
    .locals 3
    .param p1, "progress"    # F

    .line 122
    iget-object v0, p0, Landroid/car/CarBugreportManager$CarBugreportManagerCallbackWrapper;->mWeakCallback:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/car/CarBugreportManager$CarBugreportManagerCallback;

    .line 123
    .local v0, "callback":Landroid/car/CarBugreportManager$CarBugreportManagerCallback;
    iget-object v1, p0, Landroid/car/CarBugreportManager$CarBugreportManagerCallbackWrapper;->mWeakHandler:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Handler;

    .line 124
    .local v1, "handler":Landroid/os/Handler;
    if-eqz v1, :cond_0

    if-eqz v0, :cond_0

    .line 125
    new-instance v2, Landroid/car/-$$Lambda$CarBugreportManager$CarBugreportManagerCallbackWrapper$SKlkbH2yc5GbUZezB8cF5ckvnkk;

    invoke-direct {v2, v0, p1}, Landroid/car/-$$Lambda$CarBugreportManager$CarBugreportManagerCallbackWrapper$SKlkbH2yc5GbUZezB8cF5ckvnkk;-><init>(Landroid/car/CarBugreportManager$CarBugreportManagerCallback;F)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 127
    :cond_0
    return-void
.end method
