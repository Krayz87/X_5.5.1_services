.class public Lcom/yfvet/server/eol/dto/SystemDiagTest;
.super Ljava/lang/Object;
.source "SystemDiagTest.java"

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

    .line 17
    const-class v0, Lcom/yfvet/server/eol/dto/SystemDiagTest;

    .line 18
    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/yfvet/server/eol/dto/SystemDiagTest;->TAG:Ljava/lang/String;

    .line 17
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/yfvet/server/eol/dto/SystemDiagTest;->DBUG:Z

    .line 21
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/yfvet/server/eol/dto/SystemDiagTest;->mContext:Landroid/content/Context;

    .line 22
    iput-object v0, p0, Lcom/yfvet/server/eol/dto/SystemDiagTest;->mService:Lcom/yfvet/server/eol/EndOfLineService;

    .line 23
    iput-object v0, p0, Lcom/yfvet/server/eol/dto/SystemDiagTest;->mDbus:Lcom/yfvet/javadbus/Dbus;

    .line 31
    iput-object p1, p0, Lcom/yfvet/server/eol/dto/SystemDiagTest;->mContext:Landroid/content/Context;

    .line 32
    return-void
.end method


# virtual methods
.method public handleEolCommand(I[B)V
    .locals 9
    .param p1, "len"    # I
    .param p2, "pl"    # [B

    .line 37
    iget-boolean v0, p0, Lcom/yfvet/server/eol/dto/SystemDiagTest;->DBUG:Z

    if-eqz v0, :cond_0

    sget-object v0, Lcom/yfvet/server/eol/dto/SystemDiagTest;->TAG:Ljava/lang/String;

    const-string v1, "handle SystemDiagTest"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 38
    :cond_0
    if-nez p2, :cond_1

    .line 39
    sget-object v0, Lcom/yfvet/server/eol/dto/SystemDiagTest;->TAG:Ljava/lang/String;

    const-string v1, "pl is not right"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 41
    return-void

    .line 44
    :cond_1
    array-length v0, p2

    const/4 v1, 0x4

    if-ne v0, v1, :cond_5

    const/4 v0, 0x0

    aget-byte v1, p2, v0

    const/16 v2, 0xd

    if-ne v1, v2, :cond_5

    const/4 v1, 0x1

    aget-byte v3, p2, v1

    const/4 v4, 0x3

    if-ne v3, v4, :cond_5

    const/4 v3, 0x2

    aget-byte v5, p2, v3

    if-nez v5, :cond_5

    aget-byte v5, p2, v4

    if-nez v5, :cond_5

    .line 45
    const-string v5, "isa_data_version"

    const-string v6, "null"

    invoke-static {v5, v6}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 46
    .local v5, "version":Ljava/lang/String;
    iget-boolean v6, p0, Lcom/yfvet/server/eol/dto/SystemDiagTest;->DBUG:Z

    if-eqz v6, :cond_2

    .line 47
    sget-object v6, Lcom/yfvet/server/eol/dto/SystemDiagTest;->TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "SystemDiagTest.Getisa_data_version version = "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 49
    :cond_2
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v6

    .line 51
    .local v6, "length":I
    add-int/lit8 v7, v6, 0x4

    new-array v7, v7, [B

    .line 52
    .local v7, "SendData":[B
    aput-byte v2, v7, v0

    .line 53
    aput-byte v4, v7, v1

    .line 54
    aput-byte v0, v7, v3

    .line 55
    aput-byte v0, v7, v4

    .line 56
    invoke-virtual {v5}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    .line 57
    .local v0, "bytes":[B
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    array-length v2, v0

    if-ge v1, v2, :cond_3

    .line 58
    add-int/lit8 v2, v1, 0x4

    aget-byte v3, v0, v1

    aput-byte v3, v7, v2

    .line 57
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 60
    .end local v1    # "i":I
    :cond_3
    iget-boolean v1, p0, Lcom/yfvet/server/eol/dto/SystemDiagTest;->DBUG:Z

    if-eqz v1, :cond_4

    .line 61
    sget-object v1, Lcom/yfvet/server/eol/dto/SystemDiagTest;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "SystemDiagTest.Get SendData = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v7}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 63
    :cond_4
    iget-object v1, p0, Lcom/yfvet/server/eol/dto/SystemDiagTest;->mDbus:Lcom/yfvet/javadbus/Dbus;

    array-length v2, v7

    const-string v3, "AI.diag.sigin"

    const-string v4, "SystemHMI"

    invoke-virtual {v1, v3, v4, v2, v7}, Lcom/yfvet/javadbus/Dbus;->Send(Ljava/lang/String;Ljava/lang/String;I[B)Z

    .line 65
    .end local v0    # "bytes":[B
    .end local v5    # "version":Ljava/lang/String;
    .end local v6    # "length":I
    .end local v7    # "SendData":[B
    :cond_5
    return-void
.end method

.method public setDbus(Lcom/yfvet/server/eol/EndOfLineService;Lcom/yfvet/javadbus/Dbus;)V
    .locals 0
    .param p1, "service"    # Lcom/yfvet/server/eol/EndOfLineService;
    .param p2, "dbus"    # Lcom/yfvet/javadbus/Dbus;

    .line 26
    iput-object p1, p0, Lcom/yfvet/server/eol/dto/SystemDiagTest;->mService:Lcom/yfvet/server/eol/EndOfLineService;

    .line 27
    iput-object p2, p0, Lcom/yfvet/server/eol/dto/SystemDiagTest;->mDbus:Lcom/yfvet/javadbus/Dbus;

    .line 28
    return-void
.end method
