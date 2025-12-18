.class public Lcom/yfvet/server/eol/dto/EolAudioTest;
.super Ljava/lang/Object;
.source "EolAudioTest.java"

# interfaces
.implements Lcom/yfvet/server/eol/dto/EolReceiver;


# static fields
.field private static final TAG:Ljava/lang/String;


# instance fields
.field private DBUG:Z

.field private is_audio_source_control:Z

.field mContext:Landroid/content/Context;

.field mDbus:Lcom/yfvet/javadbus/Dbus;

.field mService:Lcom/yfvet/server/eol/EndOfLineService;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 31
    const-class v0, Lcom/yfvet/server/eol/dto/EolAudioTest;

    .line 32
    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/yfvet/server/eol/dto/EolAudioTest;->TAG:Ljava/lang/String;

    .line 31
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/yfvet/server/eol/dto/EolAudioTest;->DBUG:Z

    .line 35
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/yfvet/server/eol/dto/EolAudioTest;->is_audio_source_control:Z

    .line 37
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/yfvet/server/eol/dto/EolAudioTest;->mContext:Landroid/content/Context;

    .line 38
    iput-object v0, p0, Lcom/yfvet/server/eol/dto/EolAudioTest;->mService:Lcom/yfvet/server/eol/EndOfLineService;

    .line 39
    iput-object v0, p0, Lcom/yfvet/server/eol/dto/EolAudioTest;->mDbus:Lcom/yfvet/javadbus/Dbus;

    .line 47
    iput-object p1, p0, Lcom/yfvet/server/eol/dto/EolAudioTest;->mContext:Landroid/content/Context;

    .line 48
    return-void
.end method


