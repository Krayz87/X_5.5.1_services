.class public final Landroid/car/storagemonitoring/IoStats;
.super Ljava/lang/Object;
.source "IoStats.java"

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation runtime Landroid/annotation/SystemApi;
.end annotation


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Landroid/car/storagemonitoring/IoStats;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final mStats:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/car/storagemonitoring/IoStatsEntry;",
            ">;"
        }
    .end annotation
.end field

.field private final mUptimeTimestamp:J


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 41
    new-instance v0, Landroid/car/storagemonitoring/IoStats$1;

    invoke-direct {v0}, Landroid/car/storagemonitoring/IoStats$1;-><init>()V

    sput-object v0, Landroid/car/storagemonitoring/IoStats;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>(Landroid/os/Parcel;)V
    .locals 2
    .param p1, "in"    # Landroid/os/Parcel;

    .line 61
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 62
    sget-object v0, Landroid/car/storagemonitoring/IoStatsEntry;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->createTypedArrayList(Landroid/os/Parcelable$Creator;)Ljava/util/ArrayList;

    move-result-object v0

    iput-object v0, p0, Landroid/car/storagemonitoring/IoStats;->mStats:Ljava/util/List;

    .line 63
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v0

    iput-wide v0, p0, Landroid/car/storagemonitoring/IoStats;->mUptimeTimestamp:J

    .line 64
    return-void
.end method

.method public constructor <init>(Ljava/util/List;J)V
    .locals 0
    .param p2, "timestamp"    # J
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/car/storagemonitoring/IoStatsEntry;",
            ">;J)V"
        }
    .end annotation

    .line 56
    .local p1, "stats":Ljava/util/List;, "Ljava/util/List<Landroid/car/storagemonitoring/IoStatsEntry;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 57
    iput-object p1, p0, Landroid/car/storagemonitoring/IoStats;->mStats:Ljava/util/List;

    .line 58
    iput-wide p2, p0, Landroid/car/storagemonitoring/IoStats;->mUptimeTimestamp:J

    .line 59
    return-void
.end method

.method public constructor <init>(Lorg/json/JSONObject;)V
    .locals 5
    .param p1, "in"    # Lorg/json/JSONObject;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 69
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 70
    const-string/jumbo v0, "uptime"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    int-to-long v0, v0

    iput-wide v0, p0, Landroid/car/storagemonitoring/IoStats;->mUptimeTimestamp:J

    .line 71
    const-string/jumbo v0, "stats"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    .line 72
    .local v0, "statsArray":Lorg/json/JSONArray;
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Landroid/car/storagemonitoring/IoStats;->mStats:Ljava/util/List;

    .line 73
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_0

    .line 74
    iget-object v2, p0, Landroid/car/storagemonitoring/IoStats;->mStats:Ljava/util/List;

    new-instance v3, Landroid/car/storagemonitoring/IoStatsEntry;

    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/car/storagemonitoring/IoStatsEntry;-><init>(Lorg/json/JSONObject;)V

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 73
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 76
    .end local v1    # "i":I
    :cond_0
    return-void
.end method


# virtual methods
.method public describeContents()I
    .locals 1

    .line 100
    const/4 v0, 0x0

    return v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 6
    .param p1, "other"    # Ljava/lang/Object;

    .line 200
    instance-of v0, p1, Landroid/car/storagemonitoring/IoStats;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 201
    move-object v0, p1

    check-cast v0, Landroid/car/storagemonitoring/IoStats;

    .line 202
    .local v0, "delta":Landroid/car/storagemonitoring/IoStats;
    invoke-virtual {v0}, Landroid/car/storagemonitoring/IoStats;->getTimestamp()J

    move-result-wide v2

    invoke-virtual {p0}, Landroid/car/storagemonitoring/IoStats;->getTimestamp()J

    move-result-wide v4

    cmp-long v2, v2, v4

    if-nez v2, :cond_0

    .line 203
    invoke-virtual {v0}, Landroid/car/storagemonitoring/IoStats;->getStats()Ljava/util/List;

    move-result-object v2

    invoke-virtual {p0}, Landroid/car/storagemonitoring/IoStats;->getStats()Ljava/util/List;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/List;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    nop

    .line 202
    :goto_0
    return v1

    .line 205
    .end local v0    # "delta":Landroid/car/storagemonitoring/IoStats;
    :cond_1
    return v1
.end method

