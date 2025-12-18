.class public Lcom/android/server/audio/MicFocusControl;
.super Ljava/lang/Object;
.source "MicFocusControl.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/audio/MicFocusControl$MicFocusDeathHandler;,
        Lcom/android/server/audio/MicFocusControl$OnMicFocusStackListener;
    }
.end annotation


# static fields
.field static final DEBUG:Z = true

.field static final ENFORCE_MUTING_FOR_RING_OR_CALL:Z = true

.field private static final MAX_STACK_SIZE:I = 0x64

.field public static final MICFOCUS_DELAYED:I = 0x2

.field public static final MICFOCUS_GRANTED:I = 0x1

.field public static final MICFOCUS_KEEP:I = -0x1

.field public static final MICFOCUS_REJECT:I = 0x0

.field public static final MICFOCUS_SHARED:I = 0x3

.field private static final PRIORITY_TYPE_BT:I = 0x1

.field private static final PRIORITY_TYPE_CALL:I = 0x6

.field private static final PRIORITY_TYPE_CAMERA:I = 0xa

.field private static final PRIORITY_TYPE_DVR:I = 0x9

.field private static final PRIORITY_TYPE_E_CALL:I = 0x0

.field private static final PRIORITY_TYPE_GAME:I = 0x5

.field private static final PRIORITY_TYPE_GROUP:I = 0x7

.field private static final PRIORITY_TYPE_ICC:I = 0x2

.field private static final PRIORITY_TYPE_OUT:I = 0x8

.field private static final PRIORITY_TYPE_REC:I = 0x3

.field private static final PRIORITY_TYPE_REP:I = 0x4

.field private static final PRIORITY_TYPE_TRY:I = 0xb

.field private static final PRIORITY_TYPE_UNKNOWN:I = -0x1

