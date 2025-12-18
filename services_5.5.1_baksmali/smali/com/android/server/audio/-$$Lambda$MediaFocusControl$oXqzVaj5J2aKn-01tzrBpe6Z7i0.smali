.class public final synthetic Lcom/android/server/audio/-$$Lambda$MediaFocusControl$oXqzVaj5J2aKn-01tzrBpe6Z7i0;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/util/function/Consumer;


# static fields
.field public static final synthetic INSTANCE:Lcom/android/server/audio/-$$Lambda$MediaFocusControl$oXqzVaj5J2aKn-01tzrBpe6Z7i0;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/android/server/audio/-$$Lambda$MediaFocusControl$oXqzVaj5J2aKn-01tzrBpe6Z7i0;

    invoke-direct {v0}, Lcom/android/server/audio/-$$Lambda$MediaFocusControl$oXqzVaj5J2aKn-01tzrBpe6Z7i0;-><init>()V

    sput-object v0, Lcom/android/server/audio/-$$Lambda$MediaFocusControl$oXqzVaj5J2aKn-01tzrBpe6Z7i0;->INSTANCE:Lcom/android/server/audio/-$$Lambda$MediaFocusControl$oXqzVaj5J2aKn-01tzrBpe6Z7i0;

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

    check-cast p1, Lcom/android/server/audio/FocusRequester;

    invoke-static {p1}, Lcom/android/server/audio/MediaFocusControl;->lambda$requestAudioFocus$0(Lcom/android/server/audio/FocusRequester;)V

    return-void
.end method
