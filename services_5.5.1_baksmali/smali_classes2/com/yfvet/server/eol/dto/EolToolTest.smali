.class public Lcom/yfvet/server/eol/dto/EolToolTest;
.super Ljava/lang/Object;
.source "EolToolTest.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yfvet/server/eol/dto/EolToolTest$ConnectRunnable;,
        Lcom/yfvet/server/eol/dto/EolToolTest$ClearUserDataObserver;,
        Lcom/yfvet/server/eol/dto/EolToolTest$WifiCipherType;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String;

.field private static final path:Ljava/lang/String; = "/dev/iio:device0"


# instance fields
.field private DBUG:Z

.field public cur_ssid:Ljava/lang/String;

.field private mClearDataObserver:Lcom/yfvet/server/eol/dto/EolToolTest$ClearUserDataObserver;

.field mContext:Landroid/content/Context;

.field mDbus:Lcom/yfvet/javadbus/Dbus;

.field wifiManager:Landroid/net/wifi/WifiManager;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 63
    const-class v0, Lcom/yfvet/server/eol/dto/EolToolTest;

    .line 64
    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/yfvet/server/eol/dto/EolToolTest;->TAG:Ljava/lang/String;

    .line 80
    const-string v0, "ro.product.project"

    const-string v1, "BX1E_CN"

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 81
    .local v0, "value":Ljava/lang/String;
    const-string v1, "BX1E_EU"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, "DC1E_EU"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 82
    :cond_0
    const-string v1, "cp3-jni"

    invoke-static {v1}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    .line 84
    .end local v0    # "value":Ljava/lang/String;
    :cond_1
    return-void
.end method

.method public constructor <init>(Landroid/net/wifi/WifiManager;Landroid/content/Context;)V
    .locals 1
    .param p1, "wifi_Manager"    # Landroid/net/wifi/WifiManager;
    .param p2, "context"    # Landroid/content/Context;

    .line 86
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 65
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/yfvet/server/eol/dto/EolToolTest;->DBUG:Z

    .line 68
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/yfvet/server/eol/dto/EolToolTest;->mContext:Landroid/content/Context;

    .line 69
    iput-object v0, p0, Lcom/yfvet/server/eol/dto/EolToolTest;->mDbus:Lcom/yfvet/javadbus/Dbus;

    .line 87
    iput-object p1, p0, Lcom/yfvet/server/eol/dto/EolToolTest;->wifiManager:Landroid/net/wifi/WifiManager;

    .line 88
    iput-object p2, p0, Lcom/yfvet/server/eol/dto/EolToolTest;->mContext:Landroid/content/Context;

    .line 89
    return-void
.end method

.method static synthetic access$000()Ljava/lang/String;
    .locals 1

    .line 61
    sget-object v0, Lcom/yfvet/server/eol/dto/EolToolTest;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$100(Lcom/yfvet/server/eol/dto/EolToolTest;)Z
    .locals 1
    .param p0, "x0"    # Lcom/yfvet/server/eol/dto/EolToolTest;

    .line 61
    iget-boolean v0, p0, Lcom/yfvet/server/eol/dto/EolToolTest;->DBUG:Z

    return v0
.end method

