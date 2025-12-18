.class public final Landroid/car/hardware/cabin/CarCabinManager;
.super Landroid/car/CarManagerBase;
.source "CarCabinManager.java"


# annotations
.annotation runtime Landroid/annotation/SystemApi;
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/car/hardware/cabin/CarCabinManager$CarPropertyEventListenerToBase;,
        Landroid/car/hardware/cabin/CarCabinManager$CarCabinEventCallback;,
        Landroid/car/hardware/cabin/CarCabinManager$PropertyId;
    }
.end annotation

.annotation runtime Ljava/lang/Deprecated;
.end annotation


# static fields
.field private static final DBG:Z = true

.field public static final ID_DOOR_LOCK:I = 0x16200b02

.field public static final ID_DOOR_MOVE:I = 0x16400b01

.field public static final ID_DOOR_POS:I = 0x16400b00

.field public static final ID_MIRROR_FOLD:I = 0x11200b45

.field public static final ID_MIRROR_LOCK:I = 0x11200b44

.field public static final ID_MIRROR_Y_MOVE:I = 0x14400b43

.field public static final ID_MIRROR_Y_POS:I = 0x14400b42

.field public static final ID_MIRROR_Z_MOVE:I = 0x14400b41

.field public static final ID_MIRROR_Z_POS:I = 0x14400b40

.field public static final ID_SEAT_BACKREST_ANGLE_1_MOVE:I = 0x15400b88

.field public static final ID_SEAT_BACKREST_ANGLE_1_POS:I = 0x15400b87

.field public static final ID_SEAT_BACKREST_ANGLE_2_MOVE:I = 0x15400b8a

.field public static final ID_SEAT_BACKREST_ANGLE_2_POS:I = 0x15400b89

.field public static final ID_SEAT_BELT_BUCKLED:I = 0x15200b82

.field public static final ID_SEAT_BELT_HEIGHT_MOVE:I = 0x15400b84

.field public static final ID_SEAT_BELT_HEIGHT_POS:I = 0x15400b83

.field public static final ID_SEAT_DEPTH_MOVE:I = 0x15400b8e

.field public static final ID_SEAT_DEPTH_POS:I = 0x15400b8d

.field public static final ID_SEAT_FORE_AFT_MOVE:I = 0x15400b86

.field public static final ID_SEAT_FORE_AFT_POS:I = 0x15400b85

.field public static final ID_SEAT_HEADREST_ANGLE_MOVE:I = 0x15400b98

.field public static final ID_SEAT_HEADREST_ANGLE_POS:I = 0x15400b97

.field public static final ID_SEAT_HEADREST_FORE_AFT_MOVE:I = 0x15400b9a

.field public static final ID_SEAT_HEADREST_FORE_AFT_POS:I = 0x15400b99

.field public static final ID_SEAT_HEADREST_HEIGHT_MOVE:I = 0x15400b96

.field public static final ID_SEAT_HEADREST_HEIGHT_POS:I = 0x15400b95

.field public static final ID_SEAT_HEIGHT_MOVE:I = 0x15400b8c

.field public static final ID_SEAT_HEIGHT_POS:I = 0x15400b8b

.field public static final ID_SEAT_LUMBAR_FORE_AFT_MOVE:I = 0x15400b92

.field public static final ID_SEAT_LUMBAR_FORE_AFT_POS:I = 0x15400b91

.field public static final ID_SEAT_LUMBAR_SIDE_SUPPORT_MOVE:I = 0x15400b94

.field public static final ID_SEAT_LUMBAR_SIDE_SUPPORT_POS:I = 0x15400b93

.field public static final ID_SEAT_MEMORY_SELECT:I = 0x15400b80

.field public static final ID_SEAT_MEMORY_SET:I = 0x15400b81

.field public static final ID_SEAT_TILT_MOVE:I = 0x15400b90

.field public static final ID_SEAT_TILT_POS:I = 0x15400b8f