.method public getBackgroundTotals()Landroid/car/storagemonitoring/IoStatsEntry$Metrics;
    .locals 22

    .line 162
    const-wide/16 v0, 0x0

    .line 163
    .local v0, "bytesRead":J
    const-wide/16 v2, 0x0

    .line 164
    .local v2, "bytesWritten":J
    const-wide/16 v4, 0x0

    .line 165
    .local v4, "bytesReadFromStorage":J
    const-wide/16 v6, 0x0

    .line 166
    .local v6, "bytesWrittenToStorage":J
    const-wide/16 v8, 0x0

    .line 168
    .local v8, "fsyncCalls":J
    invoke-virtual/range {p0 .. p0}, Landroid/car/storagemonitoring/IoStats;->getStats()Ljava/util/List;

    move-result-object v10

    invoke-interface {v10}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_0
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_0

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Landroid/car/storagemonitoring/IoStatsEntry;

    .line 169
    .local v11, "stats":Landroid/car/storagemonitoring/IoStatsEntry;
    iget-object v12, v11, Landroid/car/storagemonitoring/IoStatsEntry;->background:Landroid/car/storagemonitoring/IoStatsEntry$Metrics;

    iget-wide v12, v12, Landroid/car/storagemonitoring/IoStatsEntry$Metrics;->bytesRead:J

    add-long/2addr v0, v12

    .line 170
    iget-object v12, v11, Landroid/car/storagemonitoring/IoStatsEntry;->background:Landroid/car/storagemonitoring/IoStatsEntry$Metrics;

    iget-wide v12, v12, Landroid/car/storagemonitoring/IoStatsEntry$Metrics;->bytesWritten:J

    add-long/2addr v2, v12

    .line 171
    iget-object v12, v11, Landroid/car/storagemonitoring/IoStatsEntry;->background:Landroid/car/storagemonitoring/IoStatsEntry$Metrics;

    iget-wide v12, v12, Landroid/car/storagemonitoring/IoStatsEntry$Metrics;->bytesReadFromStorage:J

    add-long/2addr v4, v12

    .line 172
    iget-object v12, v11, Landroid/car/storagemonitoring/IoStatsEntry;->background:Landroid/car/storagemonitoring/IoStatsEntry$Metrics;

    iget-wide v12, v12, Landroid/car/storagemonitoring/IoStatsEntry$Metrics;->bytesWrittenToStorage:J

    add-long/2addr v6, v12

    .line 173
    iget-object v12, v11, Landroid/car/storagemonitoring/IoStatsEntry;->background:Landroid/car/storagemonitoring/IoStatsEntry$Metrics;

    iget-wide v12, v12, Landroid/car/storagemonitoring/IoStatsEntry$Metrics;->fsyncCalls:J

    add-long/2addr v8, v12

    .line 174
    .end local v11    # "stats":Landroid/car/storagemonitoring/IoStatsEntry;
    goto :goto_0

    .line 176
    :cond_0
    new-instance v10, Landroid/car/storagemonitoring/IoStatsEntry$Metrics;

    move-object v11, v10

    move-wide v12, v0

    move-wide v14, v2

    move-wide/from16 v16, v4

    move-wide/from16 v18, v6

    move-wide/from16 v20, v8

    invoke-direct/range {v11 .. v21}, Landroid/car/storagemonitoring/IoStatsEntry$Metrics;-><init>(JJJJJ)V

    return-object v10
.end method

