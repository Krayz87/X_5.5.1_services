.class public final Landroid/car/CarAppFocusManager;
.super Landroid/car/CarManagerBase;
.source "CarAppFocusManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/car/CarAppFocusManager$IAppFocusOwnershipCallbackImpl;,
        Landroid/car/CarAppFocusManager$IAppFocusListenerImpl;,
        Landroid/car/CarAppFocusManager$AppFocusRequestResult;,
        Landroid/car/CarAppFocusManager$AppFocusType;,
        Landroid/car/CarAppFocusManager$OnAppFocusOwnershipCallback;,
        Landroid/car/CarAppFocusManager$OnAppFocusChangedListener;
    }
.end annotation


# static fields
.field public static final APP_FOCUS_MAX:I = 0x2

.field public static final APP_FOCUS_REQUEST_FAILED:I = 0x0

.field public static final APP_FOCUS_REQUEST_SUCCEEDED:I = 0x1

.field public static final APP_FOCUS_TYPE_NAVIGATION:I = 0x1

.field public static final APP_FOCUS_TYPE_VOICE_COMMAND:I = 0x2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field


# instance fields
.field private final mChangeBinders:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/car/CarAppFocusManager$OnAppFocusChangedListener;",
            "Landroid/car/CarAppFocusManager$IAppFocusListenerImpl;",
            ">;"
        }
    .end annotation
.end field

.field private final mOwnershipBinders:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/car/CarAppFocusManager$OnAppFocusOwnershipCallback;",
            "Landroid/car/CarAppFocusManager$IAppFocusOwnershipCallbackImpl;",
            ">;"
        }
    .end annotation
.end field

.field private final mService:Landroid/car/IAppFocus;


# direct methods
.method public constructor <init>(Landroid/car/Car;Landroid/os/IBinder;)V
    .locals 1
    .param p1, "car"    # Landroid/car/Car;
    .param p2, "service"    # Landroid/os/IBinder;

    .line 132
    invoke-direct {p0, p1}, Landroid/car/CarManagerBase;-><init>(Landroid/car/Car;)V

    .line 122
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Landroid/car/CarAppFocusManager;->mChangeBinders:Ljava/util/Map;

    .line 124
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Landroid/car/CarAppFocusManager;->mOwnershipBinders:Ljava/util/Map;

    .line 133
    invoke-static {p2}, Landroid/car/IAppFocus$Stub;->asInterface(Landroid/os/IBinder;)Landroid/car/IAppFocus;

    move-result-object v0

    iput-object v0, p0, Landroid/car/CarAppFocusManager;->mService:Landroid/car/IAppFocus;

    .line 134
    return-void
.end method


# virtual methods
.method public abandonAppFocus(Landroid/car/CarAppFocusManager$OnAppFocusOwnershipCallback;)V
    .locals 5
    .param p1, "ownershipCallback"    # Landroid/car/CarAppFocusManager$OnAppFocusOwnershipCallback;

    .line 314
    monitor-enter p0

    .line 315
    :try_start_0
    iget-object v0, p0, Landroid/car/CarAppFocusManager;->mOwnershipBinders:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/car/CarAppFocusManager$IAppFocusOwnershipCallbackImpl;

    .line 316
    .local v0, "binder":Landroid/car/CarAppFocusManager$IAppFocusOwnershipCallbackImpl;
    if-nez v0, :cond_0

    .line 317
    monitor-exit p0

    return-void

    .line 319
    :cond_0
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 321
    :try_start_1
    invoke-virtual {v0}, Landroid/car/CarAppFocusManager$IAppFocusOwnershipCallbackImpl;->getAppTypes()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    .line 322
    .local v2, "appType":Ljava/lang/Integer;
    iget-object v3, p0, Landroid/car/CarAppFocusManager;->mService:Landroid/car/IAppFocus;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v4

    invoke-interface {v3, v0, v4}, Landroid/car/IAppFocus;->abandonAppFocus(Landroid/car/IAppFocusOwnershipCallback;I)V
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_0

    .line 323
    .end local v2    # "appType":Ljava/lang/Integer;
    goto :goto_0

    .line 326
    :cond_1
    goto :goto_1

    .line 324
    :catch_0
    move-exception v1

    .line 325
    .local v1, "e":Landroid/os/RemoteException;
    invoke-virtual {p0, v1}, Landroid/car/CarAppFocusManager;->handleRemoteExceptionFromCarService(Landroid/os/RemoteException;)V

    .line 327
    .end local v1    # "e":Landroid/os/RemoteException;
    :goto_1
    return-void

    .line 319
    .end local v0    # "binder":Landroid/car/CarAppFocusManager$IAppFocusOwnershipCallbackImpl;
    :catchall_0
    move-exception v0

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v0
.end method