.field public static final ID_WINDOW_LOCK:I = 0x13400bc4

.field public static final ID_WINDOW_MOVE:I = 0x13400bc1

.field public static final ID_WINDOW_POS:I = 0x13400bc0

.field public static final ID_WINDOW_VENT_MOVE:I = 0x3004

.field public static final ID_WINDOW_VENT_POS:I = 0x3003

.field public static final ID_YFVE_MSG_StackMessagen10_data:I = 0x6146

.field public static final ID_YFVE_MSG_StackMessagen1_data:I = 0x613b

.field public static final ID_YFVE_MSG_StackMessagen2_data:I = 0x613c

.field public static final ID_YFVE_MSG_StackMessagen3_data:I = 0x613d

.field public static final ID_YFVE_MSG_StackMessagen4_data:I = 0x6140

.field public static final ID_YFVE_MSG_StackMessagen5_data:I = 0x6141

.field public static final ID_YFVE_MSG_StackMessagen6_data:I = 0x6142

.field public static final ID_YFVE_MSG_StackMessagen7_data:I = 0x6143

.field public static final ID_YFVE_MSG_StackMessagen8_data:I = 0x6144

.field public static final ID_YFVE_MSG_StackMessagen9_data:I = 0x6145

.field public static final ID_YFVE_MSG_WRNCSD_DATA0:I = 0x6131

.field public static final ID_YFVE_MSG_WRNCSD_DATA1:I = 0x6132

.field public static final ID_YFVE_MSG_WRNCSD_DATA10:I = 0x6147

.field public static final ID_YFVE_MSG_WRNCSD_DATA11:I = 0x6148

.field public static final ID_YFVE_MSG_WRNCSD_DATA12:I = 0x6149

.field public static final ID_YFVE_MSG_WRNCSD_DATA13:I = 0x614a

.field public static final ID_YFVE_MSG_WRNCSD_DATA14:I = 0x614b

.field public static final ID_YFVE_MSG_WRNCSD_DATA15:I = 0x614c

.field public static final ID_YFVE_MSG_WRNCSD_DATA16:I = 0x614d

.field public static final ID_YFVE_MSG_WRNCSD_DATA17:I = 0x614e

.field public static final ID_YFVE_MSG_WRNCSD_DATA18:I = 0x614f

.field public static final ID_YFVE_MSG_WRNCSD_DATA19:I = 0x6150

.field public static final ID_YFVE_MSG_WRNCSD_DATA2:I = 0x6133

.field public static final ID_YFVE_MSG_WRNCSD_DATA20:I = 0x6151

.field public static final ID_YFVE_MSG_WRNCSD_DATA21:I = 0x6152

.field public static final ID_YFVE_MSG_WRNCSD_DATA22:I = 0x6153

.field public static final ID_YFVE_MSG_WRNCSD_DATA23:I = 0x6154

.field public static final ID_YFVE_MSG_WRNCSD_DATA24:I = 0x6155

.field public static final ID_YFVE_MSG_WRNCSD_DATA25:I = 0x6156

.field public static final ID_YFVE_MSG_WRNCSD_DATA26:I = 0x6157

.field public static final ID_YFVE_MSG_WRNCSD_DATA27:I = 0x6158

.field public static final ID_YFVE_MSG_WRNCSD_DATA3:I = 0x6134

.field public static final ID_YFVE_MSG_WRNCSD_DATA4:I = 0x6135

.field public static final ID_YFVE_MSG_WRNCSD_DATA5:I = 0x6136

.field public static final ID_YFVE_MSG_WRNCSD_DATA6:I = 0x6137

.field public static final ID_YFVE_MSG_WRNCSD_DATA7:I = 0x6138

.field public static final ID_YFVE_MSG_WRNCSD_DATA8:I = 0x6139

.field public static final ID_YFVE_MSG_WRNCSD_DATA9:I = 0x613a

