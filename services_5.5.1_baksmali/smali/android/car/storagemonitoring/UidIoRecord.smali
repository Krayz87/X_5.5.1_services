.class public final Landroid/car/storagemonitoring/UidIoRecord;
.super Ljava/lang/Object;
.source "UidIoRecord.java"


# annotations
.annotation runtime Landroid/annotation/SystemApi;
.end annotation


# instance fields
.field public final background_fsync:J

.field public final background_rchar:J

.field public final background_read_bytes:J

.field public final background_wchar:J

.field public final background_write_bytes:J

.field public final foreground_fsync:J

.field public final foreground_rchar:J

.field public final foreground_read_bytes:J

.field public final foreground_wchar:J

.field public final foreground_write_bytes:J

.field public final uid:I


# direct methods
.method public constructor <init>(IJJJJJJJJJJ)V
    .locals 16
    .param p1, "uid"    # I
    .param p2, "foreground_rchar"    # J
    .param p4, "foreground_wchar"    # J
    .param p6, "foreground_read_bytes"    # J
    .param p8, "foreground_write_bytes"    # J
    .param p10, "foreground_fsync"    # J
    .param p12, "background_rchar"    # J
    .param p14, "background_wchar"    # J
    .param p16, "background_read_bytes"    # J
    .param p18, "background_write_bytes"    # J
    .param p20, "background_fsync"    # J

    .line 52
    move-object/from16 v0, p0

    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    .line 53
    move/from16 v1, p1

    iput v1, v0, Landroid/car/storagemonitoring/UidIoRecord;->uid:I

    .line 55
    move-wide/from16 v2, p2

    iput-wide v2, v0, Landroid/car/storagemonitoring/UidIoRecord;->foreground_rchar:J

    .line 56
    move-wide/from16 v4, p4

    iput-wide v4, v0, Landroid/car/storagemonitoring/UidIoRecord;->foreground_wchar:J

    .line 57
    move-wide/from16 v6, p6

    iput-wide v6, v0, Landroid/car/storagemonitoring/UidIoRecord;->foreground_read_bytes:J

    .line 58
    move-wide/from16 v8, p8

    iput-wide v8, v0, Landroid/car/storagemonitoring/UidIoRecord;->foreground_write_bytes:J

    .line 59
    move-wide/from16 v10, p10

    iput-wide v10, v0, Landroid/car/storagemonitoring/UidIoRecord;->foreground_fsync:J

    .line 61
    move-wide/from16 v12, p12

    iput-wide v12, v0, Landroid/car/storagemonitoring/UidIoRecord;->background_rchar:J

    .line 62
    move-wide/from16 v14, p14

    iput-wide v14, v0, Landroid/car/storagemonitoring/UidIoRecord;->background_wchar:J

    .line 63
    move-wide/from16 v1, p16

    iput-wide v1, v0, Landroid/car/storagemonitoring/UidIoRecord;->background_read_bytes:J

    .line 64
    move-wide/from16 v1, p18

    iput-wide v1, v0, Landroid/car/storagemonitoring/UidIoRecord;->background_write_bytes:J

    .line 65
    move-wide/from16 v1, p20

    iput-wide v1, v0, Landroid/car/storagemonitoring/UidIoRecord;->background_fsync:J

    .line 66
    return-void
.end method


