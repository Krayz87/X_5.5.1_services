.class public final Landroid/car/input/CarInputManager;
.super Landroid/car/CarManagerBase;
.source "CarInputManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/car/input/CarInputManager$ICarInputCallbackImpl;,
        Landroid/car/input/CarInputManager$InputCaptureResponseEnum;,
        Landroid/car/input/CarInputManager$InputTypeEnum;,
        Landroid/car/input/CarInputManager$CaptureRequestFlags;,
        Landroid/car/input/CarInputManager$TargetDisplayTypeEnum;,
        Landroid/car/input/CarInputManager$CarInputCaptureCallback;
    }
.end annotation


# static fields
.field public static final CAPTURE_REQ_FLAGS_ALLOW_DELAYED_GRANT:I = 0x1

.field public static final CAPTURE_REQ_FLAGS_TAKE_ALL_EVENTS_FOR_DISPLAY:I = 0x2

.field public static final INPUT_CAPTURE_RESPONSE_DELAYED:I = 0x2

.field public static final INPUT_CAPTURE_RESPONSE_FAILED:I = 0x1

.field public static final INPUT_CAPTURE_RESPONSE_SUCCEEDED:I = 0x0

.field public static final INPUT_TYPE_ALL_INPUTS:I = 0x1

.field public static final INPUT_TYPE_DPAD_KEYS:I = 0x64

.field public static final INPUT_TYPE_NAVIGATE_KEYS:I = 0x65

.field public static final INPUT_TYPE_ROTARY_NAVIGATION:I = 0xa

.field public static final INPUT_TYPE_ROTARY_VOLUME:I = 0xb

.field public static final INPUT_TYPE_SYSTEM_NAVIGATE_KEYS:I = 0x66

.field public static final TARGET_DISPLAY_TYPE_CLUSTER:I = 0x1

.field public static final TARGET_DISPLAY_TYPE_MAIN:I


# instance fields
.field private final mCarInputCaptureCallbacks:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Landroid/car/input/CarInputManager$CarInputCaptureCallback;",
            ">;"
        }
    .end annotation
.end field

.field private final mLock:Ljava/lang/Object;

.field private final mService:Landroid/car/input/ICarInput;

.field private final mServiceCallback:Landroid/car/input/ICarInputCallback;


# direct methods
.method public constructor <init>(Landroid/car/Car;Landroid/os/IBinder;)V
    .locals 2
    .param p1, "car"    # Landroid/car/Car;
    .param p2, "service"    # Landroid/os/IBinder;

    .line 204
    invoke-direct {p0, p1}, Landroid/car/CarManagerBase;-><init>(Landroid/car/Car;)V

    .line 192
    new-instance v0, Landroid/car/input/CarInputManager$ICarInputCallbackImpl;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Landroid/car/input/CarInputManager$ICarInputCallbackImpl;-><init>(Landroid/car/input/CarInputManager;Landroid/car/input/CarInputManager$1;)V

    iput-object v0, p0, Landroid/car/input/CarInputManager;->mServiceCallback:Landroid/car/input/ICarInputCallback;

    .line 194
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Landroid/car/input/CarInputManager;->mLock:Ljava/lang/Object;

    .line 196
    new-instance v0, Landroid/util/SparseArray;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/util/SparseArray;-><init>(I)V

    iput-object v0, p0, Landroid/car/input/CarInputManager;->mCarInputCaptureCallbacks:Landroid/util/SparseArray;

    .line 205
    invoke-static {p2}, Landroid/car/input/ICarInput$Stub;->asInterface(Landroid/os/IBinder;)Landroid/car/input/ICarInput;

    move-result-object v0

    iput-object v0, p0, Landroid/car/input/CarInputManager;->mService:Landroid/car/input/ICarInput;

    .line 206
    return-void
.end method

.method static synthetic access$100(Landroid/car/input/CarInputManager;ILjava/util/List;)V
    .locals 0
    .param p0, "x0"    # Landroid/car/input/CarInputManager;
    .param p1, "x1"    # I
    .param p2, "x2"    # Ljava/util/List;

    .line 43
    invoke-direct {p0, p1, p2}, Landroid/car/input/CarInputManager;->dispatchKeyEvents(ILjava/util/List;)V

    return-void
.end method

.method static synthetic access$200(Landroid/car/input/CarInputManager;ILjava/util/List;)V
    .locals 0
    .param p0, "x0"    # Landroid/car/input/CarInputManager;
    .param p1, "x1"    # I
    .param p2, "x2"    # Ljava/util/List;

    .line 43
    invoke-direct {p0, p1, p2}, Landroid/car/input/CarInputManager;->dispatchRotaryEvents(ILjava/util/List;)V

    return-void
.end method

