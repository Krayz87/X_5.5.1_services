.class public Lcom/yfvet/server/eol/dto/EolMediaTest;
.super Ljava/lang/Object;
.source "EolMediaTest.java"

# interfaces
.implements Lcom/yfvet/server/eol/dto/EolReceiver;


# static fields
.field private static final ACTION_EOL_MP3_SD_FORWARD_REWIND:Ljava/lang/String; = "ACTION_EOL_MP3_SD_FORWARD_REWIND"

.field private static final ACTION_EOL_MP3_SD_PLAY_MODE:Ljava/lang/String; = "ACTION_EOL_MP3_SD_PLAY_MODE"

.field private static final ACTION_EOL_MP3_SD_PLAY_PAUSE:Ljava/lang/String; = "ACTION_EOL_MP3_SD_PLAY_PAUSE"

.field private static final ACTION_EOL_MP3_SD_PLAY_PAUSE_30:Ljava/lang/String; = "ACTION_EOL_MP3_SD_PLAY_PAUSE_30"

.field private static final ACTION_EOL_MP3_SD_SKIP_TRACK:Ljava/lang/String; = "ACTION_EOL_MP3_SD_SKIP_TRACK"

.field private static final ACTION_EOL_MP3_SD_SKIP_TRACK_30:Ljava/lang/String; = "ACTION_EOL_MP3_SD_SKIP_TRACK_30"

.field private static final ACTION_MP4_UPDATE_PLAY_CONTROL:Ljava/lang/String; = "ACTION_MP4_UPDATE_PLAY_CONTROL"

.field private static final TAG:Ljava/lang/String;


# instance fields
.field private DBUG:Z

.field mContext:Landroid/content/Context;

.field mDbus:Lcom/yfvet/javadbus/Dbus;

.field mService:Lcom/yfvet/server/eol/EndOfLineService;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 30
    const-class v0, Lcom/yfvet/server/eol/dto/EolMediaTest;

    .line 31
    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/yfvet/server/eol/dto/EolMediaTest;->TAG:Ljava/lang/String;

    .line 30
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 41
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/yfvet/server/eol/dto/EolMediaTest;->DBUG:Z

    .line 43
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/yfvet/server/eol/dto/EolMediaTest;->mContext:Landroid/content/Context;

    .line 44
    iput-object v0, p0, Lcom/yfvet/server/eol/dto/EolMediaTest;->mService:Lcom/yfvet/server/eol/EndOfLineService;

    .line 45
    iput-object v0, p0, Lcom/yfvet/server/eol/dto/EolMediaTest;->mDbus:Lcom/yfvet/javadbus/Dbus;

    .line 53
    iput-object p1, p0, Lcom/yfvet/server/eol/dto/EolMediaTest;->mContext:Landroid/content/Context;

    .line 54
    return-void
.end method


