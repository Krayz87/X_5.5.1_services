.class public Lcom/android/server/audio/MicFocusRequester;
.super Ljava/lang/Object;
.source "MicFocusRequester.java"


# static fields
.field private static final DEBUG:Z = true

.field private static final TAG:Ljava/lang/String; = "MicFocusControl"


# instance fields
.field private final mAttributes:Landroid/media/MicAttributes;

.field private final mCallingUid:I

.field private final mClientId:Ljava/lang/String;

.field private mDeathHandler:Lcom/android/server/audio/MicFocusControl$MicFocusDeathHandler;

.field private final mFocusController:Lcom/android/server/audio/MicFocusControl;

.field private mFocusDispatcher:Landroid/media/IMicFocusDispatcher;

.field private final mFocusGainRequest:I

.field private mFocusLossReceived:I

.field private mFocusLossWasNotified:Z

.field private final mPackageName:Ljava/lang/String;

.field private final mSourceRef:Landroid/os/IBinder;


# direct methods
.method constructor <init>(Landroid/media/MicAttributes;ILandroid/media/IMicFocusDispatcher;Landroid/os/IBinder;Ljava/lang/String;Lcom/android/server/audio/MicFocusControl$MicFocusDeathHandler;Ljava/lang/String;ILcom/android/server/audio/MicFocusControl;)V
    .locals 1
    .param p1, "aa"    # Landroid/media/MicAttributes;
    .param p2, "focusRequest"    # I
    .param p3, "afl"    # Landroid/media/IMicFocusDispatcher;
    .param p4, "source"    # Landroid/os/IBinder;
    .param p5, "id"    # Ljava/lang/String;
    .param p6, "hdlr"    # Lcom/android/server/audio/MicFocusControl$MicFocusDeathHandler;
    .param p7, "pn"    # Ljava/lang/String;
    .param p8, "uid"    # I
    .param p9, "ctlr"    # Lcom/android/server/audio/MicFocusControl;

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    iput-object p1, p0, Lcom/android/server/audio/MicFocusRequester;->mAttributes:Landroid/media/MicAttributes;

    .line 36
    iput-object p3, p0, Lcom/android/server/audio/MicFocusRequester;->mFocusDispatcher:Landroid/media/IMicFocusDispatcher;

    .line 37
    iput-object p4, p0, Lcom/android/server/audio/MicFocusRequester;->mSourceRef:Landroid/os/IBinder;

    .line 38
    iput-object p5, p0, Lcom/android/server/audio/MicFocusRequester;->mClientId:Ljava/lang/String;

    .line 39
    iput-object p6, p0, Lcom/android/server/audio/MicFocusRequester;->mDeathHandler:Lcom/android/server/audio/MicFocusControl$MicFocusDeathHandler;

    .line 40
    iput-object p7, p0, Lcom/android/server/audio/MicFocusRequester;->mPackageName:Ljava/lang/String;

    .line 41
    iput p8, p0, Lcom/android/server/audio/MicFocusRequester;->mCallingUid:I

    .line 42
    iput p2, p0, Lcom/android/server/audio/MicFocusRequester;->mFocusGainRequest:I

    .line 43
    const/4 v0, 0x0

    iput v0, p0, Lcom/android/server/audio/MicFocusRequester;->mFocusLossReceived:I

    .line 44
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/server/audio/MicFocusRequester;->mFocusLossWasNotified:Z

    .line 45
    iput-object p9, p0, Lcom/android/server/audio/MicFocusRequester;->mFocusController:Lcom/android/server/audio/MicFocusControl;

    .line 46
    return-void
.end method

