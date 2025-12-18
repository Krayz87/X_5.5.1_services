.class public Lcom/yfvet/server/eol/dto/EolRadioTest;
.super Ljava/lang/Object;
.source "EolRadioTest.java"

# interfaces
.implements Lcom/yfvet/server/eol/dto/EolReceiver;


# static fields
.field private static final TAG:Ljava/lang/String;


# instance fields
.field DATA_TYPE_OP_SEEK_NEXT:I

.field DATA_TYPE_OP_SEEK_PREV:I

.field private DBUG:Z

.field mContext:Landroid/content/Context;

.field mDbus:Lcom/yfvet/javadbus/Dbus;

.field mService:Lcom/yfvet/server/eol/EndOfLineService;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 30
    const-class v0, Lcom/yfvet/server/eol/dto/EolRadioTest;

    .line 31
    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/yfvet/server/eol/dto/EolRadioTest;->TAG:Ljava/lang/String;

    .line 30
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/yfvet/server/eol/dto/EolRadioTest;->DBUG:Z

    .line 34
    const/16 v0, 0xc

    iput v0, p0, Lcom/yfvet/server/eol/dto/EolRadioTest;->DATA_TYPE_OP_SEEK_NEXT:I

    .line 36
    const/16 v0, 0xd

    iput v0, p0, Lcom/yfvet/server/eol/dto/EolRadioTest;->DATA_TYPE_OP_SEEK_PREV:I

    .line 38
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/yfvet/server/eol/dto/EolRadioTest;->mContext:Landroid/content/Context;

    .line 39
    iput-object v0, p0, Lcom/yfvet/server/eol/dto/EolRadioTest;->mService:Lcom/yfvet/server/eol/EndOfLineService;

    .line 40
    iput-object v0, p0, Lcom/yfvet/server/eol/dto/EolRadioTest;->mDbus:Lcom/yfvet/javadbus/Dbus;

    .line 48
    iput-object p1, p0, Lcom/yfvet/server/eol/dto/EolRadioTest;->mContext:Landroid/content/Context;

    .line 49
    return-void
.end method


