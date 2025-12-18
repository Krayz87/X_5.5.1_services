.class public abstract Landroid/car/AoapService;
.super Landroid/app/Service;
.source "AoapService.java"


# annotations
.annotation runtime Landroid/annotation/SystemApi;
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/car/AoapService$IncomingHandler;,
        Landroid/car/AoapService$Result;
    }
.end annotation


# static fields
.field public static final KEY_DEVICE:Ljava/lang/String; = "usb-device"

.field public static final KEY_RESULT:Ljava/lang/String; = "result"

.field public static final MSG_CAN_SWITCH_TO_AOAP:I = 0x3

.field public static final MSG_CAN_SWITCH_TO_AOAP_RESPONSE:I = 0x4

.field public static final MSG_NEW_DEVICE_ATTACHED:I = 0x1

.field public static final MSG_NEW_DEVICE_ATTACHED_RESPONSE:I = 0x2

.field public static final RESULT_DEVICE_NOT_SUPPORTED:I = 0x1

.field public static final RESULT_DO_NOT_SWITCH_TO_AOAP:I = 0x2

.field public static final RESULT_OK:I

.field private static final TAG:Ljava/lang/String;


# instance fields
.field private mBound:Z

.field private mMessenger:Landroid/os/Messenger;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 54
    const-class v0, Landroid/car/AoapService;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Landroid/car/AoapService;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 53
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    return-void
.end method

.method static synthetic access$000()Ljava/lang/String;
    .locals 1

    .line 53
    sget-object v0, Landroid/car/AoapService;->TAG:Ljava/lang/String;

    return-object v0
.end method


# virtual methods
.method public canSwitchToAoap(Landroid/hardware/usb/UsbDevice;)I
    .locals 1
    .param p1, "device"    # Landroid/hardware/usb/UsbDevice;

    .line 148
    const/4 v0, 0x0

    return v0
.end method

.method protected dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .locals 2
    .param p1, "fd"    # Ljava/io/FileDescriptor;
    .param p2, "writer"    # Ljava/io/PrintWriter;
    .param p3, "args"    # [Ljava/lang/String;

    .line 177
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Bound: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Landroid/car/AoapService;->mBound:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->write(Ljava/lang/String;)V

    .line 178
    return-void
.end method

.method public abstract isDeviceSupported(Landroid/hardware/usb/UsbDevice;)I
.end method

.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 2
    .param p1, "intent"    # Landroid/content/Intent;

    .line 162
    iget-boolean v0, p0, Landroid/car/AoapService;->mBound:Z

    if-eqz v0, :cond_0

    .line 163
    sget-object v0, Landroid/car/AoapService;->TAG:Ljava/lang/String;

    const-string v1, "Received onBind event when the service was already bound"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 165
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Landroid/car/AoapService;->mBound:Z

    .line 166
    iget-object v0, p0, Landroid/car/AoapService;->mMessenger:Landroid/os/Messenger;

    invoke-virtual {v0}, Landroid/os/Messenger;->getBinder()Landroid/os/IBinder;

    move-result-object v0

    return-object v0
.end method

.method public onCreate()V
    .locals 2

    .line 156
    invoke-super {p0}, Landroid/app/Service;->onCreate()V

    .line 157
    new-instance v0, Landroid/os/Messenger;

    new-instance v1, Landroid/car/AoapService$IncomingHandler;

    invoke-direct {v1, p0}, Landroid/car/AoapService$IncomingHandler;-><init>(Landroid/car/AoapService;)V

    invoke-direct {v0, v1}, Landroid/os/Messenger;-><init>(Landroid/os/Handler;)V

    iput-object v0, p0, Landroid/car/AoapService;->mMessenger:Landroid/os/Messenger;

    .line 158
    return-void
.end method

.method public onUnbind(Landroid/content/Intent;)Z
    .locals 1
    .param p1, "intent"    # Landroid/content/Intent;

    .line 171
    const/4 v0, 0x0

    iput-boolean v0, p0, Landroid/car/AoapService;->mBound:Z

    .line 172
    invoke-super {p0, p1}, Landroid/app/Service;->onUnbind(Landroid/content/Intent;)Z

    move-result v0

    return v0
.end method