.method static synthetic access$200(Lcom/yfvet/server/eol/dto/EolToolTest;Ljava/lang/String;Ljava/lang/String;Lcom/yfvet/server/eol/dto/EolToolTest$WifiCipherType;)Landroid/net/wifi/WifiConfiguration;
    .locals 1
    .param p0, "x0"    # Lcom/yfvet/server/eol/dto/EolToolTest;
    .param p1, "x1"    # Ljava/lang/String;
    .param p2, "x2"    # Ljava/lang/String;
    .param p3, "x3"    # Lcom/yfvet/server/eol/dto/EolToolTest$WifiCipherType;

    .line 61
    invoke-direct {p0, p1, p2, p3}, Lcom/yfvet/server/eol/dto/EolToolTest;->createWifiInfo(Ljava/lang/String;Ljava/lang/String;Lcom/yfvet/server/eol/dto/EolToolTest$WifiCipherType;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v0

    return-object v0
.end method

.method private charToByte(C)B
    .locals 1
    .param p1, "c"    # C

    .line 127
    const-string v0, "0123456789ABCDEF"

    invoke-virtual {v0, p1}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    int-to-byte v0, v0

    return v0
.end method

.method private createWifiInfo(Ljava/lang/String;Ljava/lang/String;Lcom/yfvet/server/eol/dto/EolToolTest$WifiCipherType;)Landroid/net/wifi/WifiConfiguration;
    .locals 6
    .param p1, "SSID"    # Ljava/lang/String;
    .param p2, "Password"    # Ljava/lang/String;
    .param p3, "Type"    # Lcom/yfvet/server/eol/dto/EolToolTest$WifiCipherType;

    .line 356
    new-instance v0, Landroid/net/wifi/WifiConfiguration;

    invoke-direct {v0}, Landroid/net/wifi/WifiConfiguration;-><init>()V

    .line 357
    .local v0, "config":Landroid/net/wifi/WifiConfiguration;
    iget-object v1, v0, Landroid/net/wifi/WifiConfiguration;->allowedAuthAlgorithms:Ljava/util/BitSet;

    invoke-virtual {v1}, Ljava/util/BitSet;->clear()V

    .line 358
    iget-object v1, v0, Landroid/net/wifi/WifiConfiguration;->allowedGroupCiphers:Ljava/util/BitSet;

    invoke-virtual {v1}, Ljava/util/BitSet;->clear()V

    .line 359
    iget-object v1, v0, Landroid/net/wifi/WifiConfiguration;->allowedKeyManagement:Ljava/util/BitSet;

    invoke-virtual {v1}, Ljava/util/BitSet;->clear()V

    .line 360
    iget-object v1, v0, Landroid/net/wifi/WifiConfiguration;->allowedPairwiseCiphers:Ljava/util/BitSet;

    invoke-virtual {v1}, Ljava/util/BitSet;->clear()V

    .line 361
    iget-object v1, v0, Landroid/net/wifi/WifiConfiguration;->allowedProtocols:Ljava/util/BitSet;

    invoke-virtual {v1}, Ljava/util/BitSet;->clear()V

    .line 362
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    .line 364
    sget-object v1, Lcom/yfvet/server/eol/dto/EolToolTest$WifiCipherType;->WIFICIPHER_NOPASS:Lcom/yfvet/server/eol/dto/EolToolTest$WifiCipherType;

    const/4 v3, 0x0

    if-ne p3, v1, :cond_0

    .line 365
    iget-object v1, v0, Landroid/net/wifi/WifiConfiguration;->allowedKeyManagement:Ljava/util/BitSet;

    invoke-virtual {v1, v3}, Ljava/util/BitSet;->set(I)V

    .line 368
    :cond_0
    sget-object v1, Lcom/yfvet/server/eol/dto/EolToolTest$WifiCipherType;->WIFICIPHER_WEP:Lcom/yfvet/server/eol/dto/EolToolTest$WifiCipherType;

    const/4 v4, 0x1

    if-ne p3, v1, :cond_3

    .line 369
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 370
    invoke-static {p2}, Lcom/yfvet/server/eol/dto/EolToolTest;->isHexWepKey(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 371
    iget-object v1, v0, Landroid/net/wifi/WifiConfiguration;->wepKeys:[Ljava/lang/String;

    aput-object p2, v1, v3

    goto :goto_0

    .line 373
    :cond_1
    iget-object v1, v0, Landroid/net/wifi/WifiConfiguration;->wepKeys:[Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    aput-object v5, v1, v3

    .line 376
    :cond_2
    :goto_0
    iget-object v1, v0, Landroid/net/wifi/WifiConfiguration;->allowedAuthAlgorithms:Ljava/util/BitSet;

    invoke-virtual {v1, v3}, Ljava/util/BitSet;->set(I)V

    .line 377
    iget-object v1, v0, Landroid/net/wifi/WifiConfiguration;->allowedAuthAlgorithms:Ljava/util/BitSet;

    invoke-virtual {v1, v4}, Ljava/util/BitSet;->set(I)V

    .line 378
    iget-object v1, v0, Landroid/net/wifi/WifiConfiguration;->allowedKeyManagement:Ljava/util/BitSet;

    invoke-virtual {v1, v3}, Ljava/util/BitSet;->set(I)V

    .line 379
    iput v3, v0, Landroid/net/wifi/WifiConfiguration;->wepTxKeyIndex:I

    .line 382
    :cond_3
    sget-object v1, Lcom/yfvet/server/eol/dto/EolToolTest$WifiCipherType;->WIFICIPHER_WPA:Lcom/yfvet/server/eol/dto/EolToolTest$WifiCipherType;

    if-ne p3, v1, :cond_4

    .line 383
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Landroid/net/wifi/WifiConfiguration;->preSharedKey:Ljava/lang/String;

    .line 384
    iput-boolean v4, v0, Landroid/net/wifi/WifiConfiguration;->hiddenSSID:Z

    .line 385
    iget-object v1, v0, Landroid/net/wifi/WifiConfiguration;->allowedAuthAlgorithms:Ljava/util/BitSet;

    .line 386
    invoke-virtual {v1, v3}, Ljava/util/BitSet;->set(I)V

    .line 387
    iget-object v1, v0, Landroid/net/wifi/WifiConfiguration;->allowedGroupCiphers:Ljava/util/BitSet;

    const/4 v2, 0x2

    invoke-virtual {v1, v2}, Ljava/util/BitSet;->set(I)V

    .line 388
    iget-object v1, v0, Landroid/net/wifi/WifiConfiguration;->allowedKeyManagement:Ljava/util/BitSet;

    invoke-virtual {v1, v4}, Ljava/util/BitSet;->set(I)V

    .line 389
    iget-object v1, v0, Landroid/net/wifi/WifiConfiguration;->allowedPairwiseCiphers:Ljava/util/BitSet;

    .line 390
    invoke-virtual {v1, v4}, Ljava/util/BitSet;->set(I)V

    .line 391
    iget-object v1, v0, Landroid/net/wifi/WifiConfiguration;->allowedGroupCiphers:Ljava/util/BitSet;

    const/4 v3, 0x3

    invoke-virtual {v1, v3}, Ljava/util/BitSet;->set(I)V

    .line 392
    iget-object v1, v0, Landroid/net/wifi/WifiConfiguration;->allowedPairwiseCiphers:Ljava/util/BitSet;

    .line 393
    invoke-virtual {v1, v2}, Ljava/util/BitSet;->set(I)V

    .line 394
    iput v2, v0, Landroid/net/wifi/WifiConfiguration;->status:I

    .line 396
    :cond_4
    return-object v0
.end method

.method private static native eol_GetCP3Status_native(III)Ljava/lang/String;
.end method

.method private isExsits(Ljava/lang/String;)Landroid/net/wifi/WifiConfiguration;
    .locals 6
    .param p1, "SSID"    # Ljava/lang/String;

    .line 344
    iget-object v0, p0, Lcom/yfvet/server/eol/dto/EolToolTest;->wifiManager:Landroid/net/wifi/WifiManager;

    .line 345
    invoke-virtual {v0}, Landroid/net/wifi/WifiManager;->getConfiguredNetworks()Ljava/util/List;

    move-result-object v0

    .line 346
    .local v0, "existingConfigs":Ljava/util/List;, "Ljava/util/List<Landroid/net/wifi/WifiConfiguration;>;"
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/wifi/WifiConfiguration;

    .line 347
    .local v2, "existingConfig":Landroid/net/wifi/WifiConfiguration;
    iget-object v3, v2, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\""

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 348
    return-object v2

    .line 350
    .end local v2    # "existingConfig":Landroid/net/wifi/WifiConfiguration;
    :cond_0
    goto :goto_0

    .line 351
    :cond_1
    const/4 v1, 0x0

    return-object v1
.end method

.method private static isHex(Ljava/lang/String;)Z
    .locals 4
    .param p0, "key"    # Ljava/lang/String;

    .line 507
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    .local v0, "i":I
    :goto_0
    if-ltz v0, :cond_4

    .line 508
    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v2

    .line 509
    .local v2, "c":C
    const/16 v3, 0x30

    if-lt v2, v3, :cond_0

    const/16 v3, 0x39

    if-le v2, v3, :cond_2

    :cond_0
    const/16 v3, 0x41

    if-lt v2, v3, :cond_1

    const/16 v3, 0x46

    if-le v2, v3, :cond_2

    :cond_1
    const/16 v3, 0x61

    if-lt v2, v3, :cond_3

    const/16 v3, 0x66

    if-le v2, v3, :cond_2

    goto :goto_1

    .line 507
    .end local v2    # "c":C
    :cond_2
    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    .line 511
    .restart local v2    # "c":C
    :cond_3
    :goto_1
    const/4 v1, 0x0

    return v1

    .line 514
    .end local v0    # "i":I
    .end local v2    # "c":C
    :cond_4
    return v1
.end method

.method private static isHexWepKey(Ljava/lang/String;)Z
    .locals 2
    .param p0, "wepKey"    # Ljava/lang/String;

    .line 498
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    .line 500
    .local v0, "len":I
    const/16 v1, 0xa

    if-eq v0, v1, :cond_0

    const/16 v1, 0x1a

    if-eq v0, v1, :cond_0

    const/16 v1, 0x3a

    if-eq v0, v1, :cond_0

    .line 501
    const/4 v1, 0x0

    return v1

    .line 503
    :cond_0
    invoke-static {p0}, Lcom/yfvet/server/eol/dto/EolToolTest;->isHex(Ljava/lang/String;)Z

    move-result v1

    return v1
.end method


# virtual methods
.method public Sleep(I)V
    .locals 3
    .param p1, "times"    # I

    .line 132
    int-to-long v0, p1

    :try_start_0
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 135
    goto :goto_0

    .line 133
    :catch_0
    move-exception v0

    .line 134
    .local v0, "e":Ljava/lang/Exception;
    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v2, "Got an exception!"

    invoke-virtual {v1, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 136
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_0
    return-void
.end method

.method public bytesToHexString([B)Ljava/lang/String;
    .locals 6
    .param p1, "src"    # [B

    .line 111
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, ""

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 112
    .local v0, "stringBuilder":Ljava/lang/StringBuilder;
    if-eqz p1, :cond_3

    array-length v1, p1

    if-gtz v1, :cond_0

    goto :goto_1

    .line 115
    :cond_0
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    array-length v2, p1

    if-ge v1, v2, :cond_2

    .line 116
    aget-byte v2, p1, v1

    and-int/lit16 v2, v2, 0xff

    .line 117
    .local v2, "v":I
    invoke-static {v2}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v3

    .line 118
    .local v3, "hv":Ljava/lang/String;
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    const/4 v5, 0x2

    if-ge v4, v5, :cond_1

    .line 119
    const/4 v4, 0x0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 121
    :cond_1
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 115
    .end local v2    # "v":I
    .end local v3    # "hv":Ljava/lang/String;
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 123
    .end local v1    # "i":I
    :cond_2
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 113
    :cond_3
    :goto_1
    const/4 v1, 0x0

    return-object v1
.end method

.method public checkAddress([B)Z
    .locals 6
    .param p1, "address"    # [B

    .line 568
    const-string v0, "BX1E_CN"

    const/4 v1, 0x0

    :try_start_0
    invoke-virtual {p0, p1}, Lcom/yfvet/server/eol/dto/EolToolTest;->bytesToHexString([B)Ljava/lang/String;

    move-result-object v2

    .line 569
    .local v2, "ddr":Ljava/lang/String;
    const/16 v3, 0x10

    invoke-static {v2, v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v3

    .line 571
    .local v3, "i":I
    const-string v4, "ro.product.project"

    invoke-static {v4, v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 572
    .local v4, "value":Ljava/lang/String;
    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v5, 0x1

    if-eqz v0, :cond_1

    .line 574
    const v0, 0x8497db

    if-gt v0, v3, :cond_0

    const v0, 0x93635a

    if-gt v3, v0, :cond_0

    move v1, v5

    :cond_0
    return v1

    .line 577
    :cond_1
    const v0, 0x93635b

    if-gt v0, v3, :cond_2

    const v0, 0x962982

    if-gt v3, v0, :cond_2

    move v1, v5

    :cond_2
    return v1

    .line 579
    .end local v2    # "ddr":Ljava/lang/String;
    .end local v3    # "i":I
    .end local v4    # "value":Ljava/lang/String;
    :catch_0
    move-exception v0

    .line 580
    .local v0, "e":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 582
    .end local v0    # "e":Ljava/lang/Exception;
    return v1
.end method

.method public clearData(Ljava/lang/String;)V
    .locals 5
    .param p1, "packagename"    # Ljava/lang/String;

    .line 140
    iget-object v0, p0, Lcom/yfvet/server/eol/dto/EolToolTest;->mClearDataObserver:Lcom/yfvet/server/eol/dto/EolToolTest$ClearUserDataObserver;

    if-nez v0, :cond_0

    .line 141
    new-instance v0, Lcom/yfvet/server/eol/dto/EolToolTest$ClearUserDataObserver;

    invoke-direct {v0, p0}, Lcom/yfvet/server/eol/dto/EolToolTest$ClearUserDataObserver;-><init>(Lcom/yfvet/server/eol/dto/EolToolTest;)V

    iput-object v0, p0, Lcom/yfvet/server/eol/dto/EolToolTest;->mClearDataObserver:Lcom/yfvet/server/eol/dto/EolToolTest$ClearUserDataObserver;

    .line 143
    :cond_0
    iget-object v0, p0, Lcom/yfvet/server/eol/dto/EolToolTest;->mContext:Landroid/content/Context;

    const-string v1, "activity"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ActivityManager;

    .line 144
    .local v0, "am":Landroid/app/ActivityManager;
    iget-object v1, p0, Lcom/yfvet/server/eol/dto/EolToolTest;->mClearDataObserver:Lcom/yfvet/server/eol/dto/EolToolTest$ClearUserDataObserver;

    invoke-virtual {v0, p1, v1}, Landroid/app/ActivityManager;->clearApplicationUserData(Ljava/lang/String;Landroid/content/pm/IPackageDataObserver;)Z

    move-result v1

    .line 146
    .local v1, "res":Z
    if-nez v1, :cond_1

    .line 148
    sget-object v2, Lcom/yfvet/server/eol/dto/EolToolTest;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Couldnt clear application user data for package:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 152
    :cond_1
    return-void
.end method

.method public closeWifi()Z
    .locals 3

    .line 283
    const/4 v0, 0x1

    .line 284
    .local v0, "bRet":Z
    iget-object v1, p0, Lcom/yfvet/server/eol/dto/EolToolTest;->wifiManager:Landroid/net/wifi/WifiManager;

    invoke-virtual {v1}, Landroid/net/wifi/WifiManager;->isWifiEnabled()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 285
    iget-object v1, p0, Lcom/yfvet/server/eol/dto/EolToolTest;->wifiManager:Landroid/net/wifi/WifiManager;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/net/wifi/WifiManager;->setWifiEnabled(Z)Z

    move-result v0

    .line 287
    :cond_0
    return v0
.end method

.method public connect(Ljava/lang/String;Ljava/lang/String;Lcom/yfvet/server/eol/dto/EolToolTest$WifiCipherType;)V
    .locals 3
    .param p1, "ssid"    # Ljava/lang/String;
    .param p2, "password"    # Ljava/lang/String;
    .param p3, "type"    # Lcom/yfvet/server/eol/dto/EolToolTest$WifiCipherType;

    .line 338
    sget-object v0, Lcom/yfvet/server/eol/dto/EolToolTest;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "connect ssid = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " password = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 339
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/yfvet/server/eol/dto/EolToolTest$ConnectRunnable;

    invoke-direct {v1, p0, p1, p2, p3}, Lcom/yfvet/server/eol/dto/EolToolTest$ConnectRunnable;-><init>(Lcom/yfvet/server/eol/dto/EolToolTest;Ljava/lang/String;Ljava/lang/String;Lcom/yfvet/server/eol/dto/EolToolTest$WifiCipherType;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 340
    .local v0, "thread":Ljava/lang/Thread;
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 341
    return-void
.end method

.method public forgetNetWork()V
    .locals 6

    .line 291
    iget-object v0, p0, Lcom/yfvet/server/eol/dto/EolToolTest;->wifiManager:Landroid/net/wifi/WifiManager;

    invoke-virtual {v0}, Landroid/net/wifi/WifiManager;->getConfiguredNetworks()Ljava/util/List;

    move-result-object v0

    .line 292
    .local v0, "configuredNetworks":Ljava/util/List;, "Ljava/util/List<Landroid/net/wifi/WifiConfiguration;>;"
    if-nez v0, :cond_0

    .line 293
    sget-object v1, Lcom/yfvet/server/eol/dto/EolToolTest;->TAG:Ljava/lang/String;

    const-string v2, "failed to get configured networks"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 294
    return-void

    .line 297
    :cond_0
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/wifi/WifiConfiguration;

    .line 298
    .local v2, "wc":Landroid/net/wifi/WifiConfiguration;
    if-eqz v2, :cond_1

    iget-object v3, v2, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    if-eqz v3, :cond_1

    .line 299
    iget-object v3, p0, Lcom/yfvet/server/eol/dto/EolToolTest;->wifiManager:Landroid/net/wifi/WifiManager;

    iget v4, v2, Landroid/net/wifi/WifiConfiguration;->networkId:I

    const/4 v5, 0x0

    invoke-virtual {v3, v4, v5}, Landroid/net/wifi/WifiManager;->forget(ILandroid/net/wifi/WifiManager$ActionListener;)V

    .line 300
    sget-object v3, Lcom/yfvet/server/eol/dto/EolToolTest;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "forgot network config: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Landroid/net/wifi/WifiConfiguration;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 302
    .end local v2    # "wc":Landroid/net/wifi/WifiConfiguration;
    :cond_1
    goto :goto_0

    .line 303
    :cond_2
    return-void
.end method

.method public getAppleStatus()Z
    .locals 6

    .line 518
    const-string v0, "ro.product.project"

    const-string v1, "BX1E_CN"

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 519
    .local v0, "value":Ljava/lang/String;
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 520
    return v2

    .line 522
    :cond_0
    const/16 v1, 0x10

    const/4 v3, 0x2

    const/4 v4, 0x6

    invoke-static {v1, v3, v4}, Lcom/yfvet/server/eol/dto/EolToolTest;->eol_GetCP3Status_native(III)Ljava/lang/String;

    move-result-object v1

    .line 523
    .local v1, "ret":Ljava/lang/String;
    sget-object v3, Lcom/yfvet/server/eol/dto/EolToolTest;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "GetCP3Status result: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 524
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 525
    return v2

    .line 527
    :cond_1
    const/4 v2, 0x1

    return v2
.end method

.method public getSensorStatus()Z
    .locals 4

    .line 561
    const-string v0, "/dev/iio:device0"

    invoke-virtual {p0, v0}, Lcom/yfvet/server/eol/dto/EolToolTest;->isExist(Ljava/lang/String;)Z

    move-result v0

    .line 562
    .local v0, "ret":Z
    sget-object v1, Lcom/yfvet/server/eol/dto/EolToolTest;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getSensorStatus ret: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 563
    return v0
.end method

.method public getWifiAddress()[B
    .locals 2

    .line 269
    iget-object v0, p0, Lcom/yfvet/server/eol/dto/EolToolTest;->wifiManager:Landroid/net/wifi/WifiManager;

    invoke-virtual {v0}, Landroid/net/wifi/WifiManager;->getWifiMac()Ljava/lang/String;

    move-result-object v0

    .line 270
    .local v0, "mac":Ljava/lang/String;
    invoke-virtual {p0, v0}, Lcom/yfvet/server/eol/dto/EolToolTest;->hexStringToBytes(Ljava/lang/String;)[B

    move-result-object v1

    .line 271
    .local v1, "address":[B
    return-object v1
.end method

.method public getWifiScanResult()Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/net/wifi/ScanResult;",
            ">;"
        }
    .end annotation

    .line 306
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 307
    .local v0, "mScanResultList":Ljava/util/List;, "Ljava/util/List<Landroid/net/wifi/ScanResult;>;"
    iget-object v1, p0, Lcom/yfvet/server/eol/dto/EolToolTest;->wifiManager:Landroid/net/wifi/WifiManager;

    invoke-virtual {v1}, Landroid/net/wifi/WifiManager;->getScanResults()Ljava/util/List;

    move-result-object v1

    .line 308
    .local v1, "scanResultList":Ljava/util/List;, "Ljava/util/List<Landroid/net/wifi/ScanResult;>;"
    if-eqz v1, :cond_1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    if-lez v2, :cond_1

    .line 309
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_1

    .line 310
    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/wifi/ScanResult;

    .line 311
    .local v3, "scanResult":Landroid/net/wifi/ScanResult;
    if-eqz v3, :cond_0

    iget-object v4, v3, Landroid/net/wifi/ScanResult;->SSID:Ljava/lang/String;

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_0

    .line 312
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 309
    .end local v3    # "scanResult":Landroid/net/wifi/ScanResult;
    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 318
    .end local v2    # "i":I
    :cond_1
    return-object v0
.end method

.method public getWifiSignal(I)I
    .locals 1
    .param p1, "rssi"    # I

    .line 323
    const v0, 0x7fffffff

    if-ne p1, v0, :cond_0

    .line 324
    const/4 v0, -0x1

    return v0

    .line 326
    :cond_0
    const/16 v0, 0x64

    invoke-static {p1, v0}, Landroid/net/wifi/WifiManager;->calculateSignalLevel(II)I

    move-result v0

    return v0
.end method

.method public hexStringToBytes(Ljava/lang/String;)[B
    .locals 7
    .param p1, "hexString"    # Ljava/lang/String;

    .line 96
    if-eqz p1, :cond_2

    const-string v0, ""

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, "000000"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 99
    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object p1

    .line 100
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    .line 101
    .local v0, "length":I
    invoke-virtual {p1}, Ljava/lang/String;->toCharArray()[C

    move-result-object v1

    .line 102
    .local v1, "hexChars":[C
    new-array v2, v0, [B

    .line 103
    .local v2, "d":[B
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_0
    if-ge v3, v0, :cond_1

    .line 104
    mul-int/lit8 v4, v3, 0x2

    .line 105
    .local v4, "pos":I
    aget-char v5, v1, v4

    invoke-direct {p0, v5}, Lcom/yfvet/server/eol/dto/EolToolTest;->charToByte(C)B

    move-result v5

    shl-int/lit8 v5, v5, 0x4

    add-int/lit8 v6, v4, 0x1

    aget-char v6, v1, v6

    invoke-direct {p0, v6}, Lcom/yfvet/server/eol/dto/EolToolTest;->charToByte(C)B

    move-result v6

    or-int/2addr v5, v6

    int-to-byte v5, v5

    aput-byte v5, v2, v3

    .line 103
    .end local v4    # "pos":I
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 107
    .end local v3    # "i":I
    :cond_1
    return-object v2

    .line 97
    .end local v0    # "length":I
    .end local v1    # "hexChars":[C
    .end local v2    # "d":[B
    :cond_2
    :goto_1
    const/4 v0, 0x0

    return-object v0
.end method

.method public is24GHzWifi(I)Z
    .locals 1
    .param p1, "frequency"    # I

    .line 330
    const/16 v0, 0x960

    if-le p1, v0, :cond_0

    const/16 v0, 0x9c4

    if-ge p1, v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public is5GHzWifi(I)Z
    .locals 1
    .param p1, "frequency"    # I

    .line 334
    const/16 v0, 0x1324

    if-le p1, v0, :cond_0

    const/16 v0, 0x170c

    if-ge p1, v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isConnected(Ljava/lang/String;)Z
    .locals 4
    .param p1, "ssid"    # Ljava/lang/String;

    .line 400
    iget-object v0, p0, Lcom/yfvet/server/eol/dto/EolToolTest;->wifiManager:Landroid/net/wifi/WifiManager;

    invoke-virtual {v0}, Landroid/net/wifi/WifiManager;->getConnectionInfo()Landroid/net/wifi/WifiInfo;

    move-result-object v0

    .line 401
    .local v0, "wifiInfo":Landroid/net/wifi/WifiInfo;
    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 402
    return v1

    .line 404
    :cond_0
    sget-object v2, Lcom/yfvet/server/eol/dto/EolToolTest$1;->$SwitchMap$android$net$wifi$SupplicantState:[I

    invoke-virtual {v0}, Landroid/net/wifi/WifiInfo;->getSupplicantState()Landroid/net/wifi/SupplicantState;

    move-result-object v3

    invoke-virtual {v3}, Landroid/net/wifi/SupplicantState;->ordinal()I

    move-result v3

    aget v2, v2, v3

    packed-switch v2, :pswitch_data_0

    .line 413
    return v1

    .line 411
    :pswitch_0
    invoke-virtual {v0}, Landroid/net/wifi/WifiInfo;->getSSID()Ljava/lang/String;

    move-result-object v1

    const-string v2, "\""

    const-string v3, ""

    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    return v1

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method public isExist(Ljava/lang/String;)Z
    .locals 2
    .param p1, "path"    # Ljava/lang/String;

    .line 551
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 552
    .local v0, "file":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_0

    .line 553
    const/4 v1, 0x0

    return v1

    .line 555
    :cond_0
    const/4 v1, 0x1

    return v1
.end method

.method public openWifi()Z
    .locals 3

    .line 275
    const/4 v0, 0x1

    .line 276
    .local v0, "bRet":Z
    iget-object v1, p0, Lcom/yfvet/server/eol/dto/EolToolTest;->wifiManager:Landroid/net/wifi/WifiManager;

    invoke-virtual {v1}, Landroid/net/wifi/WifiManager;->isWifiEnabled()Z

    move-result v1

    if-nez v1, :cond_0

    .line 277
    iget-object v1, p0, Lcom/yfvet/server/eol/dto/EolToolTest;->wifiManager:Landroid/net/wifi/WifiManager;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/net/wifi/WifiManager;->setWifiEnabled(Z)Z

    move-result v0

    .line 279
    :cond_0
    return v0
.end method

.method public declared-synchronized parseVersionXmlFile(Ljava/io/File;)Ljava/lang/String;
    .locals 11
    .param p1, "file"    # Ljava/io/File;

    monitor-enter p0

    .line 173
    const/4 v0, 0x0

    .line 176
    .local v0, "android_version":Ljava/lang/String;
    const/4 v1, 0x0

    .line 177
    .local v1, "versionList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    :try_start_0
    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 179
    .local v2, "ins":Ljava/io/InputStream;
    invoke-static {}, Landroid/util/Xml;->newPullParser()Lorg/xmlpull/v1/XmlPullParser;

    move-result-object v3

    .line 181
    .local v3, "parser":Lorg/xmlpull/v1/XmlPullParser;
    const-string v4, "utf-8"

    invoke-interface {v3, v2, v4}, Lorg/xmlpull/v1/XmlPullParser;->setInput(Ljava/io/InputStream;Ljava/lang/String;)V

    .line 183
    invoke-interface {v3}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v4

    .line 185
    .local v4, "type":I
    :goto_0
    const/4 v5, 0x3

    const/4 v6, 0x2

    const/4 v7, 0x1

    if-eq v4, v7, :cond_5

    .line 186
    if-eq v4, v6, :cond_1

    if-eq v4, v5, :cond_0

    goto/16 :goto_1

    .line 208
    :cond_0
    const-string v5, "resources"

    invoke-interface {v3}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_4

    .line 209
    sget-object v5, Lcom/yfvet/server/eol/dto/EolToolTest;->TAG:Ljava/lang/String;

    const-string v6, "parseVersionXmlFile: = parse end="

    invoke-static {v5, v6}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_1

    .line 189
    .end local p0    # "this":Lcom/yfvet/server/eol/dto/EolToolTest;
    :cond_1
    invoke-interface {v3}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v5

    .line 190
    .local v5, "name1":Ljava/lang/String;
    sget-object v6, Lcom/yfvet/server/eol/dto/EolToolTest;->TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "initVersionInfo: =1 start name:="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 191
    const-string v6, "resources"

    invoke-interface {v3}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_2

    .line 192
    sget-object v6, Lcom/yfvet/server/eol/dto/EolToolTest;->TAG:Ljava/lang/String;

    const-string v7, "parseVersionXmlFile: =parse xml start="

    invoke-static {v6, v7}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 193
    :cond_2
    const-string v6, "string-array"

    invoke-interface {v3}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_3

    .line 194
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    move-object v1, v6

    .line 195
    sget-object v6, Lcom/yfvet/server/eol/dto/EolToolTest;->TAG:Ljava/lang/String;

    const-string v7, "parseVersionXmlFile: =parse versionInfo \u521b\u5efalist="

    invoke-static {v6, v7}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 196
    :cond_3
    const-string v6, "item"

    invoke-interface {v3}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_4

    .line 198
    const/4 v6, 0x0

    const-string v7, "item"

    invoke-interface {v3, v6, v7}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 199
    .local v6, "item":Ljava/lang/String;
    sget-object v7, Lcom/yfvet/server/eol/dto/EolToolTest;->TAG:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "parseVersionXmlFile: =3 item  parse 1name="

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 201
    invoke-interface {v3}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    move-result-object v7

    .line 202
    .local v7, "verionInfo":Ljava/lang/String;
    sget-object v8, Lcom/yfvet/server/eol/dto/EolToolTest;->TAG:Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "parseVersionXmlFile: ==parse versionInfo=="

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 203
    invoke-virtual {v1, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 204
    nop

    .line 214
    .end local v5    # "name1":Ljava/lang/String;
    .end local v6    # "item":Ljava/lang/String;
    .end local v7    # "verionInfo":Ljava/lang/String;
    :cond_4
    :goto_1
    invoke-interface {v3}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v5

    move v4, v5

    goto/16 :goto_0

    .line 217
    :cond_5
    if-eqz v1, :cond_9

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v7

    if-lt v7, v5, :cond_9

    .line 218
    invoke-virtual {v1, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 219
    .local v5, "temp":Ljava/lang/String;
    const/4 v6, -0x1

    .line 220
    .local v6, "start":I
    const-string v7, "_v"

    invoke-virtual {v5, v7}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v7

    move v6, v7

    const/4 v8, -0x1

    if-eq v7, v8, :cond_6

    .line 221
    add-int/lit8 v7, v6, 0x1

    invoke-virtual {v5, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    move-object v0, v7

    .line 222
    sget-object v7, Lcom/yfvet/server/eol/dto/EolToolTest;->TAG:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "release version: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2

    .line 223
    :cond_6
    const-string v7, "_V"

    invoke-virtual {v5, v7}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v7

    move v6, v7

    if-eq v7, v8, :cond_7

    .line 224
    add-int/lit8 v7, v6, 0x1

    invoke-virtual {v5, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    move-object v0, v7

    .line 225
    sget-object v7, Lcom/yfvet/server/eol/dto/EolToolTest;->TAG:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "release version: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2

    .line 227
    :cond_7
    const-string v7, "Ver_"

    invoke-virtual {v5, v7}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v7

    move v6, v7

    .line 228
    if-eq v6, v8, :cond_8

    .line 229
    add-int/lit8 v7, v6, 0x4

    invoke-virtual {v5, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    move-object v0, v7

    .line 230
    sget-object v7, Lcom/yfvet/server/eol/dto/EolToolTest;->TAG:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "daily version: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 233
    .end local v5    # "temp":Ljava/lang/String;
    .end local v6    # "start":I
    :cond_8
    :goto_2
    goto :goto_3

    .line 234
    :cond_9
    sget-object v5, Lcom/yfvet/server/eol/dto/EolToolTest;->TAG:Ljava/lang/String;

    const-string v6, "\u914d\u7f6e\u6587\u4ef6\u7248\u672c\u4fe1\u606f\u4e3a\u7a7a!!!"

    invoke-static {v5, v6}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 239
    .end local v1    # "versionList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .end local v2    # "ins":Ljava/io/InputStream;
    .end local v3    # "parser":Lorg/xmlpull/v1/XmlPullParser;
    .end local v4    # "type":I
    :goto_3
    goto :goto_4

    .line 172
    .end local v0    # "android_version":Ljava/lang/String;
    .end local p1    # "file":Ljava/io/File;
    :catchall_0
    move-exception p1

    goto :goto_5

    .line 237
    .restart local v0    # "android_version":Ljava/lang/String;
    .restart local p1    # "file":Ljava/io/File;
    :catch_0
    move-exception v1

    .line 238
    .local v1, "e":Ljava/lang/Exception;
    :try_start_1
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 241
    .end local v1    # "e":Ljava/lang/Exception;
    :goto_4
    monitor-exit p0

    return-object v0

    .line 172
    .end local v0    # "android_version":Ljava/lang/String;
    .end local p1    # "file":Ljava/io/File;
    :goto_5
    monitor-exit p0

    throw p1
.end method

.method sendQnxData(Z)V
    .locals 8
    .param p1, "is_connected"    # Z

    .line 483
    const/4 v0, 0x3

    new-array v1, v0, [B

    .line 484
    .local v1, "SendData":[B
    const/4 v2, 0x0

    const/16 v3, 0xe

    aput-byte v3, v1, v2

    .line 485
    const/4 v4, 0x1

    aput-byte v3, v1, v4

    .line 486
    const/4 v3, 0x2

    if-ne p1, v4, :cond_0

    .line 487
    aput-byte v4, v1, v3

    goto :goto_0

    .line 489
    :cond_0
    aput-byte v2, v1, v3

    .line 491
    :goto_0
    iget-boolean v5, p0, Lcom/yfvet/server/eol/dto/EolToolTest;->DBUG:Z

    if-eqz v5, :cond_1

    .line 492
    sget-object v5, Lcom/yfvet/server/eol/dto/EolToolTest;->TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "enableNetwork connected--- SendData = "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v2, v1, v2

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", "

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v4, v1, v4

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v2, v1, v3

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v5, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 494
    :cond_1
    iget-object v2, p0, Lcom/yfvet/server/eol/dto/EolToolTest;->mDbus:Lcom/yfvet/javadbus/Dbus;

    const-string v3, "AI.eol.sigin"

    const-string v4, "Wifi_Response_Message"

    invoke-virtual {v2, v3, v4, v0, v1}, Lcom/yfvet/javadbus/Dbus;->Send(Ljava/lang/String;Ljava/lang/String;I[B)Z

    .line 495
    return-void
.end method

.method public setDbus(Lcom/yfvet/javadbus/Dbus;)V
    .locals 0
    .param p1, "dbus"    # Lcom/yfvet/javadbus/Dbus;

    .line 92
    iput-object p1, p0, Lcom/yfvet/server/eol/dto/EolToolTest;->mDbus:Lcom/yfvet/javadbus/Dbus;

    .line 93
    return-void
.end method

.method public setWifiAddress([B)Z
    .locals 4
    .param p1, "address"    # [B

    .line 255
    const/4 v0, 0x1

    .line 257
    .local v0, "bRet":Z
    invoke-virtual {p0, p1}, Lcom/yfvet/server/eol/dto/EolToolTest;->bytesToHexString([B)Ljava/lang/String;

    move-result-object v1

    .line 258
    .local v1, "macaddr":Ljava/lang/String;
    iget-object v2, p0, Lcom/yfvet/server/eol/dto/EolToolTest;->wifiManager:Landroid/net/wifi/WifiManager;

    invoke-virtual {v2, v1}, Landroid/net/wifi/WifiManager;->setWifiMac(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 259
    .local v2, "ret":Ljava/lang/String;
    const-string v3, "01"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 260
    const/4 v0, 0x1

    goto :goto_0

    .line 262
    :cond_0
    const/4 v0, 0x0

    .line 264
    :goto_0
    return v0
.end method

.method public setWifiTestOff()Z
    .locals 1

    .line 250
    const/4 v0, 0x1

    .line 251
    .local v0, "bRet":Z
    return v0
.end method

.method public setWifiTestOn()Z
    .locals 1

    .line 245
    const/4 v0, 0x1

    .line 246
    .local v0, "bRet":Z
    return v0
.end method

.method public skipToLauncher()V
    .locals 5

    .line 533
    iget-object v0, p0, Lcom/yfvet/server/eol/dto/EolToolTest;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "device_provisioned"

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Landroid/provider/Settings$Global;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 534
    const-string v0, ""

    .line 535
    .local v0, "provision_pkg":Ljava/lang/String;
    const-string v1, "ro.product.project"

    const-string v2, "BX1E_CN"

    invoke-static {v1, v2}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 536
    .local v1, "value":Ljava/lang/String;
    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 537
    const-string v0, "com.ecarx.provision"

    goto :goto_0

    .line 539
    :cond_0
    const-string v0, "com.provision.guide"

    .line 541
    :goto_0
    new-instance v2, Landroid/content/Intent;

    invoke-direct {v2}, Landroid/content/Intent;-><init>()V

    .line 542
    .local v2, "intent":Landroid/content/Intent;
    const-string v3, "ecarx.launcher3"

    const-string v4, "ecarx.launcher3.Launcher"

    invoke-virtual {v2, v3, v4}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 543
    const/high16 v3, 0x10000000

    invoke-virtual {v2, v3}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 544
    iget-object v3, p0, Lcom/yfvet/server/eol/dto/EolToolTest;->mContext:Landroid/content/Context;

    sget-object v4, Landroid/os/UserHandle;->CURRENT:Landroid/os/UserHandle;

    invoke-virtual {v3, v2, v4}, Landroid/content/Context;->startActivityAsUser(Landroid/content/Intent;Landroid/os/UserHandle;)V

    .line 545
    iget-object v3, p0, Lcom/yfvet/server/eol/dto/EolToolTest;->mContext:Landroid/content/Context;

    .line 546
    const-string v4, "activity"

    invoke-virtual {v3, v4}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/app/ActivityManager;

    .line 547
    .local v3, "activityAanager":Landroid/app/ActivityManager;
    invoke-virtual {v3, v0}, Landroid/app/ActivityManager;->forceStopPackage(Ljava/lang/String;)V

    .line 548
    return-void
.end method
