.class public Lcom/yfvet/server/eol/dto/EolCamTest;
.super Ljava/lang/Object;
.source "EolCamTest.java"

# interfaces
.implements Lcom/yfvet/server/eol/dto/EolReceiver;


# static fields
.field public static final REPLY_CAMERA_MEMBER:Ljava/lang/String; = "Camera_Response_Message"

.field public static final REQ_CAMERA_MEMBER:Ljava/lang/String; = "Camera_Request_Message"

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
    const-class v0, Lcom/yfvet/server/eol/dto/EolCamTest;

    .line 31
    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/yfvet/server/eol/dto/EolCamTest;->TAG:Ljava/lang/String;

    .line 30
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/yfvet/server/eol/dto/EolCamTest;->DBUG:Z

    .line 37
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/yfvet/server/eol/dto/EolCamTest;->mContext:Landroid/content/Context;

    .line 38
    iput-object v0, p0, Lcom/yfvet/server/eol/dto/EolCamTest;->mService:Lcom/yfvet/server/eol/EndOfLineService;

    .line 39
    iput-object v0, p0, Lcom/yfvet/server/eol/dto/EolCamTest;->mDbus:Lcom/yfvet/javadbus/Dbus;

    .line 47
    iput-object p1, p0, Lcom/yfvet/server/eol/dto/EolCamTest;->mContext:Landroid/content/Context;

    .line 48
    return-void
.end method


# virtual methods
.method public handleEolCommand(I[B)V
    .locals 8
    .param p1, "len"    # I
    .param p2, "pl"    # [B

    .line 52
    iget-boolean v0, p0, Lcom/yfvet/server/eol/dto/EolCamTest;->DBUG:Z

    if-eqz v0, :cond_0

    sget-object v0, Lcom/yfvet/server/eol/dto/EolCamTest;->TAG:Ljava/lang/String;

    const-string v1, "handle CAMERA EOL Test"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 53
    :cond_0
    if-nez p2, :cond_1

    .line 54
    sget-object v0, Lcom/yfvet/server/eol/dto/EolCamTest;->TAG:Ljava/lang/String;

    const-string v1, "pl is not right"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 55
    return-void

    .line 57
    :cond_1
    array-length v0, p2

    const-string v1, "camera_id"

    const/4 v2, 0x2

    const/4 v3, 0x1

    const/16 v4, 0x11

    const/4 v5, 0x0

    const/4 v6, 0x3

    if-ne v0, v6, :cond_2

    aget-byte v0, p2, v5

    if-ne v0, v4, :cond_2

    aget-byte v0, p2, v3

    const/4 v7, 0x4

    if-ne v0, v7, :cond_2

    .line 58
    aget-byte v0, p2, v2

    .line 59
    .local v0, "camera_id":I
    new-instance v2, Landroid/content/Intent;

    const-string v3, "ACTION_CAMERA_SWITCH_CONTROL"

    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 60
    .local v2, "intent":Landroid/content/Intent;
    invoke-virtual {v2, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 61
    iget-object v1, p0, Lcom/yfvet/server/eol/dto/EolCamTest;->mContext:Landroid/content/Context;

    invoke-virtual {v1, v2}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    .line 62
    sget-object v1, Lcom/yfvet/server/eol/dto/EolCamTest;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "ACTION_CAMERA_SWITCH_CONTROL camera_id = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .end local v0    # "camera_id":I
    .end local v2    # "intent":Landroid/content/Intent;
    goto :goto_0

    .line 63
    :cond_2
    array-length v0, p2

    if-ne v0, v6, :cond_3

    aget-byte v0, p2, v5

    if-ne v0, v4, :cond_3

    aget-byte v0, p2, v3

    const/4 v3, 0x5

    if-ne v0, v3, :cond_3

    .line 64
    aget-byte v0, p2, v2

    .line 65
    .restart local v0    # "camera_id":I
    new-instance v2, Landroid/content/Intent;

    const-string v3, "ACTION_CAMERA_CLOSE_CONTROL"

    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 66
    .restart local v2    # "intent":Landroid/content/Intent;
    invoke-virtual {v2, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 67
    iget-object v1, p0, Lcom/yfvet/server/eol/dto/EolCamTest;->mContext:Landroid/content/Context;

    invoke-virtual {v1, v2}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    .line 68
    sget-object v1, Lcom/yfvet/server/eol/dto/EolCamTest;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "ACTION_CAMERA_CLOSE_CONTROL camera_id = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 63
    .end local v0    # "camera_id":I
    .end local v2    # "intent":Landroid/content/Intent;
    :cond_3
    :goto_0
    nop

    .line 70
    :goto_1
    return-void
.end method

.method public setDbus(Lcom/yfvet/server/eol/EndOfLineService;Lcom/yfvet/javadbus/Dbus;)V
    .locals 0
    .param p1, "service"    # Lcom/yfvet/server/eol/EndOfLineService;
    .param p2, "dbus"    # Lcom/yfvet/javadbus/Dbus;

    .line 42
    iput-object p1, p0, Lcom/yfvet/server/eol/dto/EolCamTest;->mService:Lcom/yfvet/server/eol/EndOfLineService;

    .line 43
    iput-object p2, p0, Lcom/yfvet/server/eol/dto/EolCamTest;->mDbus:Lcom/yfvet/javadbus/Dbus;

    .line 44
    return-void
.end method