.field private static final TAG:Ljava/lang/String; = "CarCabinManager"


# instance fields
.field private final mCabinPropertyIds:Landroid/util/ArraySet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArraySet<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final mCallbacks:Landroid/util/ArraySet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArraySet<",
            "Landroid/car/hardware/cabin/CarCabinManager$CarCabinEventCallback;",
            ">;"
        }
    .end annotation
.end field

.field private final mCarPropertyMgr:Landroid/car/hardware/property/CarPropertyManagerBase;

.field private mListenerToBase:Landroid/car/hardware/cabin/CarCabinManager$CarPropertyEventListenerToBase;

.field private final mLock:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Landroid/car/Car;Landroid/os/IBinder;Landroid/content/Context;Landroid/os/Handler;)V
    .locals 5
    .param p1, "car"    # Landroid/car/Car;
    .param p2, "service"    # Landroid/os/IBinder;
    .param p3, "context"    # Landroid/content/Context;
    .param p4, "handler"    # Landroid/os/Handler;

    .line 613
    invoke-direct {p0, p1}, Landroid/car/CarManagerBase;-><init>(Landroid/car/Car;)V

    .line 69
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Landroid/car/hardware/cabin/CarCabinManager;->mLock:Ljava/lang/Object;

    .line 75
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    iput-object v0, p0, Landroid/car/hardware/cabin/CarCabinManager;->mCallbacks:Landroid/util/ArraySet;

    .line 78
    const/4 v0, 0x0

    iput-object v0, p0, Landroid/car/hardware/cabin/CarCabinManager;->mListenerToBase:Landroid/car/hardware/cabin/CarCabinManager$CarPropertyEventListenerToBase;

    .line 465
    new-instance v0, Landroid/util/ArraySet;

    const/16 v1, 0x43

    new-array v1, v1, [Ljava/lang/Integer;

    .line 466
    const v2, 0x16400b00

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    .line 467
    const v2, 0x16400b01

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x1

    aput-object v2, v1, v3

    .line 468
    const v2, 0x16200b02

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v4, 0x2

    aput-object v2, v1, v4

    .line 469
    const v2, 0x14400b40

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v4, 0x3

    aput-object v2, v1, v4

    .line 470
    const v2, 0x14400b41

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v4, 0x4

    aput-object v2, v1, v4

    .line 471
    const v2, 0x14400b42

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v4, 0x5

    aput-object v2, v1, v4

    .line 472
    const v2, 0x14400b43

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v4, 0x6

    aput-object v2, v1, v4

    .line 473
    const v2, 0x11200b44

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v4, 0x7

    aput-object v2, v1, v4

    .line 474
    const v2, 0x11200b45

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/16 v4, 0x8

    aput-object v2, v1, v4

    .line 475
    const v2, 0x15400b80

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/16 v4, 0x9

    aput-object v2, v1, v4

    .line 476
    const v2, 0x15400b81

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/16 v4, 0xa

    aput-object v2, v1, v4

    .line 477
    const v2, 0x15200b82

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/16 v4, 0xb

    aput-object v2, v1, v4

    .line 478
    const v2, 0x15400b83

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/16 v4, 0xc

    aput-object v2, v1, v4

    .line 479
    const v2, 0x15400b84

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/16 v4, 0xd

    aput-object v2, v1, v4

    .line 480
    const v2, 0x15400b85

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/16 v4, 0xe

    aput-object v2, v1, v4

    .line 481
    const v2, 0x15400b86

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/16 v4, 0xf

    aput-object v2, v1, v4

    .line 482
    const v2, 0x15400b87

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/16 v4, 0x10

    aput-object v2, v1, v4

    .line 483
    const v2, 0x15400b88

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/16 v4, 0x11

    aput-object v2, v1, v4

    .line 484
    const v2, 0x15400b89

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/16 v4, 0x12

    aput-object v2, v1, v4

    .line 485
    const v2, 0x15400b8a

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/16 v4, 0x13

    aput-object v2, v1, v4

    .line 486
    const v2, 0x15400b8b

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/16 v4, 0x14

    aput-object v2, v1, v4

    .line 487
    const v2, 0x15400b8c    # 3.87832E-26f

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/16 v4, 0x15

    aput-object v2, v1, v4

    .line 488
    const v2, 0x15400b8d

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/16 v4, 0x16

    aput-object v2, v1, v4

    .line 489
    const v2, 0x15400b8e

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/16 v4, 0x17

    aput-object v2, v1, v4

    .line 490
    const v2, 0x15400b8f

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/16 v4, 0x18

    aput-object v2, v1, v4

    .line 491
    const v2, 0x15400b90

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/16 v4, 0x19

    aput-object v2, v1, v4

    .line 492
    const v2, 0x15400b91

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/16 v4, 0x1a

    aput-object v2, v1, v4

    .line 493
    const v2, 0x15400b92

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/16 v4, 0x1b

    aput-object v2, v1, v4

    .line 494
    const v2, 0x15400b93

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/16 v4, 0x1c

    aput-object v2, v1, v4

    .line 495
    const v2, 0x15400b94

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/16 v4, 0x1d

    aput-object v2, v1, v4

    .line 496
    const v2, 0x15400b95

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/16 v4, 0x1e

    aput-object v2, v1, v4

    .line 497
    const v2, 0x15400b96

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/16 v4, 0x1f

    aput-object v2, v1, v4

    .line 498
    const v2, 0x15400b97

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/16 v4, 0x20

    aput-object v2, v1, v4

    .line 499
    const v2, 0x15400b98

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/16 v4, 0x21

    aput-object v2, v1, v4

    .line 500
    const v2, 0x15400b99

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/16 v4, 0x22

    aput-object v2, v1, v4

    .line 501
    const v2, 0x15400b9a

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/16 v4, 0x23

    aput-object v2, v1, v4

    .line 502
    const v2, 0x13400bc0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/16 v4, 0x24

    aput-object v2, v1, v4

    .line 503
    const v2, 0x13400bc1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/16 v4, 0x25

    aput-object v2, v1, v4

    .line 504
    const/16 v2, 0x3003

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/16 v4, 0x26

    aput-object v2, v1, v4

    .line 505
    const/16 v2, 0x3004

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/16 v4, 0x27

    aput-object v2, v1, v4

    .line 506
    const v2, 0x13400bc4

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/16 v4, 0x28

    aput-object v2, v1, v4

    .line 510
    const/16 v2, 0x6131

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/16 v4, 0x29

    aput-object v2, v1, v4

    .line 511
    const/16 v2, 0x6132

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/16 v4, 0x2a

    aput-object v2, v1, v4

    .line 512
    const/16 v2, 0x6133

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/16 v4, 0x2b

    aput-object v2, v1, v4

    .line 513
    const/16 v2, 0x6134

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/16 v4, 0x2c

    aput-object v2, v1, v4

    .line 514
    const/16 v2, 0x6135

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/16 v4, 0x2d

    aput-object v2, v1, v4

    .line 515
    const/16 v2, 0x6136

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/16 v4, 0x2e

    aput-object v2, v1, v4

    .line 516
    const/16 v2, 0x6137

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/16 v4, 0x2f

    aput-object v2, v1, v4

    .line 517
    const/16 v2, 0x6138

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/16 v4, 0x30

    aput-object v2, v1, v4

    .line 518
    const/16 v2, 0x6139

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/16 v4, 0x31

    aput-object v2, v1, v4

    .line 519
    const/16 v2, 0x613a

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/16 v4, 0x32

    aput-object v2, v1, v4

    .line 520
    const/16 v2, 0x6147

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/16 v4, 0x33

    aput-object v2, v1, v4

    .line 521
    const/16 v2, 0x6148

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/16 v4, 0x34

    aput-object v2, v1, v4

    .line 522
    const/16 v2, 0x6149

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/16 v4, 0x35

    aput-object v2, v1, v4

    .line 523
    const/16 v2, 0x614a

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/16 v4, 0x36

    aput-object v2, v1, v4

    .line 524
    const/16 v2, 0x614b

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/16 v4, 0x37

    aput-object v2, v1, v4

    .line 525
    const/16 v2, 0x614c

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/16 v4, 0x38

    aput-object v2, v1, v4

    .line 526
    const/16 v2, 0x613b

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/16 v4, 0x39

    aput-object v2, v1, v4

    .line 527
    const/16 v2, 0x613c

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/16 v4, 0x3a

    aput-object v2, v1, v4

    .line 528
    const/16 v2, 0x613d

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/16 v4, 0x3b

    aput-object v2, v1, v4

    .line 529
    const/16 v2, 0x6140

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/16 v4, 0x3c

    aput-object v2, v1, v4

    .line 530
    const/16 v2, 0x6141

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/16 v4, 0x3d

    aput-object v2, v1, v4

    .line 531
    const/16 v2, 0x6142

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/16 v4, 0x3e

    aput-object v2, v1, v4

    .line 532
    const/16 v2, 0x6143

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/16 v4, 0x3f

    aput-object v2, v1, v4

    .line 533
    const/16 v2, 0x6144

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/16 v4, 0x40

    aput-object v2, v1, v4

    .line 534
    const/16 v2, 0x6145

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/16 v4, 0x41

    aput-object v2, v1, v4

    .line 535
    const/16 v2, 0x6146

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/16 v4, 0x42

    aput-object v2, v1, v4

    .line 465
    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/util/ArraySet;-><init>(Ljava/util/Collection;)V

    iput-object v0, p0, Landroid/car/hardware/cabin/CarCabinManager;->mCabinPropertyIds:Landroid/util/ArraySet;

    .line 614
    new-instance v0, Landroid/car/hardware/property/CarPropertyManagerBase;

    const-string v1, "CarCabinManager"

    invoke-direct {v0, p2, p4, v3, v1}, Landroid/car/hardware/property/CarPropertyManagerBase;-><init>(Landroid/os/IBinder;Landroid/os/Handler;ZLjava/lang/String;)V

    iput-object v0, p0, Landroid/car/hardware/cabin/CarCabinManager;->mCarPropertyMgr:Landroid/car/hardware/property/CarPropertyManagerBase;

    .line 615
    return-void
.end method

.method static synthetic access$000(Landroid/car/hardware/cabin/CarCabinManager;Landroid/car/hardware/CarPropertyValue;)V
    .locals 0
    .param p0, "x0"    # Landroid/car/hardware/cabin/CarCabinManager;
    .param p1, "x1"    # Landroid/car/hardware/CarPropertyValue;

    .line 66
    invoke-direct {p0, p1}, Landroid/car/hardware/cabin/CarCabinManager;->handleOnChangeEvent(Landroid/car/hardware/CarPropertyValue;)V

    return-void
.end method

.method static synthetic access$100(Landroid/car/hardware/cabin/CarCabinManager;II)V
    .locals 0
    .param p0, "x0"    # Landroid/car/hardware/cabin/CarCabinManager;
    .param p1, "x1"    # I
    .param p2, "x2"    # I

    .line 66
    invoke-direct {p0, p1, p2}, Landroid/car/hardware/cabin/CarCabinManager;->handleOnErrorEvent(II)V

    return-void
.end method

.method private handleOnChangeEvent(Landroid/car/hardware/CarPropertyValue;)V
    .locals 3
    .param p1, "value"    # Landroid/car/hardware/CarPropertyValue;

    .line 583
    iget-object v0, p0, Landroid/car/hardware/cabin/CarCabinManager;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 584
    :try_start_0
    new-instance v1, Landroid/util/ArraySet;

    iget-object v2, p0, Landroid/car/hardware/cabin/CarCabinManager;->mCallbacks:Landroid/util/ArraySet;

    invoke-direct {v1, v2}, Landroid/util/ArraySet;-><init>(Landroid/util/ArraySet;)V

    .line 585
    .local v1, "callbacks":Ljava/util/Collection;, "Ljava/util/Collection<Landroid/car/hardware/cabin/CarCabinManager$CarCabinEventCallback;>;"
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 586
    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/car/hardware/cabin/CarCabinManager$CarCabinEventCallback;

    .line 587
    .local v2, "l":Landroid/car/hardware/cabin/CarCabinManager$CarCabinEventCallback;
    invoke-interface {v2, p1}, Landroid/car/hardware/cabin/CarCabinManager$CarCabinEventCallback;->onChangeEvent(Landroid/car/hardware/CarPropertyValue;)V

    .line 588
    .end local v2    # "l":Landroid/car/hardware/cabin/CarCabinManager$CarCabinEventCallback;
    goto :goto_0

    .line 589
    :cond_0
    return-void

    .line 585
    .end local v1    # "callbacks":Ljava/util/Collection;, "Ljava/util/Collection<Landroid/car/hardware/cabin/CarCabinManager$CarCabinEventCallback;>;"
    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method private handleOnErrorEvent(II)V
    .locals 3
    .param p1, "propertyId"    # I
    .param p2, "zone"    # I

    .line 593
    iget-object v0, p0, Landroid/car/hardware/cabin/CarCabinManager;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 594
    :try_start_0
    new-instance v1, Landroid/util/ArraySet;

    iget-object v2, p0, Landroid/car/hardware/cabin/CarCabinManager;->mCallbacks:Landroid/util/ArraySet;

    invoke-direct {v1, v2}, Landroid/util/ArraySet;-><init>(Landroid/util/ArraySet;)V

    .line 595
    .local v1, "listeners":Ljava/util/Collection;, "Ljava/util/Collection<Landroid/car/hardware/cabin/CarCabinManager$CarCabinEventCallback;>;"
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 596
    invoke-interface {v1}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 597
    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/car/hardware/cabin/CarCabinManager$CarCabinEventCallback;

    .line 598
    .local v2, "l":Landroid/car/hardware/cabin/CarCabinManager$CarCabinEventCallback;
    invoke-interface {v2, p1, p2}, Landroid/car/hardware/cabin/CarCabinManager$CarCabinEventCallback;->onErrorEvent(II)V

    .line 599
    .end local v2    # "l":Landroid/car/hardware/cabin/CarCabinManager$CarCabinEventCallback;
    goto :goto_0

    .line 601
    :cond_0
    return-void

    .line 595
    .end local v1    # "listeners":Ljava/util/Collection;, "Ljava/util/Collection<Landroid/car/hardware/cabin/CarCabinManager$CarCabinEventCallback;>;"
    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method public static isZonedProperty(I)Z
    .locals 1
    .param p0, "propertyId"    # I

    .line 623
    const/4 v0, 0x1

    return v0
.end method


# virtual methods
.method public getBooleanProperty(II)Z
    .locals 1
    .param p1, "propertyId"    # I
    .param p2, "area"    # I

    .line 675
    iget-object v0, p0, Landroid/car/hardware/cabin/CarCabinManager;->mCarPropertyMgr:Landroid/car/hardware/property/CarPropertyManagerBase;

    invoke-virtual {v0, p1, p2}, Landroid/car/hardware/property/CarPropertyManagerBase;->getBooleanProperty(II)Z

    move-result v0

    return v0
.end method

.method public getFloatProperty(II)F
    .locals 1
    .param p1, "propertyId"    # I
    .param p2, "area"    # I

    .line 685
    iget-object v0, p0, Landroid/car/hardware/cabin/CarCabinManager;->mCarPropertyMgr:Landroid/car/hardware/property/CarPropertyManagerBase;

    invoke-virtual {v0, p1, p2}, Landroid/car/hardware/property/CarPropertyManagerBase;->getFloatProperty(II)F

    move-result v0

    return v0
.end method

.method public getIntProperty(II)I
    .locals 1
    .param p1, "propertyId"    # I
    .param p2, "area"    # I

    .line 695
    iget-object v0, p0, Landroid/car/hardware/cabin/CarCabinManager;->mCarPropertyMgr:Landroid/car/hardware/property/CarPropertyManagerBase;

    invoke-virtual {v0, p1, p2}, Landroid/car/hardware/property/CarPropertyManagerBase;->getIntProperty(II)I

    move-result v0

    return v0
.end method

.method public getPropertyList()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/car/hardware/CarPropertyConfig;",
            ">;"
        }
    .end annotation

    .line 665
    iget-object v0, p0, Landroid/car/hardware/cabin/CarCabinManager;->mCarPropertyMgr:Landroid/car/hardware/property/CarPropertyManagerBase;

    invoke-virtual {v0}, Landroid/car/hardware/property/CarPropertyManagerBase;->getPropertyList()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public onCarDisconnected()V
    .locals 2

    .line 737
    iget-object v0, p0, Landroid/car/hardware/cabin/CarCabinManager;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 738
    :try_start_0
    iget-object v1, p0, Landroid/car/hardware/cabin/CarCabinManager;->mCallbacks:Landroid/util/ArraySet;

    invoke-virtual {v1}, Landroid/util/ArraySet;->clear()V

    .line 739
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 740
    iget-object v0, p0, Landroid/car/hardware/cabin/CarCabinManager;->mCarPropertyMgr:Landroid/car/hardware/property/CarPropertyManagerBase;

    invoke-virtual {v0}, Landroid/car/hardware/property/CarPropertyManagerBase;->onCarDisconnected()V

    .line 741
    return-void

    .line 739
    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method public registerCallback(Landroid/car/hardware/cabin/CarCabinManager$CarCabinEventCallback;)V
    .locals 3
    .param p1, "callback"    # Landroid/car/hardware/cabin/CarCabinManager$CarCabinEventCallback;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/car/CarNotConnectedException;
        }
    .end annotation

    .line 633
    iget-object v0, p0, Landroid/car/hardware/cabin/CarCabinManager;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 634
    :try_start_0
    iget-object v1, p0, Landroid/car/hardware/cabin/CarCabinManager;->mCallbacks:Landroid/util/ArraySet;

    invoke-virtual {v1}, Landroid/util/ArraySet;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 635
    new-instance v1, Landroid/car/hardware/cabin/CarCabinManager$CarPropertyEventListenerToBase;

    invoke-direct {v1, p0}, Landroid/car/hardware/cabin/CarCabinManager$CarPropertyEventListenerToBase;-><init>(Landroid/car/hardware/cabin/CarCabinManager;)V

    iput-object v1, p0, Landroid/car/hardware/cabin/CarCabinManager;->mListenerToBase:Landroid/car/hardware/cabin/CarCabinManager$CarPropertyEventListenerToBase;

    .line 636
    iget-object v2, p0, Landroid/car/hardware/cabin/CarCabinManager;->mCarPropertyMgr:Landroid/car/hardware/property/CarPropertyManagerBase;

    invoke-virtual {v2, v1}, Landroid/car/hardware/property/CarPropertyManagerBase;->registerCallback(Landroid/car/hardware/property/CarPropertyManagerBase$CarPropertyEventCallback;)V

    .line 638
    :cond_0
    iget-object v1, p0, Landroid/car/hardware/cabin/CarCabinManager;->mCallbacks:Landroid/util/ArraySet;

    invoke-virtual {v1, p1}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 639
    monitor-exit v0

    .line 640
    return-void

    .line 639
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public setBooleanProperty(IIZ)V
    .locals 2
    .param p1, "propertyId"    # I
    .param p2, "area"    # I
    .param p3, "val"    # Z

    .line 705
    iget-object v0, p0, Landroid/car/hardware/cabin/CarCabinManager;->mCabinPropertyIds:Landroid/util/ArraySet;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/util/ArraySet;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 706
    iget-object v0, p0, Landroid/car/hardware/cabin/CarCabinManager;->mCarPropertyMgr:Landroid/car/hardware/property/CarPropertyManagerBase;

    invoke-virtual {v0, p1, p2, p3}, Landroid/car/hardware/property/CarPropertyManagerBase;->setBooleanProperty(IIZ)V

    .line 708
    :cond_0
    return-void
