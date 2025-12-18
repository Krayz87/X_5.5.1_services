.class public final Lcom/android/server/am/OomAdjuster;
.super Ljava/lang/Object;
.source "OomAdjuster.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/am/OomAdjuster$ComputeOomAdjWindowCallback;
    }
.end annotation


# static fields
.field static final CAMERA_MICROPHONE_CAPABILITY_CHANGE_ID:J = 0x81e8a55L

.field static final OOM_ADJ_REASON_ACTIVITY:Ljava/lang/String; = "updateOomAdj_activityChange"

.field static final OOM_ADJ_REASON_BIND_SERVICE:Ljava/lang/String; = "updateOomAdj_bindService"

.field static final OOM_ADJ_REASON_FINISH_RECEIVER:Ljava/lang/String; = "updateOomAdj_finishReceiver"

.field static final OOM_ADJ_REASON_GET_PROVIDER:Ljava/lang/String; = "updateOomAdj_getProvider"

.field static final OOM_ADJ_REASON_METHOD:Ljava/lang/String; = "updateOomAdj"

.field static final OOM_ADJ_REASON_NONE:Ljava/lang/String; = "updateOomAdj_meh"

.field static final OOM_ADJ_REASON_PROCESS_BEGIN:Ljava/lang/String; = "updateOomAdj_processBegin"

.field static final OOM_ADJ_REASON_PROCESS_END:Ljava/lang/String; = "updateOomAdj_processEnd"

.field static final OOM_ADJ_REASON_REMOVE_PROVIDER:Ljava/lang/String; = "updateOomAdj_removeProvider"

.field static final OOM_ADJ_REASON_START_RECEIVER:Ljava/lang/String; = "updateOomAdj_startReceiver"

.field static final OOM_ADJ_REASON_START_SERVICE:Ljava/lang/String; = "updateOomAdj_startService"

.field static final OOM_ADJ_REASON_UI_VISIBILITY:Ljava/lang/String; = "updateOomAdj_uiVisibility"

.field static final OOM_ADJ_REASON_UNBIND_SERVICE:Ljava/lang/String; = "updateOomAdj_unbindService"

.field static final OOM_ADJ_REASON_WHITELIST:Ljava/lang/String; = "updateOomAdj_whitelistChange"

.field static final PROCESS_CAPABILITY_CHANGE_ID:J = 0x81f62a4L

.field private static final TAG:Ljava/lang/String; = "OomAdjuster"


# instance fields
.field mActiveUids:Lcom/android/server/am/ActiveUids;

.field mAdjSeq:I

.field mCachedAppOptimizer:Lcom/android/server/am/CachedAppOptimizer;

.field mConstants:Lcom/android/server/am/ActivityManagerConstants;

.field mLocalPowerManager:Landroid/os/PowerManagerInternal;

.field mNewNumAServiceProcs:I

.field mNewNumServiceProcs:I

.field mNumCachedHiddenProcs:I

.field mNumNonCachedProcs:I

.field mNumServiceProcs:I

.field private final mNumSlots:I

.field private final mPlatformCompat:Lcom/android/internal/compat/IPlatformCompat;

.field private final mProcessGroupHandler:Landroid/os/Handler;

.field private final mProcessList:Lcom/android/server/am/ProcessList;

.field private final mService:Lcom/android/server/am/ActivityManagerService;

.field private mTmpBecameIdle:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/android/server/am/UidRecord;",
            ">;"
        }
    .end annotation
.end field

.field private final mTmpBroadcastQueue:Landroid/util/ArraySet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArraySet<",
            "Lcom/android/server/am/BroadcastQueue;",
            ">;"
        }
    .end annotation
.end field

.field private final mTmpComputeOomAdjWindowCallback:Lcom/android/server/am/OomAdjuster$ComputeOomAdjWindowCallback;

.field final mTmpLong:[J

.field private mTmpProcessList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/android/server/am/ProcessRecord;",
            ">;"
        }
    .end annotation
.end field

.field private mTmpQueue:Ljava/util/ArrayDeque;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayDeque<",
            "Lcom/android/server/am/ProcessRecord;",
            ">;"
        }
    .end annotation
.end field

.field private mTmpUidRecords:Lcom/android/server/am/ActiveUids;


# direct methods
.method constructor <init>(Lcom/android/server/am/ActivityManagerService;Lcom/android/server/am/ProcessList;Lcom/android/server/am/ActiveUids;)V
    .locals 1
    .param p1, "service"    # Lcom/android/server/am/ActivityManagerService;
    .param p2, "processList"    # Lcom/android/server/am/ProcessList;
    .param p3, "activeUids"    # Lcom/android/server/am/ActiveUids;

    .line 220
    invoke-static {}, Lcom/android/server/am/OomAdjuster;->createAdjusterThread()Lcom/android/server/ServiceThread;

    move-result-object v0

    invoke-direct {p0, p1, p2, p3, v0}, Lcom/android/server/am/OomAdjuster;-><init>(Lcom/android/server/am/ActivityManagerService;Lcom/android/server/am/ProcessList;Lcom/android/server/am/ActiveUids;Lcom/android/server/ServiceThread;)V

    .line 221
    return-void
.end method

