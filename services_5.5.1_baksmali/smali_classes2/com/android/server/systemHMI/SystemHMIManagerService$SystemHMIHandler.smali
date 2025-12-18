.class Lcom/android/server/systemHMI/SystemHMIManagerService$SystemHMIHandler;
.super Landroid/os/Handler;
.source "SystemHMIManagerService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/systemHMI/SystemHMIManagerService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "SystemHMIHandler"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/systemHMI/SystemHMIManagerService;


# direct methods
.method public constructor <init>(Lcom/android/server/systemHMI/SystemHMIManagerService;Landroid/os/Looper;)V
    .locals 0
    .param p1, "this$0"    # Lcom/android/server/systemHMI/SystemHMIManagerService;
    .param p2, "looper"    # Landroid/os/Looper;

    .line 513
    iput-object p1, p0, Lcom/android/server/systemHMI/SystemHMIManagerService$SystemHMIHandler;->this$0:Lcom/android/server/systemHMI/SystemHMIManagerService;

    .line 514
    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 515
    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 5
    .param p1, "msg"    # Landroid/os/Message;

    .line 520
    const-string v0, ""

    .line 521
    .local v0, "ifName":Ljava/lang/String;
    const-string v1, ""

    .line 523
    .local v1, "mbName":Ljava/lang/String;
    iget v2, p1, Landroid/os/Message;->what:I

    const/4 v3, 0x1

    if-eq v2, v3, :cond_2

    const/4 v3, 0x2

    if-eq v2, v3, :cond_1

    const/4 v3, 0x6

    if-eq v2, v3, :cond_0

    goto :goto_0

    .line 533
    :cond_0
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v2

    const-string v3, "plJsonString"

    invoke-virtual {v2, v3}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 534
    .local v2, "jsonString":Ljava/lang/String;
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v3

    const-string v4, "ifName"

    invoke-virtual {v3, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 535
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v3

    const-string v4, "mbName"

    invoke-virtual {v3, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 536
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v3

    const-string v4, "payloadByte"

    invoke-virtual {v3, v4}, Landroid/os/Bundle;->getByteArray(Ljava/lang/String;)[B

    move-result-object v3

    .line 537
    .local v3, "payloadByte":[B
    iget-object v4, p0, Lcom/android/server/systemHMI/SystemHMIManagerService$SystemHMIHandler;->this$0:Lcom/android/server/systemHMI/SystemHMIManagerService;

    invoke-static {v4, v2, v0, v1, v3}, Lcom/android/server/systemHMI/SystemHMIManagerService;->access$800(Lcom/android/server/systemHMI/SystemHMIManagerService;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[B)V

    .line 538
    goto :goto_0

    .line 529
    .end local v2    # "jsonString":Ljava/lang/String;
    .end local v3    # "payloadByte":[B
    :cond_1
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v2

    const-string v3, "getJsonString"

    invoke-virtual {v2, v3}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 530
    .restart local v2    # "jsonString":Ljava/lang/String;
    iget-object v3, p0, Lcom/android/server/systemHMI/SystemHMIManagerService$SystemHMIHandler;->this$0:Lcom/android/server/systemHMI/SystemHMIManagerService;

    invoke-static {v3, v2}, Lcom/android/server/systemHMI/SystemHMIManagerService;->access$700(Lcom/android/server/systemHMI/SystemHMIManagerService;Ljava/lang/String;)V

    .line 531
    goto :goto_0

    .line 525
    .end local v2    # "jsonString":Ljava/lang/String;
    :cond_2
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v2

    const-string v3, "setJsonString"

    invoke-virtual {v2, v3}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 526
    .restart local v2    # "jsonString":Ljava/lang/String;
    iget-object v3, p0, Lcom/android/server/systemHMI/SystemHMIManagerService$SystemHMIHandler;->this$0:Lcom/android/server/systemHMI/SystemHMIManagerService;

    invoke-static {v3, v2}, Lcom/android/server/systemHMI/SystemHMIManagerService;->access$600(Lcom/android/server/systemHMI/SystemHMIManagerService;Ljava/lang/String;)V

    .line 527
    nop

    .line 542
    .end local v2    # "jsonString":Ljava/lang/String;
    :goto_0
    return-void
.end method
