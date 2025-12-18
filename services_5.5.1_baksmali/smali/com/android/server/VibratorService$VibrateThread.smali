.class Lcom/android/server/VibratorService$VibrateThread;
.super Ljava/lang/Thread;
.source "VibratorService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/VibratorService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "VibrateThread"
.end annotation


# instance fields
.field private final mAttrs:Landroid/os/VibrationAttributes;

.field private mForceStop:Z

.field private final mUid:I

.field private final mWaveform:Landroid/os/VibrationEffect$Waveform;

.field final synthetic this$0:Lcom/android/server/VibratorService;


# direct methods
.method constructor <init>(Lcom/android/server/VibratorService;Landroid/os/VibrationEffect$Waveform;ILandroid/os/VibrationAttributes;)V
    .locals 1
    .param p2, "waveform"    # Landroid/os/VibrationEffect$Waveform;
    .param p3, "uid"    # I
    .param p4, "attrs"    # Landroid/os/VibrationAttributes;

    .line 1584
    iput-object p1, p0, Lcom/android/server/VibratorService$VibrateThread;->this$0:Lcom/android/server/VibratorService;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    .line 1585
    iput-object p2, p0, Lcom/android/server/VibratorService$VibrateThread;->mWaveform:Landroid/os/VibrationEffect$Waveform;

    .line 1586
    iput p3, p0, Lcom/android/server/VibratorService$VibrateThread;->mUid:I

    .line 1587
    iput-object p4, p0, Lcom/android/server/VibratorService$VibrateThread;->mAttrs:Landroid/os/VibrationAttributes;

    .line 1588
    invoke-static {p1}, Lcom/android/server/VibratorService;->access$1100(Lcom/android/server/VibratorService;)Landroid/os/WorkSource;

    move-result-object v0

    invoke-virtual {v0, p3}, Landroid/os/WorkSource;->set(I)V

    .line 1589
    invoke-static {p1}, Lcom/android/server/VibratorService;->access$1200(Lcom/android/server/VibratorService;)Landroid/os/PowerManager$WakeLock;

    move-result-object v0

    invoke-static {p1}, Lcom/android/server/VibratorService;->access$1100(Lcom/android/server/VibratorService;)Landroid/os/WorkSource;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/os/PowerManager$WakeLock;->setWorkSource(Landroid/os/WorkSource;)V

    .line 1590
    return-void
.end method

.method private delayLocked(J)J
    .locals 10
    .param p1, "duration"    # J

    .line 1593
    const-wide/32 v0, 0x800000

    const-string v2, "delayLocked"

    invoke-static {v0, v1, v2}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    .line 1595
    move-wide v2, p1

    .line 1596
    .local v2, "durationRemaining":J
    const-wide/16 v4, 0x0

    cmp-long v6, p1, v4

    if-lez v6, :cond_2

    .line 1597
    :try_start_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v6
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    add-long/2addr v6, p1

    .line 1600
    .local v6, "bedtime":J
    :cond_0
    :try_start_1
    invoke-virtual {p0, v2, v3}, Ljava/lang/Object;->wait(J)V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1602
    :goto_0
    goto :goto_1

    :catch_0
    move-exception v8

    goto :goto_0

    .line 1603
    :goto_1
    :try_start_2
    iget-boolean v8, p0, Lcom/android/server/VibratorService$VibrateThread;->mForceStop:Z

    if-eqz v8, :cond_1

    .line 1604
    goto :goto_2

    .line 1606
    :cond_1
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v8
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    sub-long v2, v6, v8

    .line 1607
    cmp-long v8, v2, v4

    if-gtz v8, :cond_0

    .line 1608
    :goto_2
    sub-long v4, p1, v2

    .line 1612
    invoke-static {v0, v1}, Landroid/os/Trace;->traceEnd(J)V

    .line 1608
    return-wide v4

    .line 1612
    .end local v2    # "durationRemaining":J
    .end local v6    # "bedtime":J
    :catchall_0
    move-exception v2

    invoke-static {v0, v1}, Landroid/os/Trace;->traceEnd(J)V

    .line 1613
    throw v2

    .line 1610
    .restart local v2    # "durationRemaining":J
    :cond_2
    nop

    .line 1612
    invoke-static {v0, v1}, Landroid/os/Trace;->traceEnd(J)V

    .line 1610
    return-wide v4
.end method