.method public abandonAppFocus(Landroid/car/CarAppFocusManager$OnAppFocusOwnershipCallback;I)V
    .locals 2
    .param p1, "ownershipCallback"    # Landroid/car/CarAppFocusManager$OnAppFocusOwnershipCallback;
    .param p2, "appType"    # I

    .line 283
    if-eqz p1, :cond_2

    .line 287
    monitor-enter p0

    .line 288
    :try_start_0
    iget-object v0, p0, Landroid/car/CarAppFocusManager;->mOwnershipBinders:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/car/CarAppFocusManager$IAppFocusOwnershipCallbackImpl;

    .line 289
    .local v0, "binder":Landroid/car/CarAppFocusManager$IAppFocusOwnershipCallbackImpl;
    if-nez v0, :cond_0

    .line 290
    monitor-exit p0

    return-void

    .line 292
    :cond_0
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 294
    :try_start_1
    iget-object v1, p0, Landroid/car/CarAppFocusManager;->mService:Landroid/car/IAppFocus;

    invoke-interface {v1, v0, p2}, Landroid/car/IAppFocus;->abandonAppFocus(Landroid/car/IAppFocusOwnershipCallback;I)V
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_0

    .line 298
    goto :goto_0

    .line 295
    :catch_0
    move-exception v1

    .line 296
    .local v1, "e":Landroid/os/RemoteException;
    invoke-virtual {p0, v1}, Landroid/car/CarAppFocusManager;->handleRemoteExceptionFromCarService(Landroid/os/RemoteException;)V

    .line 299
    .end local v1    # "e":Landroid/os/RemoteException;
    :goto_0
    monitor-enter p0

    .line 300
    :try_start_2
    invoke-virtual {v0, p2}, Landroid/car/CarAppFocusManager$IAppFocusOwnershipCallbackImpl;->removeAppType(I)V

    .line 301
    invoke-virtual {v0}, Landroid/car/CarAppFocusManager$IAppFocusOwnershipCallbackImpl;->hasAppTypes()Z

    move-result v1

    if-nez v1, :cond_1

    .line 302
    iget-object v1, p0, Landroid/car/CarAppFocusManager;->mOwnershipBinders:Ljava/util/Map;

    invoke-interface {v1, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 304
    :cond_1
    monitor-exit p0

    .line 305
    return-void

    .line 304
    :catchall_0
    move-exception v1

    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1

    .line 292
    .end local v0    # "binder":Landroid/car/CarAppFocusManager$IAppFocusOwnershipCallbackImpl;
    :catchall_1
    move-exception v0

    :try_start_3
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw v0

    .line 284
    :cond_2
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string/jumbo v1, "null callback"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public addFocusListener(Landroid/car/CarAppFocusManager$OnAppFocusChangedListener;I)V
    .locals 3
    .param p1, "listener"    # Landroid/car/CarAppFocusManager$OnAppFocusChangedListener;
    .param p2, "appType"    # I

    .line 142
    if-eqz p1, :cond_1

    .line 146
    monitor-enter p0

    .line 147
    :try_start_0
    iget-object v0, p0, Landroid/car/CarAppFocusManager;->mChangeBinders:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/car/CarAppFocusManager$IAppFocusListenerImpl;

    .line 148
    .local v0, "binder":Landroid/car/CarAppFocusManager$IAppFocusListenerImpl;
    if-nez v0, :cond_0

    .line 149
    new-instance v1, Landroid/car/CarAppFocusManager$IAppFocusListenerImpl;

    const/4 v2, 0x0

    invoke-direct {v1, p0, p1, v2}, Landroid/car/CarAppFocusManager$IAppFocusListenerImpl;-><init>(Landroid/car/CarAppFocusManager;Landroid/car/CarAppFocusManager$OnAppFocusChangedListener;Landroid/car/CarAppFocusManager$1;)V

    move-object v0, v1

    .line 150
    iget-object v1, p0, Landroid/car/CarAppFocusManager;->mChangeBinders:Ljava/util/Map;

    invoke-interface {v1, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 152
    :cond_0
    invoke-virtual {v0, p2}, Landroid/car/CarAppFocusManager$IAppFocusListenerImpl;->addAppType(I)V

    .line 153
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 155
    :try_start_1
    iget-object v1, p0, Landroid/car/CarAppFocusManager;->mService:Landroid/car/IAppFocus;

    invoke-interface {v1, v0, p2}, Landroid/car/IAppFocus;->registerFocusListener(Landroid/car/IAppFocusListener;I)V
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_0

    .line 158
    goto :goto_0

    .line 156
    :catch_0
    move-exception v1

    .line 157
    .local v1, "e":Landroid/os/RemoteException;
    invoke-virtual {p0, v1}, Landroid/car/CarAppFocusManager;->handleRemoteExceptionFromCarService(Landroid/os/RemoteException;)V

    .line 159
    .end local v1    # "e":Landroid/os/RemoteException;
    :goto_0
    return-void

    .line 153
    .end local v0    # "binder":Landroid/car/CarAppFocusManager$IAppFocusListenerImpl;
    :catchall_0
    move-exception v0

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v0

    .line 143
    :cond_1
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string/jumbo v1, "null listener"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getActiveAppTypes()[I
    .locals 2

    .line 217
    :try_start_0
    iget-object v0, p0, Landroid/car/CarAppFocusManager;->mService:Landroid/car/IAppFocus;

    invoke-interface {v0}, Landroid/car/IAppFocus;->getActiveAppTypes()[I

    move-result-object v0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 218
    :catch_0
    move-exception v0

    .line 219
    .local v0, "e":Landroid/os/RemoteException;
    const/4 v1, 0x0

    new-array v1, v1, [I

    invoke-virtual {p0, v0, v1}, Landroid/car/CarAppFocusManager;->handleRemoteExceptionFromCarService(Landroid/os/RemoteException;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [I

    return-object v1
.end method

.method public isOwningFocus(Landroid/car/CarAppFocusManager$OnAppFocusOwnershipCallback;I)Z
    .locals 3
    .param p1, "callback"    # Landroid/car/CarAppFocusManager$OnAppFocusOwnershipCallback;
    .param p2, "appType"    # I

    .line 230
    monitor-enter p0

    .line 231
    :try_start_0
    iget-object v0, p0, Landroid/car/CarAppFocusManager;->mOwnershipBinders:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/car/CarAppFocusManager$IAppFocusOwnershipCallbackImpl;

    .line 232
    .local v0, "binder":Landroid/car/CarAppFocusManager$IAppFocusOwnershipCallbackImpl;
    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 233
    monitor-exit p0

    return v1

    .line 235
    :cond_0
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 237
    :try_start_1
    iget-object v2, p0, Landroid/car/CarAppFocusManager;->mService:Landroid/car/IAppFocus;

    invoke-interface {v2, v0, p2}, Landroid/car/IAppFocus;->isOwningFocus(Landroid/car/IAppFocusOwnershipCallback;I)Z

    move-result v1
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_0

    return v1

    .line 238
    :catch_0
    move-exception v2

    .line 239
    .local v2, "e":Landroid/os/RemoteException;
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {p0, v2, v1}, Landroid/car/CarAppFocusManager;->handleRemoteExceptionFromCarService(Landroid/os/RemoteException;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    return v1

    .line 235
    .end local v0    # "binder":Landroid/car/CarAppFocusManager$IAppFocusOwnershipCallbackImpl;
    .end local v2    # "e":Landroid/os/RemoteException;
    :catchall_0
    move-exception v0

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v0
.end method

.method public onCarDisconnected()V
    .locals 0

    .line 333
    return-void
.end method

.method public removeFocusListener(Landroid/car/CarAppFocusManager$OnAppFocusChangedListener;)V
    .locals 5
    .param p1, "listener"    # Landroid/car/CarAppFocusManager$OnAppFocusChangedListener;

    .line 195
    monitor-enter p0

    .line 196
    :try_start_0
    iget-object v0, p0, Landroid/car/CarAppFocusManager;->mChangeBinders:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/car/CarAppFocusManager$IAppFocusListenerImpl;

    .line 197
    .local v0, "binder":Landroid/car/CarAppFocusManager$IAppFocusListenerImpl;
    if-nez v0, :cond_0

    .line 198
    monitor-exit p0

    return-void

    .line 200
    :cond_0
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 202
    :try_start_1
    invoke-virtual {v0}, Landroid/car/CarAppFocusManager$IAppFocusListenerImpl;->getAppTypes()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    .line 203
    .local v2, "appType":Ljava/lang/Integer;
    iget-object v3, p0, Landroid/car/CarAppFocusManager;->mService:Landroid/car/IAppFocus;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v4

    invoke-interface {v3, v0, v4}, Landroid/car/IAppFocus;->unregisterFocusListener(Landroid/car/IAppFocusListener;I)V
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_0

    .line 204
    .end local v2    # "appType":Ljava/lang/Integer;
    goto :goto_0

    .line 207
    :cond_1
    goto :goto_1

    .line 205
    :catch_0
    move-exception v1

    .line 206
    .local v1, "e":Landroid/os/RemoteException;
    invoke-virtual {p0, v1}, Landroid/car/CarAppFocusManager;->handleRemoteExceptionFromCarService(Landroid/os/RemoteException;)V

    .line 208
    .end local v1    # "e":Landroid/os/RemoteException;
    :goto_1
    return-void

    .line 200
    .end local v0    # "binder":Landroid/car/CarAppFocusManager$IAppFocusListenerImpl;
    :catchall_0
    move-exception v0

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v0
.end method

.method public removeFocusListener(Landroid/car/CarAppFocusManager$OnAppFocusChangedListener;I)V
    .locals 2
    .param p1, "listener"    # Landroid/car/CarAppFocusManager$OnAppFocusChangedListener;
    .param p2, "appType"    # I

    .line 168
    monitor-enter p0

    .line 169
    :try_start_0
    iget-object v0, p0, Landroid/car/CarAppFocusManager;->mChangeBinders:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/car/CarAppFocusManager$IAppFocusListenerImpl;

    .line 170
    .local v0, "binder":Landroid/car/CarAppFocusManager$IAppFocusListenerImpl;
    if-nez v0, :cond_0

    .line 171
    monitor-exit p0

    return-void

    .line 173
    :cond_0
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 175
    :try_start_1
    iget-object v1, p0, Landroid/car/CarAppFocusManager;->mService:Landroid/car/IAppFocus;

    invoke-interface {v1, v0, p2}, Landroid/car/IAppFocus;->unregisterFocusListener(Landroid/car/IAppFocusListener;I)V
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_0

    .line 179
    goto :goto_0

    .line 176
    :catch_0
    move-exception v1

    .line 177
    .local v1, "e":Landroid/os/RemoteException;
    invoke-virtual {p0, v1}, Landroid/car/CarAppFocusManager;->handleRemoteExceptionFromCarService(Landroid/os/RemoteException;)V

    .line 180
    .end local v1    # "e":Landroid/os/RemoteException;
    :goto_0
    monitor-enter p0

    .line 181
    :try_start_2
    invoke-virtual {v0, p2}, Landroid/car/CarAppFocusManager$IAppFocusListenerImpl;->removeAppType(I)V

    .line 182
    invoke-virtual {v0}, Landroid/car/CarAppFocusManager$IAppFocusListenerImpl;->hasAppTypes()Z

    move-result v1

    if-nez v1, :cond_1

    .line 183
    iget-object v1, p0, Landroid/car/CarAppFocusManager;->mChangeBinders:Ljava/util/Map;

    invoke-interface {v1, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 186
    :cond_1
    monitor-exit p0

    .line 187
    return-void

    .line 186
    :catchall_0
    move-exception v1

    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1

    .line 173
    .end local v0    # "binder":Landroid/car/CarAppFocusManager$IAppFocusListenerImpl;
    :catchall_1
    move-exception v0

    :try_start_3
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw v0
.end method

.method public requestAppFocus(ILandroid/car/CarAppFocusManager$OnAppFocusOwnershipCallback;)I
    .locals 3
    .param p1, "appType"    # I
    .param p2, "ownershipCallback"    # Landroid/car/CarAppFocusManager$OnAppFocusOwnershipCallback;

    .line 256
    if-eqz p2, :cond_1

    .line 260
    monitor-enter p0

    .line 261
    :try_start_0
    iget-object v0, p0, Landroid/car/CarAppFocusManager;->mOwnershipBinders:Ljava/util/Map;

    invoke-interface {v0, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/car/CarAppFocusManager$IAppFocusOwnershipCallbackImpl;

    .line 262
    .local v0, "binder":Landroid/car/CarAppFocusManager$IAppFocusOwnershipCallbackImpl;
    if-nez v0, :cond_0

    .line 263
    new-instance v1, Landroid/car/CarAppFocusManager$IAppFocusOwnershipCallbackImpl;

    const/4 v2, 0x0

    invoke-direct {v1, p0, p2, v2}, Landroid/car/CarAppFocusManager$IAppFocusOwnershipCallbackImpl;-><init>(Landroid/car/CarAppFocusManager;Landroid/car/CarAppFocusManager$OnAppFocusOwnershipCallback;Landroid/car/CarAppFocusManager$1;)V

    move-object v0, v1

    .line 264
    iget-object v1, p0, Landroid/car/CarAppFocusManager;->mOwnershipBinders:Ljava/util/Map;

    invoke-interface {v1, p2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 266
    :cond_0
    invoke-virtual {v0, p1}, Landroid/car/CarAppFocusManager$IAppFocusOwnershipCallbackImpl;->addAppType(I)V

    .line 267
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 269
    :try_start_1
    iget-object v1, p0, Landroid/car/CarAppFocusManager;->mService:Landroid/car/IAppFocus;

    invoke-interface {v1, v0, p1}, Landroid/car/IAppFocus;->requestAppFocus(Landroid/car/IAppFocusOwnershipCallback;I)I

    move-result v1
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_0

    return v1

    .line 270
    :catch_0
    move-exception v1

    .line 271
    .local v1, "e":Landroid/os/RemoteException;
    const/4 v2, 0x0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {p0, v1, v2}, Landroid/car/CarAppFocusManager;->handleRemoteExceptionFromCarService(Landroid/os/RemoteException;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    return v2

    .line 267
    .end local v0    # "binder":Landroid/car/CarAppFocusManager$IAppFocusOwnershipCallbackImpl;
    .end local v1    # "e":Landroid/os/RemoteException;
    :catchall_0
    move-exception v0

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v0

    .line 257
    :cond_1
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string/jumbo v1, "null listener"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
