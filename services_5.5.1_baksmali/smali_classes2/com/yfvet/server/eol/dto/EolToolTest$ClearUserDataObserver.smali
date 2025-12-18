.class Lcom/yfvet/server/eol/dto/EolToolTest$ClearUserDataObserver;
.super Landroid/content/pm/IPackageDataObserver$Stub;
.source "EolToolTest.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yfvet/server/eol/dto/EolToolTest;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "ClearUserDataObserver"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yfvet/server/eol/dto/EolToolTest;


# direct methods
.method constructor <init>(Lcom/yfvet/server/eol/dto/EolToolTest;)V
    .locals 0
    .param p1, "this$0"    # Lcom/yfvet/server/eol/dto/EolToolTest;

    .line 154
    iput-object p1, p0, Lcom/yfvet/server/eol/dto/EolToolTest$ClearUserDataObserver;->this$0:Lcom/yfvet/server/eol/dto/EolToolTest;

    invoke-direct {p0}, Landroid/content/pm/IPackageDataObserver$Stub;-><init>()V

    return-void
.end method


# virtual methods
.method public onRemoveCompleted(Ljava/lang/String;Z)V
    .locals 8
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "succeeded"    # Z

    .line 156
    invoke-static {}, Lcom/yfvet/server/eol/dto/EolToolTest;->access$000()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "packageName "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "   succeeded  "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 157
    const/4 v0, 0x3

    new-array v1, v0, [B

    .line 158
    .local v1, "SendData":[B
    const/4 v2, 0x0

    const/4 v3, 0x1

    aput-byte v3, v1, v2

    .line 159
    const/16 v4, 0xc

    aput-byte v4, v1, v3

    .line 160
    const/4 v4, 0x2

    if-ne p2, v3, :cond_0

    .line 161
    aput-byte v3, v1, v4

    goto :goto_0

    .line 163
    :cond_0
    aput-byte v2, v1, v4

    .line 165
    :goto_0
    iget-object v5, p0, Lcom/yfvet/server/eol/dto/EolToolTest$ClearUserDataObserver;->this$0:Lcom/yfvet/server/eol/dto/EolToolTest;

    invoke-static {v5}, Lcom/yfvet/server/eol/dto/EolToolTest;->access$100(Lcom/yfvet/server/eol/dto/EolToolTest;)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 166
    invoke-static {}, Lcom/yfvet/server/eol/dto/EolToolTest;->access$000()Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "FactoryReset---finish = SendData = "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v2, v1, v2

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", "

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v3, v1, v3

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v2, v1, v4

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v5, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 168
    :cond_1
    iget-object v2, p0, Lcom/yfvet/server/eol/dto/EolToolTest$ClearUserDataObserver;->this$0:Lcom/yfvet/server/eol/dto/EolToolTest;

    iget-object v2, v2, Lcom/yfvet/server/eol/dto/EolToolTest;->mDbus:Lcom/yfvet/javadbus/Dbus;

    const-string v3, "AI.eol.sigin"

    const-string v4, "car_diag_to_eol"

    invoke-virtual {v2, v3, v4, v0, v1}, Lcom/yfvet/javadbus/Dbus;->Send(Ljava/lang/String;Ljava/lang/String;I[B)Z

    .line 169
    return-void
.end method
