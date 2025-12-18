.class final Lcom/android/server/am/FgsWhileInUseTempAllowList;
.super Ljava/lang/Object;
.source "FgsWhileInUseTempAllowList.java"


# static fields
.field private static final MAX_SIZE:I = 0x64


# instance fields
.field private final mLock:Ljava/lang/Object;

.field private final mTempAllowListFgs:Landroid/util/SparseLongArray;


# direct methods
.method constructor <init>()V
    .locals 1

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    new-instance v0, Landroid/util/SparseLongArray;

    invoke-direct {v0}, Landroid/util/SparseLongArray;-><init>()V

    iput-object v0, p0, Lcom/android/server/am/FgsWhileInUseTempAllowList;->mTempAllowListFgs:Landroid/util/SparseLongArray;

    .line 40
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/android/server/am/FgsWhileInUseTempAllowList;->mLock:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method add(IJ)V
    .locals 11
    .param p1, "uid"    # I
    .param p2, "durationMs"    # J

    .line 43
    iget-object v0, p0, Lcom/android/server/am/FgsWhileInUseTempAllowList;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 44
    const-wide/16 v1, 0x0

    cmp-long v1, p2, v1

    if-gtz v1, :cond_0

    .line 45
    :try_start_0
    const-string v1, "ActivityManager"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "FgsWhileInUseTempAllowList bad duration:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, " uid: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 47
    monitor-exit v0

    return-void

    .line 50
    :cond_0
    iget-object v1, p0, Lcom/android/server/am/FgsWhileInUseTempAllowList;->mTempAllowListFgs:Landroid/util/SparseLongArray;

    invoke-virtual {v1}, Landroid/util/SparseLongArray;->size()I

    move-result v1

    .line 51
    .local v1, "size":I
    const/16 v2, 0x64

    if-le v1, v2, :cond_1

    .line 52
    const-string v3, "ActivityManager"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "FgsWhileInUseTempAllowList length:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " exceeds "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 55
    :cond_1
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    .line 56
    .local v2, "now":J
    iget-object v4, p0, Lcom/android/server/am/FgsWhileInUseTempAllowList;->mTempAllowListFgs:Landroid/util/SparseLongArray;

    invoke-virtual {v4}, Landroid/util/SparseLongArray;->size()I

    move-result v4

    add-int/lit8 v4, v4, -0x1

    .local v4, "index":I
    :goto_0
    if-ltz v4, :cond_3

    .line 57
    iget-object v5, p0, Lcom/android/server/am/FgsWhileInUseTempAllowList;->mTempAllowListFgs:Landroid/util/SparseLongArray;

    invoke-virtual {v5, v4}, Landroid/util/SparseLongArray;->valueAt(I)J

    move-result-wide v5

    cmp-long v5, v5, v2

    if-gez v5, :cond_2

    .line 58
    iget-object v5, p0, Lcom/android/server/am/FgsWhileInUseTempAllowList;->mTempAllowListFgs:Landroid/util/SparseLongArray;

    invoke-virtual {v5, v4}, Landroid/util/SparseLongArray;->removeAt(I)V

    .line 56
    :cond_2
    add-int/lit8 v4, v4, -0x1

    goto :goto_0

    .line 61
    .end local v4    # "index":I
    :cond_3
    iget-object v4, p0, Lcom/android/server/am/FgsWhileInUseTempAllowList;->mTempAllowListFgs:Landroid/util/SparseLongArray;

    const-wide/16 v5, -0x1

    invoke-virtual {v4, p1, v5, v6}, Landroid/util/SparseLongArray;->get(IJ)J

    move-result-wide v7

    .line 62
    .local v7, "existingExpirationTime":J
    add-long v9, v2, p2

    .line 63
    .local v9, "expirationTime":J
    cmp-long v4, v7, v5

    if-eqz v4, :cond_4

    cmp-long v4, v7, v9

    if-gez v4, :cond_5

    .line 64
    :cond_4
    iget-object v4, p0, Lcom/android/server/am/FgsWhileInUseTempAllowList;->mTempAllowListFgs:Landroid/util/SparseLongArray;

    invoke-virtual {v4, p1, v9, v10}, Landroid/util/SparseLongArray;->put(IJ)V

    .line 66
    .end local v1    # "size":I
    .end local v2    # "now":J
    .end local v7    # "existingExpirationTime":J
    .end local v9    # "expirationTime":J
    :cond_5
    monitor-exit v0

    .line 67
    return-void

    .line 66
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method isAllowed(I)Z
    .locals 7
    .param p1, "uid"    # I

    .line 70
    iget-object v0, p0, Lcom/android/server/am/FgsWhileInUseTempAllowList;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 71
    :try_start_0
    iget-object v1, p0, Lcom/android/server/am/FgsWhileInUseTempAllowList;->mTempAllowListFgs:Landroid/util/SparseLongArray;

    invoke-virtual {v1, p1}, Landroid/util/SparseLongArray;->indexOfKey(I)I

    move-result v1

    .line 72
    .local v1, "index":I
    const/4 v2, 0x0

    if-gez v1, :cond_0

    .line 73
    monitor-exit v0

    return v2

    .line 74
    :cond_0
    iget-object v3, p0, Lcom/android/server/am/FgsWhileInUseTempAllowList;->mTempAllowListFgs:Landroid/util/SparseLongArray;

    invoke-virtual {v3, v1}, Landroid/util/SparseLongArray;->valueAt(I)J

    move-result-wide v3

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v5

    cmp-long v3, v3, v5

    if-gez v3, :cond_1

    .line 75
    iget-object v3, p0, Lcom/android/server/am/FgsWhileInUseTempAllowList;->mTempAllowListFgs:Landroid/util/SparseLongArray;

    invoke-virtual {v3, v1}, Landroid/util/SparseLongArray;->removeAt(I)V

    .line 76
    monitor-exit v0

    return v2

    .line 78
    :cond_1
    const/4 v2, 0x1

    monitor-exit v0

    return v2

    .line 80
    .end local v1    # "index":I
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method