# virtual methods
.method public handleEolCommand(I[B)V
    .locals 16
    .param p1, "len"    # I
    .param p2, "pl"    # [B

    .line 53
    move-object/from16 v0, p0

    move-object/from16 v1, p2

    iget-boolean v2, v0, Lcom/yfvet/server/eol/dto/EolAudioTest;->DBUG:Z

    if-eqz v2, :cond_0

    sget-object v2, Lcom/yfvet/server/eol/dto/EolAudioTest;->TAG:Ljava/lang/String;

    const-string v3, "handle AUDIO EOL Test"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 54
    :cond_0
    if-nez v1, :cond_1

    .line 55
    sget-object v2, Lcom/yfvet/server/eol/dto/EolAudioTest;->TAG:Ljava/lang/String;

    const-string v3, "pl is not right"

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 57
    return-void

    .line 59
    :cond_1
    const-string v2, ""

    .line 60
    .local v2, "content":Ljava/lang/String;
    const/4 v3, 0x0

    iput-boolean v3, v0, Lcom/yfvet/server/eol/dto/EolAudioTest;->is_audio_source_control:Z

    .line 62
    array-length v4, v1

    const-string v5, "Audio_Response_Message"

    const-string v6, "AI.eol.sigin"

    const-string v7, ", "

    const/4 v8, 0x4

    const/4 v9, 0x3

    const/4 v10, 0x2

    const/4 v11, 0x1

    if-ne v4, v9, :cond_4

    aget-byte v4, v1, v3

    if-ne v4, v8, :cond_4

    aget-byte v4, v1, v11

    if-ne v4, v9, :cond_4

    .line 63
    const/4 v4, 0x0

    .line 64
    .local v4, "volumelevel":I
    aget-byte v12, v1, v10

    if-ne v12, v9, :cond_2

    .line 65
    iget-object v12, v0, Lcom/yfvet/server/eol/dto/EolAudioTest;->mService:Lcom/yfvet/server/eol/EndOfLineService;

    iget-object v12, v12, Lcom/yfvet/server/eol/EndOfLineService;->mAudioManager:Landroid/media/AudioManager;

    invoke-virtual {v12, v3}, Landroid/media/AudioManager;->getStreamVolume(I)I

    move-result v4

    goto :goto_0

    .line 67
    :cond_2
    iget-object v12, v0, Lcom/yfvet/server/eol/dto/EolAudioTest;->mService:Lcom/yfvet/server/eol/EndOfLineService;

    iget-object v12, v12, Lcom/yfvet/server/eol/EndOfLineService;->mAudioManager:Landroid/media/AudioManager;

    invoke-virtual {v12, v9}, Landroid/media/AudioManager;->getStreamVolume(I)I

    move-result v4

    .line 70
    :goto_0
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "GetStreamVolume: "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 72
    new-array v12, v9, [B

    .line 73
    .local v12, "SendData":[B
    aput-byte v8, v12, v3

    .line 74
    aput-byte v9, v12, v11

    .line 75
    int-to-byte v8, v4

    aput-byte v8, v12, v10

    .line 77
    iget-boolean v8, v0, Lcom/yfvet/server/eol/dto/EolAudioTest;->DBUG:Z

    if-eqz v8, :cond_3

    .line 78
    sget-object v8, Lcom/yfvet/server/eol/dto/EolAudioTest;->TAG:Ljava/lang/String;

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "AUDIOTest.GetVolumeLevel SendData = "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v3, v12, v3

    invoke-virtual {v13, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v3, v12, v11

    invoke-virtual {v13, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v3, v12, v10

    invoke-virtual {v13, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v8, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 80
    :cond_3
    iget-object v3, v0, Lcom/yfvet/server/eol/dto/EolAudioTest;->mDbus:Lcom/yfvet/javadbus/Dbus;

    invoke-virtual {v3, v6, v5, v9, v12}, Lcom/yfvet/javadbus/Dbus;->Send(Ljava/lang/String;Ljava/lang/String;I[B)Z

    .line 81
    .end local v4    # "volumelevel":I
    .end local v12    # "SendData":[B
    goto/16 :goto_19

    :cond_4
    array-length v4, v1

    const-string v12, "result: OK"

    const-string v13, "result: FAIL"

    if-ne v4, v8, :cond_a

    aget-byte v4, v1, v3

    if-ne v4, v8, :cond_a

    aget-byte v4, v1, v11

    if-ne v4, v8, :cond_a

    .line 82
    aget-byte v4, v1, v9

    .line 83
    .restart local v4    # "volumelevel":I
    const/4 v14, 0x0

    .line 84
    .local v14, "result":I
    aget-byte v15, v1, v10

    if-ne v15, v9, :cond_5

    .line 85
    iget-object v15, v0, Lcom/yfvet/server/eol/dto/EolAudioTest;->mService:Lcom/yfvet/server/eol/EndOfLineService;

    iget-object v15, v15, Lcom/yfvet/server/eol/EndOfLineService;->mAudioManager:Landroid/media/AudioManager;

    invoke-virtual {v15, v3, v4, v11}, Landroid/media/AudioManager;->setStreamVolume(III)V

    goto :goto_1

    .line 87
    :cond_5
    iget-object v15, v0, Lcom/yfvet/server/eol/dto/EolAudioTest;->mService:Lcom/yfvet/server/eol/EndOfLineService;

    iget-object v15, v15, Lcom/yfvet/server/eol/EndOfLineService;->mAudioManager:Landroid/media/AudioManager;

    invoke-virtual {v15, v9, v4, v11}, Landroid/media/AudioManager;->setStreamVolume(III)V

    .line 90
    :goto_1
    aget-byte v15, v1, v10

    if-ne v15, v9, :cond_6

    .line 91
    iget-object v15, v0, Lcom/yfvet/server/eol/dto/EolAudioTest;->mService:Lcom/yfvet/server/eol/EndOfLineService;

    iget-object v15, v15, Lcom/yfvet/server/eol/EndOfLineService;->mAudioManager:Landroid/media/AudioManager;

    invoke-virtual {v15, v3}, Landroid/media/AudioManager;->getStreamVolume(I)I

    move-result v14

    goto :goto_2

    .line 93
    :cond_6
    iget-object v15, v0, Lcom/yfvet/server/eol/dto/EolAudioTest;->mService:Lcom/yfvet/server/eol/EndOfLineService;

    iget-object v15, v15, Lcom/yfvet/server/eol/EndOfLineService;->mAudioManager:Landroid/media/AudioManager;

    invoke-virtual {v15, v9}, Landroid/media/AudioManager;->getStreamVolume(I)I

    move-result v14

    .line 97
    :goto_2
    const-string v15, "setStreamVolume: "

    if-ne v4, v14, :cond_7

    .line 98
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_3

    .line 100
    :cond_7
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 103
    :goto_3
    new-array v12, v9, [B

    .line 104
    .restart local v12    # "SendData":[B
    aput-byte v8, v12, v3

    .line 105
    aput-byte v8, v12, v11

    .line 106
    if-ne v14, v4, :cond_8

    .line 107
    aput-byte v11, v12, v10

    goto :goto_4

    .line 109
    :cond_8
    aput-byte v3, v12, v10

    .line 112
    :goto_4
    iget-boolean v8, v0, Lcom/yfvet/server/eol/dto/EolAudioTest;->DBUG:Z

    if-eqz v8, :cond_9

    .line 113
    sget-object v8, Lcom/yfvet/server/eol/dto/EolAudioTest;->TAG:Ljava/lang/String;

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "AUDIOTest.setVolumeLevel SendData = "

    invoke-virtual {v13, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v3, v12, v3

    invoke-virtual {v13, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v3, v12, v11

    invoke-virtual {v13, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v3, v12, v10

    invoke-virtual {v13, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v8, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 115
    :cond_9
    iget-object v3, v0, Lcom/yfvet/server/eol/dto/EolAudioTest;->mDbus:Lcom/yfvet/javadbus/Dbus;

    invoke-virtual {v3, v6, v5, v9, v12}, Lcom/yfvet/javadbus/Dbus;->Send(Ljava/lang/String;Ljava/lang/String;I[B)Z

    .line 116
    .end local v4    # "volumelevel":I
    .end local v12    # "SendData":[B
    .end local v14    # "result":I
    goto/16 :goto_19

    :cond_a
    array-length v4, v1

    if-ne v4, v10, :cond_d

    aget-byte v4, v1, v3

    if-ne v4, v8, :cond_d

    aget-byte v4, v1, v11

    const/16 v14, 0xd

    if-ne v4, v14, :cond_d

    .line 117
    const/4 v4, 0x0

    .line 118
    .local v4, "isMute":Z
    iget-object v12, v0, Lcom/yfvet/server/eol/dto/EolAudioTest;->mService:Lcom/yfvet/server/eol/EndOfLineService;

    iget-object v12, v12, Lcom/yfvet/server/eol/EndOfLineService;->mAudioManager:Landroid/media/AudioManager;

    invoke-virtual {v12, v9}, Landroid/media/AudioManager;->isStreamMute(I)Z

    move-result v4

    .line 120
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "getMuteStatus: "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 122
    new-array v12, v9, [B

    .line 123
    .restart local v12    # "SendData":[B
    aput-byte v8, v12, v3

    .line 124
    aput-byte v14, v12, v11

    .line 125
    if-nez v4, :cond_b

    .line 126
    aput-byte v3, v12, v10

    goto :goto_5

    .line 128
    :cond_b
    aput-byte v11, v12, v10

    .line 131
    :goto_5
    iget-boolean v8, v0, Lcom/yfvet/server/eol/dto/EolAudioTest;->DBUG:Z

    if-eqz v8, :cond_c

    .line 132
    sget-object v8, Lcom/yfvet/server/eol/dto/EolAudioTest;->TAG:Ljava/lang/String;

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "AUDIOTest.GetMuteStatus SendData = "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v3, v12, v3

    invoke-virtual {v13, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v3, v12, v11

    invoke-virtual {v13, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v3, v12, v10

    invoke-virtual {v13, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v8, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 134
    :cond_c
    iget-object v3, v0, Lcom/yfvet/server/eol/dto/EolAudioTest;->mDbus:Lcom/yfvet/javadbus/Dbus;

    invoke-virtual {v3, v6, v5, v9, v12}, Lcom/yfvet/javadbus/Dbus;->Send(Ljava/lang/String;Ljava/lang/String;I[B)Z

    .line 135
    .end local v4    # "isMute":Z
    .end local v12    # "SendData":[B
    goto/16 :goto_19

    :cond_d
    array-length v4, v1

    const/16 v14, 0xe

    if-ne v4, v9, :cond_12

    aget-byte v4, v1, v3

    if-ne v4, v8, :cond_12

    aget-byte v4, v1, v11

    if-ne v4, v14, :cond_12

    .line 136
    aget-byte v4, v1, v10

    .line 137
    .local v4, "isMute":I
    const/4 v12, 0x0

    .line 138
    .local v12, "result":Z
    const/4 v13, 0x0

    .line 139
    .local v13, "origin_value":Z
    if-nez v4, :cond_e

    .line 140
    const/4 v13, 0x0

    .line 141
    iget-object v15, v0, Lcom/yfvet/server/eol/dto/EolAudioTest;->mService:Lcom/yfvet/server/eol/EndOfLineService;

    iget-object v15, v15, Lcom/yfvet/server/eol/EndOfLineService;->mAudioManager:Landroid/media/AudioManager;

    invoke-virtual {v15, v9, v3}, Landroid/media/AudioManager;->setStreamMute(IZ)V

    goto :goto_6

    .line 143
    :cond_e
    const/4 v13, 0x1

    .line 144
    iget-object v15, v0, Lcom/yfvet/server/eol/dto/EolAudioTest;->mService:Lcom/yfvet/server/eol/EndOfLineService;

    iget-object v15, v15, Lcom/yfvet/server/eol/EndOfLineService;->mAudioManager:Landroid/media/AudioManager;

    invoke-virtual {v15, v9, v11}, Landroid/media/AudioManager;->setStreamMute(IZ)V

    .line 146
    :goto_6
    iget-object v15, v0, Lcom/yfvet/server/eol/dto/EolAudioTest;->mService:Lcom/yfvet/server/eol/EndOfLineService;

    iget-object v15, v15, Lcom/yfvet/server/eol/EndOfLineService;->mAudioManager:Landroid/media/AudioManager;

    invoke-virtual {v15, v9}, Landroid/media/AudioManager;->isStreamMute(I)Z

    move-result v12

    .line 147
    const-string v15, "setMuteStatus: "

    if-ne v13, v12, :cond_f

    .line 148
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v15, " result: OK"

    invoke-virtual {v10, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_7

    .line 150
    :cond_f
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v15, " result: FAIL"

    invoke-virtual {v10, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 154
    :goto_7
    new-array v10, v9, [B

    .line 155
    .local v10, "SendData":[B
    aput-byte v8, v10, v3

    .line 156
    aput-byte v14, v10, v11

    .line 157
    if-ne v12, v13, :cond_10

    .line 158
    const/4 v8, 0x2

    aput-byte v11, v10, v8

    goto :goto_8

    .line 160
    :cond_10
    const/4 v8, 0x2

    aput-byte v3, v10, v8

    .line 163
    :goto_8
    iget-boolean v8, v0, Lcom/yfvet/server/eol/dto/EolAudioTest;->DBUG:Z

    if-eqz v8, :cond_11

    .line 164
    sget-object v8, Lcom/yfvet/server/eol/dto/EolAudioTest;->TAG:Ljava/lang/String;

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "AUDIOTest.setMuteLevel SendData = "

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v3, v10, v3

    invoke-virtual {v14, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v3, v10, v11

    invoke-virtual {v14, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v3, 0x2

    aget-byte v3, v10, v3

    invoke-virtual {v14, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v8, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 166
    :cond_11
    iget-object v3, v0, Lcom/yfvet/server/eol/dto/EolAudioTest;->mDbus:Lcom/yfvet/javadbus/Dbus;

    invoke-virtual {v3, v6, v5, v9, v10}, Lcom/yfvet/javadbus/Dbus;->Send(Ljava/lang/String;Ljava/lang/String;I[B)Z

    .line 167
    .end local v4    # "isMute":I
    .end local v10    # "SendData":[B
    .end local v12    # "result":Z
    .end local v13    # "origin_value":Z
    goto/16 :goto_19

    :cond_12
    array-length v4, v1

    if-ne v4, v9, :cond_14

    aget-byte v4, v1, v3

    if-ne v4, v8, :cond_14

    aget-byte v4, v1, v11

    const/4 v10, 0x2

    if-ne v4, v10, :cond_14

    .line 168
    aget-byte v3, v1, v10

    .line 169
    .local v3, "aud_source":I
    new-instance v4, Landroid/content/Intent;

    const-string v5, "ACTION_EOL_AUD_SD_SETSR_CMD"

    invoke-direct {v4, v5}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 170
    .local v4, "intent2":Landroid/content/Intent;
    const-string v5, "sourceType"

    invoke-virtual {v4, v5, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 171
    iget-object v5, v0, Lcom/yfvet/server/eol/dto/EolAudioTest;->mContext:Landroid/content/Context;

    invoke-virtual {v5, v4}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    .line 172
    iget-boolean v5, v0, Lcom/yfvet/server/eol/dto/EolAudioTest;->DBUG:Z

    if-eqz v5, :cond_13

    .line 173
    sget-object v5, Lcom/yfvet/server/eol/dto/EolAudioTest;->TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "AUDIOTest.setAudioSource aud_source:"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 174
    .end local v3    # "aud_source":I
    .end local v4    # "intent2":Landroid/content/Intent;
    :cond_13
    goto/16 :goto_19

    :cond_14
    array-length v4, v1

    const/4 v10, 0x2

    if-ne v4, v10, :cond_16

    aget-byte v4, v1, v3

    if-ne v4, v8, :cond_16

    aget-byte v4, v1, v11

    if-ne v4, v11, :cond_16

    .line 175
    iput-boolean v11, v0, Lcom/yfvet/server/eol/dto/EolAudioTest;->is_audio_source_control:Z

    .line 177
    new-instance v3, Landroid/content/Intent;

    const-string v4, "ACTION_EOL_AUD_SD_GETSR_CMD"

    invoke-direct {v3, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 178
    .local v3, "intent":Landroid/content/Intent;
    iget-object v4, v0, Lcom/yfvet/server/eol/dto/EolAudioTest;->mContext:Landroid/content/Context;

    invoke-virtual {v4, v3}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    .line 179
    iget-boolean v4, v0, Lcom/yfvet/server/eol/dto/EolAudioTest;->DBUG:Z

    if-eqz v4, :cond_15

    .line 180
    sget-object v4, Lcom/yfvet/server/eol/dto/EolAudioTest;->TAG:Ljava/lang/String;

    const-string v5, "AUDIOTest.getAudioSource"

    invoke-static {v4, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 181
    .end local v3    # "intent":Landroid/content/Intent;
    :cond_15
    goto/16 :goto_19

    :cond_16
    array-length v4, v1

    const-string v10, "bass"

    const-string v15, "="

    const/4 v14, 0x2

    if-ne v4, v14, :cond_18

    aget-byte v4, v1, v3

    if-ne v4, v8, :cond_18

    aget-byte v4, v1, v11

    const/4 v14, 0x5

    if-ne v4, v14, :cond_18

    .line 182
    const/4 v4, 0x0

    .line 183
    .local v4, "bass_level":I
    iget-object v12, v0, Lcom/yfvet/server/eol/dto/EolAudioTest;->mService:Lcom/yfvet/server/eol/EndOfLineService;

    iget-object v12, v12, Lcom/yfvet/server/eol/EndOfLineService;->mAudioManager:Landroid/media/AudioManager;

    invoke-virtual {v12, v10}, Landroid/media/AudioManager;->getParameters(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 184
    .local v10, "result":Ljava/lang/String;
    invoke-virtual {v10, v15}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v12

    .line 185
    .local v12, "s":[Ljava/lang/String;
    aget-object v13, v12, v11

    invoke-static {v13}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    .line 186
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "getBassLevel: "

    invoke-virtual {v13, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 188
    new-array v13, v9, [B

    .line 189
    .local v13, "SendData":[B
    aput-byte v8, v13, v3

    .line 190
    aput-byte v14, v13, v11

    .line 191
    int-to-byte v8, v4

    const/4 v14, 0x2

    aput-byte v8, v13, v14

    .line 193
    iget-boolean v8, v0, Lcom/yfvet/server/eol/dto/EolAudioTest;->DBUG:Z

    if-eqz v8, :cond_17

    .line 194
    sget-object v8, Lcom/yfvet/server/eol/dto/EolAudioTest;->TAG:Ljava/lang/String;

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "AUDIOTest.getBassLevel SendData = "

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v3, v13, v3

    invoke-virtual {v14, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v3, v13, v11

    invoke-virtual {v14, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v3, 0x2

    aget-byte v3, v13, v3

    invoke-virtual {v14, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v8, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 196
    :cond_17
    iget-object v3, v0, Lcom/yfvet/server/eol/dto/EolAudioTest;->mDbus:Lcom/yfvet/javadbus/Dbus;

    invoke-virtual {v3, v6, v5, v9, v13}, Lcom/yfvet/javadbus/Dbus;->Send(Ljava/lang/String;Ljava/lang/String;I[B)Z

    .line 197
    .end local v4    # "bass_level":I
    .end local v10    # "result":Ljava/lang/String;
    .end local v12    # "s":[Ljava/lang/String;
    .end local v13    # "SendData":[B
    goto/16 :goto_19

    :cond_18
    array-length v4, v1

    if-ne v4, v9, :cond_1c

    aget-byte v4, v1, v3

    if-ne v4, v8, :cond_1c

    aget-byte v4, v1, v11

    const/4 v14, 0x6

    if-ne v4, v14, :cond_1c

    .line 198
    const/4 v4, 0x2

    aget-byte v14, v1, v4

    .line 199
    .local v14, "BassLevel":I
    const/4 v4, 0x0

    .line 200
    .local v4, "ret_bass_level":I
    iget-object v3, v0, Lcom/yfvet/server/eol/dto/EolAudioTest;->mService:Lcom/yfvet/server/eol/EndOfLineService;

    iget-object v3, v3, Lcom/yfvet/server/eol/EndOfLineService;->mAudioManager:Landroid/media/AudioManager;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "bass="

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v14}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v3, v8}, Landroid/media/AudioManager;->setParameters(Ljava/lang/String;)V

    .line 201
    iget-object v3, v0, Lcom/yfvet/server/eol/dto/EolAudioTest;->mService:Lcom/yfvet/server/eol/EndOfLineService;

    iget-object v3, v3, Lcom/yfvet/server/eol/EndOfLineService;->mAudioManager:Landroid/media/AudioManager;

    invoke-virtual {v3, v10}, Landroid/media/AudioManager;->getParameters(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 202
    .local v3, "result":Ljava/lang/String;
    invoke-virtual {v3, v15}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v8

    .line 203
    .local v8, "s":[Ljava/lang/String;
    aget-object v9, v8, v11

    invoke-static {v9}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    .line 204
    const-string v9, "setBassLevel: "

    if-ne v14, v4, :cond_19

    .line 205
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_9

    .line 207
    :cond_19
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 210
    :goto_9
    const/4 v9, 0x3

    new-array v10, v9, [B

    .line 211
    .local v10, "SendData":[B
    const/4 v9, 0x4

    const/4 v12, 0x0

    aput-byte v9, v10, v12

    .line 212
    const/4 v9, 0x6

    aput-byte v9, v10, v11

    .line 213
    if-ne v14, v4, :cond_1a

    .line 214
    const/4 v9, 0x2

    aput-byte v11, v10, v9

    goto :goto_a

    .line 216
    :cond_1a
    const/4 v9, 0x2

    aput-byte v12, v10, v9

    .line 219
    :goto_a
    iget-boolean v9, v0, Lcom/yfvet/server/eol/dto/EolAudioTest;->DBUG:Z

    if-eqz v9, :cond_1b

    .line 220
    sget-object v9, Lcom/yfvet/server/eol/dto/EolAudioTest;->TAG:Ljava/lang/String;

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "AUDIOTest.setBassLevel SendData = "

    invoke-virtual {v13, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v12, v10, v12

    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v11, v10, v11

    invoke-virtual {v13, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v7, 0x2

    aget-byte v7, v10, v7

    invoke-virtual {v13, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v9, v7}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 222
    :cond_1b
    iget-object v7, v0, Lcom/yfvet/server/eol/dto/EolAudioTest;->mDbus:Lcom/yfvet/javadbus/Dbus;

    const/4 v9, 0x3

    invoke-virtual {v7, v6, v5, v9, v10}, Lcom/yfvet/javadbus/Dbus;->Send(Ljava/lang/String;Ljava/lang/String;I[B)Z

    .line 223
    .end local v3    # "result":Ljava/lang/String;
    .end local v4    # "ret_bass_level":I
    .end local v8    # "s":[Ljava/lang/String;
    .end local v10    # "SendData":[B
    .end local v14    # "BassLevel":I
    goto/16 :goto_19

    :cond_1c
    array-length v3, v1

    const-string v4, "treble"

    const/4 v8, 0x2

    if-ne v3, v8, :cond_1e

    const/4 v3, 0x0

    aget-byte v8, v1, v3

    const/4 v3, 0x4

    if-ne v8, v3, :cond_1e

    aget-byte v3, v1, v11

    const/4 v8, 0x7

    if-ne v3, v8, :cond_1e

    .line 224
    const/4 v3, 0x0

    .line 225
    .local v3, "ret_treble_level":I
    iget-object v8, v0, Lcom/yfvet/server/eol/dto/EolAudioTest;->mService:Lcom/yfvet/server/eol/EndOfLineService;

    iget-object v8, v8, Lcom/yfvet/server/eol/EndOfLineService;->mAudioManager:Landroid/media/AudioManager;

    invoke-virtual {v8, v4}, Landroid/media/AudioManager;->getParameters(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 226
    .local v4, "result":Ljava/lang/String;
    invoke-virtual {v4, v15}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v8

    .line 227
    .restart local v8    # "s":[Ljava/lang/String;
    aget-object v9, v8, v11

    invoke-static {v9}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    .line 228
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "getTrebleLevel: "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 230
    const/4 v9, 0x3

    new-array v10, v9, [B

    .line 231
    .restart local v10    # "SendData":[B
    const/4 v9, 0x4

    const/4 v12, 0x0

    aput-byte v9, v10, v12

    .line 232
    const/16 v9, 0xe

    aput-byte v9, v10, v11

    .line 233
    int-to-byte v9, v3

    const/4 v12, 0x2

    aput-byte v9, v10, v12

    .line 235
    iget-boolean v9, v0, Lcom/yfvet/server/eol/dto/EolAudioTest;->DBUG:Z

    if-eqz v9, :cond_1d

    .line 236
    sget-object v9, Lcom/yfvet/server/eol/dto/EolAudioTest;->TAG:Ljava/lang/String;

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "AUDIOTest.getTrebleLevel SendData = "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v13, 0x0

    aget-byte v13, v10, v13

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v11, v10, v11

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v7, 0x2

    aget-byte v7, v10, v7

    invoke-virtual {v12, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v9, v7}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 238
    :cond_1d
    iget-object v7, v0, Lcom/yfvet/server/eol/dto/EolAudioTest;->mDbus:Lcom/yfvet/javadbus/Dbus;

    const/4 v9, 0x3

    invoke-virtual {v7, v6, v5, v9, v10}, Lcom/yfvet/javadbus/Dbus;->Send(Ljava/lang/String;Ljava/lang/String;I[B)Z

    .line 239
    .end local v3    # "ret_treble_level":I
    .end local v4    # "result":Ljava/lang/String;
    .end local v8    # "s":[Ljava/lang/String;
    .end local v10    # "SendData":[B
    goto/16 :goto_19

    .line 223
    :cond_1e
    const/4 v9, 0x3

    .line 239
    array-length v3, v1

    if-ne v3, v9, :cond_22

    const/4 v3, 0x0

    aget-byte v8, v1, v3

    const/4 v3, 0x4

    if-ne v8, v3, :cond_22

    aget-byte v3, v1, v11

    const/16 v8, 0x8

    if-ne v3, v8, :cond_22

    .line 240
    const/4 v3, 0x2

    aget-byte v8, v1, v3

    .line 241
    .local v8, "TrebleLevel":I
    const/4 v3, 0x0

    .line 242
    .restart local v3    # "ret_treble_level":I
    iget-object v9, v0, Lcom/yfvet/server/eol/dto/EolAudioTest;->mService:Lcom/yfvet/server/eol/EndOfLineService;

    iget-object v9, v9, Lcom/yfvet/server/eol/EndOfLineService;->mAudioManager:Landroid/media/AudioManager;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "treble="

    invoke-virtual {v10, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v8}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v10, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/media/AudioManager;->setParameters(Ljava/lang/String;)V

    .line 243
    iget-object v9, v0, Lcom/yfvet/server/eol/dto/EolAudioTest;->mService:Lcom/yfvet/server/eol/EndOfLineService;

    iget-object v9, v9, Lcom/yfvet/server/eol/EndOfLineService;->mAudioManager:Landroid/media/AudioManager;

    invoke-virtual {v9, v4}, Landroid/media/AudioManager;->getParameters(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 244
    .restart local v4    # "result":Ljava/lang/String;
    invoke-virtual {v4, v15}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v9

    .line 245
    .local v9, "s":[Ljava/lang/String;
    aget-object v10, v9, v11

    invoke-static {v10}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    .line 247
    if-ne v8, v3, :cond_1f

    .line 248
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "setTrebleLevel: "

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_b

    .line 250
    :cond_1f
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "setTrebleLevel: "

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 253
    :goto_b
    const/4 v10, 0x3

    new-array v12, v10, [B

    .line 254
    .local v12, "SendData":[B
    const/4 v10, 0x4

    const/4 v13, 0x0

    aput-byte v10, v12, v13

    .line 255
    const/16 v10, 0xe

    aput-byte v10, v12, v11

    .line 256
    if-ne v8, v3, :cond_20

    .line 257
    const/4 v10, 0x2

    aput-byte v11, v12, v10

    goto :goto_c

    .line 259
    :cond_20
    const/4 v10, 0x2

    aput-byte v13, v12, v10

    .line 262
    :goto_c
    iget-boolean v10, v0, Lcom/yfvet/server/eol/dto/EolAudioTest;->DBUG:Z

    if-eqz v10, :cond_21

    .line 263
    sget-object v10, Lcom/yfvet/server/eol/dto/EolAudioTest;->TAG:Ljava/lang/String;

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "AUDIOTest.setTrebleLevel SendData = "

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v13, v12, v13

    invoke-virtual {v14, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v11, v12, v11

    invoke-virtual {v14, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v7, 0x2

    aget-byte v7, v12, v7

    invoke-virtual {v14, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v10, v7}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 265
    :cond_21
    iget-object v7, v0, Lcom/yfvet/server/eol/dto/EolAudioTest;->mDbus:Lcom/yfvet/javadbus/Dbus;

    const/4 v10, 0x3

    invoke-virtual {v7, v6, v5, v10, v12}, Lcom/yfvet/javadbus/Dbus;->Send(Ljava/lang/String;Ljava/lang/String;I[B)Z

    .line 266
    .end local v3    # "ret_treble_level":I
    .end local v4    # "result":Ljava/lang/String;
    .end local v8    # "TrebleLevel":I
    .end local v9    # "s":[Ljava/lang/String;
    .end local v12    # "SendData":[B
    goto/16 :goto_19

    :cond_22
    array-length v3, v1

    const/4 v4, 0x2

    if-ne v3, v4, :cond_24

    const/4 v3, 0x0

    aget-byte v4, v1, v3

    const/4 v3, 0x4

    if-ne v4, v3, :cond_24

    aget-byte v3, v1, v11

    const/16 v4, 0x13

    if-ne v3, v4, :cond_24

    .line 267
    const/4 v3, 0x0

    .line 268
    .local v3, "ret_middle_level":I
    iget-object v8, v0, Lcom/yfvet/server/eol/dto/EolAudioTest;->mService:Lcom/yfvet/server/eol/EndOfLineService;

    iget-object v8, v8, Lcom/yfvet/server/eol/EndOfLineService;->mAudioManager:Landroid/media/AudioManager;

    const-string v9, "middle"

    invoke-virtual {v8, v9}, Landroid/media/AudioManager;->getParameters(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 269
    .local v8, "result":Ljava/lang/String;
    invoke-virtual {v8, v15}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v9

    .line 270
    .restart local v9    # "s":[Ljava/lang/String;
    aget-object v10, v9, v11

    invoke-static {v10}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    .line 271
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "getMiddleLevel: "

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 273
    const/4 v10, 0x3

    new-array v12, v10, [B

    .line 274
    .restart local v12    # "SendData":[B
    const/4 v10, 0x4

    const/4 v13, 0x0

    aput-byte v10, v12, v13

    .line 275
    aput-byte v4, v12, v11

    .line 276
    int-to-byte v4, v3

    const/4 v10, 0x2

    aput-byte v4, v12, v10

    .line 278
    iget-boolean v4, v0, Lcom/yfvet/server/eol/dto/EolAudioTest;->DBUG:Z

    if-eqz v4, :cond_23

    .line 279
    sget-object v4, Lcom/yfvet/server/eol/dto/EolAudioTest;->TAG:Ljava/lang/String;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "AUDIOTest.getTrebleLevel SendData = "

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v13, 0x0

    aget-byte v13, v12, v13

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v11, v12, v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v7, 0x2

    aget-byte v7, v12, v7

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v4, v7}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 281
    :cond_23
    iget-object v4, v0, Lcom/yfvet/server/eol/dto/EolAudioTest;->mDbus:Lcom/yfvet/javadbus/Dbus;

    const/4 v10, 0x3

    invoke-virtual {v4, v6, v5, v10, v12}, Lcom/yfvet/javadbus/Dbus;->Send(Ljava/lang/String;Ljava/lang/String;I[B)Z

    .line 282
    .end local v3    # "ret_middle_level":I
    .end local v8    # "result":Ljava/lang/String;
    .end local v9    # "s":[Ljava/lang/String;
    .end local v12    # "SendData":[B
    goto/16 :goto_19

    .line 266
    :cond_24
    const/4 v10, 0x3

    .line 282
    array-length v3, v1

    if-ne v3, v10, :cond_29

    const/4 v3, 0x0

    aget-byte v4, v1, v3

    const/4 v3, 0x4

    if-ne v4, v3, :cond_28

    aget-byte v3, v1, v11

    const/16 v4, 0x14

    if-ne v3, v4, :cond_28

    .line 283
    const/4 v3, 0x2

    aget-byte v4, v1, v3

    .line 284
    .local v4, "MiddleLevel":I
    const/4 v3, 0x0

    .line 285
    .restart local v3    # "ret_middle_level":I
    iget-object v8, v0, Lcom/yfvet/server/eol/dto/EolAudioTest;->mService:Lcom/yfvet/server/eol/EndOfLineService;

    iget-object v8, v8, Lcom/yfvet/server/eol/EndOfLineService;->mAudioManager:Landroid/media/AudioManager;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "middle="

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v4}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Landroid/media/AudioManager;->setParameters(Ljava/lang/String;)V

    .line 286
    iget-object v8, v0, Lcom/yfvet/server/eol/dto/EolAudioTest;->mService:Lcom/yfvet/server/eol/EndOfLineService;

    iget-object v8, v8, Lcom/yfvet/server/eol/EndOfLineService;->mAudioManager:Landroid/media/AudioManager;

    const-string v9, "middle"

    invoke-virtual {v8, v9}, Landroid/media/AudioManager;->getParameters(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 287
    .restart local v8    # "result":Ljava/lang/String;
    invoke-virtual {v8, v15}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v9

    .line 288
    .restart local v9    # "s":[Ljava/lang/String;
    aget-object v10, v9, v11

    invoke-static {v10}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    .line 290
    if-ne v4, v3, :cond_25

    .line 291
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "setMiddleLevel: "

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_d

    .line 293
    :cond_25
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "setMiddleLevel: "

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 296
    :goto_d
    const/4 v10, 0x3

    new-array v12, v10, [B

    .line 297
    .restart local v12    # "SendData":[B
    const/4 v10, 0x4

    const/4 v13, 0x0

    aput-byte v10, v12, v13

    .line 298
    const/16 v10, 0x14

    aput-byte v10, v12, v11

    .line 299
    if-ne v4, v3, :cond_26

    .line 300
    const/4 v10, 0x2

    aput-byte v11, v12, v10

    goto :goto_e

    .line 302
    :cond_26
    const/4 v10, 0x2

    aput-byte v13, v12, v10

    .line 305
    :goto_e
    iget-boolean v10, v0, Lcom/yfvet/server/eol/dto/EolAudioTest;->DBUG:Z

    if-eqz v10, :cond_27

    .line 306
    sget-object v10, Lcom/yfvet/server/eol/dto/EolAudioTest;->TAG:Ljava/lang/String;

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "AUDIOTest.setMiddleLevel SendData = "

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v13, v12, v13

    invoke-virtual {v14, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v11, v12, v11

    invoke-virtual {v14, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v7, 0x2

    aget-byte v7, v12, v7

    invoke-virtual {v14, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v10, v7}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 308
    :cond_27
    iget-object v7, v0, Lcom/yfvet/server/eol/dto/EolAudioTest;->mDbus:Lcom/yfvet/javadbus/Dbus;

    const/4 v10, 0x3

    invoke-virtual {v7, v6, v5, v10, v12}, Lcom/yfvet/javadbus/Dbus;->Send(Ljava/lang/String;Ljava/lang/String;I[B)Z

    .line 309
    .end local v3    # "ret_middle_level":I
    .end local v4    # "MiddleLevel":I
    .end local v8    # "result":Ljava/lang/String;
    .end local v9    # "s":[Ljava/lang/String;
    .end local v12    # "SendData":[B
    goto/16 :goto_19

    .line 282
    :cond_28
    const/4 v10, 0x3

    .line 309
    :cond_29
    array-length v3, v1

    if-ne v3, v10, :cond_2d

    const/4 v3, 0x0

    aget-byte v4, v1, v3

    const/4 v3, 0x4

    if-ne v4, v3, :cond_2d

    aget-byte v3, v1, v11

    const/16 v4, 0x15

    if-ne v3, v4, :cond_2d

    .line 310
    const/4 v3, 0x2

    aget-byte v4, v1, v3

    .line 311
    .local v4, "mode":I
    const/4 v3, 0x0

    .line 312
    .local v3, "ret_mode":I
    iget-object v8, v0, Lcom/yfvet/server/eol/dto/EolAudioTest;->mService:Lcom/yfvet/server/eol/EndOfLineService;

    iget-object v8, v8, Lcom/yfvet/server/eol/EndOfLineService;->mAudioManager:Landroid/media/AudioManager;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "geq_preset="

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v4}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Landroid/media/AudioManager;->setParameters(Ljava/lang/String;)V

    .line 313
    iget-object v8, v0, Lcom/yfvet/server/eol/dto/EolAudioTest;->mService:Lcom/yfvet/server/eol/EndOfLineService;

    iget-object v8, v8, Lcom/yfvet/server/eol/EndOfLineService;->mAudioManager:Landroid/media/AudioManager;

    const-string v9, "geq_preset"

    invoke-virtual {v8, v9}, Landroid/media/AudioManager;->getParameters(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 314
    .restart local v8    # "result":Ljava/lang/String;
    invoke-virtual {v8, v15}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v9

    .line 315
    .restart local v9    # "s":[Ljava/lang/String;
    aget-object v10, v9, v11

    invoke-static {v10}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    .line 317
    if-ne v4, v3, :cond_2a

    .line 318
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "EQ Setting Flat: "

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_f

    .line 320
    :cond_2a
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "EQ Setting Flat: "

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 323
    :goto_f
    const/4 v10, 0x3

    new-array v12, v10, [B

    .line 324
    .restart local v12    # "SendData":[B
    const/4 v10, 0x4

    const/4 v13, 0x0

    aput-byte v10, v12, v13

    .line 325
    const/16 v10, 0x15

    aput-byte v10, v12, v11

    .line 326
    if-ne v4, v3, :cond_2b

    .line 327
    const/4 v10, 0x2

    aput-byte v11, v12, v10

    goto :goto_10

    .line 329
    :cond_2b
    const/4 v10, 0x2

    aput-byte v13, v12, v10

    .line 332
    :goto_10
    iget-boolean v10, v0, Lcom/yfvet/server/eol/dto/EolAudioTest;->DBUG:Z

    if-eqz v10, :cond_2c

    .line 333
    sget-object v10, Lcom/yfvet/server/eol/dto/EolAudioTest;->TAG:Ljava/lang/String;

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "AUDIOTest.EQ Setting Flat SendData = "

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v13, v12, v13

    invoke-virtual {v14, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v11, v12, v11

    invoke-virtual {v14, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v7, 0x2

    aget-byte v7, v12, v7

    invoke-virtual {v14, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v10, v7}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 335
    :cond_2c
    iget-object v7, v0, Lcom/yfvet/server/eol/dto/EolAudioTest;->mDbus:Lcom/yfvet/javadbus/Dbus;

    const/4 v10, 0x3

    invoke-virtual {v7, v6, v5, v10, v12}, Lcom/yfvet/javadbus/Dbus;->Send(Ljava/lang/String;Ljava/lang/String;I[B)Z

    .line 336
    .end local v3    # "ret_mode":I
    .end local v4    # "mode":I
    .end local v8    # "result":Ljava/lang/String;
    .end local v9    # "s":[Ljava/lang/String;
    .end local v12    # "SendData":[B
    goto/16 :goto_19

    :cond_2d
    array-length v3, v1

    const/16 v4, 0x9

    const/4 v8, 0x2

    if-ne v3, v8, :cond_2f

    const/4 v3, 0x0

    aget-byte v8, v1, v3

    const/4 v3, 0x4

    if-ne v8, v3, :cond_2f

    aget-byte v3, v1, v11

    if-ne v3, v4, :cond_2f

    .line 337
    const/4 v3, 0x0

    .line 338
    .local v3, "ret_balance_level":I
    iget-object v8, v0, Lcom/yfvet/server/eol/dto/EolAudioTest;->mService:Lcom/yfvet/server/eol/EndOfLineService;

    iget-object v8, v8, Lcom/yfvet/server/eol/EndOfLineService;->mAudioManager:Landroid/media/AudioManager;

    const-string v9, "balance"

    invoke-virtual {v8, v9}, Landroid/media/AudioManager;->getParameters(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 339
    .restart local v8    # "result":Ljava/lang/String;
    invoke-virtual {v8, v15}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v9

    .line 340
    .restart local v9    # "s":[Ljava/lang/String;
    aget-object v10, v9, v11

    invoke-static {v10}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    .line 342
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "getBalanceLevel: "

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 344
    const/4 v10, 0x3

    new-array v12, v10, [B

    .line 345
    .restart local v12    # "SendData":[B
    const/4 v10, 0x4

    const/4 v13, 0x0

    aput-byte v10, v12, v13

    .line 346
    aput-byte v4, v12, v11

    .line 347
    int-to-byte v4, v3

    const/4 v10, 0x2

    aput-byte v4, v12, v10

    .line 349
    iget-boolean v4, v0, Lcom/yfvet/server/eol/dto/EolAudioTest;->DBUG:Z

    if-eqz v4, :cond_2e

    .line 350
    sget-object v4, Lcom/yfvet/server/eol/dto/EolAudioTest;->TAG:Ljava/lang/String;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "AUDIOTest.getBalanceLevel SendData = "

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v13, 0x0

    aget-byte v13, v12, v13

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v11, v12, v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v7, 0x2

    aget-byte v7, v12, v7

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v4, v7}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 352
    :cond_2e
    iget-object v4, v0, Lcom/yfvet/server/eol/dto/EolAudioTest;->mDbus:Lcom/yfvet/javadbus/Dbus;

    const/4 v10, 0x3

    invoke-virtual {v4, v6, v5, v10, v12}, Lcom/yfvet/javadbus/Dbus;->Send(Ljava/lang/String;Ljava/lang/String;I[B)Z

    .line 353
    .end local v3    # "ret_balance_level":I
    .end local v8    # "result":Ljava/lang/String;
    .end local v9    # "s":[Ljava/lang/String;
    .end local v12    # "SendData":[B
    goto/16 :goto_19

    .line 336
    :cond_2f
    const/4 v10, 0x3

    .line 353
    array-length v3, v1

    if-ne v3, v10, :cond_33

    const/4 v3, 0x0

    aget-byte v8, v1, v3

    const/4 v3, 0x4

    if-ne v8, v3, :cond_33

    aget-byte v3, v1, v11

    const/16 v8, 0xa

    if-ne v3, v8, :cond_33

    .line 354
    const/4 v3, 0x2

    aget-byte v4, v1, v3

    .line 355
    .local v4, "BalanceLevel":I
    const/4 v3, 0x0

    .line 356
    .restart local v3    # "ret_balance_level":I
    iget-object v8, v0, Lcom/yfvet/server/eol/dto/EolAudioTest;->mService:Lcom/yfvet/server/eol/EndOfLineService;

    iget-object v8, v8, Lcom/yfvet/server/eol/EndOfLineService;->mAudioManager:Landroid/media/AudioManager;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "balance="

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v4}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Landroid/media/AudioManager;->setParameters(Ljava/lang/String;)V

    .line 357
    iget-object v8, v0, Lcom/yfvet/server/eol/dto/EolAudioTest;->mService:Lcom/yfvet/server/eol/EndOfLineService;

    iget-object v8, v8, Lcom/yfvet/server/eol/EndOfLineService;->mAudioManager:Landroid/media/AudioManager;

    const-string v9, "balance"

    invoke-virtual {v8, v9}, Landroid/media/AudioManager;->getParameters(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 358
    .restart local v8    # "result":Ljava/lang/String;
    invoke-virtual {v8, v15}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v9

    .line 359
    .restart local v9    # "s":[Ljava/lang/String;
    aget-object v10, v9, v11

    invoke-static {v10}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    .line 361
    if-ne v4, v3, :cond_30

    .line 362
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "setBalanceLevel: "

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_11

    .line 364
    :cond_30
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "setBalanceLevel: "

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 367
    :goto_11
    const/4 v10, 0x3

    new-array v12, v10, [B

    .line 368
    .restart local v12    # "SendData":[B
    const/4 v10, 0x4

    const/4 v13, 0x0

    aput-byte v10, v12, v13

    .line 369
    const/16 v10, 0xe

    aput-byte v10, v12, v11

    .line 370
    if-ne v4, v3, :cond_31

    .line 371
    const/4 v10, 0x2

    aput-byte v11, v12, v10

    goto :goto_12

    .line 373
    :cond_31
    const/4 v10, 0x2

    aput-byte v13, v12, v10

    .line 376
    :goto_12
    iget-boolean v10, v0, Lcom/yfvet/server/eol/dto/EolAudioTest;->DBUG:Z

    if-eqz v10, :cond_32

    .line 377
    sget-object v10, Lcom/yfvet/server/eol/dto/EolAudioTest;->TAG:Ljava/lang/String;

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "AUDIOTest.setBalanceLevel SendData = "

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v13, v12, v13

    invoke-virtual {v14, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v11, v12, v11

    invoke-virtual {v14, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v7, 0x2

    aget-byte v7, v12, v7

    invoke-virtual {v14, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v10, v7}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 379
    :cond_32
    iget-object v7, v0, Lcom/yfvet/server/eol/dto/EolAudioTest;->mDbus:Lcom/yfvet/javadbus/Dbus;

    const/4 v10, 0x3

    invoke-virtual {v7, v6, v5, v10, v12}, Lcom/yfvet/javadbus/Dbus;->Send(Ljava/lang/String;Ljava/lang/String;I[B)Z

    .line 380
    .end local v3    # "ret_balance_level":I
    .end local v4    # "BalanceLevel":I
    .end local v8    # "result":Ljava/lang/String;
    .end local v9    # "s":[Ljava/lang/String;
    .end local v12    # "SendData":[B
    goto/16 :goto_19

    :cond_33
    array-length v3, v1

    const/4 v8, 0x2

    if-ne v3, v8, :cond_35

    const/4 v3, 0x0

    aget-byte v8, v1, v3

    const/4 v3, 0x4

    if-ne v8, v3, :cond_35

    aget-byte v3, v1, v11

    const/16 v8, 0xb

    if-ne v3, v8, :cond_35

    .line 381
    const/4 v3, 0x0

    .line 382
    .local v3, "ret_Fader_level":I
    iget-object v8, v0, Lcom/yfvet/server/eol/dto/EolAudioTest;->mService:Lcom/yfvet/server/eol/EndOfLineService;

    iget-object v8, v8, Lcom/yfvet/server/eol/EndOfLineService;->mAudioManager:Landroid/media/AudioManager;

    const-string v9, "fader"

    invoke-virtual {v8, v9}, Landroid/media/AudioManager;->getParameters(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 383
    .restart local v8    # "result":Ljava/lang/String;
    invoke-virtual {v8, v15}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v9

    .line 384
    .restart local v9    # "s":[Ljava/lang/String;
    aget-object v10, v9, v11

    invoke-static {v10}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    .line 386
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "getFaderLevel: "

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 388
    const/4 v10, 0x3

    new-array v12, v10, [B

    .line 389
    .restart local v12    # "SendData":[B
    const/4 v10, 0x4

    const/4 v13, 0x0

    aput-byte v10, v12, v13

    .line 390
    aput-byte v4, v12, v11

    .line 391
    int-to-byte v4, v3

    const/4 v10, 0x2

    aput-byte v4, v12, v10

    .line 393
    iget-boolean v4, v0, Lcom/yfvet/server/eol/dto/EolAudioTest;->DBUG:Z

    if-eqz v4, :cond_34

    .line 394
    sget-object v4, Lcom/yfvet/server/eol/dto/EolAudioTest;->TAG:Ljava/lang/String;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "AUDIOTest.getFaderLevel SendData = "

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v13, 0x0

    aget-byte v13, v12, v13

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v11, v12, v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v7, 0x2

    aget-byte v7, v12, v7

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v4, v7}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 396
    :cond_34
    iget-object v4, v0, Lcom/yfvet/server/eol/dto/EolAudioTest;->mDbus:Lcom/yfvet/javadbus/Dbus;

    const/4 v10, 0x3

    invoke-virtual {v4, v6, v5, v10, v12}, Lcom/yfvet/javadbus/Dbus;->Send(Ljava/lang/String;Ljava/lang/String;I[B)Z

    .line 397
    .end local v3    # "ret_Fader_level":I
    .end local v8    # "result":Ljava/lang/String;
    .end local v9    # "s":[Ljava/lang/String;
    .end local v12    # "SendData":[B
    goto/16 :goto_19

    .line 380
    :cond_35
    const/4 v10, 0x3

    .line 397
    array-length v3, v1

    if-ne v3, v10, :cond_39

    const/4 v3, 0x0

    aget-byte v8, v1, v3

    const/4 v3, 0x4

    if-ne v8, v3, :cond_39

    aget-byte v3, v1, v11

    const/16 v8, 0xc

    if-ne v3, v8, :cond_39

    .line 398
    const/4 v3, 0x2

    aget-byte v4, v1, v3

    .line 399
    .local v4, "FaderLevel":I
    const/4 v3, 0x0

    .line 400
    .restart local v3    # "ret_Fader_level":I
    iget-object v8, v0, Lcom/yfvet/server/eol/dto/EolAudioTest;->mService:Lcom/yfvet/server/eol/EndOfLineService;

    iget-object v8, v8, Lcom/yfvet/server/eol/EndOfLineService;->mAudioManager:Landroid/media/AudioManager;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "fader="

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v4}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Landroid/media/AudioManager;->setParameters(Ljava/lang/String;)V

    .line 401
    iget-object v8, v0, Lcom/yfvet/server/eol/dto/EolAudioTest;->mService:Lcom/yfvet/server/eol/EndOfLineService;

    iget-object v8, v8, Lcom/yfvet/server/eol/EndOfLineService;->mAudioManager:Landroid/media/AudioManager;

    const-string v9, "fader"

    invoke-virtual {v8, v9}, Landroid/media/AudioManager;->getParameters(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 402
    .restart local v8    # "result":Ljava/lang/String;
    invoke-virtual {v8, v15}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v9

    .line 403
    .restart local v9    # "s":[Ljava/lang/String;
    aget-object v10, v9, v11

    invoke-static {v10}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    .line 405
    if-ne v4, v3, :cond_36

    .line 406
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "setFaderLevel: "

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_13

    .line 408
    :cond_36
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "setFaderLevel: "

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 411
    :goto_13
    const/4 v10, 0x3

    new-array v12, v10, [B

    .line 412
    .restart local v12    # "SendData":[B
    const/4 v10, 0x4

    const/4 v13, 0x0

    aput-byte v10, v12, v13

    .line 413
    const/16 v10, 0xe

    aput-byte v10, v12, v11

    .line 414
    if-ne v4, v3, :cond_37

    .line 415
    const/4 v10, 0x2

    aput-byte v11, v12, v10

    goto :goto_14

    .line 417
    :cond_37
    const/4 v10, 0x2

    aput-byte v13, v12, v10

    .line 420
    :goto_14
    iget-boolean v10, v0, Lcom/yfvet/server/eol/dto/EolAudioTest;->DBUG:Z

    if-eqz v10, :cond_38

    .line 421
    sget-object v10, Lcom/yfvet/server/eol/dto/EolAudioTest;->TAG:Ljava/lang/String;

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "AUDIOTest.setFaderLevel SendData = "

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v13, v12, v13

    invoke-virtual {v14, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v11, v12, v11

    invoke-virtual {v14, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v7, 0x2

    aget-byte v7, v12, v7

    invoke-virtual {v14, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v10, v7}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 423
    :cond_38
    iget-object v7, v0, Lcom/yfvet/server/eol/dto/EolAudioTest;->mDbus:Lcom/yfvet/javadbus/Dbus;

    const/4 v10, 0x3

    invoke-virtual {v7, v6, v5, v10, v12}, Lcom/yfvet/javadbus/Dbus;->Send(Ljava/lang/String;Ljava/lang/String;I[B)Z

    .line 424
    .end local v3    # "ret_Fader_level":I
    .end local v4    # "FaderLevel":I
    .end local v8    # "result":Ljava/lang/String;
    .end local v9    # "s":[Ljava/lang/String;
    .end local v12    # "SendData":[B
    goto/16 :goto_19

    :cond_39
    array-length v3, v1

    const/4 v8, 0x2

    if-ne v3, v8, :cond_3d

    const/4 v3, 0x0

    aget-byte v8, v1, v3

    const/4 v3, 0x4

    if-ne v8, v3, :cond_3d

    aget-byte v3, v1, v11

    const/16 v8, 0xf

    if-ne v3, v8, :cond_3d

    .line 425
    const/4 v3, 0x0

    .line 426
    .local v3, "ret_loudness_level":Z
    iget-object v8, v0, Lcom/yfvet/server/eol/dto/EolAudioTest;->mService:Lcom/yfvet/server/eol/EndOfLineService;

    iget-object v8, v8, Lcom/yfvet/server/eol/EndOfLineService;->mAudioManager:Landroid/media/AudioManager;

    const-string v9, "loudness"

    invoke-virtual {v8, v9}, Landroid/media/AudioManager;->getParameters(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 427
    .restart local v8    # "result":Ljava/lang/String;
    invoke-virtual {v8, v15}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v9

    .line 428
    .restart local v9    # "s":[Ljava/lang/String;
    aget-object v10, v9, v11

    invoke-static {v10}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v3

    .line 430
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "getLoudnessStatus: "

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v3}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 432
    const/4 v10, 0x3

    new-array v12, v10, [B

    .line 433
    .restart local v12    # "SendData":[B
    const/4 v10, 0x4

    const/4 v13, 0x0

    aput-byte v10, v12, v13

    .line 434
    aput-byte v4, v12, v11

    .line 435
    if-ne v3, v11, :cond_3a

    .line 436
    const/4 v4, 0x2

    aput-byte v11, v12, v4

    goto :goto_15

    .line 438
    :cond_3a
    const/4 v4, 0x2

    aput-byte v13, v12, v4

    .line 441
    :goto_15
    iget-boolean v4, v0, Lcom/yfvet/server/eol/dto/EolAudioTest;->DBUG:Z

    if-eqz v4, :cond_3b

    .line 442
    sget-object v4, Lcom/yfvet/server/eol/dto/EolAudioTest;->TAG:Ljava/lang/String;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "AUDIOTest.getLoudnessStatus SendData = "

    invoke-virtual {v10, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v13, v12, v13

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v11, v12, v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v7, 0x2

    aget-byte v7, v12, v7

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v4, v7}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 444
    :cond_3b
    iget-object v4, v0, Lcom/yfvet/server/eol/dto/EolAudioTest;->mDbus:Lcom/yfvet/javadbus/Dbus;

    const/4 v10, 0x3

    invoke-virtual {v4, v6, v5, v10, v12}, Lcom/yfvet/javadbus/Dbus;->Send(Ljava/lang/String;Ljava/lang/String;I[B)Z

    .line 445
    .end local v3    # "ret_loudness_level":Z
    .end local v8    # "result":Ljava/lang/String;
    .end local v9    # "s":[Ljava/lang/String;
    .end local v12    # "SendData":[B
    :cond_3c
    goto/16 :goto_19

    .line 424
    :cond_3d
    const/4 v10, 0x3

    .line 445
    array-length v3, v1

    if-ne v3, v10, :cond_3c

    const/4 v3, 0x0

    aget-byte v4, v1, v3

    const/4 v3, 0x4

    if-ne v4, v3, :cond_3c

    aget-byte v3, v1, v11

    const/16 v4, 0x10

    if-ne v3, v4, :cond_3c

    .line 446
    const/4 v3, 0x2

    aget-byte v4, v1, v3

    .line 447
    .local v4, "LoudnessStatus":I
    const/4 v3, 0x0

    .line 448
    .local v3, "originStatus":Z
    const/4 v8, 0x0

    .line 449
    .local v8, "ret_loudness_status":Z
    if-ne v4, v11, :cond_3e

    .line 450
    const/4 v3, 0x1

    .line 451
    iget-object v9, v0, Lcom/yfvet/server/eol/dto/EolAudioTest;->mService:Lcom/yfvet/server/eol/EndOfLineService;

    iget-object v9, v9, Lcom/yfvet/server/eol/EndOfLineService;->mAudioManager:Landroid/media/AudioManager;

    const-string v10, "loudness=true"

    invoke-virtual {v9, v10}, Landroid/media/AudioManager;->setParameters(Ljava/lang/String;)V

    goto :goto_16

    .line 453
    :cond_3e
    const/4 v3, 0x0

    .line 454
    iget-object v9, v0, Lcom/yfvet/server/eol/dto/EolAudioTest;->mService:Lcom/yfvet/server/eol/EndOfLineService;

    iget-object v9, v9, Lcom/yfvet/server/eol/EndOfLineService;->mAudioManager:Landroid/media/AudioManager;

    const-string v10, "loudness=false"

    invoke-virtual {v9, v10}, Landroid/media/AudioManager;->setParameters(Ljava/lang/String;)V

    .line 456
    :goto_16
    iget-object v9, v0, Lcom/yfvet/server/eol/dto/EolAudioTest;->mService:Lcom/yfvet/server/eol/EndOfLineService;

    iget-object v9, v9, Lcom/yfvet/server/eol/EndOfLineService;->mAudioManager:Landroid/media/AudioManager;

    const-string v10, "loudness"

    invoke-virtual {v9, v10}, Landroid/media/AudioManager;->getParameters(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 457
    .local v9, "result":Ljava/lang/String;
    invoke-virtual {v9, v15}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v10

    .line 458
    .local v10, "s":[Ljava/lang/String;
    aget-object v14, v10, v11

    invoke-static {v14}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v8

    .line 460
    if-ne v3, v8, :cond_3f

    .line 461
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "setLoudnessStatus: "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_17

    .line 463
    :cond_3f
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "setLoudnessStatus: "

    invoke-virtual {v12, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 466
    :goto_17
    const/4 v12, 0x3

    new-array v13, v12, [B

    .line 467
    .restart local v13    # "SendData":[B
    const/4 v12, 0x4

    const/4 v14, 0x0

    aput-byte v12, v13, v14

    .line 468
    const/16 v12, 0xe

    aput-byte v12, v13, v11

    .line 469
    if-ne v3, v8, :cond_40

    .line 470
    const/4 v12, 0x2

    aput-byte v11, v13, v12

    goto :goto_18

    .line 472
    :cond_40
    const/4 v12, 0x2

    aput-byte v14, v13, v12

    .line 475
    :goto_18
    iget-boolean v12, v0, Lcom/yfvet/server/eol/dto/EolAudioTest;->DBUG:Z

    if-eqz v12, :cond_41

    .line 476
    sget-object v12, Lcom/yfvet/server/eol/dto/EolAudioTest;->TAG:Ljava/lang/String;

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "AUDIOTest.setLoudnessStatus SendData = "

    invoke-virtual {v15, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v11, v13, v14

    invoke-virtual {v15, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v11, 0x1

    aget-byte v11, v13, v11

    invoke-virtual {v15, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v7, 0x2

    aget-byte v7, v13, v7

    invoke-virtual {v15, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v12, v7}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 478
    :cond_41
    iget-object v7, v0, Lcom/yfvet/server/eol/dto/EolAudioTest;->mDbus:Lcom/yfvet/javadbus/Dbus;

    const/4 v11, 0x3

    invoke-virtual {v7, v6, v5, v11, v13}, Lcom/yfvet/javadbus/Dbus;->Send(Ljava/lang/String;Ljava/lang/String;I[B)Z

    .line 482
    .end local v3    # "originStatus":Z
    .end local v4    # "LoudnessStatus":I
    .end local v8    # "ret_loudness_status":Z
    .end local v9    # "result":Ljava/lang/String;
    .end local v10    # "s":[Ljava/lang/String;
    .end local v13    # "SendData":[B
    :goto_19
    iget-boolean v3, v0, Lcom/yfvet/server/eol/dto/EolAudioTest;->is_audio_source_control:Z

    if-eqz v3, :cond_42

    return-void

    .line 483
    :cond_42
    return-void
.end method

.method public setDbus(Lcom/yfvet/server/eol/EndOfLineService;Lcom/yfvet/javadbus/Dbus;)V
    .locals 0
    .param p1, "service"    # Lcom/yfvet/server/eol/EndOfLineService;
    .param p2, "dbus"    # Lcom/yfvet/javadbus/Dbus;

    .line 42
    iput-object p1, p0, Lcom/yfvet/server/eol/dto/EolAudioTest;->mService:Lcom/yfvet/server/eol/EndOfLineService;

    .line 43
    iput-object p2, p0, Lcom/yfvet/server/eol/dto/EolAudioTest;->mDbus:Lcom/yfvet/javadbus/Dbus;

    .line 44
    return-void
.end method