.method private static focusChangeToString(I)Ljava/lang/String;
    .locals 2
    .param p0, "focus"    # I

    .line 95
    const/4 v0, -0x2

    if-eq p0, v0, :cond_4

    const/4 v0, -0x1

    if-eq p0, v0, :cond_3

    if-eqz p0, :cond_2

    const/4 v0, 0x1

    if-eq p0, v0, :cond_1

    const/4 v0, 0x2

    if-eq p0, v0, :cond_0

    .line 107
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[invalid focus change"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 103
    :cond_0
    const-string v0, "TRANSIENT_GAIN"

    return-object v0

    .line 99
    :cond_1
    const-string v0, "GAIN"

    return-object v0

    .line 97
    :cond_2
    const-string/jumbo v0, "none"

    return-object v0

    .line 101
    :cond_3
    const-string v0, "LOSS"

    return-object v0

    .line 105
    :cond_4
    const-string v0, "TRANSIENT_LOSS"

    return-object v0
.end method


# virtual methods
.method protected finalize()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 126
    invoke-virtual {p0}, Lcom/android/server/audio/MicFocusRequester;->release()V

    .line 127
    invoke-super {p0}, Ljava/lang/Object;->finalize()V

    .line 128
    return-void
.end method

.method getClientId()Ljava/lang/String;
    .locals 1

    .line 69
    iget-object v0, p0, Lcom/android/server/audio/MicFocusRequester;->mClientId:Ljava/lang/String;

    return-object v0
.end method

.method getGainRequest()I
    .locals 1

    .line 73
    iget v0, p0, Lcom/android/server/audio/MicFocusRequester;->mFocusGainRequest:I

    return v0
.end method

.method getMicAttributes()Landroid/media/MicAttributes;
    .locals 1

    .line 86
    iget-object v0, p0, Lcom/android/server/audio/MicFocusRequester;->mAttributes:Landroid/media/MicAttributes;

    return-object v0
.end method

.method getPackageName()Ljava/lang/String;
    .locals 1

    .line 77
    iget-object v0, p0, Lcom/android/server/audio/MicFocusRequester;->mPackageName:Ljava/lang/String;

    return-object v0
.end method

.method getUsage()I
    .locals 1

    .line 80
    iget-object v0, p0, Lcom/android/server/audio/MicFocusRequester;->mAttributes:Landroid/media/MicAttributes;

    if-eqz v0, :cond_0

    .line 81
    invoke-virtual {v0}, Landroid/media/MicAttributes;->getUsage()I

    move-result v0

    return v0

    .line 83
    :cond_0
    const/4 v0, -0x1

    return v0
.end method

.method handleFocusGain(I)V
    .locals 4
    .param p1, "focusGain"    # I

    .line 140
    const-string v0, "MicFocusControl"

    :try_start_0
    iget-object v1, p0, Lcom/android/server/audio/MicFocusRequester;->mFocusDispatcher:Landroid/media/IMicFocusDispatcher;

    .line 141
    .local v1, "fd":Landroid/media/IMicFocusDispatcher;
    if-eqz v1, :cond_0

    .line 143
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "dispatching "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Lcom/android/server/audio/MicFocusRequester;->focusChangeToString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " to "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/android/server/audio/MicFocusRequester;->mClientId:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 146
    iget-object v2, p0, Lcom/android/server/audio/MicFocusRequester;->mClientId:Ljava/lang/String;

    invoke-interface {v1, p1, v2}, Landroid/media/IMicFocusDispatcher;->dispatchMicFocusChange(ILjava/lang/String;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 150
    .end local v1    # "fd":Landroid/media/IMicFocusDispatcher;
    :cond_0
    goto :goto_0

    .line 148
    :catch_0
    move-exception v1

    .line 149
    .local v1, "e":Landroid/os/RemoteException;
    const-string v2, "Failure to signal gain of audio focus due to: "

    invoke-static {v0, v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 151
    .end local v1    # "e":Landroid/os/RemoteException;
    :goto_0
    return-void
.end method

.method handleFocusLossFromGain(ILcom/android/server/audio/MicFocusRequester;)Z
    .locals 2
    .param p1, "focusGain"    # I
    .param p2, "fr"    # Lcom/android/server/audio/MicFocusRequester;

    .line 132
    const/4 v0, -0x1

    .line 133
    .local v0, "focusLoss":I
    const/4 v1, -0x1

    invoke-virtual {p0, v1}, Lcom/android/server/audio/MicFocusRequester;->handleFocusGain(I)V

    .line 134
    const/4 v1, 0x1

    return v1
.end method

.method handleMicFocusFreed(Ljava/lang/String;Ljava/lang/String;)V
    .locals 4
    .param p1, "clientId"    # Ljava/lang/String;
    .param p2, "lastUsedPackageName"    # Ljava/lang/String;

    .line 156
    const-string v0, "MicFocusControl"

    :try_start_0
    iget-object v1, p0, Lcom/android/server/audio/MicFocusRequester;->mFocusDispatcher:Landroid/media/IMicFocusDispatcher;

    .line 157
    .local v1, "fd":Landroid/media/IMicFocusDispatcher;
    if-eqz v1, :cond_0

    .line 159
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Mic freed,last used app package name is:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 161
    invoke-interface {v1, p1, p2}, Landroid/media/IMicFocusDispatcher;->dispatchMicFocusFreed(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 165
    .end local v1    # "fd":Landroid/media/IMicFocusDispatcher;
    :cond_0
    goto :goto_0

    .line 163
    :catch_0
    move-exception v1

    .line 164
    .local v1, "e":Landroid/os/RemoteException;
    const-string v2, "Failure to signal gain of audio focus due to: "

    invoke-static {v0, v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 166
    .end local v1    # "e":Landroid/os/RemoteException;
    :goto_0
    return-void
.end method

.method hasSameBinder(Landroid/os/IBinder;)Z
    .locals 1
    .param p1, "ib"    # Landroid/os/IBinder;

    .line 65
    iget-object v0, p0, Lcom/android/server/audio/MicFocusRequester;->mSourceRef:Landroid/os/IBinder;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method hasSameClient(Ljava/lang/String;)Z
    .locals 2
    .param p1, "otherClient"    # Ljava/lang/String;

    .line 50
    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p0, Lcom/android/server/audio/MicFocusRequester;->mClientId:Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v1
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    if-nez v1, :cond_0

    const/4 v0, 0x1

    :cond_0
    return v0

    .line 51
    :catch_0
    move-exception v1

    .line 52
    .local v1, "e":Ljava/lang/NullPointerException;
    return v0
.end method

.method hasSameClientPackage(Ljava/lang/String;)Z
    .locals 2
    .param p1, "packageName"    # Ljava/lang/String;

    .line 58
    :try_start_0
    iget-object v0, p0, Lcom/android/server/audio/MicFocusRequester;->mPackageName:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    .line 59
    :catch_0
    move-exception v0

    .line 60
    .local v0, "e":Ljava/lang/NullPointerException;
    const/4 v1, 0x0

    return v1
.end method

.method hasSameUsage(I)Z
    .locals 2
    .param p1, "otherUsage"    # I

    .line 89
    iget-object v0, p0, Lcom/android/server/audio/MicFocusRequester;->mAttributes:Landroid/media/MicAttributes;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 90
    invoke-virtual {v0}, Landroid/media/MicAttributes;->getUsage()I

    move-result v0

    if-ne v0, p1, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1

    .line 92
    :cond_1
    return v1
.end method

.method release()V
    .locals 3

    .line 112
    iget-object v0, p0, Lcom/android/server/audio/MicFocusRequester;->mSourceRef:Landroid/os/IBinder;

    .line 113
    .local v0, "srcRef":Landroid/os/IBinder;
    iget-object v1, p0, Lcom/android/server/audio/MicFocusRequester;->mDeathHandler:Lcom/android/server/audio/MicFocusControl$MicFocusDeathHandler;

    .line 115
    .local v1, "deathHdlr":Lcom/android/server/audio/MicFocusControl$MicFocusDeathHandler;
    if-eqz v0, :cond_0

    if-eqz v1, :cond_0

    .line 116
    const/4 v2, 0x0

    :try_start_0
    invoke-interface {v0, v1, v2}, Landroid/os/IBinder;->unlinkToDeath(Landroid/os/IBinder$DeathRecipient;I)Z
    :try_end_0
    .catch Ljava/util/NoSuchElementException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 118
    :catch_0
    move-exception v2

    goto :goto_1

    .line 119
    :cond_0
    :goto_0
    nop

    .line 120
    :goto_1
    const/4 v2, 0x0

    iput-object v2, p0, Lcom/android/server/audio/MicFocusRequester;->mDeathHandler:Lcom/android/server/audio/MicFocusControl$MicFocusDeathHandler;

    .line 121
    iput-object v2, p0, Lcom/android/server/audio/MicFocusRequester;->mFocusDispatcher:Landroid/media/IMicFocusDispatcher;

    .line 122
    return-void
.end method
