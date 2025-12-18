.class public Lcom/yfvet/server/eol/EndOfLineService$EolBroadcastReceiver;
.super Landroid/content/BroadcastReceiver;
.source "EndOfLineService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yfvet/server/eol/EndOfLineService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "EolBroadcastReceiver"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yfvet/server/eol/EndOfLineService;


# direct methods
.method public constructor <init>(Lcom/yfvet/server/eol/EndOfLineService;)V
    .locals 0
    .param p1, "this$0"    # Lcom/yfvet/server/eol/EndOfLineService;

    .line 338
    iput-object p1, p0, Lcom/yfvet/server/eol/EndOfLineService$EolBroadcastReceiver;->this$0:Lcom/yfvet/server/eol/EndOfLineService;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 17
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .line 341
    move-object/from16 v0, p0

    move-object/from16 v1, p2

    invoke-virtual/range {p2 .. p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v2

    .line 343
    .local v2, "action":Ljava/lang/String;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "onReceive: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "EolService"

    invoke-static {v4, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 344
    const-string v3, "ACTION_CAR_DIAG_RESPONSE_MESSAGE_NOTIFY"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_9

    .line 345
    const-string v3, "length"

    const/4 v5, 0x0

    invoke-virtual {v1, v3, v5}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v3

    .line 346
    .local v3, "length":I
    const-string v6, "did_id"

    invoke-virtual {v1, v6}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 347
    .local v6, "did_id":Ljava/lang/String;
    const-string v7, "status"

    invoke-virtual {v1, v7, v5}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v7

    .line 348
    .local v7, "status":I
    const-string v8, "did_data"

    invoke-virtual {v1, v8}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 350
    .local v8, "did_data":Ljava/lang/String;
    const/16 v9, 0x46

    new-array v10, v9, [B

    .line 351
    .local v10, "SendData":[B
    invoke-static {v10, v5}, Ljava/util/Arrays;->fill([BB)V

    .line 353
    const/16 v11, 0x3c

    if-le v3, v11, :cond_0

    const/16 v3, 0x3c

    .line 355
    :cond_0
    const/16 v12, 0xfe

    const/4 v13, 0x4

    if-ne v7, v12, :cond_1

    .line 356
    int-to-byte v12, v3

    aput-byte v12, v10, v13

    goto :goto_0

    .line 358
    :cond_1
    const/4 v3, 0x0

    .line 359
    int-to-byte v12, v3

    aput-byte v12, v10, v13

    .line 362
    :goto_0
    iget-object v12, v0, Lcom/yfvet/server/eol/EndOfLineService$EolBroadcastReceiver;->this$0:Lcom/yfvet/server/eol/EndOfLineService;

    iget-object v12, v12, Lcom/yfvet/server/eol/EndOfLineService;->utils:Lcom/yfvet/server/eol/dto/EolToolTest;

    if-nez v12, :cond_2

    .line 363
    iget-object v12, v0, Lcom/yfvet/server/eol/EndOfLineService$EolBroadcastReceiver;->this$0:Lcom/yfvet/server/eol/EndOfLineService;

    new-instance v13, Lcom/yfvet/server/eol/dto/EolToolTest;

    iget-object v14, v0, Lcom/yfvet/server/eol/EndOfLineService$EolBroadcastReceiver;->this$0:Lcom/yfvet/server/eol/EndOfLineService;

    iget-object v14, v14, Lcom/yfvet/server/eol/EndOfLineService;->mWifiManager:Landroid/net/wifi/WifiManager;

    iget-object v15, v0, Lcom/yfvet/server/eol/EndOfLineService$EolBroadcastReceiver;->this$0:Lcom/yfvet/server/eol/EndOfLineService;

    invoke-static {v15}, Lcom/yfvet/server/eol/EndOfLineService;->access$1300(Lcom/yfvet/server/eol/EndOfLineService;)Landroid/content/Context;

    move-result-object v15

    invoke-direct {v13, v14, v15}, Lcom/yfvet/server/eol/dto/EolToolTest;-><init>(Landroid/net/wifi/WifiManager;Landroid/content/Context;)V

    iput-object v13, v12, Lcom/yfvet/server/eol/EndOfLineService;->utils:Lcom/yfvet/server/eol/dto/EolToolTest;

    .line 365
    :cond_2
    if-eqz v6, :cond_5

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v12

    if-eqz v12, :cond_5

    .line 366
    iget-object v12, v0, Lcom/yfvet/server/eol/EndOfLineService$EolBroadcastReceiver;->this$0:Lcom/yfvet/server/eol/EndOfLineService;

    iget-object v12, v12, Lcom/yfvet/server/eol/EndOfLineService;->utils:Lcom/yfvet/server/eol/dto/EolToolTest;

    invoke-virtual {v12, v6}, Lcom/yfvet/server/eol/dto/EolToolTest;->hexStringToBytes(Ljava/lang/String;)[B

    move-result-object v12

    .line 367
    .local v12, "temp":[B
    array-length v13, v12

    const/4 v14, 0x2

    const-string v15, "did_id = "

    if-lt v13, v14, :cond_3

    .line 368
    const/4 v13, 0x5

    aput-byte v5, v10, v13

    .line 369
    const/4 v13, 0x6

    aput-byte v5, v10, v13

    .line 370
    const/4 v13, 0x7

    aget-byte v14, v12, v5

    aput-byte v14, v10, v13

    .line 371
    const/16 v13, 0x8

    const/4 v14, 0x1

    aget-byte v16, v12, v14

    aput-byte v16, v10, v13

    .line 372
    iget-object v13, v0, Lcom/yfvet/server/eol/EndOfLineService$EolBroadcastReceiver;->this$0:Lcom/yfvet/server/eol/EndOfLineService;

    invoke-static {v13}, Lcom/yfvet/server/eol/EndOfLineService;->access$000(Lcom/yfvet/server/eol/EndOfLineService;)Z

    move-result v13

    if-eqz v13, :cond_5

    .line 373
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v15, ", temp = "

    invoke-virtual {v13, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v15, v12, v5

    invoke-virtual {v13, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v15, ", "

    invoke-virtual {v13, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v14, v12, v14

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-static {v4, v13}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 375
    :cond_3
    iget-object v5, v0, Lcom/yfvet/server/eol/EndOfLineService$EolBroadcastReceiver;->this$0:Lcom/yfvet/server/eol/EndOfLineService;

    invoke-static {v5}, Lcom/yfvet/server/eol/EndOfLineService;->access$000(Lcom/yfvet/server/eol/EndOfLineService;)Z

    move-result v5

    if-eqz v5, :cond_4

    .line 376
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, ", DID ERROR!!!"

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 377
    :cond_4
    return-void

    .line 381
    .end local v12    # "temp":[B
    :cond_5
    :goto_1
    const/16 v12, 0x9

    int-to-byte v13, v7

    aput-byte v13, v10, v12

    .line 383
    if-eqz v8, :cond_7

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v12

    if-eqz v12, :cond_7

    .line 384
    iget-object v12, v0, Lcom/yfvet/server/eol/EndOfLineService$EolBroadcastReceiver;->this$0:Lcom/yfvet/server/eol/EndOfLineService;

    iget-object v12, v12, Lcom/yfvet/server/eol/EndOfLineService;->utils:Lcom/yfvet/server/eol/dto/EolToolTest;

    invoke-virtual {v12, v8}, Lcom/yfvet/server/eol/dto/EolToolTest;->hexStringToBytes(Ljava/lang/String;)[B

    move-result-object v12

    .line 386
    .local v12, "temp2":[B
    if-eqz v3, :cond_7

    .line 387
    const/16 v13, 0xa

    array-length v14, v12

    if-le v14, v11, :cond_6

    goto :goto_2

    :cond_6
    array-length v11, v12

    :goto_2
    invoke-static {v12, v5, v10, v13, v11}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 391
    .end local v12    # "temp2":[B
    :cond_7
    iget-object v5, v0, Lcom/yfvet/server/eol/EndOfLineService$EolBroadcastReceiver;->this$0:Lcom/yfvet/server/eol/EndOfLineService;

    invoke-static {v5}, Lcom/yfvet/server/eol/EndOfLineService;->access$000(Lcom/yfvet/server/eol/EndOfLineService;)Z

    move-result v5

    if-eqz v5, :cond_8

    .line 392
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "ACTION_CAR_DIAG_RESPONSE_MESSAGE_NOTIFY length = "

    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v11, ", did_id = "

    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v11, ", status = "

    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v11, " did_data = "

    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 393
    :cond_8
    iget-object v4, v0, Lcom/yfvet/server/eol/EndOfLineService$EolBroadcastReceiver;->this$0:Lcom/yfvet/server/eol/EndOfLineService;

    iget-object v4, v4, Lcom/yfvet/server/eol/EndOfLineService;->mDbus:Lcom/yfvet/javadbus/Dbus;

    const-string v5, "AI.diag.sigin"

    const-string v11, "CarDiag_Response_Message"

    invoke-virtual {v4, v5, v11, v9, v10}, Lcom/yfvet/javadbus/Dbus;->Send(Ljava/lang/String;Ljava/lang/String;I[B)Z

    .line 395
    .end local v3    # "length":I
    .end local v6    # "did_id":Ljava/lang/String;
    .end local v7    # "status":I
    .end local v8    # "did_data":Ljava/lang/String;
    .end local v10    # "SendData":[B
    :cond_9
    return-void
.end method
