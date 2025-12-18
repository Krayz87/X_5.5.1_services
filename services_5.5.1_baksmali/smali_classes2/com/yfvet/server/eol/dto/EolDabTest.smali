.class public Lcom/yfvet/server/eol/dto/EolDabTest;
.super Ljava/lang/Object;
.source "EolDabTest.java"

# interfaces
.implements Lcom/yfvet/server/eol/dto/EolReceiver;


# static fields
.field private static final TAG:Ljava/lang/String;


# instance fields
.field private DBUG:Z

.field mContext:Landroid/content/Context;

.field mDbus:Lcom/yfvet/javadbus/Dbus;

.field mService:Lcom/yfvet/server/eol/EndOfLineService;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 12
    const-class v0, Lcom/yfvet/server/eol/dto/EolDabTest;

    .line 13
    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/yfvet/server/eol/dto/EolDabTest;->TAG:Ljava/lang/String;

    .line 12
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/yfvet/server/eol/dto/EolDabTest;->DBUG:Z

    .line 16
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/yfvet/server/eol/dto/EolDabTest;->mContext:Landroid/content/Context;

    .line 17
    iput-object v0, p0, Lcom/yfvet/server/eol/dto/EolDabTest;->mService:Lcom/yfvet/server/eol/EndOfLineService;

    .line 18
    iput-object v0, p0, Lcom/yfvet/server/eol/dto/EolDabTest;->mDbus:Lcom/yfvet/javadbus/Dbus;

    .line 26
    iput-object p1, p0, Lcom/yfvet/server/eol/dto/EolDabTest;->mContext:Landroid/content/Context;

    .line 27
    return-void
.end method