.method public getForegroundTotals()Landroid/car/storagemonitoring/IoStatsEntry$Metrics;
    .locals 22

    .line 136
    const-wide/16 v0, 0x0

    .line 137
    .local v0, "bytesRead":J
    const-wide/16 v2, 0x0

    .line 138
    .local v2, "bytesWritten":J
    const-wide/16 v4, 0x0

    .line 139
    .local v4, "bytesReadFromStorage":J
    const-wide/16 v6, 0x0

    .line 140
    .local v6, "bytesWrittenToStorage":J
    const-wide/16 v8, 0x0

    .line 142
    .local v8, "fsyncCalls":J
    invoke-virtual/range {p0 .. p0}, Landroid/car/storagemonitoring/IoStats;->getStats()Ljava/util/List;

    move-result-object v10

    invoke-interface {v10}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_0
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_0

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Landroid/car/storagemonitoring/IoStatsEntry;

    .line 143
    .local v11, "stats":Landroid/car/storagemonitoring/IoStatsEntry;
    iget-object v12, v11, Landroid/car/storagemonitoring/IoStatsEntry;->foreground:Landroid/car/storagemonitoring/IoStatsEntry$Metrics;

    iget-wide v12, v12, Landroid/car/storagemonitoring/IoStatsEntry$Metrics;->bytesRead:J

    add-long/2addr v0, v12

    .line 144
    iget-object v12, v11, Landroid/car/storagemonitoring/IoStatsEntry;->foreground:Landroid/car/storagemonitoring/IoStatsEntry$Metrics;

    iget-wide v12, v12, Landroid/car/storagemonitoring/IoStatsEntry$Metrics;->bytesWritten:J

    add-long/2addr v2, v12

    .line 145
    iget-object v12, v11, Landroid/car/storagemonitoring/IoStatsEntry;->foreground:Landroid/car/storagemonitoring/IoStatsEntry$Metrics;

    iget-wide v12, v12, Landroid/car/storagemonitoring/IoStatsEntry$Metrics;->bytesReadFromStorage:J

    add-long/2addr v4, v12

    .line 146
    iget-object v12, v11, Landroid/car/storagemonitoring/IoStatsEntry;->foreground:Landroid/car/storagemonitoring/IoStatsEntry$Metrics;

    iget-wide v12, v12, Landroid/car/storagemonitoring/IoStatsEntry$Metrics;->bytesWrittenToStorage:J

    add-long/2addr v6, v12

    .line 147
    iget-object v12, v11, Landroid/car/storagemonitoring/IoStatsEntry;->foreground:Landroid/car/storagemonitoring/IoStatsEntry$Metrics;

    iget-wide v12, v12, Landroid/car/storagemonitoring/IoStatsEntry$Metrics;->fsyncCalls:J

    add-long/2addr v8, v12

    .line 148
    .end local v11    # "stats":Landroid/car/storagemonitoring/IoStatsEntry;
    goto :goto_0

    .line 150
    :cond_0
    new-instance v10, Landroid/car/storagemonitoring/IoStatsEntry$Metrics;

    move-object v11, v10

    move-wide v12, v0

    move-wide v14, v2

    move-wide/from16 v16, v4

    move-wide/from16 v18, v6

    move-wide/from16 v20, v8

    invoke-direct/range {v11 .. v21}, Landroid/car/storagemonitoring/IoStatsEntry$Metrics;-><init>(JJJJJ)V

    return-object v10
.end method

.method public getStats()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/car/storagemonitoring/IoStatsEntry;",
            ">;"
        }
    .end annotation

    .line 108
    iget-object v0, p0, Landroid/car/storagemonitoring/IoStats;->mStats:Ljava/util/List;

    return-object v0
.end method

.method public getTimestamp()J
    .locals 2

    .line 104
    iget-wide v0, p0, Landroid/car/storagemonitoring/IoStats;->mUptimeTimestamp:J

    return-wide v0
.end method

.method public getTotals()Landroid/car/storagemonitoring/IoStatsEntry$Metrics;
    .locals 16

    .line 188
    invoke-virtual/range {p0 .. p0}, Landroid/car/storagemonitoring/IoStats;->getForegroundTotals()Landroid/car/storagemonitoring/IoStatsEntry$Metrics;

    move-result-object v0

    .line 189
    .local v0, "foreground":Landroid/car/storagemonitoring/IoStatsEntry$Metrics;
    invoke-virtual/range {p0 .. p0}, Landroid/car/storagemonitoring/IoStats;->getBackgroundTotals()Landroid/car/storagemonitoring/IoStatsEntry$Metrics;

    move-result-object v1

    .line 191
    .local v1, "background":Landroid/car/storagemonitoring/IoStatsEntry$Metrics;
    new-instance v13, Landroid/car/storagemonitoring/IoStatsEntry$Metrics;

    iget-wide v2, v0, Landroid/car/storagemonitoring/IoStatsEntry$Metrics;->bytesRead:J

    iget-wide v4, v1, Landroid/car/storagemonitoring/IoStatsEntry$Metrics;->bytesRead:J

    add-long v3, v2, v4

    iget-wide v5, v0, Landroid/car/storagemonitoring/IoStatsEntry$Metrics;->bytesWritten:J

    iget-wide v7, v1, Landroid/car/storagemonitoring/IoStatsEntry$Metrics;->bytesWritten:J

    add-long/2addr v5, v7

    iget-wide v7, v0, Landroid/car/storagemonitoring/IoStatsEntry$Metrics;->bytesReadFromStorage:J

    iget-wide v9, v1, Landroid/car/storagemonitoring/IoStatsEntry$Metrics;->bytesReadFromStorage:J

    add-long/2addr v7, v9

    iget-wide v9, v0, Landroid/car/storagemonitoring/IoStatsEntry$Metrics;->bytesWrittenToStorage:J

    iget-wide v11, v1, Landroid/car/storagemonitoring/IoStatsEntry$Metrics;->bytesWrittenToStorage:J

    add-long/2addr v9, v11

    iget-wide v11, v0, Landroid/car/storagemonitoring/IoStatsEntry$Metrics;->fsyncCalls:J

    iget-wide v14, v1, Landroid/car/storagemonitoring/IoStatsEntry$Metrics;->fsyncCalls:J

    add-long/2addr v11, v14

    move-object v2, v13

    invoke-direct/range {v2 .. v12}, Landroid/car/storagemonitoring/IoStatsEntry$Metrics;-><init>(JJJJJ)V

    return-object v13