.end method

.method public setFloatProperty(IIF)V
    .locals 2
    .param p1, "propertyId"    # I
    .param p2, "area"    # I
    .param p3, "val"    # F

    .line 717
    iget-object v0, p0, Landroid/car/hardware/cabin/CarCabinManager;->mCabinPropertyIds:Landroid/util/ArraySet;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/util/ArraySet;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 718
    iget-object v0, p0, Landroid/car/hardware/cabin/CarCabinManager;->mCarPropertyMgr:Landroid/car/hardware/property/CarPropertyManagerBase;

    invoke-virtual {v0, p1, p2, p3}, Landroid/car/hardware/property/CarPropertyManagerBase;->setFloatProperty(IIF)V

    .line 720
    :cond_0
    return-void
.end method

.method public setIntProperty(III)V
    .locals 2
    .param p1, "propertyId"    # I
    .param p2, "area"    # I
    .param p3, "val"    # I

    .line 729
    iget-object v0, p0, Landroid/car/hardware/cabin/CarCabinManager;->mCabinPropertyIds:Landroid/util/ArraySet;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/util/ArraySet;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 730
    iget-object v0, p0, Landroid/car/hardware/cabin/CarCabinManager;->mCarPropertyMgr:Landroid/car/hardware/property/CarPropertyManagerBase;

    invoke-virtual {v0, p1, p2, p3}, Landroid/car/hardware/property/CarPropertyManagerBase;->setIntProperty(III)V

    .line 732
    :cond_0
    return-void
