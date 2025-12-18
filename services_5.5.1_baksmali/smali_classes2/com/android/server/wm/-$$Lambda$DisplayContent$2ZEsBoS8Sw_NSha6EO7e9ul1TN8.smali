.class public final synthetic Lcom/android/server/wm/-$$Lambda$DisplayContent$2ZEsBoS8Sw_NSha6EO7e9ul1TN8;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/util/function/Consumer;


# static fields
.field public static final synthetic INSTANCE:Lcom/android/server/wm/-$$Lambda$DisplayContent$2ZEsBoS8Sw_NSha6EO7e9ul1TN8;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/android/server/wm/-$$Lambda$DisplayContent$2ZEsBoS8Sw_NSha6EO7e9ul1TN8;

    invoke-direct {v0}, Lcom/android/server/wm/-$$Lambda$DisplayContent$2ZEsBoS8Sw_NSha6EO7e9ul1TN8;-><init>()V

    sput-object v0, Lcom/android/server/wm/-$$Lambda$DisplayContent$2ZEsBoS8Sw_NSha6EO7e9ul1TN8;->INSTANCE:Lcom/android/server/wm/-$$Lambda$DisplayContent$2ZEsBoS8Sw_NSha6EO7e9ul1TN8;

    return-void
.end method

.method private synthetic constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 0

    check-cast p1, Lcom/android/server/wm/Task;

    invoke-static {p1}, Lcom/android/server/wm/DisplayContent;->lambda$removeAllTasks$28(Lcom/android/server/wm/Task;)V

    return-void
.end method