# virtual methods
.method public handleEolCommand(I[B)V
    .locals 9
    .param p1, "len"    # I
    .param p2, "pl"    # [B

    .line 59
    iget-boolean v0, p0, Lcom/yfvet/server/eol/dto/EolMediaTest;->DBUG:Z

    if-eqz v0, :cond_0

    sget-object v0, Lcom/yfvet/server/eol/dto/EolMediaTest;->TAG:Ljava/lang/String;

    const-string v1, "handle Media EOL Test"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 60
    :cond_0
    if-nez p2, :cond_1

    .line 61
    sget-object v0, Lcom/yfvet/server/eol/dto/EolMediaTest;->TAG:Ljava/lang/String;

    const-string v1, "pl is not right"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 63
    return-void

    .line 65
    :cond_1
    array-length v0, p2

    const/4 v1, 0x5

    const/4 v2, 0x3

    const/4 v3, 0x0

    const/4 v4, 0x2

    const/4 v5, 0x1

    if-ne v0, v2, :cond_3

    aget-byte v0, p2, v3

    if-ne v0, v1, :cond_3

    aget-byte v0, p2, v5

    const/16 v6, 0xa

    if-ne v0, v6, :cond_3

    .line 66
    aget-byte v0, p2, v4

    .line 67
    .local v0, "play_status":I
    new-instance v1, Landroid/content/Intent;

    const-string v2, "ACTION_MP4_UPDATE_PLAY_CONTROL"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 68
    .local v1, "intent":Landroid/content/Intent;
    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 69
    iget-object v2, p0, Lcom/yfvet/server/eol/dto/EolMediaTest;->mContext:Landroid/content/Context;

    invoke-virtual {v2, v1}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    .line 70
    iget-boolean v2, p0, Lcom/yfvet/server/eol/dto/EolMediaTest;->DBUG:Z

    if-eqz v2, :cond_2

    sget-object v2, Lcom/yfvet/server/eol/dto/EolMediaTest;->TAG:Ljava/lang/String;

    const-string v3, "mediaPlayer.ACTION_MP4_UPDATE_PLAY_CONTROL"

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 71
    .end local v0    # "play_status":I
    .end local v1    # "intent":Landroid/content/Intent;
    :cond_2
    goto/16 :goto_2

    :cond_3
    array-length v0, p2

    const-string v6, "mediaPlayer.ACTION_EOL_MP3_SD_PLAY_PAUSE"

    if-ne v0, v2, :cond_5

    aget-byte v0, p2, v3

    if-ne v0, v1, :cond_5

    aget-byte v0, p2, v5

    if-ne v0, v5, :cond_5

    .line 72
    aget-byte v0, p2, v4

    .line 73
    .restart local v0    # "play_status":I
    new-instance v1, Landroid/content/Intent;

    const-string v2, "ACTION_EOL_MP3_SD_PLAY_PAUSE"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 74
    .restart local v1    # "intent":Landroid/content/Intent;
    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 75
    iget-object v2, p0, Lcom/yfvet/server/eol/dto/EolMediaTest;->mContext:Landroid/content/Context;

    invoke-virtual {v2, v1}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    .line 76
    iget-boolean v2, p0, Lcom/yfvet/server/eol/dto/EolMediaTest;->DBUG:Z

    if-eqz v2, :cond_4

    sget-object v2, Lcom/yfvet/server/eol/dto/EolMediaTest;->TAG:Ljava/lang/String;

    invoke-static {v2, v6}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 77
    .end local v0    # "play_status":I
    .end local v1    # "intent":Landroid/content/Intent;
    :cond_4
    goto/16 :goto_2

    :cond_5
    array-length v0, p2

    if-ne v0, v2, :cond_7

    aget-byte v0, p2, v3

    if-ne v0, v1, :cond_7

    aget-byte v0, p2, v5

    if-ne v0, v4, :cond_7

    .line 78
    aget-byte v0, p2, v4

    .line 79
    .restart local v0    # "play_status":I
    new-instance v1, Landroid/content/Intent;

    const-string v2, "ACTION_EOL_MP3_SD_PLAY_MODE"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 80
    .restart local v1    # "intent":Landroid/content/Intent;
    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 81
    iget-object v2, p0, Lcom/yfvet/server/eol/dto/EolMediaTest;->mContext:Landroid/content/Context;

    invoke-virtual {v2, v1}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    .line 82
    iget-boolean v2, p0, Lcom/yfvet/server/eol/dto/EolMediaTest;->DBUG:Z

    if-eqz v2, :cond_6

    sget-object v2, Lcom/yfvet/server/eol/dto/EolMediaTest;->TAG:Ljava/lang/String;

    invoke-static {v2, v6}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 84
    .end local v0    # "play_status":I
    .end local v1    # "intent":Landroid/content/Intent;
    :cond_6
    goto/16 :goto_2

    :cond_7
    array-length v0, p2

    const-string v6, "mediaPlayer.ACTION_EOL_MP3_SD_SKIP_TRACK"

    if-ne v0, v2, :cond_9

    aget-byte v0, p2, v3

    if-ne v0, v1, :cond_9

    aget-byte v0, p2, v5

    if-ne v0, v2, :cond_9

    .line 85
    aget-byte v0, p2, v4

    .line 86
    .restart local v0    # "play_status":I
    new-instance v1, Landroid/content/Intent;

    const-string v2, "ACTION_EOL_MP3_SD_FORWARD_REWIND"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 87
    .restart local v1    # "intent":Landroid/content/Intent;
    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 88
    iget-object v2, p0, Lcom/yfvet/server/eol/dto/EolMediaTest;->mContext:Landroid/content/Context;

    invoke-virtual {v2, v1}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    .line 89
    iget-boolean v2, p0, Lcom/yfvet/server/eol/dto/EolMediaTest;->DBUG:Z

    if-eqz v2, :cond_8

    sget-object v2, Lcom/yfvet/server/eol/dto/EolMediaTest;->TAG:Ljava/lang/String;

    invoke-static {v2, v6}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 90
    .end local v0    # "play_status":I
    .end local v1    # "intent":Landroid/content/Intent;
    :cond_8
    goto/16 :goto_2

    :cond_9
    array-length v0, p2

    if-ne v0, v2, :cond_b

    aget-byte v0, p2, v3

    if-ne v0, v1, :cond_b

    aget-byte v0, p2, v5

    const/4 v7, 0x4

    if-ne v0, v7, :cond_b

    .line 91
    aget-byte v0, p2, v4

    .line 92
    .restart local v0    # "play_status":I
    new-instance v1, Landroid/content/Intent;

    const-string v2, "ACTION_EOL_MP3_SD_SKIP_TRACK"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 93
    .restart local v1    # "intent":Landroid/content/Intent;
    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 94
    iget-object v2, p0, Lcom/yfvet/server/eol/dto/EolMediaTest;->mContext:Landroid/content/Context;

    invoke-virtual {v2, v1}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    .line 95
    iget-boolean v2, p0, Lcom/yfvet/server/eol/dto/EolMediaTest;->DBUG:Z

    if-eqz v2, :cond_a

    sget-object v2, Lcom/yfvet/server/eol/dto/EolMediaTest;->TAG:Ljava/lang/String;

    invoke-static {v2, v6}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 96
    .end local v0    # "play_status":I
    .end local v1    # "intent":Landroid/content/Intent;
    :cond_a
    goto/16 :goto_2

    :cond_b
    array-length v0, p2

    if-ne v0, v2, :cond_d

    aget-byte v0, p2, v3

    if-ne v0, v1, :cond_d

    aget-byte v0, p2, v5

    const/16 v6, 0x81

    if-ne v0, v6, :cond_d

    .line 97
    aget-byte v0, p2, v4

    .line 98
    .restart local v0    # "play_status":I
    new-instance v1, Landroid/content/Intent;

    const-string v2, "ACTION_EOL_MP3_SD_PLAY_PAUSE_30"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 99
    .restart local v1    # "intent":Landroid/content/Intent;
    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 100
    iget-object v2, p0, Lcom/yfvet/server/eol/dto/EolMediaTest;->mContext:Landroid/content/Context;

    invoke-virtual {v2, v1}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    .line 101
    iget-boolean v2, p0, Lcom/yfvet/server/eol/dto/EolMediaTest;->DBUG:Z

    if-eqz v2, :cond_c

    sget-object v2, Lcom/yfvet/server/eol/dto/EolMediaTest;->TAG:Ljava/lang/String;

    const-string v3, "mediaPlayer.ACTION_EOL_MP3_SD_PLAY_PAUSE_30"

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 102
    .end local v0    # "play_status":I
    .end local v1    # "intent":Landroid/content/Intent;
    :cond_c
    goto/16 :goto_2

    :cond_d
    array-length v0, p2

    if-ne v0, v2, :cond_e

    aget-byte v0, p2, v3

    if-ne v0, v1, :cond_e

    aget-byte v0, p2, v5

    const/16 v6, 0x84

    if-ne v0, v6, :cond_e

    .line 103
    aget-byte v0, p2, v4

    .line 104
    .restart local v0    # "play_status":I
    new-instance v1, Landroid/content/Intent;

    const-string v2, "ACTION_EOL_MP3_SD_SKIP_TRACK_30"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 105
    .restart local v1    # "intent":Landroid/content/Intent;
    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 106
    iget-object v2, p0, Lcom/yfvet/server/eol/dto/EolMediaTest;->mContext:Landroid/content/Context;

    invoke-virtual {v2, v1}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    .line 107
    iget-boolean v2, p0, Lcom/yfvet/server/eol/dto/EolMediaTest;->DBUG:Z

    if-eqz v2, :cond_11

    sget-object v2, Lcom/yfvet/server/eol/dto/EolMediaTest;->TAG:Ljava/lang/String;

    const-string v3, "mediaPlayer.ACTION_EOL_MP3_SD_SKIP_TRACK_30"

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 108
    .end local v0    # "play_status":I
    .end local v1    # "intent":Landroid/content/Intent;
    :cond_e
    array-length v0, p2

    if-ne v0, v4, :cond_11

    aget-byte v0, p2, v3

    if-ne v0, v1, :cond_11

    aget-byte v0, p2, v5

    const/16 v6, 0xb

    if-ne v0, v6, :cond_11

    .line 109
    iget-object v0, p0, Lcom/yfvet/server/eol/dto/EolMediaTest;->mService:Lcom/yfvet/server/eol/EndOfLineService;

    iget-object v0, v0, Lcom/yfvet/server/eol/EndOfLineService;->utils:Lcom/yfvet/server/eol/dto/EolToolTest;

    invoke-virtual {v0}, Lcom/yfvet/server/eol/dto/EolToolTest;->getAppleStatus()Z

    move-result v0

    .line 110
    .local v0, "ret":Z
    new-array v7, v2, [B

    .line 111
    .local v7, "SendData":[B
    aput-byte v1, v7, v3

    .line 112
    aput-byte v6, v7, v5

    .line 113
    if-ne v0, v5, :cond_f

    .line 114
    aput-byte v5, v7, v4

    goto :goto_0

    .line 116
    :cond_f
    aput-byte v3, v7, v4

    .line 119
    :goto_0
    iget-boolean v1, p0, Lcom/yfvet/server/eol/dto/EolMediaTest;->DBUG:Z

    if-eqz v1, :cond_10

    .line 120
    sget-object v1, Lcom/yfvet/server/eol/dto/EolMediaTest;->TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Get Apple CP3.0 Chip Status- SendData = "

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v3, v7, v3

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", "

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v5, v7, v5

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v3, v7, v4

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 121
    :cond_10
    iget-object v1, p0, Lcom/yfvet/server/eol/dto/EolMediaTest;->mDbus:Lcom/yfvet/javadbus/Dbus;

    const-string v3, "AI.eol.sigin"

    const-string v4, "Media_Response_Message"

    invoke-virtual {v1, v3, v4, v2, v7}, Lcom/yfvet/javadbus/Dbus;->Send(Ljava/lang/String;Ljava/lang/String;I[B)Z

    goto :goto_2

    .line 108
    .end local v0    # "ret":Z
    .end local v7    # "SendData":[B
    :cond_11
    :goto_1
    nop

    .line 123
    :goto_2
    return-void
.end method

.method public setDbus(Lcom/yfvet/server/eol/EndOfLineService;Lcom/yfvet/javadbus/Dbus;)V
    .locals 0
    .param p1, "service"    # Lcom/yfvet/server/eol/EndOfLineService;
    .param p2, "dbus"    # Lcom/yfvet/javadbus/Dbus;

    .line 48
    iput-object p1, p0, Lcom/yfvet/server/eol/dto/EolMediaTest;->mService:Lcom/yfvet/server/eol/EndOfLineService;

    .line 49
    iput-object p2, p0, Lcom/yfvet/server/eol/dto/EolMediaTest;->mDbus:Lcom/yfvet/javadbus/Dbus;

    .line 50
    return-void
.end method
