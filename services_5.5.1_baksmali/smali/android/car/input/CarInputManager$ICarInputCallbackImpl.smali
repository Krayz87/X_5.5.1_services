.class final Landroid/car/input/CarInputManager$ICarInputCallbackImpl;
.super Landroid/car/input/ICarInputCallback$Stub;
.source "CarInputManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/input/CarInputManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "ICarInputCallbackImpl"
.end annotation


# instance fields
.field private final mManager:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/car/input/CarInputManager;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>(Landroid/car/input/CarInputManager;)V
    .locals 1
    .param p1, "manager"    # Landroid/car/input/CarInputManager;

    .line 306
    invoke-direct {p0}, Landroid/car/input/ICarInputCallback$Stub;-><init>()V

    .line 307
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Landroid/car/input/CarInputManager$ICarInputCallbackImpl;->mManager:Ljava/lang/ref/WeakReference;

    .line 308
    return-void
.end method

.method synthetic constructor <init>(Landroid/car/input/CarInputManager;Landroid/car/input/CarInputManager$1;)V
    .locals 0
    .param p1, "x0"    # Landroid/car/input/CarInputManager;
    .param p2, "x1"    # Landroid/car/input/CarInputManager$1;

    .line 302
    invoke-direct {p0, p1}, Landroid/car/input/CarInputManager$ICarInputCallbackImpl;-><init>(Landroid/car/input/CarInputManager;)V

    return-void
.end method


# virtual methods
.method public onCaptureStateChanged(I[I)V
    .locals 1
    .param p1, "targetDisplayType"    # I
    .param p2, "activeInputTypes"    # [I

    .line 330
    iget-object v0, p0, Landroid/car/input/CarInputManager$ICarInputCallbackImpl;->mManager:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/car/input/CarInputManager;

    .line 331
    .local v0, "manager":Landroid/car/input/CarInputManager;
    if-nez v0, :cond_0

    .line 332
    return-void

    .line 334
    :cond_0
    invoke-static {v0, p1, p2}, Landroid/car/input/CarInputManager;->access$300(Landroid/car/input/CarInputManager;I[I)V

    .line 335
    return-void
.end method

.method public onKeyEvents(ILjava/util/List;)V
    .locals 1
    .param p1, "targetDisplayType"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Landroid/view/KeyEvent;",
            ">;)V"
        }
    .end annotation

    .line 312
    .local p2, "keyEvents":Ljava/util/List;, "Ljava/util/List<Landroid/view/KeyEvent;>;"
    iget-object v0, p0, Landroid/car/input/CarInputManager$ICarInputCallbackImpl;->mManager:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/car/input/CarInputManager;

    .line 313
    .local v0, "manager":Landroid/car/input/CarInputManager;
    if-nez v0, :cond_0

    .line 314
    return-void

    .line 316
    :cond_0
    invoke-static {v0, p1, p2}, Landroid/car/input/CarInputManager;->access$100(Landroid/car/input/CarInputManager;ILjava/util/List;)V

    .line 317
    return-void
.end method

.method public onRotaryEvents(ILjava/util/List;)V
    .locals 1
    .param p1, "targetDisplayType"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Landroid/car/input/RotaryEvent;",
            ">;)V"
        }
    .end annotation

    .line 321
    .local p2, "events":Ljava/util/List;, "Ljava/util/List<Landroid/car/input/RotaryEvent;>;"
    iget-object v0, p0, Landroid/car/input/CarInputManager$ICarInputCallbackImpl;->mManager:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/car/input/CarInputManager;

    .line 322
    .local v0, "manager":Landroid/car/input/CarInputManager;
    if-nez v0, :cond_0

    .line 323
    return-void

    .line 325
    :cond_0
    invoke-static {v0, p1, p2}, Landroid/car/input/CarInputManager;->access$200(Landroid/car/input/CarInputManager;ILjava/util/List;)V

    .line 326
    return-void
.end method
