.class public Lcom/yfvet/server/eol/dto/EolDiagTest;
.super Ljava/lang/Object;
.source "EolDiagTest.java"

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

    .line 29
    const-class v0, Lcom/yfvet/server/eol/dto/EolDiagTest;

    .line 30
    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/yfvet/server/eol/dto/EolDiagTest;->TAG:Ljava/lang/String;

    .line 29
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/yfvet/server/eol/dto/EolDiagTest;->DBUG:Z

    .line 33
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/yfvet/server/eol/dto/EolDiagTest;->mContext:Landroid/content/Context;

    .line 34
    iput-object v0, p0, Lcom/yfvet/server/eol/dto/EolDiagTest;->mService:Lcom/yfvet/server/eol/EndOfLineService;

    .line 35
    iput-object v0, p0, Lcom/yfvet/server/eol/dto/EolDiagTest;->mDbus:Lcom/yfvet/javadbus/Dbus;

    .line 43
    iput-object p1, p0, Lcom/yfvet/server/eol/dto/EolDiagTest;->mContext:Landroid/content/Context;

    .line 44
    return-void
.end method


# virtual methods
.method public handleEolCommand(I[B)V
    .locals 10
    .param p1, "len"    # I
    .param p2, "pl"    # [B

    .line 48
    iget-boolean v0, p0, Lcom/yfvet/server/eol/dto/EolDiagTest;->DBUG:Z

    if-eqz v0, :cond_0

    sget-object v0, Lcom/yfvet/server/eol/dto/EolDiagTest;->TAG:Ljava/lang/String;

    const-string v1, "handle DiagCARDIAG EOL Test"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 49
    :cond_0
    if-nez p2, :cond_1

    .line 50
    sget-object v0, Lcom/yfvet/server/eol/dto/EolDiagTest;->TAG:Ljava/lang/String;

    const-string v1, "pl is not right"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 51
    return-void

    .line 54
    :cond_1
    array-length v0, p2

    const/16 v1, 0x9

    if-lt v0, v1, :cond_7

    .line 57
    const/4 v0, 0x4

    aget-byte v0, p2, v0

    .line 58
    .local v0, "length":I
    const/4 v2, 0x2

    new-array v2, v2, [B

    .line 59
    .local v2, "did":[B
    const/4 v3, 0x5

    aget-byte v4, p2, v3

    const/4 v5, 0x1

    const/4 v6, 0x6

    const/4 v7, 0x0

    if-nez v4, :cond_2

    aget-byte v4, p2, v6

    if-nez v4, :cond_2

    .line 60
    const/4 v3, 0x7

    aget-byte v3, p2, v3

    aput-byte v3, v2, v7

    .line 61
    const/16 v3, 0x8

    aget-byte v3, p2, v3

    aput-byte v3, v2, v5

    goto :goto_0

    .line 63
    :cond_2
    sget-object v4, Lcom/yfvet/server/eol/dto/EolDiagTest;->TAG:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "handleDiagCARDIAGTest DID ERROR!!!, pl[5] = "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v3, p2, v3

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " ,pl[6] = "

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v3, p2, v6

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 66
    :goto_0
    aget-byte v1, p2, v1

    .line 68
    .local v1, "status":I
    const/4 v3, 0x0

    .line 69
    .local v3, "data":[B
    aget-byte v4, v2, v5

    const/16 v5, -0x30

    if-ne v4, v5, :cond_3

    .line 70
    const/16 v4, 0x3c

    new-array v3, v4, [B

    .line 71
    invoke-static {v3, v7}, Ljava/util/Arrays;->fill([BB)V

    .line 72
    if-le v0, v4, :cond_4

    const/16 v0, 0x3c

    goto :goto_1

    .line 74
    :cond_3
    const/16 v4, 0x2a

    new-array v3, v4, [B

    .line 75
    invoke-static {v3, v7}, Ljava/util/Arrays;->fill([BB)V

    .line 76
    if-le v0, v4, :cond_4

    const/16 v0, 0x2a

    .line 78
    :cond_4
    :goto_1
    if-eqz v0, :cond_5

    .line 79
    const/16 v4, 0xa

    invoke-static {p2, v4, v3, v7, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 82
    :cond_5
    iget-object v4, p0, Lcom/yfvet/server/eol/dto/EolDiagTest;->mService:Lcom/yfvet/server/eol/EndOfLineService;

    iget-object v4, v4, Lcom/yfvet/server/eol/EndOfLineService;->utils:Lcom/yfvet/server/eol/dto/EolToolTest;

    invoke-virtual {v4, v2}, Lcom/yfvet/server/eol/dto/EolToolTest;->bytesToHexString([B)Ljava/lang/String;

    move-result-object v4

    .line 83
    .local v4, "did_id":Ljava/lang/String;
    if-eqz v0, :cond_6

    .line 84
    iget-object v5, p0, Lcom/yfvet/server/eol/dto/EolDiagTest;->mService:Lcom/yfvet/server/eol/EndOfLineService;

    iget-object v5, v5, Lcom/yfvet/server/eol/EndOfLineService;->utils:Lcom/yfvet/server/eol/dto/EolToolTest;

    invoke-virtual {v5, v3}, Lcom/yfvet/server/eol/dto/EolToolTest;->bytesToHexString([B)Ljava/lang/String;

    move-result-object v5

    .local v5, "did_data":Ljava/lang/String;
    goto :goto_2

    .line 86
    .end local v5    # "did_data":Ljava/lang/String;
    :cond_6
    const/4 v5, 0x0

    .line 89
    .restart local v5    # "did_data":Ljava/lang/String;
    :goto_2
    sget-object v6, Lcom/yfvet/server/eol/dto/EolDiagTest;->TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "handleDiagCARDIAGTest length = "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, " ,did = "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, " ,status = "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, " ,data = "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 91
    new-instance v6, Landroid/content/Intent;

    const-string v7, "ACTION_CAR_DIAG_REQUEST_MESSAGE_NOTIFY"

    invoke-direct {v6, v7}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 92
    .local v6, "intent":Landroid/content/Intent;
    const-string v7, "length"

    invoke-virtual {v6, v7, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 93
    const-string v7, "did_id"

    invoke-virtual {v6, v7, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 94
    const-string v7, "status"

    invoke-virtual {v6, v7, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 95
    const-string v7, "did_data"

    invoke-virtual {v6, v7, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 96
    iget-object v7, p0, Lcom/yfvet/server/eol/dto/EolDiagTest;->mContext:Landroid/content/Context;

    invoke-virtual {v7, v6}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    .line 98
    .end local v0    # "length":I
    .end local v1    # "status":I
    .end local v2    # "did":[B
    .end local v3    # "data":[B
    .end local v4    # "did_id":Ljava/lang/String;
    .end local v5    # "did_data":Ljava/lang/String;
    .end local v6    # "intent":Landroid/content/Intent;
    :cond_7
    return-void
.end method

.method public setDbus(Lcom/yfvet/server/eol/EndOfLineService;Lcom/yfvet/javadbus/Dbus;)V
    .locals 0
    .param p1, "service"    # Lcom/yfvet/server/eol/EndOfLineService;
    .param p2, "dbus"    # Lcom/yfvet/javadbus/Dbus;

    .line 38
    iput-object p1, p0, Lcom/yfvet/server/eol/dto/EolDiagTest;->mService:Lcom/yfvet/server/eol/EndOfLineService;

    .line 39
    iput-object p2, p0, Lcom/yfvet/server/eol/dto/EolDiagTest;->mDbus:Lcom/yfvet/javadbus/Dbus;

    .line 40
    return-void
.end method