.field private static PriorityMartix:[[I = null

.field private static final TAG:Ljava/lang/String; = "MicFocusControl"

.field private static final VOICE_PACKAGE_NAME:Ljava/lang/String; = "com.beantechs.voice"

.field private static final mMicFocusLock:Ljava/lang/Object;


# instance fields
.field private final list:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final mAppOps:Landroid/app/AppOpsManager;

.field private final mContext:Landroid/content/Context;

.field private final mFocusStack:Ljava/util/Stack;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Stack<",
            "Lcom/android/server/audio/MicFocusRequester;",
            ">;"
        }
    .end annotation
.end field

.field private mRingOrCallActive:Z

.field private mStackListener:Lcom/android/server/audio/MicFocusControl$OnMicFocusStackListener;

.field private final mUsedMap:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Lcom/android/server/audio/MicFocusRequester;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 70
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/android/server/audio/MicFocusControl;->mMicFocusLock:Ljava/lang/Object;

    .line 143
    const/16 v0, 0xd

    new-array v1, v0, [[I

    new-array v2, v0, [I

    fill-array-data v2, :array_0

    const/4 v3, 0x0

    aput-object v2, v1, v3

    new-array v2, v0, [I

    fill-array-data v2, :array_1

    const/4 v3, 0x1

    aput-object v2, v1, v3

    new-array v2, v0, [I

    fill-array-data v2, :array_2

    const/4 v3, 0x2

    aput-object v2, v1, v3

    new-array v2, v0, [I

    fill-array-data v2, :array_3

    const/4 v3, 0x3

    aput-object v2, v1, v3

    new-array v2, v0, [I

    fill-array-data v2, :array_4

    const/4 v3, 0x4

    aput-object v2, v1, v3

    new-array v2, v0, [I

    fill-array-data v2, :array_5

    const/4 v3, 0x5

    aput-object v2, v1, v3

    new-array v2, v0, [I

    fill-array-data v2, :array_6

    const/4 v3, 0x6

    aput-object v2, v1, v3

    new-array v2, v0, [I

    fill-array-data v2, :array_7

    const/4 v3, 0x7

    aput-object v2, v1, v3

    new-array v2, v0, [I

    fill-array-data v2, :array_8

    const/16 v3, 0x8

    aput-object v2, v1, v3

    new-array v2, v0, [I

    fill-array-data v2, :array_9

    const/16 v3, 0x9

    aput-object v2, v1, v3

    new-array v2, v0, [I

    fill-array-data v2, :array_a

    const/16 v3, 0xa

    aput-object v2, v1, v3

    new-array v2, v0, [I

    fill-array-data v2, :array_b

    const/16 v3, 0xb

    aput-object v2, v1, v3

    new-array v0, v0, [I

    fill-array-data v0, :array_c

    const/16 v2, 0xc

    aput-object v0, v1, v2

    sput-object v1, Lcom/android/server/audio/MicFocusControl;->PriorityMartix:[[I

    return-void

    nop

    :array_0
    .array-data 4
        -0x1
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x3
        0x0
        0x0
        0x0
    .end array-data

    :array_1
    .array-data 4
        0x1
        -0x1
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x1
        0x3
        0x0
        0x0
        0x0
    .end array-data

    :array_2
    .array-data 4
        0x1
        0x1
        -0x1
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x3
        0x0
        0x0
        0x1
    .end array-data

    :array_3
    .array-data 4
        0x1
        0x1
        0x1
        -0x1
        0x1
        0x1
        0x0
        0x1
        0x1
        0x3
        0x3
        0x3
        0x1
    .end array-data

    :array_4
    .array-data 4
        0x1
        0x1
        0x1
        0x1
        -0x1
        0x1
        0x0
        0x1
        0x1
        0x3
        0x3
        0x3
        0x1
    .end array-data

    :array_5
    .array-data 4
        0x1
        0x1
        0x1
        0x1
        0x1
        -0x1
        0x0
        0x1
        0x1
        0x3
        0x3
        0x3
        0x1
    .end array-data

    :array_6
    .array-data 4
        0x1
        0x1
        0x1
        0x1
        0x1
        0x1
        -0x1
        0x1
        0x1
        0x3
        0x3
        0x3
        0x1
    .end array-data

    :array_7
    .array-data 4
        0x1
        0x1
        0x1
        0x1
        0x1
        0x1
        0x1
        -0x1
        0x1
        0x3
        0x3
        0x3
        0x1
    .end array-data

    :array_8
    .array-data 4
        0x1
        0x1
        0x1
        0x1
        0x1
        0x1
        0x1
        0x1
        -0x1
        0x3
        0x3
        0x3
        0x1
    .end array-data

    :array_9
    .array-data 4
        0x3
        0x3
        0x3
        0x3
        0x3
        0x3
        0x3
        0x3
        0x3
        -0x1
        0x3
        0x3
        0x3
    .end array-data

    :array_a
    .array-data 4
        0x1
        0x1
        0x1
        0x3
        0x3
        0x3
        0x3
        0x3
        0x3
        0x3
        -0x1
        0x3
        0x3
    .end array-data

    :array_b
    .array-data 4
        0x1
        0x1
        0x1
        0x3
        0x3
        0x3
        0x3
        0x3
        0x3
        0x3
        0x3
        -0x1
        0x3
    .end array-data

    :array_c
    .array-data 4
        0x1
        0x1
        0x1
        0x1
        0x1
        0x1
        0x1
        0x1
        0x1
        0x3
        0x3
        0x3
        -0x1
    .end array-data
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;

    .line 65
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 62
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/server/audio/MicFocusControl;->mRingOrCallActive:Z

    .line 72
    new-instance v0, Ljava/util/Stack;

    invoke-direct {v0}, Ljava/util/Stack;-><init>()V

    iput-object v0, p0, Lcom/android/server/audio/MicFocusControl;->mFocusStack:Ljava/util/Stack;

    .line 73
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/audio/MicFocusControl;->mUsedMap:Ljava/util/concurrent/ConcurrentHashMap;

    .line 74
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/server/audio/MicFocusControl;->list:Ljava/util/List;

    .line 66
    iput-object p1, p0, Lcom/android/server/audio/MicFocusControl;->mContext:Landroid/content/Context;

    .line 67
    const-string v0, "appops"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/AppOpsManager;

    iput-object v0, p0, Lcom/android/server/audio/MicFocusControl;->mAppOps:Landroid/app/AppOpsManager;

    .line 68
    return-void
.end method

.method static synthetic access$000()Ljava/lang/Object;
    .locals 1

    .line 51
    sget-object v0, Lcom/android/server/audio/MicFocusControl;->mMicFocusLock:Ljava/lang/Object;

    return-object v0
.end method

.method static synthetic access$100(Lcom/android/server/audio/MicFocusControl;Landroid/os/IBinder;)V
    .locals 0
    .param p0, "x0"    # Lcom/android/server/audio/MicFocusControl;
    .param p1, "x1"    # Landroid/os/IBinder;

    .line 51
    invoke-direct {p0, p1}, Lcom/android/server/audio/MicFocusControl;->removeFocusStackEntryOnDeath(Landroid/os/IBinder;)V

    return-void
.end method

.method private canGetMicFocus(I)Z
    .locals 2
    .param p1, "triggerUsage"    # I

    .line 277
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "canGetMicFocus mFocusStack size\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/audio/MicFocusControl;->mFocusStack:Ljava/util/Stack;

    invoke-virtual {v1}, Ljava/util/Stack;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MicFocusControl"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 278
    iget-object v0, p0, Lcom/android/server/audio/MicFocusControl;->mFocusStack:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/Stack;->empty()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 279
    return v1

    .line 282
    :cond_0
    const/4 v0, -0x1

    if-lt p1, v0, :cond_1

    const/16 v0, 0xb

    if-gt p1, v0, :cond_1

    .line 284
    return v1

    .line 286
    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method public static getFocusFromUsage(II)I
    .locals 5
    .param p0, "preUsage"    # I
    .param p1, "newUsage"    # I

    .line 160
    invoke-static {p0}, Lcom/android/server/audio/MicFocusControl;->getPriorityFromUsage(I)I

    move-result v0

    .line 161
    .local v0, "preType":I
    invoke-static {p1}, Lcom/android/server/audio/MicFocusControl;->getPriorityFromUsage(I)I

    move-result v1

    .line 162
    .local v1, "newType":I
    const/4 v2, 0x0

    .line 163
    .local v2, "ret":I
    const/4 v3, -0x1

    if-eq v1, v3, :cond_0

    if-eq v0, v3, :cond_0

    .line 164
    sget-object v3, Lcom/android/server/audio/MicFocusControl;->PriorityMartix:[[I

    aget-object v3, v3, v0

    aget v2, v3, v1

    .line 166
    :cond_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Mic usage pre: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p0}, Landroid/media/MicAttributes;->usageToString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " ==> new: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 167
    invoke-static {p1}, Landroid/media/MicAttributes;->usageToString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " result: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v2}, Lcom/android/server/audio/MicFocusControl;->micFocusTypeToString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 166
    const-string v4, "MicFocusControl"

    invoke-static {v4, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 168
    return v2
.end method

.method private static getPriorityFromUsage(I)I
    .locals 2
    .param p0, "usage"    # I

    .line 134
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Mic usage: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p0}, Landroid/media/MicAttributes;->usageToString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " ==> priority: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p0}, Lcom/android/server/audio/MicFocusControl;->priorityToString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MicFocusControl"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 135
    return p0
.end method

.method public static micFocusTypeToString(I)Ljava/lang/String;
    .locals 3
    .param p0, "type"    # I

    .line 171
    if-eqz p0, :cond_3

    const/4 v0, 0x1

    if-eq p0, v0, :cond_2

    const/4 v0, 0x2

    if-eq p0, v0, :cond_1

    const/4 v0, 0x3

    if-eq p0, v0, :cond_0

    .line 181
    new-instance v0, Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "unknown audio focus type "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    return-object v0

    .line 179
    :cond_0
    new-instance v0, Ljava/lang/String;

    const-string v1, "MICFOCUS_SHARED"

    invoke-direct {v0, v1}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    return-object v0

    .line 175
    :cond_1
    new-instance v0, Ljava/lang/String;

    const-string v1, "MICFOCUS_DELAYED"

    invoke-direct {v0, v1}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    return-object v0

    .line 173
    :cond_2
    new-instance v0, Ljava/lang/String;

    const-string v1, "MICFOCUS_GRANTED"

    invoke-direct {v0, v1}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    return-object v0

    .line 177
    :cond_3
    new-instance v0, Ljava/lang/String;

    const-string v1, "MICFOCUS_REJECT"

    invoke-direct {v0, v1}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method private notfiyMicStack()V
    .locals 0

    .line 430
    return-void
.end method

.method private notifyTopOfMicFocusStack()V
    .locals 2

    .line 391
    const-string v0, "MicFocusControl"

    const-string/jumbo v1, "notifyTopOfMicFocusStack"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 392
    iget-object v0, p0, Lcom/android/server/audio/MicFocusControl;->mFocusStack:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/Stack;->empty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 393
    iget-object v0, p0, Lcom/android/server/audio/MicFocusControl;->mFocusStack:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/audio/MicFocusRequester;

    .line 394
    .local v0, "mainFr":Lcom/android/server/audio/MicFocusRequester;
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/android/server/audio/MicFocusRequester;->handleFocusGain(I)V

    .line 396
    .end local v0    # "mainFr":Lcom/android/server/audio/MicFocusRequester;
    :cond_0
    return-void
.end method

.method public static priorityToString(I)Ljava/lang/String;
    .locals 3
    .param p0, "priority"    # I

    .line 102
    packed-switch p0, :pswitch_data_0

    .line 129
    new-instance v0, Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "unknown priority "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    return-object v0

    .line 126
    :pswitch_0
    new-instance v0, Ljava/lang/String;

    const-string v1, "PRIORITY_TYPE_TRY"

    invoke-direct {v0, v1}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    return-object v0

    .line 124
    :pswitch_1
    new-instance v0, Ljava/lang/String;

    const-string v1, "PRIORITY_TYPE_CAMERA"

    invoke-direct {v0, v1}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    return-object v0

    .line 122
    :pswitch_2
    new-instance v0, Ljava/lang/String;

    const-string v1, "PRIORITY_TYPE_DVR"

    invoke-direct {v0, v1}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    return-object v0

    .line 120
    :pswitch_3
    new-instance v0, Ljava/lang/String;

    const-string v1, "PRIORITY_TYPE_OUT"

    invoke-direct {v0, v1}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    return-object v0

    .line 118
    :pswitch_4
    new-instance v0, Ljava/lang/String;

    const-string v1, "PRIORITY_TYPE_GROUP"

    invoke-direct {v0, v1}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    return-object v0

    .line 116
    :pswitch_5
    new-instance v0, Ljava/lang/String;

    const-string v1, "PRIORITY_TYPE_CALL"

    invoke-direct {v0, v1}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    return-object v0

    .line 114
    :pswitch_6
    new-instance v0, Ljava/lang/String;

    const-string v1, "PRIORITY_TYPE_GAME"

    invoke-direct {v0, v1}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    return-object v0

    .line 112
    :pswitch_7
    new-instance v0, Ljava/lang/String;

    const-string v1, "PRIORITY_TYPE_REP"

    invoke-direct {v0, v1}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    return-object v0

    .line 110
    :pswitch_8
    new-instance v0, Ljava/lang/String;

    const-string v1, "PRIORITY_TYPE_REC"

    invoke-direct {v0, v1}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    return-object v0

    .line 108
    :pswitch_9
    new-instance v0, Ljava/lang/String;

    const-string v1, "PRIORITY_TYPE_ICC"

    invoke-direct {v0, v1}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    return-object v0

    .line 104
    :pswitch_a
    new-instance v0, Ljava/lang/String;

    const-string v1, "PRIORITY_TYPE_BT"

    invoke-direct {v0, v1}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    return-object v0

    .line 106
    :pswitch_b
    new-instance v0, Ljava/lang/String;

    const-string v1, "PRPRIORITY_TYPE_E_CALL"

    invoke-direct {v0, v1}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private propagateFocusLossFromGain_syncMf()V
    .locals 2

    .line 400
    const-string v0, "MicFocusControl"

    const-string/jumbo v1, "propagateFocusLossFromGain_syncMf"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 401
    iget-object v0, p0, Lcom/android/server/audio/MicFocusControl;->mFocusStack:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/audio/MicFocusRequester;

    .line 402
    .local v0, "MainFr":Lcom/android/server/audio/MicFocusRequester;
    const/4 v1, -0x1

    invoke-virtual {v0, v1, v0}, Lcom/android/server/audio/MicFocusRequester;->handleFocusLossFromGain(ILcom/android/server/audio/MicFocusRequester;)Z

    .line 403
    iget-object v1, p0, Lcom/android/server/audio/MicFocusControl;->mFocusStack:Ljava/util/Stack;

    invoke-virtual {v1}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    .line 404
    return-void
.end method

.method private removeFocusStackEntry(Ljava/lang/String;Z)V
    .locals 12
    .param p1, "clientToRemove"    # Ljava/lang/String;
    .param p2, "signal"    # Z

    .line 341
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "removeFocusStackEntry clientToRemove:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MicFocusControl"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 342
    iget-object v0, p0, Lcom/android/server/audio/MicFocusControl;->mFocusStack:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/Stack;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 343
    .local v0, "mStackIterator":Ljava/util/Iterator;, "Ljava/util/Iterator<Lcom/android/server/audio/MicFocusRequester;>;"
    const-string v1, ""

    .line 344
    .local v1, "lastPackagName":Ljava/lang/String;
    const/4 v2, 0x0

    .line 345
    .local v2, "found":Z
    const/4 v3, 0x1

    .line 346
    .local v3, "leftIsShared":Z
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_6

    .line 347
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/server/audio/MicFocusRequester;

    .line 348
    .local v4, "mfr":Lcom/android/server/audio/MicFocusRequester;
    invoke-virtual {v4, p1}, Lcom/android/server/audio/MicFocusRequester;->hasSameClient(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_0

    .line 349
    invoke-virtual {v4}, Lcom/android/server/audio/MicFocusRequester;->getPackageName()Ljava/lang/String;

    move-result-object v1

    .line 350
    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    .line 351
    invoke-virtual {v4}, Lcom/android/server/audio/MicFocusRequester;->release()V

    .line 352
    const/4 v2, 0x1

    .line 353
    goto :goto_0

    .line 355
    :cond_0
    iget-object v5, p0, Lcom/android/server/audio/MicFocusControl;->mUsedMap:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v5}, Ljava/util/concurrent/ConcurrentHashMap;->keys()Ljava/util/Enumeration;

    move-result-object v5

    .line 356
    .local v5, "keys":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Ljava/lang/String;>;"
    :cond_1
    :goto_1
    invoke-interface {v5}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v6

    if-eqz v6, :cond_4

    .line 357
    invoke-interface {v5}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    .line 358
    .local v6, "key":Ljava/lang/String;
    iget-object v7, p0, Lcom/android/server/audio/MicFocusControl;->mUsedMap:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v7, v6}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/android/server/audio/MicFocusRequester;

    .line 359
    .local v7, "mfrPre":Lcom/android/server/audio/MicFocusRequester;
    invoke-virtual {v7}, Lcom/android/server/audio/MicFocusRequester;->getUsage()I

    move-result v8

    .line 360
    .local v8, "preUsage":I
    invoke-virtual {v4}, Lcom/android/server/audio/MicFocusRequester;->getUsage()I

    move-result v9

    .line 361
    .local v9, "usage":I
    const/4 v10, -0x1

    if-eq v8, v10, :cond_1

    if-ne v9, v10, :cond_2

    .line 362
    goto :goto_1

    .line 364
    :cond_2
    invoke-static {v8, v9}, Lcom/android/server/audio/MicFocusControl;->getFocusFromUsage(II)I

    move-result v10

    const/4 v11, 0x3

    if-eq v10, v11, :cond_3

    if-eq v8, v9, :cond_3

    .line 365
    const/4 v3, 0x0

    .line 366
    goto :goto_2

    .line 369
    .end local v6    # "key":Ljava/lang/String;
    .end local v7    # "mfrPre":Lcom/android/server/audio/MicFocusRequester;
    .end local v8    # "preUsage":I
    .end local v9    # "usage":I
    :cond_3
    goto :goto_1

    .line 370
    :cond_4
    :goto_2
    if-nez v3, :cond_5

    .line 371
    goto :goto_3

    .line 373
    .end local v4    # "mfr":Lcom/android/server/audio/MicFocusRequester;
    .end local v5    # "keys":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Ljava/lang/String;>;"
    :cond_5
    goto :goto_0

    .line 375
    :cond_6
    :goto_3
    if-nez v2, :cond_8

    .line 376
    iget-object v4, p0, Lcom/android/server/audio/MicFocusControl;->mUsedMap:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v4, p1}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_7

    .line 377
    iget-object v4, p0, Lcom/android/server/audio/MicFocusControl;->mUsedMap:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v4, p1}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 379
    :cond_7
    return-void

    .line 381
    :cond_8
    if-eqz v3, :cond_9

    .line 382
    invoke-direct {p0, v1, p1}, Lcom/android/server/audio/MicFocusControl;->signalMicFreed(Ljava/lang/String;Ljava/lang/String;)V

    .line 384
    :cond_9
    if-eqz p2, :cond_a

    .line 385
    invoke-direct {p0}, Lcom/android/server/audio/MicFocusControl;->notifyTopOfMicFocusStack()V

    .line 387
    :cond_a
    return-void
.end method

.method private removeFocusStackEntryOnDeath(Landroid/os/IBinder;)V
    .locals 7
    .param p1, "cb"    # Landroid/os/IBinder;

    .line 412
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "removeFocusStackEntryOnDeath cb:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MicFocusControl"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 413
    const-string v0, ""

    .line 414
    .local v0, "clientIdToRemove":Ljava/lang/String;
    const-string v2, ""

    .line 415
    .local v2, "lastPackagName":Ljava/lang/String;
    iget-object v3, p0, Lcom/android/server/audio/MicFocusControl;->mFocusStack:Ljava/util/Stack;

    invoke-virtual {v3}, Ljava/util/Stack;->iterator()Ljava/util/Iterator;

    move-result-object v3

    .line 416
    .local v3, "mStackIterator":Ljava/util/Iterator;, "Ljava/util/Iterator<Lcom/android/server/audio/MicFocusRequester;>;"
    iget-object v4, p0, Lcom/android/server/audio/MicFocusControl;->mFocusStack:Ljava/util/Stack;

    invoke-virtual {v4}, Ljava/util/Stack;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/server/audio/MicFocusRequester;

    .line 417
    .local v5, "mfr":Lcom/android/server/audio/MicFocusRequester;
    invoke-virtual {v5, p1}, Lcom/android/server/audio/MicFocusRequester;->hasSameBinder(Landroid/os/IBinder;)Z

    move-result v6

    if-eqz v6, :cond_0

    .line 418
    invoke-virtual {v5}, Lcom/android/server/audio/MicFocusRequester;->getClientId()Ljava/lang/String;

    move-result-object v0

    .line 419
    invoke-virtual {v5}, Lcom/android/server/audio/MicFocusRequester;->getPackageName()Ljava/lang/String;

    move-result-object v2

    .line 420
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "AudioFocus  removeFocusStackEntryOnDeath(): Removing entry for "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 421
    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/android/server/audio/MicFocusControl;->removeFocusStackEntry(Ljava/lang/String;Z)V

    .line 422
    goto :goto_1

    .line 424
    .end local v5    # "mfr":Lcom/android/server/audio/MicFocusRequester;
    :cond_0
    goto :goto_0

    .line 426
    :cond_1
    :goto_1
    return-void
.end method

.method private signalMicFreed(Ljava/lang/String;Ljava/lang/String;)V
    .locals 4
    .param p1, "lastPackageName"    # Ljava/lang/String;
    .param p2, "clientToRemove"    # Ljava/lang/String;

    .line 320
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "signalMicFreed lastPackageName:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MicFocusControl"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 321
    iget-object v0, p0, Lcom/android/server/audio/MicFocusControl;->mUsedMap:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, p2}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 322
    return-void

    .line 324
    :cond_0
    iget-object v0, p0, Lcom/android/server/audio/MicFocusControl;->mUsedMap:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, p2}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 326
    iget-object v0, p0, Lcom/android/server/audio/MicFocusControl;->mUsedMap:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->keys()Ljava/util/Enumeration;

    move-result-object v0

    .line 327
    .local v0, "keys":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Ljava/lang/String;>;"
    :goto_0
    invoke-interface {v0}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 328
    invoke-interface {v0}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 329
    .local v1, "key":Ljava/lang/String;
    iget-object v2, p0, Lcom/android/server/audio/MicFocusControl;->mUsedMap:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v2, v1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/audio/MicFocusRequester;

    .line 330
    .local v2, "mfr":Lcom/android/server/audio/MicFocusRequester;
    invoke-virtual {v2}, Lcom/android/server/audio/MicFocusRequester;->getClientId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3, p1}, Lcom/android/server/audio/MicFocusRequester;->handleMicFocusFreed(Ljava/lang/String;Ljava/lang/String;)V

    .line 331
    .end local v1    # "key":Ljava/lang/String;
    .end local v2    # "mfr":Lcom/android/server/audio/MicFocusRequester;
    goto :goto_0

    .line 333
    :cond_1
    return-void
.end method


# virtual methods
.method protected abandonMicFocus(Landroid/media/IMicFocusDispatcher;Ljava/lang/String;Landroid/media/MicAttributes;Ljava/lang/String;)I
    .locals 4
    .param p1, "fl"    # Landroid/media/IMicFocusDispatcher;
    .param p2, "clientId"    # Ljava/lang/String;
    .param p3, "aa"    # Landroid/media/MicAttributes;
    .param p4, "callingPackageName"    # Ljava/lang/String;

    .line 260
    const/4 v0, 0x1

    :try_start_0
    const-string v1, "MicFocusControl"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "abandonMicFocus callingPackageName:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 261
    sget-object v1, Lcom/android/server/audio/MicFocusControl;->mMicFocusLock:Ljava/lang/Object;

    monitor-enter v1
    :try_end_0
    .catch Ljava/util/ConcurrentModificationException; {:try_start_0 .. :try_end_0} :catch_0

    .line 264
    :try_start_1
    invoke-direct {p0, p2, v0}, Lcom/android/server/audio/MicFocusControl;->removeFocusStackEntry(Ljava/lang/String;Z)V

    .line 265
    monitor-exit v1

    .line 269
    goto :goto_0

    .line 265
    :catchall_0
    move-exception v2

    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .end local p0    # "this":Lcom/android/server/audio/MicFocusControl;
    .end local p1    # "fl":Landroid/media/IMicFocusDispatcher;
    .end local p2    # "clientId":Ljava/lang/String;
    .end local p3    # "aa":Landroid/media/MicAttributes;
    .end local p4    # "callingPackageName":Ljava/lang/String;
    :try_start_2
    throw v2
    :try_end_2
    .catch Ljava/util/ConcurrentModificationException; {:try_start_2 .. :try_end_2} :catch_0

    .line 266
    .restart local p0    # "this":Lcom/android/server/audio/MicFocusControl;
    .restart local p1    # "fl":Landroid/media/IMicFocusDispatcher;
    .restart local p2    # "clientId":Ljava/lang/String;
    .restart local p3    # "aa":Landroid/media/MicAttributes;
    .restart local p4    # "callingPackageName":Ljava/lang/String;
    :catch_0
    move-exception v1

    .line 267
    .local v1, "cme":Ljava/util/ConcurrentModificationException;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "FATAL EXCEPTION MicFocus  abandonMicFocus() caused "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "MicFocusControl"

    invoke-static {v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 268
    invoke-virtual {v1}, Ljava/util/ConcurrentModificationException;->printStackTrace()V

    .line 270
    .end local v1    # "cme":Ljava/util/ConcurrentModificationException;
    :goto_0
    return v0
.end method

.method public requestMicFocus(Landroid/media/MicAttributes;ILandroid/os/IBinder;Landroid/media/IMicFocusDispatcher;Ljava/lang/String;Ljava/lang/String;)I
    .locals 19
    .param p1, "aa"    # Landroid/media/MicAttributes;
    .param p2, "focusChangeHint"    # I
    .param p3, "cb"    # Landroid/os/IBinder;
    .param p4, "fd"    # Landroid/media/IMicFocusDispatcher;
    .param p5, "clientId"    # Ljava/lang/String;
    .param p6, "callingPackageName"    # Ljava/lang/String;

    .line 186
    move-object/from16 v11, p0

    move-object/from16 v12, p3

    move-object/from16 v13, p5

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "requestMicFocus "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v14, p6

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " usage id:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {p1 .. p1}, Landroid/media/MicAttributes;->getUsage()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MicFocusControl"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 188
    const/4 v15, 0x0

    if-eqz v12, :cond_8

    invoke-interface/range {p3 .. p3}, Landroid/os/IBinder;->pingBinder()Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_2

    .line 192
    :cond_0
    sget-object v16, Lcom/android/server/audio/MicFocusControl;->mMicFocusLock:Ljava/lang/Object;

    monitor-enter v16

    .line 193
    :try_start_0
    iget-object v0, v11, Lcom/android/server/audio/MicFocusControl;->mFocusStack:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/Stack;->size()I

    move-result v0

    const/16 v1, 0x64

    if-le v0, v1, :cond_1

    .line 194
    const-string v0, "MicFocusControl"

    const-string v1, "Max MicFocus stack size reached, failing requestMicFocus()"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 195
    monitor-exit v16

    return v15

    .line 199
    :cond_1
    new-instance v0, Lcom/android/server/audio/MicFocusControl$MicFocusDeathHandler;

    invoke-direct {v0, v11, v12}, Lcom/android/server/audio/MicFocusControl$MicFocusDeathHandler;-><init>(Lcom/android/server/audio/MicFocusControl;Landroid/os/IBinder;)V

    move-object v10, v0

    .line 203
    .local v10, "afdh":Lcom/android/server/audio/MicFocusControl$MicFocusDeathHandler;
    iget-object v0, v11, Lcom/android/server/audio/MicFocusControl;->mFocusStack:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/Stack;->empty()Z

    move-result v0

    const/16 v17, 0x1

    if-nez v0, :cond_2

    .line 204
    iget-object v0, v11, Lcom/android/server/audio/MicFocusControl;->mFocusStack:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/audio/MicFocusRequester;

    .line 205
    .local v0, "mfr":Lcom/android/server/audio/MicFocusRequester;
    invoke-virtual/range {p1 .. p1}, Landroid/media/MicAttributes;->getUsage()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/server/audio/MicFocusRequester;->hasSameUsage(I)Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-virtual {v0, v13}, Lcom/android/server/audio/MicFocusRequester;->hasSameClient(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 206
    const-string v1, "MicFocusControl"

    const-string/jumbo v2, "sameUsage and same clientid,so just granted"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 208
    monitor-exit v16
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v17

    .line 212
    .end local v0    # "mfr":Lcom/android/server/audio/MicFocusRequester;
    :cond_2
    :try_start_1
    invoke-interface {v12, v10, v15}, Landroid/os/IBinder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 217
    nop

    .line 219
    :try_start_2
    new-instance v0, Lcom/android/server/audio/MicFocusRequester;

    .line 220
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v9

    move-object v1, v0

    move-object/from16 v2, p1

    move/from16 v3, p2

    move-object/from16 v4, p4

    move-object/from16 v5, p3

    move-object/from16 v6, p5

    move-object v7, v10

    move-object/from16 v8, p6

    move-object/from16 v18, v10

    .end local v10    # "afdh":Lcom/android/server/audio/MicFocusControl$MicFocusDeathHandler;
    .local v18, "afdh":Lcom/android/server/audio/MicFocusControl$MicFocusDeathHandler;
    move-object/from16 v10, p0

    invoke-direct/range {v1 .. v10}, Lcom/android/server/audio/MicFocusRequester;-><init>(Landroid/media/MicAttributes;ILandroid/media/IMicFocusDispatcher;Landroid/os/IBinder;Ljava/lang/String;Lcom/android/server/audio/MicFocusControl$MicFocusDeathHandler;Ljava/lang/String;ILcom/android/server/audio/MicFocusControl;)V

    .line 221
    .restart local v0    # "mfr":Lcom/android/server/audio/MicFocusRequester;
    iget-object v1, v11, Lcom/android/server/audio/MicFocusControl;->mFocusStack:Ljava/util/Stack;

    invoke-virtual {v1}, Ljava/util/Stack;->empty()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 222
    const-string v1, "MicFocusControl"

    const-string v2, "FocusStack is empty, return GRANTED directly"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 223
    iget-object v1, v11, Lcom/android/server/audio/MicFocusControl;->mUsedMap:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1, v13, v0}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 224
    iget-object v1, v11, Lcom/android/server/audio/MicFocusControl;->mFocusStack:Ljava/util/Stack;

    invoke-virtual {v1, v0}, Ljava/util/Stack;->push(Ljava/lang/Object;)Ljava/lang/Object;

    .line 225
    invoke-direct/range {p0 .. p0}, Lcom/android/server/audio/MicFocusControl;->notifyTopOfMicFocusStack()V

    .line 226
    monitor-exit v16

    return v17

    .line 228
    :cond_3
    const/4 v1, 0x1

    .line 229
    .local v1, "focusType":I
    iget-object v2, v11, Lcom/android/server/audio/MicFocusControl;->mFocusStack:Ljava/util/Stack;

    invoke-virtual {v2}, Ljava/util/Stack;->iterator()Ljava/util/Iterator;

    move-result-object v2

    .line 230
    .local v2, "mStackIterator":Ljava/util/Iterator;, "Ljava/util/Iterator<Lcom/android/server/audio/MicFocusRequester;>;"
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_5

    .line 231
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/audio/MicFocusRequester;

    .line 232
    .local v3, "req":Lcom/android/server/audio/MicFocusRequester;
    invoke-virtual {v3}, Lcom/android/server/audio/MicFocusRequester;->getMicAttributes()Landroid/media/MicAttributes;

    move-result-object v4

    invoke-virtual {v4}, Landroid/media/MicAttributes;->getUsage()I

    move-result v4

    invoke-virtual/range {p1 .. p1}, Landroid/media/MicAttributes;->getUsage()I

    move-result v5

    invoke-static {v4, v5}, Lcom/android/server/audio/MicFocusControl;->getFocusFromUsage(II)I

    move-result v4

    move v1, v4

    .line 233
    if-nez v1, :cond_4

    .line 234
    const-string v4, "MicFocusControl"

    const-string v5, "focusType equal with MICFOCUS_REJECT"

    invoke-static {v4, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 235
    monitor-exit v16

    return v15

    .line 237
    .end local v3    # "req":Lcom/android/server/audio/MicFocusRequester;
    :cond_4
    goto :goto_0

    .line 238
    :cond_5
    iget-object v3, v11, Lcom/android/server/audio/MicFocusControl;->mFocusStack:Ljava/util/Stack;

    invoke-virtual {v3}, Ljava/util/Stack;->iterator()Ljava/util/Iterator;

    move-result-object v3

    move-object v2, v3

    .line 239
    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_7

    .line 240
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/audio/MicFocusRequester;

    .line 241
    .restart local v3    # "req":Lcom/android/server/audio/MicFocusRequester;
    invoke-virtual {v3}, Lcom/android/server/audio/MicFocusRequester;->getMicAttributes()Landroid/media/MicAttributes;

    move-result-object v4

    invoke-virtual {v4}, Landroid/media/MicAttributes;->getUsage()I

    move-result v4

    invoke-virtual/range {p1 .. p1}, Landroid/media/MicAttributes;->getUsage()I

    move-result v5

    invoke-static {v4, v5}, Lcom/android/server/audio/MicFocusControl;->getFocusFromUsage(II)I

    move-result v4

    move v1, v4

    .line 242
    const/4 v4, 0x3

    if-eq v1, v4, :cond_6

    .line 243
    const-string v4, "MicFocusControl"

    const-string v5, "focusType not equal with MICFOCUS_SHARED"

    invoke-static {v4, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 244
    const/4 v4, -0x1

    invoke-virtual {v3, v4, v3}, Lcom/android/server/audio/MicFocusRequester;->handleFocusLossFromGain(ILcom/android/server/audio/MicFocusRequester;)Z

    .line 245
    invoke-interface {v2}, Ljava/util/Iterator;->remove()V

    .line 247
    .end local v3    # "req":Lcom/android/server/audio/MicFocusRequester;
    :cond_6
    goto :goto_1

    .line 248
    :cond_7
    iget-object v3, v11, Lcom/android/server/audio/MicFocusControl;->mFocusStack:Ljava/util/Stack;

    invoke-virtual {v3, v0}, Ljava/util/Stack;->push(Ljava/lang/Object;)Ljava/lang/Object;

    .line 249
    iget-object v3, v11, Lcom/android/server/audio/MicFocusControl;->mUsedMap:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v3, v13, v0}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 250
    invoke-direct/range {p0 .. p0}, Lcom/android/server/audio/MicFocusControl;->notifyTopOfMicFocusStack()V

    .line 251
    const-string v3, "MicFocusControl"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "mic stack size:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v11, Lcom/android/server/audio/MicFocusControl;->mFocusStack:Ljava/util/Stack;

    invoke-virtual {v5}, Ljava/util/Stack;->size()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 252
    nop

    .end local v0    # "mfr":Lcom/android/server/audio/MicFocusRequester;
    .end local v1    # "focusType":I
    .end local v2    # "mStackIterator":Ljava/util/Iterator;, "Ljava/util/Iterator<Lcom/android/server/audio/MicFocusRequester;>;"
    .end local v18    # "afdh":Lcom/android/server/audio/MicFocusControl$MicFocusDeathHandler;
    monitor-exit v16

    .line 253
    return v17

    .line 213
    .restart local v10    # "afdh":Lcom/android/server/audio/MicFocusControl$MicFocusDeathHandler;
    :catch_0
    move-exception v0

    move-object/from16 v18, v10

    move-object v1, v0

    .end local v10    # "afdh":Lcom/android/server/audio/MicFocusControl$MicFocusDeathHandler;
    .restart local v18    # "afdh":Lcom/android/server/audio/MicFocusControl$MicFocusDeathHandler;
    move-object v0, v1

    .line 215
    .local v0, "e":Landroid/os/RemoteException;
    const-string v1, "MicFocusControl"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "micFocus  requestMicFocus() could not link to "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, " binder death"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 216
    monitor-exit v16

    return v15

    .line 252
    .end local v0    # "e":Landroid/os/RemoteException;
    .end local v18    # "afdh":Lcom/android/server/audio/MicFocusControl$MicFocusDeathHandler;
    :catchall_0
    move-exception v0

    monitor-exit v16
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v0

    .line 189
    :cond_8
    :goto_2
    const-string v0, "MicFocusControl"

    const-string v1, " MicFocus DOA client for requestMicFocus(), aborting."

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 190
    return v15
.end method

.method public setOnMicFocusStackListener(Lcom/android/server/audio/MicFocusControl$OnMicFocusStackListener;)V
    .locals 0
    .param p1, "mListener"    # Lcom/android/server/audio/MicFocusControl$OnMicFocusStackListener;

    .line 82
    iput-object p1, p0, Lcom/android/server/audio/MicFocusControl;->mStackListener:Lcom/android/server/audio/MicFocusControl$OnMicFocusStackListener;

    .line 83
    invoke-direct {p0}, Lcom/android/server/audio/MicFocusControl;->notfiyMicStack()V

    .line 84
    return-void
.end method
