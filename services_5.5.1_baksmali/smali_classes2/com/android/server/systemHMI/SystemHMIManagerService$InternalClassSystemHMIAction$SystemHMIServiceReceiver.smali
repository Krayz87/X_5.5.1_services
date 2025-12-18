.class public Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction$SystemHMIServiceReceiver;
.super Landroid/content/BroadcastReceiver;
.source "SystemHMIManagerService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "SystemHMIServiceReceiver"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;


# direct methods
.method public constructor <init>(Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;)V
    .locals 0
    .param p1, "this$0"    # Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;

    .line 1742
    iput-object p1, p0, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction$SystemHMIServiceReceiver;->this$0:Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 10
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .line 1745
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    .line 1746
    .local v0, "action":Ljava/lang/String;
    const-string v1, "android.bluetooth.headsetclient.profile.action.AG_CALL_CHANGED"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_2

    .line 1747
    const-string v1, "android.bluetooth.headsetclient.extra.CALL"

    invoke-virtual {p2, v1}, Landroid/content/Intent;->getExtra(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .line 1748
    .local v1, "state":Ljava/lang/Object;
    move-object v3, v1

    check-cast v3, Landroid/bluetooth/BluetoothHeadsetClientCall;

    .line 1749
    .local v3, "ss":Landroid/bluetooth/BluetoothHeadsetClientCall;
    invoke-virtual {v3}, Landroid/bluetooth/BluetoothHeadsetClientCall;->getState()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 1751
    :try_start_0
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    .line 1752
    .local v4, "jsonObject":Lorg/json/JSONObject;
    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5}, Lorg/json/JSONObject;-><init>()V

    .line 1753
    .local v5, "payload":Lorg/json/JSONObject;
    const-string v6, "domain"

    const-string v7, "VFC"

    invoke-virtual {v4, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1754
    const-string v6, "id"

    const-string v7, "VFC_UPDATE_BLUETOOTH_ACTION_CALL_CHANGED"

    invoke-virtual {v4, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1756
    const/4 v6, 0x4

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v1, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    const-string v7, "payload"

    const-string v8, "state"

    if-nez v6, :cond_1

    const/4 v6, 0x5

    :try_start_1
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v1, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_0

    goto :goto_0

    .line 1761
    :cond_0
    invoke-virtual {v5, v8, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1762
    invoke-virtual {v4, v7, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1763
    iget-object v2, p0, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction$SystemHMIServiceReceiver;->this$0:Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;

    invoke-static {v2}, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->access$1600(Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;)Ljava/lang/ref/WeakReference;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/systemHMI/SystemHMIManagerService;

    invoke-virtual {v4}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Lcom/android/server/systemHMI/SystemHMIManagerService;->set(Ljava/lang/String;)Z

    goto :goto_1

    .line 1757
    :cond_1
    :goto_0
    const/4 v2, 0x1

    invoke-virtual {v5, v8, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1758
    invoke-virtual {v4, v7, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1759
    iget-object v2, p0, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction$SystemHMIServiceReceiver;->this$0:Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;

    invoke-static {v2}, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->access$1600(Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;)Ljava/lang/ref/WeakReference;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/systemHMI/SystemHMIManagerService;

    invoke-virtual {v4}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Lcom/android/server/systemHMI/SystemHMIManagerService;->set(Ljava/lang/String;)Z
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_0

    .line 1767
    .end local v4    # "jsonObject":Lorg/json/JSONObject;
    .end local v5    # "payload":Lorg/json/JSONObject;
    :goto_1
    goto :goto_2

    .line 1765
    :catch_0
    move-exception v2

    .line 1766
    .local v2, "e":Lorg/json/JSONException;
    iget-object v4, p0, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction$SystemHMIServiceReceiver;->this$0:Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;

    invoke-static {v4}, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->access$1700(Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "BroadcastReceiver e:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1769
    .end local v2    # "e":Lorg/json/JSONException;
    :goto_2
    iget-object v2, p0, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction$SystemHMIServiceReceiver;->this$0:Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;

    invoke-static {v2}, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->access$1700(Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;)Ljava/lang/String;

    move-result-object v2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Bluetooth mState = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Landroid/bluetooth/BluetoothHeadsetClientCall;->getState()I

    move-result v5

    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .end local v1    # "state":Ljava/lang/Object;
    .end local v3    # "ss":Landroid/bluetooth/BluetoothHeadsetClientCall;
    goto :goto_3

    .line 1771
    :cond_2
    const-string v1, "android.media.STREAM_MUTE_CHANGED_ACTION"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 1772
    const/4 v1, -0x1

    const-string v3, "android.media.EXTRA_VOLUME_STREAM_TYPE"

    invoke-virtual {p2, v3, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    .line 1773
    .local v1, "stream":I
    const-string v3, "android.media.EXTRA_STREAM_VOLUME_MUTED"

    invoke-virtual {p2, v3, v2}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v2

    .line 1775
    .local v2, "muted":Z
    iget-object v3, p0, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction$SystemHMIServiceReceiver;->this$0:Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;

    invoke-static {v3}, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->access$1700(Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "onReceive STREAM_MUTE_CHANGED_ACTION stream="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " muted="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1777
    iget-object v4, p0, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction$SystemHMIServiceReceiver;->this$0:Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;

    const/4 v8, 0x0

    const-string v5, "Global"

    const-string v6, "DEVICE_SOURCE_TYPE_MUTE_NOTIFY"

    move v7, v1

    move v9, v2

    invoke-static/range {v4 .. v9}, Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;->access$1800(Lcom/android/server/systemHMI/SystemHMIManagerService$InternalClassSystemHMIAction;Ljava/lang/String;Ljava/lang/String;III)V

    goto :goto_4

    .line 1771
    .end local v1    # "stream":I
    .end local v2    # "muted":Z
    :cond_3
    :goto_3
    nop

    .line 1779
    :goto_4
    return-void
.end method