.method private getTotalOnDuration([J[III)J
    .locals 6
    .param p1, "timings"    # [J
    .param p2, "amplitudes"    # [I
    .param p3, "startIndex"    # I
    .param p4, "repeatIndex"    # I

    .line 1698
    move v0, p3

    .line 1699
    .local v0, "i":I
    const-wide/16 v1, 0x0

    .line 1700
    .local v1, "timing":J
    :cond_0
    aget v3, p2, v0

    if-eqz v3, :cond_3

    .line 1701
    add-int/lit8 v3, v0, 0x1

    .end local v0    # "i":I
    .local v3, "i":I
    aget-wide v4, p1, v0

    add-long/2addr v1, v4

    .line 1702
    array-length v0, p1

    if-lt v3, v0, :cond_2

    .line 1703
    if-ltz p4, :cond_1

    .line 1704
    move v0, p4

    .line 1706
    .end local v3    # "i":I
    .restart local v0    # "i":I
    const/4 p4, -0x1

    goto :goto_0

    .line 1703
    .end local v0    # "i":I
    .restart local v3    # "i":I
    :cond_1
    move v0, v3

    goto :goto_1

    .line 1702
    :cond_2
    move v0, v3

    .line 1711
    .end local v3    # "i":I
    .restart local v0    # "i":I
    :goto_0
    if-ne v0, p3, :cond_0

    .line 1712
    const-wide/16 v3, 0x3e8

    return-wide v3

    .line 1715
    :cond_3
    :goto_1
    return-wide v1
.end method


# virtual methods
.method public cancel()V
    .locals 2

    .line 1686
    monitor-enter p0

    .line 1687
    :try_start_0
    iget-object v0, p0, Lcom/android/server/VibratorService$VibrateThread;->this$0:Lcom/android/server/VibratorService;

    invoke-static {v0}, Lcom/android/server/VibratorService;->access$1500(Lcom/android/server/VibratorService;)Lcom/android/server/VibratorService$VibrateThread;

    move-result-object v0

    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/android/server/VibratorService$VibrateThread;->mForceStop:Z

    .line 1688
    iget-object v0, p0, Lcom/android/server/VibratorService$VibrateThread;->this$0:Lcom/android/server/VibratorService;

    invoke-static {v0}, Lcom/android/server/VibratorService;->access$1500(Lcom/android/server/VibratorService;)Lcom/android/server/VibratorService$VibrateThread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->notify()V

    .line 1689
    monitor-exit p0

    .line 1690
    return-void

    .line 1689
    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public playWaveform()Z
    .locals 18

    .line 1635
    move-object/from16 v1, p0

    const-wide/32 v2, 0x800000

    const-string/jumbo v0, "playWaveform"

    invoke-static {v2, v3, v0}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    .line 1637
    :try_start_0
    monitor-enter p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 1638
    :try_start_1
    iget-object v0, v1, Lcom/android/server/VibratorService$VibrateThread;->mWaveform:Landroid/os/VibrationEffect$Waveform;

    invoke-virtual {v0}, Landroid/os/VibrationEffect$Waveform;->getTimings()[J

    move-result-object v0

    .line 1639
    .local v0, "timings":[J
    iget-object v4, v1, Lcom/android/server/VibratorService$VibrateThread;->mWaveform:Landroid/os/VibrationEffect$Waveform;

    invoke-virtual {v4}, Landroid/os/VibrationEffect$Waveform;->getAmplitudes()[I

    move-result-object v4

    .line 1640
    .local v4, "amplitudes":[I
    array-length v5, v0

    .line 1641
    .local v5, "len":I
    iget-object v6, v1, Lcom/android/server/VibratorService$VibrateThread;->mWaveform:Landroid/os/VibrationEffect$Waveform;

    invoke-virtual {v6}, Landroid/os/VibrationEffect$Waveform;->getRepeatIndex()I

    move-result v6

    .line 1643
    .local v6, "repeat":I
    const/4 v7, 0x0

    .line 1644
    .local v7, "index":I
    const-wide/16 v8, 0x0

    .line 1645
    .local v8, "onDuration":J
    :goto_0
    iget-boolean v10, v1, Lcom/android/server/VibratorService$VibrateThread;->mForceStop:Z

    if-nez v10, :cond_6

    .line 1646
    if-ge v7, v5, :cond_4

    .line 1647
    aget v10, v4, v7

    .line 1648
    .local v10, "amplitude":I
    add-int/lit8 v17, v7, 0x1

    .end local v7    # "index":I
    .local v17, "index":I
    aget-wide v11, v0, v7

    move-wide v14, v11

    .line 1649
    .local v14, "duration":J
    const-wide/16 v11, 0x0

    cmp-long v7, v14, v11

    if-gtz v7, :cond_0

    .line 1650
    move/from16 v7, v17

    goto :goto_0

    .line 1652
    :cond_0
    if-eqz v10, :cond_2

    .line 1653
    cmp-long v7, v8, v11

    if-gtz v7, :cond_1

    .line 1660
    add-int/lit8 v7, v17, -0x1

    invoke-direct {v1, v0, v4, v7, v6}, Lcom/android/server/VibratorService$VibrateThread;->getTotalOnDuration([J[III)J

    move-result-wide v12

    .line 1662
    .end local v8    # "onDuration":J
    .local v12, "onDuration":J
    iget-object v11, v1, Lcom/android/server/VibratorService$VibrateThread;->this$0:Lcom/android/server/VibratorService;

    iget v7, v1, Lcom/android/server/VibratorService$VibrateThread;->mUid:I

    iget-object v8, v1, Lcom/android/server/VibratorService$VibrateThread;->mAttrs:Landroid/os/VibrationAttributes;

    move-wide v2, v14

    .end local v14    # "duration":J
    .local v2, "duration":J
    move v14, v10

    move v15, v7

    move-object/from16 v16, v8

    invoke-static/range {v11 .. v16}, Lcom/android/server/VibratorService;->access$1300(Lcom/android/server/VibratorService;JIILandroid/os/VibrationAttributes;)V

    move-wide v8, v12

    goto :goto_1

    .line 1664
    .end local v2    # "duration":J
    .end local v12    # "onDuration":J
    .restart local v8    # "onDuration":J
    .restart local v14    # "duration":J
    :cond_1
    move-wide v2, v14

    .end local v14    # "duration":J
    .restart local v2    # "duration":J
    iget-object v7, v1, Lcom/android/server/VibratorService$VibrateThread;->this$0:Lcom/android/server/VibratorService;

    invoke-static {v7, v10}, Lcom/android/server/VibratorService;->access$1400(Lcom/android/server/VibratorService;I)V

    goto :goto_1

    .line 1652
    .end local v2    # "duration":J
    .restart local v14    # "duration":J
    :cond_2
    move-wide v2, v14

    .line 1668
    .end local v14    # "duration":J
    .restart local v2    # "duration":J
    :goto_1
    invoke-direct {v1, v2, v3}, Lcom/android/server/VibratorService$VibrateThread;->delayLocked(J)J

    move-result-wide v11

    .line 1669
    .local v11, "waitTime":J
    if-eqz v10, :cond_3

    .line 1670
    sub-long/2addr v8, v11

    .line 1672
    .end local v2    # "duration":J
    .end local v10    # "amplitude":I
    .end local v11    # "waitTime":J
    :cond_3
    move/from16 v7, v17

    const-wide/32 v2, 0x800000

    goto :goto_0

    .end local v17    # "index":I
    .restart local v7    # "index":I
    :cond_4
    if-gez v6, :cond_5

    .line 1673
    goto :goto_2

    .line 1675
    :cond_5
    move v7, v6

    const-wide/32 v2, 0x800000

    goto :goto_0

    .line 1678
    :cond_6
    :goto_2
    iget-boolean v2, v1, Lcom/android/server/VibratorService$VibrateThread;->mForceStop:Z

    if-nez v2, :cond_7

    const/4 v2, 0x1

    goto :goto_3

    :cond_7
    const/4 v2, 0x0

    :goto_3
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1681
    const-wide/32 v10, 0x800000

    invoke-static {v10, v11}, Landroid/os/Trace;->traceEnd(J)V

    .line 1678
    return v2

    .line 1679
    .end local v0    # "timings":[J
    .end local v4    # "amplitudes":[I
    .end local v5    # "len":I
    .end local v6    # "repeat":I
    .end local v7    # "index":I
    .end local v8    # "onDuration":J
    :catchall_0
    move-exception v0

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .end local p0    # "this":Lcom/android/server/VibratorService$VibrateThread;
    :try_start_3
    throw v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 1681
    .restart local p0    # "this":Lcom/android/server/VibratorService$VibrateThread;
    :catchall_1
    move-exception v0

    const-wide/32 v2, 0x800000

    invoke-static {v2, v3}, Landroid/os/Trace;->traceEnd(J)V

    .line 1682
    throw v0
.end method

.method public run()V
    .locals 2

    .line 1617
    const/4 v0, -0x8

    invoke-static {v0}, Landroid/os/Process;->setThreadPriority(I)V

    .line 1618
    iget-object v0, p0, Lcom/android/server/VibratorService$VibrateThread;->this$0:Lcom/android/server/VibratorService;

    invoke-static {v0}, Lcom/android/server/VibratorService;->access$1200(Lcom/android/server/VibratorService;)Landroid/os/PowerManager$WakeLock;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->acquire()V

    .line 1620
    :try_start_0
    invoke-virtual {p0}, Lcom/android/server/VibratorService$VibrateThread;->playWaveform()Z

    move-result v0

    .line 1621
    .local v0, "finished":Z
    if-eqz v0, :cond_0

    .line 1622
    iget-object v1, p0, Lcom/android/server/VibratorService$VibrateThread;->this$0:Lcom/android/server/VibratorService;

    invoke-virtual {v1}, Lcom/android/server/VibratorService;->onVibrationFinished()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1625
    .end local v0    # "finished":Z
    :cond_0
    iget-object v0, p0, Lcom/android/server/VibratorService$VibrateThread;->this$0:Lcom/android/server/VibratorService;

    invoke-static {v0}, Lcom/android/server/VibratorService;->access$1200(Lcom/android/server/VibratorService;)Landroid/os/PowerManager$WakeLock;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->release()V

    .line 1626
    nop

    .line 1627
    return-void

    .line 1625
    :catchall_0
    move-exception v0

    iget-object v1, p0, Lcom/android/server/VibratorService$VibrateThread;->this$0:Lcom/android/server/VibratorService;

    invoke-static {v1}, Lcom/android/server/VibratorService;->access$1200(Lcom/android/server/VibratorService;)Landroid/os/PowerManager$WakeLock;

    move-result-object v1

    invoke-virtual {v1}, Landroid/os/PowerManager$WakeLock;->release()V

    .line 1626
    throw v0
.end method