.method static synthetic access$300(Landroid/car/input/CarInputManager;I[I)V
    .locals 0
    .param p0, "x0"    # Landroid/car/input/CarInputManager;
    .param p1, "x1"    # I
    .param p2, "x2"    # [I

    .line 43
    invoke-direct {p0, p1, p2}, Landroid/car/input/CarInputManager;->dispatchOnCaptureStateChanged(I[I)V

    return-void
.end method

.method private dispatchKeyEvents(ILjava/util/List;)V
    .locals 2
    .param p1, "targetDisplayType"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Landroid/view/KeyEvent;",
            ">;)V"
        }
    .end annotation

    .line 275
    .local p2, "keyEvents":Ljava/util/List;, "Ljava/util/List<Landroid/view/KeyEvent;>;"
    invoke-virtual {p0}, Landroid/car/input/CarInputManager;->getEventHandler()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Landroid/car/input/-$$Lambda$CarInputManager$w2AWgfKn8yjUsgAPhCShMYAMlJQ;

    invoke-direct {v1, p0, p1, p2}, Landroid/car/input/-$$Lambda$CarInputManager$w2AWgfKn8yjUsgAPhCShMYAMlJQ;-><init>(Landroid/car/input/CarInputManager;ILjava/util/List;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 282
    return-void
.end method

.method private dispatchOnCaptureStateChanged(I[I)V
    .locals 2
    .param p1, "targetDisplayType"    # I
    .param p2, "activeInputTypes"    # [I

    .line 294
    invoke-virtual {p0}, Landroid/car/input/CarInputManager;->getEventHandler()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Landroid/car/input/-$$Lambda$CarInputManager$V9NyjNRK9diB4sklxJyVfmkKhcA;

    invoke-direct {v1, p0, p1, p2}, Landroid/car/input/-$$Lambda$CarInputManager$V9NyjNRK9diB4sklxJyVfmkKhcA;-><init>(Landroid/car/input/CarInputManager;I[I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 300
    return-void
.end method

.method private dispatchRotaryEvents(ILjava/util/List;)V
    .locals 2
    .param p1, "targetDisplayType"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Landroid/car/input/RotaryEvent;",
            ">;)V"
        }
    .end annotation

    .line 285
    .local p2, "events":Ljava/util/List;, "Ljava/util/List<Landroid/car/input/RotaryEvent;>;"
    invoke-virtual {p0}, Landroid/car/input/CarInputManager;->getEventHandler()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Landroid/car/input/-$$Lambda$CarInputManager$eq1_zJPrGH_zWOIPVH6QRyA5718;

    invoke-direct {v1, p0, p1, p2}, Landroid/car/input/-$$Lambda$CarInputManager$eq1_zJPrGH_zWOIPVH6QRyA5718;-><init>(Landroid/car/input/CarInputManager;ILjava/util/List;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 291
    return-void
.end method

.method private getCallback(I)Landroid/car/input/CarInputManager$CarInputCaptureCallback;
    .locals 2
    .param p1, "targetDisplayType"    # I

    .line 269
    iget-object v0, p0, Landroid/car/input/CarInputManager;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 270
    :try_start_0
    iget-object v1, p0, Landroid/car/input/CarInputManager;->mCarInputCaptureCallbacks:Landroid/util/SparseArray;

    invoke-virtual {v1, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/car/input/CarInputManager$CarInputCaptureCallback;

    monitor-exit v0

    return-object v1

    .line 271
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method


# virtual methods
.method public synthetic lambda$dispatchKeyEvents$0$CarInputManager(ILjava/util/List;)V
    .locals 1
    .param p1, "targetDisplayType"    # I
    .param p2, "keyEvents"    # Ljava/util/List;

    .line 276
    invoke-direct {p0, p1}, Landroid/car/input/CarInputManager;->getCallback(I)Landroid/car/input/CarInputManager$CarInputCaptureCallback;

    move-result-object v0

    .line 277
    .local v0, "callback":Landroid/car/input/CarInputManager$CarInputCaptureCallback;
    if-eqz v0, :cond_0

    .line 278
    invoke-interface {v0, p1, p2}, Landroid/car/input/CarInputManager$CarInputCaptureCallback;->onKeyEvents(ILjava/util/List;)V

    .line 280
    :cond_0
    return-void
.end method

.method public synthetic lambda$dispatchOnCaptureStateChanged$2$CarInputManager(I[I)V
    .locals 1
    .param p1, "targetDisplayType"    # I
    .param p2, "activeInputTypes"    # [I

    .line 295
    invoke-direct {p0, p1}, Landroid/car/input/CarInputManager;->getCallback(I)Landroid/car/input/CarInputManager$CarInputCaptureCallback;

    move-result-object v0

    .line 296
    .local v0, "callback":Landroid/car/input/CarInputManager$CarInputCaptureCallback;
    if-eqz v0, :cond_0

    .line 297
    invoke-interface {v0, p1, p2}, Landroid/car/input/CarInputManager$CarInputCaptureCallback;->onCaptureStateChanged(I[I)V

    .line 299
    :cond_0
    return-void
.end method

.method public synthetic lambda$dispatchRotaryEvents$1$CarInputManager(ILjava/util/List;)V
    .locals 1
    .param p1, "targetDisplayType"    # I
    .param p2, "events"    # Ljava/util/List;

    .line 286
    invoke-direct {p0, p1}, Landroid/car/input/CarInputManager;->getCallback(I)Landroid/car/input/CarInputManager$CarInputCaptureCallback;

    move-result-object v0

    .line 287
    .local v0, "callback":Landroid/car/input/CarInputManager$CarInputCaptureCallback;
    if-eqz v0, :cond_0

    .line 288
    invoke-interface {v0, p1, p2}, Landroid/car/input/CarInputManager$CarInputCaptureCallback;->onRotaryEvents(ILjava/util/List;)V

    .line 290
    :cond_0
    return-void
.end method

.method protected onCarDisconnected()V
    .locals 2

    .line 263
    iget-object v0, p0, Landroid/car/input/CarInputManager;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 264
    :try_start_0
    iget-object v1, p0, Landroid/car/input/CarInputManager;->mCarInputCaptureCallbacks:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->clear()V

    .line 265
    monitor-exit v0

    .line 266
    return-void

    .line 265
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public releaseInputEventCapture(I)V
    .locals 3
    .param p1, "targetDisplayType"    # I

    .line 248
    iget-object v0, p0, Landroid/car/input/CarInputManager;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 249
    :try_start_0
    iget-object v1, p0, Landroid/car/input/CarInputManager;->mCarInputCaptureCallbacks:Landroid/util/SparseArray;

    invoke-virtual {v1, p1}, Landroid/util/SparseArray;->removeReturnOld(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/car/input/CarInputManager$CarInputCaptureCallback;

    .line 250
    .local v1, "callback":Landroid/car/input/CarInputManager$CarInputCaptureCallback;
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 251
    if-nez v1, :cond_0

    .line 252
    return-void

    .line 255
    :cond_0
    :try_start_1
    iget-object v0, p0, Landroid/car/input/CarInputManager;->mService:Landroid/car/input/ICarInput;

    iget-object v2, p0, Landroid/car/input/CarInputManager;->mServiceCallback:Landroid/car/input/ICarInputCallback;

    invoke-interface {v0, v2, p1}, Landroid/car/input/ICarInput;->releaseInputEventCapture(Landroid/car/input/ICarInputCallback;I)V
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_0

    .line 258
    goto :goto_0

    .line 256
    :catch_0
    move-exception v0

    .line 259
    :goto_0
    return-void

    .line 250
    .end local v1    # "callback":Landroid/car/input/CarInputManager$CarInputCaptureCallback;
    :catchall_0
    move-exception v1

    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1
.end method

.method public requestInputEventCapture(Landroid/car/input/CarInputManager$CarInputCaptureCallback;I[II)I
    .locals 2
    .param p1, "callback"    # Landroid/car/input/CarInputManager$CarInputCaptureCallback;
    .param p2, "targetDisplayType"    # I
    .param p3, "inputTypes"    # [I
    .param p4, "requestFlags"    # I

    .line 232
    iget-object v0, p0, Landroid/car/input/CarInputManager;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 233
    :try_start_0
    iget-object v1, p0, Landroid/car/input/CarInputManager;->mCarInputCaptureCallbacks:Landroid/util/SparseArray;

    invoke-virtual {v1, p2, p1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 234
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 236
    :try_start_1
    iget-object v0, p0, Landroid/car/input/CarInputManager;->mService:Landroid/car/input/ICarInput;

    iget-object v1, p0, Landroid/car/input/CarInputManager;->mServiceCallback:Landroid/car/input/ICarInputCallback;

    invoke-interface {v0, v1, p2, p3, p4}, Landroid/car/input/ICarInput;->requestInputEventCapture(Landroid/car/input/ICarInputCallback;I[II)I

    move-result v0
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_0

    return v0

    .line 238
    :catch_0
    move-exception v0

    .line 239
    .local v0, "e":Landroid/os/RemoteException;
    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Landroid/car/input/CarInputManager;->handleRemoteExceptionFromCarService(Landroid/os/RemoteException;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    return v1

    .line 234
    .end local v0    # "e":Landroid/os/RemoteException;
    :catchall_0
    move-exception v1

    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1
.end method
