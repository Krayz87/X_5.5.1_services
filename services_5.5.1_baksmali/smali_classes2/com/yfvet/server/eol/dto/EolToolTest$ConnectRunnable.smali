.class Lcom/yfvet/server/eol/dto/EolToolTest$ConnectRunnable;
.super Ljava/lang/Object;
.source "EolToolTest.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yfvet/server/eol/dto/EolToolTest;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "ConnectRunnable"
.end annotation


# instance fields
.field private password:Ljava/lang/String;

.field private ssid:Ljava/lang/String;

.field final synthetic this$0:Lcom/yfvet/server/eol/dto/EolToolTest;

.field private type:Lcom/yfvet/server/eol/dto/EolToolTest$WifiCipherType;


# direct methods
.method public constructor <init>(Lcom/yfvet/server/eol/dto/EolToolTest;Ljava/lang/String;Ljava/lang/String;Lcom/yfvet/server/eol/dto/EolToolTest$WifiCipherType;)V
    .locals 0
    .param p1, "this$0"    # Lcom/yfvet/server/eol/dto/EolToolTest;
    .param p2, "ssid"    # Ljava/lang/String;
    .param p3, "password"    # Ljava/lang/String;
    .param p4, "type"    # Lcom/yfvet/server/eol/dto/EolToolTest$WifiCipherType;

    .line 425
    iput-object p1, p0, Lcom/yfvet/server/eol/dto/EolToolTest$ConnectRunnable;->this$0:Lcom/yfvet/server/eol/dto/EolToolTest;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 426
    iput-object p2, p0, Lcom/yfvet/server/eol/dto/EolToolTest$ConnectRunnable;->ssid:Ljava/lang/String;

    .line 427
    iput-object p2, p1, Lcom/yfvet/server/eol/dto/EolToolTest;->cur_ssid:Ljava/lang/String;

    .line 428
    iput-object p3, p0, Lcom/yfvet/server/eol/dto/EolToolTest$ConnectRunnable;->password:Ljava/lang/String;

    .line 429
    iput-object p4, p0, Lcom/yfvet/server/eol/dto/EolToolTest$ConnectRunnable;->type:Lcom/yfvet/server/eol/dto/EolToolTest$WifiCipherType;

    .line 430
    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .line 436
    :try_start_0
    iget-object v0, p0, Lcom/yfvet/server/eol/dto/EolToolTest$ConnectRunnable;->this$0:Lcom/yfvet/server/eol/dto/EolToolTest;

    iget-object v1, p0, Lcom/yfvet/server/eol/dto/EolToolTest$ConnectRunnable;->ssid:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/yfvet/server/eol/dto/EolToolTest;->isConnected(Ljava/lang/String;)Z

    move-result v0

    .line 437
    .local v0, "isconnected":Z
    invoke-static {}, Lcom/yfvet/server/eol/dto/EolToolTest;->access$000()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "isConnected status isconnected="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 438
    if-eqz v0, :cond_0

    .line 439
    iget-object v1, p0, Lcom/yfvet/server/eol/dto/EolToolTest$ConnectRunnable;->this$0:Lcom/yfvet/server/eol/dto/EolToolTest;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lcom/yfvet/server/eol/dto/EolToolTest;->sendQnxData(Z)V

    .line 440
    return-void

    .line 443
    :cond_0
    iget-object v1, p0, Lcom/yfvet/server/eol/dto/EolToolTest$ConnectRunnable;->this$0:Lcom/yfvet/server/eol/dto/EolToolTest;

    invoke-virtual {v1}, Lcom/yfvet/server/eol/dto/EolToolTest;->openWifi()Z

    .line 444
    const-wide/16 v1, 0xc8

    invoke-static {v1, v2}, Ljava/lang/Thread;->sleep(J)V

    .line 445
    :goto_0
    iget-object v1, p0, Lcom/yfvet/server/eol/dto/EolToolTest$ConnectRunnable;->this$0:Lcom/yfvet/server/eol/dto/EolToolTest;

    iget-object v1, v1, Lcom/yfvet/server/eol/dto/EolToolTest;->wifiManager:Landroid/net/wifi/WifiManager;

    invoke-virtual {v1}, Landroid/net/wifi/WifiManager;->getWifiState()I

    move-result v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    const/4 v2, 0x2

    if-ne v1, v2, :cond_1

    .line 447
    const-wide/16 v1, 0x64

    :try_start_1
    invoke-static {v1, v2}, Ljava/lang/Thread;->sleep(J)V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 449
    :goto_1
    goto :goto_0

    .line 448
    :catch_0
    move-exception v1

    goto :goto_1

    .line 452
    :cond_1
    :try_start_2
    iget-object v1, p0, Lcom/yfvet/server/eol/dto/EolToolTest$ConnectRunnable;->this$0:Lcom/yfvet/server/eol/dto/EolToolTest;

    iget-object v2, p0, Lcom/yfvet/server/eol/dto/EolToolTest$ConnectRunnable;->ssid:Ljava/lang/String;

    iget-object v3, p0, Lcom/yfvet/server/eol/dto/EolToolTest$ConnectRunnable;->password:Ljava/lang/String;

    iget-object v4, p0, Lcom/yfvet/server/eol/dto/EolToolTest$ConnectRunnable;->type:Lcom/yfvet/server/eol/dto/EolToolTest$WifiCipherType;

    invoke-static {v1, v2, v3, v4}, Lcom/yfvet/server/eol/dto/EolToolTest;->access$200(Lcom/yfvet/server/eol/dto/EolToolTest;Ljava/lang/String;Ljava/lang/String;Lcom/yfvet/server/eol/dto/EolToolTest$WifiCipherType;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v1

    .line 454
    .local v1, "wifiConfig":Landroid/net/wifi/WifiConfiguration;
    if-nez v1, :cond_2

    .line 455
    invoke-static {}, Lcom/yfvet/server/eol/dto/EolToolTest;->access$000()Ljava/lang/String;

    move-result-object v2

    const-string v3, "wifiConfig is null!"

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 456
    iget-object v2, p0, Lcom/yfvet/server/eol/dto/EolToolTest$ConnectRunnable;->this$0:Lcom/yfvet/server/eol/dto/EolToolTest;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Lcom/yfvet/server/eol/dto/EolToolTest;->sendQnxData(Z)V

    .line 457
    return-void

    .line 460
    :cond_2
    iget-object v2, p0, Lcom/yfvet/server/eol/dto/EolToolTest$ConnectRunnable;->this$0:Lcom/yfvet/server/eol/dto/EolToolTest;

    iget-object v2, v2, Lcom/yfvet/server/eol/dto/EolToolTest;->wifiManager:Landroid/net/wifi/WifiManager;

    const/4 v3, 0x0

    invoke-virtual {v2, v1, v3}, Landroid/net/wifi/WifiManager;->save(Landroid/net/wifi/WifiConfiguration;Landroid/net/wifi/WifiManager$ActionListener;)V

    .line 461
    iget-object v2, p0, Lcom/yfvet/server/eol/dto/EolToolTest$ConnectRunnable;->this$0:Lcom/yfvet/server/eol/dto/EolToolTest;

    iget-object v2, v2, Lcom/yfvet/server/eol/dto/EolToolTest;->wifiManager:Landroid/net/wifi/WifiManager;

    invoke-virtual {v2, v1, v3}, Landroid/net/wifi/WifiManager;->connect(Landroid/net/wifi/WifiConfiguration;Landroid/net/wifi/WifiManager$ActionListener;)V

    .line 463
    const/4 v2, 0x0

    .line 464
    .local v2, "count":I
    const/4 v0, 0x0

    .line 466
    :cond_3
    iget-object v3, p0, Lcom/yfvet/server/eol/dto/EolToolTest$ConnectRunnable;->this$0:Lcom/yfvet/server/eol/dto/EolToolTest;

    iget-object v4, p0, Lcom/yfvet/server/eol/dto/EolToolTest$ConnectRunnable;->ssid:Ljava/lang/String;

    invoke-virtual {v3, v4}, Lcom/yfvet/server/eol/dto/EolToolTest;->isConnected(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_4

    .line 467
    const/4 v0, 0x1

    .line 468
    goto :goto_2

    .line 470
    :cond_4
    add-int/lit8 v2, v2, 0x1

    .line 471
    const-wide/16 v3, 0x1f4

    invoke-static {v3, v4}, Ljava/lang/Thread;->sleep(J)V

    .line 472
    const/16 v3, 0x14

    if-lt v2, v3, :cond_3

    .line 473
    :goto_2
    invoke-static {}, Lcom/yfvet/server/eol/dto/EolToolTest;->access$000()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "count = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " isconnected = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 474
    iget-object v3, p0, Lcom/yfvet/server/eol/dto/EolToolTest$ConnectRunnable;->this$0:Lcom/yfvet/server/eol/dto/EolToolTest;

    invoke-virtual {v3, v0}, Lcom/yfvet/server/eol/dto/EolToolTest;->sendQnxData(Z)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    .line 478
    .end local v0    # "isconnected":Z
    .end local v1    # "wifiConfig":Landroid/net/wifi/WifiConfiguration;
    .end local v2    # "count":I
    goto :goto_3

    .line 475
    :catch_1
    move-exception v0

    .line 477
    .local v0, "e":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 479
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_3
    return-void
.end method
