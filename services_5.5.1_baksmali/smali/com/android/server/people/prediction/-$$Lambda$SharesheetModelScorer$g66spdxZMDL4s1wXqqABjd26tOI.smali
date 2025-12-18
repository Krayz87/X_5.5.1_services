.class public final synthetic Lcom/android/server/people/prediction/-$$Lambda$SharesheetModelScorer$g66spdxZMDL4s1wXqqABjd26tOI;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/util/function/ToIntFunction;


# static fields
.field public static final synthetic INSTANCE:Lcom/android/server/people/prediction/-$$Lambda$SharesheetModelScorer$g66spdxZMDL4s1wXqqABjd26tOI;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/android/server/people/prediction/-$$Lambda$SharesheetModelScorer$g66spdxZMDL4s1wXqqABjd26tOI;

    invoke-direct {v0}, Lcom/android/server/people/prediction/-$$Lambda$SharesheetModelScorer$g66spdxZMDL4s1wXqqABjd26tOI;-><init>()V

    sput-object v0, Lcom/android/server/people/prediction/-$$Lambda$SharesheetModelScorer$g66spdxZMDL4s1wXqqABjd26tOI;->INSTANCE:Lcom/android/server/people/prediction/-$$Lambda$SharesheetModelScorer$g66spdxZMDL4s1wXqqABjd26tOI;

    return-void
.end method

.method private synthetic constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final applyAsInt(Ljava/lang/Object;)I
    .locals 0

    check-cast p1, Lcom/android/server/people/prediction/ShareTargetPredictor$ShareTarget;

    invoke-static {p1}, Lcom/android/server/people/prediction/SharesheetModelScorer;->lambda$promoteTopNativeRankedShortcuts$1(Lcom/android/server/people/prediction/ShareTargetPredictor$ShareTarget;)I

    move-result p1

    return p1
.end method