# virtual methods
.method public handleEolCommand(I[B)V
    .locals 8
    .param p1, "len"    # I
    .param p2, "pl"    # [B

    .line 31
    iget-boolean v0, p0, Lcom/yfvet/server/eol/dto/EolDabTest;->DBUG:Z

    if-eqz v0, :cond_0

    sget-object v0, Lcom/yfvet/server/eol/dto/EolDabTest;->TAG:Ljava/lang/String;

    const-string v1, "handle EolDab EOL Test"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 32
    :cond_0
    if-nez p2, :cond_1

    .line 33
    sget-object v0, Lcom/yfvet/server/eol/dto/EolDabTest;->TAG:Ljava/lang/String;

    const-string v1, "pl is not right"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 34
    return-void

    .line 36
    :cond_1
    array-length v0, p2

    const/4 v1, 0x2

    const/16 v2, 0x8

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-ne v0, v1, :cond_3

    aget-byte v0, p2, v3

    if-ne v0, v2, :cond_3

    aget-byte v0, p2, v4

    if-ne v0, v4, :cond_3

    .line 37
    new-instance v0, Landroid/content/Intent;

    const-string v1, "ACTION_GET_DAB_CURRENT_STATUS"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 38
    .local v0, "intent":Landroid/content/Intent;
    iget-object v1, p0, Lcom/yfvet/server/eol/dto/EolDabTest;->mContext:Landroid/content/Context;

    invoke-virtual {v1, v0}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    .line 39
    iget-boolean v1, p0, Lcom/yfvet/server/eol/dto/EolDabTest;->DBUG:Z

    if-eqz v1, :cond_2

    sget-object v1, Lcom/yfvet/server/eol/dto/EolDabTest;->TAG:Ljava/lang/String;

    const-string v2, "Radio.Get DAB current status"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 40
    .end local v0    # "intent":Landroid/content/Intent;
    :cond_2
    goto/16 :goto_1

    :cond_3
    array-length v0, p2

    if-ne v0, v1, :cond_5

    aget-byte v0, p2, v3

    if-ne v0, v2, :cond_5

    aget-byte v0, p2, v4

    if-ne v0, v1, :cond_5

    .line 41
    new-instance v0, Landroid/content/Intent;

    const-string v1, "ACTION_GET_DAB_PS_NAME"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 42
    .restart local v0    # "intent":Landroid/content/Intent;
    iget-object v1, p0, Lcom/yfvet/server/eol/dto/EolDabTest;->mContext:Landroid/content/Context;

    invoke-virtual {v1, v0}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    .line 43
    iget-boolean v1, p0, Lcom/yfvet/server/eol/dto/EolDabTest;->DBUG:Z

    if-eqz v1, :cond_4

    sget-object v1, Lcom/yfvet/server/eol/dto/EolDabTest;->TAG:Ljava/lang/String;

    const-string v2, "Radio.Get DAB ps name"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 44
    .end local v0    # "intent":Landroid/content/Intent;
    :cond_4
    goto/16 :goto_1

    :cond_5
    array-length v0, p2

    const/4 v5, 0x6

    const-string v6, "dab_data"

    const/4 v7, 0x3

    if-ne v0, v5, :cond_7

    aget-byte v0, p2, v3

    if-ne v0, v2, :cond_7

    aget-byte v0, p2, v4

    if-ne v0, v7, :cond_7

    .line 45
    new-instance v0, Landroid/content/Intent;

    const-string v1, "ACTION_SET_DAB_FREQUENCY"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 46
    .restart local v0    # "intent":Landroid/content/Intent;
    invoke-virtual {v0, v6, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[B)Landroid/content/Intent;

    .line 47
    iget-object v1, p0, Lcom/yfvet/server/eol/dto/EolDabTest;->mContext:Landroid/content/Context;

    invoke-virtual {v1, v0}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    .line 48
    iget-boolean v1, p0, Lcom/yfvet/server/eol/dto/EolDabTest;->DBUG:Z

    if-eqz v1, :cond_6

    sget-object v1, Lcom/yfvet/server/eol/dto/EolDabTest;->TAG:Ljava/lang/String;

    const-string v2, "Radio.set DAB frequency"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 49
    .end local v0    # "intent":Landroid/content/Intent;
    :cond_6
    goto/16 :goto_1

    :cond_7
    array-length v0, p2

    if-ne v0, v7, :cond_9

    aget-byte v0, p2, v3

    if-ne v0, v2, :cond_9

    aget-byte v0, p2, v4

    const/4 v5, 0x5

    if-ne v0, v5, :cond_9

    .line 50
    new-instance v0, Landroid/content/Intent;

    const-string v1, "ACTION_SET_DAB_BANK"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 51
    .restart local v0    # "intent":Landroid/content/Intent;
    invoke-virtual {v0, v6, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[B)Landroid/content/Intent;

    .line 52
    iget-object v1, p0, Lcom/yfvet/server/eol/dto/EolDabTest;->mContext:Landroid/content/Context;

    invoke-virtual {v1, v0}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    .line 53
    iget-boolean v1, p0, Lcom/yfvet/server/eol/dto/EolDabTest;->DBUG:Z

    if-eqz v1, :cond_8

    sget-object v1, Lcom/yfvet/server/eol/dto/EolDabTest;->TAG:Ljava/lang/String;

    const-string v2, "Radio.set DAB bank"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 54
    .end local v0    # "intent":Landroid/content/Intent;
    :cond_8
    goto/16 :goto_1

    :cond_9
    array-length v0, p2

    if-ne v0, v1, :cond_b

    aget-byte v0, p2, v3

    if-ne v0, v2, :cond_b

    aget-byte v0, p2, v4

    const/16 v5, 0xa

    if-ne v0, v5, :cond_b

    .line 55
    new-instance v0, Landroid/content/Intent;

    const-string v1, "ACTION_GET_DAB_ENSEMBLE_ID"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 56
    .restart local v0    # "intent":Landroid/content/Intent;
    iget-object v1, p0, Lcom/yfvet/server/eol/dto/EolDabTest;->mContext:Landroid/content/Context;

    invoke-virtual {v1, v0}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    .line 57
    iget-boolean v1, p0, Lcom/yfvet/server/eol/dto/EolDabTest;->DBUG:Z

    if-eqz v1, :cond_a

    sget-object v1, Lcom/yfvet/server/eol/dto/EolDabTest;->TAG:Ljava/lang/String;

    const-string v2, "Radio.get DAB ensemble id"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 58
    .end local v0    # "intent":Landroid/content/Intent;
    :cond_a
    goto :goto_1

    :cond_b
    array-length v0, p2

    if-ne v0, v1, :cond_c

    aget-byte v0, p2, v3

    if-ne v0, v2, :cond_c

    aget-byte v0, p2, v4

    const/16 v5, 0xb

    if-ne v0, v5, :cond_c

    .line 59
    new-instance v0, Landroid/content/Intent;

    const-string v1, "ACTION_GET_DAB_STATION_ID"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 60
    .restart local v0    # "intent":Landroid/content/Intent;
    iget-object v1, p0, Lcom/yfvet/server/eol/dto/EolDabTest;->mContext:Landroid/content/Context;

    invoke-virtual {v1, v0}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    .line 61
    iget-boolean v1, p0, Lcom/yfvet/server/eol/dto/EolDabTest;->DBUG:Z

    if-eqz v1, :cond_d

    sget-object v1, Lcom/yfvet/server/eol/dto/EolDabTest;->TAG:Ljava/lang/String;

    const-string v2, "Radio.get DAB station id"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 62
    .end local v0    # "intent":Landroid/content/Intent;
    :cond_c
    array-length v0, p2

    if-ne v0, v1, :cond_d

    aget-byte v0, p2, v3

    if-ne v0, v2, :cond_d

    aget-byte v0, p2, v4

    const/16 v1, 0xd

    if-ne v0, v1, :cond_d

    .line 63
    new-instance v0, Landroid/content/Intent;

    const-string v1, "ACTION_GET_DAB_SIGNAL_STRENGTH"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 64
    .restart local v0    # "intent":Landroid/content/Intent;
    iget-object v1, p0, Lcom/yfvet/server/eol/dto/EolDabTest;->mContext:Landroid/content/Context;

    invoke-virtual {v1, v0}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    .line 65
    iget-boolean v1, p0, Lcom/yfvet/server/eol/dto/EolDabTest;->DBUG:Z

    if-eqz v1, :cond_e

    sget-object v1, Lcom/yfvet/server/eol/dto/EolDabTest;->TAG:Ljava/lang/String;

    const-string v2, "Radio.set DAB Received Signal Strength"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 62
    .end local v0    # "intent":Landroid/content/Intent;
    :cond_d
    :goto_0
    nop

    .line 67
    :cond_e
    :goto_1
    return-void
.end method

.method public setDbus(Lcom/yfvet/server/eol/EndOfLineService;Lcom/yfvet/javadbus/Dbus;)V
    .locals 0
    .param p1, "service"    # Lcom/yfvet/server/eol/EndOfLineService;
    .param p2, "dbus"    # Lcom/yfvet/javadbus/Dbus;

    .line 21
    iput-object p1, p0, Lcom/yfvet/server/eol/dto/EolDabTest;->mService:Lcom/yfvet/server/eol/EndOfLineService;

    .line 22
    iput-object p2, p0, Lcom/yfvet/server/eol/dto/EolDabTest;->mDbus:Lcom/yfvet/javadbus/Dbus;

    .line 23
    return-void
.end method
