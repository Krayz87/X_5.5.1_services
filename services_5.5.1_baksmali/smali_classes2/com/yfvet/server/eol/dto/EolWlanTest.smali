.class public Lcom/yfvet/server/eol/dto/EolWlanTest;
.super Ljava/lang/Object;
.source "EolWlanTest.java"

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

    .line 32
    const-class v0, Lcom/yfvet/server/eol/dto/EolWlanTest;

    .line 33
    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/yfvet/server/eol/dto/EolWlanTest;->TAG:Ljava/lang/String;

    .line 32
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/yfvet/server/eol/dto/EolWlanTest;->DBUG:Z

    .line 36
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/yfvet/server/eol/dto/EolWlanTest;->mContext:Landroid/content/Context;

    .line 37
    iput-object v0, p0, Lcom/yfvet/server/eol/dto/EolWlanTest;->mService:Lcom/yfvet/server/eol/EndOfLineService;

    .line 38
    iput-object v0, p0, Lcom/yfvet/server/eol/dto/EolWlanTest;->mDbus:Lcom/yfvet/javadbus/Dbus;

    .line 45
    iput-object p1, p0, Lcom/yfvet/server/eol/dto/EolWlanTest;->mContext:Landroid/content/Context;

    .line 46
    return-void
.end method


# virtual methods
.method public handleEolCommand(I[B)V
    .locals 24
    .param p1, "len"    # I
    .param p2, "pl"    # [B

    .line 51
    move-object/from16 v0, p0

    move/from16 v1, p1

    move-object/from16 v2, p2

    iget-boolean v3, v0, Lcom/yfvet/server/eol/dto/EolWlanTest;->DBUG:Z

    if-eqz v3, :cond_0

    sget-object v3, Lcom/yfvet/server/eol/dto/EolWlanTest;->TAG:Ljava/lang/String;

    const-string v4, "handle Wifi EOL Test"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 52
    :cond_0
    if-nez v2, :cond_1

    .line 53
    sget-object v3, Lcom/yfvet/server/eol/dto/EolWlanTest;->TAG:Ljava/lang/String;

    const-string v4, "pl is not right"

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 55
    return-void

    .line 58
    :cond_1
    array-length v3, v2

    const/4 v4, 0x4

    const-string v5, "Wifi_Response_Message"

    const-string v6, "AI.eol.sigin"

    const-string v7, ", "

    const/16 v8, 0xe

    const/4 v9, 0x3

    const/4 v10, 0x2

    const/4 v11, 0x1

    const/4 v12, 0x0

    if-ne v3, v10, :cond_8

    aget-byte v3, v2, v12

    if-ne v3, v8, :cond_8

    aget-byte v3, v2, v11

    const/16 v13, 0xd

    if-ne v3, v13, :cond_8

    .line 59
    iget-object v3, v0, Lcom/yfvet/server/eol/dto/EolWlanTest;->mService:Lcom/yfvet/server/eol/EndOfLineService;

    iget-object v3, v3, Lcom/yfvet/server/eol/EndOfLineService;->utils:Lcom/yfvet/server/eol/dto/EolToolTest;

    invoke-virtual {v3}, Lcom/yfvet/server/eol/dto/EolToolTest;->openWifi()Z

    .line 61
    iget-object v3, v0, Lcom/yfvet/server/eol/dto/EolWlanTest;->mService:Lcom/yfvet/server/eol/EndOfLineService;

    iget-object v3, v3, Lcom/yfvet/server/eol/EndOfLineService;->utils:Lcom/yfvet/server/eol/dto/EolToolTest;

    iget-object v14, v0, Lcom/yfvet/server/eol/dto/EolWlanTest;->mService:Lcom/yfvet/server/eol/EndOfLineService;

    iget-object v14, v14, Lcom/yfvet/server/eol/EndOfLineService;->utils:Lcom/yfvet/server/eol/dto/EolToolTest;

    iget-object v14, v14, Lcom/yfvet/server/eol/dto/EolToolTest;->cur_ssid:Ljava/lang/String;

    invoke-virtual {v3, v14}, Lcom/yfvet/server/eol/dto/EolToolTest;->isConnected(Ljava/lang/String;)Z

    move-result v3

    const/4 v14, -0x1

    if-nez v3, :cond_3

    .line 62
    new-array v3, v4, [B

    .line 63
    .local v3, "SendData":[B
    aput-byte v8, v3, v12

    .line 64
    aput-byte v13, v3, v11

    .line 65
    aput-byte v14, v3, v10

    .line 66
    aput-byte v14, v3, v9

    .line 68
    iget-boolean v8, v0, Lcom/yfvet/server/eol/dto/EolWlanTest;->DBUG:Z

    if-eqz v8, :cond_2

    .line 69
    sget-object v8, Lcom/yfvet/server/eol/dto/EolWlanTest;->TAG:Ljava/lang/String;

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "wifi not connectSendData = "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v12, v3, v12

    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v11, v3, v11

    invoke-virtual {v13, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v10, v3, v10

    invoke-virtual {v13, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v7, v3, v9

    invoke-virtual {v13, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v8, v7}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 70
    :cond_2
    iget-object v7, v0, Lcom/yfvet/server/eol/dto/EolWlanTest;->mDbus:Lcom/yfvet/javadbus/Dbus;

    invoke-virtual {v7, v6, v5, v4, v3}, Lcom/yfvet/javadbus/Dbus;->Send(Ljava/lang/String;Ljava/lang/String;I[B)Z

    .line 71
    return-void

    .line 74
    .end local v3    # "SendData":[B
    :cond_3
    iget-object v3, v0, Lcom/yfvet/server/eol/dto/EolWlanTest;->mService:Lcom/yfvet/server/eol/EndOfLineService;

    iget-object v3, v3, Lcom/yfvet/server/eol/EndOfLineService;->mWifiManager:Landroid/net/wifi/WifiManager;

    invoke-virtual {v3}, Landroid/net/wifi/WifiManager;->getConnectionInfo()Landroid/net/wifi/WifiInfo;

    move-result-object v3

    .line 75
    .local v3, "info":Landroid/net/wifi/WifiInfo;
    invoke-virtual {v3}, Landroid/net/wifi/WifiInfo;->getRssi()I

    move-result v15

    .line 76
    .local v15, "strength":I
    invoke-virtual {v3}, Landroid/net/wifi/WifiInfo;->getLinkSpeed()I

    move-result v16

    .line 77
    .local v16, "speed":I
    const-string v17, "Mbps"

    .line 78
    .local v17, "units":Ljava/lang/String;
    invoke-virtual {v3}, Landroid/net/wifi/WifiInfo;->getSSID()Ljava/lang/String;

    move-result-object v9

    .line 79
    .local v9, "ssid":Ljava/lang/String;
    invoke-virtual {v3}, Landroid/net/wifi/WifiInfo;->getFrequency()I

    move-result v14

    .line 81
    .local v14, "freq":I
    iget-object v10, v0, Lcom/yfvet/server/eol/dto/EolWlanTest;->mService:Lcom/yfvet/server/eol/EndOfLineService;

    iget-object v10, v10, Lcom/yfvet/server/eol/EndOfLineService;->utils:Lcom/yfvet/server/eol/dto/EolToolTest;

    invoke-virtual {v10}, Lcom/yfvet/server/eol/dto/EolToolTest;->getWifiScanResult()Ljava/util/List;

    move-result-object v10

    .line 82
    .local v10, "results":Ljava/util/List;, "Ljava/util/List<Landroid/net/wifi/ScanResult;>;"
    const-string v20, "The existing network is: \n\n"

    .line 84
    .local v20, "otherwifi":Ljava/lang/String;
    invoke-interface {v10}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v21

    move-object/from16 v11, v20

    .end local v20    # "otherwifi":Ljava/lang/String;
    .local v11, "otherwifi":Ljava/lang/String;
    :goto_0
    invoke-interface/range {v21 .. v21}, Ljava/util/Iterator;->hasNext()Z

    move-result v20

    if-eqz v20, :cond_4

    invoke-interface/range {v21 .. v21}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v20

    move-object/from16 v13, v20

    check-cast v13, Landroid/net/wifi/ScanResult;

    .line 85
    .local v13, "result":Landroid/net/wifi/ScanResult;
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v12, v13, Landroid/net/wifi/ScanResult;->SSID:Ljava/lang/String;

    invoke-virtual {v8, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v12, ":"

    invoke-virtual {v8, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v12, v13, Landroid/net/wifi/ScanResult;->level:I

    invoke-virtual {v8, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v12, "\n"

    invoke-virtual {v8, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    .line 86
    .end local v13    # "result":Landroid/net/wifi/ScanResult;
    const/16 v8, 0xe

    const/4 v12, 0x0

    const/16 v13, 0xd

    goto :goto_0

    .line 88
    :cond_4
    iget-object v8, v0, Lcom/yfvet/server/eol/dto/EolWlanTest;->mService:Lcom/yfvet/server/eol/EndOfLineService;

    iget-object v8, v8, Lcom/yfvet/server/eol/EndOfLineService;->utils:Lcom/yfvet/server/eol/dto/EolToolTest;

    invoke-virtual {v8, v14}, Lcom/yfvet/server/eol/dto/EolToolTest;->is24GHzWifi(I)Z

    move-result v8

    .line 89
    .local v8, "is_24g":Z
    iget-object v12, v0, Lcom/yfvet/server/eol/dto/EolWlanTest;->mService:Lcom/yfvet/server/eol/EndOfLineService;

    iget-object v12, v12, Lcom/yfvet/server/eol/EndOfLineService;->utils:Lcom/yfvet/server/eol/dto/EolToolTest;

    invoke-virtual {v12, v14}, Lcom/yfvet/server/eol/dto/EolToolTest;->is5GHzWifi(I)Z

    move-result v12

    .line 90
    .local v12, "is_5g":Z
    iget-object v13, v0, Lcom/yfvet/server/eol/dto/EolWlanTest;->mService:Lcom/yfvet/server/eol/EndOfLineService;

    iget-object v13, v13, Lcom/yfvet/server/eol/EndOfLineService;->utils:Lcom/yfvet/server/eol/dto/EolToolTest;

    invoke-virtual {v13, v15}, Lcom/yfvet/server/eol/dto/EolToolTest;->getWifiSignal(I)I

    move-result v13

    .line 91
    .local v13, "rssi_level":I
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v22, v3

    .end local v3    # "info":Landroid/net/wifi/WifiInfo;
    .local v22, "info":Landroid/net/wifi/WifiInfo;
    const-string v3, "We are connecting to "

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " at "

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static/range {v16 .. v16}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " freq = "

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "2.4g: "

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v3, " 5g: "

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v12}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v3, " ,Strength: "

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " rssi_level: "

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 92
    .local v3, "text":Ljava/lang/String;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v23, v9

    .end local v9    # "ssid":Ljava/lang/String;
    .local v23, "ssid":Ljava/lang/String;
    const-string v9, "\n\n"

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 93
    .end local v11    # "otherwifi":Ljava/lang/String;
    .local v4, "otherwifi":Ljava/lang/String;
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 94
    sget-object v9, Lcom/yfvet/server/eol/dto/EolWlanTest;->TAG:Ljava/lang/String;

    invoke-static {v9, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 96
    const/4 v9, 0x4

    new-array v11, v9, [B

    .line 97
    .local v11, "SendData":[B
    const/16 v9, 0xe

    const/16 v20, 0x0

    aput-byte v9, v11, v20

    .line 98
    move-object/from16 v20, v3

    const/4 v3, 0x1

    const/16 v9, 0xd

    .end local v3    # "text":Ljava/lang/String;
    .local v20, "text":Ljava/lang/String;
    aput-byte v9, v11, v3

    .line 99
    if-ne v8, v3, :cond_5

    .line 100
    int-to-byte v9, v13

    const/16 v19, 0x2

    aput-byte v9, v11, v19

    const/4 v9, -0x1

    goto :goto_1

    .line 102
    :cond_5
    const/16 v19, 0x2

    const/4 v9, -0x1

    aput-byte v9, v11, v19

    .line 104
    :goto_1
    if-ne v12, v3, :cond_6

    .line 105
    int-to-byte v3, v13

    const/16 v18, 0x3

    aput-byte v3, v11, v18

    goto :goto_2

    .line 107
    :cond_6
    const/16 v18, 0x3

    aput-byte v9, v11, v18

    .line 110
    :goto_2
    iget-object v3, v0, Lcom/yfvet/server/eol/dto/EolWlanTest;->mDbus:Lcom/yfvet/javadbus/Dbus;

    const/4 v9, 0x4

    invoke-virtual {v3, v6, v5, v9, v11}, Lcom/yfvet/javadbus/Dbus;->Send(Ljava/lang/String;Ljava/lang/String;I[B)Z

    .line 111
    iget-boolean v3, v0, Lcom/yfvet/server/eol/dto/EolWlanTest;->DBUG:Z

    if-eqz v3, :cond_7

    .line 112
    sget-object v3, Lcom/yfvet/server/eol/dto/EolWlanTest;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "wifi get strength rssiSendData = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v6, 0x0

    aget-byte v6, v11, v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v6, 0x1

    aget-byte v6, v11, v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v6, 0x2

    aget-byte v6, v11, v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v6, 0x3

    aget-byte v6, v11, v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 113
    .end local v4    # "otherwifi":Ljava/lang/String;
    .end local v8    # "is_24g":Z
    .end local v10    # "results":Ljava/util/List;, "Ljava/util/List<Landroid/net/wifi/ScanResult;>;"
    .end local v11    # "SendData":[B
    .end local v12    # "is_5g":Z
    .end local v13    # "rssi_level":I
    .end local v14    # "freq":I
    .end local v15    # "strength":I
    .end local v16    # "speed":I
    .end local v17    # "units":Ljava/lang/String;
    .end local v20    # "text":Ljava/lang/String;
    .end local v22    # "info":Landroid/net/wifi/WifiInfo;
    .end local v23    # "ssid":Ljava/lang/String;
    :cond_7
    goto/16 :goto_6

    :cond_8
    array-length v3, v2

    if-ne v3, v1, :cond_c

    const/4 v3, 0x0

    aget-byte v4, v2, v3

    const/16 v8, 0xe

    if-ne v4, v8, :cond_c

    const/4 v4, 0x1

    aget-byte v9, v2, v4

    if-ne v9, v8, :cond_c

    .line 114
    add-int/lit8 v4, v1, -0x2

    .line 115
    .local v4, "length":I
    new-array v8, v4, [B

    .line 116
    .local v8, "content":[B
    invoke-static {v8, v3}, Ljava/util/Arrays;->fill([BB)V

    .line 117
    const/4 v9, 0x2

    invoke-static {v2, v9, v8, v3, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 119
    new-instance v3, Ljava/lang/String;

    invoke-direct {v3, v8}, Ljava/lang/String;-><init>([B)V

    .line 120
    .local v3, "data":Ljava/lang/String;
    sget-object v9, Lcom/yfvet/server/eol/dto/EolWlanTest;->TAG:Ljava/lang/String;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "data = "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 121
    const-string v9, "---"

    invoke-virtual {v3, v9}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v9

    .line 122
    .local v9, "result":[Ljava/lang/String;
    array-length v10, v9

    const/4 v11, 0x0

    :goto_3
    if-ge v11, v10, :cond_9

    aget-object v12, v9, v11

    .line 123
    .local v12, "str":Ljava/lang/String;
    sget-object v13, Lcom/yfvet/server/eol/dto/EolWlanTest;->TAG:Ljava/lang/String;

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "content = "

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-static {v13, v14}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 122
    .end local v12    # "str":Ljava/lang/String;
    add-int/lit8 v11, v11, 0x1

    goto :goto_3

    .line 125
    :cond_9
    const/4 v10, 0x0

    aget-object v11, v9, v10

    .line 126
    .local v11, "ssid":Ljava/lang/String;
    const/4 v12, 0x1

    aget-object v13, v9, v12

    .line 128
    .local v13, "password":Ljava/lang/String;
    if-eqz v9, :cond_a

    array-length v14, v9

    const/4 v15, 0x2

    if-ne v14, v15, :cond_a

    aget-object v14, v9, v10

    if-eqz v14, :cond_a

    aget-object v14, v9, v12

    if-eqz v14, :cond_a

    .line 129
    iget-object v5, v0, Lcom/yfvet/server/eol/dto/EolWlanTest;->mService:Lcom/yfvet/server/eol/EndOfLineService;

    iget-object v5, v5, Lcom/yfvet/server/eol/EndOfLineService;->utils:Lcom/yfvet/server/eol/dto/EolToolTest;

    aget-object v6, v9, v10

    aget-object v7, v9, v12

    sget-object v10, Lcom/yfvet/server/eol/dto/EolToolTest$WifiCipherType;->WIFICIPHER_WPA:Lcom/yfvet/server/eol/dto/EolToolTest$WifiCipherType;

    invoke-virtual {v5, v6, v7, v10}, Lcom/yfvet/server/eol/dto/EolToolTest;->connect(Ljava/lang/String;Ljava/lang/String;Lcom/yfvet/server/eol/dto/EolToolTest$WifiCipherType;)V

    goto :goto_4

    .line 131
    :cond_a
    const/4 v10, 0x3

    new-array v12, v10, [B

    .line 132
    .local v12, "SendData":[B
    const/16 v10, 0xe

    const/4 v14, 0x0

    aput-byte v10, v12, v14

    .line 133
    const/4 v15, 0x1

    aput-byte v10, v12, v15

    .line 134
    const/4 v10, 0x2

    aput-byte v14, v12, v10

    .line 136
    iget-boolean v10, v0, Lcom/yfvet/server/eol/dto/EolWlanTest;->DBUG:Z

    if-eqz v10, :cond_b

    .line 137
    sget-object v10, Lcom/yfvet/server/eol/dto/EolWlanTest;->TAG:Ljava/lang/String;

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Network fail connected--- SendData = "

    invoke-virtual {v15, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v1, v12, v14

    invoke-virtual {v15, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v1, 0x1

    aget-byte v1, v12, v1

    invoke-virtual {v15, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v1, 0x2

    aget-byte v1, v12, v1

    invoke-virtual {v15, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v10, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 139
    :cond_b
    iget-object v1, v0, Lcom/yfvet/server/eol/dto/EolWlanTest;->mDbus:Lcom/yfvet/javadbus/Dbus;

    const/4 v7, 0x3

    invoke-virtual {v1, v6, v5, v7, v12}, Lcom/yfvet/javadbus/Dbus;->Send(Ljava/lang/String;Ljava/lang/String;I[B)Z

    .line 142
    .end local v3    # "data":Ljava/lang/String;
    .end local v4    # "length":I
    .end local v8    # "content":[B
    .end local v9    # "result":[Ljava/lang/String;
    .end local v11    # "ssid":Ljava/lang/String;
    .end local v12    # "SendData":[B
    .end local v13    # "password":Ljava/lang/String;
    :goto_4
    goto/16 :goto_6

    :cond_c
    array-length v1, v2

    const/4 v3, 0x2

    if-ne v1, v3, :cond_e

    const/4 v1, 0x0

    aget-byte v3, v2, v1

    const/16 v1, 0xe

    if-ne v3, v1, :cond_e

    const/4 v3, 0x1

    aget-byte v4, v2, v3

    if-ne v4, v3, :cond_e

    .line 143
    iget-object v4, v0, Lcom/yfvet/server/eol/dto/EolWlanTest;->mService:Lcom/yfvet/server/eol/EndOfLineService;

    iget-object v4, v4, Lcom/yfvet/server/eol/EndOfLineService;->utils:Lcom/yfvet/server/eol/dto/EolToolTest;

    invoke-virtual {v4}, Lcom/yfvet/server/eol/dto/EolToolTest;->setWifiTestOn()Z

    move-result v4

    .line 144
    .local v4, "status":Z
    const/4 v8, 0x3

    new-array v9, v8, [B

    .line 145
    .local v9, "SendData":[B
    const/4 v8, 0x0

    aput-byte v1, v9, v8

    .line 146
    aput-byte v3, v9, v3

    .line 147
    int-to-byte v1, v4

    const/4 v3, 0x2

    aput-byte v1, v9, v3

    .line 149
    iget-object v1, v0, Lcom/yfvet/server/eol/dto/EolWlanTest;->mDbus:Lcom/yfvet/javadbus/Dbus;

    const/4 v3, 0x3

    invoke-virtual {v1, v6, v5, v3, v9}, Lcom/yfvet/javadbus/Dbus;->Send(Ljava/lang/String;Ljava/lang/String;I[B)Z

    .line 150
    iget-boolean v1, v0, Lcom/yfvet/server/eol/dto/EolWlanTest;->DBUG:Z

    if-eqz v1, :cond_d

    .line 151
    sget-object v1, Lcom/yfvet/server/eol/dto/EolWlanTest;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "wifi test mode onSendData = "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v5, 0x0

    aget-byte v5, v9, v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v5, 0x1

    aget-byte v5, v9, v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v5, 0x2

    aget-byte v5, v9, v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 152
    .end local v4    # "status":Z
    .end local v9    # "SendData":[B
    :cond_d
    goto/16 :goto_6

    :cond_e
    array-length v1, v2

    const/4 v3, 0x2

    if-ne v1, v3, :cond_10

    const/4 v1, 0x0

    aget-byte v4, v2, v1

    const/16 v1, 0xe

    if-ne v4, v1, :cond_10

    const/4 v4, 0x1

    aget-byte v8, v2, v4

    if-ne v8, v3, :cond_10

    .line 153
    iget-object v8, v0, Lcom/yfvet/server/eol/dto/EolWlanTest;->mService:Lcom/yfvet/server/eol/EndOfLineService;

    iget-object v8, v8, Lcom/yfvet/server/eol/EndOfLineService;->utils:Lcom/yfvet/server/eol/dto/EolToolTest;

    invoke-virtual {v8}, Lcom/yfvet/server/eol/dto/EolToolTest;->setWifiTestOff()Z

    move-result v8

    .line 154
    .local v8, "status":Z
    const/4 v9, 0x3

    new-array v10, v9, [B

    .line 155
    .local v10, "SendData":[B
    const/4 v9, 0x0

    aput-byte v1, v10, v9

    .line 156
    aput-byte v3, v10, v4

    .line 157
    int-to-byte v1, v8

    aput-byte v1, v10, v3

    .line 159
    iget-object v1, v0, Lcom/yfvet/server/eol/dto/EolWlanTest;->mDbus:Lcom/yfvet/javadbus/Dbus;

    const/4 v3, 0x3

    invoke-virtual {v1, v6, v5, v3, v10}, Lcom/yfvet/javadbus/Dbus;->Send(Ljava/lang/String;Ljava/lang/String;I[B)Z

    .line 160
    iget-boolean v1, v0, Lcom/yfvet/server/eol/dto/EolWlanTest;->DBUG:Z

    if-eqz v1, :cond_f

    .line 161
    sget-object v1, Lcom/yfvet/server/eol/dto/EolWlanTest;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "wifi test mode offSendData = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v4, 0x0

    aget-byte v4, v10, v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v4, 0x1

    aget-byte v4, v10, v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v4, 0x2

    aget-byte v4, v10, v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 162
    .end local v8    # "status":Z
    .end local v10    # "SendData":[B
    :cond_f
    goto/16 :goto_6

    :cond_10
    array-length v1, v2

    const/4 v3, 0x7

    const/16 v4, 0x8

    const/4 v8, 0x6

    const/4 v9, 0x5

    if-ne v1, v4, :cond_12

    const/4 v1, 0x0

    aget-byte v10, v2, v1

    const/16 v11, 0xe

    if-ne v10, v11, :cond_12

    const/4 v10, 0x1

    aget-byte v11, v2, v10

    const/16 v12, 0xa

    if-ne v11, v12, :cond_12

    .line 164
    const/4 v4, 0x3

    new-array v11, v4, [B

    .line 165
    .local v11, "address2":[B
    aget-byte v4, v2, v9

    aput-byte v4, v11, v1

    .line 166
    aget-byte v1, v2, v8

    aput-byte v1, v11, v10

    .line 167
    aget-byte v1, v2, v3

    const/4 v4, 0x2

    aput-byte v1, v11, v4

    .line 168
    iget-object v1, v0, Lcom/yfvet/server/eol/dto/EolWlanTest;->mService:Lcom/yfvet/server/eol/EndOfLineService;

    iget-object v1, v1, Lcom/yfvet/server/eol/EndOfLineService;->utils:Lcom/yfvet/server/eol/dto/EolToolTest;

    invoke-virtual {v1, v11}, Lcom/yfvet/server/eol/dto/EolToolTest;->checkAddress([B)Z

    move-result v1

    .line 169
    .local v1, "ok":Z
    if-nez v1, :cond_11

    .line 170
    const/4 v4, 0x3

    new-array v3, v4, [B

    fill-array-data v3, :array_0

    .line 171
    .local v3, "SendData":[B
    iget-object v7, v0, Lcom/yfvet/server/eol/dto/EolWlanTest;->mDbus:Lcom/yfvet/javadbus/Dbus;

    invoke-virtual {v7, v6, v5, v4, v3}, Lcom/yfvet/javadbus/Dbus;->Send(Ljava/lang/String;Ljava/lang/String;I[B)Z

    .line 172
    return-void

    .line 175
    .end local v3    # "SendData":[B
    :cond_11
    const/4 v4, 0x3

    new-array v10, v8, [B

    .line 176
    .local v10, "addr":[B
    const/4 v13, 0x2

    aget-byte v14, v2, v13

    const/4 v15, 0x0

    aput-byte v14, v10, v15

    .line 177
    aget-byte v14, v2, v4

    const/4 v15, 0x1

    aput-byte v14, v10, v15

    .line 178
    const/4 v14, 0x4

    aget-byte v15, v2, v14

    aput-byte v15, v10, v13

    .line 179
    aget-byte v13, v2, v9

    aput-byte v13, v10, v4

    .line 180
    aget-byte v4, v2, v8

    aput-byte v4, v10, v14

    .line 181
    aget-byte v3, v2, v3

    aput-byte v3, v10, v9

    .line 182
    iget-object v3, v0, Lcom/yfvet/server/eol/dto/EolWlanTest;->mService:Lcom/yfvet/server/eol/EndOfLineService;

    iget-object v3, v3, Lcom/yfvet/server/eol/EndOfLineService;->utils:Lcom/yfvet/server/eol/dto/EolToolTest;

    invoke-virtual {v3, v10}, Lcom/yfvet/server/eol/dto/EolToolTest;->setWifiAddress([B)Z

    move-result v3

    .line 184
    .local v3, "status":Z
    const/4 v4, 0x3

    new-array v8, v4, [B

    .line 185
    .local v8, "SendData":[B
    const/16 v4, 0xe

    const/4 v9, 0x0

    aput-byte v4, v8, v9

    .line 186
    const/4 v4, 0x1

    aput-byte v12, v8, v4

    .line 187
    int-to-byte v4, v3

    const/4 v9, 0x2

    aput-byte v4, v8, v9

    .line 189
    iget-object v4, v0, Lcom/yfvet/server/eol/dto/EolWlanTest;->mDbus:Lcom/yfvet/javadbus/Dbus;

    const/4 v9, 0x3

    invoke-virtual {v4, v6, v5, v9, v8}, Lcom/yfvet/javadbus/Dbus;->Send(Ljava/lang/String;Ljava/lang/String;I[B)Z

    .line 190
    iget-boolean v4, v0, Lcom/yfvet/server/eol/dto/EolWlanTest;->DBUG:Z

    if-eqz v4, :cond_15

    .line 191
    sget-object v4, Lcom/yfvet/server/eol/dto/EolWlanTest;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "wifi write address SendData = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v6, 0x0

    aget-byte v6, v8, v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v6, 0x1

    aget-byte v6, v8, v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v6, 0x2

    aget-byte v6, v8, v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_5

    .line 193
    .end local v1    # "ok":Z
    .end local v3    # "status":Z
    .end local v8    # "SendData":[B
    .end local v10    # "addr":[B
    .end local v11    # "address2":[B
    :cond_12
    array-length v1, v2

    const/4 v7, 0x2

    if-ne v1, v7, :cond_15

    const/4 v1, 0x0

    aget-byte v7, v2, v1

    const/16 v1, 0xe

    if-ne v7, v1, :cond_15

    const/4 v1, 0x1

    aget-byte v7, v2, v1

    const/16 v1, 0xb

    if-ne v7, v1, :cond_15

    .line 195
    iget-object v7, v0, Lcom/yfvet/server/eol/dto/EolWlanTest;->mService:Lcom/yfvet/server/eol/EndOfLineService;

    iget-object v7, v7, Lcom/yfvet/server/eol/EndOfLineService;->utils:Lcom/yfvet/server/eol/dto/EolToolTest;

    invoke-virtual {v7}, Lcom/yfvet/server/eol/dto/EolToolTest;->getWifiAddress()[B

    move-result-object v7

    .line 196
    .local v7, "addr":[B
    if-eqz v7, :cond_14

    array-length v10, v7

    if-lt v10, v8, :cond_14

    .line 197
    new-array v10, v4, [B

    .line 198
    .local v10, "SendData":[B
    const/16 v11, 0xe

    const/4 v12, 0x0

    aput-byte v11, v10, v12

    .line 199
    const/4 v11, 0x1

    aput-byte v1, v10, v11

    .line 200
    aget-byte v1, v7, v12

    const/4 v12, 0x2

    aput-byte v1, v10, v12

    .line 201
    aget-byte v1, v7, v11

    const/4 v11, 0x3

    aput-byte v1, v10, v11

    .line 202
    aget-byte v1, v7, v12

    const/4 v12, 0x4

    aput-byte v1, v10, v12

    .line 203
    aget-byte v1, v7, v11

    aput-byte v1, v10, v9

    .line 204
    aget-byte v1, v7, v12

    aput-byte v1, v10, v8

    .line 205
    aget-byte v1, v7, v9

    aput-byte v1, v10, v3

    .line 206
    iget-object v1, v0, Lcom/yfvet/server/eol/dto/EolWlanTest;->mDbus:Lcom/yfvet/javadbus/Dbus;

    invoke-virtual {v1, v6, v5, v4, v10}, Lcom/yfvet/javadbus/Dbus;->Send(Ljava/lang/String;Ljava/lang/String;I[B)Z

    .line 207
    iget-boolean v1, v0, Lcom/yfvet/server/eol/dto/EolWlanTest;->DBUG:Z

    if-eqz v1, :cond_13

    .line 208
    sget-object v1, Lcom/yfvet/server/eol/dto/EolWlanTest;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "wifi read wifi addressSendData = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v0, Lcom/yfvet/server/eol/dto/EolWlanTest;->mService:Lcom/yfvet/server/eol/EndOfLineService;

    iget-object v4, v4, Lcom/yfvet/server/eol/EndOfLineService;->utils:Lcom/yfvet/server/eol/dto/EolToolTest;

    invoke-virtual {v4, v10}, Lcom/yfvet/server/eol/dto/EolToolTest;->bytesToHexString([B)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 210
    .end local v10    # "SendData":[B
    :cond_13
    goto :goto_6

    .line 211
    :cond_14
    const/4 v3, 0x3

    new-array v4, v3, [B

    .line 212
    .local v4, "SendData":[B
    const/16 v8, 0xe

    const/4 v9, 0x0

    aput-byte v8, v4, v9

    .line 213
    const/4 v8, 0x1

    aput-byte v1, v4, v8

    .line 214
    const/4 v1, 0x2

    aput-byte v9, v4, v1

    .line 215
    iget-object v1, v0, Lcom/yfvet/server/eol/dto/EolWlanTest;->mDbus:Lcom/yfvet/javadbus/Dbus;

    invoke-virtual {v1, v6, v5, v3, v4}, Lcom/yfvet/javadbus/Dbus;->Send(Ljava/lang/String;Ljava/lang/String;I[B)Z

    goto :goto_6

    .line 193
    .end local v4    # "SendData":[B
    .end local v7    # "addr":[B
    :cond_15
    :goto_5
    nop

    .line 220
    :goto_6
    return-void

    nop

    :array_0
    .array-data 1
        0xet
        0xat
        0x0t
    .end array-data
.end method

.method public setDbus(Lcom/yfvet/server/eol/EndOfLineService;Lcom/yfvet/javadbus/Dbus;)V
    .locals 0
    .param p1, "service"    # Lcom/yfvet/server/eol/EndOfLineService;
    .param p2, "dbus"    # Lcom/yfvet/javadbus/Dbus;

    .line 41
    iput-object p1, p0, Lcom/yfvet/server/eol/dto/EolWlanTest;->mService:Lcom/yfvet/server/eol/EndOfLineService;

    .line 42
    iput-object p2, p0, Lcom/yfvet/server/eol/dto/EolWlanTest;->mDbus:Lcom/yfvet/javadbus/Dbus;

    .line 43
    return-void
.end method
