.class public Lcom/android/server/NetworkTimeUpdateService$SystemHMISystemVIPCallbackImpl;
.super Landroid/app/systemHMI/ISystemHMICallback$Stub;
.source "NetworkTimeUpdateService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/NetworkTimeUpdateService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "SystemHMISystemVIPCallbackImpl"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/NetworkTimeUpdateService;


# direct methods
.method public constructor <init>(Lcom/android/server/NetworkTimeUpdateService;)V
    .locals 0
    .param p1, "this$0"    # Lcom/android/server/NetworkTimeUpdateService;

    .line 415
    iput-object p1, p0, Lcom/android/server/NetworkTimeUpdateService$SystemHMISystemVIPCallbackImpl;->this$0:Lcom/android/server/NetworkTimeUpdateService;

    invoke-direct {p0}, Landroid/app/systemHMI/ISystemHMICallback$Stub;-><init>()V

    return-void
.end method


# virtual methods
.method public getDomainId()Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 459
    const-string v0, "System_VIP"

    return-object v0
.end method

.method public getState(Ljava/lang/String;)V
    .locals 0
    .param p1, "jsonString"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 455
    return-void
.end method

.method public onReceive(Ljava/lang/String;)V
    .locals 20
    .param p1, "jsonString"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 419
    move-object/from16 v1, p0

    const-string v0, "NetworkTimeUpdateService"

    :try_start_0
    new-instance v2, Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    move-object/from16 v3, p1

    :try_start_1
    invoke-direct {v2, v3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 420
    .local v2, "jsonObject":Lorg/json/JSONObject;
    const-string v4, "id"

    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 421
    .local v4, "msgId":Ljava/lang/String;
    const-string v5, "domain"

    invoke-virtual {v2, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 422
    .local v5, "domain":Ljava/lang/String;
    const/4 v6, -0x1

    invoke-virtual {v4}, Ljava/lang/String;->hashCode()I

    move-result v7

    const v8, 0x2ef0ed5

    if-eq v7, v8, :cond_1

    :cond_0
    goto :goto_0

    :cond_1
    const-string v7, "CSD_READ_TIME_RESPONSE"

    invoke-virtual {v4, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_0

    const/4 v6, 0x0

    :goto_0
    if-eqz v6, :cond_2

    goto/16 :goto_1

    .line 424
    :cond_2
    const-string/jumbo v6, "payload"

    invoke-virtual {v2, v6}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v6

    .line 425
    .local v6, "payload":Lorg/json/JSONObject;
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v8, "onReceive msgId: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, ", domain: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, ", payload: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v0, v7}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 426
    if-eqz v6, :cond_4

    .line 427
    const-string/jumbo v7, "year"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v7

    .line 428
    .local v7, "year":I
    const-string/jumbo v8, "month"

    invoke-virtual {v6, v8}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v8

    .line 429
    .local v8, "month":I
    const-string v9, "day"

    invoke-virtual {v6, v9}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v9

    .line 430
    .local v9, "day":I
    const-string v10, "hour"

    invoke-virtual {v6, v10}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v10

    .line 431
    .local v10, "hour":I
    const-string/jumbo v11, "minute"

    invoke-virtual {v6, v11}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v11

    .line 432
    .local v11, "minute":I
    const-string/jumbo v12, "second"

    invoke-virtual {v6, v12}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v12

    .line 433
    .local v12, "second":I
    const/16 v13, 0x7e7

    if-ne v7, v13, :cond_3

    const/4 v13, 0x6

    if-ne v8, v13, :cond_3

    const/4 v13, 0x1

    if-ne v9, v13, :cond_3

    .line 434
    const-string v13, "CSD_READ_TIME_RESPONSE vip time is incorrect, get ntp time"

    invoke-static {v0, v13}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 435
    iget-object v0, v1, Lcom/android/server/NetworkTimeUpdateService$SystemHMISystemVIPCallbackImpl;->this$0:Lcom/android/server/NetworkTimeUpdateService;

    invoke-static {v0}, Lcom/android/server/NetworkTimeUpdateService;->access$100(Lcom/android/server/NetworkTimeUpdateService;)Landroid/os/Handler;

    move-result-object v0

    const/4 v13, 0x5

    invoke-virtual {v0, v13}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    .line 436
    .local v0, "msg":Landroid/os/Message;
    iget-object v13, v1, Lcom/android/server/NetworkTimeUpdateService$SystemHMISystemVIPCallbackImpl;->this$0:Lcom/android/server/NetworkTimeUpdateService;

    invoke-static {v13}, Lcom/android/server/NetworkTimeUpdateService;->access$100(Lcom/android/server/NetworkTimeUpdateService;)Landroid/os/Handler;

    move-result-object v13

    invoke-virtual {v13, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 438
    .end local v0    # "msg":Landroid/os/Message;
    :cond_3
    invoke-static {v7}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v14

    invoke-static {v8}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v15

    invoke-static {v9}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v16

    invoke-static {v10}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v17

    invoke-static {v11}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v18

    invoke-static {v12}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v19

    invoke-static/range {v14 .. v19}, Lcom/android/server/NetworkTimeUpdateService;->access$800(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)J

    move-result-wide v13

    .line 439
    .local v13, "currentTime":J
    invoke-static {v13, v14}, Landroid/os/SystemClock;->setCurrentTimeMillis(J)Z

    .line 440
    nop

    .end local v7    # "year":I
    .end local v8    # "month":I
    .end local v9    # "day":I
    .end local v10    # "hour":I
    .end local v11    # "minute":I
    .end local v12    # "second":I
    .end local v13    # "currentTime":J
    goto :goto_1

    .line 441
    :cond_4
    const-string v7, "CSD_READ_TIME_RESPONSE payload is null"

    invoke-static {v0, v7}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 443
    nop

    .line 449
    .end local v2    # "jsonObject":Lorg/json/JSONObject;
    .end local v4    # "msgId":Ljava/lang/String;
    .end local v5    # "domain":Ljava/lang/String;
    .end local v6    # "payload":Lorg/json/JSONObject;
    :goto_1
    goto :goto_3

    .line 447
    :catch_0
    move-exception v0

    goto :goto_2

    :catch_1
    move-exception v0

    move-object/from16 v3, p1

    .line 448
    .local v0, "e":Ljava/lang/Exception;
    :goto_2
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 450
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_3
    return-void
.end method
