.class final Lcom/android/server/am/CachedAppOptimizer$MemCompactionHandler;
.super Landroid/os/Handler;
.source "CachedAppOptimizer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/am/CachedAppOptimizer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "MemCompactionHandler"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/am/CachedAppOptimizer;


# direct methods
.method private constructor <init>(Lcom/android/server/am/CachedAppOptimizer;)V
    .locals 0

    .line 863
    iput-object p1, p0, Lcom/android/server/am/CachedAppOptimizer$MemCompactionHandler;->this$0:Lcom/android/server/am/CachedAppOptimizer;

    .line 864
    iget-object p1, p1, Lcom/android/server/am/CachedAppOptimizer;->mCachedAppOptimizerThread:Lcom/android/server/ServiceThread;

    invoke-virtual {p1}, Lcom/android/server/ServiceThread;->getLooper()Landroid/os/Looper;

    move-result-object p1

    invoke-direct {p0, p1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 865
    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/am/CachedAppOptimizer;Lcom/android/server/am/CachedAppOptimizer$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/android/server/am/CachedAppOptimizer;
    .param p2, "x1"    # Lcom/android/server/am/CachedAppOptimizer$1;

    .line 862
    invoke-direct {p0, p1}, Lcom/android/server/am/CachedAppOptimizer$MemCompactionHandler;-><init>(Lcom/android/server/am/CachedAppOptimizer;)V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 59
    .param p1, "msg"    # Landroid/os/Message;

    .line 869
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    iget v0, v2, Landroid/os/Message;->what:I

    const-wide/16 v3, 0x40

    const/4 v5, 0x2

    const/4 v6, 0x1

    if-eq v0, v6, :cond_1

    if-eq v0, v5, :cond_0

    move-object v4, v1

    goto/16 :goto_c

    .line 1098
    :cond_0
    const-string v0, "compactSystem"

    invoke-static {v3, v4, v0}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    .line 1099
    iget-object v0, v1, Lcom/android/server/am/CachedAppOptimizer$MemCompactionHandler;->this$0:Lcom/android/server/am/CachedAppOptimizer;

    invoke-static {v0}, Lcom/android/server/am/CachedAppOptimizer;->access$2000(Lcom/android/server/am/CachedAppOptimizer;)V

    .line 1100
    invoke-static {v3, v4}, Landroid/os/Trace;->traceEnd(J)V

    move-object v4, v1

    goto/16 :goto_c

    .line 871
    :cond_1
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v7

    .line 879
    .local v7, "start":J
    iget v15, v2, Landroid/os/Message;->arg1:I

    .line 880
    .local v15, "lastOomAdj":I
    iget v13, v2, Landroid/os/Message;->arg2:I

    .line 881
    .local v13, "procState":I
    iget-object v9, v1, Lcom/android/server/am/CachedAppOptimizer$MemCompactionHandler;->this$0:Lcom/android/server/am/CachedAppOptimizer;

    monitor-enter v9

    .line 882
    :try_start_0
    iget-object v0, v1, Lcom/android/server/am/CachedAppOptimizer$MemCompactionHandler;->this$0:Lcom/android/server/am/CachedAppOptimizer;

    invoke-static {v0}, Lcom/android/server/am/CachedAppOptimizer;->access$1300(Lcom/android/server/am/CachedAppOptimizer;)Ljava/util/ArrayList;

    move-result-object v0

    const/4 v10, 0x0

    invoke-virtual {v0, v10}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/am/ProcessRecord;

    move-object v14, v0

    .line 884
    .local v14, "proc":Lcom/android/server/am/ProcessRecord;
    iget v0, v14, Lcom/android/server/am/ProcessRecord;->reqCompactAction:I

    move v12, v0

    .line 885
    .local v12, "pendingAction":I
    iget v0, v14, Lcom/android/server/am/ProcessRecord;->mPidForCompact:I

    move v11, v0

    .line 886
    .local v11, "pid":I
    iget-object v0, v14, Lcom/android/server/am/ProcessRecord;->processName:Ljava/lang/String;

    move-object/from16 v40, v0

    .line 887
    .local v40, "name":Ljava/lang/String;
    iput-boolean v10, v14, Lcom/android/server/am/ProcessRecord;->mPendingCompact:Z

    .line 891
    if-eq v12, v6, :cond_2

    if-ne v12, v5, :cond_3

    :cond_2
    iget v0, v14, Lcom/android/server/am/ProcessRecord;->mSetAdjForCompact:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_b

    const/16 v3, 0xc8

    if-gt v0, v3, :cond_3

    .line 899
    :try_start_1
    monitor-exit v9
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    return-void

    .line 905
    .end local v11    # "pid":I
    .end local v12    # "pendingAction":I
    .end local v14    # "proc":Lcom/android/server/am/ProcessRecord;
    .end local v40    # "name":Ljava/lang/String;
    :catchall_0
    move-exception v0

    move-object v4, v1

    move/from16 v55, v13

    move/from16 v58, v15

    goto/16 :goto_d

    .line 902
    .restart local v11    # "pid":I
    .restart local v12    # "pendingAction":I
    .restart local v14    # "proc":Lcom/android/server/am/ProcessRecord;
    .restart local v40    # "name":Ljava/lang/String;
    :cond_3
    :try_start_2
    iget v0, v14, Lcom/android/server/am/ProcessRecord;->lastCompactAction:I

    move v3, v0

    .line 903
    .local v3, "lastCompactAction":I
    iget-wide v5, v14, Lcom/android/server/am/ProcessRecord;->lastCompactTime:J

    .line 904
    .local v5, "lastCompactTime":J
    iget-object v0, v1, Lcom/android/server/am/CachedAppOptimizer$MemCompactionHandler;->this$0:Lcom/android/server/am/CachedAppOptimizer;

    iget-object v0, v0, Lcom/android/server/am/CachedAppOptimizer;->mLastCompactionStats:Ljava/util/LinkedHashMap;

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/am/CachedAppOptimizer$LastCompactionStats;

    move-object/from16 v41, v0

    .line 905
    .local v41, "lastCompactionStats":Lcom/android/server/am/CachedAppOptimizer$LastCompactionStats;
    monitor-exit v9
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_b

    .line 907
    if-nez v11, :cond_4

    .line 909
    return-void

    .line 919
    :cond_4
    const-wide/16 v18, 0x0

    cmp-long v0, v5, v18

    const/4 v4, 0x3

    if-eqz v0, :cond_e

    .line 920
    const/4 v0, 0x1

    if-ne v12, v0, :cond_8

    .line 921
    if-ne v3, v0, :cond_5

    move v0, v4

    sub-long v20, v7, v5

    iget-object v0, v1, Lcom/android/server/am/CachedAppOptimizer$MemCompactionHandler;->this$0:Lcom/android/server/am/CachedAppOptimizer;

    move/from16 v23, v11

    .end local v11    # "pid":I
    .local v23, "pid":I
    iget-wide v10, v0, Lcom/android/server/am/CachedAppOptimizer;->mCompactThrottleSomeSome:J

    cmp-long v0, v20, v10

    if-ltz v0, :cond_6

    goto :goto_0

    .end local v23    # "pid":I
    .restart local v11    # "pid":I
    :cond_5
    move/from16 v23, v11

    .end local v11    # "pid":I
    .restart local v23    # "pid":I
    :goto_0
    const/4 v0, 0x2

    if-ne v3, v0, :cond_7

    const/4 v10, 0x3

    sub-long v16, v7, v5

    iget-object v11, v1, Lcom/android/server/am/CachedAppOptimizer$MemCompactionHandler;->this$0:Lcom/android/server/am/CachedAppOptimizer;

    iget-wide v9, v11, Lcom/android/server/am/CachedAppOptimizer;->mCompactThrottleSomeFull:J

    cmp-long v9, v16, v9

    if-gez v9, :cond_7

    .line 932
    :cond_6
    return-void

    .line 921
    :cond_7
    move-object v11, v1

    goto :goto_1

    .line 934
    .end local v23    # "pid":I
    .restart local v11    # "pid":I
    :cond_8
    move/from16 v23, v11

    .end local v11    # "pid":I
    .restart local v23    # "pid":I
    const/4 v0, 0x2

    if-ne v12, v0, :cond_c

    .line 935
    const/4 v4, 0x1

    if-ne v3, v4, :cond_9

    sub-long v9, v7, v5

    iget-object v11, v1, Lcom/android/server/am/CachedAppOptimizer$MemCompactionHandler;->this$0:Lcom/android/server/am/CachedAppOptimizer;

    iget-wide v0, v11, Lcom/android/server/am/CachedAppOptimizer;->mCompactThrottleFullSome:J

    cmp-long v0, v9, v0

    if-ltz v0, :cond_a

    :cond_9
    const/4 v0, 0x2

    if-ne v3, v0, :cond_b

    sub-long v9, v7, v5

    move-object/from16 v1, p0

    iget-object v11, v1, Lcom/android/server/am/CachedAppOptimizer$MemCompactionHandler;->this$0:Lcom/android/server/am/CachedAppOptimizer;

    iget-wide v0, v11, Lcom/android/server/am/CachedAppOptimizer;->mCompactThrottleFullFull:J

    cmp-long v0, v9, v0

    if-gez v0, :cond_b

    .line 946
    :cond_a
    return-void

    .line 935
    :cond_b
    move-object/from16 v11, p0

    goto :goto_1

    .line 948
    :cond_c
    const/4 v0, 0x3

    if-ne v12, v0, :cond_d

    .line 949
    sub-long v0, v7, v5

    move-object/from16 v11, p0

    iget-object v9, v11, Lcom/android/server/am/CachedAppOptimizer$MemCompactionHandler;->this$0:Lcom/android/server/am/CachedAppOptimizer;

    iget-wide v9, v9, Lcom/android/server/am/CachedAppOptimizer;->mCompactThrottlePersistent:J

    cmp-long v0, v0, v9

    if-gez v0, :cond_f

    .line 955
    return-void

    .line 957
    :cond_d
    move-object/from16 v11, p0

    const/4 v0, 0x4

    if-ne v12, v0, :cond_f

    .line 958
    sub-long v0, v7, v5

    iget-object v9, v11, Lcom/android/server/am/CachedAppOptimizer$MemCompactionHandler;->this$0:Lcom/android/server/am/CachedAppOptimizer;

    iget-wide v9, v9, Lcom/android/server/am/CachedAppOptimizer;->mCompactThrottleBFGS:J

    cmp-long v0, v0, v9

    if-gez v0, :cond_f

    .line 964
    return-void

    .line 919
    .end local v23    # "pid":I
    .restart local v11    # "pid":I
    :cond_e
    move/from16 v23, v11

    move-object v11, v1

    .line 969
    .end local v11    # "pid":I
    .restart local v23    # "pid":I
    :cond_f
    :goto_1
    const/4 v0, 0x1

    if-eq v12, v0, :cond_11

    const/4 v0, 0x2

    if-eq v12, v0, :cond_10

    const/4 v1, 0x3

    if-eq v12, v1, :cond_10

    const/4 v1, 0x4

    if-eq v12, v1, :cond_10

    .line 980
    const-string v1, ""

    .local v1, "action":Ljava/lang/String;
    goto :goto_2

    .line 977
    .end local v1    # "action":Ljava/lang/String;
    :cond_10
    iget-object v1, v11, Lcom/android/server/am/CachedAppOptimizer$MemCompactionHandler;->this$0:Lcom/android/server/am/CachedAppOptimizer;

    iget-object v1, v1, Lcom/android/server/am/CachedAppOptimizer;->mCompactActionFull:Ljava/lang/String;

    .line 978
    .restart local v1    # "action":Ljava/lang/String;
    goto :goto_2

    .line 971
    .end local v1    # "action":Ljava/lang/String;
    :cond_11
    iget-object v1, v11, Lcom/android/server/am/CachedAppOptimizer$MemCompactionHandler;->this$0:Lcom/android/server/am/CachedAppOptimizer;

    iget-object v1, v1, Lcom/android/server/am/CachedAppOptimizer;->mCompactActionSome:Ljava/lang/String;

    .line 972
    .restart local v1    # "action":Ljava/lang/String;
    nop

    .line 984
    :goto_2
    const-string v9, ""

    invoke-virtual {v9, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_12

    .line 985
    return-void

    .line 988
    :cond_12
    iget-object v9, v11, Lcom/android/server/am/CachedAppOptimizer$MemCompactionHandler;->this$0:Lcom/android/server/am/CachedAppOptimizer;

    iget-object v9, v9, Lcom/android/server/am/CachedAppOptimizer;->mProcStateThrottle:Ljava/util/Set;

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-interface {v9, v10}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_13

    .line 993
    return-void

    .line 996
    :cond_13
    iget-object v9, v11, Lcom/android/server/am/CachedAppOptimizer$MemCompactionHandler;->this$0:Lcom/android/server/am/CachedAppOptimizer;

    invoke-static {v9}, Lcom/android/server/am/CachedAppOptimizer;->access$1400(Lcom/android/server/am/CachedAppOptimizer;)Lcom/android/server/am/CachedAppOptimizer$ProcessDependencies;

    move-result-object v9

    move/from16 v10, v23

    .end local v23    # "pid":I
    .local v10, "pid":I
    invoke-interface {v9, v10}, Lcom/android/server/am/CachedAppOptimizer$ProcessDependencies;->getRss(I)[J

    move-result-object v42

    .line 997
    .local v42, "rssBefore":[J
    const/4 v0, 0x2

    aget-wide v43, v42, v0

    .line 999
    .local v43, "anonRssBefore":J
    const/4 v9, 0x0

    aget-wide v16, v42, v9

    cmp-long v9, v16, v18

    if-nez v9, :cond_14

    const/4 v4, 0x1

    aget-wide v16, v42, v4

    cmp-long v9, v16, v18

    if-nez v9, :cond_14

    aget-wide v16, v42, v0

    cmp-long v9, v16, v18

    if-nez v9, :cond_14

    const/4 v9, 0x3

    aget-wide v16, v42, v9

    cmp-long v9, v16, v18

    if-nez v9, :cond_14

    .line 1005
    return-void

    .line 1008
    :cond_14
    const-string v9, "all"

    invoke-virtual {v1, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_16

    const-string v9, "anon"

    invoke-virtual {v1, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_15

    goto :goto_3

    :cond_15
    move-wide/from16 v45, v5

    goto :goto_4

    .line 1009
    :cond_16
    :goto_3
    iget-object v9, v11, Lcom/android/server/am/CachedAppOptimizer$MemCompactionHandler;->this$0:Lcom/android/server/am/CachedAppOptimizer;

    move-wide/from16 v45, v5

    .end local v5    # "lastCompactTime":J
    .local v45, "lastCompactTime":J
    iget-wide v4, v9, Lcom/android/server/am/CachedAppOptimizer;->mFullAnonRssThrottleKb:J

    cmp-long v4, v4, v18

    if-lez v4, :cond_17

    iget-object v4, v11, Lcom/android/server/am/CachedAppOptimizer$MemCompactionHandler;->this$0:Lcom/android/server/am/CachedAppOptimizer;

    iget-wide v4, v4, Lcom/android/server/am/CachedAppOptimizer;->mFullAnonRssThrottleKb:J

    cmp-long v4, v43, v4

    if-gez v4, :cond_17

    .line 1016
    return-void

    .line 1019
    :cond_17
    if-eqz v41, :cond_18

    iget-object v4, v11, Lcom/android/server/am/CachedAppOptimizer$MemCompactionHandler;->this$0:Lcom/android/server/am/CachedAppOptimizer;

    iget-wide v4, v4, Lcom/android/server/am/CachedAppOptimizer;->mFullDeltaRssThrottleKb:J

    cmp-long v4, v4, v18

    if-lez v4, :cond_18

    .line 1020
    invoke-virtual/range {v41 .. v41}, Lcom/android/server/am/CachedAppOptimizer$LastCompactionStats;->getRssAfterCompaction()[J

    move-result-object v5

    .line 1021
    .local v5, "lastRss":[J
    const/4 v4, 0x1

    aget-wide v16, v42, v4

    aget-wide v18, v5, v4

    sub-long v16, v16, v18

    invoke-static/range {v16 .. v17}, Ljava/lang/Math;->abs(J)J

    move-result-wide v16

    const/4 v0, 0x2

    aget-wide v18, v42, v0

    aget-wide v23, v5, v0

    sub-long v18, v18, v23

    .line 1022
    invoke-static/range {v18 .. v19}, Ljava/lang/Math;->abs(J)J

    move-result-wide v18

    add-long v16, v16, v18

    const/4 v6, 0x3

    aget-wide v18, v42, v6

    aget-wide v23, v5, v6

    sub-long v18, v18, v23

    .line 1023
    invoke-static/range {v18 .. v19}, Ljava/lang/Math;->abs(J)J

    move-result-wide v18

    add-long v16, v16, v18

    .line 1024
    .local v16, "absDelta":J
    iget-object v6, v11, Lcom/android/server/am/CachedAppOptimizer$MemCompactionHandler;->this$0:Lcom/android/server/am/CachedAppOptimizer;

    move-object v9, v5

    .end local v5    # "lastRss":[J
    .local v9, "lastRss":[J
    iget-wide v4, v6, Lcom/android/server/am/CachedAppOptimizer;->mFullDeltaRssThrottleKb:J

    cmp-long v4, v16, v4

    if-gtz v4, :cond_18

    .line 1030
    return-void

    .line 1037
    .end local v9    # "lastRss":[J
    .end local v16    # "absDelta":J
    :cond_18
    :goto_4
    const/4 v4, 0x1

    if-eq v12, v4, :cond_1c

    const/4 v0, 0x2

    if-eq v12, v0, :cond_1b

    const/4 v5, 0x3

    if-eq v12, v5, :cond_1a

    const/4 v5, 0x4

    if-eq v12, v5, :cond_19

    goto :goto_5

    .line 1048
    :cond_19
    iget-object v5, v11, Lcom/android/server/am/CachedAppOptimizer$MemCompactionHandler;->this$0:Lcom/android/server/am/CachedAppOptimizer;

    invoke-static {v5}, Lcom/android/server/am/CachedAppOptimizer;->access$1808(Lcom/android/server/am/CachedAppOptimizer;)I

    .line 1049
    goto :goto_5

    .line 1045
    :cond_1a
    iget-object v5, v11, Lcom/android/server/am/CachedAppOptimizer$MemCompactionHandler;->this$0:Lcom/android/server/am/CachedAppOptimizer;

    invoke-static {v5}, Lcom/android/server/am/CachedAppOptimizer;->access$1708(Lcom/android/server/am/CachedAppOptimizer;)I

    .line 1046
    goto :goto_5

    .line 1042
    :cond_1b
    iget-object v5, v11, Lcom/android/server/am/CachedAppOptimizer$MemCompactionHandler;->this$0:Lcom/android/server/am/CachedAppOptimizer;

    invoke-static {v5}, Lcom/android/server/am/CachedAppOptimizer;->access$1608(Lcom/android/server/am/CachedAppOptimizer;)I

    .line 1043
    goto :goto_5

    .line 1039
    :cond_1c
    iget-object v5, v11, Lcom/android/server/am/CachedAppOptimizer$MemCompactionHandler;->this$0:Lcom/android/server/am/CachedAppOptimizer;

    invoke-static {v5}, Lcom/android/server/am/CachedAppOptimizer;->access$1508(Lcom/android/server/am/CachedAppOptimizer;)I

    .line 1040
    nop

    .line 1054
    :goto_5
    :try_start_3
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Compact "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_7
    .catchall {:try_start_3 .. :try_end_3} :catchall_a

    .line 1055
    const/4 v4, 0x1

    if-ne v12, v4, :cond_1d

    :try_start_4
    const-string/jumbo v6, "some"
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_6

    .line 1093
    :catchall_1
    move-exception v0

    move-object v4, v11

    move/from16 v55, v13

    move/from16 v58, v15

    move-object/from16 v6, v40

    move/from16 v40, v10

    move v13, v12

    move-object v10, v14

    goto/16 :goto_9

    .line 1090
    :catch_0
    move-exception v0

    move-object v4, v11

    move/from16 v55, v13

    move/from16 v58, v15

    move-object/from16 v6, v40

    move/from16 v40, v10

    move v13, v12

    move-object v10, v14

    const-wide/16 v11, 0x40

    goto/16 :goto_a

    .line 1055
    :cond_1d
    :try_start_5
    const-string v6, "full"

    :goto_6
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, ": "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_7
    .catchall {:try_start_5 .. :try_end_5} :catchall_a

    move-object/from16 v6, v40

    .end local v40    # "name":Ljava/lang/String;
    .local v6, "name":Ljava/lang/String;
    :try_start_6
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_9

    .line 1054
    move/from16 v17, v12

    move/from16 v16, v13

    const-wide/16 v12, 0x40

    .end local v12    # "pendingAction":I
    .end local v13    # "procState":I
    .local v16, "procState":I
    .local v17, "pendingAction":I
    :try_start_7
    invoke-static {v12, v13, v5}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    .line 1057
    invoke-static {}, Landroid/os/Debug;->getZramFreeKb()J

    move-result-wide v12

    move-wide/from16 v47, v12

    .line 1058
    .local v47, "zramFreeKbBefore":J
    iget-object v5, v11, Lcom/android/server/am/CachedAppOptimizer$MemCompactionHandler;->this$0:Lcom/android/server/am/CachedAppOptimizer;

    invoke-static {v5}, Lcom/android/server/am/CachedAppOptimizer;->access$1400(Lcom/android/server/am/CachedAppOptimizer;)Lcom/android/server/am/CachedAppOptimizer$ProcessDependencies;

    move-result-object v5

    invoke-interface {v5, v1, v10}, Lcom/android/server/am/CachedAppOptimizer$ProcessDependencies;->performCompaction(Ljava/lang/String;I)V

    .line 1059
    iget-object v5, v11, Lcom/android/server/am/CachedAppOptimizer$MemCompactionHandler;->this$0:Lcom/android/server/am/CachedAppOptimizer;

    invoke-static {v5}, Lcom/android/server/am/CachedAppOptimizer;->access$1400(Lcom/android/server/am/CachedAppOptimizer;)Lcom/android/server/am/CachedAppOptimizer$ProcessDependencies;

    move-result-object v5

    invoke-interface {v5, v10}, Lcom/android/server/am/CachedAppOptimizer$ProcessDependencies;->getRss(I)[J

    move-result-object v5

    .line 1060
    .local v5, "rssAfter":[J
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v12

    .line 1061
    .local v12, "end":J
    sub-long v49, v12, v7

    .line 1062
    .local v49, "time":J
    invoke-static {}, Landroid/os/Debug;->getZramFreeKb()J

    move-result-wide v18

    move-wide/from16 v51, v18

    .line 1063
    .local v51, "zramFreeKbAfter":J
    const/16 v9, 0x756f

    const/16 v0, 0x12

    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    const/16 v22, 0x0

    aput-object v19, v0, v22

    const/4 v4, 0x1

    aput-object v6, v0, v4

    const/16 v18, 0x2

    aput-object v1, v0, v18

    aget-wide v23, v42, v22

    .line 1064
    invoke-static/range {v23 .. v24}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v18

    const/16 v21, 0x3

    aput-object v18, v0, v21

    const/4 v4, 0x1

    aget-wide v23, v42, v4

    invoke-static/range {v23 .. v24}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v18

    const/16 v20, 0x4

    aput-object v18, v0, v20

    const/16 v18, 0x5

    const/16 v19, 0x2

    aget-wide v23, v42, v19

    invoke-static/range {v23 .. v24}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v20

    aput-object v20, v0, v18

    const/16 v18, 0x6

    const/16 v20, 0x3

    aget-wide v23, v42, v20

    invoke-static/range {v23 .. v24}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v20

    aput-object v20, v0, v18

    const/16 v18, 0x7

    const/16 v20, 0x0

    aget-wide v23, v5, v20

    aget-wide v25, v42, v20

    sub-long v23, v23, v25

    .line 1065
    invoke-static/range {v23 .. v24}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v20

    aput-object v20, v0, v18

    const/16 v18, 0x8

    const/4 v4, 0x1

    aget-wide v23, v5, v4

    aget-wide v25, v42, v4

    sub-long v23, v23, v25

    invoke-static/range {v23 .. v24}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v20

    aput-object v20, v0, v18

    const/16 v18, 0x9

    const/16 v19, 0x2

    aget-wide v23, v5, v19

    aget-wide v25, v42, v19

    sub-long v23, v23, v25

    .line 1066
    invoke-static/range {v23 .. v24}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v20

    aput-object v20, v0, v18

    const/16 v18, 0xa

    const/16 v20, 0x3

    aget-wide v23, v5, v20

    aget-wide v25, v42, v20

    sub-long v23, v23, v25

    invoke-static/range {v23 .. v24}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v20

    aput-object v20, v0, v18

    const/16 v18, 0xb

    invoke-static/range {v49 .. v50}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v20

    aput-object v20, v0, v18

    const/16 v18, 0xc

    .line 1067
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v20

    aput-object v20, v0, v18

    const/16 v18, 0xd

    invoke-static/range {v45 .. v46}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v20

    aput-object v20, v0, v18

    const/16 v18, 0xe

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v20

    aput-object v20, v0, v18

    const/16 v18, 0xf

    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v20

    aput-object v20, v0, v18

    const/16 v18, 0x10

    .line 1068
    invoke-static/range {v47 .. v48}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v20

    aput-object v20, v0, v18

    const/16 v18, 0x11

    sub-long v23, v51, v47

    invoke-static/range {v23 .. v24}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v20

    aput-object v20, v0, v18

    .line 1063
    invoke-static {v9, v0}, Landroid/util/EventLog;->writeEvent(I[Ljava/lang/Object;)I

    .line 1072
    iget-object v0, v11, Lcom/android/server/am/CachedAppOptimizer$MemCompactionHandler;->this$0:Lcom/android/server/am/CachedAppOptimizer;

    invoke-static {v0}, Lcom/android/server/am/CachedAppOptimizer;->access$1900(Lcom/android/server/am/CachedAppOptimizer;)Ljava/util/Random;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Random;->nextFloat()F

    move-result v0

    iget-object v9, v11, Lcom/android/server/am/CachedAppOptimizer$MemCompactionHandler;->this$0:Lcom/android/server/am/CachedAppOptimizer;

    iget v9, v9, Lcom/android/server/am/CachedAppOptimizer;->mCompactStatsdSampleRate:F
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_5
    .catchall {:try_start_7 .. :try_end_7} :catchall_8

    cmpg-float v0, v0, v9

    if-gez v0, :cond_1e

    .line 1073
    const/16 v9, 0x73

    const/4 v0, 0x0

    :try_start_8
    aget-wide v23, v42, v0

    const/4 v0, 0x1

    aget-wide v25, v42, v0

    const/4 v0, 0x2

    aget-wide v18, v42, v0

    const/16 v20, 0x3

    aget-wide v27, v42, v20

    const/16 v20, 0x0

    aget-wide v29, v5, v20

    const/4 v4, 0x1

    aget-wide v31, v5, v4

    const/4 v0, 0x2

    aget-wide v33, v5, v0

    const/4 v0, 0x3

    aget-wide v35, v5, v0

    .line 1077
    invoke-static/range {v16 .. v16}, Landroid/app/ActivityManager;->processStateAmToProto(I)I

    move-result v0
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_2
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    .line 1073
    move v4, v10

    .end local v10    # "pid":I
    .local v4, "pid":I
    move/from16 v40, v4

    move-object v4, v11

    .end local v4    # "pid":I
    .local v40, "pid":I
    move-object v11, v6

    move-wide/from16 v53, v12

    move/from16 v13, v17

    .end local v12    # "end":J
    .end local v17    # "pendingAction":I
    .local v13, "pendingAction":I
    .local v53, "end":J
    move v12, v13

    move/from16 v57, v13

    move-object/from16 v56, v14

    move/from16 v55, v16

    .end local v13    # "pendingAction":I
    .end local v14    # "proc":Lcom/android/server/am/ProcessRecord;
    .end local v16    # "procState":I
    .local v55, "procState":I
    .local v56, "proc":Lcom/android/server/am/ProcessRecord;
    .local v57, "pendingAction":I
    move-wide/from16 v13, v23

    move/from16 v58, v15

    .end local v15    # "lastOomAdj":I
    .local v58, "lastOomAdj":I
    move-wide/from16 v15, v25

    move-wide/from16 v17, v18

    move-wide/from16 v19, v27

    move-wide/from16 v21, v29

    move-wide/from16 v23, v31

    move-wide/from16 v25, v33

    move-wide/from16 v27, v35

    move-wide/from16 v29, v49

    move/from16 v31, v3

    move-wide/from16 v32, v45

    move/from16 v34, v58

    move/from16 v35, v0

    move-wide/from16 v36, v47

    move-wide/from16 v38, v51

    :try_start_9
    invoke-static/range {v9 .. v39}, Lcom/android/internal/util/FrameworkStatsLog;->write(IILjava/lang/String;IJJJJJJJJJIJIIJJ)V
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_1
    .catchall {:try_start_9 .. :try_end_9} :catchall_2

    goto :goto_7

    .line 1093
    .end local v5    # "rssAfter":[J
    .end local v47    # "zramFreeKbBefore":J
    .end local v49    # "time":J
    .end local v51    # "zramFreeKbAfter":J
    .end local v53    # "end":J
    :catchall_2
    move-exception v0

    move-object/from16 v10, v56

    move/from16 v13, v57

    goto/16 :goto_9

    .line 1090
    :catch_1
    move-exception v0

    move-object/from16 v10, v56

    move/from16 v13, v57

    const-wide/16 v11, 0x40

    goto/16 :goto_a

    .line 1093
    .end local v40    # "pid":I
    .end local v55    # "procState":I
    .end local v56    # "proc":Lcom/android/server/am/ProcessRecord;
    .end local v57    # "pendingAction":I
    .end local v58    # "lastOomAdj":I
    .restart local v10    # "pid":I
    .restart local v14    # "proc":Lcom/android/server/am/ProcessRecord;
    .restart local v15    # "lastOomAdj":I
    .restart local v16    # "procState":I
    .restart local v17    # "pendingAction":I
    :catchall_3
    move-exception v0

    move/from16 v40, v10

    move-object v4, v11

    move/from16 v58, v15

    move/from16 v55, v16

    move-object v10, v14

    move/from16 v13, v17

    .end local v10    # "pid":I
    .end local v14    # "proc":Lcom/android/server/am/ProcessRecord;
    .end local v15    # "lastOomAdj":I
    .end local v16    # "procState":I
    .end local v17    # "pendingAction":I
    .restart local v40    # "pid":I
    .restart local v55    # "procState":I
    .restart local v56    # "proc":Lcom/android/server/am/ProcessRecord;
    .restart local v57    # "pendingAction":I
    .restart local v58    # "lastOomAdj":I
    goto/16 :goto_9

    .line 1090
    .end local v40    # "pid":I
    .end local v55    # "procState":I
    .end local v56    # "proc":Lcom/android/server/am/ProcessRecord;
    .end local v57    # "pendingAction":I
    .end local v58    # "lastOomAdj":I
    .restart local v10    # "pid":I
    .restart local v14    # "proc":Lcom/android/server/am/ProcessRecord;
    .restart local v15    # "lastOomAdj":I
    .restart local v16    # "procState":I
    .restart local v17    # "pendingAction":I
    :catch_2
    move-exception v0

    move/from16 v40, v10

    move-object v4, v11

    move/from16 v58, v15

    move/from16 v55, v16

    move-object v10, v14

    move/from16 v13, v17

    const-wide/16 v11, 0x40

    .end local v10    # "pid":I
    .end local v14    # "proc":Lcom/android/server/am/ProcessRecord;
    .end local v15    # "lastOomAdj":I
    .end local v16    # "procState":I
    .end local v17    # "pendingAction":I
    .restart local v40    # "pid":I
    .restart local v55    # "procState":I
    .restart local v56    # "proc":Lcom/android/server/am/ProcessRecord;
    .restart local v57    # "pendingAction":I
    .restart local v58    # "lastOomAdj":I
    goto/16 :goto_a

    .line 1072
    .end local v40    # "pid":I
    .end local v55    # "procState":I
    .end local v56    # "proc":Lcom/android/server/am/ProcessRecord;
    .end local v57    # "pendingAction":I
    .end local v58    # "lastOomAdj":I
    .restart local v5    # "rssAfter":[J
    .restart local v10    # "pid":I
    .restart local v12    # "end":J
    .restart local v14    # "proc":Lcom/android/server/am/ProcessRecord;
    .restart local v15    # "lastOomAdj":I
    .restart local v16    # "procState":I
    .restart local v17    # "pendingAction":I
    .restart local v47    # "zramFreeKbBefore":J
    .restart local v49    # "time":J
    .restart local v51    # "zramFreeKbAfter":J
    :cond_1e
    move/from16 v40, v10

    move-object v4, v11

    move-wide/from16 v53, v12

    move-object/from16 v56, v14

    move/from16 v58, v15

    move/from16 v55, v16

    move/from16 v57, v17

    .line 1080
    .end local v10    # "pid":I
    .end local v12    # "end":J
    .end local v14    # "proc":Lcom/android/server/am/ProcessRecord;
    .end local v15    # "lastOomAdj":I
    .end local v16    # "procState":I
    .end local v17    # "pendingAction":I
    .restart local v40    # "pid":I
    .restart local v53    # "end":J
    .restart local v55    # "procState":I
    .restart local v56    # "proc":Lcom/android/server/am/ProcessRecord;
    .restart local v57    # "pendingAction":I
    .restart local v58    # "lastOomAdj":I
    :goto_7
    :try_start_a
    iget-object v9, v4, Lcom/android/server/am/CachedAppOptimizer$MemCompactionHandler;->this$0:Lcom/android/server/am/CachedAppOptimizer;

    monitor-enter v9
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_4
    .catchall {:try_start_a .. :try_end_a} :catchall_7

    .line 1081
    move-wide/from16 v11, v53

    move-object/from16 v10, v56

    .end local v53    # "end":J
    .end local v56    # "proc":Lcom/android/server/am/ProcessRecord;
    .local v10, "proc":Lcom/android/server/am/ProcessRecord;
    .local v11, "end":J
    :try_start_b
    iput-wide v11, v10, Lcom/android/server/am/ProcessRecord;->lastCompactTime:J
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_5

    .line 1082
    move/from16 v13, v57

    .end local v57    # "pendingAction":I
    .restart local v13    # "pendingAction":I
    :try_start_c
    iput v13, v10, Lcom/android/server/am/ProcessRecord;->lastCompactAction:I

    .line 1083
    monitor-exit v9
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_4

    .line 1084
    :try_start_d
    const-string v0, "all"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1f

    const-string v0, "anon"

    .line 1085
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_20

    .line 1087
    :cond_1f
    iget-object v0, v4, Lcom/android/server/am/CachedAppOptimizer$MemCompactionHandler;->this$0:Lcom/android/server/am/CachedAppOptimizer;

    iget-object v0, v0, Lcom/android/server/am/CachedAppOptimizer;->mLastCompactionStats:Ljava/util/LinkedHashMap;

    invoke-static/range {v40 .. v40}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {v0, v9}, Ljava/util/LinkedHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1088
    iget-object v0, v4, Lcom/android/server/am/CachedAppOptimizer$MemCompactionHandler;->this$0:Lcom/android/server/am/CachedAppOptimizer;

    iget-object v0, v0, Lcom/android/server/am/CachedAppOptimizer;->mLastCompactionStats:Ljava/util/LinkedHashMap;

    invoke-static/range {v40 .. v40}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    new-instance v14, Lcom/android/server/am/CachedAppOptimizer$LastCompactionStats;

    invoke-direct {v14, v5}, Lcom/android/server/am/CachedAppOptimizer$LastCompactionStats;-><init>([J)V

    invoke-virtual {v0, v9, v14}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_d} :catch_3
    .catchall {:try_start_d .. :try_end_d} :catchall_6

    .line 1093
    .end local v5    # "rssAfter":[J
    .end local v11    # "end":J
    .end local v47    # "zramFreeKbBefore":J
    .end local v49    # "time":J
    .end local v51    # "zramFreeKbAfter":J
    :cond_20
    const-wide/16 v11, 0x40

    goto/16 :goto_b

    .line 1083
    .restart local v5    # "rssAfter":[J
    .restart local v11    # "end":J
    .restart local v47    # "zramFreeKbBefore":J
    .restart local v49    # "time":J
    .restart local v51    # "zramFreeKbAfter":J
    :catchall_4
    move-exception v0

    goto :goto_8

    .end local v13    # "pendingAction":I
    .restart local v57    # "pendingAction":I
    :catchall_5
    move-exception v0

    move/from16 v13, v57

    .end local v57    # "pendingAction":I
    .restart local v13    # "pendingAction":I
    :goto_8
    :try_start_e
    monitor-exit v9
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_4

    .end local v1    # "action":Ljava/lang/String;
    .end local v3    # "lastCompactAction":I
    .end local v6    # "name":Ljava/lang/String;
    .end local v7    # "start":J
    .end local v10    # "proc":Lcom/android/server/am/ProcessRecord;
    .end local v13    # "pendingAction":I
    .end local v40    # "pid":I
    .end local v41    # "lastCompactionStats":Lcom/android/server/am/CachedAppOptimizer$LastCompactionStats;
    .end local v42    # "rssBefore":[J
    .end local v43    # "anonRssBefore":J
    .end local v45    # "lastCompactTime":J
    .end local v55    # "procState":I
    .end local v58    # "lastOomAdj":I
    .end local p0    # "this":Lcom/android/server/am/CachedAppOptimizer$MemCompactionHandler;
    .end local p1    # "msg":Landroid/os/Message;
    :try_start_f
    throw v0
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_f} :catch_3
    .catchall {:try_start_f .. :try_end_f} :catchall_6

    .line 1093
    .end local v5    # "rssAfter":[J
    .end local v11    # "end":J
    .end local v47    # "zramFreeKbBefore":J
    .end local v49    # "time":J
    .end local v51    # "zramFreeKbAfter":J
    .restart local v1    # "action":Ljava/lang/String;
    .restart local v3    # "lastCompactAction":I
    .restart local v6    # "name":Ljava/lang/String;
    .restart local v7    # "start":J
    .restart local v10    # "proc":Lcom/android/server/am/ProcessRecord;
    .restart local v13    # "pendingAction":I
    .restart local v40    # "pid":I
    .restart local v41    # "lastCompactionStats":Lcom/android/server/am/CachedAppOptimizer$LastCompactionStats;
    .restart local v42    # "rssBefore":[J
    .restart local v43    # "anonRssBefore":J
    .restart local v45    # "lastCompactTime":J
    .restart local v55    # "procState":I
    .restart local v58    # "lastOomAdj":I
    .restart local p0    # "this":Lcom/android/server/am/CachedAppOptimizer$MemCompactionHandler;
    .restart local p1    # "msg":Landroid/os/Message;
    :catchall_6
    move-exception v0

    goto/16 :goto_9

    .line 1090
    :catch_3
    move-exception v0

    const-wide/16 v11, 0x40

    goto/16 :goto_a

    .line 1093
    .end local v10    # "proc":Lcom/android/server/am/ProcessRecord;
    .end local v13    # "pendingAction":I
    .restart local v56    # "proc":Lcom/android/server/am/ProcessRecord;
    .restart local v57    # "pendingAction":I
    :catchall_7
    move-exception v0

    move-object/from16 v10, v56

    move/from16 v13, v57

    .end local v56    # "proc":Lcom/android/server/am/ProcessRecord;
    .end local v57    # "pendingAction":I
    .restart local v10    # "proc":Lcom/android/server/am/ProcessRecord;
    .restart local v13    # "pendingAction":I
    goto/16 :goto_9

    .line 1090
    .end local v10    # "proc":Lcom/android/server/am/ProcessRecord;
    .end local v13    # "pendingAction":I
    .restart local v56    # "proc":Lcom/android/server/am/ProcessRecord;
    .restart local v57    # "pendingAction":I
    :catch_4
    move-exception v0

    move-object/from16 v10, v56

    move/from16 v13, v57

    const-wide/16 v11, 0x40

    .end local v56    # "proc":Lcom/android/server/am/ProcessRecord;
    .end local v57    # "pendingAction":I
    .restart local v10    # "proc":Lcom/android/server/am/ProcessRecord;
    .restart local v13    # "pendingAction":I
    goto/16 :goto_a

    .line 1093
    .end local v13    # "pendingAction":I
    .end local v40    # "pid":I
    .end local v55    # "procState":I
    .end local v58    # "lastOomAdj":I
    .local v10, "pid":I
    .restart local v14    # "proc":Lcom/android/server/am/ProcessRecord;
    .restart local v15    # "lastOomAdj":I
    .restart local v16    # "procState":I
    .restart local v17    # "pendingAction":I
    :catchall_8
    move-exception v0

    move/from16 v40, v10

    move-object v4, v11

    move-object v10, v14

    move/from16 v58, v15

    move/from16 v55, v16

    move/from16 v13, v17

    .end local v14    # "proc":Lcom/android/server/am/ProcessRecord;
    .end local v15    # "lastOomAdj":I
    .end local v16    # "procState":I
    .end local v17    # "pendingAction":I
    .local v10, "proc":Lcom/android/server/am/ProcessRecord;
    .restart local v13    # "pendingAction":I
    .restart local v40    # "pid":I
    .restart local v55    # "procState":I
    .restart local v58    # "lastOomAdj":I
    goto :goto_9

    .line 1090
    .end local v13    # "pendingAction":I
    .end local v40    # "pid":I
    .end local v55    # "procState":I
    .end local v58    # "lastOomAdj":I
    .local v10, "pid":I
    .restart local v14    # "proc":Lcom/android/server/am/ProcessRecord;
    .restart local v15    # "lastOomAdj":I
    .restart local v16    # "procState":I
    .restart local v17    # "pendingAction":I
    :catch_5
    move-exception v0

    move/from16 v40, v10

    move-object v4, v11

    move-object v10, v14

    move/from16 v58, v15

    move/from16 v55, v16

    move/from16 v13, v17

    const-wide/16 v11, 0x40

    .end local v14    # "proc":Lcom/android/server/am/ProcessRecord;
    .end local v15    # "lastOomAdj":I
    .end local v16    # "procState":I
    .end local v17    # "pendingAction":I
    .local v10, "proc":Lcom/android/server/am/ProcessRecord;
    .restart local v13    # "pendingAction":I
    .restart local v40    # "pid":I
    .restart local v55    # "procState":I
    .restart local v58    # "lastOomAdj":I
    goto :goto_a

    .line 1093
    .end local v40    # "pid":I
    .end local v55    # "procState":I
    .end local v58    # "lastOomAdj":I
    .local v10, "pid":I
    .local v12, "pendingAction":I
    .local v13, "procState":I
    .restart local v14    # "proc":Lcom/android/server/am/ProcessRecord;
    .restart local v15    # "lastOomAdj":I
    :catchall_9
    move-exception v0

    move/from16 v40, v10

    move-object v4, v11

    move/from16 v55, v13

    move-object v10, v14

    move/from16 v58, v15

    move v13, v12

    .end local v12    # "pendingAction":I
    .end local v14    # "proc":Lcom/android/server/am/ProcessRecord;
    .end local v15    # "lastOomAdj":I
    .local v10, "proc":Lcom/android/server/am/ProcessRecord;
    .local v13, "pendingAction":I
    .restart local v40    # "pid":I
    .restart local v55    # "procState":I
    .restart local v58    # "lastOomAdj":I
    goto :goto_9

    .line 1090
    .end local v40    # "pid":I
    .end local v55    # "procState":I
    .end local v58    # "lastOomAdj":I
    .local v10, "pid":I
    .restart local v12    # "pendingAction":I
    .local v13, "procState":I
    .restart local v14    # "proc":Lcom/android/server/am/ProcessRecord;
    .restart local v15    # "lastOomAdj":I
    :catch_6
    move-exception v0

    move/from16 v40, v10

    move-object v4, v11

    move/from16 v55, v13

    move-object v10, v14

    move/from16 v58, v15

    move v13, v12

    const-wide/16 v11, 0x40

    .end local v12    # "pendingAction":I
    .end local v14    # "proc":Lcom/android/server/am/ProcessRecord;
    .end local v15    # "lastOomAdj":I
    .local v10, "proc":Lcom/android/server/am/ProcessRecord;
    .local v13, "pendingAction":I
    .restart local v40    # "pid":I
    .restart local v55    # "procState":I
    .restart local v58    # "lastOomAdj":I
    goto :goto_a

    .line 1093
    .end local v6    # "name":Ljava/lang/String;
    .end local v55    # "procState":I
    .end local v58    # "lastOomAdj":I
    .local v10, "pid":I
    .restart local v12    # "pendingAction":I
    .local v13, "procState":I
    .restart local v14    # "proc":Lcom/android/server/am/ProcessRecord;
    .restart local v15    # "lastOomAdj":I
    .local v40, "name":Ljava/lang/String;
    :catchall_a
    move-exception v0

    move-object v4, v11

    move/from16 v55, v13

    move/from16 v58, v15

    move-object/from16 v6, v40

    move/from16 v40, v10

    move v13, v12

    move-object v10, v14

    .end local v12    # "pendingAction":I
    .end local v14    # "proc":Lcom/android/server/am/ProcessRecord;
    .end local v15    # "lastOomAdj":I
    .restart local v6    # "name":Ljava/lang/String;
    .local v10, "proc":Lcom/android/server/am/ProcessRecord;
    .local v13, "pendingAction":I
    .local v40, "pid":I
    .restart local v55    # "procState":I
    .restart local v58    # "lastOomAdj":I
    :goto_9
    const-wide/16 v11, 0x40

    invoke-static {v11, v12}, Landroid/os/Trace;->traceEnd(J)V

    .line 1094
    throw v0

    .line 1090
    .end local v6    # "name":Ljava/lang/String;
    .end local v55    # "procState":I
    .end local v58    # "lastOomAdj":I
    .local v10, "pid":I
    .restart local v12    # "pendingAction":I
    .local v13, "procState":I
    .restart local v14    # "proc":Lcom/android/server/am/ProcessRecord;
    .restart local v15    # "lastOomAdj":I
    .local v40, "name":Ljava/lang/String;
    :catch_7
    move-exception v0

    move-object v4, v11

    move/from16 v55, v13

    move/from16 v58, v15

    move-object/from16 v6, v40

    move/from16 v40, v10

    move v13, v12

    move-object v10, v14

    const-wide/16 v11, 0x40

    .line 1093
    .end local v12    # "pendingAction":I
    .end local v14    # "proc":Lcom/android/server/am/ProcessRecord;
    .end local v15    # "lastOomAdj":I
    .restart local v6    # "name":Ljava/lang/String;
    .local v10, "proc":Lcom/android/server/am/ProcessRecord;
    .local v13, "pendingAction":I
    .local v40, "pid":I
    .restart local v55    # "procState":I
    .restart local v58    # "lastOomAdj":I
    :goto_a
    nop

    :goto_b
    invoke-static {v11, v12}, Landroid/os/Trace;->traceEnd(J)V

    .line 1094
    nop

    .line 1095
    nop

    .line 1104
    .end local v1    # "action":Ljava/lang/String;
    .end local v3    # "lastCompactAction":I
    .end local v6    # "name":Ljava/lang/String;
    .end local v7    # "start":J
    .end local v10    # "proc":Lcom/android/server/am/ProcessRecord;
    .end local v13    # "pendingAction":I
    .end local v40    # "pid":I
    .end local v41    # "lastCompactionStats":Lcom/android/server/am/CachedAppOptimizer$LastCompactionStats;
    .end local v42    # "rssBefore":[J
    .end local v43    # "anonRssBefore":J
    .end local v45    # "lastCompactTime":J
    .end local v55    # "procState":I
    .end local v58    # "lastOomAdj":I
    :goto_c
    return-void

    .line 905
    .restart local v7    # "start":J
    .local v13, "procState":I
    .restart local v15    # "lastOomAdj":I
    :catchall_b
    move-exception v0

    move-object v4, v1

    move/from16 v55, v13

    move/from16 v58, v15

    .end local v13    # "procState":I
    .end local v15    # "lastOomAdj":I
    .restart local v55    # "procState":I
    .restart local v58    # "lastOomAdj":I
    :goto_d
    :try_start_10
    monitor-exit v9
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_c

    throw v0

    :catchall_c
    move-exception v0

    goto :goto_d
.end method