.end method

.method public getUserIdStats(I)Landroid/car/storagemonitoring/IoStatsEntry;
    .locals 3
    .param p1, "uid"    # I

    .line 122
    invoke-virtual {p0}, Landroid/car/storagemonitoring/IoStats;->getStats()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/car/storagemonitoring/IoStatsEntry;

    .line 123
    .local v1, "stats":Landroid/car/storagemonitoring/IoStatsEntry;
    iget v2, v1, Landroid/car/storagemonitoring/IoStatsEntry;->uid:I

    if-ne v2, p1, :cond_0

    .line 124
    return-object v1

    .line 126
    .end local v1    # "stats":Landroid/car/storagemonitoring/IoStatsEntry;
    :cond_0
    goto :goto_0

    .line 128
    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method public hashCode()I
    .locals 3

    .line 113
    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    iget-object v1, p0, Landroid/car/storagemonitoring/IoStats;->mStats:Ljava/util/List;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    iget-wide v1, p0, Landroid/car/storagemonitoring/IoStats;->mUptimeTimestamp:J

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const/4 v2, 0x1

    aput-object v1, v0, v2

    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    .line 210
    new-instance v0, Ljava/util/StringJoiner;

    const-string v1, ", "

    invoke-direct {v0, v1}, Ljava/util/StringJoiner;-><init>(Ljava/lang/CharSequence;)V

    .line 211
    .local v0, "stringJoiner":Ljava/util/StringJoiner;
    invoke-virtual {p0}, Landroid/car/storagemonitoring/IoStats;->getStats()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/car/storagemonitoring/IoStatsEntry;

    .line 212
    .local v2, "stats":Landroid/car/storagemonitoring/IoStatsEntry;
    invoke-virtual {v2}, Landroid/car/storagemonitoring/IoStatsEntry;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 213
    .end local v2    # "stats":Landroid/car/storagemonitoring/IoStatsEntry;
    goto :goto_0

    .line 214
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "timestamp = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Landroid/car/storagemonitoring/IoStats;->getTimestamp()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, ", stats = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/util/StringJoiner;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method public writeToJson(Landroid/util/JsonWriter;)V
    .locals 3
    .param p1, "jsonWriter"    # Landroid/util/JsonWriter;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 88
    invoke-virtual {p1}, Landroid/util/JsonWriter;->beginObject()Landroid/util/JsonWriter;

    .line 89
    const-string/jumbo v0, "uptime"

    invoke-virtual {p1, v0}, Landroid/util/JsonWriter;->name(Ljava/lang/String;)Landroid/util/JsonWriter;

    move-result-object v0

    iget-wide v1, p0, Landroid/car/storagemonitoring/IoStats;->mUptimeTimestamp:J

    invoke-virtual {v0, v1, v2}, Landroid/util/JsonWriter;->value(J)Landroid/util/JsonWriter;

    .line 90
    const-string/jumbo v0, "stats"

    invoke-virtual {p1, v0}, Landroid/util/JsonWriter;->name(Ljava/lang/String;)Landroid/util/JsonWriter;

    move-result-object v0

    invoke-virtual {v0}, Landroid/util/JsonWriter;->beginArray()Landroid/util/JsonWriter;

    .line 91
    iget-object v0, p0, Landroid/car/storagemonitoring/IoStats;->mStats:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/car/storagemonitoring/IoStatsEntry;

    .line 92
    .local v1, "stat":Landroid/car/storagemonitoring/IoStatsEntry;
    invoke-virtual {v1, p1}, Landroid/car/storagemonitoring/IoStatsEntry;->writeToJson(Landroid/util/JsonWriter;)V

    .line 93
    .end local v1    # "stat":Landroid/car/storagemonitoring/IoStatsEntry;
    goto :goto_0

    .line 94
    :cond_0
    invoke-virtual {p1}, Landroid/util/JsonWriter;->endArray()Landroid/util/JsonWriter;

    .line 95
    invoke-virtual {p1}, Landroid/util/JsonWriter;->endObject()Landroid/util/JsonWriter;

    .line 96
    return-void
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 2
    .param p1, "dest"    # Landroid/os/Parcel;
    .param p2, "flags"    # I

    .line 80
    iget-object v0, p0, Landroid/car/storagemonitoring/IoStats;->mStats:Ljava/util/List;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeTypedList(Ljava/util/List;)V

    .line 81
    iget-wide v0, p0, Landroid/car/storagemonitoring/IoStats;->mUptimeTimestamp:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 82
    return-void
.end method