# virtual methods
.method public delta(Landroid/car/storagemonitoring/IoStatsEntry;)Landroid/car/storagemonitoring/UidIoRecord;
    .locals 29
    .param p1, "other"    # Landroid/car/storagemonitoring/IoStatsEntry;

    .line 70
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget v2, v0, Landroid/car/storagemonitoring/UidIoRecord;->uid:I

    iget v3, v1, Landroid/car/storagemonitoring/IoStatsEntry;->uid:I

    if-ne v2, v3, :cond_0

    .line 74
    new-instance v2, Landroid/car/storagemonitoring/UidIoRecord;

    move-object v4, v2

    iget v5, v0, Landroid/car/storagemonitoring/UidIoRecord;->uid:I

    iget-wide v6, v0, Landroid/car/storagemonitoring/UidIoRecord;->foreground_rchar:J

    iget-object v3, v1, Landroid/car/storagemonitoring/IoStatsEntry;->foreground:Landroid/car/storagemonitoring/IoStatsEntry$Metrics;

    iget-wide v8, v3, Landroid/car/storagemonitoring/IoStatsEntry$Metrics;->bytesRead:J

    sub-long/2addr v6, v8

    iget-wide v8, v0, Landroid/car/storagemonitoring/UidIoRecord;->foreground_wchar:J

    iget-object v3, v1, Landroid/car/storagemonitoring/IoStatsEntry;->foreground:Landroid/car/storagemonitoring/IoStatsEntry$Metrics;

    iget-wide v10, v3, Landroid/car/storagemonitoring/IoStatsEntry$Metrics;->bytesWritten:J

    sub-long/2addr v8, v10

    iget-wide v10, v0, Landroid/car/storagemonitoring/UidIoRecord;->foreground_read_bytes:J

    iget-object v3, v1, Landroid/car/storagemonitoring/IoStatsEntry;->foreground:Landroid/car/storagemonitoring/IoStatsEntry$Metrics;

    iget-wide v12, v3, Landroid/car/storagemonitoring/IoStatsEntry$Metrics;->bytesReadFromStorage:J

    sub-long/2addr v10, v12

    iget-wide v12, v0, Landroid/car/storagemonitoring/UidIoRecord;->foreground_write_bytes:J

    iget-object v3, v1, Landroid/car/storagemonitoring/IoStatsEntry;->foreground:Landroid/car/storagemonitoring/IoStatsEntry$Metrics;

    iget-wide v14, v3, Landroid/car/storagemonitoring/IoStatsEntry$Metrics;->bytesWrittenToStorage:J

    sub-long/2addr v12, v14

    iget-wide v14, v0, Landroid/car/storagemonitoring/UidIoRecord;->foreground_fsync:J

    iget-object v3, v1, Landroid/car/storagemonitoring/IoStatsEntry;->foreground:Landroid/car/storagemonitoring/IoStatsEntry$Metrics;

    move-object/from16 v26, v2

    iget-wide v2, v3, Landroid/car/storagemonitoring/IoStatsEntry$Metrics;->fsyncCalls:J

    sub-long/2addr v14, v2

    iget-wide v2, v0, Landroid/car/storagemonitoring/UidIoRecord;->background_rchar:J

    move-object/from16 v27, v4

    iget-object v4, v1, Landroid/car/storagemonitoring/IoStatsEntry;->background:Landroid/car/storagemonitoring/IoStatsEntry$Metrics;

    move/from16 v28, v5

    iget-wide v4, v4, Landroid/car/storagemonitoring/IoStatsEntry$Metrics;->bytesRead:J

    sub-long v16, v2, v4

    iget-wide v2, v0, Landroid/car/storagemonitoring/UidIoRecord;->background_wchar:J

    iget-object v4, v1, Landroid/car/storagemonitoring/IoStatsEntry;->background:Landroid/car/storagemonitoring/IoStatsEntry$Metrics;

    iget-wide v4, v4, Landroid/car/storagemonitoring/IoStatsEntry$Metrics;->bytesWritten:J

    sub-long v18, v2, v4

    iget-wide v2, v0, Landroid/car/storagemonitoring/UidIoRecord;->background_read_bytes:J

    iget-object v4, v1, Landroid/car/storagemonitoring/IoStatsEntry;->background:Landroid/car/storagemonitoring/IoStatsEntry$Metrics;

    iget-wide v4, v4, Landroid/car/storagemonitoring/IoStatsEntry$Metrics;->bytesReadFromStorage:J

    sub-long v20, v2, v4

    iget-wide v2, v0, Landroid/car/storagemonitoring/UidIoRecord;->background_write_bytes:J

    iget-object v4, v1, Landroid/car/storagemonitoring/IoStatsEntry;->background:Landroid/car/storagemonitoring/IoStatsEntry$Metrics;

    iget-wide v4, v4, Landroid/car/storagemonitoring/IoStatsEntry$Metrics;->bytesWrittenToStorage:J

    sub-long v22, v2, v4

    iget-wide v2, v0, Landroid/car/storagemonitoring/UidIoRecord;->background_fsync:J

    iget-object v4, v1, Landroid/car/storagemonitoring/IoStatsEntry;->background:Landroid/car/storagemonitoring/IoStatsEntry$Metrics;

    iget-wide v4, v4, Landroid/car/storagemonitoring/IoStatsEntry$Metrics;->fsyncCalls:J

    sub-long v24, v2, v4

    move-object/from16 v4, v27

    move/from16 v5, v28

    invoke-direct/range {v4 .. v25}, Landroid/car/storagemonitoring/UidIoRecord;-><init>(IJJJJJJJJJJ)V

    return-object v26

    .line 71
    :cond_0
    new-instance v2, Ljava/lang/IllegalArgumentException;

    const-string v3, "cannot calculate delta between different user IDs"

    invoke-direct {v2, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method public delta(Landroid/car/storagemonitoring/UidIoRecord;)Landroid/car/storagemonitoring/UidIoRecord;
    .locals 29
    .param p1, "other"    # Landroid/car/storagemonitoring/UidIoRecord;

    .line 89
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget v3, v0, Landroid/car/storagemonitoring/UidIoRecord;->uid:I

    iget v2, v1, Landroid/car/storagemonitoring/UidIoRecord;->uid:I

    if-ne v3, v2, :cond_0

    .line 93
    new-instance v24, Landroid/car/storagemonitoring/UidIoRecord;

    move-object/from16 v2, v24

    iget-wide v4, v0, Landroid/car/storagemonitoring/UidIoRecord;->foreground_rchar:J

    iget-wide v6, v1, Landroid/car/storagemonitoring/UidIoRecord;->foreground_rchar:J

    sub-long/2addr v4, v6

    iget-wide v6, v0, Landroid/car/storagemonitoring/UidIoRecord;->foreground_wchar:J

    iget-wide v8, v1, Landroid/car/storagemonitoring/UidIoRecord;->foreground_wchar:J

    sub-long/2addr v6, v8

    iget-wide v8, v0, Landroid/car/storagemonitoring/UidIoRecord;->foreground_read_bytes:J

    iget-wide v10, v1, Landroid/car/storagemonitoring/UidIoRecord;->foreground_read_bytes:J

    sub-long/2addr v8, v10

    iget-wide v10, v0, Landroid/car/storagemonitoring/UidIoRecord;->foreground_write_bytes:J

    iget-wide v12, v1, Landroid/car/storagemonitoring/UidIoRecord;->foreground_write_bytes:J

    sub-long/2addr v10, v12

    iget-wide v12, v0, Landroid/car/storagemonitoring/UidIoRecord;->foreground_fsync:J

    iget-wide v14, v1, Landroid/car/storagemonitoring/UidIoRecord;->foreground_fsync:J

    sub-long/2addr v12, v14

    iget-wide v14, v0, Landroid/car/storagemonitoring/UidIoRecord;->background_rchar:J

    move-wide/from16 v25, v4

    iget-wide v4, v1, Landroid/car/storagemonitoring/UidIoRecord;->background_rchar:J

    sub-long/2addr v14, v4

    iget-wide v4, v0, Landroid/car/storagemonitoring/UidIoRecord;->background_wchar:J

    move-wide/from16 v27, v6

    iget-wide v6, v1, Landroid/car/storagemonitoring/UidIoRecord;->background_wchar:J

    sub-long v16, v4, v6

    iget-wide v4, v0, Landroid/car/storagemonitoring/UidIoRecord;->background_read_bytes:J

    iget-wide v6, v1, Landroid/car/storagemonitoring/UidIoRecord;->background_read_bytes:J

    sub-long v18, v4, v6

    iget-wide v4, v0, Landroid/car/storagemonitoring/UidIoRecord;->background_write_bytes:J

    iget-wide v6, v1, Landroid/car/storagemonitoring/UidIoRecord;->background_write_bytes:J

    sub-long v20, v4, v6

    iget-wide v4, v0, Landroid/car/storagemonitoring/UidIoRecord;->background_fsync:J

    iget-wide v6, v1, Landroid/car/storagemonitoring/UidIoRecord;->background_fsync:J

    sub-long v22, v4, v6

    move-wide/from16 v4, v25

    move-wide/from16 v6, v27

    invoke-direct/range {v2 .. v23}, Landroid/car/storagemonitoring/UidIoRecord;-><init>(IJJJJJJJJJJ)V

    return-object v24

    .line 90
    :cond_0
    new-instance v2, Ljava/lang/IllegalArgumentException;

    const-string v3, "cannot calculate delta between different user IDs"

    invoke-direct {v2, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2
.end method
