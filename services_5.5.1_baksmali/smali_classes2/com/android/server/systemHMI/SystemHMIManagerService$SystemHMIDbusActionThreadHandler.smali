.class Lcom/android/server/systemHMI/SystemHMIManagerService$SystemHMIDbusActionThreadHandler;
.super Landroid/os/Handler;
.source "SystemHMIManagerService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/systemHMI/SystemHMIManagerService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "SystemHMIDbusActionThreadHandler"
.end annotation


# static fields
.field public static final ADD_DEBUS_CALLBACK_MSG:I = 0x0

.field public static final DBUS_STATE_DISCONNECT_MSG:I = 0x2

.field public static final DELETE_DEBUS_CALLBACK_MSG:I = 0x1


# instance fields
.field final synthetic this$0:Lcom/android/server/systemHMI/SystemHMIManagerService;


# direct methods
.method public constructor <init>(Lcom/android/server/systemHMI/SystemHMIManagerService;Landroid/os/Looper;)V
    .locals 0
    .param p1, "this$0"    # Lcom/android/server/systemHMI/SystemHMIManagerService;
    .param p2, "looper"    # Landroid/os/Looper;

    .line 816
    iput-object p1, p0, Lcom/android/server/systemHMI/SystemHMIManagerService$SystemHMIDbusActionThreadHandler;->this$0:Lcom/android/server/systemHMI/SystemHMIManagerService;

    .line 817
    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 818
    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 4
    .param p1, "msg"    # Landroid/os/Message;

    .line 822
    iget v0, p1, Landroid/os/Message;->what:I

    if-eqz v0, :cond_2

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 831
    :cond_0
    iget-object v0, p0, Lcom/android/server/systemHMI/SystemHMIManagerService$SystemHMIDbusActionThreadHandler;->this$0:Lcom/android/server/systemHMI/SystemHMIManagerService;

    invoke-static {v0}, Lcom/android/server/systemHMI/SystemHMIManagerService;->access$1000(Lcom/android/server/systemHMI/SystemHMIManagerService;)I

    move-result v0

    const/4 v2, 0x3

    if-eq v0, v2, :cond_1

    .line 833
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "mDbusConnectState == DBUS_CONNECT_STATE_CONNECTED mDbusConnectState = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/systemHMI/SystemHMIManagerService$SystemHMIDbusActionThreadHandler;->this$0:Lcom/android/server/systemHMI/SystemHMIManagerService;

    invoke-static {v1}, Lcom/android/server/systemHMI/SystemHMIManagerService;->access$1000(Lcom/android/server/systemHMI/SystemHMIManagerService;)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SystemHMIManagerService"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 835
    goto :goto_0

    .line 837
    :cond_1
    iget-object v0, p0, Lcom/android/server/systemHMI/SystemHMIManagerService$SystemHMIDbusActionThreadHandler;->this$0:Lcom/android/server/systemHMI/SystemHMIManagerService;

    invoke-static {v0, v1}, Lcom/android/server/systemHMI/SystemHMIManagerService;->access$1002(Lcom/android/server/systemHMI/SystemHMIManagerService;I)I

    .line 838
    iget-object v0, p0, Lcom/android/server/systemHMI/SystemHMIManagerService$SystemHMIDbusActionThreadHandler;->this$0:Lcom/android/server/systemHMI/SystemHMIManagerService;

    invoke-static {v0}, Lcom/android/server/systemHMI/SystemHMIManagerService;->access$1100(Lcom/android/server/systemHMI/SystemHMIManagerService;)Landroid/os/Handler;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    .line 839
    .local v0, "hmsg":Landroid/os/Message;
    iget-object v1, p0, Lcom/android/server/systemHMI/SystemHMIManagerService$SystemHMIDbusActionThreadHandler;->this$0:Lcom/android/server/systemHMI/SystemHMIManagerService;

    invoke-static {v1}, Lcom/android/server/systemHMI/SystemHMIManagerService;->access$1100(Lcom/android/server/systemHMI/SystemHMIManagerService;)Landroid/os/Handler;

    move-result-object v1

    const-wide/16 v2, 0x64

    invoke-virtual {v1, v0, v2, v3}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 840
    goto :goto_0

    .line 824
    .end local v0    # "hmsg":Landroid/os/Message;
    :cond_2
    iget-object v0, p0, Lcom/android/server/systemHMI/SystemHMIManagerService$SystemHMIDbusActionThreadHandler;->this$0:Lcom/android/server/systemHMI/SystemHMIManagerService;

    invoke-static {v0}, Lcom/android/server/systemHMI/SystemHMIManagerService;->access$900(Lcom/android/server/systemHMI/SystemHMIManagerService;)V

    .line 825
    nop

    .line 844
    :goto_0
    return-void
.end method
