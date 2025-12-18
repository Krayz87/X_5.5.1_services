.class Lcom/android/server/systemHMI/SystemHMIManagerService$1;
.super Ljava/lang/Object;
.source "SystemHMIManagerService.java"

# interfaces
.implements Lcom/yfvet/javadbus/Dbus$DbusCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/systemHMI/SystemHMIManagerService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/systemHMI/SystemHMIManagerService;


# direct methods
.method constructor <init>(Lcom/android/server/systemHMI/SystemHMIManagerService;)V
    .locals 0
    .param p1, "this$0"    # Lcom/android/server/systemHMI/SystemHMIManagerService;

    .line 475
    iput-object p1, p0, Lcom/android/server/systemHMI/SystemHMIManagerService$1;->this$0:Lcom/android/server/systemHMI/SystemHMIManagerService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public OnReceiveMessage(Ljava/lang/String;Ljava/lang/String;I[B)Z
    .locals 5
    .param p1, "ifName"    # Ljava/lang/String;
    .param p2, "mbName"    # Ljava/lang/String;
    .param p3, "len"    # I
    .param p4, "pl"    # [B

    .line 478
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "442 DbusCallback OnReceiveMessage ifName: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mbName: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SystemHMIManagerService"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 479
    const/4 v0, 0x0

    .line 482
    .local v0, "plJsonString":Ljava/lang/String;
    :try_start_0
    new-instance v2, Ljava/lang/String;

    const-string v3, "ascii"

    invoke-direct {v2, p4, v3}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    move-object v0, v2

    .line 483
    iget-object v2, p0, Lcom/android/server/systemHMI/SystemHMIManagerService$1;->this$0:Lcom/android/server/systemHMI/SystemHMIManagerService;

    invoke-static {v2}, Lcom/android/server/systemHMI/SystemHMIManagerService;->access$400(Lcom/android/server/systemHMI/SystemHMIManagerService;)Landroid/os/Handler;

    move-result-object v2

    const/4 v3, 0x6

    invoke-virtual {v2, v3}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v2

    .line 484
    .local v2, "msg":Landroid/os/Message;
    new-instance v3, Landroid/os/Bundle;

    invoke-direct {v3}, Landroid/os/Bundle;-><init>()V

    .line 485
    .local v3, "bundle":Landroid/os/Bundle;
    const-string v4, "plJsonString"

    invoke-virtual {v3, v4, v0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 486
    const-string v4, "ifName"

    invoke-virtual {v3, v4, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 487
    const-string v4, "mbName"

    invoke-virtual {v3, v4, p2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 488
    const-string v4, "payloadByte"

    invoke-virtual {v3, v4, p4}, Landroid/os/Bundle;->putByteArray(Ljava/lang/String;[B)V

    .line 489
    invoke-virtual {v2, v3}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    .line 490
    iget-object v4, p0, Lcom/android/server/systemHMI/SystemHMIManagerService$1;->this$0:Lcom/android/server/systemHMI/SystemHMIManagerService;

    invoke-static {v4}, Lcom/android/server/systemHMI/SystemHMIManagerService;->access$400(Lcom/android/server/systemHMI/SystemHMIManagerService;)Landroid/os/Handler;

    move-result-object v4

    invoke-virtual {v4, v2}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    .line 496
    nop

    .end local v2    # "msg":Landroid/os/Message;
    .end local v3    # "bundle":Landroid/os/Bundle;
    goto :goto_0

    .line 492
    :catch_0
    move-exception v2

    .line 494
    .local v2, "e":Ljava/io/UnsupportedEncodingException;
    invoke-virtual {v2}, Ljava/io/UnsupportedEncodingException;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 498
    .end local v2    # "e":Ljava/io/UnsupportedEncodingException;
    :goto_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "OnReceiveMessage-> interface:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ",member:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ",length:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ",data"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 500
    const/4 v1, 0x1

    return v1
.end method

.method public onDisConnect(Ljava/lang/String;)V
    .locals 2
    .param p1, "ifName"    # Ljava/lang/String;

    .line 506
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onDisConnect ifName = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SystemHMIManagerService"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 507
    iget-object v0, p0, Lcom/android/server/systemHMI/SystemHMIManagerService$1;->this$0:Lcom/android/server/systemHMI/SystemHMIManagerService;

    const/4 v1, 0x1

    invoke-static {v0, p1, v1}, Lcom/android/server/systemHMI/SystemHMIManagerService;->access$500(Lcom/android/server/systemHMI/SystemHMIManagerService;Ljava/lang/String;Z)V

    .line 509
    return-void
.end method
