.class public Lcom/yfvet/server/eol/dto/EolBlueTest;
.super Ljava/lang/Object;
.source "EolBlueTest.java"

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

    .line 36
    const-class v0, Lcom/yfvet/server/eol/dto/EolBlueTest;

    .line 37
    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/yfvet/server/eol/dto/EolBlueTest;->TAG:Ljava/lang/String;

    .line 36
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/yfvet/server/eol/dto/EolBlueTest;->DBUG:Z

    .line 40
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/yfvet/server/eol/dto/EolBlueTest;->mContext:Landroid/content/Context;

    .line 41
    iput-object v0, p0, Lcom/yfvet/server/eol/dto/EolBlueTest;->mService:Lcom/yfvet/server/eol/EndOfLineService;

    .line 42
    iput-object v0, p0, Lcom/yfvet/server/eol/dto/EolBlueTest;->mDbus:Lcom/yfvet/javadbus/Dbus;

    .line 50
    iput-object p1, p0, Lcom/yfvet/server/eol/dto/EolBlueTest;->mContext:Landroid/content/Context;

    .line 51
    return-void
.end method


# virtual methods
.method public handleEolCommand(I[B)V
    .locals 18
    .param p1, "len"    # I
    .param p2, "pl"    # [B

    .line 55
    move-object/from16 v0, p0

    move-object/from16 v1, p2

    iget-boolean v2, v0, Lcom/yfvet/server/eol/dto/EolBlueTest;->DBUG:Z

    if-eqz v2, :cond_0

    sget-object v2, Lcom/yfvet/server/eol/dto/EolBlueTest;->TAG:Ljava/lang/String;

    const-string v3, "handle BT EOL Test"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 56
    :cond_0
    const-string v2, "car_diag_to_eol"

    const-string v3, "AI.eol.sigin"

    const/4 v4, 0x3

    if-nez v1, :cond_1

    .line 57
    sget-object v5, Lcom/yfvet/server/eol/dto/EolBlueTest;->TAG:Ljava/lang/String;

    const-string v6, "pl is not right"

    invoke-static {v5, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 59
    new-array v5, v4, [B

    fill-array-data v5, :array_0

    .line 60
    .local v5, "SendData":[B
    iget-object v6, v0, Lcom/yfvet/server/eol/dto/EolBlueTest;->mDbus:Lcom/yfvet/javadbus/Dbus;

    invoke-virtual {v6, v3, v2, v4, v5}, Lcom/yfvet/javadbus/Dbus;->Send(Ljava/lang/String;Ljava/lang/String;I[B)Z

    .line 61
    return-void

    .line 64
    .end local v5    # "SendData":[B
    :cond_1
    array-length v5, v1

    const-string v6, "0"

    const-string v7, "1"

    const/4 v8, 0x0

    const/4 v9, 0x2

    const/4 v10, 0x1

    if-ne v5, v9, :cond_5

    aget-byte v5, v1, v8

    const/16 v11, -0x12

    if-ne v5, v11, :cond_5

    .line 65
    aget-byte v2, v1, v10

    .line 66
    .local v2, "status":I
    iget-boolean v3, v0, Lcom/yfvet/server/eol/dto/EolBlueTest;->DBUG:Z

    if-eqz v3, :cond_2

    .line 67
    sget-object v3, Lcom/yfvet/server/eol/dto/EolBlueTest;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "ACTION_TEST_MODE_STS_NOTIFY eolmode = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 68
    :cond_2
    const-string v3, "sys.boot_completed"

    invoke-static {v3}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 69
    .local v3, "val":Ljava/lang/String;
    invoke-virtual {v7, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 70
    new-instance v4, Landroid/content/Intent;

    const-string v5, "ACTION_TEST_MODE_STS_NOTIFY"

    invoke-direct {v4, v5}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 71
    .local v4, "intent":Landroid/content/Intent;
    const-string v5, "testmode"

    invoke-virtual {v4, v5, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 72
    iget-object v5, v0, Lcom/yfvet/server/eol/dto/EolBlueTest;->mContext:Landroid/content/Context;

    invoke-virtual {v5, v4}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    .line 74
    .end local v4    # "intent":Landroid/content/Intent;
    :cond_3
    if-ne v2, v10, :cond_4

    .line 75
    const-string v4, "persist.eol.test"

    invoke-static {v4, v7}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 77
    :cond_4
    const-string v4, "persist.eol.test"

    invoke-static {v4, v6}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 80
    .end local v2    # "status":I
    .end local v3    # "val":Ljava/lang/String;
    :goto_0
    goto/16 :goto_14

    :cond_5
    array-length v5, v1

    const/4 v11, 0x7

    const-string v12, ":"

    const/16 v13, 0x8

    const/4 v14, 0x5

    const/4 v15, 0x6

    if-ne v5, v13, :cond_7

    aget-byte v5, v1, v8

    if-ne v5, v9, :cond_7

    aget-byte v5, v1, v10

    if-ne v5, v4, :cond_7

    .line 82
    new-array v5, v4, [B

    .line 83
    .local v5, "address2":[B
    aget-byte v6, v1, v14

    aput-byte v6, v5, v8

    .line 84
    aget-byte v6, v1, v15

    aput-byte v6, v5, v10

    .line 85
    aget-byte v6, v1, v11

    aput-byte v6, v5, v9

    .line 86
    iget-object v6, v0, Lcom/yfvet/server/eol/dto/EolBlueTest;->mService:Lcom/yfvet/server/eol/EndOfLineService;

    iget-object v6, v6, Lcom/yfvet/server/eol/EndOfLineService;->utils:Lcom/yfvet/server/eol/dto/EolToolTest;

    invoke-virtual {v6, v5}, Lcom/yfvet/server/eol/dto/EolToolTest;->checkAddress([B)Z

    move-result v6

    .line 87
    .local v6, "ok":Z
    if-nez v6, :cond_6

    .line 88
    new-array v7, v4, [B

    fill-array-data v7, :array_1

    .line 89
    .local v7, "SendData":[B
    iget-object v8, v0, Lcom/yfvet/server/eol/dto/EolBlueTest;->mDbus:Lcom/yfvet/javadbus/Dbus;

    invoke-virtual {v8, v3, v2, v4, v7}, Lcom/yfvet/javadbus/Dbus;->Send(Ljava/lang/String;Ljava/lang/String;I[B)Z

    .line 90
    return-void

    .line 94
    .end local v7    # "SendData":[B
    :cond_6
    invoke-static {}, Landroid/bluetooth/BluetoothAdapter;->getDefaultAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object v7

    .line 95
    .local v7, "adapter":Landroid/bluetooth/BluetoothAdapter;
    new-instance v8, Ljava/lang/StringBuffer;

    invoke-direct {v8}, Ljava/lang/StringBuffer;-><init>()V

    .line 96
    .local v8, "sb":Ljava/lang/StringBuffer;
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    aget-byte v9, v1, v9

    and-int/lit16 v9, v9, 0xff

    or-int/lit16 v9, v9, -0x100

    invoke-static {v9}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9, v15}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    aget-byte v10, v1, v4

    and-int/lit16 v10, v10, 0xff

    or-int/lit16 v10, v10, -0x100

    invoke-static {v10}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10, v15}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v10, 0x4

    aget-byte v10, v1, v10

    and-int/lit16 v10, v10, 0xff

    or-int/lit16 v10, v10, -0x100

    invoke-static {v10}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10, v15}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    aget-byte v10, v1, v14

    and-int/lit16 v10, v10, 0xff

    or-int/lit16 v10, v10, -0x100

    .line 97
    invoke-static {v10}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10, v15}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    aget-byte v10, v1, v15

    and-int/lit16 v10, v10, 0xff

    or-int/lit16 v10, v10, -0x100

    invoke-static {v10}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10, v15}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    aget-byte v9, v1, v11

    and-int/lit16 v9, v9, 0xff

    or-int/lit16 v9, v9, -0x100

    invoke-static {v9}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9, v15}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 98
    sget-object v9, Lcom/yfvet/server/eol/dto/EolBlueTest;->TAG:Ljava/lang/String;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "result=="

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 99
    invoke-virtual {v8}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v9}, Landroid/bluetooth/BluetoothAdapter;->setAddress(Ljava/lang/String;)Z

    .line 101
    new-array v9, v4, [B

    fill-array-data v9, :array_2

    .line 102
    .local v9, "SendData":[B
    iget-object v10, v0, Lcom/yfvet/server/eol/dto/EolBlueTest;->mDbus:Lcom/yfvet/javadbus/Dbus;

    invoke-virtual {v10, v3, v2, v4, v9}, Lcom/yfvet/javadbus/Dbus;->Send(Ljava/lang/String;Ljava/lang/String;I[B)Z

    .line 103
    .end local v5    # "address2":[B
    .end local v6    # "ok":Z
    .end local v7    # "adapter":Landroid/bluetooth/BluetoothAdapter;
    .end local v8    # "sb":Ljava/lang/StringBuffer;
    .end local v9    # "SendData":[B
    goto/16 :goto_14

    :cond_7
    array-length v5, v1

    const-string v11, ", "

    if-ne v5, v4, :cond_e

    aget-byte v5, v1, v8

    if-ne v5, v9, :cond_e

    aget-byte v5, v1, v10

    const/4 v14, 0x4

    if-ne v5, v14, :cond_e

    aget-byte v5, v1, v9

    if-nez v5, :cond_e

    .line 105
    invoke-static {}, Landroid/bluetooth/BluetoothAdapter;->getDefaultAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object v5

    .line 106
    .local v5, "adapter":Landroid/bluetooth/BluetoothAdapter;
    invoke-virtual {v5}, Landroid/bluetooth/BluetoothAdapter;->getBTNVFileStoreAddress()Ljava/lang/String;

    move-result-object v7

    .line 107
    .local v7, "addr":Ljava/lang/String;
    sget-object v14, Lcom/yfvet/server/eol/dto/EolBlueTest;->TAG:Ljava/lang/String;

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "btaddr =="

    invoke-virtual {v13, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-static {v14, v13}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 109
    if-nez v7, :cond_8

    .line 110
    new-array v6, v4, [B

    .line 111
    .local v6, "SendData":[B
    aput-byte v9, v6, v8

    .line 112
    const/4 v11, 0x4

    aput-byte v11, v6, v10

    .line 113
    aput-byte v8, v6, v9

    .line 115
    iget-object v8, v0, Lcom/yfvet/server/eol/dto/EolBlueTest;->mDbus:Lcom/yfvet/javadbus/Dbus;

    invoke-virtual {v8, v3, v2, v4, v6}, Lcom/yfvet/javadbus/Dbus;->Send(Ljava/lang/String;Ljava/lang/String;I[B)Z

    .line 116
    .end local v6    # "SendData":[B
    goto/16 :goto_3

    .line 117
    :cond_8
    const/4 v13, 0x0

    .line 118
    .local v13, "strs":Ljava/lang/String;
    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v14, v12}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v12

    .line 119
    .local v12, "addr_str":[Ljava/lang/String;
    const/4 v14, 0x0

    .local v14, "i":I
    :goto_1
    array-length v15, v12

    if-ge v14, v15, :cond_b

    .line 120
    aget-object v15, v12, v14

    invoke-virtual {v15}, Ljava/lang/String;->length()I

    move-result v15

    if-ne v15, v10, :cond_9

    .line 121
    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v15, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v4, v12, v14

    invoke-virtual {v15, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v12, v14

    .line 123
    :cond_9
    sget-object v4, Lcom/yfvet/server/eol/dto/EolBlueTest;->TAG:Ljava/lang/String;

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "i= "

    invoke-virtual {v15, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v10, " "

    invoke-virtual {v15, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v10, v12, v14

    invoke-virtual {v15, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v4, v10}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 124
    if-nez v13, :cond_a

    .line 125
    aget-object v4, v12, v14

    move-object v13, v4

    .end local v13    # "strs":Ljava/lang/String;
    .local v4, "strs":Ljava/lang/String;
    goto :goto_2

    .line 127
    .end local v4    # "strs":Ljava/lang/String;
    .restart local v13    # "strs":Ljava/lang/String;
    :cond_a
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v10, v12, v14

    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    move-object v13, v4

    .line 119
    :goto_2
    add-int/lit8 v14, v14, 0x1

    const/4 v4, 0x3

    const/4 v10, 0x1

    goto :goto_1

    .line 130
    .end local v14    # "i":I
    :cond_b
    sget-object v4, Lcom/yfvet/server/eol/dto/EolBlueTest;->TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "strs = "

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v4, v6}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 132
    iget-object v4, v0, Lcom/yfvet/server/eol/dto/EolBlueTest;->mService:Lcom/yfvet/server/eol/EndOfLineService;

    iget-object v4, v4, Lcom/yfvet/server/eol/EndOfLineService;->utils:Lcom/yfvet/server/eol/dto/EolToolTest;

    invoke-virtual {v13}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Lcom/yfvet/server/eol/dto/EolToolTest;->hexStringToBytes(Ljava/lang/String;)[B

    move-result-object v4

    .line 133
    .local v4, "bAddr":[B
    if-eqz v4, :cond_d

    array-length v6, v4

    const/4 v10, 0x6

    if-lt v6, v10, :cond_d

    .line 134
    const/16 v6, 0x8

    new-array v10, v6, [B

    .line 135
    .local v10, "SendData":[B
    aput-byte v9, v10, v8

    .line 136
    const/4 v6, 0x4

    const/4 v14, 0x1

    aput-byte v6, v10, v14

    .line 137
    const/4 v14, 0x5

    aget-byte v15, v4, v14

    aput-byte v15, v10, v9

    .line 138
    aget-byte v15, v4, v6

    const/16 v16, 0x3

    aput-byte v15, v10, v16

    .line 139
    aget-byte v15, v4, v16

    aput-byte v15, v10, v6

    .line 140
    aget-byte v6, v4, v9

    aput-byte v6, v10, v14

    .line 141
    const/4 v6, 0x1

    aget-byte v6, v4, v6

    const/4 v14, 0x6

    aput-byte v6, v10, v14

    .line 142
    aget-byte v6, v4, v8

    const/4 v8, 0x7

    aput-byte v6, v10, v8

    .line 144
    iget-boolean v6, v0, Lcom/yfvet/server/eol/dto/EolBlueTest;->DBUG:Z

    if-eqz v6, :cond_c

    .line 145
    sget-object v6, Lcom/yfvet/server/eol/dto/EolBlueTest;->TAG:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "res bt SendData = "

    invoke-virtual {v8, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v9, v10, v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v9, 0x3

    aget-byte v9, v10, v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v9, 0x4

    aget-byte v9, v10, v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v9, 0x5

    aget-byte v9, v10, v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v9, 0x6

    aget-byte v9, v10, v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v9, 0x7

    aget-byte v9, v10, v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v6, v8}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 147
    :cond_c
    iget-object v6, v0, Lcom/yfvet/server/eol/dto/EolBlueTest;->mDbus:Lcom/yfvet/javadbus/Dbus;

    const/16 v8, 0x8

    invoke-virtual {v6, v3, v2, v8, v10}, Lcom/yfvet/javadbus/Dbus;->Send(Ljava/lang/String;Ljava/lang/String;I[B)Z

    .line 148
    .end local v10    # "SendData":[B
    goto :goto_3

    .line 149
    :cond_d
    const/4 v6, 0x3

    new-array v10, v6, [B

    .line 150
    .restart local v10    # "SendData":[B
    aput-byte v9, v10, v8

    .line 151
    const/4 v11, 0x4

    const/4 v14, 0x1

    aput-byte v11, v10, v14

    .line 152
    aput-byte v8, v10, v9

    .line 154
    iget-object v8, v0, Lcom/yfvet/server/eol/dto/EolBlueTest;->mDbus:Lcom/yfvet/javadbus/Dbus;

    invoke-virtual {v8, v3, v2, v6, v10}, Lcom/yfvet/javadbus/Dbus;->Send(Ljava/lang/String;Ljava/lang/String;I[B)Z

    .line 157
    .end local v4    # "bAddr":[B
    .end local v5    # "adapter":Landroid/bluetooth/BluetoothAdapter;
    .end local v7    # "addr":Ljava/lang/String;
    .end local v10    # "SendData":[B
    .end local v12    # "addr_str":[Ljava/lang/String;
    .end local v13    # "strs":Ljava/lang/String;
    :goto_3
    goto/16 :goto_14

    :cond_e
    aget-byte v4, v1, v8

    const/16 v5, 0x26

    const-string v10, "SendData = "

    if-ne v4, v9, :cond_11

    const/4 v4, 0x1

    aget-byte v12, v1, v4

    if-ne v12, v5, :cond_11

    .line 158
    invoke-static {}, Landroid/bluetooth/BluetoothAdapter;->getDefaultAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object v6

    .line 159
    .local v6, "adapter":Landroid/bluetooth/BluetoothAdapter;
    invoke-virtual {v6}, Landroid/bluetooth/BluetoothAdapter;->getAutoPairMode()Z

    move-result v7

    .line 160
    .local v7, "result":Z
    const/4 v12, 0x3

    new-array v13, v12, [B

    .line 161
    .local v13, "SendData":[B
    aput-byte v9, v13, v8

    .line 162
    aput-byte v5, v13, v4

    .line 163
    if-ne v7, v4, :cond_f

    .line 164
    aput-byte v4, v13, v9

    goto :goto_4

    .line 166
    :cond_f
    aput-byte v8, v13, v9

    .line 168
    :goto_4
    iget-boolean v4, v0, Lcom/yfvet/server/eol/dto/EolBlueTest;->DBUG:Z

    if-eqz v4, :cond_10

    .line 169
    sget-object v4, Lcom/yfvet/server/eol/dto/EolBlueTest;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "getAutoPairMode---result = "

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v8, v13, v8

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v8, 0x1

    aget-byte v8, v13, v8

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v8, v13, v9

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 171
    :cond_10
    iget-object v4, v0, Lcom/yfvet/server/eol/dto/EolBlueTest;->mDbus:Lcom/yfvet/javadbus/Dbus;

    const/4 v12, 0x3

    invoke-virtual {v4, v3, v2, v12, v13}, Lcom/yfvet/javadbus/Dbus;->Send(Ljava/lang/String;Ljava/lang/String;I[B)Z

    .line 172
    .end local v6    # "adapter":Landroid/bluetooth/BluetoothAdapter;
    .end local v7    # "result":Z
    .end local v13    # "SendData":[B
    goto/16 :goto_14

    .line 157
    :cond_11
    const/4 v12, 0x3

    .line 172
    array-length v4, v1

    const/16 v13, 0x25

    if-ne v4, v12, :cond_15

    aget-byte v4, v1, v8

    if-ne v4, v9, :cond_15

    const/4 v4, 0x1

    aget-byte v12, v1, v4

    if-ne v12, v13, :cond_15

    .line 173
    const/4 v5, 0x0

    .line 174
    .local v5, "result":Z
    invoke-static {}, Landroid/bluetooth/BluetoothAdapter;->getDefaultAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object v6

    .line 175
    .restart local v6    # "adapter":Landroid/bluetooth/BluetoothAdapter;
    aget-byte v7, v1, v9

    .line 176
    .local v7, "status":I
    if-ne v7, v4, :cond_12

    .line 177
    invoke-virtual {v6, v4}, Landroid/bluetooth/BluetoothAdapter;->setAutoPairMode(Z)Z

    move-result v5

    goto :goto_5

    .line 179
    :cond_12
    invoke-virtual {v6, v8}, Landroid/bluetooth/BluetoothAdapter;->setAutoPairMode(Z)Z

    move-result v5

    .line 181
    :goto_5
    const/4 v12, 0x3

    new-array v14, v12, [B

    .line 182
    .local v14, "SendData":[B
    aput-byte v9, v14, v8

    .line 183
    aput-byte v13, v14, v4

    .line 184
    if-ne v5, v4, :cond_13

    .line 185
    aput-byte v4, v14, v9

    goto :goto_6

    .line 187
    :cond_13
    aput-byte v8, v14, v9

    .line 189
    :goto_6
    iget-boolean v4, v0, Lcom/yfvet/server/eol/dto/EolBlueTest;->DBUG:Z

    if-eqz v4, :cond_14

    .line 190
    sget-object v4, Lcom/yfvet/server/eol/dto/EolBlueTest;->TAG:Ljava/lang/String;

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "setAutoPairMode---result = "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v8, v14, v8

    invoke-virtual {v12, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v8, 0x1

    aget-byte v8, v14, v8

    invoke-virtual {v12, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v8, v14, v9

    invoke-virtual {v12, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v4, v8}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 192
    :cond_14
    iget-object v4, v0, Lcom/yfvet/server/eol/dto/EolBlueTest;->mDbus:Lcom/yfvet/javadbus/Dbus;

    const/4 v8, 0x3

    invoke-virtual {v4, v3, v2, v8, v14}, Lcom/yfvet/javadbus/Dbus;->Send(Ljava/lang/String;Ljava/lang/String;I[B)Z

    .line 193
    .end local v5    # "result":Z
    .end local v6    # "adapter":Landroid/bluetooth/BluetoothAdapter;
    .end local v7    # "status":I
    .end local v14    # "SendData":[B
    goto/16 :goto_14

    :cond_15
    aget-byte v4, v1, v8

    if-ne v4, v9, :cond_18

    const/4 v4, 0x1

    aget-byte v12, v1, v4

    if-ne v12, v4, :cond_18

    .line 194
    invoke-static {}, Landroid/bluetooth/BluetoothAdapter;->getDefaultAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object v5

    .line 195
    .local v5, "adapter":Landroid/bluetooth/BluetoothAdapter;
    invoke-virtual {v5}, Landroid/bluetooth/BluetoothAdapter;->enable()Z

    move-result v6

    .line 196
    .local v6, "result":Z
    const/4 v7, 0x3

    new-array v12, v7, [B

    .line 197
    .local v12, "SendData":[B
    aput-byte v9, v12, v8

    .line 198
    aput-byte v4, v12, v4

    .line 199
    if-ne v6, v4, :cond_16

    .line 200
    aput-byte v4, v12, v9

    goto :goto_7

    .line 202
    :cond_16
    aput-byte v8, v12, v9

    .line 205
    :goto_7
    iget-boolean v4, v0, Lcom/yfvet/server/eol/dto/EolBlueTest;->DBUG:Z

    if-eqz v4, :cond_17

    .line 206
    sget-object v4, Lcom/yfvet/server/eol/dto/EolBlueTest;->TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "enable---result = "

    invoke-virtual {v7, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v8, v12, v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v8, 0x1

    aget-byte v8, v12, v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v8, v12, v9

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v4, v7}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 208
    :cond_17
    iget-object v4, v0, Lcom/yfvet/server/eol/dto/EolBlueTest;->mDbus:Lcom/yfvet/javadbus/Dbus;

    const/4 v7, 0x3

    invoke-virtual {v4, v3, v2, v7, v12}, Lcom/yfvet/javadbus/Dbus;->Send(Ljava/lang/String;Ljava/lang/String;I[B)Z

    .line 209
    .end local v5    # "adapter":Landroid/bluetooth/BluetoothAdapter;
    .end local v6    # "result":Z
    .end local v12    # "SendData":[B
    goto/16 :goto_14

    :cond_18
    aget-byte v4, v1, v8

    if-ne v4, v9, :cond_1b

    const/4 v4, 0x1

    aget-byte v12, v1, v4

    if-ne v12, v9, :cond_1b

    .line 210
    invoke-static {}, Landroid/bluetooth/BluetoothAdapter;->getDefaultAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object v5

    .line 211
    .restart local v5    # "adapter":Landroid/bluetooth/BluetoothAdapter;
    invoke-virtual {v5}, Landroid/bluetooth/BluetoothAdapter;->disable()Z

    move-result v6

    .line 212
    .restart local v6    # "result":Z
    const/4 v7, 0x3

    new-array v12, v7, [B

    .line 213
    .restart local v12    # "SendData":[B
    aput-byte v9, v12, v8

    .line 214
    aput-byte v9, v12, v4

    .line 215
    if-ne v6, v4, :cond_19

    .line 216
    aput-byte v4, v12, v9

    goto :goto_8

    .line 218
    :cond_19
    aput-byte v8, v12, v9

    .line 220
    :goto_8
    iget-boolean v4, v0, Lcom/yfvet/server/eol/dto/EolBlueTest;->DBUG:Z

    if-eqz v4, :cond_1a

    .line 221
    sget-object v4, Lcom/yfvet/server/eol/dto/EolBlueTest;->TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "disable---result = "

    invoke-virtual {v7, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v8, v12, v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v8, 0x1

    aget-byte v8, v12, v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v8, v12, v9

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v4, v7}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 223
    :cond_1a
    iget-object v4, v0, Lcom/yfvet/server/eol/dto/EolBlueTest;->mDbus:Lcom/yfvet/javadbus/Dbus;

    const/4 v7, 0x3

    invoke-virtual {v4, v3, v2, v7, v12}, Lcom/yfvet/javadbus/Dbus;->Send(Ljava/lang/String;Ljava/lang/String;I[B)Z

    .line 225
    .end local v5    # "adapter":Landroid/bluetooth/BluetoothAdapter;
    .end local v6    # "result":Z
    .end local v12    # "SendData":[B
    goto/16 :goto_14

    :cond_1b
    aget-byte v4, v1, v8

    const/16 v12, 0xa

    const/16 v14, 0xc

    if-ne v4, v9, :cond_1e

    const/4 v4, 0x1

    aget-byte v15, v1, v4

    if-ne v15, v14, :cond_1e

    .line 226
    invoke-static {}, Landroid/bluetooth/BluetoothAdapter;->getDefaultAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object v5

    .line 227
    .restart local v5    # "adapter":Landroid/bluetooth/BluetoothAdapter;
    invoke-virtual {v5}, Landroid/bluetooth/BluetoothAdapter;->getState()I

    move-result v6

    .line 228
    .local v6, "state":I
    const/4 v7, 0x3

    new-array v13, v7, [B

    .line 229
    .restart local v13    # "SendData":[B
    aput-byte v9, v13, v8

    .line 230
    aput-byte v14, v13, v4

    .line 231
    const/16 v7, 0x10

    if-gt v6, v7, :cond_1c

    if-lt v6, v12, :cond_1c

    .line 232
    aput-byte v4, v13, v9

    goto :goto_9

    .line 234
    :cond_1c
    aput-byte v8, v13, v9

    .line 236
    :goto_9
    iget-boolean v4, v0, Lcom/yfvet/server/eol/dto/EolBlueTest;->DBUG:Z

    if-eqz v4, :cond_1d

    .line 237
    sget-object v4, Lcom/yfvet/server/eol/dto/EolBlueTest;->TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "getState---result = "

    invoke-virtual {v7, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v8, v13, v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v8, 0x1

    aget-byte v8, v13, v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v8, v13, v9

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v4, v7}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 239
    :cond_1d
    iget-object v4, v0, Lcom/yfvet/server/eol/dto/EolBlueTest;->mDbus:Lcom/yfvet/javadbus/Dbus;

    const/4 v7, 0x3

    invoke-virtual {v4, v3, v2, v7, v13}, Lcom/yfvet/javadbus/Dbus;->Send(Ljava/lang/String;Ljava/lang/String;I[B)Z

    .line 240
    .end local v5    # "adapter":Landroid/bluetooth/BluetoothAdapter;
    .end local v6    # "state":I
    .end local v13    # "SendData":[B
    goto/16 :goto_14

    :cond_1e
    array-length v4, v1

    if-ne v4, v9, :cond_20

    aget-byte v4, v1, v8

    if-ne v4, v9, :cond_20

    const/4 v4, 0x1

    aget-byte v15, v1, v4

    const/16 v5, 0xf

    if-ne v15, v5, :cond_20

    .line 241
    invoke-static {}, Landroid/bluetooth/BluetoothAdapter;->getDefaultAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object v5

    .line 242
    .restart local v5    # "adapter":Landroid/bluetooth/BluetoothAdapter;
    invoke-virtual {v5, v4}, Landroid/bluetooth/BluetoothAdapter;->testModeConfigure(Z)V

    .line 243
    const/4 v6, 0x3

    new-array v7, v6, [B

    .line 244
    .local v7, "SendData":[B
    aput-byte v9, v7, v8

    .line 245
    const/16 v6, 0xf

    aput-byte v6, v7, v4

    .line 246
    aput-byte v4, v7, v9

    .line 248
    iget-boolean v4, v0, Lcom/yfvet/server/eol/dto/EolBlueTest;->DBUG:Z

    if-eqz v4, :cond_1f

    .line 249
    sget-object v4, Lcom/yfvet/server/eol/dto/EolBlueTest;->TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "handleBlueToothTest   Set BT TestMode On  SendData = "

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v8, v7, v8

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v8, 0x1

    aget-byte v8, v7, v8

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v8, v7, v9

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v4, v6}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 251
    :cond_1f
    iget-object v4, v0, Lcom/yfvet/server/eol/dto/EolBlueTest;->mDbus:Lcom/yfvet/javadbus/Dbus;

    const/4 v6, 0x3

    invoke-virtual {v4, v3, v2, v6, v7}, Lcom/yfvet/javadbus/Dbus;->Send(Ljava/lang/String;Ljava/lang/String;I[B)Z

    .line 252
    .end local v5    # "adapter":Landroid/bluetooth/BluetoothAdapter;
    .end local v7    # "SendData":[B
    goto/16 :goto_14

    :cond_20
    array-length v4, v1

    if-ne v4, v9, :cond_22

    aget-byte v4, v1, v8

    if-ne v4, v9, :cond_22

    const/4 v4, 0x1

    aget-byte v5, v1, v4

    const/16 v4, 0x10

    if-ne v5, v4, :cond_22

    .line 253
    invoke-static {}, Landroid/bluetooth/BluetoothAdapter;->getDefaultAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object v4

    .line 254
    .local v4, "adapter":Landroid/bluetooth/BluetoothAdapter;
    invoke-virtual {v4, v8}, Landroid/bluetooth/BluetoothAdapter;->testModeConfigure(Z)V

    .line 255
    const/4 v5, 0x3

    new-array v6, v5, [B

    .line 256
    .local v6, "SendData":[B
    aput-byte v9, v6, v8

    .line 257
    const/16 v5, 0x10

    const/4 v7, 0x1

    aput-byte v5, v6, v7

    .line 258
    aput-byte v7, v6, v9

    .line 260
    iget-boolean v5, v0, Lcom/yfvet/server/eol/dto/EolBlueTest;->DBUG:Z

    if-eqz v5, :cond_21

    .line 261
    sget-object v5, Lcom/yfvet/server/eol/dto/EolBlueTest;->TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "handleBlueToothTest   Set BT TestMode Off SendData = "

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v8, v6, v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v8, 0x1

    aget-byte v8, v6, v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v8, v6, v9

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v5, v7}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 263
    :cond_21
    iget-object v5, v0, Lcom/yfvet/server/eol/dto/EolBlueTest;->mDbus:Lcom/yfvet/javadbus/Dbus;

    const/4 v7, 0x3

    invoke-virtual {v5, v3, v2, v7, v6}, Lcom/yfvet/javadbus/Dbus;->Send(Ljava/lang/String;Ljava/lang/String;I[B)Z

    .line 264
    .end local v4    # "adapter":Landroid/bluetooth/BluetoothAdapter;
    .end local v6    # "SendData":[B
    goto/16 :goto_14

    :cond_22
    array-length v4, v1

    if-ne v4, v9, :cond_24

    aget-byte v4, v1, v8

    if-ne v4, v9, :cond_24

    const/4 v4, 0x1

    aget-byte v5, v1, v4

    const/16 v15, 0x19

    if-ne v5, v15, :cond_24

    .line 265
    invoke-static {}, Landroid/bluetooth/BluetoothAdapter;->getDefaultAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object v5

    .line 266
    .restart local v5    # "adapter":Landroid/bluetooth/BluetoothAdapter;
    invoke-virtual {v5, v4}, Landroid/bluetooth/BluetoothAdapter;->sendWriteLoopBackCommand(I)V

    .line 267
    const/4 v6, 0x3

    new-array v7, v6, [B

    .line 268
    .restart local v7    # "SendData":[B
    aput-byte v9, v7, v8

    .line 269
    const/16 v6, 0x19

    aput-byte v6, v7, v4

    .line 270
    aput-byte v4, v7, v9

    .line 272
    iget-boolean v4, v0, Lcom/yfvet/server/eol/dto/EolBlueTest;->DBUG:Z

    if-eqz v4, :cond_23

    .line 273
    sget-object v4, Lcom/yfvet/server/eol/dto/EolBlueTest;->TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "handleBlueToothTest   Set BT Audio Loop test on SendData = "

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v8, v7, v8

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v8, 0x1

    aget-byte v8, v7, v8

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v8, v7, v9

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v4, v6}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 275
    :cond_23
    iget-object v4, v0, Lcom/yfvet/server/eol/dto/EolBlueTest;->mDbus:Lcom/yfvet/javadbus/Dbus;

    const/4 v6, 0x3

    invoke-virtual {v4, v3, v2, v6, v7}, Lcom/yfvet/javadbus/Dbus;->Send(Ljava/lang/String;Ljava/lang/String;I[B)Z

    .line 277
    .end local v5    # "adapter":Landroid/bluetooth/BluetoothAdapter;
    .end local v7    # "SendData":[B
    goto/16 :goto_14

    :cond_24
    array-length v4, v1

    if-ne v4, v9, :cond_26

    aget-byte v4, v1, v8

    if-ne v4, v9, :cond_26

    const/4 v4, 0x1

    aget-byte v5, v1, v4

    const/16 v4, 0x1a

    if-ne v5, v4, :cond_26

    .line 278
    invoke-static {}, Landroid/bluetooth/BluetoothAdapter;->getDefaultAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object v4

    .line 279
    .restart local v4    # "adapter":Landroid/bluetooth/BluetoothAdapter;
    invoke-virtual {v4, v8}, Landroid/bluetooth/BluetoothAdapter;->sendWriteLoopBackCommand(I)V

    .line 280
    const/4 v5, 0x3

    new-array v6, v5, [B

    .line 281
    .restart local v6    # "SendData":[B
    aput-byte v9, v6, v8

    .line 282
    const/16 v5, 0x1a

    const/4 v7, 0x1

    aput-byte v5, v6, v7

    .line 283
    aput-byte v7, v6, v9

    .line 285
    iget-boolean v5, v0, Lcom/yfvet/server/eol/dto/EolBlueTest;->DBUG:Z

    if-eqz v5, :cond_25

    .line 286
    sget-object v5, Lcom/yfvet/server/eol/dto/EolBlueTest;->TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "handleBlueToothTest   Set BT Audio Loop test off SendData = "

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v8, v6, v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v8, 0x1

    aget-byte v8, v6, v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v8, v6, v9

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v5, v7}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 288
    :cond_25
    iget-object v5, v0, Lcom/yfvet/server/eol/dto/EolBlueTest;->mDbus:Lcom/yfvet/javadbus/Dbus;

    const/4 v7, 0x3

    invoke-virtual {v5, v3, v2, v7, v6}, Lcom/yfvet/javadbus/Dbus;->Send(Ljava/lang/String;Ljava/lang/String;I[B)Z

    .line 290
    .end local v4    # "adapter":Landroid/bluetooth/BluetoothAdapter;
    .end local v6    # "SendData":[B
    goto/16 :goto_14

    :cond_26
    array-length v4, v1

    if-ne v4, v9, :cond_29

    aget-byte v4, v1, v8

    if-ne v4, v9, :cond_29

    const/4 v4, 0x1

    aget-byte v5, v1, v4

    const/16 v4, 0x13

    if-ne v5, v4, :cond_29

    .line 291
    invoke-static {}, Landroid/bluetooth/BluetoothAdapter;->getDefaultAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object v4

    .line 292
    .restart local v4    # "adapter":Landroid/bluetooth/BluetoothAdapter;
    const/16 v5, 0x17

    invoke-virtual {v4, v5}, Landroid/bluetooth/BluetoothAdapter;->setScanMode(I)Z

    move-result v5

    .line 293
    .local v5, "state":Z
    const/4 v6, 0x3

    new-array v7, v6, [B

    .line 294
    .restart local v7    # "SendData":[B
    aput-byte v9, v7, v8

    .line 295
    const/16 v6, 0x13

    const/4 v12, 0x1

    aput-byte v6, v7, v12

    .line 296
    if-ne v5, v12, :cond_27

    .line 297
    aput-byte v12, v7, v9

    goto :goto_a

    .line 299
    :cond_27
    aput-byte v8, v7, v9

    .line 301
    :goto_a
    iget-boolean v6, v0, Lcom/yfvet/server/eol/dto/EolBlueTest;->DBUG:Z

    if-eqz v6, :cond_28

    .line 302
    sget-object v6, Lcom/yfvet/server/eol/dto/EolBlueTest;->TAG:Ljava/lang/String;

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "setScanMode---state = "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v8, v7, v8

    invoke-virtual {v12, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v8, 0x1

    aget-byte v8, v7, v8

    invoke-virtual {v12, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v8, v7, v9

    invoke-virtual {v12, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v6, v8}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 304
    :cond_28
    iget-object v6, v0, Lcom/yfvet/server/eol/dto/EolBlueTest;->mDbus:Lcom/yfvet/javadbus/Dbus;

    const/4 v8, 0x3

    invoke-virtual {v6, v3, v2, v8, v7}, Lcom/yfvet/javadbus/Dbus;->Send(Ljava/lang/String;Ljava/lang/String;I[B)Z

    .line 305
    .end local v4    # "adapter":Landroid/bluetooth/BluetoothAdapter;
    .end local v5    # "state":Z
    .end local v7    # "SendData":[B
    goto/16 :goto_14

    :cond_29
    array-length v4, v1

    if-ne v4, v9, :cond_2d

    aget-byte v4, v1, v8

    const/4 v5, 0x3

    if-ne v4, v5, :cond_2d

    const/4 v4, 0x1

    aget-byte v5, v1, v4

    if-ne v5, v14, :cond_2d

    .line 306
    invoke-static {}, Landroid/bluetooth/BluetoothAdapter;->getDefaultAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object v4

    .line 307
    .restart local v4    # "adapter":Landroid/bluetooth/BluetoothAdapter;
    invoke-virtual {v4}, Landroid/bluetooth/BluetoothAdapter;->getBondedDevices()Ljava/util/Set;

    move-result-object v5

    .line 308
    .local v5, "set":Ljava/util/Set;, "Ljava/util/Set<Landroid/bluetooth/BluetoothDevice;>;"
    invoke-interface {v5}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_b
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_2a

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/bluetooth/BluetoothDevice;

    .line 309
    .local v7, "device":Landroid/bluetooth/BluetoothDevice;
    invoke-virtual {v7}, Landroid/bluetooth/BluetoothDevice;->removeBond()Z

    .line 310
    .end local v7    # "device":Landroid/bluetooth/BluetoothDevice;
    goto :goto_b

    .line 311
    :cond_2a
    iget-object v6, v0, Lcom/yfvet/server/eol/dto/EolBlueTest;->mService:Lcom/yfvet/server/eol/EndOfLineService;

    iget-object v6, v6, Lcom/yfvet/server/eol/EndOfLineService;->utils:Lcom/yfvet/server/eol/dto/EolToolTest;

    const/16 v7, 0x7d0

    invoke-virtual {v6, v7}, Lcom/yfvet/server/eol/dto/EolToolTest;->Sleep(I)V

    .line 312
    invoke-virtual {v4}, Landroid/bluetooth/BluetoothAdapter;->getBondedDevices()Ljava/util/Set;

    move-result-object v6

    .line 313
    .local v6, "relset":Ljava/util/Set;, "Ljava/util/Set<Landroid/bluetooth/BluetoothDevice;>;"
    const/4 v7, 0x3

    new-array v10, v7, [B

    .line 314
    .restart local v10    # "SendData":[B
    aput-byte v7, v10, v8

    .line 315
    const/4 v7, 0x1

    aput-byte v14, v10, v7

    .line 316
    invoke-interface {v6}, Ljava/util/Set;->size()I

    move-result v12

    if-nez v12, :cond_2b

    .line 317
    aput-byte v7, v10, v9

    goto :goto_c

    .line 319
    :cond_2b
    aput-byte v8, v10, v9

    .line 321
    :goto_c
    iget-boolean v7, v0, Lcom/yfvet/server/eol/dto/EolBlueTest;->DBUG:Z

    if-eqz v7, :cond_2c

    .line 322
    sget-object v7, Lcom/yfvet/server/eol/dto/EolBlueTest;->TAG:Ljava/lang/String;

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "getBondedDevices---SendData = "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v8, v10, v8

    invoke-virtual {v12, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v8, 0x1

    aget-byte v8, v10, v8

    invoke-virtual {v12, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v8, v10, v9

    invoke-virtual {v12, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 324
    :cond_2c
    iget-object v7, v0, Lcom/yfvet/server/eol/dto/EolBlueTest;->mDbus:Lcom/yfvet/javadbus/Dbus;

    const/4 v8, 0x3

    invoke-virtual {v7, v3, v2, v8, v10}, Lcom/yfvet/javadbus/Dbus;->Send(Ljava/lang/String;Ljava/lang/String;I[B)Z

    .line 325
    .end local v4    # "adapter":Landroid/bluetooth/BluetoothAdapter;
    .end local v5    # "set":Ljava/util/Set;, "Ljava/util/Set<Landroid/bluetooth/BluetoothDevice;>;"
    .end local v6    # "relset":Ljava/util/Set;, "Ljava/util/Set<Landroid/bluetooth/BluetoothDevice;>;"
    .end local v10    # "SendData":[B
    goto/16 :goto_14

    :cond_2d
    array-length v4, v1

    if-ne v4, v9, :cond_2f

    aget-byte v4, v1, v8

    const/4 v5, 0x1

    if-ne v4, v5, :cond_2f

    aget-byte v4, v1, v5

    if-ne v4, v14, :cond_2f

    .line 326
    iget-object v4, v0, Lcom/yfvet/server/eol/dto/EolBlueTest;->mService:Lcom/yfvet/server/eol/EndOfLineService;

    iget-object v4, v4, Lcom/yfvet/server/eol/EndOfLineService;->utils:Lcom/yfvet/server/eol/dto/EolToolTest;

    invoke-virtual {v4}, Lcom/yfvet/server/eol/dto/EolToolTest;->forgetNetWork()V

    .line 327
    const/4 v4, 0x3

    new-array v6, v4, [B

    .line 328
    .local v6, "SendData":[B
    aput-byte v5, v6, v8

    .line 329
    aput-byte v14, v6, v5

    .line 330
    aput-byte v5, v6, v9

    .line 331
    iget-boolean v4, v0, Lcom/yfvet/server/eol/dto/EolBlueTest;->DBUG:Z

    if-eqz v4, :cond_2e

    .line 332
    sget-object v4, Lcom/yfvet/server/eol/dto/EolBlueTest;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "FactoryReset---finish = SendData = "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v7, v6, v8

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v7, 0x1

    aget-byte v7, v6, v7

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v7, v6, v9

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 334
    :cond_2e
    iget-object v4, v0, Lcom/yfvet/server/eol/dto/EolBlueTest;->mDbus:Lcom/yfvet/javadbus/Dbus;

    const/4 v5, 0x3

    invoke-virtual {v4, v3, v2, v5, v6}, Lcom/yfvet/javadbus/Dbus;->Send(Ljava/lang/String;Ljava/lang/String;I[B)Z

    .line 335
    .end local v6    # "SendData":[B
    goto/16 :goto_14

    :cond_2f
    array-length v4, v1

    if-ne v4, v9, :cond_31

    aget-byte v4, v1, v8

    if-ne v4, v12, :cond_31

    const/4 v4, 0x1

    aget-byte v5, v1, v4

    const/16 v4, 0x8

    if-ne v5, v4, :cond_31

    .line 336
    new-instance v4, Landroid/content/Intent;

    invoke-direct {v4}, Landroid/content/Intent;-><init>()V

    .line 337
    .local v4, "intent":Landroid/content/Intent;
    new-instance v5, Landroid/content/ComponentName;

    const-string v6, "com.yfvet.engineeringmode"

    const-string v7, "com.yfvet.engineeringmode.main.MainActivity"

    invoke-direct {v5, v6, v7}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 338
    .local v5, "setting":Landroid/content/ComponentName;
    invoke-virtual {v4, v5}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 339
    const/high16 v6, 0x10000000

    invoke-virtual {v4, v6}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 340
    iget-object v6, v0, Lcom/yfvet/server/eol/dto/EolBlueTest;->mContext:Landroid/content/Context;

    invoke-virtual {v6, v4}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 341
    const/4 v6, 0x3

    new-array v7, v6, [B

    .line 342
    .local v7, "SendData":[B
    aput-byte v12, v7, v8

    .line 343
    const/16 v10, 0x8

    const/4 v12, 0x1

    aput-byte v10, v7, v12

    .line 344
    aput-byte v12, v7, v9

    .line 346
    iget-object v10, v0, Lcom/yfvet/server/eol/dto/EolBlueTest;->mDbus:Lcom/yfvet/javadbus/Dbus;

    invoke-virtual {v10, v3, v2, v6, v7}, Lcom/yfvet/javadbus/Dbus;->Send(Ljava/lang/String;Ljava/lang/String;I[B)Z

    .line 347
    iget-boolean v2, v0, Lcom/yfvet/server/eol/dto/EolBlueTest;->DBUG:Z

    if-eqz v2, :cond_30

    .line 348
    sget-object v2, Lcom/yfvet/server/eol/dto/EolBlueTest;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "engineermode screen---SendData = "

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v6, v7, v8

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v6, 0x1

    aget-byte v6, v7, v6

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v6, v7, v9

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 349
    .end local v4    # "intent":Landroid/content/Intent;
    .end local v5    # "setting":Landroid/content/ComponentName;
    .end local v7    # "SendData":[B
    :cond_30
    goto/16 :goto_14

    :cond_31
    array-length v4, v1

    if-ne v4, v9, :cond_38

    aget-byte v4, v1, v8

    const/4 v5, 0x1

    if-ne v4, v5, :cond_38

    aget-byte v4, v1, v5

    const/16 v5, 0x23

    if-ne v4, v5, :cond_38

    .line 350
    const/4 v4, 0x0

    .line 351
    .local v4, "temp":Ljava/lang/String;
    const-string v5, "/system/etc/version_pma.xml"

    .line 352
    .local v5, "path":Ljava/lang/String;
    new-instance v6, Ljava/io/File;

    invoke-direct {v6, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 353
    .local v6, "file":Ljava/io/File;
    sget-object v7, Lcom/yfvet/server/eol/dto/EolBlueTest;->TAG:Ljava/lang/String;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "initVersionInfo: =path="

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v7, v10}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 354
    invoke-virtual {v6}, Ljava/io/File;->exists()Z

    move-result v7

    if-eqz v7, :cond_32

    .line 355
    iget-object v7, v0, Lcom/yfvet/server/eol/dto/EolBlueTest;->mService:Lcom/yfvet/server/eol/EndOfLineService;

    iget-object v7, v7, Lcom/yfvet/server/eol/EndOfLineService;->utils:Lcom/yfvet/server/eol/dto/EolToolTest;

    invoke-virtual {v7, v6}, Lcom/yfvet/server/eol/dto/EolToolTest;->parseVersionXmlFile(Ljava/io/File;)Ljava/lang/String;

    move-result-object v4

    .line 356
    sget-object v7, Lcom/yfvet/server/eol/dto/EolBlueTest;->TAG:Ljava/lang/String;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "parseVersionXmlFile temp: "

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v7, v10}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_d

    .line 358
    :cond_32
    sget-object v7, Lcom/yfvet/server/eol/dto/EolBlueTest;->TAG:Ljava/lang/String;

    const-string v10, "file is no exist!!!"

    invoke-static {v7, v10}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 360
    :goto_d
    if-eqz v4, :cond_36

    .line 361
    invoke-virtual {v4}, Ljava/lang/String;->getBytes()[B

    move-result-object v7

    .line 362
    .local v7, "version":[B
    const/16 v10, 0xb

    new-array v10, v10, [B

    .line 363
    .restart local v10    # "SendData":[B
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v13

    const/16 v14, 0x9

    if-lt v13, v14, :cond_33

    const/16 v13, 0x9

    goto :goto_e

    :cond_33
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v13

    .line 364
    .local v13, "v_len":I
    :goto_e
    const/4 v14, 0x1

    aput-byte v14, v10, v8

    .line 365
    const/16 v15, 0x23

    aput-byte v15, v10, v14

    .line 366
    const/4 v14, 0x0

    .local v14, "i":I
    :goto_f
    if-ge v14, v13, :cond_34

    .line 367
    add-int/lit8 v15, v14, 0x2

    aget-byte v17, v7, v14

    aput-byte v17, v10, v15

    .line 366
    add-int/lit8 v14, v14, 0x1

    goto :goto_f

    .line 370
    .end local v14    # "i":I
    :cond_34
    iget-object v14, v0, Lcom/yfvet/server/eol/dto/EolBlueTest;->mDbus:Lcom/yfvet/javadbus/Dbus;

    const/16 v15, 0xb

    invoke-virtual {v14, v3, v2, v15, v10}, Lcom/yfvet/javadbus/Dbus;->Send(Ljava/lang/String;Ljava/lang/String;I[B)Z

    .line 371
    iget-boolean v2, v0, Lcom/yfvet/server/eol/dto/EolBlueTest;->DBUG:Z

    if-eqz v2, :cond_35

    .line 372
    sget-object v2, Lcom/yfvet/server/eol/dto/EolBlueTest;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "getsoftwareversion---normal--SendData = "

    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v8, v10, v8

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v8, 0x1

    aget-byte v8, v10, v8

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v8, v10, v9

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v8, 0x3

    aget-byte v8, v10, v8

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v8, 0x4

    aget-byte v8, v10, v8

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v8, 0x5

    aget-byte v8, v10, v8

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v8, 0x6

    aget-byte v8, v10, v8

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v8, 0x7

    aget-byte v8, v10, v8

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v8, 0x8

    aget-byte v8, v10, v8

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v8, 0x9

    aget-byte v8, v10, v8

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v8, v10, v12

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 373
    .end local v7    # "version":[B
    .end local v10    # "SendData":[B
    .end local v13    # "v_len":I
    :cond_35
    goto :goto_10

    .line 374
    :cond_36
    const/4 v7, 0x3

    new-array v10, v7, [B

    .line 375
    .restart local v10    # "SendData":[B
    const/4 v12, 0x1

    aput-byte v12, v10, v8

    .line 376
    aput-byte v9, v10, v12

    .line 377
    aput-byte v8, v10, v9

    .line 379
    iget-object v12, v0, Lcom/yfvet/server/eol/dto/EolBlueTest;->mDbus:Lcom/yfvet/javadbus/Dbus;

    invoke-virtual {v12, v3, v2, v7, v10}, Lcom/yfvet/javadbus/Dbus;->Send(Ljava/lang/String;Ljava/lang/String;I[B)Z

    .line 380
    iget-boolean v2, v0, Lcom/yfvet/server/eol/dto/EolBlueTest;->DBUG:Z

    if-eqz v2, :cond_37

    .line 381
    sget-object v2, Lcom/yfvet/server/eol/dto/EolBlueTest;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "getsoftwareversion failed!!!---SendData = "

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v7, v10, v8

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v7, 0x1

    aget-byte v7, v10, v7

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v7, v10, v9

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 383
    .end local v4    # "temp":Ljava/lang/String;
    .end local v5    # "path":Ljava/lang/String;
    .end local v6    # "file":Ljava/io/File;
    .end local v10    # "SendData":[B
    :cond_37
    :goto_10
    goto/16 :goto_14

    :cond_38
    array-length v4, v1

    if-ne v4, v9, :cond_3a

    aget-byte v4, v1, v8

    const/4 v5, 0x1

    if-ne v4, v5, :cond_3a

    aget-byte v4, v1, v5

    const/16 v10, 0x21

    if-ne v4, v10, :cond_3a

    .line 384
    const/4 v4, 0x3

    new-array v6, v4, [B

    .line 385
    .local v6, "SendData":[B
    aput-byte v5, v6, v8

    .line 386
    const/16 v4, 0x21

    aput-byte v4, v6, v5

    .line 387
    aput-byte v5, v6, v9

    .line 389
    iget-boolean v4, v0, Lcom/yfvet/server/eol/dto/EolBlueTest;->DBUG:Z

    if-eqz v4, :cond_39

    .line 390
    sget-object v4, Lcom/yfvet/server/eol/dto/EolBlueTest;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "BT.CARDIAG.QuerySystemstatus SendData = "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v7, v6, v8

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v7, 0x1

    aget-byte v7, v6, v7

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v7, v6, v9

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 392
    :cond_39
    iget-object v4, v0, Lcom/yfvet/server/eol/dto/EolBlueTest;->mDbus:Lcom/yfvet/javadbus/Dbus;

    const/4 v5, 0x3

    invoke-virtual {v4, v3, v2, v5, v6}, Lcom/yfvet/javadbus/Dbus;->Send(Ljava/lang/String;Ljava/lang/String;I[B)Z

    .line 393
    .end local v6    # "SendData":[B
    goto/16 :goto_14

    :cond_3a
    array-length v4, v1

    const/4 v5, 0x5

    if-ne v4, v5, :cond_3c

    const/4 v4, 0x1

    aget-byte v5, v1, v4

    if-nez v5, :cond_3c

    aget-byte v5, v1, v9

    if-nez v5, :cond_3c

    const/4 v5, 0x3

    aget-byte v10, v1, v5

    if-nez v10, :cond_3c

    .line 394
    const/4 v2, 0x4

    aget-byte v2, v1, v2

    .line 397
    .local v2, "value":I
    if-ne v2, v4, :cond_3b

    goto :goto_11

    :cond_3b
    move-object v6, v7

    :goto_11
    move-object v3, v6

    .line 398
    .local v3, "result":Ljava/lang/String;
    const-string v4, "persist.usb3.mode"

    invoke-static {v4, v3}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 399
    const-string v4, "persist.usb.mode"

    invoke-static {v4, v3}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 400
    .end local v2    # "value":I
    .end local v3    # "result":Ljava/lang/String;
    goto/16 :goto_14

    :cond_3c
    array-length v4, v1

    if-ne v4, v9, :cond_3e

    aget-byte v4, v1, v8

    const/4 v5, 0x1

    if-ne v4, v5, :cond_3e

    aget-byte v4, v1, v5

    if-ne v4, v13, :cond_3e

    .line 401
    iget-object v4, v0, Lcom/yfvet/server/eol/dto/EolBlueTest;->mService:Lcom/yfvet/server/eol/EndOfLineService;

    iget-object v4, v4, Lcom/yfvet/server/eol/EndOfLineService;->utils:Lcom/yfvet/server/eol/dto/EolToolTest;

    invoke-virtual {v4}, Lcom/yfvet/server/eol/dto/EolToolTest;->skipToLauncher()V

    .line 402
    const/4 v4, 0x3

    new-array v6, v4, [B

    .line 403
    .restart local v6    # "SendData":[B
    aput-byte v5, v6, v8

    .line 404
    aput-byte v13, v6, v5

    .line 405
    aput-byte v5, v6, v9

    .line 407
    iget-boolean v4, v0, Lcom/yfvet/server/eol/dto/EolBlueTest;->DBUG:Z

    if-eqz v4, :cond_3d

    .line 408
    sget-object v4, Lcom/yfvet/server/eol/dto/EolBlueTest;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Skip Boot Screen SendData = "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v7, v6, v8

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v7, 0x1

    aget-byte v7, v6, v7

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v7, v6, v9

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 410
    :cond_3d
    iget-object v4, v0, Lcom/yfvet/server/eol/dto/EolBlueTest;->mDbus:Lcom/yfvet/javadbus/Dbus;

    const/4 v5, 0x3

    invoke-virtual {v4, v3, v2, v5, v6}, Lcom/yfvet/javadbus/Dbus;->Send(Ljava/lang/String;Ljava/lang/String;I[B)Z

    .end local v6    # "SendData":[B
    goto :goto_13

    .line 400
    :cond_3e
    const/4 v5, 0x3

    .line 411
    array-length v4, v1

    if-ne v4, v5, :cond_41

    aget-byte v4, v1, v8

    const/4 v5, 0x1

    if-ne v4, v5, :cond_41

    aget-byte v4, v1, v5

    const/16 v6, 0x26

    if-ne v4, v6, :cond_41

    .line 412
    iget-object v4, v0, Lcom/yfvet/server/eol/dto/EolBlueTest;->mService:Lcom/yfvet/server/eol/EndOfLineService;

    iget-object v4, v4, Lcom/yfvet/server/eol/EndOfLineService;->utils:Lcom/yfvet/server/eol/dto/EolToolTest;

    invoke-virtual {v4}, Lcom/yfvet/server/eol/dto/EolToolTest;->getSensorStatus()Z

    move-result v4

    .line 413
    .local v4, "ret":Z
    const/4 v7, 0x3

    new-array v10, v7, [B

    .line 414
    .restart local v10    # "SendData":[B
    aput-byte v5, v10, v8

    .line 415
    aput-byte v6, v10, v5

    .line 416
    if-ne v4, v5, :cond_3f

    .line 417
    aput-byte v5, v10, v9

    goto :goto_12

    .line 419
    :cond_3f
    aput-byte v8, v10, v9

    .line 422
    :goto_12
    iget-boolean v5, v0, Lcom/yfvet/server/eol/dto/EolBlueTest;->DBUG:Z

    if-eqz v5, :cond_40

    .line 423
    sget-object v5, Lcom/yfvet/server/eol/dto/EolBlueTest;->TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Get devices Status SendData = "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v7, v10, v8

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v7, 0x1

    aget-byte v7, v10, v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v7, v10, v9

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 425
    :cond_40
    iget-object v5, v0, Lcom/yfvet/server/eol/dto/EolBlueTest;->mDbus:Lcom/yfvet/javadbus/Dbus;

    const/4 v6, 0x3

    invoke-virtual {v5, v3, v2, v6, v10}, Lcom/yfvet/javadbus/Dbus;->Send(Ljava/lang/String;Ljava/lang/String;I[B)Z

    goto :goto_14

    .line 411
    .end local v4    # "ret":Z
    .end local v10    # "SendData":[B
    :cond_41
    :goto_13
    nop

    .line 427
    :goto_14
    return-void

    :array_0
    .array-data 1
        0x2t
        0x3t
        0x0t
    .end array-data

    :array_1
    .array-data 1
        0x2t
        0x3t
        0x0t
    .end array-data

    :array_2
    .array-data 1
        0x2t
        0x3t
        0x1t
    .end array-data
.end method

.method public setDbus(Lcom/yfvet/server/eol/EndOfLineService;Lcom/yfvet/javadbus/Dbus;)V
    .locals 0
    .param p1, "service"    # Lcom/yfvet/server/eol/EndOfLineService;
    .param p2, "dbus"    # Lcom/yfvet/javadbus/Dbus;

    .line 45
    iput-object p1, p0, Lcom/yfvet/server/eol/dto/EolBlueTest;->mService:Lcom/yfvet/server/eol/EndOfLineService;

    .line 46
    iput-object p2, p0, Lcom/yfvet/server/eol/dto/EolBlueTest;->mDbus:Lcom/yfvet/javadbus/Dbus;

    .line 47
    return-void
.end method