.end method

.method public unregisterCallback(Landroid/car/hardware/cabin/CarCabinManager$CarCabinEventCallback;)V
    .locals 2
    .param p1, "callback"    # Landroid/car/hardware/cabin/CarCabinManager$CarCabinEventCallback;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/car/CarNotConnectedException;
        }
    .end annotation

    .line 649
    iget-object v0, p0, Landroid/car/hardware/cabin/CarCabinManager;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 650
    :try_start_0
    iget-object v1, p0, Landroid/car/hardware/cabin/CarCabinManager;->mCallbacks:Landroid/util/ArraySet;

    invoke-virtual {v1, p1}, Landroid/util/ArraySet;->remove(Ljava/lang/Object;)Z

    .line 651
    iget-object v1, p0, Landroid/car/hardware/cabin/CarCabinManager;->mCallbacks:Landroid/util/ArraySet;

    invoke-virtual {v1}, Landroid/util/ArraySet;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 652
    iget-object v1, p0, Landroid/car/hardware/cabin/CarCabinManager;->mCarPropertyMgr:Landroid/car/hardware/property/CarPropertyManagerBase;

    invoke-virtual {v1}, Landroid/car/hardware/property/CarPropertyManagerBase;->unregisterCallback()V

    .line 653
    const/4 v1, 0x0

    iput-object v1, p0, Landroid/car/hardware/cabin/CarCabinManager;->mListenerToBase:Landroid/car/hardware/cabin/CarCabinManager$CarPropertyEventListenerToBase;

    .line 655
    :cond_0
    monitor-exit v0

    .line 656
    return-void

    .line 655
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method
