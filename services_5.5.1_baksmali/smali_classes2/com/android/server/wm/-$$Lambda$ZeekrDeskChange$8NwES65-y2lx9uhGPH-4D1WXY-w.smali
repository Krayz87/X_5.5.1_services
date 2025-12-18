.class public final synthetic Lcom/android/server/wm/-$$Lambda$ZeekrDeskChange$8NwES65-y2lx9uhGPH-4D1WXY-w;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/util/function/BiPredicate;


# static fields
.field public static final synthetic INSTANCE:Lcom/android/server/wm/-$$Lambda$ZeekrDeskChange$8NwES65-y2lx9uhGPH-4D1WXY-w;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/android/server/wm/-$$Lambda$ZeekrDeskChange$8NwES65-y2lx9uhGPH-4D1WXY-w;

    invoke-direct {v0}, Lcom/android/server/wm/-$$Lambda$ZeekrDeskChange$8NwES65-y2lx9uhGPH-4D1WXY-w;-><init>()V

    sput-object v0, Lcom/android/server/wm/-$$Lambda$ZeekrDeskChange$8NwES65-y2lx9uhGPH-4D1WXY-w;->INSTANCE:Lcom/android/server/wm/-$$Lambda$ZeekrDeskChange$8NwES65-y2lx9uhGPH-4D1WXY-w;

    return-void
.end method

.method private synthetic constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;Ljava/lang/Object;)Z
    .locals 0

    check-cast p1, Lcom/android/server/wm/ZeekrDeskChange;

    check-cast p2, Lcom/android/server/wm/Task;

    invoke-static {p1, p2}, Lcom/android/server/wm/ZeekrDeskChange;->lambda$8NwES65-y2lx9uhGPH-4D1WXY-w(Lcom/android/server/wm/ZeekrDeskChange;Lcom/android/server/wm/Task;)Z

    move-result p1

    return p1
.end method
