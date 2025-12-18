.class public Lcom/android/server/audio/MicFocusControl$MicFocusDeathHandler;
.super Ljava/lang/Object;
.source "MicFocusControl.java"

# interfaces
.implements Landroid/os/IBinder$DeathRecipient;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/audio/MicFocusControl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4
    name = "MicFocusDeathHandler"
.end annotation


# instance fields
.field private mCb:Landroid/os/IBinder;

.field final synthetic this$0:Lcom/android/server/audio/MicFocusControl;


# direct methods
.method constructor <init>(Lcom/android/server/audio/MicFocusControl;Landroid/os/IBinder;)V
    .locals 0
    .param p1, "this$0"    # Lcom/android/server/audio/MicFocusControl;
    .param p2, "cb"    # Landroid/os/IBinder;

    .line 309
    iput-object p1, p0, Lcom/android/server/audio/MicFocusControl$MicFocusDeathHandler;->this$0:Lcom/android/server/audio/MicFocusControl;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 310
    iput-object p2, p0, Lcom/android/server/audio/MicFocusControl$MicFocusDeathHandler;->mCb:Landroid/os/IBinder;

    .line 311
    return-void
.end method


# virtual methods
.method public binderDied()V
    .locals 3

    .line 314
    invoke-static {}, Lcom/android/server/audio/MicFocusControl;->access$000()Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 315
    :try_start_0
    iget-object v1, p0, Lcom/android/server/audio/MicFocusControl$MicFocusDeathHandler;->this$0:Lcom/android/server/audio/MicFocusControl;

    iget-object v2, p0, Lcom/android/server/audio/MicFocusControl$MicFocusDeathHandler;->mCb:Landroid/os/IBinder;

    invoke-static {v1, v2}, Lcom/android/server/audio/MicFocusControl;->access$100(Lcom/android/server/audio/MicFocusControl;Landroid/os/IBinder;)V

    .line 316
    monitor-exit v0

    .line 317
    return-void

    .line 316
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method