.method constructor <init>(Lcom/android/server/am/ActivityManagerService;Lcom/android/server/am/ProcessList;Lcom/android/server/am/ActiveUids;Lcom/android/server/ServiceThread;)V
    .locals 4
    .param p1, "service"    # Lcom/android/server/am/ActivityManagerService;
    .param p2, "processList"    # Lcom/android/server/am/ProcessList;
    .param p3, "activeUids"    # Lcom/android/server/am/ActiveUids;
    .param p4, "adjusterThread"    # Lcom/android/server/ServiceThread;

    .line 235
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 170
    const/4 v0, 0x3

    new-array v0, v0, [J

    iput-object v0, p0, Lcom/android/server/am/OomAdjuster;->mTmpLong:[J

    .line 175
    const/4 v0, 0x0

    iput v0, p0, Lcom/android/server/am/OomAdjuster;->mAdjSeq:I

    .line 181
    iput v0, p0, Lcom/android/server/am/OomAdjuster;->mNumServiceProcs:I

    .line 182
    iput v0, p0, Lcom/android/server/am/OomAdjuster;->mNewNumAServiceProcs:I

    .line 183
    iput v0, p0, Lcom/android/server/am/OomAdjuster;->mNewNumServiceProcs:I

    .line 189
    iput v0, p0, Lcom/android/server/am/OomAdjuster;->mNumNonCachedProcs:I

    .line 195
    iput v0, p0, Lcom/android/server/am/OomAdjuster;->mNumCachedHiddenProcs:I

    .line 206
    new-instance v1, Landroid/util/ArraySet;

    invoke-direct {v1}, Landroid/util/ArraySet;-><init>()V

    iput-object v1, p0, Lcom/android/server/am/OomAdjuster;->mTmpBroadcastQueue:Landroid/util/ArraySet;

    .line 212
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/android/server/am/OomAdjuster;->mTmpProcessList:Ljava/util/ArrayList;

    .line 213
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/android/server/am/OomAdjuster;->mTmpBecameIdle:Ljava/util/ArrayList;

    .line 1011
    new-instance v1, Lcom/android/server/am/OomAdjuster$ComputeOomAdjWindowCallback;

    invoke-direct {v1, p0}, Lcom/android/server/am/OomAdjuster$ComputeOomAdjWindowCallback;-><init>(Lcom/android/server/am/OomAdjuster;)V

    iput-object v1, p0, Lcom/android/server/am/OomAdjuster;->mTmpComputeOomAdjWindowCallback:Lcom/android/server/am/OomAdjuster$ComputeOomAdjWindowCallback;

    .line 236
    iput-object p1, p0, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    .line 237
    iput-object p2, p0, Lcom/android/server/am/OomAdjuster;->mProcessList:Lcom/android/server/am/ProcessList;

    .line 238
    iput-object p3, p0, Lcom/android/server/am/OomAdjuster;->mActiveUids:Lcom/android/server/am/ActiveUids;

    .line 240
    const-class v1, Landroid/os/PowerManagerInternal;

    invoke-static {v1}, Lcom/android/server/LocalServices;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/PowerManagerInternal;

    iput-object v1, p0, Lcom/android/server/am/OomAdjuster;->mLocalPowerManager:Landroid/os/PowerManagerInternal;

    .line 241
    iget-object v1, p0, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v1, v1, Lcom/android/server/am/ActivityManagerService;->mConstants:Lcom/android/server/am/ActivityManagerConstants;

    iput-object v1, p0, Lcom/android/server/am/OomAdjuster;->mConstants:Lcom/android/server/am/ActivityManagerConstants;

    .line 242
    new-instance v1, Lcom/android/server/am/CachedAppOptimizer;

    iget-object v2, p0, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    invoke-direct {v1, v2}, Lcom/android/server/am/CachedAppOptimizer;-><init>(Lcom/android/server/am/ActivityManagerService;)V

    iput-object v1, p0, Lcom/android/server/am/OomAdjuster;->mCachedAppOptimizer:Lcom/android/server/am/CachedAppOptimizer;

    .line 244
    new-instance v1, Landroid/os/Handler;

    invoke-virtual {p4}, Lcom/android/server/ServiceThread;->getLooper()Landroid/os/Looper;

    move-result-object v2

    sget-object v3, Lcom/android/server/am/-$$Lambda$OomAdjuster$co9XgUOJFi5BsFaUpo-gdH0hsrA;->INSTANCE:Lcom/android/server/am/-$$Lambda$OomAdjuster$co9XgUOJFi5BsFaUpo-gdH0hsrA;

    invoke-direct {v1, v2, v3}, Landroid/os/Handler;-><init>(Landroid/os/Looper;Landroid/os/Handler$Callback;)V

    iput-object v1, p0, Lcom/android/server/am/OomAdjuster;->mProcessGroupHandler:Landroid/os/Handler;

    .line 262
    new-instance v1, Lcom/android/server/am/ActiveUids;

    invoke-direct {v1, p1, v0}, Lcom/android/server/am/ActiveUids;-><init>(Lcom/android/server/am/ActivityManagerService;Z)V

    iput-object v1, p0, Lcom/android/server/am/OomAdjuster;->mTmpUidRecords:Lcom/android/server/am/ActiveUids;

    .line 263
    new-instance v0, Ljava/util/ArrayDeque;

    iget-object v1, p0, Lcom/android/server/am/OomAdjuster;->mConstants:Lcom/android/server/am/ActivityManagerConstants;

    iget v1, v1, Lcom/android/server/am/ActivityManagerConstants;->CUR_MAX_CACHED_PROCESSES:I

    shl-int/lit8 v1, v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/ArrayDeque;-><init>(I)V

    iput-object v0, p0, Lcom/android/server/am/OomAdjuster;->mTmpQueue:Ljava/util/ArrayDeque;

    .line 264
    const/16 v0, 0xa

    iput v0, p0, Lcom/android/server/am/OomAdjuster;->mNumSlots:I

    .line 266
    const-string/jumbo v0, "platform_compat"

    invoke-static {v0}, Landroid/os/ServiceManager;->getService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    .line 267
    .local v0, "b":Landroid/os/IBinder;
    invoke-static {v0}, Lcom/android/internal/compat/IPlatformCompat$Stub;->asInterface(Landroid/os/IBinder;)Lcom/android/internal/compat/IPlatformCompat;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/am/OomAdjuster;->mPlatformCompat:Lcom/android/internal/compat/IPlatformCompat;

    .line 268
    return-void
.end method

.method static synthetic access$000(Lcom/android/server/am/OomAdjuster;)Lcom/android/server/am/ActivityManagerService;
    .locals 1
    .param p0, "x0"    # Lcom/android/server/am/OomAdjuster;

    .line 117
    iget-object v0, p0, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    return-object v0
.end method

.method private final applyOomAdjLocked(Lcom/android/server/am/ProcessRecord;ZJJ)Z
    .locals 17
    .param p1, "app"    # Lcom/android/server/am/ProcessRecord;
    .param p2, "doingAll"    # Z
    .param p3, "now"    # J
    .param p5, "nowElapsed"    # J

    .line 2151
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-wide/from16 v9, p3

    move-wide/from16 v11, p5

    const/4 v3, 0x1

    .line 2153
    .local v3, "success":Z
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/am/ProcessRecord;->getCurRawAdj()I

    move-result v0

    iget v4, v2, Lcom/android/server/am/ProcessRecord;->setRawAdj:I

    if-eq v0, v4, :cond_0

    .line 2154
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/am/ProcessRecord;->getCurRawAdj()I

    move-result v0

    iput v0, v2, Lcom/android/server/am/ProcessRecord;->setRawAdj:I

    .line 2157
    :cond_0
    const/4 v4, 0x0

    .line 2160
    .local v4, "changes":I
    iget-object v0, v1, Lcom/android/server/am/OomAdjuster;->mCachedAppOptimizer:Lcom/android/server/am/CachedAppOptimizer;

    invoke-virtual {v0}, Lcom/android/server/am/CachedAppOptimizer;->useCompaction()Z

    move-result v0

    const/4 v13, 0x1

    if-eqz v0, :cond_6

    iget-object v0, v1, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-boolean v0, v0, Lcom/android/server/am/ActivityManagerService;->mBooted:Z

    if-eqz v0, :cond_6

    .line 2162
    iget v0, v2, Lcom/android/server/am/ProcessRecord;->curAdj:I

    iget v5, v2, Lcom/android/server/am/ProcessRecord;->setAdj:I

    if-eq v0, v5, :cond_4

    .line 2166
    iget v0, v2, Lcom/android/server/am/ProcessRecord;->setAdj:I

    const/16 v5, 0xc8

    if-gt v0, v5, :cond_2

    iget v0, v2, Lcom/android/server/am/ProcessRecord;->curAdj:I

    const/16 v5, 0x2bc

    if-eq v0, v5, :cond_1

    iget v0, v2, Lcom/android/server/am/ProcessRecord;->curAdj:I

    const/16 v5, 0x258

    if-ne v0, v5, :cond_2

    .line 2169
    :cond_1
    iget-object v0, v1, Lcom/android/server/am/OomAdjuster;->mCachedAppOptimizer:Lcom/android/server/am/CachedAppOptimizer;

    invoke-virtual {v0, v2}, Lcom/android/server/am/CachedAppOptimizer;->compactAppSome(Lcom/android/server/am/ProcessRecord;)V

    goto :goto_0

    .line 2170
    :cond_2
    iget v0, v2, Lcom/android/server/am/ProcessRecord;->setAdj:I

    const/16 v5, 0x3e7

    const/16 v6, 0x384

    if-lt v0, v6, :cond_3

    iget v0, v2, Lcom/android/server/am/ProcessRecord;->setAdj:I

    if-le v0, v5, :cond_6

    :cond_3
    iget v0, v2, Lcom/android/server/am/ProcessRecord;->curAdj:I

    if-lt v0, v6, :cond_6

    iget v0, v2, Lcom/android/server/am/ProcessRecord;->curAdj:I

    if-gt v0, v5, :cond_6

    .line 2174
    iget-object v0, v1, Lcom/android/server/am/OomAdjuster;->mCachedAppOptimizer:Lcom/android/server/am/CachedAppOptimizer;

    invoke-virtual {v0, v2}, Lcom/android/server/am/CachedAppOptimizer;->compactAppFull(Lcom/android/server/am/ProcessRecord;)V

    goto :goto_0

    .line 2176
    :cond_4
    iget-object v0, v1, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    iget v0, v0, Lcom/android/server/am/ActivityManagerService;->mWakefulness:I

    if-eq v0, v13, :cond_5

    iget v0, v2, Lcom/android/server/am/ProcessRecord;->setAdj:I

    if-gez v0, :cond_5

    iget-object v0, v1, Lcom/android/server/am/OomAdjuster;->mCachedAppOptimizer:Lcom/android/server/am/CachedAppOptimizer;

    .line 2182
    invoke-virtual {v0, v2, v9, v10}, Lcom/android/server/am/CachedAppOptimizer;->shouldCompactPersistent(Lcom/android/server/am/ProcessRecord;J)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 2183
    iget-object v0, v1, Lcom/android/server/am/OomAdjuster;->mCachedAppOptimizer:Lcom/android/server/am/CachedAppOptimizer;

    invoke-virtual {v0, v2}, Lcom/android/server/am/CachedAppOptimizer;->compactAppPersistent(Lcom/android/server/am/ProcessRecord;)V

    goto :goto_0

    .line 2184
    :cond_5
    iget-object v0, v1, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    iget v0, v0, Lcom/android/server/am/ActivityManagerService;->mWakefulness:I

    if-eq v0, v13, :cond_6

    .line 2185
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/am/ProcessRecord;->getCurProcState()I

    move-result v0

    const/4 v5, 0x5

    if-ne v0, v5, :cond_6

    iget-object v0, v1, Lcom/android/server/am/OomAdjuster;->mCachedAppOptimizer:Lcom/android/server/am/CachedAppOptimizer;

    .line 2187
    invoke-virtual {v0, v2, v9, v10}, Lcom/android/server/am/CachedAppOptimizer;->shouldCompactBFGS(Lcom/android/server/am/ProcessRecord;J)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 2188
    iget-object v0, v1, Lcom/android/server/am/OomAdjuster;->mCachedAppOptimizer:Lcom/android/server/am/CachedAppOptimizer;

    invoke-virtual {v0, v2}, Lcom/android/server/am/CachedAppOptimizer;->compactAppBfgs(Lcom/android/server/am/ProcessRecord;)V

    .line 2192
    :cond_6
    :goto_0
    iget v0, v2, Lcom/android/server/am/ProcessRecord;->curAdj:I

    iget v5, v2, Lcom/android/server/am/ProcessRecord;->setAdj:I

    if-eq v0, v5, :cond_7

    .line 2193
    iget v0, v2, Lcom/android/server/am/ProcessRecord;->pid:I

    iget v5, v2, Lcom/android/server/am/ProcessRecord;->uid:I

    iget v6, v2, Lcom/android/server/am/ProcessRecord;->curAdj:I

    invoke-static {v0, v5, v6}, Lcom/android/server/am/ProcessList;->setOomAdj(III)V

    .line 2195
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Set "

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, v2, Lcom/android/server/am/ProcessRecord;->pid:I

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " "

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v2, Lcom/android/server/am/ProcessRecord;->processName:Ljava/lang/String;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " adj "

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, v2, Lcom/android/server/am/ProcessRecord;->curAdj:I

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ": "

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v2, Lcom/android/server/am/ProcessRecord;->adjType:Ljava/lang/String;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2197
    .local v0, "msg":Ljava/lang/String;
    const-string v5, "ActivityManager"

    invoke-virtual {v1, v5, v0}, Lcom/android/server/am/OomAdjuster;->reportOomAdjMessageLocked(Ljava/lang/String;Ljava/lang/String;)V

    .line 2199
    .end local v0    # "msg":Ljava/lang/String;
    iget v0, v2, Lcom/android/server/am/ProcessRecord;->curAdj:I

    iput v0, v2, Lcom/android/server/am/ProcessRecord;->setAdj:I

    .line 2200
    const/16 v0, -0x2710

    iput v0, v2, Lcom/android/server/am/ProcessRecord;->verifiedAdj:I

    .line 2201
    iget-object v5, v1, Lcom/android/server/am/OomAdjuster;->mCachedAppOptimizer:Lcom/android/server/am/CachedAppOptimizer;

    monitor-enter v5

    .line 2202
    :try_start_0
    iget v0, v2, Lcom/android/server/am/ProcessRecord;->setAdj:I

    iput v0, v2, Lcom/android/server/am/ProcessRecord;->mSetAdjForCompact:I

    .line 2203
    monitor-exit v5

    goto :goto_1

    :catchall_0
    move-exception v0

    monitor-exit v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0

    .line 2206
    :cond_7
    :goto_1
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/am/ProcessRecord;->getCurrentSchedulingGroup()I

    move-result v14

    .line 2207
    .local v14, "curSchedGroup":I
    iget v0, v2, Lcom/android/server/am/ProcessRecord;->setSchedGroup:I

    const/16 v15, 0xa

    const/4 v7, 0x0

    if-eq v0, v14, :cond_10

    .line 2208
    iget v5, v2, Lcom/android/server/am/ProcessRecord;->setSchedGroup:I

    .line 2209
    .local v5, "oldSchedGroup":I
    iput v14, v2, Lcom/android/server/am/ProcessRecord;->setSchedGroup:I

    .line 2211
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Setting sched group of "

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, v2, Lcom/android/server/am/ProcessRecord;->processName:Ljava/lang/String;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " to "

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, ": "

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, v2, Lcom/android/server/am/ProcessRecord;->adjType:Ljava/lang/String;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2213
    .restart local v0    # "msg":Ljava/lang/String;
    const-string v6, "ActivityManager"

    invoke-virtual {v1, v6, v0}, Lcom/android/server/am/OomAdjuster;->reportOomAdjMessageLocked(Ljava/lang/String;Ljava/lang/String;)V

    .line 2215
    .end local v0    # "msg":Ljava/lang/String;
    iget-object v0, v2, Lcom/android/server/am/ProcessRecord;->waitingToKill:Ljava/lang/String;

    if-eqz v0, :cond_8

    iget-object v0, v2, Lcom/android/server/am/ProcessRecord;->curReceivers:Landroid/util/ArraySet;

    invoke-virtual {v0}, Landroid/util/ArraySet;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_8

    iget v0, v2, Lcom/android/server/am/ProcessRecord;->setSchedGroup:I

    if-nez v0, :cond_8

    .line 2217
    iget-object v0, v2, Lcom/android/server/am/ProcessRecord;->waitingToKill:Ljava/lang/String;

    invoke-virtual {v2, v0, v15, v7, v13}, Lcom/android/server/am/ProcessRecord;->kill(Ljava/lang/String;IIZ)V

    .line 2219
    const/4 v3, 0x0

    move v13, v3

    goto/16 :goto_6

    .line 2222
    :cond_8
    const/4 v0, 0x3

    if-eqz v14, :cond_b

    if-eq v14, v13, :cond_a

    if-eq v14, v0, :cond_9

    const/4 v6, 0x4

    if-eq v14, v6, :cond_9

    .line 2234
    const/4 v6, -0x1

    .local v6, "processGroup":I
    goto :goto_2

    .line 2228
    .end local v6    # "processGroup":I
    :cond_9
    const/4 v6, 0x5

    .line 2229
    .restart local v6    # "processGroup":I
    goto :goto_2

    .line 2231
    .end local v6    # "processGroup":I
    :cond_a
    const/4 v6, 0x7

    .line 2232
    .restart local v6    # "processGroup":I
    goto :goto_2

    .line 2224
    .end local v6    # "processGroup":I
    :cond_b
    const/4 v6, 0x0

    .line 2225
    .restart local v6    # "processGroup":I
    nop

    .line 2237
    :goto_2
    iget-object v8, v1, Lcom/android/server/am/OomAdjuster;->mProcessGroupHandler:Landroid/os/Handler;

    iget v15, v2, Lcom/android/server/am/ProcessRecord;->pid:I

    iget-object v13, v2, Lcom/android/server/am/ProcessRecord;->processName:Ljava/lang/String;

    invoke-virtual {v8, v7, v15, v6, v13}, Landroid/os/Handler;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v13

    invoke-virtual {v8, v13}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 2240
    if-ne v14, v0, :cond_d

    .line 2242
    if-eq v5, v0, :cond_10

    .line 2243
    :try_start_1
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/am/ProcessRecord;->getWindowProcessController()Lcom/android/server/wm/WindowProcessController;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wm/WindowProcessController;->onTopProcChanged()V

    .line 2244
    iget-object v0, v1, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-boolean v0, v0, Lcom/android/server/am/ActivityManagerService;->mUseFifoUiScheduling:Z

    if-eqz v0, :cond_c

    .line 2246
    iget v0, v2, Lcom/android/server/am/ProcessRecord;->pid:I

    invoke-static {v0}, Landroid/os/Process;->getThreadPriority(I)I

    move-result v0

    iput v0, v2, Lcom/android/server/am/ProcessRecord;->savedPriority:I

    .line 2247
    iget v0, v2, Lcom/android/server/am/ProcessRecord;->pid:I

    const/4 v8, 0x1

    invoke-static {v0, v8}, Lcom/android/server/am/ActivityManagerService;->scheduleAsFifoPriority(IZ)Z

    .line 2248
    iget v0, v2, Lcom/android/server/am/ProcessRecord;->renderThreadTid:I

    if-eqz v0, :cond_10

    .line 2249
    iget v0, v2, Lcom/android/server/am/ProcessRecord;->renderThreadTid:I

    const/4 v8, 0x1

    invoke-static {v0, v8}, Lcom/android/server/am/ActivityManagerService;->scheduleAsFifoPriority(IZ)Z

    goto/16 :goto_5

    .line 2262
    :cond_c
    iget v0, v2, Lcom/android/server/am/ProcessRecord;->pid:I

    const/16 v8, -0xa

    invoke-static {v0, v8}, Landroid/os/Process;->setThreadPriority(II)V

    .line 2263
    iget v0, v2, Lcom/android/server/am/ProcessRecord;->renderThreadTid:I
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    if-eqz v0, :cond_10

    .line 2265
    :try_start_2
    iget v0, v2, Lcom/android/server/am/ProcessRecord;->renderThreadTid:I

    invoke-static {v0, v8}, Landroid/os/Process;->setThreadPriority(II)V
    :try_end_2
    .catch Ljava/lang/IllegalArgumentException; {:try_start_2 .. :try_end_2} :catch_0
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_3

    .line 2267
    :catch_0
    move-exception v0

    .line 2269
    :goto_3
    goto :goto_5

    .line 2301
    :catch_1
    move-exception v0

    goto :goto_5

    .line 2273
    :cond_d
    if-ne v5, v0, :cond_10

    if-eq v14, v0, :cond_10

    .line 2275
    :try_start_3
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/am/ProcessRecord;->getWindowProcessController()Lcom/android/server/wm/WindowProcessController;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wm/WindowProcessController;->onTopProcChanged()V

    .line 2276
    iget-object v0, v1, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-boolean v0, v0, Lcom/android/server/am/ActivityManagerService;->mUseFifoUiScheduling:Z
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1

    if-eqz v0, :cond_f

    .line 2279
    :try_start_4
    iget v0, v2, Lcom/android/server/am/ProcessRecord;->pid:I

    invoke-static {v0, v7, v7}, Landroid/os/Process;->setThreadScheduler(III)V

    .line 2280
    iget v0, v2, Lcom/android/server/am/ProcessRecord;->pid:I

    iget v8, v2, Lcom/android/server/am/ProcessRecord;->savedPriority:I

    invoke-static {v0, v8}, Landroid/os/Process;->setThreadPriority(II)V

    .line 2281
    iget v0, v2, Lcom/android/server/am/ProcessRecord;->renderThreadTid:I

    if-eqz v0, :cond_e

    .line 2282
    iget v0, v2, Lcom/android/server/am/ProcessRecord;->renderThreadTid:I

    invoke-static {v0, v7, v7}, Landroid/os/Process;->setThreadScheduler(III)V
    :try_end_4
    .catch Ljava/lang/IllegalArgumentException; {:try_start_4 .. :try_end_4} :catch_3
    .catch Ljava/lang/SecurityException; {:try_start_4 .. :try_end_4} :catch_2
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_1

    .line 2291
    :cond_e
    goto :goto_4

    .line 2289
    :catch_2
    move-exception v0

    .line 2290
    .local v0, "e":Ljava/lang/SecurityException;
    :try_start_5
    const-string v8, "OomAdjuster"

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "Failed to set scheduling policy, not allowed:\n"

    invoke-virtual {v13, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-static {v8, v13}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 2291
    nop

    .end local v0    # "e":Ljava/lang/SecurityException;
    goto :goto_4

    .line 2285
    :catch_3
    move-exception v0

    .line 2286
    .local v0, "e":Ljava/lang/IllegalArgumentException;
    const-string v8, "OomAdjuster"

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "Failed to set scheduling policy, thread does not exist:\n"

    invoke-virtual {v13, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-static {v8, v13}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 2291
    nop

    .end local v0    # "e":Ljava/lang/IllegalArgumentException;
    goto :goto_4

    .line 2294
    :cond_f
    iget v0, v2, Lcom/android/server/am/ProcessRecord;->pid:I

    invoke-static {v0, v7}, Landroid/os/Process;->setThreadPriority(II)V

    .line 2297
    :goto_4
    iget v0, v2, Lcom/android/server/am/ProcessRecord;->renderThreadTid:I

    if-eqz v0, :cond_10

    .line 2298
    iget v0, v2, Lcom/android/server/am/ProcessRecord;->renderThreadTid:I

    const/4 v8, -0x4

    invoke-static {v0, v8}, Landroid/os/Process;->setThreadPriority(II)V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_1

    .line 2308
    .end local v5    # "oldSchedGroup":I
    .end local v6    # "processGroup":I
    :cond_10
    :goto_5
    move v13, v3

    .end local v3    # "success":Z
    .local v13, "success":Z
    :goto_6
    iget-boolean v0, v2, Lcom/android/server/am/ProcessRecord;->repForegroundActivities:Z

    invoke-virtual/range {p1 .. p1}, Lcom/android/server/am/ProcessRecord;->hasForegroundActivities()Z

    move-result v3

    if-eq v0, v3, :cond_11

    .line 2309
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/am/ProcessRecord;->hasForegroundActivities()Z

    move-result v0

    iput-boolean v0, v2, Lcom/android/server/am/ProcessRecord;->repForegroundActivities:Z

    .line 2310
    or-int/lit8 v4, v4, 0x1

    move v15, v4

    goto :goto_7

    .line 2308
    :cond_11
    move v15, v4

    .line 2313
    .end local v4    # "changes":I
    .local v15, "changes":I
    :goto_7
    invoke-virtual/range {p0 .. p1}, Lcom/android/server/am/OomAdjuster;->updateAppFreezeStateLocked(Lcom/android/server/am/ProcessRecord;)V

    .line 2315
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/am/ProcessRecord;->getReportedProcState()I

    move-result v0

    invoke-virtual/range {p1 .. p1}, Lcom/android/server/am/ProcessRecord;->getCurProcState()I

    move-result v3

    if-eq v0, v3, :cond_12

    .line 2316
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/am/ProcessRecord;->getCurProcState()I

    move-result v0

    invoke-virtual {v2, v0}, Lcom/android/server/am/ProcessRecord;->setReportedProcState(I)V

    .line 2317
    iget-object v0, v2, Lcom/android/server/am/ProcessRecord;->thread:Landroid/app/IApplicationThread;

    if-eqz v0, :cond_12

    .line 2324
    :try_start_6
    iget-object v0, v2, Lcom/android/server/am/ProcessRecord;->thread:Landroid/app/IApplicationThread;

    invoke-virtual/range {p1 .. p1}, Lcom/android/server/am/ProcessRecord;->getReportedProcState()I

    move-result v3

    invoke-interface {v0, v3}, Landroid/app/IApplicationThread;->setProcessState(I)V
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_6 .. :try_end_6} :catch_4

    .line 2326
    goto :goto_8

    .line 2325
    :catch_4
    move-exception v0

    .line 2329
    :cond_12
    :goto_8
    iget v0, v2, Lcom/android/server/am/ProcessRecord;->setProcState:I

    const/16 v3, 0x14

    if-eq v0, v3, :cond_18

    .line 2330
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/am/ProcessRecord;->getCurProcState()I

    move-result v0

    iget v3, v2, Lcom/android/server/am/ProcessRecord;->setProcState:I

    invoke-static {v0, v3}, Lcom/android/server/am/ProcessList;->procStatesDifferForMem(II)Z

    move-result v0

    if-eqz v0, :cond_13

    move/from16 v16, v14

    move v14, v7

    goto :goto_a

    .line 2358
    :cond_13
    iget-wide v3, v2, Lcom/android/server/am/ProcessRecord;->nextPssTime:J

    cmp-long v0, v9, v3

    if-gtz v0, :cond_16

    iget-wide v3, v2, Lcom/android/server/am/ProcessRecord;->lastPssTime:J

    const-wide/32 v5, 0x36ee80

    add-long/2addr v3, v5

    cmp-long v0, v9, v3

    if-lez v0, :cond_15

    iget-wide v3, v2, Lcom/android/server/am/ProcessRecord;->lastStateTime:J

    iget-object v0, v1, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-boolean v0, v0, Lcom/android/server/am/ActivityManagerService;->mTestPssMode:Z

    .line 2359
    invoke-static {v0}, Lcom/android/server/am/ProcessList;->minTimeFromStateChange(Z)J

    move-result-wide v5

    add-long/2addr v3, v5

    cmp-long v0, v9, v3

    if-lez v0, :cond_14

    goto :goto_9

    :cond_14
    move/from16 v16, v14

    move v14, v7

    goto :goto_b

    .line 2358
    :cond_15
    move/from16 v16, v14

    move v14, v7

    goto :goto_b

    .line 2361
    :cond_16
    :goto_9
    iget-object v0, v1, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    iget v3, v2, Lcom/android/server/am/ProcessRecord;->setProcState:I

    invoke-virtual {v0, v2, v3}, Lcom/android/server/am/ActivityManagerService;->requestPssLocked(Lcom/android/server/am/ProcessRecord;I)Z

    move-result v0

    if-eqz v0, :cond_17

    .line 2362
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/am/ProcessRecord;->getCurProcState()I

    move-result v3

    iget-object v4, v2, Lcom/android/server/am/ProcessRecord;->procStateMemTracker:Lcom/android/server/am/ProcessList$ProcStateMemTracker;

    iget-object v0, v1, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-boolean v5, v0, Lcom/android/server/am/ActivityManagerService;->mTestPssMode:Z

    iget-object v0, v1, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v0, v0, Lcom/android/server/am/ActivityManagerService;->mAtmInternal:Lcom/android/server/wm/ActivityTaskManagerInternal;

    .line 2364
    invoke-virtual {v0}, Lcom/android/server/wm/ActivityTaskManagerInternal;->isSleeping()Z

    move-result v6

    .line 2362
    move/from16 v16, v14

    move v14, v7

    .end local v14    # "curSchedGroup":I
    .local v16, "curSchedGroup":I
    move-wide/from16 v7, p3

    invoke-static/range {v3 .. v8}, Lcom/android/server/am/ProcessList;->computeNextPssTime(ILcom/android/server/am/ProcessList$ProcStateMemTracker;ZZJ)J

    move-result-wide v3

    iput-wide v3, v2, Lcom/android/server/am/ProcessRecord;->nextPssTime:J

    goto :goto_b

    .line 2361
    .end local v16    # "curSchedGroup":I
    .restart local v14    # "curSchedGroup":I
    :cond_17
    move/from16 v16, v14

    move v14, v7

    .end local v14    # "curSchedGroup":I
    .restart local v16    # "curSchedGroup":I
    goto :goto_b

    .line 2329
    .end local v16    # "curSchedGroup":I
    .restart local v14    # "curSchedGroup":I
    :cond_18
    move/from16 v16, v14

    move v14, v7

    .line 2349
    .end local v14    # "curSchedGroup":I
    .restart local v16    # "curSchedGroup":I
    :goto_a
    iput-wide v9, v2, Lcom/android/server/am/ProcessRecord;->lastStateTime:J

    .line 2350
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/am/ProcessRecord;->getCurProcState()I

    move-result v3

    iget-object v4, v2, Lcom/android/server/am/ProcessRecord;->procStateMemTracker:Lcom/android/server/am/ProcessList$ProcStateMemTracker;

    iget-object v0, v1, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-boolean v5, v0, Lcom/android/server/am/ActivityManagerService;->mTestPssMode:Z

    iget-object v0, v1, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v0, v0, Lcom/android/server/am/ActivityManagerService;->mAtmInternal:Lcom/android/server/wm/ActivityTaskManagerInternal;

    .line 2352
    invoke-virtual {v0}, Lcom/android/server/wm/ActivityTaskManagerInternal;->isSleeping()Z

    move-result v6

    .line 2350
    move-wide/from16 v7, p3

    invoke-static/range {v3 .. v8}, Lcom/android/server/am/ProcessList;->computeNextPssTime(ILcom/android/server/am/ProcessList$ProcStateMemTracker;ZZJ)J

    move-result-wide v3

    iput-wide v3, v2, Lcom/android/server/am/ProcessRecord;->nextPssTime:J

    .line 2371
    :goto_b
    iget v0, v2, Lcom/android/server/am/ProcessRecord;->setProcState:I

    invoke-virtual/range {p1 .. p1}, Lcom/android/server/am/ProcessRecord;->getCurProcState()I

    move-result v3

    if-eq v0, v3, :cond_1e

    .line 2373
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Proc state change of "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v2, Lcom/android/server/am/ProcessRecord;->processName:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " to "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2374
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/am/ProcessRecord;->getCurProcState()I

    move-result v3

    invoke-static {v3}, Lcom/android/server/am/ProcessList;->makeProcStateString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " ("

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2375
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/am/ProcessRecord;->getCurProcState()I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "): "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v2, Lcom/android/server/am/ProcessRecord;->adjType:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2376
    .local v0, "msg":Ljava/lang/String;
    const-string v3, "ActivityManager"

    invoke-virtual {v1, v3, v0}, Lcom/android/server/am/OomAdjuster;->reportOomAdjMessageLocked(Ljava/lang/String;Ljava/lang/String;)V

    .line 2378
    .end local v0    # "msg":Ljava/lang/String;
    iget v0, v2, Lcom/android/server/am/ProcessRecord;->setProcState:I

    const/16 v3, 0xa

    if-ge v0, v3, :cond_19

    const/4 v7, 0x1

    goto :goto_c

    :cond_19
    move v7, v14

    :goto_c
    move v0, v7

    .line 2379
    .local v0, "setImportant":Z
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/am/ProcessRecord;->getCurProcState()I

    move-result v4

    if-ge v4, v3, :cond_1a

    const/4 v7, 0x1

    goto :goto_d

    :cond_1a
    move v7, v14

    :goto_d
    move v3, v7

    .line 2380
    .local v3, "curImportant":Z
    if-eqz v0, :cond_1b

    if-nez v3, :cond_1b

    .line 2384
    invoke-virtual {v2, v9, v10}, Lcom/android/server/am/ProcessRecord;->setWhenUnimportant(J)V

    .line 2385
    const-wide/16 v4, 0x0

    iput-wide v4, v2, Lcom/android/server/am/ProcessRecord;->lastCpuTime:J

    .line 2389
    :cond_1b
    invoke-direct {v1, v2, v11, v12}, Lcom/android/server/am/OomAdjuster;->maybeUpdateUsageStatsLocked(Lcom/android/server/am/ProcessRecord;J)V

    .line 2391
    invoke-direct {v1, v2, v9, v10}, Lcom/android/server/am/OomAdjuster;->maybeUpdateLastTopTime(Lcom/android/server/am/ProcessRecord;J)V

    .line 2393
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/am/ProcessRecord;->getCurProcState()I

    move-result v4

    iput v4, v2, Lcom/android/server/am/ProcessRecord;->setProcState:I

    .line 2394
    iget v4, v2, Lcom/android/server/am/ProcessRecord;->setProcState:I

    const/16 v5, 0xe

    if-lt v4, v5, :cond_1c

    .line 2395
    iput-boolean v14, v2, Lcom/android/server/am/ProcessRecord;->notCachedSinceIdle:Z

    .line 2397
    :cond_1c
    if-nez p2, :cond_1d

    .line 2398
    iget-object v4, v1, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v5, v4, Lcom/android/server/am/ActivityManagerService;->mProcessStats:Lcom/android/server/am/ProcessStatsService;

    .line 2399
    invoke-virtual {v5}, Lcom/android/server/am/ProcessStatsService;->getMemFactorLocked()I

    move-result v5

    .line 2398
    invoke-virtual {v4, v2, v5, v9, v10}, Lcom/android/server/am/ActivityManagerService;->setProcessTrackerStateLocked(Lcom/android/server/am/ProcessRecord;IJ)V

    goto :goto_e

    .line 2401
    :cond_1d
    const/4 v4, 0x1

    iput-boolean v4, v2, Lcom/android/server/am/ProcessRecord;->procStateChanged:Z

    .line 2403
    .end local v0    # "setImportant":Z
    .end local v3    # "curImportant":Z
    :goto_e
    goto :goto_f

    :cond_1e
    iget-boolean v0, v2, Lcom/android/server/am/ProcessRecord;->reportedInteraction:Z

    if-eqz v0, :cond_1f

    invoke-virtual/range {p1 .. p1}, Lcom/android/server/am/ProcessRecord;->getInteractionEventTime()J

    move-result-wide v3

    sub-long v3, v11, v3

    iget-object v0, v1, Lcom/android/server/am/OomAdjuster;->mConstants:Lcom/android/server/am/ActivityManagerConstants;

    iget-wide v5, v0, Lcom/android/server/am/ActivityManagerConstants;->USAGE_STATS_INTERACTION_INTERVAL:J

    cmp-long v0, v3, v5

    if-lez v0, :cond_1f

    .line 2407
    invoke-direct {v1, v2, v11, v12}, Lcom/android/server/am/OomAdjuster;->maybeUpdateUsageStatsLocked(Lcom/android/server/am/ProcessRecord;J)V

    goto :goto_f

    .line 2408
    :cond_1f
    iget-boolean v0, v2, Lcom/android/server/am/ProcessRecord;->reportedInteraction:Z

    if-nez v0, :cond_20

    invoke-virtual/range {p1 .. p1}, Lcom/android/server/am/ProcessRecord;->getFgInteractionTime()J

    move-result-wide v3

    sub-long v3, v11, v3

    iget-object v0, v1, Lcom/android/server/am/OomAdjuster;->mConstants:Lcom/android/server/am/ActivityManagerConstants;

    iget-wide v5, v0, Lcom/android/server/am/ActivityManagerConstants;->SERVICE_USAGE_INTERACTION_TIME:J

    cmp-long v0, v3, v5

    if-lez v0, :cond_20

    .line 2411
    invoke-direct {v1, v2, v11, v12}, Lcom/android/server/am/OomAdjuster;->maybeUpdateUsageStatsLocked(Lcom/android/server/am/ProcessRecord;J)V

    .line 2414
    :cond_20
    :goto_f
    iget v0, v2, Lcom/android/server/am/ProcessRecord;->curCapability:I

    iget v3, v2, Lcom/android/server/am/ProcessRecord;->setCapability:I

    if-eq v0, v3, :cond_21

    .line 2415
    or-int/lit8 v15, v15, 0x4

    .line 2416
    iget v0, v2, Lcom/android/server/am/ProcessRecord;->curCapability:I

    iput v0, v2, Lcom/android/server/am/ProcessRecord;->setCapability:I

    .line 2419
    :cond_21
    if-eqz v15, :cond_22

    .line 2422
    iget-object v0, v1, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    iget v3, v2, Lcom/android/server/am/ProcessRecord;->pid:I

    iget-object v4, v2, Lcom/android/server/am/ProcessRecord;->info:Landroid/content/pm/ApplicationInfo;

    iget v4, v4, Landroid/content/pm/ApplicationInfo;->uid:I

    .line 2423
    invoke-virtual {v0, v3, v4}, Lcom/android/server/am/ActivityManagerService;->enqueueProcessChangeItemLocked(II)Lcom/android/server/am/ActivityManagerService$ProcessChangeItem;

    move-result-object v0

    .line 2424
    .local v0, "item":Lcom/android/server/am/ActivityManagerService$ProcessChangeItem;
    iget v3, v0, Lcom/android/server/am/ActivityManagerService$ProcessChangeItem;->changes:I

    or-int/2addr v3, v15

    iput v3, v0, Lcom/android/server/am/ActivityManagerService$ProcessChangeItem;->changes:I

    .line 2425
    iget-boolean v3, v2, Lcom/android/server/am/ProcessRecord;->repForegroundActivities:Z

    iput-boolean v3, v0, Lcom/android/server/am/ActivityManagerService$ProcessChangeItem;->foregroundActivities:Z

    .line 2426
    iget v3, v2, Lcom/android/server/am/ProcessRecord;->setCapability:I

    iput v3, v0, Lcom/android/server/am/ActivityManagerService$ProcessChangeItem;->capability:I

    .line 2435
    .end local v0    # "item":Lcom/android/server/am/ActivityManagerService$ProcessChangeItem;
    :cond_22
    return v13
.end method

.method private assignCachedAdjIfNecessary(Ljava/util/ArrayList;)V
    .locals 20
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lcom/android/server/am/ProcessRecord;",
            ">;)V"
        }
    .end annotation

    .line 686
    .local p1, "lruList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/am/ProcessRecord;>;"
    move-object/from16 v0, p0

    invoke-virtual/range {p1 .. p1}, Ljava/util/ArrayList;->size()I

    move-result v1

    .line 690
    .local v1, "numLru":I
    const/16 v2, 0x384

    .line 691
    .local v2, "curCachedAdj":I
    add-int/lit8 v3, v2, 0xa

    .line 692
    .local v3, "nextCachedAdj":I
    const/4 v4, 0x0

    .line 693
    .local v4, "curCachedImpAdj":I
    const/16 v5, 0x389

    .line 694
    .local v5, "curEmptyAdj":I
    add-int/lit8 v6, v5, 0xa

    .line 696
    .local v6, "nextEmptyAdj":I
    iget-object v7, v0, Lcom/android/server/am/OomAdjuster;->mConstants:Lcom/android/server/am/ActivityManagerConstants;

    iget v7, v7, Lcom/android/server/am/ActivityManagerConstants;->CUR_MAX_EMPTY_PROCESSES:I

    .line 697
    .local v7, "emptyProcessLimit":I
    iget-object v8, v0, Lcom/android/server/am/OomAdjuster;->mConstants:Lcom/android/server/am/ActivityManagerConstants;

    iget v8, v8, Lcom/android/server/am/ActivityManagerConstants;->CUR_MAX_CACHED_PROCESSES:I

    sub-int/2addr v8, v7

    .line 703
    .local v8, "cachedProcessLimit":I
    iget v9, v0, Lcom/android/server/am/OomAdjuster;->mNumNonCachedProcs:I

    sub-int v9, v1, v9

    iget v10, v0, Lcom/android/server/am/OomAdjuster;->mNumCachedHiddenProcs:I

    sub-int/2addr v9, v10

    .line 704
    .local v9, "numEmptyProcs":I
    if-le v9, v8, :cond_0

    .line 711
    move v9, v8

    .line 713
    :cond_0
    iget v10, v0, Lcom/android/server/am/OomAdjuster;->mNumCachedHiddenProcs:I

    const/4 v11, 0x1

    if-lez v10, :cond_1

    iget v12, v0, Lcom/android/server/am/OomAdjuster;->mNumSlots:I

    add-int/2addr v10, v12

    sub-int/2addr v10, v11

    goto :goto_0

    :cond_1
    move v10, v11

    :goto_0
    iget v12, v0, Lcom/android/server/am/OomAdjuster;->mNumSlots:I

    div-int/2addr v10, v12

    .line 715
    .local v10, "cachedFactor":I
    if-ge v10, v11, :cond_2

    const/4 v10, 0x1

    .line 717
    :cond_2
    iget v12, v0, Lcom/android/server/am/OomAdjuster;->mNumSlots:I

    add-int v13, v9, v12

    sub-int/2addr v13, v11

    div-int/2addr v13, v12

    .line 718
    .local v13, "emptyFactor":I
    if-ge v13, v11, :cond_3

    const/4 v13, 0x1

    .line 720
    :cond_3
    const/4 v11, -0x1

    .line 721
    .local v11, "stepCached":I
    const/4 v12, -0x1

    .line 722
    .local v12, "stepEmpty":I
    const/4 v14, 0x0

    .line 723
    .local v14, "lastCachedGroup":I
    const/4 v15, 0x0

    .line 724
    .local v15, "lastCachedGroupImportance":I
    const/16 v16, 0x0

    .line 726
    .local v16, "lastCachedGroupUid":I
    add-int/lit8 v17, v1, -0x1

    move/from16 v0, v16

    move/from16 v16, v1

    move/from16 v1, v17

    .local v0, "lastCachedGroupUid":I
    .local v1, "i":I
    .local v16, "numLru":I
    :goto_1
    if-ltz v1, :cond_c

    .line 727
    move/from16 v17, v7

    move-object/from16 v7, p1

    .end local v7    # "emptyProcessLimit":I
    .local v17, "emptyProcessLimit":I
    invoke-virtual {v7, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v18

    move-object/from16 v7, v18

    check-cast v7, Lcom/android/server/am/ProcessRecord;

    .line 730
    .local v7, "app":Lcom/android/server/am/ProcessRecord;
    move/from16 v18, v8

    .end local v8    # "cachedProcessLimit":I
    .local v18, "cachedProcessLimit":I
    iget-boolean v8, v7, Lcom/android/server/am/ProcessRecord;->killedByAm:Z

    if-nez v8, :cond_a

    iget-object v8, v7, Lcom/android/server/am/ProcessRecord;->thread:Landroid/app/IApplicationThread;

    if-eqz v8, :cond_a

    iget v8, v7, Lcom/android/server/am/ProcessRecord;->curAdj:I

    move/from16 v19, v9

    .end local v9    # "numEmptyProcs":I
    .local v19, "numEmptyProcs":I
    const/16 v9, 0x3e9

    if-lt v8, v9, :cond_b

    .line 732
    invoke-virtual {v7}, Lcom/android/server/am/ProcessRecord;->getCurProcState()I

    move-result v8

    packed-switch v8, :pswitch_data_0

    .line 782
    if-eq v5, v6, :cond_9

    .line 783
    add-int/lit8 v12, v12, 0x1

    .line 784
    if-lt v12, v13, :cond_9

    .line 785
    const/4 v12, 0x0

    .line 786
    move v5, v6

    .line 787
    add-int/lit8 v6, v6, 0xa

    .line 788
    const/16 v8, 0x3e7

    if-le v6, v8, :cond_9

    .line 789
    const/16 v6, 0x3e7

    goto :goto_4

    .line 737
    :pswitch_0
    const/4 v8, 0x0

    .line 738
    .local v8, "inGroup":Z
    iget v9, v7, Lcom/android/server/am/ProcessRecord;->connectionGroup:I

    if-eqz v9, :cond_7

    .line 739
    iget v9, v7, Lcom/android/server/am/ProcessRecord;->uid:I

    if-ne v0, v9, :cond_6

    iget v9, v7, Lcom/android/server/am/ProcessRecord;->connectionGroup:I

    if-ne v14, v9, :cond_6

    .line 743
    iget v9, v7, Lcom/android/server/am/ProcessRecord;->connectionImportance:I

    if-le v9, v15, :cond_5

    .line 744
    iget v9, v7, Lcom/android/server/am/ProcessRecord;->connectionImportance:I

    .line 745
    .end local v15    # "lastCachedGroupImportance":I
    .local v9, "lastCachedGroupImportance":I
    if-ge v2, v3, :cond_4

    const/16 v15, 0x3e7

    if-ge v2, v15, :cond_4

    .line 747
    add-int/lit8 v4, v4, 0x1

    move v15, v9

    goto :goto_2

    .line 750
    :cond_4
    move v15, v9

    .end local v9    # "lastCachedGroupImportance":I
    .restart local v15    # "lastCachedGroupImportance":I
    :cond_5
    :goto_2
    const/4 v8, 0x1

    goto :goto_3

    .line 752
    :cond_6
    iget v0, v7, Lcom/android/server/am/ProcessRecord;->uid:I

    .line 753
    iget v14, v7, Lcom/android/server/am/ProcessRecord;->connectionGroup:I

    .line 754
    iget v15, v7, Lcom/android/server/am/ProcessRecord;->connectionImportance:I

    .line 757
    :cond_7
    :goto_3
    if-nez v8, :cond_8

    if-eq v2, v3, :cond_8

    .line 758
    add-int/lit8 v11, v11, 0x1

    .line 759
    const/4 v4, 0x0

    .line 760
    if-lt v11, v10, :cond_8

    .line 761
    const/4 v11, 0x0

    .line 762
    move v2, v3

    .line 763
    add-int/lit8 v3, v3, 0xa

    .line 764
    const/16 v9, 0x3e7

    if-le v3, v9, :cond_8

    .line 765
    const/16 v3, 0x3e7

    .line 772
    :cond_8
    add-int v9, v2, v4

    invoke-virtual {v7, v9}, Lcom/android/server/am/ProcessRecord;->setCurRawAdj(I)V

    .line 773
    add-int v9, v2, v4

    invoke-virtual {v7, v9}, Lcom/android/server/am/ProcessRecord;->modifyRawOomAdj(I)I

    move-result v9

    iput v9, v7, Lcom/android/server/am/ProcessRecord;->curAdj:I

    .line 779
    goto :goto_5

    .line 798
    .end local v8    # "inGroup":Z
    :cond_9
    :goto_4
    invoke-virtual {v7, v5}, Lcom/android/server/am/ProcessRecord;->setCurRawAdj(I)V

    .line 799
    invoke-virtual {v7, v5}, Lcom/android/server/am/ProcessRecord;->modifyRawOomAdj(I)I

    move-result v8

    iput v8, v7, Lcom/android/server/am/ProcessRecord;->curAdj:I

    goto :goto_5

    .line 730
    .end local v19    # "numEmptyProcs":I
    .local v9, "numEmptyProcs":I
    :cond_a
    move/from16 v19, v9

    .line 726
    .end local v7    # "app":Lcom/android/server/am/ProcessRecord;
    .end local v9    # "numEmptyProcs":I
    .restart local v19    # "numEmptyProcs":I
    :cond_b
    :goto_5
    add-int/lit8 v1, v1, -0x1

    move/from16 v7, v17

    move/from16 v8, v18

    move/from16 v9, v19

    goto/16 :goto_1

    .line 809
    .end local v1    # "i":I
    .end local v17    # "emptyProcessLimit":I
    .end local v18    # "cachedProcessLimit":I
    .end local v19    # "numEmptyProcs":I
    .local v7, "emptyProcessLimit":I
    .local v8, "cachedProcessLimit":I
    .restart local v9    # "numEmptyProcs":I
    :cond_c
    return-void

    :pswitch_data_0
    .packed-switch 0x10
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method private final computeOomAdjLocked(Lcom/android/server/am/ProcessRecord;ILcom/android/server/am/ProcessRecord;ZJZZ)Z
    .locals 49
    .param p1, "app"    # Lcom/android/server/am/ProcessRecord;
    .param p2, "cachedAdj"    # I
    .param p3, "topApp"    # Lcom/android/server/am/ProcessRecord;
    .param p4, "doingAll"    # Z
    .param p5, "now"    # J
    .param p7, "cycleReEval"    # Z
    .param p8, "computeClients"    # Z

    .line 1138
    move-object/from16 v10, p0

    move-object/from16 v11, p1

    move-object/from16 v12, p3

    move-wide/from16 v13, p5

    iget v0, v10, Lcom/android/server/am/OomAdjuster;->mAdjSeq:I

    iget v1, v11, Lcom/android/server/am/ProcessRecord;->adjSeq:I

    const/4 v15, 0x1

    const/4 v9, 0x0

    if-ne v0, v1, :cond_1

    .line 1139
    iget v0, v11, Lcom/android/server/am/ProcessRecord;->adjSeq:I

    iget v1, v11, Lcom/android/server/am/ProcessRecord;->completedAdjSeq:I

    if-ne v0, v1, :cond_0

    .line 1141
    return v9

    .line 1145
    :cond_0
    iput-boolean v15, v11, Lcom/android/server/am/ProcessRecord;->containsCycle:Z

    .line 1147
    return v9

    .line 1151
    :cond_1
    iget-object v0, v11, Lcom/android/server/am/ProcessRecord;->thread:Landroid/app/IApplicationThread;

    const/16 v8, 0x13

    if-nez v0, :cond_2

    .line 1152
    iget v0, v10, Lcom/android/server/am/OomAdjuster;->mAdjSeq:I

    iput v0, v11, Lcom/android/server/am/ProcessRecord;->adjSeq:I

    .line 1153
    invoke-virtual {v11, v9}, Lcom/android/server/am/ProcessRecord;->setCurrentSchedulingGroup(I)V

    .line 1154
    invoke-virtual {v11, v8}, Lcom/android/server/am/ProcessRecord;->setCurProcState(I)V

    .line 1155
    const/16 v0, 0x3e7

    iput v0, v11, Lcom/android/server/am/ProcessRecord;->curAdj:I

    .line 1156
    invoke-virtual {v11, v0}, Lcom/android/server/am/ProcessRecord;->setCurRawAdj(I)V

    .line 1157
    iget v0, v11, Lcom/android/server/am/ProcessRecord;->adjSeq:I

    iput v0, v11, Lcom/android/server/am/ProcessRecord;->completedAdjSeq:I

    .line 1158
    iput v9, v11, Lcom/android/server/am/ProcessRecord;->curCapability:I

    .line 1159
    return v9

    .line 1162
    :cond_2
    iput v9, v11, Lcom/android/server/am/ProcessRecord;->adjTypeCode:I

    .line 1163
    const/4 v0, 0x0

    iput-object v0, v11, Lcom/android/server/am/ProcessRecord;->adjSource:Ljava/lang/Object;

    .line 1164
    iput-object v0, v11, Lcom/android/server/am/ProcessRecord;->adjTarget:Ljava/lang/Object;

    .line 1165
    iput-boolean v9, v11, Lcom/android/server/am/ProcessRecord;->empty:Z

    .line 1166
    invoke-virtual {v11, v9}, Lcom/android/server/am/ProcessRecord;->setCached(Z)V

    .line 1167
    iput-boolean v9, v11, Lcom/android/server/am/ProcessRecord;->shouldNotFreeze:Z

    .line 1169
    iget-object v0, v11, Lcom/android/server/am/ProcessRecord;->info:Landroid/content/pm/ApplicationInfo;

    iget v7, v0, Landroid/content/pm/ApplicationInfo;->uid:I

    .line 1170
    .local v7, "appUid":I
    iget-object v0, v10, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    iget v6, v0, Lcom/android/server/am/ActivityManagerService;->mCurOomAdjUid:I

    .line 1172
    .local v6, "logUid":I
    iget v5, v11, Lcom/android/server/am/ProcessRecord;->curAdj:I

    .line 1173
    .local v5, "prevAppAdj":I
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/am/ProcessRecord;->getCurProcState()I

    move-result v4

    .line 1174
    .local v4, "prevProcState":I
    iget v3, v11, Lcom/android/server/am/ProcessRecord;->curCapability:I

    .line 1176
    .local v3, "prevCapability":I
    iget v0, v11, Lcom/android/server/am/ProcessRecord;->maxAdj:I

    const/4 v1, 0x2

    const-string v15, "ActivityManager"

    if-gtz v0, :cond_b

    .line 1179
    if-ne v6, v7, :cond_3

    .line 1180
    iget-object v0, v10, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Making fixed: "

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v15, v2}, Lcom/android/server/am/ActivityManagerService;->reportOomAdjMessageLocked(Ljava/lang/String;Ljava/lang/String;)V

    .line 1182
    :cond_3
    const-string v0, "fixed"

    iput-object v0, v11, Lcom/android/server/am/ProcessRecord;->adjType:Ljava/lang/String;

    .line 1183
    iget v0, v10, Lcom/android/server/am/OomAdjuster;->mAdjSeq:I

    iput v0, v11, Lcom/android/server/am/ProcessRecord;->adjSeq:I

    .line 1184
    iget v0, v11, Lcom/android/server/am/ProcessRecord;->maxAdj:I

    invoke-virtual {v11, v0}, Lcom/android/server/am/ProcessRecord;->setCurRawAdj(I)V

    .line 1185
    invoke-virtual {v11, v9}, Lcom/android/server/am/ProcessRecord;->setHasForegroundActivities(Z)V

    .line 1186
    invoke-virtual {v11, v1}, Lcom/android/server/am/ProcessRecord;->setCurrentSchedulingGroup(I)V

    .line 1187
    const/4 v2, 0x7

    iput v2, v11, Lcom/android/server/am/ProcessRecord;->curCapability:I

    .line 1188
    invoke-virtual {v11, v9}, Lcom/android/server/am/ProcessRecord;->setCurProcState(I)V

    .line 1193
    const/4 v1, 0x1

    iput-boolean v1, v11, Lcom/android/server/am/ProcessRecord;->systemNoUi:Z

    .line 1194
    if-ne v11, v12, :cond_4

    .line 1195
    iput-boolean v9, v11, Lcom/android/server/am/ProcessRecord;->systemNoUi:Z

    .line 1196
    const/4 v1, 0x3

    invoke-virtual {v11, v1}, Lcom/android/server/am/ProcessRecord;->setCurrentSchedulingGroup(I)V

    .line 1197
    const-string/jumbo v0, "pers-top-activity"

    iput-object v0, v11, Lcom/android/server/am/ProcessRecord;->adjType:Ljava/lang/String;

    goto :goto_0

    .line 1198
    :cond_4
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/am/ProcessRecord;->hasTopUi()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 1200
    iput-boolean v9, v11, Lcom/android/server/am/ProcessRecord;->systemNoUi:Z

    .line 1201
    const-string/jumbo v0, "pers-top-ui"

    iput-object v0, v11, Lcom/android/server/am/ProcessRecord;->adjType:Ljava/lang/String;

    goto :goto_0

    .line 1202
    :cond_5
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/am/ProcessRecord;->getCachedHasVisibleActivities()Z

    move-result v0

    if-eqz v0, :cond_6

    .line 1203
    iput-boolean v9, v11, Lcom/android/server/am/ProcessRecord;->systemNoUi:Z

    .line 1205
    :cond_6
    :goto_0
    iget-boolean v0, v11, Lcom/android/server/am/ProcessRecord;->systemNoUi:Z

    if-nez v0, :cond_8

    .line 1206
    iget-object v0, v10, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    iget v0, v0, Lcom/android/server/am/ActivityManagerService;->mWakefulness:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_7

    .line 1208
    invoke-virtual {v11, v1}, Lcom/android/server/am/ProcessRecord;->setCurProcState(I)V

    .line 1209
    const/4 v2, 0x3

    invoke-virtual {v11, v2}, Lcom/android/server/am/ProcessRecord;->setCurrentSchedulingGroup(I)V

    goto :goto_1

    .line 1212
    :cond_7
    const/4 v2, 0x5

    invoke-virtual {v11, v2}, Lcom/android/server/am/ProcessRecord;->setCurProcState(I)V

    .line 1213
    invoke-virtual {v11, v1}, Lcom/android/server/am/ProcessRecord;->setCurrentSchedulingGroup(I)V

    .line 1216
    :cond_8
    :goto_1
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/am/ProcessRecord;->getCurProcState()I

    move-result v0

    invoke-virtual {v11, v0}, Lcom/android/server/am/ProcessRecord;->setCurRawProcState(I)V

    .line 1217
    iget v0, v11, Lcom/android/server/am/ProcessRecord;->maxAdj:I

    iput v0, v11, Lcom/android/server/am/ProcessRecord;->curAdj:I

    .line 1218
    iget v0, v11, Lcom/android/server/am/ProcessRecord;->adjSeq:I

    iput v0, v11, Lcom/android/server/am/ProcessRecord;->completedAdjSeq:I

    .line 1220
    iget v0, v11, Lcom/android/server/am/ProcessRecord;->curAdj:I

    if-lt v0, v5, :cond_a

    invoke-virtual/range {p1 .. p1}, Lcom/android/server/am/ProcessRecord;->getCurProcState()I

    move-result v0

    if-ge v0, v4, :cond_9

    goto :goto_2

    :cond_9
    move v15, v9

    goto :goto_3

    :cond_a
    :goto_2
    const/4 v15, 0x1

    :goto_3
    return v15

    .line 1223
    :cond_b
    const/4 v2, 0x7

    const/16 v16, 0x5

    const/16 v17, 0x3

    iput-boolean v9, v11, Lcom/android/server/am/ProcessRecord;->systemNoUi:Z

    .line 1225
    iget-object v0, v10, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v0, v0, Lcom/android/server/am/ActivityManagerService;->mAtmInternal:Lcom/android/server/wm/ActivityTaskManagerInternal;

    invoke-virtual {v0}, Lcom/android/server/wm/ActivityTaskManagerInternal;->getTopProcessState()I

    move-result v1

    .line 1233
    .local v1, "PROCESS_STATE_CUR_TOP":I
    const/4 v0, 0x0

    .line 1235
    .local v0, "capability":I
    const/16 v20, 0x0

    .line 1236
    .local v20, "foregroundActivities":Z
    const/4 v2, 0x2

    if-ne v1, v2, :cond_c

    if-ne v11, v12, :cond_c

    .line 1238
    const/16 v19, 0x0

    .line 1239
    .local v19, "adj":I
    const/16 v22, 0x3

    .line 1240
    .local v22, "schedGroup":I
    const-string/jumbo v2, "top-activity"

    iput-object v2, v11, Lcom/android/server/am/ProcessRecord;->adjType:Ljava/lang/String;

    .line 1241
    const/16 v20, 0x1

    .line 1242
    move v2, v1

    .line 1243
    .local v2, "procState":I
    if-ne v6, v7, :cond_d

    .line 1244
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Making top: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v10, v15, v8}, Lcom/android/server/am/OomAdjuster;->reportOomAdjMessageLocked(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_4

    .line 1246
    .end local v2    # "procState":I
    .end local v19    # "adj":I
    .end local v22    # "schedGroup":I
    :cond_c
    iget-boolean v2, v11, Lcom/android/server/am/ProcessRecord;->runningRemoteAnimation:Z

    if-eqz v2, :cond_e

    .line 1247
    const/16 v19, 0x64

    .line 1248
    .restart local v19    # "adj":I
    const/16 v22, 0x3

    .line 1249
    .restart local v22    # "schedGroup":I
    const-string/jumbo v2, "running-remote-anim"

    iput-object v2, v11, Lcom/android/server/am/ProcessRecord;->adjType:Ljava/lang/String;

    .line 1250
    move v2, v1

    .line 1251
    .restart local v2    # "procState":I
    if-ne v6, v7, :cond_d

    .line 1252
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Making running remote anim: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v10, v15, v8}, Lcom/android/server/am/OomAdjuster;->reportOomAdjMessageLocked(Ljava/lang/String;Ljava/lang/String;)V

    .line 1315
    :cond_d
    :goto_4
    move/from16 v25, v22

    move/from16 v22, v20

    move/from16 v20, v19

    move/from16 v19, v2

    goto/16 :goto_7

    .line 1254
    .end local v2    # "procState":I
    .end local v19    # "adj":I
    .end local v22    # "schedGroup":I
    :cond_e
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/am/ProcessRecord;->getActiveInstrumentation()Lcom/android/server/am/ActiveInstrumentation;

    move-result-object v2

    if-eqz v2, :cond_f

    .line 1256
    const/16 v19, 0x0

    .line 1257
    .restart local v19    # "adj":I
    const/16 v22, 0x2

    .line 1258
    .restart local v22    # "schedGroup":I
    const-string/jumbo v2, "instrumentation"

    iput-object v2, v11, Lcom/android/server/am/ProcessRecord;->adjType:Ljava/lang/String;

    .line 1259
    const/4 v2, 0x4

    .line 1260
    .restart local v2    # "procState":I
    if-ne v6, v7, :cond_d

    .line 1261
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Making instrumentation: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v10, v15, v8}, Lcom/android/server/am/OomAdjuster;->reportOomAdjMessageLocked(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_4

    .line 1263
    .end local v2    # "procState":I
    .end local v19    # "adj":I
    .end local v22    # "schedGroup":I
    :cond_f
    iget-object v2, v10, Lcom/android/server/am/OomAdjuster;->mTmpBroadcastQueue:Landroid/util/ArraySet;

    invoke-virtual {v11, v2}, Lcom/android/server/am/ProcessRecord;->getCachedIsReceivingBroadcast(Landroid/util/ArraySet;)Z

    move-result v2

    if-eqz v2, :cond_11

    .line 1268
    const/16 v19, 0x0

    .line 1269
    .restart local v19    # "adj":I
    iget-object v2, v10, Lcom/android/server/am/OomAdjuster;->mTmpBroadcastQueue:Landroid/util/ArraySet;

    iget-object v8, v10, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v8, v8, Lcom/android/server/am/ActivityManagerService;->mFgBroadcastQueue:Lcom/android/server/am/BroadcastQueue;

    invoke-virtual {v2, v8}, Landroid/util/ArraySet;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_10

    .line 1270
    const/4 v2, 0x2

    goto :goto_5

    :cond_10
    const/4 v2, 0x0

    :goto_5
    move/from16 v22, v2

    .line 1271
    .restart local v22    # "schedGroup":I
    const-string v2, "broadcast"

    iput-object v2, v11, Lcom/android/server/am/ProcessRecord;->adjType:Ljava/lang/String;

    .line 1272
    const/16 v2, 0xb

    .line 1273
    .restart local v2    # "procState":I
    if-ne v6, v7, :cond_d

    .line 1274
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Making broadcast: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v10, v15, v8}, Lcom/android/server/am/OomAdjuster;->reportOomAdjMessageLocked(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_4

    .line 1276
    .end local v2    # "procState":I
    .end local v19    # "adj":I
    .end local v22    # "schedGroup":I
    :cond_11
    iget-object v2, v11, Lcom/android/server/am/ProcessRecord;->executingServices:Landroid/util/ArraySet;

    invoke-virtual {v2}, Landroid/util/ArraySet;->size()I

    move-result v2

    if-lez v2, :cond_13

    .line 1279
    const/16 v19, 0x0

    .line 1280
    .restart local v19    # "adj":I
    iget-boolean v2, v11, Lcom/android/server/am/ProcessRecord;->execServicesFg:Z

    if-eqz v2, :cond_12

    .line 1281
    const/4 v2, 0x2

    goto :goto_6

    :cond_12
    const/4 v2, 0x0

    :goto_6
    move/from16 v22, v2

    .line 1282
    .restart local v22    # "schedGroup":I
    const-string v2, "exec-service"

    iput-object v2, v11, Lcom/android/server/am/ProcessRecord;->adjType:Ljava/lang/String;

    .line 1283
    const/16 v2, 0xa

    .line 1284
    .restart local v2    # "procState":I
    if-ne v6, v7, :cond_d

    .line 1285
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Making exec-service: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v10, v15, v8}, Lcom/android/server/am/OomAdjuster;->reportOomAdjMessageLocked(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_4

    .line 1288
    .end local v2    # "procState":I
    .end local v19    # "adj":I
    .end local v22    # "schedGroup":I
    :cond_13
    if-ne v11, v12, :cond_14

    .line 1289
    const/16 v19, 0x0

    .line 1290
    .restart local v19    # "adj":I
    const/16 v22, 0x0

    .line 1291
    .restart local v22    # "schedGroup":I
    const-string/jumbo v2, "top-sleeping"

    iput-object v2, v11, Lcom/android/server/am/ProcessRecord;->adjType:Ljava/lang/String;

    .line 1292
    const/16 v20, 0x1

    .line 1293
    move v2, v1

    .line 1294
    .restart local v2    # "procState":I
    if-ne v6, v7, :cond_d

    .line 1295
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Making top (sleeping): "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v10, v15, v8}, Lcom/android/server/am/OomAdjuster;->reportOomAdjMessageLocked(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_4

    .line 1299
    .end local v2    # "procState":I
    .end local v19    # "adj":I
    .end local v22    # "schedGroup":I
    :cond_14
    const/16 v22, 0x0

    .line 1302
    .restart local v22    # "schedGroup":I
    move/from16 v19, p2

    .line 1303
    .restart local v19    # "adj":I
    const/16 v2, 0x13

    .line 1304
    .restart local v2    # "procState":I
    iget-boolean v8, v11, Lcom/android/server/am/ProcessRecord;->containsCycle:Z

    if-nez v8, :cond_15

    .line 1305
    const/4 v8, 0x1

    invoke-virtual {v11, v8}, Lcom/android/server/am/ProcessRecord;->setCached(Z)V

    .line 1306
    iput-boolean v8, v11, Lcom/android/server/am/ProcessRecord;->empty:Z

    .line 1307
    const-string v8, "cch-empty"

    iput-object v8, v11, Lcom/android/server/am/ProcessRecord;->adjType:Ljava/lang/String;

    .line 1309
    :cond_15
    if-ne v6, v7, :cond_d

    .line 1310
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Making empty: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v10, v15, v8}, Lcom/android/server/am/OomAdjuster;->reportOomAdjMessageLocked(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_4

    .line 1315
    .end local v2    # "procState":I
    .local v19, "procState":I
    .local v20, "adj":I
    .local v22, "foregroundActivities":Z
    .local v25, "schedGroup":I
    :goto_7
    if-nez v22, :cond_16

    invoke-virtual/range {p1 .. p1}, Lcom/android/server/am/ProcessRecord;->getCachedHasActivities()Z

    move-result v2

    if-eqz v2, :cond_16

    .line 1316
    iget-object v2, v10, Lcom/android/server/am/OomAdjuster;->mTmpComputeOomAdjWindowCallback:Lcom/android/server/am/OomAdjuster$ComputeOomAdjWindowCallback;

    move/from16 v9, v17

    const/4 v8, 0x2

    move/from16 v17, v1

    .end local v1    # "PROCESS_STATE_CUR_TOP":I
    .local v17, "PROCESS_STATE_CUR_TOP":I
    move-object/from16 v1, p1

    const/4 v12, 0x7

    move/from16 v26, v3

    .end local v3    # "prevCapability":I
    .local v26, "prevCapability":I
    move/from16 v3, v20

    move/from16 v27, v4

    .end local v4    # "prevProcState":I
    .local v27, "prevProcState":I
    move/from16 v4, v22

    move/from16 v28, v5

    .end local v5    # "prevAppAdj":I
    .local v28, "prevAppAdj":I
    move/from16 v5, v19

    move/from16 v21, v6

    .end local v6    # "logUid":I
    .local v21, "logUid":I
    move/from16 v6, v25

    move/from16 v23, v7

    .end local v7    # "appUid":I
    .local v23, "appUid":I
    move v12, v8

    move/from16 v8, v21

    const/4 v12, 0x0

    move/from16 v9, v17

    invoke-virtual/range {v1 .. v9}, Lcom/android/server/am/ProcessRecord;->computeOomAdjFromActivitiesIfNecessary(Lcom/android/server/am/OomAdjuster$ComputeOomAdjWindowCallback;IZIIIII)V

    .line 1320
    iget v1, v11, Lcom/android/server/am/ProcessRecord;->mCachedAdj:I

    .line 1321
    .end local v20    # "adj":I
    .local v1, "adj":I
    iget-boolean v2, v11, Lcom/android/server/am/ProcessRecord;->mCachedForegroundActivities:Z

    .line 1322
    .end local v22    # "foregroundActivities":Z
    .local v2, "foregroundActivities":Z
    iget v3, v11, Lcom/android/server/am/ProcessRecord;->mCachedProcState:I

    .line 1323
    .end local v19    # "procState":I
    .local v3, "procState":I
    iget v4, v11, Lcom/android/server/am/ProcessRecord;->mCachedSchedGroup:I

    move v9, v2

    move/from16 v25, v4

    .end local v25    # "schedGroup":I
    .local v4, "schedGroup":I
    goto :goto_8

    .line 1315
    .end local v2    # "foregroundActivities":Z
    .end local v17    # "PROCESS_STATE_CUR_TOP":I
    .end local v21    # "logUid":I
    .end local v23    # "appUid":I
    .end local v26    # "prevCapability":I
    .end local v27    # "prevProcState":I
    .end local v28    # "prevAppAdj":I
    .local v1, "PROCESS_STATE_CUR_TOP":I
    .local v3, "prevCapability":I
    .local v4, "prevProcState":I
    .restart local v5    # "prevAppAdj":I
    .restart local v6    # "logUid":I
    .restart local v7    # "appUid":I
    .restart local v19    # "procState":I
    .restart local v20    # "adj":I
    .restart local v22    # "foregroundActivities":Z
    .restart local v25    # "schedGroup":I
    :cond_16
    move/from16 v17, v1

    move/from16 v26, v3

    move/from16 v27, v4

    move/from16 v28, v5

    move/from16 v21, v6

    move/from16 v23, v7

    const/4 v12, 0x0

    .line 1326
    .end local v1    # "PROCESS_STATE_CUR_TOP":I
    .end local v3    # "prevCapability":I
    .end local v4    # "prevProcState":I
    .end local v5    # "prevAppAdj":I
    .end local v6    # "logUid":I
    .end local v7    # "appUid":I
    .restart local v17    # "PROCESS_STATE_CUR_TOP":I
    .restart local v21    # "logUid":I
    .restart local v23    # "appUid":I
    .restart local v26    # "prevCapability":I
    .restart local v27    # "prevProcState":I
    .restart local v28    # "prevAppAdj":I
    move/from16 v3, v19

    move/from16 v1, v20

    move/from16 v9, v22

    .end local v19    # "procState":I
    .end local v20    # "adj":I
    .end local v22    # "foregroundActivities":Z
    .local v1, "adj":I
    .local v3, "procState":I
    .local v9, "foregroundActivities":Z
    :goto_8
    const/16 v2, 0x12

    if-le v3, v2, :cond_17

    invoke-virtual/range {p1 .. p1}, Lcom/android/server/am/ProcessRecord;->getCachedHasRecentTasks()Z

    move-result v2

    if-eqz v2, :cond_17

    .line 1327
    const/16 v3, 0x12

    .line 1328
    const-string v2, "cch-rec"

    iput-object v2, v11, Lcom/android/server/am/ProcessRecord;->adjType:Ljava/lang/String;

    .line 1329
    move/from16 v6, v21

    move/from16 v8, v23

    .end local v21    # "logUid":I
    .end local v23    # "appUid":I
    .restart local v6    # "logUid":I
    .local v8, "appUid":I
    if-ne v6, v8, :cond_18

    .line 1330
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Raise procstate to cached recent: "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v10, v15, v2}, Lcom/android/server/am/OomAdjuster;->reportOomAdjMessageLocked(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_9

    .line 1326
    .end local v6    # "logUid":I
    .end local v8    # "appUid":I
    .restart local v21    # "logUid":I
    .restart local v23    # "appUid":I
    :cond_17
    move/from16 v6, v21

    move/from16 v8, v23

    .line 1334
    .end local v21    # "logUid":I
    .end local v23    # "appUid":I
    .restart local v6    # "logUid":I
    .restart local v8    # "appUid":I
    :cond_18
    :goto_9
    const-string v7, ": "

    const-string v5, "Raise to "

    const/4 v4, 0x4

    const/16 v2, 0xc8

    if-gt v1, v2, :cond_19

    if-le v3, v4, :cond_1b

    .line 1336
    :cond_19
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/am/ProcessRecord;->hasForegroundServices()Z

    move-result v19

    if-eqz v19, :cond_1a

    .line 1338
    const/16 v1, 0xc8

    .line 1339
    const/4 v3, 0x4

    .line 1340
    const-string v4, "fg-service"

    iput-object v4, v11, Lcom/android/server/am/ProcessRecord;->adjType:Ljava/lang/String;

    .line 1341
    invoke-virtual {v11, v12}, Lcom/android/server/am/ProcessRecord;->setCached(Z)V

    .line 1342
    const/16 v25, 0x2

    .line 1343
    if-ne v6, v8, :cond_1b

    .line 1344
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v11, Lcom/android/server/am/ProcessRecord;->adjType:Ljava/lang/String;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " "

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v10, v15, v2}, Lcom/android/server/am/OomAdjuster;->reportOomAdjMessageLocked(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_a

    .line 1347
    :cond_1a
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/am/ProcessRecord;->hasOverlayUi()Z

    move-result v2

    if-eqz v2, :cond_1b

    .line 1349
    const/16 v1, 0xc8

    .line 1350
    const/4 v3, 0x6

    .line 1351
    invoke-virtual {v11, v12}, Lcom/android/server/am/ProcessRecord;->setCached(Z)V

    .line 1352
    const-string v2, "has-overlay-ui"

    iput-object v2, v11, Lcom/android/server/am/ProcessRecord;->adjType:Ljava/lang/String;

    .line 1353
    const/16 v25, 0x2

    .line 1354
    if-ne v6, v8, :cond_1b

    .line 1355
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Raise to overlay ui: "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v10, v15, v2}, Lcom/android/server/am/OomAdjuster;->reportOomAdjMessageLocked(Ljava/lang/String;Ljava/lang/String;)V

    .line 1363
    :cond_1b
    :goto_a
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/am/ProcessRecord;->hasForegroundServices()Z

    move-result v2

    if-eqz v2, :cond_1e

    const/16 v2, 0x32

    if-le v1, v2, :cond_1e

    iget-wide v12, v11, Lcom/android/server/am/ProcessRecord;->lastTopTime:J

    iget-object v2, v10, Lcom/android/server/am/OomAdjuster;->mConstants:Lcom/android/server/am/ActivityManagerConstants;

    move v4, v0

    move v14, v1

    .end local v0    # "capability":I
    .end local v1    # "adj":I
    .local v4, "capability":I
    .local v14, "adj":I
    iget-wide v0, v2, Lcom/android/server/am/ActivityManagerConstants;->TOP_TO_FGS_GRACE_DURATION:J

    add-long/2addr v12, v0

    move-wide/from16 v1, p5

    cmp-long v0, v12, v1

    if-gtz v0, :cond_1c

    iget v0, v11, Lcom/android/server/am/ProcessRecord;->setProcState:I

    const/4 v12, 0x2

    if-gt v0, v12, :cond_1f

    .line 1366
    :cond_1c
    const/16 v0, 0x32

    .line 1367
    .end local v14    # "adj":I
    .local v0, "adj":I
    const-string v12, "fg-service-act"

    iput-object v12, v11, Lcom/android/server/am/ProcessRecord;->adjType:Ljava/lang/String;

    .line 1368
    if-ne v6, v8, :cond_1d

    .line 1369
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "Raise to recent fg: "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v10, v15, v12}, Lcom/android/server/am/OomAdjuster;->reportOomAdjMessageLocked(Ljava/lang/String;Ljava/lang/String;)V

    .line 1373
    :cond_1d
    move v14, v0

    goto :goto_b

    .line 1363
    .end local v4    # "capability":I
    .local v0, "capability":I
    .restart local v1    # "adj":I
    :cond_1e
    move v4, v0

    move-wide/from16 v47, v13

    move v14, v1

    move-wide/from16 v1, v47

    .line 1373
    .end local v0    # "capability":I
    .end local v1    # "adj":I
    .restart local v4    # "capability":I
    .restart local v14    # "adj":I
    :cond_1f
    :goto_b
    const/16 v12, 0x8

    const/16 v13, 0xc8

    if-gt v14, v13, :cond_20

    if-le v3, v12, :cond_21

    .line 1375
    :cond_20
    iget-object v0, v11, Lcom/android/server/am/ProcessRecord;->forcingToImportant:Ljava/lang/Object;

    if-eqz v0, :cond_21

    .line 1379
    const/16 v14, 0xc8

    .line 1380
    const/16 v3, 0x8

    .line 1381
    const/4 v13, 0x0

    invoke-virtual {v11, v13}, Lcom/android/server/am/ProcessRecord;->setCached(Z)V

    .line 1382
    const-string v0, "force-imp"

    iput-object v0, v11, Lcom/android/server/am/ProcessRecord;->adjType:Ljava/lang/String;

    .line 1383
    iget-object v0, v11, Lcom/android/server/am/ProcessRecord;->forcingToImportant:Ljava/lang/Object;

    iput-object v0, v11, Lcom/android/server/am/ProcessRecord;->adjSource:Ljava/lang/Object;

    .line 1384
    const/16 v25, 0x2

    .line 1385
    if-ne v6, v8, :cond_21

    .line 1386
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "Raise to force imp: "

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v10, v15, v0}, Lcom/android/server/am/OomAdjuster;->reportOomAdjMessageLocked(Ljava/lang/String;Ljava/lang/String;)V

    .line 1391
    :cond_21
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/am/ProcessRecord;->getCachedIsHeavyWeight()Z

    move-result v0

    if-eqz v0, :cond_23

    .line 1392
    const/16 v0, 0x190

    const-string v13, "heavy"

    if-le v14, v0, :cond_22

    .line 1394
    const/16 v14, 0x190

    .line 1395
    const/16 v25, 0x0

    .line 1396
    const/4 v12, 0x0

    invoke-virtual {v11, v12}, Lcom/android/server/am/ProcessRecord;->setCached(Z)V

    .line 1397
    iput-object v13, v11, Lcom/android/server/am/ProcessRecord;->adjType:Ljava/lang/String;

    .line 1398
    if-ne v6, v8, :cond_22

    .line 1399
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "Raise adj to heavy: "

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v10, v15, v0}, Lcom/android/server/am/OomAdjuster;->reportOomAdjMessageLocked(Ljava/lang/String;Ljava/lang/String;)V

    .line 1402
    :cond_22
    const/16 v0, 0xd

    if-le v3, v0, :cond_23

    .line 1403
    const/16 v3, 0xd

    .line 1404
    iput-object v13, v11, Lcom/android/server/am/ProcessRecord;->adjType:Ljava/lang/String;

    .line 1405
    if-ne v6, v8, :cond_23

    .line 1406
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "Raise procstate to heavy: "

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v10, v15, v0}, Lcom/android/server/am/OomAdjuster;->reportOomAdjMessageLocked(Ljava/lang/String;Ljava/lang/String;)V

    .line 1411
    :cond_23
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/am/ProcessRecord;->getCachedIsHomeProcess()Z

    move-result v0

    if-eqz v0, :cond_25

    .line 1412
    const/16 v0, 0x258

    const-string v12, "home"

    if-le v14, v0, :cond_24

    .line 1415
    const/16 v14, 0x258

    .line 1416
    const/16 v25, 0x0

    .line 1417
    const/4 v13, 0x0

    invoke-virtual {v11, v13}, Lcom/android/server/am/ProcessRecord;->setCached(Z)V

    .line 1418
    iput-object v12, v11, Lcom/android/server/am/ProcessRecord;->adjType:Ljava/lang/String;

    .line 1419
    if-ne v6, v8, :cond_24

    .line 1420
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "Raise adj to home: "

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v10, v15, v0}, Lcom/android/server/am/OomAdjuster;->reportOomAdjMessageLocked(Ljava/lang/String;Ljava/lang/String;)V

    .line 1423
    :cond_24
    const/16 v0, 0xe

    if-le v3, v0, :cond_25

    .line 1424
    const/16 v3, 0xe

    .line 1425
    iput-object v12, v11, Lcom/android/server/am/ProcessRecord;->adjType:Ljava/lang/String;

    .line 1426
    if-ne v6, v8, :cond_25

    .line 1427
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "Raise procstate to home: "

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v10, v15, v0}, Lcom/android/server/am/OomAdjuster;->reportOomAdjMessageLocked(Ljava/lang/String;Ljava/lang/String;)V

    .line 1432
    :cond_25
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/am/ProcessRecord;->getCachedIsPreviousProcess()Z

    move-result v0

    const/16 v12, 0x2bc

    if-eqz v0, :cond_28

    invoke-virtual/range {p1 .. p1}, Lcom/android/server/am/ProcessRecord;->getCachedHasActivities()Z

    move-result v0

    if-eqz v0, :cond_28

    .line 1433
    if-le v14, v12, :cond_26

    .line 1437
    const/16 v14, 0x2bc

    .line 1438
    const/16 v25, 0x0

    .line 1439
    const/4 v13, 0x0

    invoke-virtual {v11, v13}, Lcom/android/server/am/ProcessRecord;->setCached(Z)V

    .line 1440
    const-string/jumbo v0, "previous"

    iput-object v0, v11, Lcom/android/server/am/ProcessRecord;->adjType:Ljava/lang/String;

    .line 1441
    if-ne v6, v8, :cond_26

    .line 1442
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "Raise adj to prev: "

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v10, v15, v0}, Lcom/android/server/am/OomAdjuster;->reportOomAdjMessageLocked(Ljava/lang/String;Ljava/lang/String;)V

    .line 1445
    :cond_26
    const/16 v0, 0xf

    if-le v3, v0, :cond_27

    .line 1446
    const/16 v3, 0xf

    .line 1447
    const-string/jumbo v0, "previous"

    iput-object v0, v11, Lcom/android/server/am/ProcessRecord;->adjType:Ljava/lang/String;

    .line 1448
    if-ne v6, v8, :cond_28

    .line 1449
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "Raise procstate to prev: "

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v10, v15, v0}, Lcom/android/server/am/OomAdjuster;->reportOomAdjMessageLocked(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_c

    .line 1445
    :cond_27
    move/from16 v0, v25

    goto :goto_d

    .line 1462
    :cond_28
    :goto_c
    move/from16 v0, v25

    .end local v25    # "schedGroup":I
    .local v0, "schedGroup":I
    :goto_d
    if-eqz p7, :cond_29

    .line 1463
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/am/ProcessRecord;->getCurRawProcState()I

    move-result v13

    invoke-static {v3, v13}, Ljava/lang/Math;->min(II)I

    move-result v3

    .line 1464
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/am/ProcessRecord;->getCurRawAdj()I

    move-result v13

    invoke-static {v14, v13}, Ljava/lang/Math;->min(II)I

    move-result v14

    .line 1465
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/am/ProcessRecord;->getCurrentSchedulingGroup()I

    move-result v13

    invoke-static {v0, v13}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 1467
    :cond_29
    invoke-virtual {v11, v14}, Lcom/android/server/am/ProcessRecord;->setCurRawAdj(I)V

    .line 1468
    invoke-virtual {v11, v3}, Lcom/android/server/am/ProcessRecord;->setCurRawProcState(I)V

    .line 1470
    const/4 v13, 0x0

    iput-boolean v13, v11, Lcom/android/server/am/ProcessRecord;->hasStartedServices:Z

    .line 1471
    iget v13, v10, Lcom/android/server/am/OomAdjuster;->mAdjSeq:I

    iput v13, v11, Lcom/android/server/am/ProcessRecord;->adjSeq:I

    .line 1473
    iget-object v13, v10, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v13, v13, Lcom/android/server/am/ActivityManagerService;->mBackupTargets:Landroid/util/SparseArray;

    iget v12, v11, Lcom/android/server/am/ProcessRecord;->userId:I

    invoke-virtual {v13, v12}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lcom/android/server/am/BackupRecord;

    .line 1474
    .local v12, "backupTarget":Lcom/android/server/am/BackupRecord;
    if-eqz v12, :cond_2d

    iget-object v13, v12, Lcom/android/server/am/BackupRecord;->app:Lcom/android/server/am/ProcessRecord;

    if-ne v11, v13, :cond_2d

    .line 1476
    const/16 v13, 0x12c

    if-le v14, v13, :cond_2c

    .line 1478
    const/16 v14, 0x12c

    .line 1479
    const/16 v13, 0x8

    if-le v3, v13, :cond_2a

    .line 1480
    const/16 v3, 0x8

    .line 1482
    :cond_2a
    const-string v13, "backup"

    iput-object v13, v11, Lcom/android/server/am/ProcessRecord;->adjType:Ljava/lang/String;

    .line 1483
    if-ne v6, v8, :cond_2b

    .line 1484
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v23, v0

    .end local v0    # "schedGroup":I
    .local v23, "schedGroup":I
    const-string v0, "Raise adj to backup: "

    invoke-virtual {v13, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v10, v15, v0}, Lcom/android/server/am/OomAdjuster;->reportOomAdjMessageLocked(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_e

    .line 1483
    .end local v23    # "schedGroup":I
    .restart local v0    # "schedGroup":I
    :cond_2b
    move/from16 v23, v0

    .line 1486
    .end local v0    # "schedGroup":I
    .restart local v23    # "schedGroup":I
    :goto_e
    const/4 v13, 0x0

    invoke-virtual {v11, v13}, Lcom/android/server/am/ProcessRecord;->setCached(Z)V

    goto :goto_f

    .line 1476
    .end local v23    # "schedGroup":I
    .restart local v0    # "schedGroup":I
    :cond_2c
    move/from16 v23, v0

    .line 1488
    .end local v0    # "schedGroup":I
    .restart local v23    # "schedGroup":I
    :goto_f
    const/16 v0, 0x9

    if-le v3, v0, :cond_2e

    .line 1489
    const/16 v3, 0x9

    .line 1490
    const-string v0, "backup"

    iput-object v0, v11, Lcom/android/server/am/ProcessRecord;->adjType:Ljava/lang/String;

    .line 1491
    if-ne v6, v8, :cond_2e

    .line 1492
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "Raise procstate to backup: "

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v10, v15, v0}, Lcom/android/server/am/OomAdjuster;->reportOomAdjMessageLocked(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_10

    .line 1474
    .end local v23    # "schedGroup":I
    .restart local v0    # "schedGroup":I
    :cond_2d
    move/from16 v23, v0

    .line 1497
    .end local v0    # "schedGroup":I
    .restart local v23    # "schedGroup":I
    :cond_2e
    :goto_10
    const/4 v0, 0x0

    .line 1498
    .local v0, "capabilityFromFGS":I
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/am/ProcessRecord;->numberOfRunningServices()I

    move-result v13

    const/16 v18, 0x1

    add-int/lit8 v13, v13, -0x1

    move/from16 v47, v13

    move v13, v4

    move v4, v14

    move/from16 v14, v47

    .line 1499
    .local v4, "adj":I
    .local v13, "capability":I
    .local v14, "is":I
    :goto_11
    move/from16 v25, v9

    .end local v9    # "foregroundActivities":Z
    .local v25, "foregroundActivities":Z
    if-ltz v14, :cond_79

    if-gtz v4, :cond_30

    if-eqz v23, :cond_30

    const/4 v9, 0x2

    if-le v3, v9, :cond_2f

    goto :goto_12

    :cond_2f
    move-object/from16 v38, v5

    move v5, v6

    move-object/from16 v40, v7

    move-object/from16 v32, v12

    move/from16 v33, v13

    move/from16 v43, v25

    const/16 v9, 0x1f4

    const/16 v24, 0x3

    move-wide v6, v1

    move v12, v8

    goto/16 :goto_36

    .line 1503
    :cond_30
    :goto_12
    invoke-virtual {v11, v14}, Lcom/android/server/am/ProcessRecord;->getRunningServiceAt(I)Lcom/android/server/am/ServiceRecord;

    move-result-object v9

    .line 1504
    .local v9, "s":Lcom/android/server/am/ServiceRecord;
    move-object/from16 v31, v5

    iget-boolean v5, v9, Lcom/android/server/am/ServiceRecord;->startRequested:Z

    if-eqz v5, :cond_39

    .line 1505
    const/4 v5, 0x1

    iput-boolean v5, v11, Lcom/android/server/am/ProcessRecord;->hasStartedServices:Z

    .line 1506
    const/16 v5, 0xa

    if-le v3, v5, :cond_32

    .line 1507
    const/16 v3, 0xa

    .line 1508
    const-string/jumbo v5, "started-services"

    iput-object v5, v11, Lcom/android/server/am/ProcessRecord;->adjType:Ljava/lang/String;

    .line 1509
    if-ne v6, v8, :cond_31

    .line 1510
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v32, v3

    .end local v3    # "procState":I
    .local v32, "procState":I
    const-string v3, "Raise procstate to started service: "

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v10, v15, v3}, Lcom/android/server/am/OomAdjuster;->reportOomAdjMessageLocked(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_13

    .line 1509
    .end local v32    # "procState":I
    .restart local v3    # "procState":I
    :cond_31
    move/from16 v32, v3

    .line 1514
    .end local v3    # "procState":I
    .restart local v32    # "procState":I
    :goto_13
    move/from16 v3, v32

    .end local v32    # "procState":I
    .restart local v3    # "procState":I
    :cond_32
    iget-boolean v5, v9, Lcom/android/server/am/ServiceRecord;->mKeepWarming:Z

    if-nez v5, :cond_34

    iget-boolean v5, v11, Lcom/android/server/am/ProcessRecord;->hasShownUi:Z

    if-eqz v5, :cond_34

    invoke-virtual/range {p1 .. p1}, Lcom/android/server/am/ProcessRecord;->getCachedIsHomeProcess()Z

    move-result v5

    if-nez v5, :cond_34

    .line 1519
    const/16 v5, 0x1f4

    if-le v4, v5, :cond_33

    .line 1520
    const-string v5, "cch-started-ui-services"

    iput-object v5, v11, Lcom/android/server/am/ProcessRecord;->adjType:Ljava/lang/String;

    .line 1547
    :cond_33
    move-object/from16 v34, v9

    move-object/from16 v32, v12

    move/from16 v33, v13

    goto :goto_17

    .line 1523
    :cond_34
    iget-boolean v5, v9, Lcom/android/server/am/ServiceRecord;->mKeepWarming:Z

    if-nez v5, :cond_36

    move-object/from16 v32, v12

    move/from16 v33, v13

    .end local v12    # "backupTarget":Lcom/android/server/am/BackupRecord;
    .end local v13    # "capability":I
    .local v32, "backupTarget":Lcom/android/server/am/BackupRecord;
    .local v33, "capability":I
    iget-wide v12, v9, Lcom/android/server/am/ServiceRecord;->lastActivity:J

    iget-object v5, v10, Lcom/android/server/am/OomAdjuster;->mConstants:Lcom/android/server/am/ActivityManagerConstants;

    move-object/from16 v34, v9

    .end local v9    # "s":Lcom/android/server/am/ServiceRecord;
    .local v34, "s":Lcom/android/server/am/ServiceRecord;
    iget-wide v9, v5, Lcom/android/server/am/ActivityManagerConstants;->MAX_SERVICE_INACTIVITY:J

    add-long/2addr v12, v9

    cmp-long v5, v1, v12

    if-gez v5, :cond_35

    goto :goto_14

    :cond_35
    move-object/from16 v10, p0

    goto :goto_16

    .end local v32    # "backupTarget":Lcom/android/server/am/BackupRecord;
    .end local v33    # "capability":I
    .end local v34    # "s":Lcom/android/server/am/ServiceRecord;
    .restart local v9    # "s":Lcom/android/server/am/ServiceRecord;
    .restart local v12    # "backupTarget":Lcom/android/server/am/BackupRecord;
    .restart local v13    # "capability":I
    :cond_36
    move-object/from16 v34, v9

    move-object/from16 v32, v12

    move/from16 v33, v13

    .line 1528
    .end local v9    # "s":Lcom/android/server/am/ServiceRecord;
    .end local v12    # "backupTarget":Lcom/android/server/am/BackupRecord;
    .end local v13    # "capability":I
    .restart local v32    # "backupTarget":Lcom/android/server/am/BackupRecord;
    .restart local v33    # "capability":I
    .restart local v34    # "s":Lcom/android/server/am/ServiceRecord;
    :goto_14
    const/16 v5, 0x1f4

    if-le v4, v5, :cond_38

    .line 1529
    const/16 v4, 0x1f4

    .line 1530
    const-string/jumbo v5, "started-services"

    iput-object v5, v11, Lcom/android/server/am/ProcessRecord;->adjType:Ljava/lang/String;

    .line 1531
    if-ne v6, v8, :cond_37

    .line 1532
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Raise adj to started service: "

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    move-object/from16 v10, p0

    invoke-virtual {v10, v15, v5}, Lcom/android/server/am/OomAdjuster;->reportOomAdjMessageLocked(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_15

    .line 1531
    :cond_37
    move-object/from16 v10, p0

    .line 1535
    :goto_15
    const/4 v5, 0x0

    invoke-virtual {v11, v5}, Lcom/android/server/am/ProcessRecord;->setCached(Z)V

    goto :goto_16

    .line 1528
    :cond_38
    move-object/from16 v10, p0

    .line 1541
    :goto_16
    const/16 v9, 0x1f4

    if-le v4, v9, :cond_3a

    .line 1542
    const-string v5, "cch-started-services"

    iput-object v5, v11, Lcom/android/server/am/ProcessRecord;->adjType:Ljava/lang/String;

    goto :goto_17

    .line 1504
    .end local v32    # "backupTarget":Lcom/android/server/am/BackupRecord;
    .end local v33    # "capability":I
    .end local v34    # "s":Lcom/android/server/am/ServiceRecord;
    .restart local v9    # "s":Lcom/android/server/am/ServiceRecord;
    .restart local v12    # "backupTarget":Lcom/android/server/am/BackupRecord;
    .restart local v13    # "capability":I
    :cond_39
    move-object/from16 v34, v9

    move-object/from16 v32, v12

    move/from16 v33, v13

    .line 1547
    .end local v9    # "s":Lcom/android/server/am/ServiceRecord;
    .end local v12    # "backupTarget":Lcom/android/server/am/BackupRecord;
    .end local v13    # "capability":I
    .restart local v32    # "backupTarget":Lcom/android/server/am/BackupRecord;
    .restart local v33    # "capability":I
    .restart local v34    # "s":Lcom/android/server/am/ServiceRecord;
    :cond_3a
    :goto_17
    move-object/from16 v9, v34

    .end local v34    # "s":Lcom/android/server/am/ServiceRecord;
    .restart local v9    # "s":Lcom/android/server/am/ServiceRecord;
    iget-boolean v5, v9, Lcom/android/server/am/ServiceRecord;->isForeground:Z

    if-eqz v5, :cond_40

    .line 1548
    iget v5, v9, Lcom/android/server/am/ServiceRecord;->foregroundServiceType:I

    .line 1549
    .local v5, "fgsType":I
    iget-boolean v12, v9, Lcom/android/server/am/ServiceRecord;->mAllowWhileInUsePermissionInFgs:Z

    if-eqz v12, :cond_3f

    .line 1550
    nop

    .line 1552
    and-int/lit8 v12, v5, 0x8

    if-eqz v12, :cond_3b

    const/4 v12, 0x1

    goto :goto_18

    :cond_3b
    const/4 v12, 0x0

    :goto_18
    or-int/2addr v12, v0

    .line 1554
    .end local v0    # "capabilityFromFGS":I
    .local v12, "capabilityFromFGS":I
    const/4 v13, 0x0

    .line 1556
    .local v13, "enabled":Z
    :try_start_0
    iget-object v0, v10, Lcom/android/server/am/OomAdjuster;->mPlatformCompat:Lcom/android/internal/compat/IPlatformCompat;

    iget-object v1, v9, Lcom/android/server/am/ServiceRecord;->appInfo:Landroid/content/pm/ApplicationInfo;
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_1

    move/from16 v30, v3

    const-wide/32 v2, 0x81e8a55

    .end local v3    # "procState":I
    .local v30, "procState":I
    :try_start_1
    invoke-interface {v0, v2, v3, v1}, Lcom/android/internal/compat/IPlatformCompat;->isChangeEnabled(JLandroid/content/pm/ApplicationInfo;)Z

    move-result v0
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_0

    move v13, v0

    .line 1559
    goto :goto_19

    .line 1558
    :catch_0
    move-exception v0

    goto :goto_19

    .end local v30    # "procState":I
    .restart local v3    # "procState":I
    :catch_1
    move-exception v0

    move/from16 v30, v3

    .line 1560
    .end local v3    # "procState":I
    .restart local v30    # "procState":I
    :goto_19
    if-eqz v13, :cond_3e

    .line 1561
    nop

    .line 1563
    and-int/lit8 v0, v5, 0x40

    if-eqz v0, :cond_3c

    const/4 v0, 0x2

    goto :goto_1a

    :cond_3c
    const/4 v0, 0x0

    :goto_1a
    or-int/2addr v0, v12

    .line 1564
    .end local v12    # "capabilityFromFGS":I
    .restart local v0    # "capabilityFromFGS":I
    nop

    .line 1566
    and-int/lit16 v1, v5, 0x80

    if-eqz v1, :cond_3d

    const/4 v1, 0x4

    goto :goto_1b

    :cond_3d
    const/4 v1, 0x0

    :goto_1b
    or-int/2addr v0, v1

    move v12, v0

    goto :goto_1d

    .line 1568
    .end local v0    # "capabilityFromFGS":I
    .restart local v12    # "capabilityFromFGS":I
    :cond_3e
    or-int/lit8 v0, v12, 0x6

    move v12, v0

    .end local v12    # "capabilityFromFGS":I
    .restart local v0    # "capabilityFromFGS":I
    goto :goto_1d

    .line 1549
    .end local v13    # "enabled":Z
    .end local v30    # "procState":I
    .restart local v3    # "procState":I
    :cond_3f
    move/from16 v30, v3

    .end local v3    # "procState":I
    .restart local v30    # "procState":I
    goto :goto_1c

    .line 1547
    .end local v5    # "fgsType":I
    .end local v30    # "procState":I
    .restart local v3    # "procState":I
    :cond_40
    move/from16 v30, v3

    .line 1574
    .end local v3    # "procState":I
    .restart local v30    # "procState":I
    :goto_1c
    move v12, v0

    .end local v0    # "capabilityFromFGS":I
    .restart local v12    # "capabilityFromFGS":I
    :goto_1d
    invoke-virtual {v9}, Lcom/android/server/am/ServiceRecord;->getConnections()Landroid/util/ArrayMap;

    move-result-object v13

    .line 1575
    .local v13, "serviceConnections":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Landroid/os/IBinder;Ljava/util/ArrayList<Lcom/android/server/am/ConnectionRecord;>;>;"
    invoke-virtual {v13}, Landroid/util/ArrayMap;->size()I

    move-result v0

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    move v5, v0

    move/from16 v3, v30

    .line 1576
    .end local v30    # "procState":I
    .restart local v3    # "procState":I
    .local v5, "conni":I
    :goto_1e
    if-ltz v5, :cond_78

    if-gtz v4, :cond_42

    if-eqz v23, :cond_42

    const/4 v1, 0x2

    if-le v3, v1, :cond_41

    goto :goto_1f

    :cond_41
    move v5, v6

    move-object/from16 v40, v7

    move/from16 v41, v12

    move/from16 v43, v25

    move-object/from16 v38, v31

    const/16 v24, 0x3

    move-wide/from16 v6, p5

    move v12, v8

    move/from16 v25, v14

    goto/16 :goto_35

    .line 1580
    :cond_42
    :goto_1f
    invoke-virtual {v13, v5}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Ljava/util/ArrayList;

    .line 1581
    .local v2, "clist":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/am/ConnectionRecord;>;"
    const/4 v0, 0x0

    move/from16 v47, v4

    move v4, v0

    move v0, v3

    move/from16 v3, v47

    .line 1582
    .local v0, "procState":I
    .local v3, "adj":I
    .local v4, "i":I
    :goto_20
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v4, v1, :cond_77

    if-gtz v3, :cond_44

    if-eqz v23, :cond_44

    const/4 v1, 0x2

    if-le v0, v1, :cond_43

    goto :goto_21

    :cond_43
    move v4, v3

    move-object/from16 v40, v7

    move/from16 v41, v12

    move-object/from16 v42, v13

    move/from16 v43, v25

    move-object/from16 v38, v31

    const/16 v24, 0x3

    move v3, v0

    move/from16 v31, v5

    move v5, v6

    move v12, v8

    move-object v13, v9

    move/from16 v25, v14

    move-wide/from16 v6, p5

    goto/16 :goto_34

    .line 1588
    :cond_44
    :goto_21
    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/am/ConnectionRecord;

    .line 1589
    .local v1, "cr":Lcom/android/server/am/ConnectionRecord;
    move-object/from16 v30, v2

    .end local v2    # "clist":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/am/ConnectionRecord;>;"
    .local v30, "clist":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/am/ConnectionRecord;>;"
    iget-object v2, v1, Lcom/android/server/am/ConnectionRecord;->binding:Lcom/android/server/am/AppBindRecord;

    iget-object v2, v2, Lcom/android/server/am/AppBindRecord;->client:Lcom/android/server/am/ProcessRecord;

    if-ne v2, v11, :cond_45

    .line 1591
    move/from16 v37, v3

    move/from16 v19, v4

    move/from16 v39, v6

    move-object/from16 v40, v7

    move/from16 v41, v12

    move-object/from16 v42, v13

    move/from16 v43, v25

    move-object/from16 v20, v30

    move-object/from16 v38, v31

    move/from16 v31, v5

    move v12, v8

    move-object v13, v9

    move/from16 v25, v14

    goto/16 :goto_23

    .line 1594
    :cond_45
    const/16 v34, 0x0

    .line 1596
    .local v34, "trackedProcState":Z
    iget-object v2, v1, Lcom/android/server/am/ConnectionRecord;->binding:Lcom/android/server/am/AppBindRecord;

    iget-object v2, v2, Lcom/android/server/am/AppBindRecord;->client:Lcom/android/server/am/ProcessRecord;

    .line 1597
    .local v2, "client":Lcom/android/server/am/ProcessRecord;
    if-eqz p8, :cond_46

    .line 1598
    const/16 v35, 0x1

    move-object/from16 v36, v1

    .end local v1    # "cr":Lcom/android/server/am/ConnectionRecord;
    .local v36, "cr":Lcom/android/server/am/ConnectionRecord;
    move-object/from16 v1, p0

    move-object/from16 v20, v30

    move-object/from16 v30, v2

    .end local v2    # "client":Lcom/android/server/am/ProcessRecord;
    .local v20, "clist":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/am/ConnectionRecord;>;"
    .local v30, "client":Lcom/android/server/am/ProcessRecord;
    move/from16 v37, v3

    .end local v3    # "adj":I
    .local v37, "adj":I
    move/from16 v3, p2

    move/from16 v19, v4

    .end local v4    # "i":I
    .local v19, "i":I
    move-object/from16 v4, p3

    move-object/from16 v38, v31

    move/from16 v31, v5

    .end local v5    # "conni":I
    .local v31, "conni":I
    move/from16 v5, p4

    move/from16 v39, v6

    move-object/from16 v40, v7

    .end local v6    # "logUid":I
    .local v39, "logUid":I
    move-wide/from16 v6, p5

    move/from16 v41, v12

    move v12, v8

    .end local v8    # "appUid":I
    .local v12, "appUid":I
    .local v41, "capabilityFromFGS":I
    move/from16 v8, p7

    move-object/from16 v42, v13

    move/from16 v43, v25

    move-object v13, v9

    move/from16 v25, v14

    const/16 v14, 0x10

    .end local v9    # "s":Lcom/android/server/am/ServiceRecord;
    .end local v14    # "is":I
    .local v13, "s":Lcom/android/server/am/ServiceRecord;
    .local v25, "is":I
    .local v42, "serviceConnections":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Landroid/os/IBinder;Ljava/util/ArrayList<Lcom/android/server/am/ConnectionRecord;>;>;"
    .local v43, "foregroundActivities":Z
    move/from16 v9, v35

    invoke-direct/range {v1 .. v9}, Lcom/android/server/am/OomAdjuster;->computeOomAdjLocked(Lcom/android/server/am/ProcessRecord;ILcom/android/server/am/ProcessRecord;ZJZZ)Z

    move-object/from16 v7, v30

    goto :goto_22

    .line 1601
    .end local v19    # "i":I
    .end local v20    # "clist":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/am/ConnectionRecord;>;"
    .end local v31    # "conni":I
    .end local v36    # "cr":Lcom/android/server/am/ConnectionRecord;
    .end local v37    # "adj":I
    .end local v39    # "logUid":I
    .end local v41    # "capabilityFromFGS":I
    .end local v42    # "serviceConnections":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Landroid/os/IBinder;Ljava/util/ArrayList<Lcom/android/server/am/ConnectionRecord;>;>;"
    .end local v43    # "foregroundActivities":Z
    .restart local v1    # "cr":Lcom/android/server/am/ConnectionRecord;
    .restart local v2    # "client":Lcom/android/server/am/ProcessRecord;
    .restart local v3    # "adj":I
    .restart local v4    # "i":I
    .restart local v5    # "conni":I
    .restart local v6    # "logUid":I
    .restart local v8    # "appUid":I
    .restart local v9    # "s":Lcom/android/server/am/ServiceRecord;
    .local v12, "capabilityFromFGS":I
    .local v13, "serviceConnections":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Landroid/os/IBinder;Ljava/util/ArrayList<Lcom/android/server/am/ConnectionRecord;>;>;"
    .restart local v14    # "is":I
    .local v25, "foregroundActivities":Z
    .local v30, "clist":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/am/ConnectionRecord;>;"
    :cond_46
    move-object/from16 v36, v1

    move/from16 v37, v3

    move/from16 v19, v4

    move/from16 v39, v6

    move-object/from16 v40, v7

    move/from16 v41, v12

    move-object/from16 v42, v13

    move/from16 v43, v25

    move-object/from16 v20, v30

    move-object/from16 v38, v31

    move-object/from16 v30, v2

    move/from16 v31, v5

    move v12, v8

    move-object v13, v9

    move/from16 v25, v14

    const/16 v14, 0x10

    .end local v1    # "cr":Lcom/android/server/am/ConnectionRecord;
    .end local v2    # "client":Lcom/android/server/am/ProcessRecord;
    .end local v3    # "adj":I
    .end local v4    # "i":I
    .end local v5    # "conni":I
    .end local v6    # "logUid":I
    .end local v8    # "appUid":I
    .end local v9    # "s":Lcom/android/server/am/ServiceRecord;
    .end local v14    # "is":I
    .local v12, "appUid":I
    .local v13, "s":Lcom/android/server/am/ServiceRecord;
    .restart local v19    # "i":I
    .restart local v20    # "clist":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/am/ConnectionRecord;>;"
    .local v25, "is":I
    .local v30, "client":Lcom/android/server/am/ProcessRecord;
    .restart local v31    # "conni":I
    .restart local v36    # "cr":Lcom/android/server/am/ConnectionRecord;
    .restart local v37    # "adj":I
    .restart local v39    # "logUid":I
    .restart local v41    # "capabilityFromFGS":I
    .restart local v42    # "serviceConnections":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Landroid/os/IBinder;Ljava/util/ArrayList<Lcom/android/server/am/ConnectionRecord;>;>;"
    .restart local v43    # "foregroundActivities":Z
    move-object/from16 v7, v30

    .end local v30    # "client":Lcom/android/server/am/ProcessRecord;
    .local v7, "client":Lcom/android/server/am/ProcessRecord;
    iget v1, v7, Lcom/android/server/am/ProcessRecord;->setAdj:I

    invoke-virtual {v7, v1}, Lcom/android/server/am/ProcessRecord;->setCurRawAdj(I)V

    .line 1602
    iget v1, v7, Lcom/android/server/am/ProcessRecord;->setProcState:I

    invoke-virtual {v7, v1}, Lcom/android/server/am/ProcessRecord;->setCurRawProcState(I)V

    .line 1605
    :goto_22
    invoke-virtual {v7}, Lcom/android/server/am/ProcessRecord;->getCurRawAdj()I

    move-result v8

    .line 1606
    .local v8, "clientAdj":I
    invoke-virtual {v7}, Lcom/android/server/am/ProcessRecord;->getCurRawProcState()I

    move-result v9

    .line 1608
    .local v9, "clientProcState":I
    move-object/from16 v6, v36

    .end local v36    # "cr":Lcom/android/server/am/ConnectionRecord;
    .local v6, "cr":Lcom/android/server/am/ConnectionRecord;
    iget v1, v6, Lcom/android/server/am/ConnectionRecord;->flags:I

    and-int/lit8 v1, v1, 0x20

    if-nez v1, :cond_6e

    .line 1609
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object v3, v7

    move v4, v0

    move/from16 v5, v37

    move-object v14, v6

    .end local v6    # "cr":Lcom/android/server/am/ConnectionRecord;
    .local v14, "cr":Lcom/android/server/am/ConnectionRecord;
    move/from16 v6, p7

    invoke-direct/range {v1 .. v6}, Lcom/android/server/am/OomAdjuster;->shouldSkipDueToCycle(Lcom/android/server/am/ProcessRecord;Lcom/android/server/am/ProcessRecord;IIZ)Z

    move-result v1

    if-eqz v1, :cond_47

    .line 1610
    nop

    .line 1585
    .end local v7    # "client":Lcom/android/server/am/ProcessRecord;
    .end local v19    # "i":I
    .end local v20    # "clist":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/am/ConnectionRecord;>;"
    .end local v31    # "conni":I
    .end local v34    # "trackedProcState":Z
    .end local v37    # "adj":I
    .end local v39    # "logUid":I
    .end local v41    # "capabilityFromFGS":I
    .end local v42    # "serviceConnections":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Landroid/os/IBinder;Ljava/util/ArrayList<Lcom/android/server/am/ConnectionRecord;>;>;"
    .end local v43    # "foregroundActivities":Z
    .restart local v3    # "adj":I
    .restart local v4    # "i":I
    .restart local v5    # "conni":I
    .local v6, "logUid":I
    .local v8, "appUid":I
    .local v9, "s":Lcom/android/server/am/ServiceRecord;
    .local v12, "capabilityFromFGS":I
    .local v13, "serviceConnections":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Landroid/os/IBinder;Ljava/util/ArrayList<Lcom/android/server/am/ConnectionRecord;>;>;"
    .local v14, "is":I
    .local v25, "foregroundActivities":Z
    .local v30, "clist":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/am/ConnectionRecord;>;"
    :goto_23
    move-wide/from16 v6, p5

    move/from16 v3, v37

    move/from16 v5, v39

    const/16 v24, 0x3

    .end local v3    # "adj":I
    .end local v4    # "i":I
    .end local v5    # "conni":I
    .end local v6    # "logUid":I
    .end local v8    # "appUid":I
    .end local v9    # "s":Lcom/android/server/am/ServiceRecord;
    .end local v14    # "is":I
    .end local v30    # "clist":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/am/ConnectionRecord;>;"
    .local v12, "appUid":I
    .local v13, "s":Lcom/android/server/am/ServiceRecord;
    .restart local v19    # "i":I
    .restart local v20    # "clist":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/am/ConnectionRecord;>;"
    .local v25, "is":I
    .restart local v31    # "conni":I
    .restart local v37    # "adj":I
    .restart local v39    # "logUid":I
    .restart local v41    # "capabilityFromFGS":I
    .restart local v42    # "serviceConnections":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Landroid/os/IBinder;Ljava/util/ArrayList<Lcom/android/server/am/ConnectionRecord;>;>;"
    .restart local v43    # "foregroundActivities":Z
    goto/16 :goto_33

    .line 1613
    .restart local v7    # "client":Lcom/android/server/am/ProcessRecord;
    .local v8, "clientAdj":I
    .local v9, "clientProcState":I
    .local v14, "cr":Lcom/android/server/am/ConnectionRecord;
    .restart local v34    # "trackedProcState":Z
    :cond_47
    const/16 v1, 0x1000

    invoke-virtual {v14, v1}, Lcom/android/server/am/ConnectionRecord;->hasFlag(I)Z

    move-result v1

    if-eqz v1, :cond_48

    .line 1614
    iget v1, v7, Lcom/android/server/am/ProcessRecord;->curCapability:I

    or-int v33, v33, v1

    .line 1617
    :cond_48
    const/16 v1, 0x10

    if-lt v9, v1, :cond_49

    .line 1621
    const/16 v9, 0x13

    .line 1623
    :cond_49
    const/4 v2, 0x0

    .line 1624
    .local v2, "adjType":Ljava/lang/String;
    iget v3, v14, Lcom/android/server/am/ConnectionRecord;->flags:I

    and-int/2addr v3, v1

    if-eqz v3, :cond_4d

    .line 1627
    iget-boolean v1, v11, Lcom/android/server/am/ProcessRecord;->hasShownUi:Z

    if-eqz v1, :cond_4b

    invoke-virtual/range {p1 .. p1}, Lcom/android/server/am/ProcessRecord;->getCachedIsHomeProcess()Z

    move-result v1

    if-nez v1, :cond_4b

    .line 1632
    move/from16 v4, v37

    .end local v37    # "adj":I
    .local v4, "adj":I
    if-le v4, v8, :cond_4a

    .line 1633
    const-string v2, "cch-bound-ui-services"

    .line 1635
    :cond_4a
    const/4 v1, 0x0

    invoke-virtual {v11, v1}, Lcom/android/server/am/ProcessRecord;->setCached(Z)V

    .line 1636
    move v8, v4

    .line 1637
    move v9, v0

    move v3, v0

    move-wide/from16 v9, p5

    goto :goto_24

    .line 1627
    .end local v4    # "adj":I
    .restart local v37    # "adj":I
    :cond_4b
    move/from16 v4, v37

    .line 1639
    .end local v37    # "adj":I
    .restart local v4    # "adj":I
    iget-wide v5, v13, Lcom/android/server/am/ServiceRecord;->lastActivity:J

    iget-object v1, v10, Lcom/android/server/am/OomAdjuster;->mConstants:Lcom/android/server/am/ActivityManagerConstants;

    move v3, v0

    .end local v0    # "procState":I
    .local v3, "procState":I
    iget-wide v0, v1, Lcom/android/server/am/ActivityManagerConstants;->MAX_SERVICE_INACTIVITY:J

    add-long/2addr v5, v0

    move v0, v9

    move-wide/from16 v9, p5

    .end local v9    # "clientProcState":I
    .local v0, "clientProcState":I
    cmp-long v1, v9, v5

    if-ltz v1, :cond_4e

    .line 1646
    if-le v4, v8, :cond_4c

    .line 1647
    const-string v2, "cch-bound-services"

    .line 1649
    :cond_4c
    move v8, v4

    goto :goto_24

    .line 1624
    .end local v3    # "procState":I
    .end local v4    # "adj":I
    .local v0, "procState":I
    .restart local v9    # "clientProcState":I
    .restart local v37    # "adj":I
    :cond_4d
    move v3, v0

    move v0, v9

    move/from16 v4, v37

    move-wide/from16 v9, p5

    .line 1653
    .end local v9    # "clientProcState":I
    .end local v37    # "adj":I
    .local v0, "clientProcState":I
    .restart local v3    # "procState":I
    .restart local v4    # "adj":I
    :cond_4e
    :goto_24
    if-le v4, v8, :cond_5b

    .line 1661
    iget-boolean v1, v11, Lcom/android/server/am/ProcessRecord;->hasShownUi:Z

    if-eqz v1, :cond_50

    invoke-virtual/range {p1 .. p1}, Lcom/android/server/am/ProcessRecord;->getCachedIsHomeProcess()Z

    move-result v1

    if-nez v1, :cond_50

    const/16 v6, 0xc8

    if-le v8, v6, :cond_51

    .line 1663
    const/16 v1, 0x384

    if-lt v4, v1, :cond_4f

    .line 1664
    const-string v2, "cch-bound-ui-services"

    move v5, v6

    move-object/from16 v30, v7

    move-wide v6, v9

    move/from16 v1, v23

    move-object/from16 v10, p0

    goto/16 :goto_27

    .line 1663
    :cond_4f
    move v5, v6

    move-object/from16 v30, v7

    move-wide v6, v9

    move-object/from16 v10, p0

    goto/16 :goto_26

    .line 1661
    :cond_50
    const/16 v6, 0xc8

    .line 1668
    :cond_51
    iget v1, v14, Lcom/android/server/am/ConnectionRecord;->flags:I

    and-int/lit8 v1, v1, 0x48

    if-eqz v1, :cond_53

    .line 1670
    const/16 v1, -0x2bc

    if-lt v8, v1, :cond_52

    .line 1671
    move v1, v8

    move v5, v6

    move-object/from16 v30, v7

    move-wide v6, v9

    move-object/from16 v10, p0

    .local v1, "newAdj":I
    goto :goto_25

    .line 1674
    .end local v1    # "newAdj":I
    :cond_52
    const/16 v1, -0x2bc

    .line 1675
    .restart local v1    # "newAdj":I
    const/16 v23, 0x2

    .line 1676
    const/4 v3, 0x0

    .line 1677
    move-object/from16 v30, v7

    move-wide v6, v9

    move-object/from16 v10, p0

    .end local v7    # "client":Lcom/android/server/am/ProcessRecord;
    .local v30, "client":Lcom/android/server/am/ProcessRecord;
    iget v5, v10, Lcom/android/server/am/OomAdjuster;->mAdjSeq:I

    invoke-virtual {v14, v3, v5, v6, v7}, Lcom/android/server/am/ConnectionRecord;->trackProcState(IIJ)V

    .line 1678
    const/16 v34, 0x1

    const/16 v5, 0xc8

    goto :goto_25

    .line 1680
    .end local v1    # "newAdj":I
    .end local v30    # "client":Lcom/android/server/am/ProcessRecord;
    .restart local v7    # "client":Lcom/android/server/am/ProcessRecord;
    :cond_53
    move-object/from16 v30, v7

    move-wide v6, v9

    move-object/from16 v10, p0

    .end local v7    # "client":Lcom/android/server/am/ProcessRecord;
    .restart local v30    # "client":Lcom/android/server/am/ProcessRecord;
    iget v1, v14, Lcom/android/server/am/ConnectionRecord;->flags:I

    and-int/lit16 v1, v1, 0x100

    if-eqz v1, :cond_54

    const/16 v1, 0xc8

    if-gt v8, v1, :cond_54

    const/16 v1, 0xfa

    if-lt v4, v1, :cond_54

    .line 1683
    const/16 v1, 0xfa

    const/16 v5, 0xc8

    .restart local v1    # "newAdj":I
    goto :goto_25

    .line 1684
    .end local v1    # "newAdj":I
    :cond_54
    iget v1, v14, Lcom/android/server/am/ConnectionRecord;->flags:I

    const/high16 v5, 0x40000000    # 2.0f

    and-int/2addr v1, v5

    if-eqz v1, :cond_55

    const/16 v5, 0xc8

    if-ge v8, v5, :cond_56

    if-lt v4, v5, :cond_56

    .line 1687
    const/16 v1, 0xc8

    .restart local v1    # "newAdj":I
    goto :goto_25

    .line 1684
    .end local v1    # "newAdj":I
    :cond_55
    const/16 v5, 0xc8

    .line 1688
    :cond_56
    if-lt v8, v5, :cond_57

    .line 1689
    move v1, v8

    .restart local v1    # "newAdj":I
    goto :goto_25

    .line 1691
    .end local v1    # "newAdj":I
    :cond_57
    const/16 v1, 0x64

    if-le v4, v1, :cond_58

    .line 1693
    const/16 v1, 0x64

    invoke-static {v8, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    .restart local v1    # "newAdj":I
    goto :goto_25

    .line 1695
    .end local v1    # "newAdj":I
    :cond_58
    move v1, v4

    .line 1698
    .restart local v1    # "newAdj":I
    :goto_25
    invoke-virtual/range {v30 .. v30}, Lcom/android/server/am/ProcessRecord;->isCached()Z

    move-result v9

    if-nez v9, :cond_59

    .line 1699
    const/4 v9, 0x0

    invoke-virtual {v11, v9}, Lcom/android/server/am/ProcessRecord;->setCached(Z)V

    .line 1701
    :cond_59
    if-le v4, v1, :cond_5a

    .line 1702
    move v4, v1

    .line 1703
    invoke-virtual {v11, v4}, Lcom/android/server/am/ProcessRecord;->setCurRawAdj(I)V

    .line 1704
    const-string/jumbo v2, "service"

    move/from16 v1, v23

    goto :goto_27

    .line 1701
    :cond_5a
    move/from16 v1, v23

    goto :goto_27

    .line 1653
    .end local v1    # "newAdj":I
    .end local v30    # "client":Lcom/android/server/am/ProcessRecord;
    .restart local v7    # "client":Lcom/android/server/am/ProcessRecord;
    :cond_5b
    const/16 v5, 0xc8

    move-object/from16 v30, v7

    move-wide v6, v9

    move-object/from16 v10, p0

    .line 1708
    .end local v7    # "client":Lcom/android/server/am/ProcessRecord;
    .restart local v30    # "client":Lcom/android/server/am/ProcessRecord;
    :goto_26
    move/from16 v1, v23

    .end local v23    # "schedGroup":I
    .local v1, "schedGroup":I
    :goto_27
    iget v9, v14, Lcom/android/server/am/ConnectionRecord;->flags:I

    const v23, 0x800004

    and-int v9, v9, v23

    if-nez v9, :cond_64

    .line 1713
    invoke-virtual/range {v30 .. v30}, Lcom/android/server/am/ProcessRecord;->getCurrentSchedulingGroup()I

    move-result v9

    .line 1714
    .local v9, "curSchedGroup":I
    if-le v9, v1, :cond_5d

    .line 1715
    iget v5, v14, Lcom/android/server/am/ConnectionRecord;->flags:I

    and-int/lit8 v5, v5, 0x40

    if-eqz v5, :cond_5c

    .line 1716
    move v1, v9

    goto :goto_28

    .line 1718
    :cond_5c
    const/4 v1, 0x2

    .line 1721
    :cond_5d
    :goto_28
    const/4 v5, 0x2

    if-ge v0, v5, :cond_60

    .line 1726
    const/high16 v5, 0x4000000

    invoke-virtual {v14, v5}, Lcom/android/server/am/ConnectionRecord;->hasFlag(I)Z

    move-result v5

    if-eqz v5, :cond_5e

    .line 1727
    const/4 v0, 0x5

    move/from16 v23, v1

    move/from16 v35, v8

    move-object/from16 v8, v30

    move/from16 v30, v4

    goto/16 :goto_2b

    .line 1728
    :cond_5e
    iget-object v5, v10, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    iget v5, v5, Lcom/android/server/am/ActivityManagerService;->mWakefulness:I

    move/from16 v23, v1

    const/4 v1, 0x1

    .end local v1    # "schedGroup":I
    .restart local v23    # "schedGroup":I
    if-ne v5, v1, :cond_5f

    iget v1, v14, Lcom/android/server/am/ConnectionRecord;->flags:I

    const/high16 v5, 0x2000000

    and-int/2addr v1, v5

    if-eqz v1, :cond_5f

    .line 1732
    const/4 v0, 0x5

    move/from16 v35, v8

    move-object/from16 v8, v30

    move/from16 v30, v4

    goto/16 :goto_2b

    .line 1734
    :cond_5f
    const/4 v0, 0x6

    move/from16 v35, v8

    move-object/from16 v8, v30

    move/from16 v30, v4

    goto :goto_2b

    .line 1737
    .end local v23    # "schedGroup":I
    .restart local v1    # "schedGroup":I
    :cond_60
    move/from16 v23, v1

    .end local v1    # "schedGroup":I
    .restart local v23    # "schedGroup":I
    const/4 v1, 0x2

    if-ne v0, v1, :cond_63

    .line 1740
    const/4 v1, 0x3

    .line 1741
    .end local v0    # "clientProcState":I
    .local v1, "clientProcState":I
    const/4 v5, 0x0

    .line 1743
    .local v5, "enabled":Z
    :try_start_2
    iget-object v0, v10, Lcom/android/server/am/OomAdjuster;->mPlatformCompat:Lcom/android/internal/compat/IPlatformCompat;
    :try_end_2
    .catch Landroid/os/RemoteException; {:try_start_2 .. :try_end_2} :catch_4

    move/from16 v35, v8

    move/from16 v36, v9

    .end local v8    # "clientAdj":I
    .end local v9    # "curSchedGroup":I
    .local v35, "clientAdj":I
    .local v36, "curSchedGroup":I
    move-object/from16 v8, v30

    .end local v30    # "client":Lcom/android/server/am/ProcessRecord;
    .local v8, "client":Lcom/android/server/am/ProcessRecord;
    :try_start_3
    iget-object v9, v8, Lcom/android/server/am/ProcessRecord;->info:Landroid/content/pm/ApplicationInfo;
    :try_end_3
    .catch Landroid/os/RemoteException; {:try_start_3 .. :try_end_3} :catch_3

    move/from16 v30, v4

    move/from16 v37, v5

    const-wide/32 v4, 0x81f62a4

    .end local v4    # "adj":I
    .end local v5    # "enabled":Z
    .local v30, "adj":I
    .local v37, "enabled":Z
    :try_start_4
    invoke-interface {v0, v4, v5, v9}, Lcom/android/internal/compat/IPlatformCompat;->isChangeEnabled(JLandroid/content/pm/ApplicationInfo;)Z

    move-result v0
    :try_end_4
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_4} :catch_2

    move v5, v0

    .line 1746
    .end local v37    # "enabled":Z
    .restart local v5    # "enabled":Z
    goto :goto_2a

    .line 1745
    .end local v5    # "enabled":Z
    .restart local v37    # "enabled":Z
    :catch_2
    move-exception v0

    goto :goto_29

    .end local v30    # "adj":I
    .end local v37    # "enabled":Z
    .restart local v4    # "adj":I
    .restart local v5    # "enabled":Z
    :catch_3
    move-exception v0

    move/from16 v30, v4

    move/from16 v37, v5

    .end local v4    # "adj":I
    .end local v5    # "enabled":Z
    .restart local v30    # "adj":I
    .restart local v37    # "enabled":Z
    goto :goto_29

    .end local v35    # "clientAdj":I
    .end local v36    # "curSchedGroup":I
    .end local v37    # "enabled":Z
    .restart local v4    # "adj":I
    .restart local v5    # "enabled":Z
    .local v8, "clientAdj":I
    .restart local v9    # "curSchedGroup":I
    .local v30, "client":Lcom/android/server/am/ProcessRecord;
    :catch_4
    move-exception v0

    move/from16 v37, v5

    move/from16 v35, v8

    move/from16 v36, v9

    move-object/from16 v8, v30

    move/from16 v30, v4

    .end local v4    # "adj":I
    .end local v5    # "enabled":Z
    .end local v9    # "curSchedGroup":I
    .local v8, "client":Lcom/android/server/am/ProcessRecord;
    .local v30, "adj":I
    .restart local v35    # "clientAdj":I
    .restart local v36    # "curSchedGroup":I
    .restart local v37    # "enabled":Z
    :goto_29
    move/from16 v5, v37

    .line 1747
    .end local v37    # "enabled":Z
    .restart local v5    # "enabled":Z
    :goto_2a
    if-eqz v5, :cond_62

    .line 1748
    const/16 v0, 0x1000

    invoke-virtual {v14, v0}, Lcom/android/server/am/ConnectionRecord;->hasFlag(I)Z

    move-result v0

    if-eqz v0, :cond_61

    .line 1750
    or-int/lit8 v33, v33, 0x7

    move v0, v1

    goto :goto_2b

    .line 1748
    :cond_61
    move v0, v1

    goto :goto_2b

    .line 1756
    :cond_62
    or-int/lit8 v33, v33, 0x7

    move v0, v1

    goto :goto_2b

    .line 1737
    .end local v1    # "clientProcState":I
    .end local v5    # "enabled":Z
    .end local v35    # "clientAdj":I
    .end local v36    # "curSchedGroup":I
    .restart local v0    # "clientProcState":I
    .restart local v4    # "adj":I
    .local v8, "clientAdj":I
    .restart local v9    # "curSchedGroup":I
    .local v30, "client":Lcom/android/server/am/ProcessRecord;
    :cond_63
    move/from16 v35, v8

    move/from16 v36, v9

    move-object/from16 v8, v30

    move/from16 v30, v4

    .line 1759
    .end local v4    # "adj":I
    .end local v9    # "curSchedGroup":I
    .local v8, "client":Lcom/android/server/am/ProcessRecord;
    .local v30, "adj":I
    .restart local v35    # "clientAdj":I
    :goto_2b
    move v9, v0

    move/from16 v1, v23

    const/16 v5, 0x8

    goto :goto_2c

    .end local v23    # "schedGroup":I
    .end local v35    # "clientAdj":I
    .local v1, "schedGroup":I
    .restart local v4    # "adj":I
    .local v8, "clientAdj":I
    .local v30, "client":Lcom/android/server/am/ProcessRecord;
    :cond_64
    move/from16 v35, v8

    move-object/from16 v8, v30

    move/from16 v30, v4

    .end local v4    # "adj":I
    .local v8, "client":Lcom/android/server/am/ProcessRecord;
    .local v30, "adj":I
    .restart local v35    # "clientAdj":I
    iget v4, v14, Lcom/android/server/am/ConnectionRecord;->flags:I

    const/high16 v5, 0x800000

    and-int/2addr v4, v5

    if-nez v4, :cond_65

    .line 1760
    const/16 v5, 0x8

    if-ge v0, v5, :cond_66

    .line 1762
    const/16 v0, 0x8

    move v9, v0

    goto :goto_2c

    .line 1766
    :cond_65
    const/16 v5, 0x8

    const/4 v4, 0x7

    if-ge v0, v4, :cond_66

    .line 1768
    const/4 v0, 0x7

    move v9, v0

    goto :goto_2c

    .line 1773
    :cond_66
    move v9, v0

    .end local v0    # "clientProcState":I
    .local v9, "clientProcState":I
    :goto_2c
    const/4 v4, 0x3

    if-ge v1, v4, :cond_67

    iget v0, v14, Lcom/android/server/am/ConnectionRecord;->flags:I

    const/high16 v21, 0x80000

    and-int v0, v0, v21

    if-eqz v0, :cond_67

    .line 1775
    const/4 v0, 0x3

    move/from16 v23, v0

    .end local v1    # "schedGroup":I
    .local v0, "schedGroup":I
    goto :goto_2d

    .line 1778
    .end local v0    # "schedGroup":I
    .restart local v1    # "schedGroup":I
    :cond_67
    move/from16 v23, v1

    .end local v1    # "schedGroup":I
    .restart local v23    # "schedGroup":I
    :goto_2d
    if-nez v34, :cond_68

    .line 1779
    iget v0, v10, Lcom/android/server/am/OomAdjuster;->mAdjSeq:I

    invoke-virtual {v14, v9, v0, v6, v7}, Lcom/android/server/am/ConnectionRecord;->trackProcState(IIJ)V

    .line 1782
    :cond_68
    if-le v3, v9, :cond_69

    .line 1783
    move v0, v9

    .line 1784
    .end local v3    # "procState":I
    .local v0, "procState":I
    invoke-virtual {v11, v0}, Lcom/android/server/am/ProcessRecord;->setCurRawProcState(I)V

    .line 1785
    if-nez v2, :cond_6a

    .line 1786
    const-string/jumbo v2, "service"

    goto :goto_2e

    .line 1782
    .end local v0    # "procState":I
    .restart local v3    # "procState":I
    :cond_69
    move v0, v3

    .line 1789
    .end local v3    # "procState":I
    .restart local v0    # "procState":I
    :cond_6a
    :goto_2e
    const/4 v1, 0x7

    if-ge v0, v1, :cond_6b

    iget v3, v14, Lcom/android/server/am/ConnectionRecord;->flags:I

    const/high16 v21, 0x20000000

    and-int v3, v3, v21

    if-eqz v3, :cond_6b

    .line 1791
    const/4 v3, 0x1

    invoke-virtual {v11, v3}, Lcom/android/server/am/ProcessRecord;->setPendingUiClean(Z)V

    .line 1793
    :cond_6b
    if-eqz v2, :cond_6d

    .line 1794
    iput-object v2, v11, Lcom/android/server/am/ProcessRecord;->adjType:Ljava/lang/String;

    .line 1795
    const/4 v3, 0x2

    iput v3, v11, Lcom/android/server/am/ProcessRecord;->adjTypeCode:I

    .line 1797
    iget-object v3, v14, Lcom/android/server/am/ConnectionRecord;->binding:Lcom/android/server/am/AppBindRecord;

    iget-object v3, v3, Lcom/android/server/am/AppBindRecord;->client:Lcom/android/server/am/ProcessRecord;

    iput-object v3, v11, Lcom/android/server/am/ProcessRecord;->adjSource:Ljava/lang/Object;

    .line 1798
    iput v9, v11, Lcom/android/server/am/ProcessRecord;->adjSourceProcState:I

    .line 1799
    iget-object v3, v13, Lcom/android/server/am/ServiceRecord;->instanceName:Landroid/content/ComponentName;

    iput-object v3, v11, Lcom/android/server/am/ProcessRecord;->adjTarget:Ljava/lang/Object;

    .line 1800
    move/from16 v3, v39

    .end local v39    # "logUid":I
    .local v3, "logUid":I
    if-ne v3, v12, :cond_6c

    .line 1801
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v24, v9

    move-object/from16 v9, v38

    .end local v9    # "clientProcState":I
    .local v24, "clientProcState":I
    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v9, v40

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, ", due to "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v14, Lcom/android/server/am/ConnectionRecord;->binding:Lcom/android/server/am/AppBindRecord;

    iget-object v4, v4, Lcom/android/server/am/AppBindRecord;->client:Lcom/android/server/am/ProcessRecord;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, " adj="

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v4, v30

    .end local v30    # "adj":I
    .restart local v4    # "adj":I
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " procState="

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1804
    invoke-static {v0}, Lcom/android/server/am/ProcessList;->makeProcStateString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1801
    invoke-virtual {v10, v15, v1}, Lcom/android/server/am/OomAdjuster;->reportOomAdjMessageLocked(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2f

    .line 1800
    .end local v4    # "adj":I
    .end local v24    # "clientProcState":I
    .restart local v9    # "clientProcState":I
    .restart local v30    # "adj":I
    :cond_6c
    move/from16 v24, v9

    move/from16 v4, v30

    move-object/from16 v9, v40

    .end local v9    # "clientProcState":I
    .end local v30    # "adj":I
    .restart local v4    # "adj":I
    .restart local v24    # "clientProcState":I
    goto :goto_2f

    .line 1793
    .end local v3    # "logUid":I
    .end local v4    # "adj":I
    .end local v24    # "clientProcState":I
    .restart local v9    # "clientProcState":I
    .restart local v30    # "adj":I
    .restart local v39    # "logUid":I
    :cond_6d
    move/from16 v24, v9

    move/from16 v4, v30

    move/from16 v3, v39

    move-object/from16 v9, v40

    .line 1807
    .end local v2    # "adjType":Ljava/lang/String;
    .end local v9    # "clientProcState":I
    .end local v30    # "adj":I
    .end local v39    # "logUid":I
    .restart local v3    # "logUid":I
    .restart local v4    # "adj":I
    .restart local v24    # "clientProcState":I
    :goto_2f
    move v5, v3

    move v3, v4

    move/from16 v1, v24

    const/4 v2, 0x1

    const/16 v24, 0x3

    goto :goto_31

    .line 1817
    .end local v3    # "logUid":I
    .end local v4    # "adj":I
    .end local v14    # "cr":Lcom/android/server/am/ConnectionRecord;
    .end local v24    # "clientProcState":I
    .end local v35    # "clientAdj":I
    .local v6, "cr":Lcom/android/server/am/ConnectionRecord;
    .restart local v7    # "client":Lcom/android/server/am/ProcessRecord;
    .local v8, "clientAdj":I
    .restart local v9    # "clientProcState":I
    .local v37, "adj":I
    .restart local v39    # "logUid":I
    :cond_6e
    move v3, v0

    move-object v14, v6

    move v0, v8

    move v1, v9

    move/from16 v4, v37

    move/from16 v5, v39

    move-object/from16 v9, v40

    const/16 v24, 0x3

    move-object v8, v7

    move-wide/from16 v6, p5

    .end local v6    # "cr":Lcom/android/server/am/ConnectionRecord;
    .end local v7    # "client":Lcom/android/server/am/ProcessRecord;
    .end local v9    # "clientProcState":I
    .end local v37    # "adj":I
    .end local v39    # "logUid":I
    .local v0, "clientAdj":I
    .local v1, "clientProcState":I
    .local v3, "procState":I
    .restart local v4    # "adj":I
    .local v5, "logUid":I
    .local v8, "client":Lcom/android/server/am/ProcessRecord;
    .restart local v14    # "cr":Lcom/android/server/am/ConnectionRecord;
    const/16 v2, 0x384

    if-ge v0, v2, :cond_6f

    .line 1818
    const/4 v2, 0x1

    iput-boolean v2, v11, Lcom/android/server/am/ProcessRecord;->shouldNotFreeze:Z

    goto :goto_30

    .line 1817
    :cond_6f
    const/4 v2, 0x1

    .line 1821
    :goto_30
    move/from16 v35, v0

    move v0, v3

    move v3, v4

    .end local v4    # "adj":I
    .local v0, "procState":I
    .local v3, "adj":I
    .restart local v35    # "clientAdj":I
    :goto_31
    iget v4, v14, Lcom/android/server/am/ConnectionRecord;->flags:I

    const/high16 v18, 0x8000000

    and-int v4, v4, v18

    if-eqz v4, :cond_70

    .line 1822
    iput-boolean v2, v11, Lcom/android/server/am/ProcessRecord;->treatLikeActivity:Z

    .line 1824
    :cond_70
    iget-object v2, v14, Lcom/android/server/am/ConnectionRecord;->activity:Lcom/android/server/wm/ActivityServiceConnectionsHolder;

    .line 1825
    .local v2, "a":Lcom/android/server/wm/ActivityServiceConnectionsHolder;
    iget v4, v14, Lcom/android/server/am/ConnectionRecord;->flags:I

    and-int/lit16 v4, v4, 0x80

    if-eqz v4, :cond_75

    .line 1826
    if-eqz v2, :cond_74

    if-lez v3, :cond_74

    .line 1827
    invoke-virtual {v2}, Lcom/android/server/wm/ActivityServiceConnectionsHolder;->isActivityVisible()Z

    move-result v4

    if-eqz v4, :cond_73

    .line 1828
    const/4 v3, 0x0

    .line 1829
    invoke-virtual {v11, v3}, Lcom/android/server/am/ProcessRecord;->setCurRawAdj(I)V

    .line 1830
    iget v4, v14, Lcom/android/server/am/ConnectionRecord;->flags:I

    move-object/from16 v40, v9

    const/4 v9, 0x4

    and-int/2addr v4, v9

    if-nez v4, :cond_72

    .line 1831
    iget v4, v14, Lcom/android/server/am/ConnectionRecord;->flags:I

    and-int/lit8 v4, v4, 0x40

    if-eqz v4, :cond_71

    .line 1832
    const/16 v23, 0x4

    goto :goto_32

    .line 1834
    :cond_71
    const/16 v23, 0x2

    .line 1837
    :cond_72
    :goto_32
    const/4 v4, 0x0

    invoke-virtual {v11, v4}, Lcom/android/server/am/ProcessRecord;->setCached(Z)V

    .line 1838
    const-string/jumbo v4, "service"

    iput-object v4, v11, Lcom/android/server/am/ProcessRecord;->adjType:Ljava/lang/String;

    .line 1839
    const/4 v4, 0x2

    iput v4, v11, Lcom/android/server/am/ProcessRecord;->adjTypeCode:I

    .line 1841
    iput-object v2, v11, Lcom/android/server/am/ProcessRecord;->adjSource:Ljava/lang/Object;

    .line 1842
    iput v0, v11, Lcom/android/server/am/ProcessRecord;->adjSourceProcState:I

    .line 1843
    iget-object v4, v13, Lcom/android/server/am/ServiceRecord;->instanceName:Landroid/content/ComponentName;

    iput-object v4, v11, Lcom/android/server/am/ProcessRecord;->adjTarget:Ljava/lang/Object;

    .line 1844
    if-ne v5, v12, :cond_76

    .line 1845
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Raise to service w/activity: "

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v10, v15, v4}, Lcom/android/server/am/OomAdjuster;->reportOomAdjMessageLocked(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_33

    .line 1827
    :cond_73
    move-object/from16 v40, v9

    goto :goto_33

    .line 1826
    :cond_74
    move-object/from16 v40, v9

    goto :goto_33

    .line 1825
    :cond_75
    move-object/from16 v40, v9

    .line 1585
    .end local v1    # "clientProcState":I
    .end local v2    # "a":Lcom/android/server/wm/ActivityServiceConnectionsHolder;
    .end local v8    # "client":Lcom/android/server/am/ProcessRecord;
    .end local v14    # "cr":Lcom/android/server/am/ConnectionRecord;
    .end local v34    # "trackedProcState":Z
    .end local v35    # "clientAdj":I
    :cond_76
    :goto_33
    add-int/lit8 v4, v19, 0x1

    move v6, v5

    move v8, v12

    move-object v9, v13

    move-object/from16 v2, v20

    move/from16 v14, v25

    move/from16 v5, v31

    move-object/from16 v31, v38

    move-object/from16 v7, v40

    move/from16 v12, v41

    move-object/from16 v13, v42

    move/from16 v25, v43

    .end local v19    # "i":I
    .local v4, "i":I
    goto/16 :goto_20

    .line 1582
    .end local v20    # "clist":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/am/ConnectionRecord;>;"
    .end local v31    # "conni":I
    .end local v41    # "capabilityFromFGS":I
    .end local v42    # "serviceConnections":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Landroid/os/IBinder;Ljava/util/ArrayList<Lcom/android/server/am/ConnectionRecord;>;>;"
    .end local v43    # "foregroundActivities":Z
    .local v2, "clist":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/am/ConnectionRecord;>;"
    .local v5, "conni":I
    .local v6, "logUid":I
    .local v8, "appUid":I
    .local v9, "s":Lcom/android/server/am/ServiceRecord;
    .local v12, "capabilityFromFGS":I
    .local v13, "serviceConnections":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Landroid/os/IBinder;Ljava/util/ArrayList<Lcom/android/server/am/ConnectionRecord;>;>;"
    .local v14, "is":I
    .local v25, "foregroundActivities":Z
    :cond_77
    move-object/from16 v20, v2

    move/from16 v19, v4

    move-object/from16 v40, v7

    move/from16 v41, v12

    move-object/from16 v42, v13

    move/from16 v43, v25

    move-object/from16 v38, v31

    const/16 v24, 0x3

    move v4, v3

    move/from16 v31, v5

    move v5, v6

    move v12, v8

    move-object v13, v9

    move/from16 v25, v14

    move-wide/from16 v6, p5

    move v3, v0

    .line 1579
    .end local v0    # "procState":I
    .end local v2    # "clist":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/am/ConnectionRecord;>;"
    .end local v6    # "logUid":I
    .end local v8    # "appUid":I
    .end local v9    # "s":Lcom/android/server/am/ServiceRecord;
    .end local v14    # "is":I
    .local v3, "procState":I
    .local v4, "adj":I
    .local v5, "logUid":I
    .local v12, "appUid":I
    .local v13, "s":Lcom/android/server/am/ServiceRecord;
    .local v25, "is":I
    .restart local v31    # "conni":I
    .restart local v41    # "capabilityFromFGS":I
    .restart local v42    # "serviceConnections":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Landroid/os/IBinder;Ljava/util/ArrayList<Lcom/android/server/am/ConnectionRecord;>;>;"
    .restart local v43    # "foregroundActivities":Z
    :goto_34
    add-int/lit8 v0, v31, -0x1

    move v6, v5

    move v8, v12

    move-object v9, v13

    move/from16 v14, v25

    move-object/from16 v31, v38

    move-object/from16 v7, v40

    move/from16 v12, v41

    move-object/from16 v13, v42

    move/from16 v25, v43

    move v5, v0

    .end local v31    # "conni":I
    .local v0, "conni":I
    goto/16 :goto_1e

    .line 1576
    .end local v0    # "conni":I
    .end local v41    # "capabilityFromFGS":I
    .end local v42    # "serviceConnections":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Landroid/os/IBinder;Ljava/util/ArrayList<Lcom/android/server/am/ConnectionRecord;>;>;"
    .end local v43    # "foregroundActivities":Z
    .local v5, "conni":I
    .restart local v6    # "logUid":I
    .restart local v8    # "appUid":I
    .restart local v9    # "s":Lcom/android/server/am/ServiceRecord;
    .local v12, "capabilityFromFGS":I
    .local v13, "serviceConnections":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Landroid/os/IBinder;Ljava/util/ArrayList<Lcom/android/server/am/ConnectionRecord;>;>;"
    .restart local v14    # "is":I
    .local v25, "foregroundActivities":Z
    :cond_78
    move-object/from16 v40, v7

    move/from16 v41, v12

    move-object/from16 v42, v13

    move/from16 v43, v25

    move-object/from16 v38, v31

    const/16 v24, 0x3

    move/from16 v31, v5

    move v5, v6

    move v12, v8

    move-object v13, v9

    move/from16 v25, v14

    move-wide/from16 v6, p5

    .line 1502
    .end local v6    # "logUid":I
    .end local v8    # "appUid":I
    .end local v9    # "s":Lcom/android/server/am/ServiceRecord;
    .end local v13    # "serviceConnections":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Landroid/os/IBinder;Ljava/util/ArrayList<Lcom/android/server/am/ConnectionRecord;>;>;"
    .end local v14    # "is":I
    .local v5, "logUid":I
    .local v12, "appUid":I
    .local v25, "is":I
    .restart local v41    # "capabilityFromFGS":I
    .restart local v43    # "foregroundActivities":Z
    :goto_35
    add-int/lit8 v14, v25, -0x1

    move-wide v1, v6

    move v8, v12

    move-object/from16 v12, v32

    move/from16 v13, v33

    move-object/from16 v7, v40

    move/from16 v0, v41

    move/from16 v9, v43

    move v6, v5

    move-object/from16 v5, v38

    .end local v25    # "is":I
    .restart local v14    # "is":I
    goto/16 :goto_11

    .line 1499
    .end local v5    # "logUid":I
    .end local v32    # "backupTarget":Lcom/android/server/am/BackupRecord;
    .end local v33    # "capability":I
    .end local v41    # "capabilityFromFGS":I
    .end local v43    # "foregroundActivities":Z
    .local v0, "capabilityFromFGS":I
    .restart local v6    # "logUid":I
    .restart local v8    # "appUid":I
    .local v12, "backupTarget":Lcom/android/server/am/BackupRecord;
    .local v13, "capability":I
    .local v25, "foregroundActivities":Z
    :cond_79
    move-object/from16 v38, v5

    move v5, v6

    move-object/from16 v40, v7

    move-object/from16 v32, v12

    move/from16 v33, v13

    move/from16 v43, v25

    const/16 v9, 0x1f4

    const/16 v24, 0x3

    move-wide v6, v1

    move v12, v8

    move/from16 v25, v14

    .line 1854
    .end local v6    # "logUid":I
    .end local v8    # "appUid":I
    .end local v13    # "capability":I
    .end local v14    # "is":I
    .end local v25    # "foregroundActivities":Z
    .restart local v5    # "logUid":I
    .local v12, "appUid":I
    .restart local v32    # "backupTarget":Lcom/android/server/am/BackupRecord;
    .restart local v33    # "capability":I
    .restart local v43    # "foregroundActivities":Z
    :goto_36
    iget-object v1, v11, Lcom/android/server/am/ProcessRecord;->pubProviders:Landroid/util/ArrayMap;

    invoke-virtual {v1}, Landroid/util/ArrayMap;->size()I

    move-result v1

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    move v13, v1

    .line 1855
    .local v13, "provi":I
    :goto_37
    if-ltz v13, :cond_93

    if-gtz v4, :cond_7b

    if-eqz v23, :cond_7b

    const/4 v1, 0x2

    if-le v3, v1, :cond_7a

    goto :goto_38

    :cond_7a
    move/from16 v20, v0

    move v8, v5

    move-wide v5, v6

    move v2, v12

    move-object v12, v15

    goto/16 :goto_47

    .line 1859
    :cond_7b
    :goto_38
    iget-object v1, v11, Lcom/android/server/am/ProcessRecord;->pubProviders:Landroid/util/ArrayMap;

    invoke-virtual {v1, v13}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v1

    move-object v14, v1

    check-cast v14, Lcom/android/server/am/ContentProviderRecord;

    .line 1860
    .local v14, "cpr":Lcom/android/server/am/ContentProviderRecord;
    iget-object v1, v14, Lcom/android/server/am/ContentProviderRecord;->connections:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    move v8, v1

    move/from16 v2, v23

    move/from16 v47, v4

    move v4, v3

    move/from16 v3, v47

    .line 1861
    .end local v23    # "schedGroup":I
    .local v2, "schedGroup":I
    .local v3, "adj":I
    .local v4, "procState":I
    .local v8, "i":I
    :goto_39
    if-ltz v8, :cond_8d

    if-gtz v3, :cond_7d

    if-eqz v2, :cond_7d

    const/4 v1, 0x2

    if-le v4, v1, :cond_7c

    goto :goto_3a

    :cond_7c
    move/from16 v20, v0

    move v8, v5

    move-wide v5, v6

    move/from16 v21, v13

    move-object/from16 v1, v40

    move v13, v2

    move v7, v4

    move v2, v12

    move-object v12, v15

    move v4, v3

    goto/16 :goto_44

    .line 1865
    :cond_7d
    :goto_3a
    iget-object v1, v14, Lcom/android/server/am/ContentProviderRecord;->connections:Ljava/util/ArrayList;

    invoke-virtual {v1, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/am/ContentProviderConnection;

    .line 1866
    .local v1, "conn":Lcom/android/server/am/ContentProviderConnection;
    iget-object v9, v1, Lcom/android/server/am/ContentProviderConnection;->client:Lcom/android/server/am/ProcessRecord;

    .line 1867
    .local v9, "client":Lcom/android/server/am/ProcessRecord;
    if-ne v9, v11, :cond_7e

    .line 1869
    move/from16 v20, v0

    move/from16 v23, v3

    move/from16 v25, v4

    move/from16 v44, v5

    move/from16 v29, v8

    move/from16 v30, v12

    move/from16 v21, v13

    move-object/from16 v31, v15

    move-object/from16 v46, v38

    move-object/from16 v45, v40

    const/4 v12, 0x4

    move v13, v2

    goto/16 :goto_3c

    .line 1871
    :cond_7e
    if-eqz p8, :cond_7f

    .line 1872
    const/16 v19, 0x1

    move/from16 v20, v0

    move-object v0, v1

    .end local v1    # "conn":Lcom/android/server/am/ContentProviderConnection;
    .local v0, "conn":Lcom/android/server/am/ContentProviderConnection;
    .local v20, "capabilityFromFGS":I
    move-object/from16 v1, p0

    move/from16 v21, v13

    move v13, v2

    .end local v2    # "schedGroup":I
    .local v13, "schedGroup":I
    .local v21, "provi":I
    move-object v2, v9

    move/from16 v23, v3

    .end local v3    # "adj":I
    .local v23, "adj":I
    move/from16 v3, p2

    move/from16 v25, v4

    .end local v4    # "procState":I
    .local v25, "procState":I
    move-object/from16 v4, p3

    move/from16 v44, v5

    const/16 v29, 0xc8

    .end local v5    # "logUid":I
    .local v44, "logUid":I
    move/from16 v5, p4

    move-wide/from16 v6, p5

    move/from16 v29, v8

    .end local v8    # "i":I
    .local v29, "i":I
    move/from16 v8, p7

    move/from16 v30, v12

    move-object/from16 v31, v15

    move-object/from16 v46, v38

    move-object/from16 v45, v40

    const/4 v12, 0x4

    move-object v15, v9

    .end local v9    # "client":Lcom/android/server/am/ProcessRecord;
    .end local v12    # "appUid":I
    .local v15, "client":Lcom/android/server/am/ProcessRecord;
    .local v30, "appUid":I
    move/from16 v9, v19

    invoke-direct/range {v1 .. v9}, Lcom/android/server/am/OomAdjuster;->computeOomAdjLocked(Lcom/android/server/am/ProcessRecord;ILcom/android/server/am/ProcessRecord;ZJZZ)Z

    goto :goto_3b

    .line 1875
    .end local v15    # "client":Lcom/android/server/am/ProcessRecord;
    .end local v20    # "capabilityFromFGS":I
    .end local v21    # "provi":I
    .end local v23    # "adj":I
    .end local v25    # "procState":I
    .end local v29    # "i":I
    .end local v30    # "appUid":I
    .end local v44    # "logUid":I
    .local v0, "capabilityFromFGS":I
    .restart local v1    # "conn":Lcom/android/server/am/ContentProviderConnection;
    .restart local v2    # "schedGroup":I
    .restart local v3    # "adj":I
    .restart local v4    # "procState":I
    .restart local v5    # "logUid":I
    .restart local v8    # "i":I
    .restart local v9    # "client":Lcom/android/server/am/ProcessRecord;
    .restart local v12    # "appUid":I
    .local v13, "provi":I
    :cond_7f
    move/from16 v20, v0

    move-object v0, v1

    move/from16 v23, v3

    move/from16 v25, v4

    move/from16 v44, v5

    move/from16 v29, v8

    move/from16 v30, v12

    move/from16 v21, v13

    move-object/from16 v31, v15

    move-object/from16 v46, v38

    move-object/from16 v45, v40

    const/4 v12, 0x4

    move v13, v2

    move-object v15, v9

    .end local v1    # "conn":Lcom/android/server/am/ContentProviderConnection;
    .end local v2    # "schedGroup":I
    .end local v3    # "adj":I
    .end local v4    # "procState":I
    .end local v5    # "logUid":I
    .end local v8    # "i":I
    .end local v9    # "client":Lcom/android/server/am/ProcessRecord;
    .end local v12    # "appUid":I
    .local v0, "conn":Lcom/android/server/am/ContentProviderConnection;
    .local v13, "schedGroup":I
    .restart local v15    # "client":Lcom/android/server/am/ProcessRecord;
    .restart local v20    # "capabilityFromFGS":I
    .restart local v21    # "provi":I
    .restart local v23    # "adj":I
    .restart local v25    # "procState":I
    .restart local v29    # "i":I
    .restart local v30    # "appUid":I
    .restart local v44    # "logUid":I
    iget v1, v15, Lcom/android/server/am/ProcessRecord;->setAdj:I

    invoke-virtual {v15, v1}, Lcom/android/server/am/ProcessRecord;->setCurRawAdj(I)V

    .line 1876
    iget v1, v15, Lcom/android/server/am/ProcessRecord;->setProcState:I

    invoke-virtual {v15, v1}, Lcom/android/server/am/ProcessRecord;->setCurRawProcState(I)V

    .line 1879
    :goto_3b
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object v3, v15

    move/from16 v4, v25

    move/from16 v5, v23

    move/from16 v6, p7

    invoke-direct/range {v1 .. v6}, Lcom/android/server/am/OomAdjuster;->shouldSkipDueToCycle(Lcom/android/server/am/ProcessRecord;Lcom/android/server/am/ProcessRecord;IIZ)Z

    move-result v1

    if-eqz v1, :cond_80

    .line 1880
    nop

    .line 1864
    .end local v15    # "client":Lcom/android/server/am/ProcessRecord;
    .end local v20    # "capabilityFromFGS":I
    .end local v21    # "provi":I
    .end local v23    # "adj":I
    .end local v25    # "procState":I
    .end local v29    # "i":I
    .end local v30    # "appUid":I
    .end local v44    # "logUid":I
    .local v0, "capabilityFromFGS":I
    .restart local v2    # "schedGroup":I
    .restart local v3    # "adj":I
    .restart local v4    # "procState":I
    .restart local v5    # "logUid":I
    .restart local v8    # "i":I
    .restart local v12    # "appUid":I
    .local v13, "provi":I
    :goto_3c
    move-wide/from16 v5, p5

    move v2, v13

    move/from16 v3, v23

    move/from16 v4, v25

    move/from16 v13, v30

    move-object/from16 v12, v31

    move/from16 v8, v44

    move-object/from16 v1, v45

    move-object/from16 v38, v46

    .end local v0    # "capabilityFromFGS":I
    .end local v2    # "schedGroup":I
    .end local v3    # "adj":I
    .end local v4    # "procState":I
    .end local v5    # "logUid":I
    .end local v8    # "i":I
    .end local v12    # "appUid":I
    .local v13, "schedGroup":I
    .restart local v20    # "capabilityFromFGS":I
    .restart local v21    # "provi":I
    .restart local v23    # "adj":I
    .restart local v25    # "procState":I
    .restart local v29    # "i":I
    .restart local v30    # "appUid":I
    .restart local v44    # "logUid":I
    goto/16 :goto_43

    .line 1883
    .local v0, "conn":Lcom/android/server/am/ContentProviderConnection;
    .restart local v15    # "client":Lcom/android/server/am/ProcessRecord;
    :cond_80
    invoke-virtual {v15}, Lcom/android/server/am/ProcessRecord;->getCurRawAdj()I

    move-result v9

    .line 1884
    .local v9, "clientAdj":I
    invoke-virtual {v15}, Lcom/android/server/am/ProcessRecord;->getCurRawProcState()I

    move-result v1

    .line 1886
    .local v1, "clientProcState":I
    const/16 v2, 0x10

    if-lt v1, v2, :cond_81

    .line 1889
    const/16 v1, 0x13

    .line 1891
    :cond_81
    const/4 v3, 0x0

    .line 1892
    .local v3, "adjType":Ljava/lang/String;
    move/from16 v4, v23

    .end local v23    # "adj":I
    .local v4, "adj":I
    if-le v4, v9, :cond_85

    .line 1893
    iget-boolean v5, v11, Lcom/android/server/am/ProcessRecord;->hasShownUi:Z

    if-eqz v5, :cond_82

    invoke-virtual/range {p1 .. p1}, Lcom/android/server/am/ProcessRecord;->getCachedIsHomeProcess()Z

    move-result v5

    if-nez v5, :cond_82

    const/16 v5, 0xc8

    if-le v9, v5, :cond_83

    .line 1895
    const-string v3, "cch-ui-provider"

    goto :goto_3e

    .line 1893
    :cond_82
    const/16 v5, 0xc8

    .line 1897
    :cond_83
    if-lez v9, :cond_84

    .line 1898
    move v6, v9

    goto :goto_3d

    :cond_84
    const/4 v6, 0x0

    :goto_3d
    move v4, v6

    .line 1899
    invoke-virtual {v11, v4}, Lcom/android/server/am/ProcessRecord;->setCurRawAdj(I)V

    .line 1900
    const-string/jumbo v3, "provider"

    .line 1902
    :goto_3e
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/am/ProcessRecord;->isCached()Z

    move-result v6

    invoke-virtual {v15}, Lcom/android/server/am/ProcessRecord;->isCached()Z

    move-result v7

    and-int/2addr v6, v7

    invoke-virtual {v11, v6}, Lcom/android/server/am/ProcessRecord;->setCached(Z)V

    goto :goto_3f

    .line 1892
    :cond_85
    const/16 v5, 0xc8

    .line 1905
    :goto_3f
    if-gt v1, v12, :cond_88

    .line 1906
    if-nez v3, :cond_86

    .line 1907
    const-string/jumbo v3, "provider"

    .line 1909
    :cond_86
    const/4 v6, 0x2

    if-ne v1, v6, :cond_87

    .line 1910
    const/4 v1, 0x3

    goto :goto_40

    .line 1912
    :cond_87
    const/4 v1, 0x5

    goto :goto_40

    .line 1905
    :cond_88
    const/4 v6, 0x2

    .line 1916
    :goto_40
    iget v7, v10, Lcom/android/server/am/OomAdjuster;->mAdjSeq:I

    move-wide/from16 v5, p5

    invoke-virtual {v0, v1, v7, v5, v6}, Lcom/android/server/am/ContentProviderConnection;->trackProcState(IIJ)V

    .line 1917
    move/from16 v7, v25

    .end local v25    # "procState":I
    .local v7, "procState":I
    if-le v7, v1, :cond_89

    .line 1918
    move v7, v1

    .line 1919
    invoke-virtual {v11, v7}, Lcom/android/server/am/ProcessRecord;->setCurRawProcState(I)V

    .line 1921
    :cond_89
    invoke-virtual {v15}, Lcom/android/server/am/ProcessRecord;->getCurrentSchedulingGroup()I

    move-result v2

    if-le v2, v13, :cond_8a

    .line 1922
    const/4 v2, 0x2

    .end local v13    # "schedGroup":I
    .restart local v2    # "schedGroup":I
    goto :goto_41

    .line 1921
    .end local v2    # "schedGroup":I
    .restart local v13    # "schedGroup":I
    :cond_8a
    move v2, v13

    .line 1924
    .end local v13    # "schedGroup":I
    .restart local v2    # "schedGroup":I
    :goto_41
    if-eqz v3, :cond_8c

    .line 1925
    iput-object v3, v11, Lcom/android/server/am/ProcessRecord;->adjType:Ljava/lang/String;

    .line 1926
    const/4 v13, 0x1

    iput v13, v11, Lcom/android/server/am/ProcessRecord;->adjTypeCode:I

    .line 1928
    iput-object v15, v11, Lcom/android/server/am/ProcessRecord;->adjSource:Ljava/lang/Object;

    .line 1929
    iput v1, v11, Lcom/android/server/am/ProcessRecord;->adjSourceProcState:I

    .line 1930
    iget-object v13, v14, Lcom/android/server/am/ContentProviderRecord;->name:Landroid/content/ComponentName;

    iput-object v13, v11, Lcom/android/server/am/ProcessRecord;->adjTarget:Ljava/lang/Object;

    .line 1931
    move/from16 v13, v30

    move/from16 v8, v44

    .end local v30    # "appUid":I
    .end local v44    # "logUid":I
    .local v8, "logUid":I
    .local v13, "appUid":I
    if-ne v8, v13, :cond_8b

    .line 1932
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v23, v1

    move-object/from16 v1, v46

    .end local v1    # "clientProcState":I
    .local v23, "clientProcState":I
    invoke-virtual {v12, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v38, v1

    move-object/from16 v1, v45

    invoke-virtual {v12, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-object/from16 v25, v0

    .end local v0    # "conn":Lcom/android/server/am/ContentProviderConnection;
    .local v25, "conn":Lcom/android/server/am/ContentProviderConnection;
    const-string v0, ", due to "

    invoke-virtual {v12, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " adj="

    invoke-virtual {v12, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " procState="

    invoke-virtual {v12, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1935
    invoke-static {v7}, Lcom/android/server/am/ProcessList;->makeProcStateString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v12, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1932
    move-object/from16 v12, v31

    invoke-virtual {v10, v12, v0}, Lcom/android/server/am/OomAdjuster;->reportOomAdjMessageLocked(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_42

    .line 1931
    .end local v23    # "clientProcState":I
    .end local v25    # "conn":Lcom/android/server/am/ContentProviderConnection;
    .restart local v0    # "conn":Lcom/android/server/am/ContentProviderConnection;
    .restart local v1    # "clientProcState":I
    :cond_8b
    move-object/from16 v25, v0

    move/from16 v23, v1

    move-object/from16 v12, v31

    move-object/from16 v1, v45

    move-object/from16 v38, v46

    .end local v0    # "conn":Lcom/android/server/am/ContentProviderConnection;
    .end local v1    # "clientProcState":I
    .restart local v23    # "clientProcState":I
    .restart local v25    # "conn":Lcom/android/server/am/ContentProviderConnection;
    goto :goto_42

    .line 1924
    .end local v8    # "logUid":I
    .end local v13    # "appUid":I
    .end local v23    # "clientProcState":I
    .end local v25    # "conn":Lcom/android/server/am/ContentProviderConnection;
    .restart local v0    # "conn":Lcom/android/server/am/ContentProviderConnection;
    .restart local v1    # "clientProcState":I
    .restart local v30    # "appUid":I
    .restart local v44    # "logUid":I
    :cond_8c
    move-object/from16 v25, v0

    move/from16 v23, v1

    move/from16 v13, v30

    move-object/from16 v12, v31

    move/from16 v8, v44

    move-object/from16 v1, v45

    move-object/from16 v38, v46

    .line 1864
    .end local v0    # "conn":Lcom/android/server/am/ContentProviderConnection;
    .end local v1    # "clientProcState":I
    .end local v3    # "adjType":Ljava/lang/String;
    .end local v9    # "clientAdj":I
    .end local v15    # "client":Lcom/android/server/am/ProcessRecord;
    .end local v30    # "appUid":I
    .end local v44    # "logUid":I
    .restart local v8    # "logUid":I
    .restart local v13    # "appUid":I
    :goto_42
    move v3, v4

    move v4, v7

    .end local v7    # "procState":I
    .local v3, "adj":I
    .local v4, "procState":I
    :goto_43
    add-int/lit8 v0, v29, -0x1

    move-object/from16 v40, v1

    move-wide v6, v5

    move v5, v8

    move-object v15, v12

    move v12, v13

    move/from16 v13, v21

    const/16 v9, 0x1f4

    move v8, v0

    move/from16 v0, v20

    .end local v29    # "i":I
    .local v0, "i":I
    goto/16 :goto_39

    .line 1861
    .end local v20    # "capabilityFromFGS":I
    .end local v21    # "provi":I
    .local v0, "capabilityFromFGS":I
    .restart local v5    # "logUid":I
    .local v8, "i":I
    .restart local v12    # "appUid":I
    .local v13, "provi":I
    :cond_8d
    move/from16 v20, v0

    move/from16 v29, v8

    move/from16 v21, v13

    move-object/from16 v1, v40

    move v13, v2

    move v8, v5

    move-wide v5, v6

    move v2, v12

    move-object v12, v15

    move v7, v4

    move v4, v3

    .line 1942
    .end local v0    # "capabilityFromFGS":I
    .end local v3    # "adj":I
    .end local v5    # "logUid":I
    .end local v12    # "appUid":I
    .local v2, "appUid":I
    .local v4, "adj":I
    .restart local v7    # "procState":I
    .local v8, "logUid":I
    .local v13, "schedGroup":I
    .restart local v20    # "capabilityFromFGS":I
    .restart local v21    # "provi":I
    :goto_44
    invoke-virtual {v14}, Lcom/android/server/am/ContentProviderRecord;->hasExternalProcessHandles()Z

    move-result v0

    if-eqz v0, :cond_92

    .line 1943
    if-lez v4, :cond_8f

    .line 1944
    const/4 v3, 0x0

    .line 1945
    .end local v4    # "adj":I
    .restart local v3    # "adj":I
    invoke-virtual {v11, v3}, Lcom/android/server/am/ProcessRecord;->setCurRawAdj(I)V

    .line 1946
    const/4 v0, 0x2

    .line 1947
    .end local v13    # "schedGroup":I
    .local v0, "schedGroup":I
    const/4 v4, 0x0

    invoke-virtual {v11, v4}, Lcom/android/server/am/ProcessRecord;->setCached(Z)V

    .line 1948
    const-string v4, "ext-provider"

    iput-object v4, v11, Lcom/android/server/am/ProcessRecord;->adjType:Ljava/lang/String;

    .line 1949
    iget-object v4, v14, Lcom/android/server/am/ContentProviderRecord;->name:Landroid/content/ComponentName;

    iput-object v4, v11, Lcom/android/server/am/ProcessRecord;->adjTarget:Ljava/lang/Object;

    .line 1950
    if-ne v8, v2, :cond_8e

    .line 1951
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Raise adj to external provider: "

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v10, v12, v4}, Lcom/android/server/am/OomAdjuster;->reportOomAdjMessageLocked(Ljava/lang/String;Ljava/lang/String;)V

    .line 1955
    :cond_8e
    move v13, v0

    goto :goto_45

    .line 1943
    .end local v0    # "schedGroup":I
    .end local v3    # "adj":I
    .restart local v4    # "adj":I
    .restart local v13    # "schedGroup":I
    :cond_8f
    move v3, v4

    .line 1955
    .end local v4    # "adj":I
    .restart local v3    # "adj":I
    :goto_45
    const/4 v0, 0x6

    if-le v7, v0, :cond_91

    .line 1956
    const/4 v0, 0x6

    .line 1957
    .end local v7    # "procState":I
    .local v0, "procState":I
    invoke-virtual {v11, v0}, Lcom/android/server/am/ProcessRecord;->setCurRawProcState(I)V

    .line 1958
    if-ne v8, v2, :cond_90

    .line 1959
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Raise procstate to external provider: "

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v10, v12, v4}, Lcom/android/server/am/OomAdjuster;->reportOomAdjMessageLocked(Ljava/lang/String;Ljava/lang/String;)V

    .line 1858
    .end local v14    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    :cond_90
    move v4, v3

    move/from16 v23, v13

    move v3, v0

    goto :goto_46

    .line 1955
    .end local v0    # "procState":I
    .restart local v7    # "procState":I
    .restart local v14    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    :cond_91
    move v4, v3

    move v3, v7

    move/from16 v23, v13

    goto :goto_46

    .line 1942
    .end local v3    # "adj":I
    .restart local v4    # "adj":I
    :cond_92
    move v3, v7

    move/from16 v23, v13

    .line 1858
    .end local v7    # "procState":I
    .end local v13    # "schedGroup":I
    .end local v14    # "cpr":Lcom/android/server/am/ContentProviderRecord;
    .local v3, "procState":I
    .local v23, "schedGroup":I
    :goto_46
    add-int/lit8 v13, v21, -0x1

    move-object/from16 v40, v1

    move-wide v6, v5

    move v5, v8

    move-object v15, v12

    move/from16 v0, v20

    const/16 v9, 0x1f4

    move v12, v2

    .end local v21    # "provi":I
    .local v13, "provi":I
    goto/16 :goto_37

    .line 1855
    .end local v2    # "appUid":I
    .end local v8    # "logUid":I
    .end local v20    # "capabilityFromFGS":I
    .local v0, "capabilityFromFGS":I
    .restart local v5    # "logUid":I
    .restart local v12    # "appUid":I
    :cond_93
    move/from16 v20, v0

    move v8, v5

    move-wide v5, v6

    move v2, v12

    move/from16 v21, v13

    move-object v12, v15

    .line 1966
    .end local v0    # "capabilityFromFGS":I
    .end local v5    # "logUid":I
    .end local v12    # "appUid":I
    .end local v13    # "provi":I
    .restart local v2    # "appUid":I
    .restart local v8    # "logUid":I
    .restart local v20    # "capabilityFromFGS":I
    :goto_47
    iget-wide v0, v11, Lcom/android/server/am/ProcessRecord;->lastProviderTime:J

    const-wide/16 v13, 0x0

    cmp-long v0, v0, v13

    if-lez v0, :cond_95

    iget-wide v0, v11, Lcom/android/server/am/ProcessRecord;->lastProviderTime:J

    iget-object v7, v10, Lcom/android/server/am/OomAdjuster;->mConstants:Lcom/android/server/am/ActivityManagerConstants;

    iget-wide v13, v7, Lcom/android/server/am/ActivityManagerConstants;->CONTENT_PROVIDER_RETAIN_TIME:J

    add-long/2addr v0, v13

    cmp-long v0, v0, v5

    if-lez v0, :cond_95

    .line 1968
    const/16 v1, 0x2bc

    if-le v4, v1, :cond_94

    .line 1969
    const/16 v4, 0x2bc

    .line 1970
    const/16 v23, 0x0

    .line 1971
    const/4 v1, 0x0

    invoke-virtual {v11, v1}, Lcom/android/server/am/ProcessRecord;->setCached(Z)V

    .line 1972
    const-string/jumbo v0, "recent-provider"

    iput-object v0, v11, Lcom/android/server/am/ProcessRecord;->adjType:Ljava/lang/String;

    .line 1973
    if-ne v8, v2, :cond_94

    .line 1974
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Raise adj to recent provider: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v10, v12, v0}, Lcom/android/server/am/OomAdjuster;->reportOomAdjMessageLocked(Ljava/lang/String;Ljava/lang/String;)V

    .line 1978
    :cond_94
    const/16 v0, 0xf

    if-le v3, v0, :cond_95

    .line 1979
    const/16 v3, 0xf

    .line 1980
    const-string/jumbo v0, "recent-provider"

    iput-object v0, v11, Lcom/android/server/am/ProcessRecord;->adjType:Ljava/lang/String;

    .line 1981
    if-ne v8, v2, :cond_95

    .line 1982
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Raise procstate to recent provider: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v10, v12, v0}, Lcom/android/server/am/OomAdjuster;->reportOomAdjMessageLocked(Ljava/lang/String;Ljava/lang/String;)V

    .line 1988
    :cond_95
    const/16 v1, 0x13

    if-lt v3, v1, :cond_97

    .line 1989
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/am/ProcessRecord;->hasClientActivities()Z

    move-result v0

    if-eqz v0, :cond_96

    .line 1991
    const/16 v3, 0x11

    .line 1992
    const-string v0, "cch-client-act"

    iput-object v0, v11, Lcom/android/server/am/ProcessRecord;->adjType:Ljava/lang/String;

    goto :goto_48

    .line 1993
    :cond_96
    iget-boolean v0, v11, Lcom/android/server/am/ProcessRecord;->treatLikeActivity:Z

    if-eqz v0, :cond_97

    .line 1996
    const/16 v3, 0x10

    .line 1997
    const-string v0, "cch-as-act"

    iput-object v0, v11, Lcom/android/server/am/ProcessRecord;->adjType:Ljava/lang/String;

    .line 2001
    :cond_97
    :goto_48
    const/16 v0, 0x1f4

    if-ne v4, v0, :cond_9d

    .line 2002
    if-eqz p4, :cond_9c

    if-nez p7, :cond_9c

    .line 2003
    iget v0, v10, Lcom/android/server/am/OomAdjuster;->mNewNumAServiceProcs:I

    iget v1, v10, Lcom/android/server/am/OomAdjuster;->mNumServiceProcs:I

    div-int/lit8 v1, v1, 0x3

    if-le v0, v1, :cond_98

    const/4 v9, 0x1

    goto :goto_49

    :cond_98
    const/4 v9, 0x0

    :goto_49
    iput-boolean v9, v11, Lcom/android/server/am/ProcessRecord;->serviceb:Z

    .line 2004
    iget v0, v10, Lcom/android/server/am/OomAdjuster;->mNewNumServiceProcs:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, v10, Lcom/android/server/am/OomAdjuster;->mNewNumServiceProcs:I

    .line 2006
    iget-boolean v0, v11, Lcom/android/server/am/ProcessRecord;->serviceb:Z

    if-nez v0, :cond_9b

    .line 2011
    iget-object v0, v10, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    iget v0, v0, Lcom/android/server/am/ActivityManagerService;->mLastMemoryLevel:I

    if-lez v0, :cond_9a

    iget-wide v0, v11, Lcom/android/server/am/ProcessRecord;->lastPss:J

    iget-object v7, v10, Lcom/android/server/am/OomAdjuster;->mProcessList:Lcom/android/server/am/ProcessList;

    .line 2012
    invoke-virtual {v7}, Lcom/android/server/am/ProcessList;->getCachedRestoreThresholdKb()J

    move-result-wide v12

    cmp-long v0, v0, v12

    if-ltz v0, :cond_99

    .line 2013
    const/4 v1, 0x1

    iput-boolean v1, v11, Lcom/android/server/am/ProcessRecord;->serviceHighRam:Z

    .line 2014
    iput-boolean v1, v11, Lcom/android/server/am/ProcessRecord;->serviceb:Z

    const/4 v1, 0x0

    goto :goto_4b

    .line 2012
    :cond_99
    const/4 v1, 0x1

    goto :goto_4a

    .line 2011
    :cond_9a
    const/4 v1, 0x1

    .line 2017
    :goto_4a
    iget v0, v10, Lcom/android/server/am/OomAdjuster;->mNewNumAServiceProcs:I

    add-int/2addr v0, v1

    iput v0, v10, Lcom/android/server/am/OomAdjuster;->mNewNumAServiceProcs:I

    const/4 v1, 0x0

    goto :goto_4b

    .line 2021
    :cond_9b
    const/4 v1, 0x0

    iput-boolean v1, v11, Lcom/android/server/am/ProcessRecord;->serviceHighRam:Z

    goto :goto_4b

    .line 2002
    :cond_9c
    const/4 v1, 0x0

    .line 2024
    :goto_4b
    iget-boolean v0, v11, Lcom/android/server/am/ProcessRecord;->serviceb:Z

    if-eqz v0, :cond_9e

    .line 2025
    const/16 v4, 0x320

    goto :goto_4c

    .line 2001
    :cond_9d
    const/4 v1, 0x0

    .line 2029
    :cond_9e
    :goto_4c
    invoke-virtual {v11, v4}, Lcom/android/server/am/ProcessRecord;->setCurRawAdj(I)V

    .line 2033
    iget v0, v11, Lcom/android/server/am/ProcessRecord;->maxAdj:I

    if-le v4, v0, :cond_a0

    .line 2034
    iget v4, v11, Lcom/android/server/am/ProcessRecord;->maxAdj:I

    .line 2035
    iget v0, v11, Lcom/android/server/am/ProcessRecord;->maxAdj:I

    const/16 v7, 0xfa

    if-gt v0, v7, :cond_9f

    .line 2036
    const/16 v23, 0x2

    move/from16 v0, v23

    goto :goto_4d

    .line 2035
    :cond_9f
    move/from16 v0, v23

    goto :goto_4d

    .line 2033
    :cond_a0
    move/from16 v0, v23

    .line 2042
    .end local v23    # "schedGroup":I
    .local v0, "schedGroup":I
    :goto_4d
    const/4 v7, 0x5

    if-lt v3, v7, :cond_a1

    iget-object v7, v10, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    iget v7, v7, Lcom/android/server/am/ActivityManagerService;->mWakefulness:I

    const/4 v9, 0x1

    if-eq v7, v9, :cond_a2

    .line 2044
    if-le v0, v9, :cond_a2

    .line 2045
    const/4 v0, 0x1

    goto :goto_4e

    .line 2042
    :cond_a1
    const/4 v9, 0x1

    .line 2050
    :cond_a2
    :goto_4e
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/am/ProcessRecord;->hasForegroundServices()Z

    move-result v7

    if-eqz v7, :cond_a3

    .line 2051
    or-int v13, v33, v20

    .end local v33    # "capability":I
    .local v13, "capability":I
    goto :goto_4f

    .line 2050
    .end local v13    # "capability":I
    .restart local v33    # "capability":I
    :cond_a3
    move/from16 v13, v33

    .line 2054
    .end local v33    # "capability":I
    .restart local v13    # "capability":I
    :goto_4f
    invoke-direct {v10, v11, v3}, Lcom/android/server/am/OomAdjuster;->getDefaultCapability(Lcom/android/server/am/ProcessRecord;I)I

    move-result v7

    or-int/2addr v7, v13

    .line 2061
    .end local v13    # "capability":I
    .local v7, "capability":I
    invoke-virtual {v11, v4}, Lcom/android/server/am/ProcessRecord;->modifyRawOomAdj(I)I

    move-result v12

    iput v12, v11, Lcom/android/server/am/ProcessRecord;->curAdj:I

    .line 2062
    iput v7, v11, Lcom/android/server/am/ProcessRecord;->curCapability:I

    .line 2063
    invoke-virtual {v11, v0}, Lcom/android/server/am/ProcessRecord;->setCurrentSchedulingGroup(I)V

    .line 2064
    invoke-virtual {v11, v3}, Lcom/android/server/am/ProcessRecord;->setCurProcState(I)V

    .line 2065
    invoke-virtual {v11, v3}, Lcom/android/server/am/ProcessRecord;->setCurRawProcState(I)V

    .line 2066
    move/from16 v12, v43

    .end local v43    # "foregroundActivities":Z
    .local v12, "foregroundActivities":Z
    invoke-virtual {v11, v12}, Lcom/android/server/am/ProcessRecord;->setHasForegroundActivities(Z)V

    .line 2067
    iget v13, v10, Lcom/android/server/am/OomAdjuster;->mAdjSeq:I

    iput v13, v11, Lcom/android/server/am/ProcessRecord;->completedAdjSeq:I

    .line 2070
    iget v13, v11, Lcom/android/server/am/ProcessRecord;->curAdj:I

    move/from16 v14, v28

    .end local v28    # "prevAppAdj":I
    .local v14, "prevAppAdj":I
    if-lt v13, v14, :cond_a6

    invoke-virtual/range {p1 .. p1}, Lcom/android/server/am/ProcessRecord;->getCurProcState()I

    move-result v13

    move/from16 v15, v27

    .end local v27    # "prevProcState":I
    .local v15, "prevProcState":I
    if-lt v13, v15, :cond_a5

    iget v13, v11, Lcom/android/server/am/ProcessRecord;->curCapability:I

    move/from16 v1, v26

    .end local v26    # "prevCapability":I
    .local v1, "prevCapability":I
    if-eq v13, v1, :cond_a4

    goto :goto_50

    :cond_a4
    const/4 v9, 0x0

    goto :goto_50

    .end local v1    # "prevCapability":I
    .restart local v26    # "prevCapability":I
    :cond_a5
    move/from16 v1, v26

    .end local v26    # "prevCapability":I
    .restart local v1    # "prevCapability":I
    goto :goto_50

    .end local v1    # "prevCapability":I
    .end local v15    # "prevProcState":I
    .restart local v26    # "prevCapability":I
    .restart local v27    # "prevProcState":I
    :cond_a6
    move/from16 v1, v26

    move/from16 v15, v27

    .end local v26    # "prevCapability":I
    .end local v27    # "prevProcState":I
    .restart local v1    # "prevCapability":I
    .restart local v15    # "prevProcState":I
    :goto_50
    return v9
.end method

.method private static createAdjusterThread()Lcom/android/server/ServiceThread;
    .locals 4

    .line 226
    new-instance v0, Lcom/android/server/ServiceThread;

    const-string v1, "OomAdjuster"

    const/16 v2, -0xa

    const/4 v3, 0x0

    invoke-direct {v0, v1, v2, v3}, Lcom/android/server/ServiceThread;-><init>(Ljava/lang/String;IZ)V

    .line 228
    .local v0, "adjusterThread":Lcom/android/server/ServiceThread;
    invoke-virtual {v0}, Lcom/android/server/ServiceThread;->start()V

    .line 229
    invoke-virtual {v0}, Lcom/android/server/ServiceThread;->getThreadHandler()Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcom/android/server/am/-$$Lambda$OomAdjuster$w2JKyOlVhlVlGBOm72ve5OICjWM;

    invoke-direct {v2, v0}, Lcom/android/server/am/-$$Lambda$OomAdjuster$w2JKyOlVhlVlGBOm72ve5OICjWM;-><init>(Lcom/android/server/ServiceThread;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 231
    return-object v0
.end method

.method private getDefaultCapability(Lcom/android/server/am/ProcessRecord;I)I
    .locals 2
    .param p1, "app"    # Lcom/android/server/am/ProcessRecord;
    .param p2, "procState"    # I

    .line 2075
    if-eqz p2, :cond_2

    const/4 v0, 0x1

    if-eq p2, v0, :cond_2

    const/4 v0, 0x2

    if-eq p2, v0, :cond_2

    const/4 v0, 0x4

    const/4 v1, 0x0

    if-eq p2, v0, :cond_0

    .line 2096
    return v1

    .line 2083
    :cond_0
    invoke-virtual {p1}, Lcom/android/server/am/ProcessRecord;->hasForegroundServices()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 2086
    return v1

    .line 2091
    :cond_1
    const/4 v0, 0x6

    return v0

    .line 2079
    :cond_2
    const/4 v0, 0x7

    return v0
.end method

.method static synthetic lambda$createAdjusterThread$0(Lcom/android/server/ServiceThread;)V
    .locals 2
    .param p0, "adjusterThread"    # Lcom/android/server/ServiceThread;

    .line 229
    nop

    .line 230
    invoke-virtual {p0}, Lcom/android/server/ServiceThread;->getThreadId()I

    move-result v0

    .line 229
    const/4 v1, 0x5

    invoke-static {v0, v1}, Landroid/os/Process;->setThreadGroupAndCpuset(II)V

    return-void
.end method

.method static synthetic lambda$new$1(Landroid/os/Message;)Z
    .locals 6
    .param p0, "msg"    # Landroid/os/Message;

    .line 245
    iget v0, p0, Landroid/os/Message;->arg1:I

    .line 246
    .local v0, "pid":I
    iget v1, p0, Landroid/os/Message;->arg2:I

    .line 247
    .local v1, "group":I
    const-wide/16 v2, 0x40

    invoke-static {v2, v3}, Landroid/os/Trace;->isTagEnabled(J)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 248
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "setProcessGroup "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v5, " to "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v3, v4}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    .line 252
    :cond_0
    :try_start_0
    invoke-static {v0, v1}, Landroid/os/Process;->setProcessGroup(II)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 258
    :goto_0
    invoke-static {v2, v3}, Landroid/os/Trace;->traceEnd(J)V

    .line 259
    goto :goto_1

    .line 258
    :catchall_0
    move-exception v4

    invoke-static {v2, v3}, Landroid/os/Trace;->traceEnd(J)V

    .line 259
    throw v4

    .line 253
    :catch_0
    move-exception v4

    goto :goto_0

    .line 260
    :goto_1
    const/4 v2, 0x1

    return v2
.end method

.method private maybeUpdateLastTopTime(Lcom/android/server/am/ProcessRecord;J)V
    .locals 2
    .param p1, "app"    # Lcom/android/server/am/ProcessRecord;
    .param p2, "nowUptime"    # J

    .line 2531
    iget v0, p1, Lcom/android/server/am/ProcessRecord;->setProcState:I

    const/4 v1, 0x2

    if-gt v0, v1, :cond_0

    .line 2532
    invoke-virtual {p1}, Lcom/android/server/am/ProcessRecord;->getCurProcState()I

    move-result v0

    if-le v0, v1, :cond_0

    .line 2533
    iput-wide p2, p1, Lcom/android/server/am/ProcessRecord;->lastTopTime:J

    .line 2535
    :cond_0
    return-void
.end method

.method private maybeUpdateUsageStatsLocked(Lcom/android/server/am/ProcessRecord;J)V
    .locals 9
    .param p1, "app"    # Lcom/android/server/am/ProcessRecord;
    .param p2, "nowElapsed"    # J

    .line 2488
    iget-object v0, p0, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v0, v0, Lcom/android/server/am/ActivityManagerService;->mUsageStatsService:Landroid/app/usage/UsageStatsManagerInternal;

    if-nez v0, :cond_0

    .line 2489
    return-void

    .line 2495
    :cond_0
    invoke-virtual {p1}, Lcom/android/server/am/ProcessRecord;->getCurProcState()I

    move-result v0

    const/4 v1, 0x2

    const/4 v2, 0x6

    const-wide/16 v3, 0x0

    if-le v0, v1, :cond_6

    .line 2496
    invoke-virtual {p1}, Lcom/android/server/am/ProcessRecord;->getCurProcState()I

    move-result v0

    const/4 v1, 0x3

    if-ne v0, v1, :cond_1

    goto :goto_0

    .line 2499
    :cond_1
    invoke-virtual {p1}, Lcom/android/server/am/ProcessRecord;->getCurProcState()I

    move-result v0

    const/4 v1, 0x4

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-gt v0, v1, :cond_4

    .line 2500
    invoke-virtual {p1}, Lcom/android/server/am/ProcessRecord;->getFgInteractionTime()J

    move-result-wide v0

    cmp-long v0, v0, v3

    if-nez v0, :cond_2

    .line 2501
    invoke-virtual {p1, p2, p3}, Lcom/android/server/am/ProcessRecord;->setFgInteractionTime(J)V

    .line 2502
    const/4 v0, 0x0

    .local v0, "isInteraction":Z
    goto :goto_1

    .line 2504
    .end local v0    # "isInteraction":Z
    :cond_2
    invoke-virtual {p1}, Lcom/android/server/am/ProcessRecord;->getFgInteractionTime()J

    move-result-wide v0

    iget-object v7, p0, Lcom/android/server/am/OomAdjuster;->mConstants:Lcom/android/server/am/ActivityManagerConstants;

    iget-wide v7, v7, Lcom/android/server/am/ActivityManagerConstants;->SERVICE_USAGE_INTERACTION_TIME:J

    add-long/2addr v0, v7

    cmp-long v0, p2, v0

    if-lez v0, :cond_3

    move v5, v6

    :cond_3
    move v0, v5

    .restart local v0    # "isInteraction":Z
    goto :goto_1

    .line 2508
    .end local v0    # "isInteraction":Z
    :cond_4
    nop

    .line 2509
    invoke-virtual {p1}, Lcom/android/server/am/ProcessRecord;->getCurProcState()I

    move-result v0

    if-gt v0, v2, :cond_5

    move v5, v6

    :cond_5
    move v0, v5

    .line 2510
    .restart local v0    # "isInteraction":Z
    invoke-virtual {p1, v3, v4}, Lcom/android/server/am/ProcessRecord;->setFgInteractionTime(J)V

    goto :goto_1

    .line 2497
    .end local v0    # "isInteraction":Z
    :cond_6
    :goto_0
    const/4 v0, 0x1

    .line 2498
    .restart local v0    # "isInteraction":Z
    invoke-virtual {p1, v3, v4}, Lcom/android/server/am/ProcessRecord;->setFgInteractionTime(J)V

    .line 2512
    :goto_1
    if-eqz v0, :cond_8

    iget-boolean v1, p1, Lcom/android/server/am/ProcessRecord;->reportedInteraction:Z

    if-eqz v1, :cond_7

    .line 2513
    invoke-virtual {p1}, Lcom/android/server/am/ProcessRecord;->getInteractionEventTime()J

    move-result-wide v5

    sub-long v5, p2, v5

    iget-object v1, p0, Lcom/android/server/am/OomAdjuster;->mConstants:Lcom/android/server/am/ActivityManagerConstants;

    iget-wide v7, v1, Lcom/android/server/am/ActivityManagerConstants;->USAGE_STATS_INTERACTION_INTERVAL:J

    cmp-long v1, v5, v7

    if-lez v1, :cond_8

    .line 2515
    :cond_7
    invoke-virtual {p1, p2, p3}, Lcom/android/server/am/ProcessRecord;->setInteractionEventTime(J)V

    .line 2516
    invoke-virtual {p1}, Lcom/android/server/am/ProcessRecord;->getPackageList()[Ljava/lang/String;

    move-result-object v1

    .line 2517
    .local v1, "packages":[Ljava/lang/String;
    if-eqz v1, :cond_8

    .line 2518
    const/4 v5, 0x0

    .local v5, "i":I
    :goto_2
    array-length v6, v1

    if-ge v5, v6, :cond_8

    .line 2519
    iget-object v6, p0, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v6, v6, Lcom/android/server/am/ActivityManagerService;->mUsageStatsService:Landroid/app/usage/UsageStatsManagerInternal;

    aget-object v7, v1, v5

    iget v8, p1, Lcom/android/server/am/ProcessRecord;->userId:I

    invoke-virtual {v6, v7, v8, v2}, Landroid/app/usage/UsageStatsManagerInternal;->reportEvent(Ljava/lang/String;II)V

    .line 2518
    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    .line 2524
    .end local v1    # "packages":[Ljava/lang/String;
    .end local v5    # "i":I
    :cond_8
    iput-boolean v0, p1, Lcom/android/server/am/ProcessRecord;->reportedInteraction:Z

    .line 2525
    if-nez v0, :cond_9

    .line 2526
    invoke-virtual {p1, v3, v4}, Lcom/android/server/am/ProcessRecord;->setInteractionEventTime(J)V

    .line 2528
    :cond_9
    return-void
.end method

.method private shouldSkipDueToCycle(Lcom/android/server/am/ProcessRecord;Lcom/android/server/am/ProcessRecord;IIZ)Z
    .locals 3
    .param p1, "app"    # Lcom/android/server/am/ProcessRecord;
    .param p2, "client"    # Lcom/android/server/am/ProcessRecord;
    .param p3, "procState"    # I
    .param p4, "adj"    # I
    .param p5, "cycleReEval"    # Z

    .line 2113
    iget-boolean v0, p2, Lcom/android/server/am/ProcessRecord;->containsCycle:Z

    if-eqz v0, :cond_1

    .line 2117
    const/4 v0, 0x1

    iput-boolean v0, p1, Lcom/android/server/am/ProcessRecord;->containsCycle:Z

    .line 2120
    iget v1, p2, Lcom/android/server/am/ProcessRecord;->completedAdjSeq:I

    iget v2, p0, Lcom/android/server/am/OomAdjuster;->mAdjSeq:I

    if-ge v1, v2, :cond_1

    .line 2121
    if-eqz p5, :cond_0

    .line 2124
    invoke-virtual {p2}, Lcom/android/server/am/ProcessRecord;->getCurRawProcState()I

    move-result v1

    if-lt v1, p3, :cond_1

    .line 2125
    invoke-virtual {p2}, Lcom/android/server/am/ProcessRecord;->getCurRawAdj()I

    move-result v1

    if-lt v1, p4, :cond_1

    .line 2126
    return v0

    .line 2131
    :cond_0
    return v0

    .line 2135
    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method private updateAndTrimProcessLocked(JJJLcom/android/server/am/ActiveUids;)Z
    .locals 20
    .param p1, "now"    # J
    .param p3, "nowElapsed"    # J
    .param p5, "oldTime"    # J
    .param p7, "activeUids"    # Lcom/android/server/am/ActiveUids;

    .line 813
    move-object/from16 v7, p0

    iget-object v0, v7, Lcom/android/server/am/OomAdjuster;->mProcessList:Lcom/android/server/am/ProcessList;

    iget-object v8, v0, Lcom/android/server/am/ProcessList;->mLruProcesses:Ljava/util/ArrayList;

    .line 814
    .local v8, "lruList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/am/ProcessRecord;>;"
    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v9

    .line 816
    .local v9, "numLru":I
    iget-object v0, v7, Lcom/android/server/am/OomAdjuster;->mConstants:Lcom/android/server/am/ActivityManagerConstants;

    iget v10, v0, Lcom/android/server/am/ActivityManagerConstants;->CUR_MAX_EMPTY_PROCESSES:I

    .line 817
    .local v10, "emptyProcessLimit":I
    iget-object v0, v7, Lcom/android/server/am/OomAdjuster;->mConstants:Lcom/android/server/am/ActivityManagerConstants;

    iget v0, v0, Lcom/android/server/am/ActivityManagerConstants;->CUR_MAX_CACHED_PROCESSES:I

    sub-int v11, v0, v10

    .line 819
    .local v11, "cachedProcessLimit":I
    const/4 v0, 0x0

    .line 820
    .local v0, "lastCachedGroup":I
    const/4 v1, 0x0

    .line 821
    .local v1, "lastCachedGroupUid":I
    const/4 v2, 0x0

    .line 822
    .local v2, "numCached":I
    const/4 v3, 0x0

    .line 823
    .local v3, "numCachedExtraGroup":I
    const/4 v4, 0x0

    .line 824
    .local v4, "numEmpty":I
    const/4 v5, 0x0

    .line 826
    .local v5, "numTrimming":I
    add-int/lit8 v6, v9, -0x1

    move v12, v0

    move v13, v1

    move v14, v2

    move v15, v3

    move v3, v6

    move v6, v5

    move v5, v4

    .end local v0    # "lastCachedGroup":I
    .end local v1    # "lastCachedGroupUid":I
    .end local v2    # "numCached":I
    .end local v4    # "numEmpty":I
    .local v3, "i":I
    .local v5, "numEmpty":I
    .local v6, "numTrimming":I
    .local v12, "lastCachedGroup":I
    .local v13, "lastCachedGroupUid":I
    .local v14, "numCached":I
    .local v15, "numCachedExtraGroup":I
    :goto_0
    if-ltz v3, :cond_c

    .line 827
    invoke-virtual {v8, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Lcom/android/server/am/ProcessRecord;

    .line 828
    .local v4, "app":Lcom/android/server/am/ProcessRecord;
    iget-boolean v0, v4, Lcom/android/server/am/ProcessRecord;->killedByAm:Z

    if-nez v0, :cond_b

    iget-object v0, v4, Lcom/android/server/am/ProcessRecord;->thread:Landroid/app/IApplicationThread;

    if-eqz v0, :cond_b

    .line 830
    iget v0, v4, Lcom/android/server/am/ProcessRecord;->completedAdjSeq:I

    iget v1, v7, Lcom/android/server/am/OomAdjuster;->mAdjSeq:I

    if-ne v0, v1, :cond_0

    .line 831
    const/4 v2, 0x1

    move-object/from16 v0, p0

    move-object v1, v4

    move/from16 v16, v3

    move-object/from16 v17, v4

    .end local v3    # "i":I
    .end local v4    # "app":Lcom/android/server/am/ProcessRecord;
    .local v16, "i":I
    .local v17, "app":Lcom/android/server/am/ProcessRecord;
    move-wide/from16 v3, p1

    move-object/from16 v18, v8

    move/from16 v19, v9

    move v8, v5

    move v9, v6

    .end local v5    # "numEmpty":I
    .end local v6    # "numTrimming":I
    .local v8, "numEmpty":I
    .local v9, "numTrimming":I
    .local v18, "lruList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/am/ProcessRecord;>;"
    .local v19, "numLru":I
    move-wide/from16 v5, p3

    invoke-direct/range {v0 .. v6}, Lcom/android/server/am/OomAdjuster;->applyOomAdjLocked(Lcom/android/server/am/ProcessRecord;ZJJ)Z

    goto :goto_1

    .line 830
    .end local v16    # "i":I
    .end local v17    # "app":Lcom/android/server/am/ProcessRecord;
    .end local v18    # "lruList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/am/ProcessRecord;>;"
    .end local v19    # "numLru":I
    .restart local v3    # "i":I
    .restart local v4    # "app":Lcom/android/server/am/ProcessRecord;
    .restart local v5    # "numEmpty":I
    .restart local v6    # "numTrimming":I
    .local v8, "lruList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/am/ProcessRecord;>;"
    .local v9, "numLru":I
    :cond_0
    move/from16 v16, v3

    move-object/from16 v17, v4

    move-object/from16 v18, v8

    move/from16 v19, v9

    move v8, v5

    move v9, v6

    .line 835
    .end local v3    # "i":I
    .end local v4    # "app":Lcom/android/server/am/ProcessRecord;
    .end local v5    # "numEmpty":I
    .end local v6    # "numTrimming":I
    .local v8, "numEmpty":I
    .local v9, "numTrimming":I
    .restart local v16    # "i":I
    .restart local v17    # "app":Lcom/android/server/am/ProcessRecord;
    .restart local v18    # "lruList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/am/ProcessRecord;>;"
    .restart local v19    # "numLru":I
    :goto_1
    invoke-virtual/range {v17 .. v17}, Lcom/android/server/am/ProcessRecord;->getCurProcState()I

    move-result v0

    const/16 v1, 0x10

    const/16 v2, 0x11

    const/4 v4, 0x1

    if-eq v0, v1, :cond_4

    if-eq v0, v2, :cond_4

    const/16 v1, 0x13

    if-eq v0, v1, :cond_1

    .line 881
    iget v0, v7, Lcom/android/server/am/OomAdjuster;->mNumNonCachedProcs:I

    add-int/2addr v0, v4

    iput v0, v7, Lcom/android/server/am/OomAdjuster;->mNumNonCachedProcs:I

    move-object/from16 v0, v17

    goto :goto_2

    .line 862
    :cond_1
    iget-object v0, v7, Lcom/android/server/am/OomAdjuster;->mConstants:Lcom/android/server/am/ActivityManagerConstants;

    iget v0, v0, Lcom/android/server/am/ActivityManagerConstants;->CUR_TRIM_EMPTY_PROCESSES:I

    if-le v8, v0, :cond_2

    move-object/from16 v0, v17

    .end local v17    # "app":Lcom/android/server/am/ProcessRecord;
    .local v0, "app":Lcom/android/server/am/ProcessRecord;
    iget-wide v5, v0, Lcom/android/server/am/ProcessRecord;->lastActivityTime:J

    cmp-long v1, v5, p5

    if-gez v1, :cond_3

    .line 864
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "empty for "

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide/32 v5, 0x1b7740

    add-long v5, p5, v5

    iget-wide v2, v0, Lcom/android/server/am/ProcessRecord;->lastActivityTime:J

    sub-long/2addr v5, v2

    const-wide/16 v2, 0x3e8

    div-long/2addr v5, v2

    invoke-virtual {v1, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string/jumbo v2, "s"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x4

    const/16 v3, 0xd

    invoke-virtual {v0, v1, v3, v2, v4}, Lcom/android/server/am/ProcessRecord;->kill(Ljava/lang/String;IIZ)V

    .line 885
    .end local v0    # "app":Lcom/android/server/am/ProcessRecord;
    .restart local v17    # "app":Lcom/android/server/am/ProcessRecord;
    :goto_2
    move v5, v8

    .end local v17    # "app":Lcom/android/server/am/ProcessRecord;
    .restart local v0    # "app":Lcom/android/server/am/ProcessRecord;
    goto :goto_4

    .line 862
    .end local v0    # "app":Lcom/android/server/am/ProcessRecord;
    .restart local v17    # "app":Lcom/android/server/am/ProcessRecord;
    :cond_2
    move-object/from16 v0, v17

    .line 871
    .end local v17    # "app":Lcom/android/server/am/ProcessRecord;
    .restart local v0    # "app":Lcom/android/server/am/ProcessRecord;
    :cond_3
    add-int/lit8 v5, v8, 0x1

    .line 872
    .end local v8    # "numEmpty":I
    .restart local v5    # "numEmpty":I
    if-le v5, v10, :cond_8

    .line 873
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "empty #"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x3

    const/16 v3, 0xd

    invoke-virtual {v0, v1, v3, v2, v4}, Lcom/android/server/am/ProcessRecord;->kill(Ljava/lang/String;IIZ)V

    goto :goto_4

    .line 835
    .end local v0    # "app":Lcom/android/server/am/ProcessRecord;
    .end local v5    # "numEmpty":I
    .restart local v8    # "numEmpty":I
    .restart local v17    # "app":Lcom/android/server/am/ProcessRecord;
    :cond_4
    move-object/from16 v0, v17

    .line 838
    .end local v17    # "app":Lcom/android/server/am/ProcessRecord;
    .restart local v0    # "app":Lcom/android/server/am/ProcessRecord;
    iget v1, v7, Lcom/android/server/am/OomAdjuster;->mNumCachedHiddenProcs:I

    add-int/2addr v1, v4

    iput v1, v7, Lcom/android/server/am/OomAdjuster;->mNumCachedHiddenProcs:I

    .line 839
    add-int/lit8 v14, v14, 0x1

    .line 840
    iget v1, v0, Lcom/android/server/am/ProcessRecord;->connectionGroup:I

    if-eqz v1, :cond_6

    .line 841
    iget-object v1, v0, Lcom/android/server/am/ProcessRecord;->info:Landroid/content/pm/ApplicationInfo;

    iget v1, v1, Landroid/content/pm/ApplicationInfo;->uid:I

    if-ne v13, v1, :cond_5

    iget v1, v0, Lcom/android/server/am/ProcessRecord;->connectionGroup:I

    if-ne v12, v1, :cond_5

    .line 846
    add-int/lit8 v15, v15, 0x1

    goto :goto_3

    .line 848
    :cond_5
    iget-object v1, v0, Lcom/android/server/am/ProcessRecord;->info:Landroid/content/pm/ApplicationInfo;

    iget v13, v1, Landroid/content/pm/ApplicationInfo;->uid:I

    .line 849
    iget v12, v0, Lcom/android/server/am/ProcessRecord;->connectionGroup:I

    goto :goto_3

    .line 852
    :cond_6
    const/4 v1, 0x0

    move v12, v1

    move v13, v1

    .line 854
    :goto_3
    sub-int v1, v14, v15

    if-le v1, v11, :cond_7

    .line 855
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "cached #"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x2

    const/16 v3, 0xd

    invoke-virtual {v0, v1, v3, v2, v4}, Lcom/android/server/am/ProcessRecord;->kill(Ljava/lang/String;IIZ)V

    .line 885
    :cond_7
    move v5, v8

    .end local v8    # "numEmpty":I
    .restart local v5    # "numEmpty":I
    :cond_8
    :goto_4
    iget-boolean v1, v0, Lcom/android/server/am/ProcessRecord;->isolated:Z

    if-eqz v1, :cond_9

    invoke-virtual {v0}, Lcom/android/server/am/ProcessRecord;->numberOfRunningServices()I

    move-result v1

    if-gtz v1, :cond_9

    iget-object v1, v0, Lcom/android/server/am/ProcessRecord;->isolatedEntryPoint:Ljava/lang/String;

    if-nez v1, :cond_9

    .line 894
    const-string/jumbo v1, "isolated not needed"

    const/16 v2, 0x11

    const/16 v3, 0xd

    invoke-virtual {v0, v1, v3, v2, v4}, Lcom/android/server/am/ProcessRecord;->kill(Ljava/lang/String;IIZ)V

    goto :goto_5

    .line 898
    :cond_9
    invoke-direct {v7, v0}, Lcom/android/server/am/OomAdjuster;->updateAppUidRecLocked(Lcom/android/server/am/ProcessRecord;)V

    .line 901
    :goto_5
    invoke-virtual {v0}, Lcom/android/server/am/ProcessRecord;->getCurProcState()I

    move-result v1

    const/16 v2, 0xe

    if-lt v1, v2, :cond_a

    iget-boolean v1, v0, Lcom/android/server/am/ProcessRecord;->killedByAm:Z

    if-nez v1, :cond_a

    .line 903
    add-int/lit8 v6, v9, 0x1

    .end local v9    # "numTrimming":I
    .restart local v6    # "numTrimming":I
    goto :goto_6

    .line 826
    .end local v0    # "app":Lcom/android/server/am/ProcessRecord;
    .end local v6    # "numTrimming":I
    .restart local v9    # "numTrimming":I
    :cond_a
    move v6, v9

    goto :goto_6

    .line 828
    .end local v16    # "i":I
    .end local v18    # "lruList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/am/ProcessRecord;>;"
    .end local v19    # "numLru":I
    .restart local v3    # "i":I
    .restart local v4    # "app":Lcom/android/server/am/ProcessRecord;
    .restart local v6    # "numTrimming":I
    .local v8, "lruList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/am/ProcessRecord;>;"
    .local v9, "numLru":I
    :cond_b
    move/from16 v16, v3

    move-object v0, v4

    move-object/from16 v18, v8

    move/from16 v19, v9

    move v8, v5

    move v9, v6

    .line 826
    .end local v3    # "i":I
    .end local v4    # "app":Lcom/android/server/am/ProcessRecord;
    .end local v5    # "numEmpty":I
    .end local v6    # "numTrimming":I
    .local v8, "numEmpty":I
    .local v9, "numTrimming":I
    .restart local v16    # "i":I
    .restart local v18    # "lruList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/am/ProcessRecord;>;"
    .restart local v19    # "numLru":I
    move v5, v8

    move v6, v9

    .end local v8    # "numEmpty":I
    .end local v9    # "numTrimming":I
    .restart local v5    # "numEmpty":I
    .restart local v6    # "numTrimming":I
    :goto_6
    add-int/lit8 v3, v16, -0x1

    move-object/from16 v8, v18

    move/from16 v9, v19

    .end local v16    # "i":I
    .restart local v3    # "i":I
    goto/16 :goto_0

    .end local v18    # "lruList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/am/ProcessRecord;>;"
    .end local v19    # "numLru":I
    .local v8, "lruList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/am/ProcessRecord;>;"
    .local v9, "numLru":I
    :cond_c
    move-object/from16 v18, v8

    move/from16 v19, v9

    move v8, v5

    move v9, v6

    .line 908
    .end local v3    # "i":I
    .end local v5    # "numEmpty":I
    .end local v6    # "numTrimming":I
    .local v8, "numEmpty":I
    .local v9, "numTrimming":I
    .restart local v18    # "lruList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/am/ProcessRecord;>;"
    .restart local v19    # "numLru":I
    iget-object v0, v7, Lcom/android/server/am/OomAdjuster;->mProcessList:Lcom/android/server/am/ProcessList;

    move-object/from16 v1, p7

    invoke-virtual {v0, v1}, Lcom/android/server/am/ProcessList;->incrementProcStateSeqAndNotifyAppsLocked(Lcom/android/server/am/ActiveUids;)V

    .line 910
    iget-object v0, v7, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    invoke-virtual {v0, v14, v8, v9}, Lcom/android/server/am/ActivityManagerService;->updateLowMemStateLocked(III)Z

    move-result v0

    return v0
.end method

.method private updateAppUidRecLocked(Lcom/android/server/am/ProcessRecord;)V
    .locals 3
    .param p1, "app"    # Lcom/android/server/am/ProcessRecord;

    .line 914
    iget-object v0, p1, Lcom/android/server/am/ProcessRecord;->uidRecord:Lcom/android/server/am/UidRecord;

    .line 915
    .local v0, "uidRec":Lcom/android/server/am/UidRecord;
    if-eqz v0, :cond_2

    .line 916
    iget-object v1, p1, Lcom/android/server/am/ProcessRecord;->info:Landroid/content/pm/ApplicationInfo;

    invoke-virtual {v1}, Landroid/content/pm/ApplicationInfo;->isInstantApp()Z

    move-result v1

    iput-boolean v1, v0, Lcom/android/server/am/UidRecord;->ephemeral:Z

    .line 917
    invoke-virtual {v0}, Lcom/android/server/am/UidRecord;->getCurProcState()I

    move-result v1

    invoke-virtual {p1}, Lcom/android/server/am/ProcessRecord;->getCurProcState()I

    move-result v2

    if-le v1, v2, :cond_0

    .line 918
    invoke-virtual {p1}, Lcom/android/server/am/ProcessRecord;->getCurProcState()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/server/am/UidRecord;->setCurProcState(I)V

    .line 920
    :cond_0
    invoke-virtual {p1}, Lcom/android/server/am/ProcessRecord;->hasForegroundServices()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 921
    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/android/server/am/UidRecord;->foregroundServices:Z

    .line 923
    :cond_1
    iget v1, v0, Lcom/android/server/am/UidRecord;->curCapability:I

    iget v2, p1, Lcom/android/server/am/ProcessRecord;->curCapability:I

    or-int/2addr v1, v2

    iput v1, v0, Lcom/android/server/am/UidRecord;->curCapability:I

    .line 925
    :cond_2
    return-void
.end method

.method private final updateOomAdjLocked(Lcom/android/server/am/ProcessRecord;ILcom/android/server/am/ProcessRecord;ZJ)Z
    .locals 12
    .param p1, "app"    # Lcom/android/server/am/ProcessRecord;
    .param p2, "cachedAdj"    # I
    .param p3, "TOP_APP"    # Lcom/android/server/am/ProcessRecord;
    .param p4, "doingAll"    # Z
    .param p5, "now"    # J

    .line 350
    move-object v9, p0

    move-object v10, p1

    iget-object v0, v10, Lcom/android/server/am/ProcessRecord;->thread:Landroid/app/IApplicationThread;

    if-nez v0, :cond_0

    .line 351
    const/4 v0, 0x0

    return v0

    .line 354
    :cond_0
    invoke-virtual {p1}, Lcom/android/server/am/ProcessRecord;->resetCachedInfo()V

    .line 355
    iget-object v11, v10, Lcom/android/server/am/ProcessRecord;->uidRecord:Lcom/android/server/am/UidRecord;

    .line 356
    .local v11, "uidRec":Lcom/android/server/am/UidRecord;
    if-eqz v11, :cond_1

    .line 360
    invoke-virtual {v11}, Lcom/android/server/am/UidRecord;->reset()V

    .line 363
    :cond_1
    const/4 v7, 0x0

    const/4 v8, 0x1

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move-object v3, p3

    move/from16 v4, p4

    move-wide/from16 v5, p5

    invoke-direct/range {v0 .. v8}, Lcom/android/server/am/OomAdjuster;->computeOomAdjLocked(Lcom/android/server/am/ProcessRecord;ILcom/android/server/am/ProcessRecord;ZJZZ)Z

    .line 365
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v5

    move/from16 v2, p4

    move-wide/from16 v3, p5

    invoke-direct/range {v0 .. v6}, Lcom/android/server/am/OomAdjuster;->applyOomAdjLocked(Lcom/android/server/am/ProcessRecord;ZJJ)Z

    move-result v0

    .line 367
    .local v0, "success":Z
    if-eqz v11, :cond_8

    .line 370
    iget-object v1, v10, Lcom/android/server/am/ProcessRecord;->uidRecord:Lcom/android/server/am/UidRecord;

    iget-object v1, v1, Lcom/android/server/am/UidRecord;->procRecords:Landroid/util/ArraySet;

    .line 371
    .local v1, "procRecords":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Lcom/android/server/am/ProcessRecord;>;"
    invoke-virtual {v1}, Landroid/util/ArraySet;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    .local v2, "i":I
    :goto_0
    if-ltz v2, :cond_4

    .line 372
    invoke-virtual {v1, v2}, Landroid/util/ArraySet;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/am/ProcessRecord;

    .line 373
    .local v3, "pr":Lcom/android/server/am/ProcessRecord;
    iget-boolean v4, v3, Lcom/android/server/am/ProcessRecord;->killedByAm:Z

    if-nez v4, :cond_3

    iget-object v4, v3, Lcom/android/server/am/ProcessRecord;->thread:Landroid/app/IApplicationThread;

    if-eqz v4, :cond_3

    .line 374
    iget-boolean v4, v3, Lcom/android/server/am/ProcessRecord;->isolated:Z

    if-eqz v4, :cond_2

    invoke-virtual {v3}, Lcom/android/server/am/ProcessRecord;->numberOfRunningServices()I

    move-result v4

    if-gtz v4, :cond_2

    iget-object v4, v3, Lcom/android/server/am/ProcessRecord;->isolatedEntryPoint:Ljava/lang/String;

    if-nez v4, :cond_2

    goto :goto_1

    .line 379
    :cond_2
    invoke-direct {p0, v3}, Lcom/android/server/am/OomAdjuster;->updateAppUidRecLocked(Lcom/android/server/am/ProcessRecord;)V

    .line 371
    .end local v3    # "pr":Lcom/android/server/am/ProcessRecord;
    :cond_3
    :goto_1
    add-int/lit8 v2, v2, -0x1

    goto :goto_0

    .line 383
    .end local v2    # "i":I
    :cond_4
    invoke-virtual {v11}, Lcom/android/server/am/UidRecord;->getCurProcState()I

    move-result v2

    const/16 v3, 0x14

    if-eq v2, v3, :cond_7

    iget v2, v11, Lcom/android/server/am/UidRecord;->setProcState:I

    .line 384
    invoke-virtual {v11}, Lcom/android/server/am/UidRecord;->getCurProcState()I

    move-result v3

    if-ne v2, v3, :cond_6

    iget v2, v11, Lcom/android/server/am/UidRecord;->setCapability:I

    iget v3, v11, Lcom/android/server/am/UidRecord;->curCapability:I

    if-ne v2, v3, :cond_6

    iget-boolean v2, v11, Lcom/android/server/am/UidRecord;->setWhitelist:Z

    iget-boolean v3, v11, Lcom/android/server/am/UidRecord;->curWhitelist:Z

    if-eq v2, v3, :cond_5

    goto :goto_2

    :cond_5
    move-wide/from16 v3, p5

    goto :goto_3

    .line 387
    :cond_6
    :goto_2
    iget-object v2, v9, Lcom/android/server/am/OomAdjuster;->mTmpUidRecords:Lcom/android/server/am/ActiveUids;

    .line 388
    .local v2, "uids":Lcom/android/server/am/ActiveUids;
    invoke-virtual {v2}, Lcom/android/server/am/ActiveUids;->clear()V

    .line 389
    iget v3, v11, Lcom/android/server/am/UidRecord;->uid:I

    invoke-virtual {v2, v3, v11}, Lcom/android/server/am/ActiveUids;->put(ILcom/android/server/am/UidRecord;)V

    .line 390
    move-wide/from16 v3, p5

    invoke-direct {p0, v2, v3, v4}, Lcom/android/server/am/OomAdjuster;->updateUidsLocked(Lcom/android/server/am/ActiveUids;J)V

    .line 391
    iget-object v5, v9, Lcom/android/server/am/OomAdjuster;->mProcessList:Lcom/android/server/am/ProcessList;

    invoke-virtual {v5, v2}, Lcom/android/server/am/ProcessList;->incrementProcStateSeqAndNotifyAppsLocked(Lcom/android/server/am/ActiveUids;)V

    goto :goto_3

    .line 383
    .end local v2    # "uids":Lcom/android/server/am/ActiveUids;
    :cond_7
    move-wide/from16 v3, p5

    goto :goto_3

    .line 367
    .end local v1    # "procRecords":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Lcom/android/server/am/ProcessRecord;>;"
    :cond_8
    move-wide/from16 v3, p5

    .line 395
    :goto_3
    return v0
.end method

.method private updateOomAdjLockedInner(Ljava/lang/String;Lcom/android/server/am/ProcessRecord;Ljava/util/ArrayList;Lcom/android/server/am/ActiveUids;ZZ)V
    .locals 28
    .param p1, "oomAdjReason"    # Ljava/lang/String;
    .param p2, "topApp"    # Lcom/android/server/am/ProcessRecord;
    .param p4, "uids"    # Lcom/android/server/am/ActiveUids;
    .param p5, "potentialCycles"    # Z
    .param p6, "startProfiling"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/android/server/am/ProcessRecord;",
            "Ljava/util/ArrayList<",
            "Lcom/android/server/am/ProcessRecord;",
            ">;",
            "Lcom/android/server/am/ActiveUids;",
            "ZZ)V"
        }
    .end annotation

    .line 540
    .local p3, "processes":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/am/ProcessRecord;>;"
    move-object/from16 v9, p0

    const-wide/16 v10, 0x40

    if-eqz p6, :cond_0

    .line 541
    move-object/from16 v12, p1

    invoke-static {v10, v11, v12}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    .line 542
    iget-object v0, v9, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v0, v0, Lcom/android/server/am/ActivityManagerService;->mOomAdjProfiler:Lcom/android/server/am/OomAdjProfiler;

    invoke-virtual {v0}, Lcom/android/server/am/OomAdjProfiler;->oomAdjStarted()V

    goto :goto_0

    .line 540
    :cond_0
    move-object/from16 v12, p1

    .line 544
    :goto_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v13

    .line 545
    .local v13, "now":J
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v7

    .line 546
    .local v7, "nowElapsed":J
    const-wide/32 v0, 0x1b7740

    sub-long v15, v13, v0

    .line 547
    .local v15, "oldTime":J
    const/4 v5, 0x0

    const/16 v17, 0x1

    if-nez p3, :cond_1

    move/from16 v0, v17

    goto :goto_1

    :cond_1
    move v0, v5

    :goto_1
    move/from16 v18, v0

    .line 548
    .local v18, "fullUpdate":Z
    move-object/from16 v0, p4

    .line 549
    .local v0, "activeUids":Lcom/android/server/am/ActiveUids;
    if-eqz v18, :cond_2

    iget-object v1, v9, Lcom/android/server/am/OomAdjuster;->mProcessList:Lcom/android/server/am/ProcessList;

    iget-object v1, v1, Lcom/android/server/am/ProcessList;->mLruProcesses:Ljava/util/ArrayList;

    goto :goto_2

    .line 550
    :cond_2
    move-object/from16 v1, p3

    :goto_2
    move-object v6, v1

    .line 551
    .local v6, "activeProcesses":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/am/ProcessRecord;>;"
    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v4

    .line 553
    .local v4, "numProc":I
    if-nez v0, :cond_4

    .line 554
    iget-object v1, v9, Lcom/android/server/am/OomAdjuster;->mActiveUids:Lcom/android/server/am/ActiveUids;

    invoke-virtual {v1}, Lcom/android/server/am/ActiveUids;->size()I

    move-result v1

    .line 555
    .local v1, "numUids":I
    iget-object v0, v9, Lcom/android/server/am/OomAdjuster;->mTmpUidRecords:Lcom/android/server/am/ActiveUids;

    .line 556
    invoke-virtual {v0}, Lcom/android/server/am/ActiveUids;->clear()V

    .line 557
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_3
    if-ge v2, v1, :cond_3

    .line 558
    iget-object v3, v9, Lcom/android/server/am/OomAdjuster;->mActiveUids:Lcom/android/server/am/ActiveUids;

    invoke-virtual {v3, v2}, Lcom/android/server/am/ActiveUids;->valueAt(I)Lcom/android/server/am/UidRecord;

    move-result-object v3

    .line 559
    .local v3, "r":Lcom/android/server/am/UidRecord;
    iget v10, v3, Lcom/android/server/am/UidRecord;->uid:I

    invoke-virtual {v0, v10, v3}, Lcom/android/server/am/ActiveUids;->put(ILcom/android/server/am/UidRecord;)V

    .line 557
    .end local v3    # "r":Lcom/android/server/am/UidRecord;
    add-int/lit8 v2, v2, 0x1

    const-wide/16 v10, 0x40

    goto :goto_3

    :cond_3
    move-object v10, v0

    goto :goto_4

    .line 553
    .end local v1    # "numUids":I
    .end local v2    # "i":I
    :cond_4
    move-object v10, v0

    .line 564
    .end local v0    # "activeUids":Lcom/android/server/am/ActiveUids;
    .local v10, "activeUids":Lcom/android/server/am/ActiveUids;
    :goto_4
    invoke-virtual {v10}, Lcom/android/server/am/ActiveUids;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    .local v0, "i":I
    :goto_5
    if-ltz v0, :cond_5

    .line 565
    invoke-virtual {v10, v0}, Lcom/android/server/am/ActiveUids;->valueAt(I)Lcom/android/server/am/UidRecord;

    move-result-object v1

    .line 569
    .local v1, "uidRec":Lcom/android/server/am/UidRecord;
    invoke-virtual {v1}, Lcom/android/server/am/UidRecord;->reset()V

    .line 564
    .end local v1    # "uidRec":Lcom/android/server/am/UidRecord;
    add-int/lit8 v0, v0, -0x1

    goto :goto_5

    .line 572
    .end local v0    # "i":I
    :cond_5
    iget-object v0, v9, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v0, v0, Lcom/android/server/am/ActivityManagerService;->mAtmInternal:Lcom/android/server/wm/ActivityTaskManagerInternal;

    if-eqz v0, :cond_6

    .line 573
    iget-object v0, v9, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v0, v0, Lcom/android/server/am/ActivityManagerService;->mAtmInternal:Lcom/android/server/wm/ActivityTaskManagerInternal;

    invoke-virtual {v0}, Lcom/android/server/wm/ActivityTaskManagerInternal;->rankTaskLayersIfNeeded()V

    .line 576
    :cond_6
    iget v0, v9, Lcom/android/server/am/OomAdjuster;->mAdjSeq:I

    add-int/lit8 v0, v0, 0x1

    iput v0, v9, Lcom/android/server/am/OomAdjuster;->mAdjSeq:I

    .line 577
    if-eqz v18, :cond_7

    .line 578
    iput v5, v9, Lcom/android/server/am/OomAdjuster;->mNewNumServiceProcs:I

    .line 579
    iput v5, v9, Lcom/android/server/am/OomAdjuster;->mNewNumAServiceProcs:I

    .line 582
    :cond_7
    const/4 v0, 0x0

    .line 583
    .local v0, "retryCycles":Z
    if-nez v18, :cond_9

    if-eqz p5, :cond_8

    goto :goto_6

    :cond_8
    move v1, v5

    goto :goto_7

    :cond_9
    :goto_6
    move/from16 v1, v17

    :goto_7
    move v11, v1

    .line 586
    .local v11, "computeClients":Z
    add-int/lit8 v1, v4, -0x1

    .local v1, "i":I
    :goto_8
    if-ltz v1, :cond_b

    .line 587
    invoke-virtual {v6, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/am/ProcessRecord;

    .line 588
    .local v2, "app":Lcom/android/server/am/ProcessRecord;
    iput-boolean v5, v2, Lcom/android/server/am/ProcessRecord;->mReachable:Z

    .line 590
    iget v3, v2, Lcom/android/server/am/ProcessRecord;->adjSeq:I

    iget v5, v9, Lcom/android/server/am/OomAdjuster;->mAdjSeq:I

    if-eq v3, v5, :cond_a

    .line 591
    const/4 v3, 0x0

    iput-boolean v3, v2, Lcom/android/server/am/ProcessRecord;->containsCycle:Z

    .line 592
    const/16 v5, 0x13

    invoke-virtual {v2, v5}, Lcom/android/server/am/ProcessRecord;->setCurRawProcState(I)V

    .line 593
    const/16 v5, 0x3e9

    invoke-virtual {v2, v5}, Lcom/android/server/am/ProcessRecord;->setCurRawAdj(I)V

    .line 594
    iput v3, v2, Lcom/android/server/am/ProcessRecord;->setCapability:I

    .line 595
    invoke-virtual {v2}, Lcom/android/server/am/ProcessRecord;->resetCachedInfo()V

    .line 586
    .end local v2    # "app":Lcom/android/server/am/ProcessRecord;
    :cond_a
    add-int/lit8 v1, v1, -0x1

    const/4 v5, 0x0

    goto :goto_8

    .line 598
    .end local v1    # "i":I
    :cond_b
    add-int/lit8 v1, v4, -0x1

    move/from16 v20, v0

    move v5, v1

    .end local v0    # "retryCycles":Z
    .local v5, "i":I
    .local v20, "retryCycles":Z
    :goto_9
    if-ltz v5, :cond_d

    .line 599
    invoke-virtual {v6, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Lcom/android/server/am/ProcessRecord;

    .line 600
    .local v3, "app":Lcom/android/server/am/ProcessRecord;
    iget-boolean v0, v3, Lcom/android/server/am/ProcessRecord;->killedByAm:Z

    if-nez v0, :cond_c

    iget-object v0, v3, Lcom/android/server/am/ProcessRecord;->thread:Landroid/app/IApplicationThread;

    if-eqz v0, :cond_c

    .line 601
    const/4 v2, 0x0

    iput-boolean v2, v3, Lcom/android/server/am/ProcessRecord;->procStateChanged:Z

    .line 602
    const/16 v19, 0x3e9

    const/16 v21, 0x0

    move-object/from16 v0, p0

    move-object v1, v3

    move/from16 v22, v2

    move/from16 v2, v19

    move-object/from16 v23, v3

    .end local v3    # "app":Lcom/android/server/am/ProcessRecord;
    .local v23, "app":Lcom/android/server/am/ProcessRecord;
    move-object/from16 v3, p2

    move/from16 v24, v4

    .end local v4    # "numProc":I
    .local v24, "numProc":I
    move/from16 v4, v18

    move/from16 v19, v5

    move-object/from16 v25, v6

    .end local v5    # "i":I
    .end local v6    # "activeProcesses":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/am/ProcessRecord;>;"
    .local v19, "i":I
    .local v25, "activeProcesses":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/am/ProcessRecord;>;"
    move-wide v5, v13

    move-wide/from16 v26, v7

    .end local v7    # "nowElapsed":J
    .local v26, "nowElapsed":J
    move/from16 v7, v21

    move v8, v11

    invoke-direct/range {v0 .. v8}, Lcom/android/server/am/OomAdjuster;->computeOomAdjLocked(Lcom/android/server/am/ProcessRecord;ILcom/android/server/am/ProcessRecord;ZJZZ)Z

    .line 605
    move-object/from16 v0, v23

    .end local v23    # "app":Lcom/android/server/am/ProcessRecord;
    .local v0, "app":Lcom/android/server/am/ProcessRecord;
    iget-boolean v1, v0, Lcom/android/server/am/ProcessRecord;->containsCycle:Z

    or-int v1, v20, v1

    .line 607
    .end local v20    # "retryCycles":Z
    .local v1, "retryCycles":Z
    iget v2, v9, Lcom/android/server/am/OomAdjuster;->mAdjSeq:I

    iput v2, v0, Lcom/android/server/am/ProcessRecord;->completedAdjSeq:I

    move/from16 v20, v1

    goto :goto_a

    .line 600
    .end local v0    # "app":Lcom/android/server/am/ProcessRecord;
    .end local v1    # "retryCycles":Z
    .end local v19    # "i":I
    .end local v24    # "numProc":I
    .end local v25    # "activeProcesses":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/am/ProcessRecord;>;"
    .end local v26    # "nowElapsed":J
    .restart local v3    # "app":Lcom/android/server/am/ProcessRecord;
    .restart local v4    # "numProc":I
    .restart local v5    # "i":I
    .restart local v6    # "activeProcesses":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/am/ProcessRecord;>;"
    .restart local v7    # "nowElapsed":J
    .restart local v20    # "retryCycles":Z
    :cond_c
    move-object v0, v3

    move/from16 v24, v4

    move/from16 v19, v5

    move-object/from16 v25, v6

    move-wide/from16 v26, v7

    .line 598
    .end local v3    # "app":Lcom/android/server/am/ProcessRecord;
    .end local v4    # "numProc":I
    .end local v5    # "i":I
    .end local v6    # "activeProcesses":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/am/ProcessRecord;>;"
    .end local v7    # "nowElapsed":J
    .restart local v19    # "i":I
    .restart local v24    # "numProc":I
    .restart local v25    # "activeProcesses":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/am/ProcessRecord;>;"
    .restart local v26    # "nowElapsed":J
    :goto_a
    add-int/lit8 v5, v19, -0x1

    move/from16 v4, v24

    move-object/from16 v6, v25

    move-wide/from16 v7, v26

    .end local v19    # "i":I
    .restart local v5    # "i":I
    goto :goto_9

    .end local v24    # "numProc":I
    .end local v25    # "activeProcesses":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/am/ProcessRecord;>;"
    .end local v26    # "nowElapsed":J
    .restart local v4    # "numProc":I
    .restart local v6    # "activeProcesses":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/am/ProcessRecord;>;"
    .restart local v7    # "nowElapsed":J
    :cond_d
    move/from16 v24, v4

    move/from16 v19, v5

    move-object/from16 v25, v6

    move-wide/from16 v26, v7

    .line 611
    .end local v4    # "numProc":I
    .end local v5    # "i":I
    .end local v6    # "activeProcesses":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/am/ProcessRecord;>;"
    .end local v7    # "nowElapsed":J
    .restart local v24    # "numProc":I
    .restart local v25    # "activeProcesses":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/am/ProcessRecord;>;"
    .restart local v26    # "nowElapsed":J
    iget-object v0, v9, Lcom/android/server/am/OomAdjuster;->mProcessList:Lcom/android/server/am/ProcessList;

    iget-object v0, v0, Lcom/android/server/am/ProcessList;->mLruProcesses:Ljava/util/ArrayList;

    invoke-direct {v9, v0}, Lcom/android/server/am/OomAdjuster;->assignCachedAdjIfNecessary(Ljava/util/ArrayList;)V

    .line 613
    if-eqz v11, :cond_14

    .line 618
    const/4 v0, 0x0

    .line 619
    .local v0, "cycleCount":I
    :goto_b
    if-eqz v20, :cond_13

    const/16 v1, 0xa

    if-ge v0, v1, :cond_13

    .line 620
    add-int/lit8 v19, v0, 0x1

    .line 621
    .end local v0    # "cycleCount":I
    .local v19, "cycleCount":I
    const/4 v0, 0x0

    .line 623
    .end local v20    # "retryCycles":Z
    .local v0, "retryCycles":Z
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_c
    move/from16 v8, v24

    .end local v24    # "numProc":I
    .local v8, "numProc":I
    if-ge v1, v8, :cond_f

    .line 624
    move-object/from16 v7, v25

    .end local v25    # "activeProcesses":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/am/ProcessRecord;>;"
    .local v7, "activeProcesses":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/am/ProcessRecord;>;"
    invoke-virtual {v7, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/am/ProcessRecord;

    .line 625
    .restart local v2    # "app":Lcom/android/server/am/ProcessRecord;
    iget-boolean v3, v2, Lcom/android/server/am/ProcessRecord;->killedByAm:Z

    if-nez v3, :cond_e

    iget-object v3, v2, Lcom/android/server/am/ProcessRecord;->thread:Landroid/app/IApplicationThread;

    if-eqz v3, :cond_e

    iget-boolean v3, v2, Lcom/android/server/am/ProcessRecord;->containsCycle:Z

    if-eqz v3, :cond_e

    .line 626
    iget v3, v2, Lcom/android/server/am/ProcessRecord;->adjSeq:I

    add-int/lit8 v3, v3, -0x1

    iput v3, v2, Lcom/android/server/am/ProcessRecord;->adjSeq:I

    .line 627
    iget v3, v2, Lcom/android/server/am/ProcessRecord;->completedAdjSeq:I

    add-int/lit8 v3, v3, -0x1

    iput v3, v2, Lcom/android/server/am/ProcessRecord;->completedAdjSeq:I

    .line 623
    .end local v2    # "app":Lcom/android/server/am/ProcessRecord;
    :cond_e
    add-int/lit8 v1, v1, 0x1

    move-object/from16 v25, v7

    move/from16 v24, v8

    goto :goto_c

    .end local v7    # "activeProcesses":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/am/ProcessRecord;>;"
    .restart local v25    # "activeProcesses":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/am/ProcessRecord;>;"
    :cond_f
    move-object/from16 v7, v25

    .line 631
    .end local v1    # "i":I
    .end local v25    # "activeProcesses":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/am/ProcessRecord;>;"
    .restart local v7    # "activeProcesses":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/am/ProcessRecord;>;"
    const/4 v1, 0x0

    move/from16 v20, v0

    move v5, v1

    .end local v0    # "retryCycles":Z
    .restart local v5    # "i":I
    .restart local v20    # "retryCycles":Z
    :goto_d
    if-ge v5, v8, :cond_12

    .line 632
    invoke-virtual {v7, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v6, v0

    check-cast v6, Lcom/android/server/am/ProcessRecord;

    .line 633
    .local v6, "app":Lcom/android/server/am/ProcessRecord;
    iget-boolean v0, v6, Lcom/android/server/am/ProcessRecord;->killedByAm:Z

    if-nez v0, :cond_10

    iget-object v0, v6, Lcom/android/server/am/ProcessRecord;->thread:Landroid/app/IApplicationThread;

    if-eqz v0, :cond_10

    iget-boolean v0, v6, Lcom/android/server/am/ProcessRecord;->containsCycle:Z

    if-eqz v0, :cond_10

    .line 634
    invoke-virtual {v6}, Lcom/android/server/am/ProcessRecord;->getCurRawAdj()I

    move-result v2

    const/4 v4, 0x1

    const/16 v21, 0x1

    const/16 v22, 0x1

    move-object/from16 v0, p0

    move-object v1, v6

    move-object/from16 v3, p2

    move/from16 v23, v5

    move-object/from16 v24, v6

    .end local v5    # "i":I
    .end local v6    # "app":Lcom/android/server/am/ProcessRecord;
    .local v23, "i":I
    .local v24, "app":Lcom/android/server/am/ProcessRecord;
    move-wide v5, v13

    move-object/from16 v25, v7

    .end local v7    # "activeProcesses":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/am/ProcessRecord;>;"
    .restart local v25    # "activeProcesses":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/am/ProcessRecord;>;"
    move/from16 v7, v21

    move/from16 v21, v8

    .end local v8    # "numProc":I
    .local v21, "numProc":I
    move/from16 v8, v22

    invoke-direct/range {v0 .. v8}, Lcom/android/server/am/OomAdjuster;->computeOomAdjLocked(Lcom/android/server/am/ProcessRecord;ILcom/android/server/am/ProcessRecord;ZJZZ)Z

    move-result v0

    if-eqz v0, :cond_11

    .line 636
    const/16 v20, 0x1

    goto :goto_e

    .line 633
    .end local v21    # "numProc":I
    .end local v23    # "i":I
    .end local v24    # "app":Lcom/android/server/am/ProcessRecord;
    .end local v25    # "activeProcesses":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/am/ProcessRecord;>;"
    .restart local v5    # "i":I
    .restart local v6    # "app":Lcom/android/server/am/ProcessRecord;
    .restart local v7    # "activeProcesses":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/am/ProcessRecord;>;"
    .restart local v8    # "numProc":I
    :cond_10
    move/from16 v23, v5

    move-object/from16 v24, v6

    move-object/from16 v25, v7

    move/from16 v21, v8

    .line 631
    .end local v5    # "i":I
    .end local v6    # "app":Lcom/android/server/am/ProcessRecord;
    .end local v7    # "activeProcesses":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/am/ProcessRecord;>;"
    .end local v8    # "numProc":I
    .restart local v21    # "numProc":I
    .restart local v23    # "i":I
    .restart local v25    # "activeProcesses":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/am/ProcessRecord;>;"
    :cond_11
    :goto_e
    add-int/lit8 v5, v23, 0x1

    move/from16 v8, v21

    move-object/from16 v7, v25

    .end local v23    # "i":I
    .restart local v5    # "i":I
    goto :goto_d

    .end local v21    # "numProc":I
    .end local v25    # "activeProcesses":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/am/ProcessRecord;>;"
    .restart local v7    # "activeProcesses":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/am/ProcessRecord;>;"
    .restart local v8    # "numProc":I
    :cond_12
    move/from16 v23, v5

    move-object/from16 v25, v7

    move/from16 v21, v8

    .end local v5    # "i":I
    .end local v7    # "activeProcesses":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/am/ProcessRecord;>;"
    .end local v8    # "numProc":I
    .restart local v21    # "numProc":I
    .restart local v23    # "i":I
    .restart local v25    # "activeProcesses":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/am/ProcessRecord;>;"
    move/from16 v0, v19

    move/from16 v24, v21

    .end local v23    # "i":I
    goto/16 :goto_b

    .line 619
    .end local v19    # "cycleCount":I
    .end local v21    # "numProc":I
    .local v0, "cycleCount":I
    .local v24, "numProc":I
    :cond_13
    move/from16 v21, v24

    .end local v24    # "numProc":I
    .restart local v21    # "numProc":I
    goto :goto_f

    .line 613
    .end local v0    # "cycleCount":I
    .end local v21    # "numProc":I
    .restart local v24    # "numProc":I
    :cond_14
    move/from16 v21, v24

    .line 643
    .end local v24    # "numProc":I
    .restart local v21    # "numProc":I
    :goto_f
    const/4 v8, 0x0

    iput v8, v9, Lcom/android/server/am/OomAdjuster;->mNumNonCachedProcs:I

    .line 644
    iput v8, v9, Lcom/android/server/am/OomAdjuster;->mNumCachedHiddenProcs:I

    .line 646
    move-object/from16 v0, p0

    move-wide v1, v13

    move-wide/from16 v3, v26

    move-wide v5, v15

    move-object v7, v10

    invoke-direct/range {v0 .. v7}, Lcom/android/server/am/OomAdjuster;->updateAndTrimProcessLocked(JJJLcom/android/server/am/ActiveUids;)Z

    move-result v0

    .line 647
    .local v0, "allChanged":Z
    iget v1, v9, Lcom/android/server/am/OomAdjuster;->mNewNumServiceProcs:I

    iput v1, v9, Lcom/android/server/am/OomAdjuster;->mNumServiceProcs:I

    .line 649
    iget-object v1, v9, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-boolean v1, v1, Lcom/android/server/am/ActivityManagerService;->mAlwaysFinishActivities:Z

    if-eqz v1, :cond_15

    .line 652
    iget-object v1, v9, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v1, v1, Lcom/android/server/am/ActivityManagerService;->mAtmInternal:Lcom/android/server/wm/ActivityTaskManagerInternal;

    const-string v2, "always-finish"

    invoke-virtual {v1, v2}, Lcom/android/server/wm/ActivityTaskManagerInternal;->scheduleDestroyAllActivities(Ljava/lang/String;)V

    .line 655
    :cond_15
    if-eqz v0, :cond_16

    .line 656
    iget-object v1, v9, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v2, v1, Lcom/android/server/am/ActivityManagerService;->mProcessStats:Lcom/android/server/am/ProcessStatsService;

    .line 657
    invoke-virtual {v2}, Lcom/android/server/am/ProcessStatsService;->isMemFactorLowered()Z

    move-result v2

    .line 656
    invoke-virtual {v1, v13, v14, v8, v2}, Lcom/android/server/am/ActivityManagerService;->requestPssAllProcsLocked(JZZ)V

    .line 660
    :cond_16
    move-wide/from16 v1, v26

    .end local v26    # "nowElapsed":J
    .local v1, "nowElapsed":J
    invoke-direct {v9, v10, v1, v2}, Lcom/android/server/am/OomAdjuster;->updateUidsLocked(Lcom/android/server/am/ActiveUids;J)V

    .line 662
    iget-object v3, v9, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v3, v3, Lcom/android/server/am/ActivityManagerService;->mProcessStats:Lcom/android/server/am/ProcessStatsService;

    invoke-virtual {v3, v13, v14}, Lcom/android/server/am/ProcessStatsService;->shouldWriteNowLocked(J)Z

    move-result v3

    if-eqz v3, :cond_17

    .line 663
    iget-object v3, v9, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v3, v3, Lcom/android/server/am/ActivityManagerService;->mHandler:Lcom/android/server/am/ActivityManagerService$MainHandler;

    new-instance v4, Lcom/android/server/am/ActivityManagerService$ProcStatsRunnable;

    iget-object v5, v9, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v6, v5, Lcom/android/server/am/ActivityManagerService;->mProcessStats:Lcom/android/server/am/ProcessStatsService;

    invoke-direct {v4, v5, v6}, Lcom/android/server/am/ActivityManagerService$ProcStatsRunnable;-><init>(Lcom/android/server/am/ActivityManagerService;Lcom/android/server/am/ProcessStatsService;)V

    invoke-virtual {v3, v4}, Lcom/android/server/am/ActivityManagerService$MainHandler;->post(Ljava/lang/Runnable;)Z

    .line 668
    :cond_17
    iget-object v3, v9, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v3, v3, Lcom/android/server/am/ActivityManagerService;->mProcessStats:Lcom/android/server/am/ProcessStatsService;

    iget v4, v9, Lcom/android/server/am/OomAdjuster;->mAdjSeq:I

    invoke-virtual {v3, v4, v13, v14}, Lcom/android/server/am/ProcessStatsService;->updateTrackingAssociationsLocked(IJ)V

    .line 679
    if-eqz p6, :cond_18

    .line 680
    iget-object v3, v9, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v3, v3, Lcom/android/server/am/ActivityManagerService;->mOomAdjProfiler:Lcom/android/server/am/OomAdjProfiler;

    invoke-virtual {v3}, Lcom/android/server/am/OomAdjProfiler;->oomAdjEnded()V

    .line 681
    const-wide/16 v3, 0x40

    invoke-static {v3, v4}, Landroid/os/Trace;->traceEnd(J)V

    .line 683
    :cond_18
    return-void
.end method

.method private updateUidsLocked(Lcom/android/server/am/ActiveUids;J)V
    .locals 11
    .param p1, "activeUids"    # Lcom/android/server/am/ActiveUids;
    .param p2, "nowElapsed"    # J

    .line 928
    iget-object v0, p0, Lcom/android/server/am/OomAdjuster;->mTmpBecameIdle:Ljava/util/ArrayList;

    .line 929
    .local v0, "becameIdle":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/am/UidRecord;>;"
    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 932
    iget-object v1, p0, Lcom/android/server/am/OomAdjuster;->mLocalPowerManager:Landroid/os/PowerManagerInternal;

    if-eqz v1, :cond_0

    .line 933
    invoke-virtual {v1}, Landroid/os/PowerManagerInternal;->startUidChanges()V

    .line 935
    :cond_0
    invoke-virtual {p1}, Lcom/android/server/am/ActiveUids;->size()I

    move-result v1

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    .local v1, "i":I
    :goto_0
    if-ltz v1, :cond_d

    .line 936
    invoke-virtual {p1, v1}, Lcom/android/server/am/ActiveUids;->valueAt(I)Lcom/android/server/am/UidRecord;

    move-result-object v3

    .line 937
    .local v3, "uidRec":Lcom/android/server/am/UidRecord;
    const/4 v4, 0x0

    .line 938
    .local v4, "uidChange":I
    invoke-virtual {v3}, Lcom/android/server/am/UidRecord;->getCurProcState()I

    move-result v5

    const/16 v6, 0x14

    if-eq v5, v6, :cond_c

    iget v5, v3, Lcom/android/server/am/UidRecord;->setProcState:I

    .line 939
    invoke-virtual {v3}, Lcom/android/server/am/UidRecord;->getCurProcState()I

    move-result v7

    if-ne v5, v7, :cond_1

    iget v5, v3, Lcom/android/server/am/UidRecord;->setCapability:I

    iget v7, v3, Lcom/android/server/am/UidRecord;->curCapability:I

    if-ne v5, v7, :cond_1

    iget-boolean v5, v3, Lcom/android/server/am/UidRecord;->setWhitelist:Z

    iget-boolean v7, v3, Lcom/android/server/am/UidRecord;->curWhitelist:Z

    if-eq v5, v7, :cond_c

    .line 948
    :cond_1
    invoke-virtual {v3}, Lcom/android/server/am/UidRecord;->getCurProcState()I

    move-result v5

    invoke-static {v5}, Landroid/app/ActivityManager;->isProcStateBackground(I)Z

    move-result v5

    const/4 v7, 0x0

    if-eqz v5, :cond_4

    iget-boolean v5, v3, Lcom/android/server/am/UidRecord;->curWhitelist:Z

    if-nez v5, :cond_4

    .line 952
    iget v5, v3, Lcom/android/server/am/UidRecord;->setProcState:I

    invoke-static {v5}, Landroid/app/ActivityManager;->isProcStateBackground(I)Z

    move-result v5

    if-eqz v5, :cond_2

    iget-boolean v5, v3, Lcom/android/server/am/UidRecord;->setWhitelist:Z

    if-eqz v5, :cond_3

    .line 954
    :cond_2
    iput-wide p2, v3, Lcom/android/server/am/UidRecord;->lastBackgroundTime:J

    .line 955
    iget-object v5, p0, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v5, v5, Lcom/android/server/am/ActivityManagerService;->mHandler:Lcom/android/server/am/ActivityManagerService$MainHandler;

    const/16 v8, 0x3a

    invoke-virtual {v5, v8}, Lcom/android/server/am/ActivityManagerService$MainHandler;->hasMessages(I)Z

    move-result v5

    if-nez v5, :cond_3

    .line 960
    iget-object v5, p0, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v5, v5, Lcom/android/server/am/ActivityManagerService;->mHandler:Lcom/android/server/am/ActivityManagerService$MainHandler;

    iget-object v9, p0, Lcom/android/server/am/OomAdjuster;->mConstants:Lcom/android/server/am/ActivityManagerConstants;

    iget-wide v9, v9, Lcom/android/server/am/ActivityManagerConstants;->BACKGROUND_SETTLE_TIME:J

    invoke-virtual {v5, v8, v9, v10}, Lcom/android/server/am/ActivityManagerService$MainHandler;->sendEmptyMessageDelayed(IJ)Z

    .line 964
    :cond_3
    iget-boolean v5, v3, Lcom/android/server/am/UidRecord;->idle:Z

    if-eqz v5, :cond_6

    iget-boolean v5, v3, Lcom/android/server/am/UidRecord;->setIdle:Z

    if-nez v5, :cond_6

    .line 965
    const/4 v4, 0x2

    .line 966
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 969
    :cond_4
    iget-boolean v5, v3, Lcom/android/server/am/UidRecord;->idle:Z

    if-eqz v5, :cond_5

    .line 970
    const/4 v4, 0x4

    .line 971
    iget v5, v3, Lcom/android/server/am/UidRecord;->uid:I

    invoke-static {v5}, Lcom/android/server/am/EventLogTags;->writeAmUidActive(I)V

    .line 972
    iput-boolean v7, v3, Lcom/android/server/am/UidRecord;->idle:Z

    .line 974
    :cond_5
    const-wide/16 v8, 0x0

    iput-wide v8, v3, Lcom/android/server/am/UidRecord;->lastBackgroundTime:J

    .line 976
    :cond_6
    :goto_1
    iget v5, v3, Lcom/android/server/am/UidRecord;->setProcState:I

    const/16 v8, 0xb

    if-le v5, v8, :cond_7

    move v5, v2

    goto :goto_2

    :cond_7
    move v5, v7

    .line 978
    .local v5, "wasCached":Z
    :goto_2
    invoke-virtual {v3}, Lcom/android/server/am/UidRecord;->getCurProcState()I

    move-result v9

    if-le v9, v8, :cond_8

    move v7, v2

    .line 980
    .local v7, "isCached":Z
    :cond_8
    if-ne v5, v7, :cond_9

    iget v8, v3, Lcom/android/server/am/UidRecord;->setProcState:I

    if-ne v8, v6, :cond_b

    .line 981
    :cond_9
    if-eqz v7, :cond_a

    const/16 v6, 0x8

    goto :goto_3

    :cond_a
    const/16 v6, 0x10

    :goto_3
    or-int/2addr v4, v6

    .line 983
    :cond_b
    invoke-virtual {v3}, Lcom/android/server/am/UidRecord;->getCurProcState()I

    move-result v6

    iput v6, v3, Lcom/android/server/am/UidRecord;->setProcState:I

    .line 984
    iget v6, v3, Lcom/android/server/am/UidRecord;->curCapability:I

    iput v6, v3, Lcom/android/server/am/UidRecord;->setCapability:I

    .line 985
    iget-boolean v6, v3, Lcom/android/server/am/UidRecord;->curWhitelist:Z

    iput-boolean v6, v3, Lcom/android/server/am/UidRecord;->setWhitelist:Z

    .line 986
    iget-boolean v6, v3, Lcom/android/server/am/UidRecord;->idle:Z

    iput-boolean v6, v3, Lcom/android/server/am/UidRecord;->setIdle:Z

    .line 987
    iget-object v6, p0, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v6, v6, Lcom/android/server/am/ActivityManagerService;->mAtmInternal:Lcom/android/server/wm/ActivityTaskManagerInternal;

    iget v8, v3, Lcom/android/server/am/UidRecord;->uid:I

    iget v9, v3, Lcom/android/server/am/UidRecord;->setProcState:I

    invoke-virtual {v6, v8, v9}, Lcom/android/server/wm/ActivityTaskManagerInternal;->onUidProcStateChanged(II)V

    .line 988
    iget-object v6, p0, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    const/4 v8, -0x1

    invoke-virtual {v6, v3, v8, v4}, Lcom/android/server/am/ActivityManagerService;->enqueueUidChangeLocked(Lcom/android/server/am/UidRecord;II)V

    .line 989
    iget-object v6, p0, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    iget v8, v3, Lcom/android/server/am/UidRecord;->uid:I

    invoke-virtual {v3}, Lcom/android/server/am/UidRecord;->getCurProcState()I

    move-result v9

    iget v10, v3, Lcom/android/server/am/UidRecord;->curCapability:I

    invoke-virtual {v6, v8, v9, v10}, Lcom/android/server/am/ActivityManagerService;->noteUidProcessState(III)V

    .line 991
    iget-boolean v6, v3, Lcom/android/server/am/UidRecord;->foregroundServices:Z

    if-eqz v6, :cond_c

    .line 992
    iget-object v6, p0, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v6, v6, Lcom/android/server/am/ActivityManagerService;->mServices:Lcom/android/server/am/ActiveServices;

    invoke-virtual {v6, v3}, Lcom/android/server/am/ActiveServices;->foregroundServiceProcStateChangedLocked(Lcom/android/server/am/UidRecord;)V

    .line 995
    .end local v5    # "wasCached":Z
    .end local v7    # "isCached":Z
    :cond_c
    iget-object v5, p0, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v5, v5, Lcom/android/server/am/ActivityManagerService;->mInternal:Landroid/app/ActivityManagerInternal;

    iget v6, v3, Lcom/android/server/am/UidRecord;->uid:I

    invoke-virtual {v5, v6}, Landroid/app/ActivityManagerInternal;->deletePendingTopUid(I)V

    .line 935
    .end local v3    # "uidRec":Lcom/android/server/am/UidRecord;
    .end local v4    # "uidChange":I
    add-int/lit8 v1, v1, -0x1

    goto/16 :goto_0

    .line 997
    .end local v1    # "i":I
    :cond_d
    iget-object v1, p0, Lcom/android/server/am/OomAdjuster;->mLocalPowerManager:Landroid/os/PowerManagerInternal;

    if-eqz v1, :cond_e

    .line 998
    invoke-virtual {v1}, Landroid/os/PowerManagerInternal;->finishUidChanges()V

    .line 1001
    :cond_e
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    .line 1002
    .local v1, "size":I
    if-lez v1, :cond_f

    .line 1005
    add-int/lit8 v2, v1, -0x1

    .local v2, "i":I
    :goto_4
    if-ltz v2, :cond_f

    .line 1006
    iget-object v3, p0, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v3, v3, Lcom/android/server/am/ActivityManagerService;->mServices:Lcom/android/server/am/ActiveServices;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/server/am/UidRecord;

    iget v4, v4, Lcom/android/server/am/UidRecord;->uid:I

    invoke-virtual {v3, v4}, Lcom/android/server/am/ActiveServices;->stopInBackgroundLocked(I)V

    .line 1005
    add-int/lit8 v2, v2, -0x1

    goto :goto_4

    .line 1009
    .end local v2    # "i":I
    :cond_f
    return-void
.end method


# virtual methods
.method dumpCachedAppOptimizerSettings(Ljava/io/PrintWriter;)V
    .locals 1
    .param p1, "pw"    # Ljava/io/PrintWriter;

    .line 2632
    iget-object v0, p0, Lcom/android/server/am/OomAdjuster;->mCachedAppOptimizer:Lcom/android/server/am/CachedAppOptimizer;

    invoke-virtual {v0, p1}, Lcom/android/server/am/CachedAppOptimizer;->dump(Ljava/io/PrintWriter;)V

    .line 2633
    return-void
.end method

.method dumpProcCountsLocked(Ljava/io/PrintWriter;)V
    .locals 2
    .param p1, "pw"    # Ljava/io/PrintWriter;

    .line 2623
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "  mNumNonCachedProcs="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/am/OomAdjuster;->mNumNonCachedProcs:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/am/OomAdjuster;->mProcessList:Lcom/android/server/am/ProcessList;

    .line 2624
    invoke-virtual {v1}, Lcom/android/server/am/ProcessList;->getLruSizeLocked()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " total) mNumCachedHiddenProcs="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/am/OomAdjuster;->mNumCachedHiddenProcs:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " mNumServiceProcs="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/am/OomAdjuster;->mNumServiceProcs:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " mNewNumServiceProcs="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/am/OomAdjuster;->mNewNumServiceProcs:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2623
    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2628
    return-void
.end method

.method dumpProcessListVariablesLocked(Landroid/util/proto/ProtoOutputStream;)V
    .locals 3
    .param p1, "proto"    # Landroid/util/proto/ProtoOutputStream;

    .line 2606
    iget v0, p0, Lcom/android/server/am/OomAdjuster;->mAdjSeq:I

    const-wide v1, 0x10500000031L

    invoke-virtual {p1, v1, v2, v0}, Landroid/util/proto/ProtoOutputStream;->write(JI)V

    .line 2607
    iget-object v0, p0, Lcom/android/server/am/OomAdjuster;->mProcessList:Lcom/android/server/am/ProcessList;

    iget v0, v0, Lcom/android/server/am/ProcessList;->mLruSeq:I

    const-wide v1, 0x10500000032L

    invoke-virtual {p1, v1, v2, v0}, Landroid/util/proto/ProtoOutputStream;->write(JI)V

    .line 2608
    iget v0, p0, Lcom/android/server/am/OomAdjuster;->mNumNonCachedProcs:I

    const-wide v1, 0x10500000033L

    invoke-virtual {p1, v1, v2, v0}, Landroid/util/proto/ProtoOutputStream;->write(JI)V

    .line 2610
    iget v0, p0, Lcom/android/server/am/OomAdjuster;->mNumServiceProcs:I

    const-wide v1, 0x10500000035L

    invoke-virtual {p1, v1, v2, v0}, Landroid/util/proto/ProtoOutputStream;->write(JI)V

    .line 2611
    iget v0, p0, Lcom/android/server/am/OomAdjuster;->mNewNumServiceProcs:I

    const-wide v1, 0x10500000036L

    invoke-virtual {p1, v1, v2, v0}, Landroid/util/proto/ProtoOutputStream;->write(JI)V

    .line 2614
    return-void
.end method

.method dumpSequenceNumbersLocked(Ljava/io/PrintWriter;)V
    .locals 2
    .param p1, "pw"    # Ljava/io/PrintWriter;

    .line 2618
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "  mAdjSeq="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/am/OomAdjuster;->mAdjSeq:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " mLruSeq="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/am/OomAdjuster;->mProcessList:Lcom/android/server/am/ProcessList;

    iget v1, v1, Lcom/android/server/am/ProcessList;->mLruSeq:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2619
    return-void
.end method

.method handleUserSwitchedLocked()V
    .locals 8

    .line 291
    iget-object v0, p0, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v0, v0, Lcom/android/server/am/ActivityManagerService;->mConstants:Lcom/android/server/am/ActivityManagerConstants;

    iget-object v0, v0, Lcom/android/server/am/ActivityManagerConstants;->KEEP_WARMING_SERVICES:Landroid/util/ArraySet;

    .line 292
    .local v0, "warmServices":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Landroid/content/ComponentName;>;"
    iget-object v1, p0, Lcom/android/server/am/OomAdjuster;->mProcessList:Lcom/android/server/am/ProcessList;

    iget-object v1, v1, Lcom/android/server/am/ProcessList;->mLruProcesses:Ljava/util/ArrayList;

    .line 293
    .local v1, "processes":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/am/ProcessRecord;>;"
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    .local v2, "i":I
    :goto_0
    if-ltz v2, :cond_4

    .line 294
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/am/ProcessRecord;

    .line 295
    .local v3, "app":Lcom/android/server/am/ProcessRecord;
    const/4 v4, 0x0

    .line 296
    .local v4, "includeWarmPkg":Z
    invoke-virtual {v0}, Landroid/util/ArraySet;->size()I

    move-result v5

    add-int/lit8 v5, v5, -0x1

    .local v5, "j":I
    :goto_1
    if-ltz v5, :cond_1

    .line 297
    iget-object v6, v3, Lcom/android/server/am/ProcessRecord;->pkgList:Lcom/android/server/am/ProcessRecord$PackageList;

    invoke-virtual {v0, v5}, Landroid/util/ArraySet;->valueAt(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/content/ComponentName;

    invoke-virtual {v7}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Lcom/android/server/am/ProcessRecord$PackageList;->containsKey(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_0

    .line 298
    const/4 v4, 0x1

    .line 299
    goto :goto_2

    .line 296
    :cond_0
    add-int/lit8 v5, v5, -0x1

    goto :goto_1

    .line 302
    .end local v5    # "j":I
    :cond_1
    :goto_2
    if-nez v4, :cond_2

    .line 303
    goto :goto_4

    .line 305
    :cond_2
    invoke-virtual {v3}, Lcom/android/server/am/ProcessRecord;->numberOfRunningServices()I

    move-result v5

    add-int/lit8 v5, v5, -0x1

    .restart local v5    # "j":I
    :goto_3
    if-ltz v5, :cond_3

    .line 306
    invoke-virtual {v3, v5}, Lcom/android/server/am/ProcessRecord;->getRunningServiceAt(I)Lcom/android/server/am/ServiceRecord;

    move-result-object v6

    invoke-virtual {v6}, Lcom/android/server/am/ServiceRecord;->updateKeepWarmLocked()V

    .line 305
    add-int/lit8 v5, v5, -0x1

    goto :goto_3

    .line 293
    .end local v3    # "app":Lcom/android/server/am/ProcessRecord;
    .end local v4    # "includeWarmPkg":Z
    .end local v5    # "j":I
    :cond_3
    :goto_4
    add-int/lit8 v2, v2, -0x1

    goto :goto_0

    .line 309
    .end local v2    # "i":I
    :cond_4
    return-void
.end method

.method idleUidsLocked()V
    .locals 14

    .line 2543
    iget-object v0, p0, Lcom/android/server/am/OomAdjuster;->mActiveUids:Lcom/android/server/am/ActiveUids;

    invoke-virtual {v0}, Lcom/android/server/am/ActiveUids;->size()I

    move-result v0

    .line 2544
    .local v0, "N":I
    if-gtz v0, :cond_0

    .line 2545
    return-void

    .line 2547
    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    .line 2548
    .local v1, "nowElapsed":J
    iget-object v3, p0, Lcom/android/server/am/OomAdjuster;->mConstants:Lcom/android/server/am/ActivityManagerConstants;

    iget-wide v3, v3, Lcom/android/server/am/ActivityManagerConstants;->BACKGROUND_SETTLE_TIME:J

    sub-long v3, v1, v3

    .line 2549
    .local v3, "maxBgTime":J
    const-wide/16 v5, 0x0

    .line 2550
    .local v5, "nextTime":J
    iget-object v7, p0, Lcom/android/server/am/OomAdjuster;->mLocalPowerManager:Landroid/os/PowerManagerInternal;

    if-eqz v7, :cond_1

    .line 2551
    invoke-virtual {v7}, Landroid/os/PowerManagerInternal;->startUidChanges()V

    .line 2553
    :cond_1
    add-int/lit8 v7, v0, -0x1

    .local v7, "i":I
    :goto_0
    const-wide/16 v8, 0x0

    if-ltz v7, :cond_5

    .line 2554
    iget-object v10, p0, Lcom/android/server/am/OomAdjuster;->mActiveUids:Lcom/android/server/am/ActiveUids;

    invoke-virtual {v10, v7}, Lcom/android/server/am/ActiveUids;->valueAt(I)Lcom/android/server/am/UidRecord;

    move-result-object v10

    .line 2555
    .local v10, "uidRec":Lcom/android/server/am/UidRecord;
    iget-wide v11, v10, Lcom/android/server/am/UidRecord;->lastBackgroundTime:J

    .line 2556
    .local v11, "bgTime":J
    cmp-long v13, v11, v8

    if-lez v13, :cond_4

    iget-boolean v13, v10, Lcom/android/server/am/UidRecord;->idle:Z

    if-nez v13, :cond_4

    .line 2557
    cmp-long v13, v11, v3

    if-gtz v13, :cond_2

    .line 2558
    iget v8, v10, Lcom/android/server/am/UidRecord;->uid:I

    invoke-static {v8}, Lcom/android/server/am/EventLogTags;->writeAmUidIdle(I)V

    .line 2559
    const/4 v8, 0x1

    iput-boolean v8, v10, Lcom/android/server/am/UidRecord;->idle:Z

    .line 2560
    iput-boolean v8, v10, Lcom/android/server/am/UidRecord;->setIdle:Z

    .line 2561
    iget-object v8, p0, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    iget v9, v10, Lcom/android/server/am/UidRecord;->uid:I

    invoke-virtual {v8, v9, v10}, Lcom/android/server/am/ActivityManagerService;->doStopUidLocked(ILcom/android/server/am/UidRecord;)V

    goto :goto_1

    .line 2563
    :cond_2
    cmp-long v8, v5, v8

    if-eqz v8, :cond_3

    cmp-long v8, v5, v11

    if-lez v8, :cond_4

    .line 2564
    :cond_3
    move-wide v5, v11

    .line 2553
    .end local v10    # "uidRec":Lcom/android/server/am/UidRecord;
    .end local v11    # "bgTime":J
    :cond_4
    :goto_1
    add-int/lit8 v7, v7, -0x1

    goto :goto_0

    .line 2569
    .end local v7    # "i":I
    :cond_5
    iget-object v7, p0, Lcom/android/server/am/OomAdjuster;->mLocalPowerManager:Landroid/os/PowerManagerInternal;

    if-eqz v7, :cond_6

    .line 2570
    invoke-virtual {v7}, Landroid/os/PowerManagerInternal;->finishUidChanges()V

    .line 2572
    :cond_6
    cmp-long v7, v5, v8

    if-lez v7, :cond_7

    .line 2573
    iget-object v7, p0, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v7, v7, Lcom/android/server/am/ActivityManagerService;->mHandler:Lcom/android/server/am/ActivityManagerService$MainHandler;

    const/16 v8, 0x3a

    invoke-virtual {v7, v8}, Lcom/android/server/am/ActivityManagerService$MainHandler;->removeMessages(I)V

    .line 2574
    iget-object v7, p0, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v7, v7, Lcom/android/server/am/ActivityManagerService;->mHandler:Lcom/android/server/am/ActivityManagerService$MainHandler;

    iget-object v9, p0, Lcom/android/server/am/OomAdjuster;->mConstants:Lcom/android/server/am/ActivityManagerConstants;

    iget-wide v9, v9, Lcom/android/server/am/ActivityManagerConstants;->BACKGROUND_SETTLE_TIME:J

    add-long/2addr v9, v5

    sub-long/2addr v9, v1

    invoke-virtual {v7, v8, v9, v10}, Lcom/android/server/am/ActivityManagerService$MainHandler;->sendEmptyMessageDelayed(IJ)Z

    .line 2577
    :cond_7
    return-void
.end method

.method initSettings()V
    .locals 5

    .line 271
    iget-object v0, p0, Lcom/android/server/am/OomAdjuster;->mCachedAppOptimizer:Lcom/android/server/am/CachedAppOptimizer;

    invoke-virtual {v0}, Lcom/android/server/am/CachedAppOptimizer;->init()V

    .line 272
    iget-object v0, p0, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v0, v0, Lcom/android/server/am/ActivityManagerService;->mConstants:Lcom/android/server/am/ActivityManagerConstants;

    iget-object v0, v0, Lcom/android/server/am/ActivityManagerConstants;->KEEP_WARMING_SERVICES:Landroid/util/ArraySet;

    invoke-virtual {v0}, Landroid/util/ArraySet;->size()I

    move-result v0

    if-lez v0, :cond_0

    .line 273
    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "android.intent.action.USER_SWITCHED"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 274
    .local v0, "filter":Landroid/content/IntentFilter;
    iget-object v1, p0, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v1, v1, Lcom/android/server/am/ActivityManagerService;->mContext:Landroid/content/Context;

    new-instance v2, Lcom/android/server/am/OomAdjuster$1;

    invoke-direct {v2, p0}, Lcom/android/server/am/OomAdjuster$1;-><init>(Lcom/android/server/am/OomAdjuster;)V

    const/4 v3, 0x0

    iget-object v4, p0, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v4, v4, Lcom/android/server/am/ActivityManagerService;->mHandler:Lcom/android/server/am/ActivityManagerService$MainHandler;

    invoke-virtual {v1, v2, v0, v3, v4}, Landroid/content/Context;->registerReceiverForAllUsers(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;

    .line 283
    .end local v0    # "filter":Landroid/content/IntentFilter;
    :cond_0
    return-void
.end method

.method maybeUpdateUsageStats(Lcom/android/server/am/ProcessRecord;J)V
    .locals 2
    .param p1, "app"    # Lcom/android/server/am/ProcessRecord;
    .param p2, "nowElapsed"    # J

    .line 2476
    iget-object v0, p0, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    monitor-enter v0

    :try_start_0
    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->boostPriorityForLockedSection()V

    .line 2477
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/am/OomAdjuster;->maybeUpdateUsageStatsLocked(Lcom/android/server/am/ProcessRecord;J)V

    .line 2478
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterLockedSection()V

    .line 2479
    return-void

    .line 2478
    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterLockedSection()V

    throw v1
.end method

.method reportOomAdjMessageLocked(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2
    .param p1, "tag"    # Ljava/lang/String;
    .param p2, "msg"    # Ljava/lang/String;

    .line 2141
    invoke-static {p1, p2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2142
    iget-object v0, p0, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v0, v0, Lcom/android/server/am/ActivityManagerService;->mCurOomAdjObserver:Lcom/android/server/am/ActivityManagerService$OomAdjObserver;

    if-eqz v0, :cond_0

    .line 2143
    iget-object v0, p0, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v0, v0, Lcom/android/server/am/ActivityManagerService;->mUiHandler:Landroid/os/Handler;

    const/16 v1, 0x46

    invoke-virtual {v0, v1, p2}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    .line 2145
    :cond_0
    return-void
.end method

.method final setAppIdTempWhitelistStateLocked(IZ)V
    .locals 4
    .param p1, "appId"    # I
    .param p2, "onWhitelist"    # Z

    .line 2581
    const/4 v0, 0x0

    .line 2582
    .local v0, "changed":Z
    iget-object v1, p0, Lcom/android/server/am/OomAdjuster;->mActiveUids:Lcom/android/server/am/ActiveUids;

    invoke-virtual {v1}, Lcom/android/server/am/ActiveUids;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    .local v1, "i":I
    :goto_0
    if-ltz v1, :cond_1

    .line 2583
    iget-object v2, p0, Lcom/android/server/am/OomAdjuster;->mActiveUids:Lcom/android/server/am/ActiveUids;

    invoke-virtual {v2, v1}, Lcom/android/server/am/ActiveUids;->valueAt(I)Lcom/android/server/am/UidRecord;

    move-result-object v2

    .line 2584
    .local v2, "uidRec":Lcom/android/server/am/UidRecord;
    iget v3, v2, Lcom/android/server/am/UidRecord;->uid:I

    invoke-static {v3}, Landroid/os/UserHandle;->getAppId(I)I

    move-result v3

    if-ne v3, p1, :cond_0

    iget-boolean v3, v2, Lcom/android/server/am/UidRecord;->curWhitelist:Z

    if-eq v3, p2, :cond_0

    .line 2585
    iput-boolean p2, v2, Lcom/android/server/am/UidRecord;->curWhitelist:Z

    .line 2586
    const/4 v0, 0x1

    .line 2582
    .end local v2    # "uidRec":Lcom/android/server/am/UidRecord;
    :cond_0
    add-int/lit8 v1, v1, -0x1

    goto :goto_0

    .line 2589
    .end local v1    # "i":I
    :cond_1
    if-eqz v0, :cond_2

    .line 2590
    const-string/jumbo v1, "updateOomAdj_whitelistChange"

    invoke-virtual {p0, v1}, Lcom/android/server/am/OomAdjuster;->updateOomAdjLocked(Ljava/lang/String;)V

    .line 2592
    :cond_2
    return-void
.end method

.method setAttachingSchedGroupLocked(Lcom/android/server/am/ProcessRecord;)V
    .locals 4
    .param p1, "app"    # Lcom/android/server/am/ProcessRecord;

    .line 2440
    const/4 v0, 0x2

    .line 2443
    .local v0, "initialSchedGroup":I
    invoke-virtual {p1}, Lcom/android/server/am/ProcessRecord;->hasForegroundActivities()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 2444
    const/4 v1, 0x0

    .line 2449
    .local v1, "fallbackReason":Ljava/lang/String;
    :try_start_0
    iget v2, p1, Lcom/android/server/am/ProcessRecord;->pid:I

    invoke-static {v2}, Landroid/os/Process;->getProcessGroup(I)I

    move-result v2

    const/4 v3, 0x5

    if-ne v2, v3, :cond_0

    .line 2450
    invoke-virtual {p1}, Lcom/android/server/am/ProcessRecord;->getWindowProcessController()Lcom/android/server/wm/WindowProcessController;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/server/wm/WindowProcessController;->onTopProcChanged()V

    .line 2451
    iget v2, p1, Lcom/android/server/am/ProcessRecord;->pid:I

    const/16 v3, -0xa

    invoke-static {v2, v3}, Landroid/os/Process;->setThreadPriority(II)V

    goto :goto_0

    .line 2453
    :cond_0
    const-string/jumbo v2, "not expected top priority"
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object v1, v2

    .line 2457
    :goto_0
    goto :goto_1

    .line 2455
    :catch_0
    move-exception v2

    .line 2456
    .local v2, "e":Ljava/lang/Exception;
    invoke-virtual {v2}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v1

    .line 2458
    .end local v2    # "e":Ljava/lang/Exception;
    :goto_1
    if-nez v1, :cond_1

    .line 2461
    const/4 v0, 0x2

    goto :goto_2

    .line 2466
    :cond_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Fallback pre-set sched group to default: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "OomAdjuster"

    invoke-static {v3, v2}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 2470
    .end local v1    # "fallbackReason":Ljava/lang/String;
    :cond_2
    :goto_2
    iput v0, p1, Lcom/android/server/am/ProcessRecord;->setSchedGroup:I

    invoke-virtual {p1, v0}, Lcom/android/server/am/ProcessRecord;->setCurrentSchedulingGroup(I)V

    .line 2471
    return-void
.end method

.method final setUidTempWhitelistStateLocked(IZ)V
    .locals 3
    .param p1, "uid"    # I
    .param p2, "onWhitelist"    # Z

    .line 2596
    const/4 v0, 0x0

    .line 2597
    .local v0, "changed":Z
    iget-object v1, p0, Lcom/android/server/am/OomAdjuster;->mActiveUids:Lcom/android/server/am/ActiveUids;

    invoke-virtual {v1, p1}, Lcom/android/server/am/ActiveUids;->get(I)Lcom/android/server/am/UidRecord;

    move-result-object v1

    .line 2598
    .local v1, "uidRec":Lcom/android/server/am/UidRecord;
    if-eqz v1, :cond_0

    iget-boolean v2, v1, Lcom/android/server/am/UidRecord;->curWhitelist:Z

    if-eq v2, p2, :cond_0

    .line 2599
    iput-boolean p2, v1, Lcom/android/server/am/UidRecord;->curWhitelist:Z

    .line 2600
    const-string/jumbo v2, "updateOomAdj_whitelistChange"

    invoke-virtual {p0, v2}, Lcom/android/server/am/OomAdjuster;->updateOomAdjLocked(Ljava/lang/String;)V

    .line 2602
    :cond_0
    return-void
.end method

.method updateAppFreezeStateLocked(Lcom/android/server/am/ProcessRecord;)V
    .locals 2
    .param p1, "app"    # Lcom/android/server/am/ProcessRecord;

    .line 2637
    iget-object v0, p0, Lcom/android/server/am/OomAdjuster;->mCachedAppOptimizer:Lcom/android/server/am/CachedAppOptimizer;

    invoke-virtual {v0}, Lcom/android/server/am/CachedAppOptimizer;->useFreezer()Z

    move-result v0

    if-nez v0, :cond_0

    .line 2638
    return-void

    .line 2642
    :cond_0
    iget-boolean v0, p1, Lcom/android/server/am/ProcessRecord;->frozen:Z

    if-eqz v0, :cond_1

    iget-boolean v0, p1, Lcom/android/server/am/ProcessRecord;->shouldNotFreeze:Z

    if-eqz v0, :cond_1

    .line 2643
    iget-object v0, p0, Lcom/android/server/am/OomAdjuster;->mCachedAppOptimizer:Lcom/android/server/am/CachedAppOptimizer;

    invoke-virtual {v0, p1}, Lcom/android/server/am/CachedAppOptimizer;->unfreezeAppLocked(Lcom/android/server/am/ProcessRecord;)V

    .line 2647
    :cond_1
    iget v0, p1, Lcom/android/server/am/ProcessRecord;->curAdj:I

    const/16 v1, 0x384

    if-lt v0, v1, :cond_2

    iget-boolean v0, p1, Lcom/android/server/am/ProcessRecord;->frozen:Z

    if-nez v0, :cond_2

    iget-boolean v0, p1, Lcom/android/server/am/ProcessRecord;->shouldNotFreeze:Z

    if-nez v0, :cond_2

    .line 2648
    iget-object v0, p0, Lcom/android/server/am/OomAdjuster;->mCachedAppOptimizer:Lcom/android/server/am/CachedAppOptimizer;

    invoke-virtual {v0, p1}, Lcom/android/server/am/CachedAppOptimizer;->freezeAppAsync(Lcom/android/server/am/ProcessRecord;)V

    goto :goto_0

    .line 2649
    :cond_2
    iget v0, p1, Lcom/android/server/am/ProcessRecord;->setAdj:I

    if-ge v0, v1, :cond_3

    iget-boolean v0, p1, Lcom/android/server/am/ProcessRecord;->frozen:Z

    if-eqz v0, :cond_3

    .line 2650
    iget-object v0, p0, Lcom/android/server/am/OomAdjuster;->mCachedAppOptimizer:Lcom/android/server/am/CachedAppOptimizer;

    invoke-virtual {v0, p1}, Lcom/android/server/am/CachedAppOptimizer;->unfreezeAppLocked(Lcom/android/server/am/ProcessRecord;)V

    .line 2652
    :cond_3
    :goto_0
    return-void
.end method

.method updateOomAdjLocked(Ljava/lang/String;)V
    .locals 8
    .param p1, "oomAdjReason"    # Ljava/lang/String;

    .line 403
    iget-object v0, p0, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    invoke-virtual {v0}, Lcom/android/server/am/ActivityManagerService;->getTopAppLocked()Lcom/android/server/am/ProcessRecord;

    move-result-object v0

    .line 404
    .local v0, "topApp":Lcom/android/server/am/ProcessRecord;
    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x1

    const/4 v7, 0x1

    move-object v1, p0

    move-object v2, p1

    move-object v3, v0

    invoke-direct/range {v1 .. v7}, Lcom/android/server/am/OomAdjuster;->updateOomAdjLockedInner(Ljava/lang/String;Lcom/android/server/am/ProcessRecord;Ljava/util/ArrayList;Lcom/android/server/am/ActiveUids;ZZ)V

    .line 405
    return-void
.end method

.method updateOomAdjLocked(Lcom/android/server/am/ProcessRecord;Ljava/lang/String;)Z
    .locals 25
    .param p1, "app"    # Lcom/android/server/am/ProcessRecord;
    .param p2, "oomAdjReason"    # Ljava/lang/String;

    .line 417
    move-object/from16 v10, p0

    move-object/from16 v11, p1

    move-object/from16 v12, p2

    const/4 v13, 0x1

    if-eqz v11, :cond_14

    iget-object v0, v10, Lcom/android/server/am/OomAdjuster;->mConstants:Lcom/android/server/am/ActivityManagerConstants;

    iget-boolean v0, v0, Lcom/android/server/am/ActivityManagerConstants;->OOMADJ_UPDATE_QUICK:Z

    if-nez v0, :cond_0

    goto/16 :goto_a

    .line 422
    :cond_0
    iget-object v0, v10, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    invoke-virtual {v0}, Lcom/android/server/am/ActivityManagerService;->getTopAppLocked()Lcom/android/server/am/ProcessRecord;

    move-result-object v14

    .line 424
    .local v14, "topApp":Lcom/android/server/am/ProcessRecord;
    const-wide/16 v8, 0x40

    invoke-static {v8, v9, v12}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    .line 425
    iget-object v0, v10, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v0, v0, Lcom/android/server/am/ActivityManagerService;->mOomAdjProfiler:Lcom/android/server/am/OomAdjProfiler;

    invoke-virtual {v0}, Lcom/android/server/am/OomAdjProfiler;->oomAdjStarted()V

    .line 426
    iget v0, v10, Lcom/android/server/am/OomAdjuster;->mAdjSeq:I

    add-int/2addr v0, v13

    iput v0, v10, Lcom/android/server/am/OomAdjuster;->mAdjSeq:I

    .line 429
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/am/ProcessRecord;->isCached()Z

    move-result v15

    .line 430
    .local v15, "wasCached":Z
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/am/ProcessRecord;->getCurRawAdj()I

    move-result v7

    .line 431
    .local v7, "oldAdj":I
    const/16 v0, 0x384

    const/16 v5, 0x3e9

    if-lt v7, v0, :cond_1

    .line 432
    move v2, v7

    goto :goto_0

    :cond_1
    move v2, v5

    .line 433
    .local v2, "cachedAdj":I
    :goto_0
    iget v0, v11, Lcom/android/server/am/ProcessRecord;->setProcState:I

    invoke-static {v0}, Landroid/app/ActivityManager;->isProcStateBackground(I)Z

    move-result v6

    .line 434
    .local v6, "wasBackground":Z
    const/4 v4, 0x0

    iput-boolean v4, v11, Lcom/android/server/am/ProcessRecord;->containsCycle:Z

    .line 435
    iput-boolean v4, v11, Lcom/android/server/am/ProcessRecord;->procStateChanged:Z

    .line 436
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/am/ProcessRecord;->resetCachedInfo()V

    .line 437
    const/16 v16, 0x0

    .line 438
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v17

    .line 437
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object v3, v14

    move v8, v4

    move/from16 v4, v16

    move v9, v6

    .end local v6    # "wasBackground":Z
    .local v9, "wasBackground":Z
    move-wide/from16 v5, v17

    invoke-direct/range {v0 .. v6}, Lcom/android/server/am/OomAdjuster;->updateOomAdjLocked(Lcom/android/server/am/ProcessRecord;ILcom/android/server/am/ProcessRecord;ZJ)Z

    move-result v0

    .line 439
    .local v0, "success":Z
    if-eqz v0, :cond_13

    invoke-virtual/range {p1 .. p1}, Lcom/android/server/am/ProcessRecord;->isCached()Z

    move-result v1

    if-ne v15, v1, :cond_2

    const/16 v1, -0x2710

    if-eq v7, v1, :cond_2

    iget v1, v11, Lcom/android/server/am/ProcessRecord;->setProcState:I

    .line 440
    invoke-static {v1}, Landroid/app/ActivityManager;->isProcStateBackground(I)Z

    move-result v1

    if-ne v9, v1, :cond_2

    move/from16 v21, v2

    move/from16 v23, v7

    move/from16 v24, v9

    const-wide/16 v19, 0x40

    goto/16 :goto_9

    .line 451
    :cond_2
    iget-object v1, v10, Lcom/android/server/am/OomAdjuster;->mTmpProcessList:Ljava/util/ArrayList;

    .line 452
    .local v1, "processes":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/am/ProcessRecord;>;"
    iget-object v6, v10, Lcom/android/server/am/OomAdjuster;->mTmpUidRecords:Lcom/android/server/am/ActiveUids;

    .line 453
    .local v6, "uids":Lcom/android/server/am/ActiveUids;
    iget-object v5, v10, Lcom/android/server/am/OomAdjuster;->mTmpQueue:Ljava/util/ArrayDeque;

    .line 455
    .local v5, "queue":Ljava/util/ArrayDeque;, "Ljava/util/ArrayDeque<Lcom/android/server/am/ProcessRecord;>;"
    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    .line 456
    invoke-virtual {v6}, Lcom/android/server/am/ActiveUids;->clear()V

    .line 457
    invoke-virtual {v5}, Ljava/util/ArrayDeque;->clear()V

    .line 460
    const/4 v3, 0x0

    .line 462
    .local v3, "containsCycle":Z
    iput-boolean v13, v11, Lcom/android/server/am/ProcessRecord;->mReachable:Z

    .line 463
    move-object/from16 v4, p1

    move/from16 v16, v3

    .end local v3    # "containsCycle":Z
    .local v4, "pr":Lcom/android/server/am/ProcessRecord;
    .local v16, "containsCycle":Z
    :goto_1
    if-eqz v4, :cond_f

    .line 464
    if-eq v4, v11, :cond_3

    .line 465
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 467
    :cond_3
    iget-object v3, v4, Lcom/android/server/am/ProcessRecord;->uidRecord:Lcom/android/server/am/UidRecord;

    if-eqz v3, :cond_4

    .line 468
    iget-object v3, v4, Lcom/android/server/am/ProcessRecord;->uidRecord:Lcom/android/server/am/UidRecord;

    iget v3, v3, Lcom/android/server/am/UidRecord;->uid:I

    iget-object v8, v4, Lcom/android/server/am/ProcessRecord;->uidRecord:Lcom/android/server/am/UidRecord;

    invoke-virtual {v6, v3, v8}, Lcom/android/server/am/ActiveUids;->put(ILcom/android/server/am/UidRecord;)V

    .line 470
    :cond_4
    iget-object v3, v4, Lcom/android/server/am/ProcessRecord;->connections:Landroid/util/ArraySet;

    invoke-virtual {v3}, Landroid/util/ArraySet;->size()I

    move-result v3

    sub-int/2addr v3, v13

    .local v3, "i":I
    :goto_2
    if-ltz v3, :cond_a

    .line 471
    iget-object v8, v4, Lcom/android/server/am/ProcessRecord;->connections:Landroid/util/ArraySet;

    invoke-virtual {v8, v3}, Landroid/util/ArraySet;->valueAt(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/android/server/am/ConnectionRecord;

    .line 472
    .local v8, "cr":Lcom/android/server/am/ConnectionRecord;
    iget v13, v8, Lcom/android/server/am/ConnectionRecord;->flags:I

    and-int/lit8 v13, v13, 0x2

    if-eqz v13, :cond_5

    .line 473
    iget-object v13, v8, Lcom/android/server/am/ConnectionRecord;->binding:Lcom/android/server/am/AppBindRecord;

    iget-object v13, v13, Lcom/android/server/am/AppBindRecord;->service:Lcom/android/server/am/ServiceRecord;

    iget-object v13, v13, Lcom/android/server/am/ServiceRecord;->isolatedProc:Lcom/android/server/am/ProcessRecord;

    goto :goto_3

    :cond_5
    iget-object v13, v8, Lcom/android/server/am/ConnectionRecord;->binding:Lcom/android/server/am/AppBindRecord;

    iget-object v13, v13, Lcom/android/server/am/AppBindRecord;->service:Lcom/android/server/am/ServiceRecord;

    iget-object v13, v13, Lcom/android/server/am/ServiceRecord;->app:Lcom/android/server/am/ProcessRecord;

    .line 474
    .local v13, "service":Lcom/android/server/am/ProcessRecord;
    :goto_3
    if-eqz v13, :cond_9

    if-ne v13, v4, :cond_6

    .line 475
    move/from16 v21, v2

    move-object/from16 v22, v6

    goto :goto_4

    .line 477
    :cond_6
    move/from16 v21, v2

    .end local v2    # "cachedAdj":I
    .local v21, "cachedAdj":I
    iget-boolean v2, v13, Lcom/android/server/am/ProcessRecord;->mReachable:Z

    or-int v2, v16, v2

    .line 478
    .end local v16    # "containsCycle":Z
    .local v2, "containsCycle":Z
    move/from16 v16, v2

    .end local v2    # "containsCycle":Z
    .restart local v16    # "containsCycle":Z
    iget-boolean v2, v13, Lcom/android/server/am/ProcessRecord;->mReachable:Z

    if-eqz v2, :cond_7

    .line 479
    move-object/from16 v22, v6

    goto :goto_4

    .line 481
    :cond_7
    iget v2, v8, Lcom/android/server/am/ConnectionRecord;->flags:I

    const v22, 0x80000a0

    and-int v2, v2, v22

    move-object/from16 v22, v6

    .end local v6    # "uids":Lcom/android/server/am/ActiveUids;
    .local v22, "uids":Lcom/android/server/am/ActiveUids;
    const/16 v6, 0x20

    if-ne v2, v6, :cond_8

    .line 485
    goto :goto_4

    .line 487
    :cond_8
    invoke-virtual {v5, v13}, Ljava/util/ArrayDeque;->offer(Ljava/lang/Object;)Z

    .line 488
    const/4 v2, 0x1

    iput-boolean v2, v13, Lcom/android/server/am/ProcessRecord;->mReachable:Z

    goto :goto_4

    .line 474
    .end local v21    # "cachedAdj":I
    .end local v22    # "uids":Lcom/android/server/am/ActiveUids;
    .local v2, "cachedAdj":I
    .restart local v6    # "uids":Lcom/android/server/am/ActiveUids;
    :cond_9
    move/from16 v21, v2

    move-object/from16 v22, v6

    .line 470
    .end local v2    # "cachedAdj":I
    .end local v6    # "uids":Lcom/android/server/am/ActiveUids;
    .end local v8    # "cr":Lcom/android/server/am/ConnectionRecord;
    .end local v13    # "service":Lcom/android/server/am/ProcessRecord;
    .restart local v21    # "cachedAdj":I
    .restart local v22    # "uids":Lcom/android/server/am/ActiveUids;
    :goto_4
    add-int/lit8 v3, v3, -0x1

    move/from16 v2, v21

    move-object/from16 v6, v22

    const/4 v13, 0x1

    goto :goto_2

    .end local v21    # "cachedAdj":I
    .end local v22    # "uids":Lcom/android/server/am/ActiveUids;
    .restart local v2    # "cachedAdj":I
    .restart local v6    # "uids":Lcom/android/server/am/ActiveUids;
    :cond_a
    move/from16 v21, v2

    move-object/from16 v22, v6

    .line 490
    .end local v2    # "cachedAdj":I
    .end local v3    # "i":I
    .end local v6    # "uids":Lcom/android/server/am/ActiveUids;
    .restart local v21    # "cachedAdj":I
    .restart local v22    # "uids":Lcom/android/server/am/ActiveUids;
    iget-object v2, v4, Lcom/android/server/am/ProcessRecord;->conProviders:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x1

    sub-int/2addr v2, v3

    .local v2, "i":I
    :goto_5
    if-ltz v2, :cond_e

    .line 491
    iget-object v3, v4, Lcom/android/server/am/ProcessRecord;->conProviders:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/am/ContentProviderConnection;

    .line 492
    .local v3, "cpc":Lcom/android/server/am/ContentProviderConnection;
    iget-object v6, v3, Lcom/android/server/am/ContentProviderConnection;->provider:Lcom/android/server/am/ContentProviderRecord;

    iget-object v6, v6, Lcom/android/server/am/ContentProviderRecord;->proc:Lcom/android/server/am/ProcessRecord;

    .line 493
    .local v6, "provider":Lcom/android/server/am/ProcessRecord;
    if-eqz v6, :cond_d

    if-eq v6, v4, :cond_d

    iget-boolean v8, v6, Lcom/android/server/am/ProcessRecord;->mReachable:Z

    or-int v8, v16, v8

    move/from16 v16, v8

    if-eqz v8, :cond_b

    .line 494
    goto :goto_6

    .line 496
    :cond_b
    iget-boolean v8, v6, Lcom/android/server/am/ProcessRecord;->mReachable:Z

    or-int v16, v16, v8

    .line 497
    iget-boolean v8, v6, Lcom/android/server/am/ProcessRecord;->mReachable:Z

    if-eqz v8, :cond_c

    .line 498
    goto :goto_6

    .line 500
    :cond_c
    invoke-virtual {v5, v6}, Ljava/util/ArrayDeque;->offer(Ljava/lang/Object;)Z

    .line 501
    const/4 v8, 0x1

    iput-boolean v8, v6, Lcom/android/server/am/ProcessRecord;->mReachable:Z

    .line 490
    .end local v3    # "cpc":Lcom/android/server/am/ContentProviderConnection;
    .end local v6    # "provider":Lcom/android/server/am/ProcessRecord;
    :cond_d
    :goto_6
    add-int/lit8 v2, v2, -0x1

    goto :goto_5

    .line 463
    .end local v2    # "i":I
    :cond_e
    invoke-virtual {v5}, Ljava/util/ArrayDeque;->poll()Ljava/lang/Object;

    move-result-object v2

    move-object v4, v2

    check-cast v4, Lcom/android/server/am/ProcessRecord;

    move/from16 v2, v21

    move-object/from16 v6, v22

    const/4 v8, 0x0

    const/4 v13, 0x1

    goto/16 :goto_1

    .end local v21    # "cachedAdj":I
    .end local v22    # "uids":Lcom/android/server/am/ActiveUids;
    .local v2, "cachedAdj":I
    .local v6, "uids":Lcom/android/server/am/ActiveUids;
    :cond_f
    move/from16 v21, v2

    move-object/from16 v22, v6

    .line 506
    .end local v2    # "cachedAdj":I
    .end local v4    # "pr":Lcom/android/server/am/ProcessRecord;
    .end local v6    # "uids":Lcom/android/server/am/ActiveUids;
    .restart local v21    # "cachedAdj":I
    .restart local v22    # "uids":Lcom/android/server/am/ActiveUids;
    const/4 v2, 0x0

    iput-boolean v2, v11, Lcom/android/server/am/ProcessRecord;->mReachable:Z

    .line 507
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    .line 508
    .local v2, "size":I
    if-lez v2, :cond_11

    .line 510
    const/4 v3, 0x0

    .local v3, "l":I
    add-int/lit8 v4, v2, -0x1

    .local v4, "r":I
    :goto_7
    if-ge v3, v4, :cond_10

    .line 511
    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/android/server/am/ProcessRecord;

    .line 512
    .local v6, "t":Lcom/android/server/am/ProcessRecord;
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/android/server/am/ProcessRecord;

    invoke-virtual {v1, v3, v8}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 513
    invoke-virtual {v1, v4, v6}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 510
    .end local v6    # "t":Lcom/android/server/am/ProcessRecord;
    add-int/lit8 v3, v3, 0x1

    add-int/lit8 v4, v4, -0x1

    goto :goto_7

    .line 515
    .end local v3    # "l":I
    .end local v4    # "r":I
    :cond_10
    iget v3, v10, Lcom/android/server/am/OomAdjuster;->mAdjSeq:I

    const/4 v4, 0x1

    sub-int/2addr v3, v4

    iput v3, v10, Lcom/android/server/am/OomAdjuster;->mAdjSeq:I

    .line 517
    const/4 v13, 0x0

    move-object/from16 v3, p0

    move-object/from16 v4, p2

    move-object/from16 v17, v5

    .end local v5    # "queue":Ljava/util/ArrayDeque;, "Ljava/util/ArrayDeque<Lcom/android/server/am/ProcessRecord;>;"
    .local v17, "queue":Ljava/util/ArrayDeque;, "Ljava/util/ArrayDeque<Lcom/android/server/am/ProcessRecord;>;"
    move-object v5, v14

    move-object v6, v1

    move/from16 v23, v7

    .end local v7    # "oldAdj":I
    .local v23, "oldAdj":I
    move-object/from16 v7, v22

    const-wide/16 v19, 0x40

    move/from16 v8, v16

    move/from16 v24, v9

    .end local v9    # "wasBackground":Z
    .local v24, "wasBackground":Z
    move v9, v13

    invoke-direct/range {v3 .. v9}, Lcom/android/server/am/OomAdjuster;->updateOomAdjLockedInner(Ljava/lang/String;Lcom/android/server/am/ProcessRecord;Ljava/util/ArrayList;Lcom/android/server/am/ActiveUids;ZZ)V

    goto :goto_8

    .line 518
    .end local v17    # "queue":Ljava/util/ArrayDeque;, "Ljava/util/ArrayDeque<Lcom/android/server/am/ProcessRecord;>;"
    .end local v23    # "oldAdj":I
    .end local v24    # "wasBackground":Z
    .restart local v5    # "queue":Ljava/util/ArrayDeque;, "Ljava/util/ArrayDeque<Lcom/android/server/am/ProcessRecord;>;"
    .restart local v7    # "oldAdj":I
    .restart local v9    # "wasBackground":Z
    :cond_11
    move-object/from16 v17, v5

    move/from16 v23, v7

    move/from16 v24, v9

    const-wide/16 v19, 0x40

    .end local v5    # "queue":Ljava/util/ArrayDeque;, "Ljava/util/ArrayDeque<Lcom/android/server/am/ProcessRecord;>;"
    .end local v7    # "oldAdj":I
    .end local v9    # "wasBackground":Z
    .restart local v17    # "queue":Ljava/util/ArrayDeque;, "Ljava/util/ArrayDeque<Lcom/android/server/am/ProcessRecord;>;"
    .restart local v23    # "oldAdj":I
    .restart local v24    # "wasBackground":Z
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/am/ProcessRecord;->getCurRawAdj()I

    move-result v3

    const/16 v4, 0x3e9

    if-ne v3, v4, :cond_12

    .line 521
    invoke-virtual {v1, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 522
    invoke-direct {v10, v1}, Lcom/android/server/am/OomAdjuster;->assignCachedAdjIfNecessary(Ljava/util/ArrayList;)V

    .line 523
    const/4 v5, 0x0

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v6

    .line 524
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v8

    .line 523
    move-object/from16 v3, p0

    move-object/from16 v4, p1

    invoke-direct/range {v3 .. v9}, Lcom/android/server/am/OomAdjuster;->applyOomAdjLocked(Lcom/android/server/am/ProcessRecord;ZJJ)Z

    .line 526
    :cond_12
    :goto_8
    iget-object v3, v10, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v3, v3, Lcom/android/server/am/ActivityManagerService;->mOomAdjProfiler:Lcom/android/server/am/OomAdjProfiler;

    invoke-virtual {v3}, Lcom/android/server/am/OomAdjProfiler;->oomAdjEnded()V

    .line 527
    invoke-static/range {v19 .. v20}, Landroid/os/Trace;->traceEnd(J)V

    .line 528
    const/4 v3, 0x1

    return v3

    .line 439
    .end local v1    # "processes":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/am/ProcessRecord;>;"
    .end local v16    # "containsCycle":Z
    .end local v17    # "queue":Ljava/util/ArrayDeque;, "Ljava/util/ArrayDeque<Lcom/android/server/am/ProcessRecord;>;"
    .end local v21    # "cachedAdj":I
    .end local v22    # "uids":Lcom/android/server/am/ActiveUids;
    .end local v23    # "oldAdj":I
    .end local v24    # "wasBackground":Z
    .local v2, "cachedAdj":I
    .restart local v7    # "oldAdj":I
    .restart local v9    # "wasBackground":Z
    :cond_13
    move/from16 v21, v2

    move/from16 v23, v7

    move/from16 v24, v9

    const-wide/16 v19, 0x40

    .line 445
    .end local v2    # "cachedAdj":I
    .end local v7    # "oldAdj":I
    .end local v9    # "wasBackground":Z
    .restart local v21    # "cachedAdj":I
    .restart local v23    # "oldAdj":I
    .restart local v24    # "wasBackground":Z
    :goto_9
    iget-object v1, v10, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v1, v1, Lcom/android/server/am/ActivityManagerService;->mOomAdjProfiler:Lcom/android/server/am/OomAdjProfiler;

    invoke-virtual {v1}, Lcom/android/server/am/OomAdjProfiler;->oomAdjEnded()V

    .line 446
    invoke-static/range {v19 .. v20}, Landroid/os/Trace;->traceEnd(J)V

    .line 447
    return v0

    .line 418
    .end local v0    # "success":Z
    .end local v14    # "topApp":Lcom/android/server/am/ProcessRecord;
    .end local v15    # "wasCached":Z
    .end local v21    # "cachedAdj":I
    .end local v23    # "oldAdj":I
    .end local v24    # "wasBackground":Z
    :cond_14
    :goto_a
    invoke-virtual {v10, v12}, Lcom/android/server/am/OomAdjuster;->updateOomAdjLocked(Ljava/lang/String;)V

    .line 419
    const/4 v0, 0x1

    return v0
.end method

.method updateOomAdjLocked(Lcom/android/server/am/ProcessRecord;ZLjava/lang/String;)Z
    .locals 10
    .param p1, "app"    # Lcom/android/server/am/ProcessRecord;
    .param p2, "oomAdjAll"    # Z
    .param p3, "oomAdjReason"    # Ljava/lang/String;

    .line 322
    if-eqz p2, :cond_0

    iget-object v0, p0, Lcom/android/server/am/OomAdjuster;->mConstants:Lcom/android/server/am/ActivityManagerConstants;

    iget-boolean v0, v0, Lcom/android/server/am/ActivityManagerConstants;->OOMADJ_UPDATE_QUICK:Z

    if-eqz v0, :cond_0

    .line 323
    invoke-virtual {p0, p1, p3}, Lcom/android/server/am/OomAdjuster;->updateOomAdjLocked(Lcom/android/server/am/ProcessRecord;Ljava/lang/String;)Z

    move-result v0

    return v0

    .line 325
    :cond_0
    iget-object v0, p0, Lcom/android/server/am/OomAdjuster;->mService:Lcom/android/server/am/ActivityManagerService;

    invoke-virtual {v0}, Lcom/android/server/am/ActivityManagerService;->getTopAppLocked()Lcom/android/server/am/ProcessRecord;

    move-result-object v0

    .line 326
    .local v0, "TOP_APP":Lcom/android/server/am/ProcessRecord;
    invoke-virtual {p1}, Lcom/android/server/am/ProcessRecord;->isCached()Z

    move-result v8

    .line 328
    .local v8, "wasCached":Z
    iget v1, p0, Lcom/android/server/am/OomAdjuster;->mAdjSeq:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/android/server/am/OomAdjuster;->mAdjSeq:I

    .line 334
    invoke-virtual {p1}, Lcom/android/server/am/ProcessRecord;->getCurRawAdj()I

    move-result v1

    const/16 v2, 0x384

    const/16 v9, 0x3e9

    if-lt v1, v2, :cond_1

    .line 335
    invoke-virtual {p1}, Lcom/android/server/am/ProcessRecord;->getCurRawAdj()I

    move-result v1

    move v3, v1

    goto :goto_0

    :cond_1
    move v3, v9

    .line 336
    .local v3, "cachedAdj":I
    :goto_0
    const/4 v5, 0x0

    .line 337
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v6

    .line 336
    move-object v1, p0

    move-object v2, p1

    move-object v4, v0

    invoke-direct/range {v1 .. v7}, Lcom/android/server/am/OomAdjuster;->updateOomAdjLocked(Lcom/android/server/am/ProcessRecord;ILcom/android/server/am/ProcessRecord;ZJ)Z

    move-result v1

    .line 338
    .local v1, "success":Z
    if-eqz p2, :cond_3

    .line 339
    invoke-virtual {p1}, Lcom/android/server/am/ProcessRecord;->isCached()Z

    move-result v2

    if-ne v8, v2, :cond_2

    invoke-virtual {p1}, Lcom/android/server/am/ProcessRecord;->getCurRawAdj()I

    move-result v2

    if-ne v2, v9, :cond_3

    .line 342
    :cond_2
    invoke-virtual {p0, p3}, Lcom/android/server/am/OomAdjuster;->updateOomAdjLocked(Ljava/lang/String;)V

    .line 344
    :cond_3
    return v1
.end method