# virtual methods
.method public handleEolCommand(I[B)V
    .locals 8
    .param p1, "len"    # I
    .param p2, "pl"    # [B

    .line 53
    iget-boolean v0, p0, Lcom/yfvet/server/eol/dto/EolRadioTest;->DBUG:Z

    if-eqz v0, :cond_0

    sget-object v0, Lcom/yfvet/server/eol/dto/EolRadioTest;->TAG:Ljava/lang/String;

    const-string v1, "handle Radio EOL Test"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 54
    :cond_0
    if-nez p2, :cond_1

    .line 55
    sget-object v0, Lcom/yfvet/server/eol/dto/EolRadioTest;->TAG:Ljava/lang/String;

    const-string v1, "pl is not right"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 56
    return-void

    .line 58
    :cond_1
    array-length v0, p2

    const/4 v1, 0x2

    const/4 v2, 0x7

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-ne v0, v1, :cond_3

    aget-byte v0, p2, v3

    if-ne v0, v2, :cond_3

    aget-byte v0, p2, v4

    const/16 v5, 0xb

    if-ne v0, v5, :cond_3

    .line 59
    new-instance v0, Landroid/content/Intent;

    const-string v1, "ACTION_GET_FM_SIGNAL"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 60
    .local v0, "intent2":Landroid/content/Intent;
    iget-object v1, p0, Lcom/yfvet/server/eol/dto/EolRadioTest;->mContext:Landroid/content/Context;

    invoke-virtual {v1, v0}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    .line 61
    iget-boolean v1, p0, Lcom/yfvet/server/eol/dto/EolRadioTest;->DBUG:Z

    if-eqz v1, :cond_2

    sget-object v1, Lcom/yfvet/server/eol/dto/EolRadioTest;->TAG:Ljava/lang/String;

    const-string v2, "Radio.Set FM/AM Signal"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 62
    .end local v0    # "intent2":Landroid/content/Intent;
    :cond_2
    goto/16 :goto_1

    :cond_3
    array-length v0, p2

    const-string v5, "Radio.Set FM/AM SEEK"

    if-ne v0, v1, :cond_5

    aget-byte v0, p2, v3

    if-ne v0, v2, :cond_5

    aget-byte v0, p2, v4

    if-ne v0, v4, :cond_5

    .line 63
    new-instance v0, Landroid/content/Intent;

    const-string v1, "ACTION_GET_FM_STATUS"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 64
    .restart local v0    # "intent2":Landroid/content/Intent;
    iget-object v1, p0, Lcom/yfvet/server/eol/dto/EolRadioTest;->mContext:Landroid/content/Context;

    invoke-virtual {v1, v0}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    .line 65
    iget-boolean v1, p0, Lcom/yfvet/server/eol/dto/EolRadioTest;->DBUG:Z

    if-eqz v1, :cond_4

    sget-object v1, Lcom/yfvet/server/eol/dto/EolRadioTest;->TAG:Ljava/lang/String;

    invoke-static {v1, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 66
    .end local v0    # "intent2":Landroid/content/Intent;
    :cond_4
    goto/16 :goto_1

    :cond_5
    array-length v0, p2

    const/4 v6, 0x3

    if-ne v0, v6, :cond_7

    aget-byte v0, p2, v3

    if-ne v0, v2, :cond_7

    aget-byte v0, p2, v4

    const/16 v7, 0x9

    if-ne v0, v7, :cond_7

    .line 67
    aget-byte v0, p2, v1

    .line 68
    .local v0, "mode":I
    new-instance v1, Landroid/content/Intent;

    const-string v2, "ACTION_SET_FM_SEEK"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 69
    .local v1, "intent":Landroid/content/Intent;
    const-string v2, "dataType"

    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 70
    iget-object v2, p0, Lcom/yfvet/server/eol/dto/EolRadioTest;->mContext:Landroid/content/Context;

    invoke-virtual {v2, v1}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    .line 71
    iget-boolean v2, p0, Lcom/yfvet/server/eol/dto/EolRadioTest;->DBUG:Z

    if-eqz v2, :cond_6

    sget-object v2, Lcom/yfvet/server/eol/dto/EolRadioTest;->TAG:Ljava/lang/String;

    invoke-static {v2, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 72
    .end local v0    # "mode":I
    .end local v1    # "intent":Landroid/content/Intent;
    :cond_6
    goto :goto_1

    :cond_7
    array-length v0, p2

    if-ne v0, v6, :cond_8

    aget-byte v0, p2, v3

    if-ne v0, v2, :cond_8

    aget-byte v0, p2, v4

    const/4 v5, 0x5

    if-ne v0, v5, :cond_8

    .line 73
    new-instance v0, Landroid/content/Intent;

    const-string v1, "ACTION_SET_FM_BANK"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 74
    .local v0, "intent2":Landroid/content/Intent;
    iget-object v1, p0, Lcom/yfvet/server/eol/dto/EolRadioTest;->mContext:Landroid/content/Context;

    invoke-virtual {v1, v0}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    .line 75
    iget-boolean v1, p0, Lcom/yfvet/server/eol/dto/EolRadioTest;->DBUG:Z

    if-eqz v1, :cond_9

    sget-object v1, Lcom/yfvet/server/eol/dto/EolRadioTest;->TAG:Ljava/lang/String;

    const-string v2, "Radio.Set FM/AM Bank"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 76
    .end local v0    # "intent2":Landroid/content/Intent;
    :cond_8
    array-length v0, p2

    const/4 v5, 0x4

    if-ne v0, v5, :cond_9

    aget-byte v0, p2, v3

    if-ne v0, v2, :cond_9

    aget-byte v0, p2, v4

    if-ne v0, v6, :cond_9

    .line 77
    new-array v0, v6, [B

    .line 78
    .local v0, "SendData2":[B
    aget-byte v1, p2, v1

    aput-byte v1, v0, v3

    .line 79
    aget-byte v1, p2, v6

    aput-byte v1, v0, v4

    .line 80
    new-instance v1, Landroid/content/Intent;

    const-string v2, "ACTION_SET_FM_FREQUENCY"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 81
    .local v1, "intent2":Landroid/content/Intent;
    const-string v2, "set_fm_frequency"

    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[B)Landroid/content/Intent;

    .line 82
    iget-object v2, p0, Lcom/yfvet/server/eol/dto/EolRadioTest;->mContext:Landroid/content/Context;

    invoke-virtual {v2, v1}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    .line 83
    iget-boolean v2, p0, Lcom/yfvet/server/eol/dto/EolRadioTest;->DBUG:Z

    if-eqz v2, :cond_a

    sget-object v2, Lcom/yfvet/server/eol/dto/EolRadioTest;->TAG:Ljava/lang/String;

    const-string v3, "Radio.Set FM/AM frequency"

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 76
    .end local v0    # "SendData2":[B
    .end local v1    # "intent2":Landroid/content/Intent;
    :cond_9
    :goto_0
    nop

    .line 85
    :cond_a
    :goto_1
    return-void
.end method

.method public setDbus(Lcom/yfvet/server/eol/EndOfLineService;Lcom/yfvet/javadbus/Dbus;)V
    .locals 0
    .param p1, "service"    # Lcom/yfvet/server/eol/EndOfLineService;
    .param p2, "dbus"    # Lcom/yfvet/javadbus/Dbus;

    .line 43
    iput-object p1, p0, Lcom/yfvet/server/eol/dto/EolRadioTest;->mService:Lcom/yfvet/server/eol/EndOfLineService;

    .line 44
    iput-object p2, p0, Lcom/yfvet/server/eol/dto/EolRadioTest;->mDbus:Lcom/yfvet/javadbus/Dbus;

    .line 45
    return-void
.end method
