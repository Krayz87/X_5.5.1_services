.class public Lcom/yfvet/server/eol/dto/EolCdiagTest;
.super Ljava/lang/Object;
.source "EolCdiagTest.java"

# interfaces
.implements Lcom/yfvet/server/eol/dto/EolReceiver;


# static fields
.field public static final REPLY_WIFI_MEMBER:Ljava/lang/String; = "Wifi_Response_Message"

.field public static final REQ_WIFI_MEMBER:Ljava/lang/String; = "Wifi_Request_Message"

.field private static final TAG:Ljava/lang/String;


# instance fields
.field private DBUG:Z

.field mContext:Landroid/content/Context;

.field mDbus:Lcom/yfvet/javadbus/Dbus;

.field mService:Lcom/yfvet/server/eol/EndOfLineService;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 28
    const-class v0, Lcom/yfvet/server/eol/dto/EolCdiagTest;

    .line 29
    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/yfvet/server/eol/dto/EolCdiagTest;->TAG:Ljava/lang/String;

    .line 28
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/yfvet/server/eol/dto/EolCdiagTest;->DBUG:Z

    .line 35
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/yfvet/server/eol/dto/EolCdiagTest;->mContext:Landroid/content/Context;

    .line 36
    iput-object v0, p0, Lcom/yfvet/server/eol/dto/EolCdiagTest;->mService:Lcom/yfvet/server/eol/EndOfLineService;

    .line 37
    iput-object v0, p0, Lcom/yfvet/server/eol/dto/EolCdiagTest;->mDbus:Lcom/yfvet/javadbus/Dbus;

    .line 44
    iput-object p1, p0, Lcom/yfvet/server/eol/dto/EolCdiagTest;->mContext:Landroid/content/Context;

    .line 45
    return-void
.end method


# virtual methods
.method public handleEolCommand(I[B)V
    .locals 8
    .param p1, "len"    # I
    .param p2, "pl"    # [B

    .line 50
    iget-boolean v0, p0, Lcom/yfvet/server/eol/dto/EolCdiagTest;->DBUG:Z

    if-eqz v0, :cond_0

    sget-object v0, Lcom/yfvet/server/eol/dto/EolCdiagTest;->TAG:Ljava/lang/String;

    const-string v1, "handle CARDIAG EOL Test"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 51
    :cond_0
    if-nez p2, :cond_1

    .line 52
    sget-object v0, Lcom/yfvet/server/eol/dto/EolCdiagTest;->TAG:Ljava/lang/String;

    const-string v1, "pl is not right"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 53
    return-void

    .line 56
    :cond_1
    array-length v0, p2

    const/4 v1, 0x2

    if-ne v0, v1, :cond_3

    const/4 v0, 0x0

    aget-byte v2, p2, v0

    const/4 v3, 0x1

    if-ne v2, v3, :cond_3

    aget-byte v2, p2, v3

    const/16 v4, 0x21

    if-ne v2, v4, :cond_3

    .line 57
    const/4 v2, 0x3

    new-array v5, v2, [B

    .line 58
    .local v5, "SendData":[B
    aput-byte v3, v5, v0

    .line 59
    aput-byte v4, v5, v3

    .line 60
    aput-byte v3, v5, v1

    .line 62
    iget-boolean v4, p0, Lcom/yfvet/server/eol/dto/EolCdiagTest;->DBUG:Z

    if-eqz v4, :cond_2

    .line 63
    sget-object v4, Lcom/yfvet/server/eol/dto/EolCdiagTest;->TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "CARDIAG.QuerySystemstatus SendData = "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v0, v5, v0

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", "

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v3, v5, v3

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v0, v5, v1

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 65
    :cond_2
    iget-object v0, p0, Lcom/yfvet/server/eol/dto/EolCdiagTest;->mDbus:Lcom/yfvet/javadbus/Dbus;

    const-string v1, "AI.eol.sigin"

    const-string v3, "CarDiag_Response_Message"

    invoke-virtual {v0, v1, v3, v2, v5}, Lcom/yfvet/javadbus/Dbus;->Send(Ljava/lang/String;Ljava/lang/String;I[B)Z

    .line 67
    .end local v5    # "SendData":[B
    :cond_3
    return-void
.end method

.method public setDbus(Lcom/yfvet/server/eol/EndOfLineService;Lcom/yfvet/javadbus/Dbus;)V
    .locals 0
    .param p1, "service"    # Lcom/yfvet/server/eol/EndOfLineService;
    .param p2, "dbus"    # Lcom/yfvet/javadbus/Dbus;

    .line 40
    iput-object p1, p0, Lcom/yfvet/server/eol/dto/EolCdiagTest;->mService:Lcom/yfvet/server/eol/EndOfLineService;

    .line 41
    iput-object p2, p0, Lcom/yfvet/server/eol/dto/EolCdiagTest;->mDbus:Lcom/yfvet/javadbus/Dbus;

    .line 42
    return-void
.end method
