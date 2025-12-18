.class public final Lcom/android/car/internal/PropertyPermissionMapping;
.super Ljava/lang/Object;
.source "PropertyPermissionMapping.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/car/internal/PropertyPermissionMapping$Permission;
    }
.end annotation


# static fields
.field private static final VENDOR_MASK:I = 0x20000000

.field private static final VENDOR_PERMISION:Lcom/android/car/internal/PropertyPermissionMapping$Permission;


# instance fields
.field private final mPermissions:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Lcom/android/car/internal/PropertyPermissionMapping$Permission;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 29
    nop

    .line 30
    const-string v0, "android.car.permission.CAR_VENDOR_EXTENSION"

    invoke-static {v0}, Lcom/android/car/internal/PropertyPermissionMapping$Permission;->of(Ljava/lang/String;)Lcom/android/car/internal/PropertyPermissionMapping$Permission;

    move-result-object v0

    sput-object v0, Lcom/android/car/internal/PropertyPermissionMapping;->VENDOR_PERMISION:Lcom/android/car/internal/PropertyPermissionMapping$Permission;

    .line 29
    return-void
.end method

.method public constructor <init>()V
    .locals 24

    .line 34
    move-object/from16 v0, p0

    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    .line 32
    new-instance v1, Landroid/util/SparseArray;

    invoke-direct {v1}, Landroid/util/SparseArray;-><init>()V

    iput-object v1, v0, Lcom/android/car/internal/PropertyPermissionMapping;->mPermissions:Landroid/util/SparseArray;

    .line 37
    const/4 v1, 0x3

    new-array v2, v1, [Ljava/lang/Integer;

    .line 38
    const v3, 0x16400b00

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v2, v4

    .line 39
    const v3, 0x16400b01

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v5, 0x1

    aput-object v3, v2, v5

    .line 40
    const v3, 0x16200b02

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v6, 0x2

    aput-object v3, v2, v6

    .line 37
    const-string v3, "android.car.permission.CONTROL_CAR_DOORS"

    invoke-direct {v0, v3, v2}, Lcom/android/car/internal/PropertyPermissionMapping;->map(Ljava/lang/String;[Ljava/lang/Integer;)V

    .line 41
    const/4 v2, 0x6

    new-array v3, v2, [Ljava/lang/Integer;

    .line 42
    const v7, 0x14400b40

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v3, v4

    .line 43
    const v7, 0x14400b41

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v3, v5

    .line 44
    const v7, 0x14400b42

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v3, v6

    .line 45
    const v7, 0x14400b43

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v3, v1

    .line 46
    const v7, 0x11200b44

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    const/4 v8, 0x4

    aput-object v7, v3, v8

    .line 47
    const v7, 0x11200b45

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    const/4 v9, 0x5

    aput-object v7, v3, v9

    .line 41
    const-string v7, "android.car.permission.CONTROL_CAR_MIRRORS"

    invoke-direct {v0, v7, v3}, Lcom/android/car/internal/PropertyPermissionMapping;->map(Ljava/lang/String;[Ljava/lang/Integer;)V

    .line 48
    const/16 v3, 0x1b

    new-array v3, v3, [Ljava/lang/Integer;

    .line 49
    const v7, 0x15400b80

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v3, v4

    .line 50
    const v7, 0x15400b81

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v3, v5

    .line 51
    const v7, 0x15200b82

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v3, v6

    .line 52
    const v7, 0x15400b83

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v3, v1

    .line 53
    const v7, 0x15400b84

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v3, v8

    .line 54
    const v7, 0x15400b85

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v3, v9

    .line 55
    const v7, 0x15400b86

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v3, v2

    .line 56
    const v7, 0x15400b87

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    const/4 v10, 0x7

    aput-object v7, v3, v10

    .line 57
    const v7, 0x15400b88

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    const/16 v11, 0x8

    aput-object v7, v3, v11

    .line 58
    const v7, 0x15400b89

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    const/16 v12, 0x9

    aput-object v7, v3, v12

    .line 59
    const v7, 0x15400b8a

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    const/16 v13, 0xa

    aput-object v7, v3, v13

    .line 60
    const v7, 0x15400b8b

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    const/16 v14, 0xb

    aput-object v7, v3, v14

    .line 61
    const v7, 0x15400b8c    # 3.87832E-26f

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    const/16 v15, 0xc

    aput-object v7, v3, v15

    .line 62
    const v7, 0x15400b8d

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    const/16 v16, 0xd

    aput-object v7, v3, v16

    .line 63
    const v7, 0x15400b8e

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    const/16 v17, 0xe

    aput-object v7, v3, v17

    .line 64
    const v7, 0x15400b8f

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    const/16 v18, 0xf

    aput-object v7, v3, v18

    .line 65
    const v7, 0x15400b90

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    const/16 v19, 0x10

    aput-object v7, v3, v19

    .line 66
    const v7, 0x15400b91

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    const/16 v20, 0x11

    aput-object v7, v3, v20

    .line 67
    const v7, 0x15400b92

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    const/16 v21, 0x12

    aput-object v7, v3, v21

    .line 68
    const v7, 0x15400b93

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    const/16 v22, 0x13

    aput-object v7, v3, v22

    .line 69
    const v7, 0x15400b94

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    const/16 v15, 0x14

    aput-object v7, v3, v15

    .line 70
    const v7, 0x11400b95

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    const/16 v23, 0x15

    aput-object v7, v3, v23

    .line 71
    const v7, 0x15400b96

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    const/16 v23, 0x16

    aput-object v7, v3, v23

    .line 72
    const v7, 0x15400b97

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    const/16 v23, 0x17

    aput-object v7, v3, v23

    .line 73
    const v7, 0x15400b98

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    const/16 v23, 0x18

    aput-object v7, v3, v23

    .line 74
    const v7, 0x15400b99

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    const/16 v23, 0x19

    aput-object v7, v3, v23

    .line 75
    const v7, 0x15400b9a

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    const/16 v23, 0x1a

    aput-object v7, v3, v23

    .line 48
    const-string v7, "android.car.permission.CONTROL_CAR_SEATS"

    invoke-direct {v0, v7, v3}, Lcom/android/car/internal/PropertyPermissionMapping;->map(Ljava/lang/String;[Ljava/lang/Integer;)V

    .line 76
    new-array v3, v1, [Ljava/lang/Integer;

    .line 77
    const v7, 0x13400bc0

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v3, v4

    .line 78
    const v7, 0x13400bc1

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v3, v5

    .line 79
    const v7, 0x13200bc4

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v3, v6

    .line 76
    const-string v7, "android.car.permission.CONTROL_CAR_WINDOWS"

    invoke-direct {v0, v7, v3}, Lcom/android/car/internal/PropertyPermissionMapping;->map(Ljava/lang/String;[Ljava/lang/Integer;)V

    .line 81
    new-array v3, v15, [Ljava/lang/Integer;

    .line 82
    const v7, 0x15400500

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v3, v4

    .line 83
    const v7, 0x15400501

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v3, v5

    .line 84
    const v7, 0x15600502

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v3, v6

    .line 85
    const v7, 0x15600503

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v3, v1

    .line 86
    const v7, 0x13200504

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v3, v8

    .line 87
    const v7, 0x15200505

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v3, v9

    .line 88
    const v7, 0x15200506

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v3, v2

    .line 89
    const v7, 0x15200507

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v3, v10

    .line 90
    const v7, 0x15200508

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v3, v11

    .line 91
    const v7, 0x15200509

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v3, v12

    .line 92
    const v7, 0x1520050a

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v3, v13

    .line 93
    const v7, 0x1540050b

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v3, v14

    .line 94
    const v7, 0x1440050c

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    const/16 v14, 0xc

    aput-object v7, v3, v14

    .line 95
    const v7, 0x1140050d

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v3, v16

    .line 96
    const v7, 0x1140050e

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v3, v17

    .line 97
    const v7, 0x1540050f

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v3, v18

    .line 98
    const v7, 0x15200510

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v3, v19

    .line 99
    const v7, 0x15410511

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v3, v20

    .line 100
    const v7, 0x15200512

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v3, v21

    .line 101
    const v7, 0x15400513

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v3, v22

    .line 81
    const-string v7, "android.car.permission.CONTROL_CAR_CLIMATE"

    invoke-direct {v0, v7, v3}, Lcom/android/car/internal/PropertyPermissionMapping;->map(Ljava/lang/String;[Ljava/lang/Integer;)V

    .line 104
    new-array v3, v5, [Ljava/lang/Integer;

    const v7, 0x11100100

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v3, v4

    const-string v7, "android.car.permission.CAR_IDENTIFICATION"

    invoke-direct {v0, v7, v3}, Lcom/android/car/internal/PropertyPermissionMapping;->map(Ljava/lang/String;[Ljava/lang/Integer;)V

    .line 105
    new-array v3, v13, [Ljava/lang/Integer;

    .line 106
    const v7, 0x11100101

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v3, v4

    .line 107
    const v7, 0x11100102

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v3, v5

    .line 108
    const v7, 0x11400103

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v3, v6

    .line 109
    const v7, 0x11600104

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v3, v1

    .line 110
    const v7, 0x11410105

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v3, v8

    .line 111
    const v7, 0x11600106

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v3, v9

    .line 112
    const v7, 0x11410107

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v3, v2

    .line 113
    const v2, 0x11400108

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v3, v10

    .line 114
    const v2, 0x11400109

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v3, v11

    .line 115
    const v2, 0x1540010a

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v3, v12

    .line 105
    const-string v2, "android.car.permission.CAR_INFO"

    invoke-direct {v0, v2, v3}, Lcom/android/car/internal/PropertyPermissionMapping;->map(Ljava/lang/String;[Ljava/lang/Integer;)V

    .line 118
    new-array v2, v5, [Ljava/lang/Integer;

    const v3, 0x11600204

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v4

    const-string v3, "android.car.permission.CAR_MILEAGE"

    invoke-direct {v0, v3, v2}, Lcom/android/car/internal/PropertyPermissionMapping;->map(Ljava/lang/String;[Ljava/lang/Integer;)V

    .line 119
    new-array v2, v1, [Ljava/lang/Integer;

    .line 120
    const v3, 0x11600207

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v4

    .line 121
    const v3, 0x11600208

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v5

    .line 122
    const v3, 0x11510306

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v6

    .line 119
    const-string v3, "android.car.permission.CAR_SPEED"

    invoke-direct {v0, v3, v2}, Lcom/android/car/internal/PropertyPermissionMapping;->map(Ljava/lang/String;[Ljava/lang/Integer;)V

    .line 123
    new-array v2, v8, [Ljava/lang/Integer;

    .line 124
    const v3, 0x11600301

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v4

    .line 125
    const v3, 0x11400303

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v5

    .line 126
    const v3, 0x11600304

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v6

    .line 127
    const v3, 0x11600305

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v1

    .line 123
    const-string v3, "android.car.permission.CAR_ENGINE_DETAILED"

    invoke-direct {v0, v3, v2}, Lcom/android/car/internal/PropertyPermissionMapping;->map(Ljava/lang/String;[Ljava/lang/Integer;)V

    .line 128
    new-array v2, v9, [Ljava/lang/Integer;

    .line 129
    const v3, 0x11600307

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v4

    .line 130
    const v3, 0x11600309

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v5

    .line 131
    const v3, 0x1160030c

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v6

    .line 132
    const v3, 0x11600308

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v1

    .line 133
    const v3, 0x11200405

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v8

    .line 128
    const-string v3, "android.car.permission.CAR_ENERGY"

    invoke-direct {v0, v3, v2}, Lcom/android/car/internal/PropertyPermissionMapping;->map(Ljava/lang/String;[Ljava/lang/Integer;)V

    .line 134
    new-array v2, v1, [Ljava/lang/Integer;

    .line 135
    const v3, 0x11200308

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v4

    .line 136
    const v3, 0x1120030a

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v5

    .line 137
    const v3, 0x1120030b

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v6

    .line 134
    const-string v3, "android.car.permission.CAR_ENERGY_PORTS"

    invoke-direct {v0, v3, v2}, Lcom/android/car/internal/PropertyPermissionMapping;->map(Ljava/lang/String;[Ljava/lang/Integer;)V

    .line 138
    new-array v2, v5, [Ljava/lang/Integer;

    const v3, 0x17600309

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v4

    const-string v3, "android.car.permission.CAR_TIRES"

    invoke-direct {v0, v3, v2}, Lcom/android/car/internal/PropertyPermissionMapping;->map(Ljava/lang/String;[Ljava/lang/Integer;)V

    .line 139
    new-array v2, v9, [Ljava/lang/Integer;

    .line 140
    const v3, 0x11400400

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v4

    .line 141
    const v3, 0x11400401

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v5

    .line 142
    const v3, 0x11200402

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v6

    .line 143
    const v3, 0x11200403

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v1

    .line 144
    const v3, 0x11400409

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v8

    .line 139
    const-string v3, "android.car.permission.CAR_POWERTRAIN"

    invoke-direct {v0, v3, v2}, Lcom/android/car/internal/PropertyPermissionMapping;->map(Ljava/lang/String;[Ljava/lang/Integer;)V

    .line 146
    new-array v2, v6, [Ljava/lang/Integer;

    .line 147
    const v3, 0x11200407

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v4

    .line 148
    const v3, 0x11600703

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v5

    .line 146
    const-string v3, "android.car.permission.CAR_EXTERIOR_ENVIRONMENT"

    invoke-direct {v0, v3, v2}, Lcom/android/car/internal/PropertyPermissionMapping;->map(Ljava/lang/String;[Ljava/lang/Integer;)V

    .line 149
    new-array v2, v6, [Ljava/lang/Integer;

    .line 150
    const v3, 0x1120040a

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v4

    .line 151
    const v3, 0x1120040b

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v5

    .line 149
    const-string v3, "android.car.permission.CAR_DYNAMICS_STATE"

    invoke-direct {v0, v3, v2}, Lcom/android/car/internal/PropertyPermissionMapping;->map(Ljava/lang/String;[Ljava/lang/Integer;)V

    .line 152
    new-array v2, v9, [Ljava/lang/Integer;

    .line 153
    const v3, 0x11400408

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v4

    .line 154
    const v3, 0x11400e00

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v5

    .line 155
    const v3, 0x11400e01

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v6

    .line 156
    const v3, 0x11400e02

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v1

    .line 157
    const v3, 0x11400e03

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v8

    .line 152
    const-string v3, "android.car.permission.CAR_EXTERIOR_LIGHTS"

    invoke-direct {v0, v3, v2}, Lcom/android/car/internal/PropertyPermissionMapping;->map(Ljava/lang/String;[Ljava/lang/Integer;)V

    .line 158
    new-array v2, v8, [Ljava/lang/Integer;

    .line 159
    const v7, 0x11400e10

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v2, v4

    .line 160
    const v4, 0x11400e11

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v2, v5

    .line 161
    const v4, 0x11400e12

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v2, v6

    .line 162
    const v4, 0x11400e13

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v2, v1

    .line 158
    const-string v1, "android.car.permission.CONTROL_CAR_EXTERIOR_LIGHTS"

    invoke-direct {v0, v3, v1, v2}, Lcom/android/car/internal/PropertyPermissionMapping;->map(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Integer;)V

    .line 163
    return-void
.end method

.method private getPermission(I)Lcom/android/car/internal/PropertyPermissionMapping$Permission;
    .locals 1
    .param p1, "propId"    # I

    .line 185
    invoke-static {p1}, Lcom/android/car/internal/PropertyPermissionMapping;->isVendorExtension(I)Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, Lcom/android/car/internal/PropertyPermissionMapping;->VENDOR_PERMISION:Lcom/android/car/internal/PropertyPermissionMapping$Permission;

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/android/car/internal/PropertyPermissionMapping;->mPermissions:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/car/internal/PropertyPermissionMapping$Permission;

    :goto_0
    return-object v0
.end method

.method private static isVendorExtension(I)Z
    .locals 2
    .param p0, "propId"    # I

    .line 190
    const/high16 v0, 0x20000000

    and-int v1, p0, v0

    if-ne v1, v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private map(Lcom/android/car/internal/PropertyPermissionMapping$Permission;[Ljava/lang/Integer;)V
    .locals 4
    .param p1, "p"    # Lcom/android/car/internal/PropertyPermissionMapping$Permission;
    .param p2, "propIds"    # [Ljava/lang/Integer;

    .line 202
    array-length v0, p2

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    aget-object v2, p2, v1

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 203
    .local v2, "propId":I
    iget-object v3, p0, Lcom/android/car/internal/PropertyPermissionMapping;->mPermissions:Landroid/util/SparseArray;

    invoke-virtual {v3, v2, p1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 202
    .end local v2    # "propId":I
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 205
    :cond_0
    return-void
.end method

.method private varargs map(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Integer;)V
    .locals 1
    .param p1, "readPermission"    # Ljava/lang/String;
    .param p2, "writePermission"    # Ljava/lang/String;
    .param p3, "propIds"    # [Ljava/lang/Integer;

    .line 194
    invoke-static {p1, p2}, Lcom/android/car/internal/PropertyPermissionMapping$Permission;->of(Ljava/lang/String;Ljava/lang/String;)Lcom/android/car/internal/PropertyPermissionMapping$Permission;

    move-result-object v0

    invoke-direct {p0, v0, p3}, Lcom/android/car/internal/PropertyPermissionMapping;->map(Lcom/android/car/internal/PropertyPermissionMapping$Permission;[Ljava/lang/Integer;)V

    .line 195
    return-void
.end method

.method private varargs map(Ljava/lang/String;[Ljava/lang/Integer;)V
    .locals 1
    .param p1, "readPermission"    # Ljava/lang/String;
    .param p2, "propIds"    # [Ljava/lang/Integer;

    .line 198
    invoke-static {p1}, Lcom/android/car/internal/PropertyPermissionMapping$Permission;->of(Ljava/lang/String;)Lcom/android/car/internal/PropertyPermissionMapping$Permission;

    move-result-object v0

    invoke-direct {p0, v0, p2}, Lcom/android/car/internal/PropertyPermissionMapping;->map(Lcom/android/car/internal/PropertyPermissionMapping$Permission;[Ljava/lang/Integer;)V

    .line 199
    return-void
.end method


# virtual methods
.method public getReadPermission(I)Ljava/lang/String;
    .locals 2
    .param p1, "propId"    # I

    .line 170
    invoke-direct {p0, p1}, Lcom/android/car/internal/PropertyPermissionMapping;->getPermission(I)Lcom/android/car/internal/PropertyPermissionMapping$Permission;

    move-result-object v0

    .line 171
    .local v0, "p":Lcom/android/car/internal/PropertyPermissionMapping$Permission;
    if-nez v0, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    :cond_0
    invoke-static {v0}, Lcom/android/car/internal/PropertyPermissionMapping$Permission;->access$000(Lcom/android/car/internal/PropertyPermissionMapping$Permission;)Ljava/lang/String;

    move-result-object v1

    :goto_0
    return-object v1
.end method

.method public getWritePermission(I)Ljava/lang/String;
    .locals 2
    .param p1, "propId"    # I

    .line 179
    invoke-direct {p0, p1}, Lcom/android/car/internal/PropertyPermissionMapping;->getPermission(I)Lcom/android/car/internal/PropertyPermissionMapping$Permission;

    move-result-object v0

    .line 180
    .local v0, "p":Lcom/android/car/internal/PropertyPermissionMapping$Permission;
    if-nez v0, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    :cond_0
    invoke-static {v0}, Lcom/android/car/internal/PropertyPermissionMapping$Permission;->access$100(Lcom/android/car/internal/PropertyPermissionMapping$Permission;)Ljava/lang/String;

    move-result-object v1

    :goto_0
    return-object v1
.end method
