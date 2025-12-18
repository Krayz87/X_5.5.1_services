.class public Lcom/android/server/wm/ZeekrDeskChange;
.super Ljava/lang/Object;
.source "ZeekrDeskChange.java"


# static fields
.field private static final TAG:Ljava/lang/String;


# instance fields
.field private final mActivityStartController:Lcom/android/server/wm/ActivityStartController;

.field private final mDefaultTaskDisplayArea:Lcom/android/server/wm/TaskDisplayArea;

.field private final mRecentsFeatureId:Ljava/lang/String;

.field private final mRecentsUid:I

.field private final mService:Lcom/android/server/wm/ActivityTaskManagerService;

.field private final mStackSupervisor:Lcom/android/server/wm/ActivityStackSupervisor;

.field private final mTargetActivityType:I

.field private final mTargetIntent:Landroid/content/Intent;

.field private final mUserId:I

.field private final mWindowManager:Lcom/android/server/wm/WindowManagerService;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 34
    const-class v0, Lcom/android/server/wm/ZeekrDeskChange;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/server/wm/ZeekrDeskChange;->TAG:Ljava/lang/String;

    return-void
.end method

.method constructor <init>(Lcom/android/server/wm/ActivityTaskManagerService;Lcom/android/server/wm/ActivityStackSupervisor;Lcom/android/server/wm/ActivityStartController;Lcom/android/server/wm/WindowManagerService;Landroid/content/Intent;Ljava/lang/String;I)V
    .locals 6
    .param p1, "atm"    # Lcom/android/server/wm/ActivityTaskManagerService;
    .param p2, "stackSupervisor"    # Lcom/android/server/wm/ActivityStackSupervisor;
    .param p3, "activityStartController"    # Lcom/android/server/wm/ActivityStartController;
    .param p4, "wm"    # Lcom/android/server/wm/WindowManagerService;
    .param p5, "targetIntent"    # Landroid/content/Intent;
    .param p6, "recentsFeatureId"    # Ljava/lang/String;
    .param p7, "recentsUid"    # I

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 51
    iput-object p1, p0, Lcom/android/server/wm/ZeekrDeskChange;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    .line 52
    iput-object p2, p0, Lcom/android/server/wm/ZeekrDeskChange;->mStackSupervisor:Lcom/android/server/wm/ActivityStackSupervisor;

    .line 53
    iget-object v0, p1, Lcom/android/server/wm/ActivityTaskManagerService;->mRootWindowContainer:Lcom/android/server/wm/RootWindowContainer;

    invoke-virtual {v0}, Lcom/android/server/wm/RootWindowContainer;->getDefaultTaskDisplayArea()Lcom/android/server/wm/TaskDisplayArea;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wm/ZeekrDeskChange;->mDefaultTaskDisplayArea:Lcom/android/server/wm/TaskDisplayArea;

    .line 54
    iput-object p3, p0, Lcom/android/server/wm/ZeekrDeskChange;->mActivityStartController:Lcom/android/server/wm/ActivityStartController;

    .line 55
    iput-object p4, p0, Lcom/android/server/wm/ZeekrDeskChange;->mWindowManager:Lcom/android/server/wm/WindowManagerService;

    .line 56
    iput-object p5, p0, Lcom/android/server/wm/ZeekrDeskChange;->mTargetIntent:Landroid/content/Intent;

    .line 57
    invoke-virtual {p1}, Lcom/android/server/wm/ActivityTaskManagerService;->getCurrentUserId()I

    move-result v0

    iput v0, p0, Lcom/android/server/wm/ZeekrDeskChange;->mUserId:I

    .line 58
    iput-object p6, p0, Lcom/android/server/wm/ZeekrDeskChange;->mRecentsFeatureId:Ljava/lang/String;

    .line 59
    iput p7, p0, Lcom/android/server/wm/ZeekrDeskChange;->mRecentsUid:I

    .line 62
    invoke-virtual {p5}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v0

    const/4 v1, 0x1

    const/4 v2, 0x2

    if-eqz v0, :cond_0

    invoke-virtual {p5}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v0

    const-string v3, "com.zeekr.automap"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 63
    move v0, v1

    goto :goto_0

    :cond_0
    move v0, v2

    :goto_0
    iput v0, p0, Lcom/android/server/wm/ZeekrDeskChange;->mTargetActivityType:I

    .line 65
    iget-object v3, p0, Lcom/android/server/wm/ZeekrDeskChange;->mDefaultTaskDisplayArea:Lcom/android/server/wm/TaskDisplayArea;

    iget-object v4, p0, Lcom/android/server/wm/ZeekrDeskChange;->mTargetIntent:Landroid/content/Intent;

    const/4 v5, 0x0

    invoke-virtual {v3, v5, v0, v4}, Lcom/android/server/wm/TaskDisplayArea;->getStack(IILandroid/content/Intent;)Lcom/android/server/wm/ActivityStack;

    move-result-object v0

    .line 69
    .local v0, "targetStack":Lcom/android/server/wm/ActivityStack;
    if-eqz v0, :cond_1

    .line 70
    invoke-direct {p0, v0}, Lcom/android/server/wm/ZeekrDeskChange;->getTargetActivity(Lcom/android/server/wm/ActivityStack;)Lcom/android/server/wm/ActivityRecord;

    move-result-object v3

    goto :goto_1

    .line 71
    :cond_1
    const/4 v3, 0x0

    :goto_1
    nop

    .line 73
    .local v3, "targetActivity":Lcom/android/server/wm/ActivityRecord;
    iget v4, p0, Lcom/android/server/wm/ZeekrDeskChange;->mTargetActivityType:I

    if-ne v4, v2, :cond_2

    if-nez v3, :cond_2

    .line 74
    iget-object v2, p0, Lcom/android/server/wm/ZeekrDeskChange;->mDefaultTaskDisplayArea:Lcom/android/server/wm/TaskDisplayArea;

    iget-object v4, p0, Lcom/android/server/wm/ZeekrDeskChange;->mTargetIntent:Landroid/content/Intent;

    invoke-virtual {v2, v5, v1, v4}, Lcom/android/server/wm/TaskDisplayArea;->getStack(IILandroid/content/Intent;)Lcom/android/server/wm/ActivityStack;

    move-result-object v0

    .line 76
    invoke-direct {p0, v0}, Lcom/android/server/wm/ZeekrDeskChange;->getTargetActivity(Lcom/android/server/wm/ActivityStack;)Lcom/android/server/wm/ActivityRecord;

    move-result-object v3

    .line 79
    :cond_2
    if-nez v3, :cond_3

    .line 80
    const-string v1, "startActivity_noTargetActivity"

    invoke-direct {p0, v1}, Lcom/android/server/wm/ZeekrDeskChange;->startActivityInBackground(Ljava/lang/String;)V

    .line 82
    :cond_3
    return-void
.end method

.method private getTargetActivity(Lcom/android/server/wm/ActivityStack;)Lcom/android/server/wm/ActivityRecord;
    .locals 3
    .param p1, "targetStack"    # Lcom/android/server/wm/ActivityStack;

    .line 192
    const/4 v0, 0x0

    if-nez p1, :cond_0

    .line 193
    return-object v0

    .line 196
    :cond_0
    sget-object v1, Lcom/android/server/wm/-$$Lambda$ZeekrDeskChange$8NwES65-y2lx9uhGPH-4D1WXY-w;->INSTANCE:Lcom/android/server/wm/-$$Lambda$ZeekrDeskChange$8NwES65-y2lx9uhGPH-4D1WXY-w;

    const-class v2, Lcom/android/server/wm/Task;

    .line 197
    invoke-static {v2}, Lcom/android/internal/util/function/pooled/PooledLambda;->__(Ljava/lang/Class;)Lcom/android/internal/util/function/pooled/ArgumentPlaceholder;

    move-result-object v2

    .line 196
    invoke-static {v1, p0, v2}, Lcom/android/internal/util/function/pooled/PooledLambda;->obtainPredicate(Ljava/util/function/BiPredicate;Ljava/lang/Object;Lcom/android/internal/util/function/pooled/ArgumentPlaceholder;)Lcom/android/internal/util/function/pooled/PooledPredicate;

    move-result-object v1

    .line 198
    .local v1, "p":Lcom/android/internal/util/function/pooled/PooledPredicate;
    invoke-virtual {p1, v1}, Lcom/android/server/wm/ActivityStack;->getTask(Ljava/util/function/Predicate;)Lcom/android/server/wm/Task;

    move-result-object v2

    .line 199
    .local v2, "task":Lcom/android/server/wm/Task;
    invoke-interface {v1}, Lcom/android/internal/util/function/pooled/PooledPredicate;->recycle()V

    .line 200
    if-eqz v2, :cond_1

    invoke-virtual {v2}, Lcom/android/server/wm/Task;->getTopNonFinishingActivity()Lcom/android/server/wm/ActivityRecord;

    move-result-object v0

    :cond_1
    return-object v0
.end method

.method private getTopNonAlwaysOnTopStack()Lcom/android/server/wm/ActivityStack;
    .locals 3

    .line 177
    iget-object v0, p0, Lcom/android/server/wm/ZeekrDeskChange;->mDefaultTaskDisplayArea:Lcom/android/server/wm/TaskDisplayArea;

    invoke-virtual {v0}, Lcom/android/server/wm/TaskDisplayArea;->getStackCount()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    .local v0, "i":I
    :goto_0
    if-ltz v0, :cond_1

    .line 178
    iget-object v1, p0, Lcom/android/server/wm/ZeekrDeskChange;->mDefaultTaskDisplayArea:Lcom/android/server/wm/TaskDisplayArea;

    invoke-virtual {v1, v0}, Lcom/android/server/wm/TaskDisplayArea;->getStackAt(I)Lcom/android/server/wm/ActivityStack;

    move-result-object v1

    .line 179
    .local v1, "s":Lcom/android/server/wm/ActivityStack;
    invoke-virtual {v1}, Lcom/android/server/wm/ActivityStack;->getWindowConfiguration()Landroid/app/WindowConfiguration;

    move-result-object v2

    invoke-virtual {v2}, Landroid/app/WindowConfiguration;->isAlwaysOnTop()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 180
    nop

    .line 177
    .end local v1    # "s":Lcom/android/server/wm/ActivityStack;
    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    .line 182
    .restart local v1    # "s":Lcom/android/server/wm/ActivityStack;
    :cond_0
    return-object v1

    .line 184
    .end local v0    # "i":I
    .end local v1    # "s":Lcom/android/server/wm/ActivityStack;
    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method public static synthetic lambda$8NwES65-y2lx9uhGPH-4D1WXY-w(Lcom/android/server/wm/ZeekrDeskChange;Lcom/android/server/wm/Task;)Z
    .locals 0

    invoke-direct {p0, p1}, Lcom/android/server/wm/ZeekrDeskChange;->matchesTarget(Lcom/android/server/wm/Task;)Z

    move-result p0

    return p0
.end method

.method private matchesTarget(Lcom/android/server/wm/Task;)Z
    .locals 2
    .param p1, "task"    # Lcom/android/server/wm/Task;

    .line 204
    iget v0, p1, Lcom/android/server/wm/Task;->mUserId:I

    iget v1, p0, Lcom/android/server/wm/ZeekrDeskChange;->mUserId:I

    if-ne v0, v1, :cond_0

    .line 205
    invoke-virtual {p1}, Lcom/android/server/wm/Task;->getBaseIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wm/ZeekrDeskChange;->mTargetIntent:Landroid/content/Intent;

    invoke-virtual {v1}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/ComponentName;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 204
    :goto_0
    return v0
.end method

.method private startActivityInBackground(Ljava/lang/String;)V
    .locals 3
    .param p1, "reason"    # Ljava/lang/String;

    .line 209
    invoke-static {}, Landroid/app/ActivityOptions;->makeBasic()Landroid/app/ActivityOptions;

    move-result-object v0

    .line 210
    .local v0, "options":Landroid/app/ActivityOptions;
    iget v1, p0, Lcom/android/server/wm/ZeekrDeskChange;->mTargetActivityType:I

    invoke-virtual {v0, v1}, Landroid/app/ActivityOptions;->setLaunchActivityType(I)V

    .line 211
    invoke-virtual {v0}, Landroid/app/ActivityOptions;->setAvoidMoveToFront()V

    .line 212
    iget-object v1, p0, Lcom/android/server/wm/ZeekrDeskChange;->mTargetIntent:Landroid/content/Intent;

    const/high16 v2, 0x10010000

    invoke-virtual {v1, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 214
    iget-object v1, p0, Lcom/android/server/wm/ZeekrDeskChange;->mActivityStartController:Lcom/android/server/wm/ActivityStartController;

    iget-object v2, p0, Lcom/android/server/wm/ZeekrDeskChange;->mTargetIntent:Landroid/content/Intent;

    .line 215
    invoke-virtual {v1, v2, p1}, Lcom/android/server/wm/ActivityStartController;->obtainStarter(Landroid/content/Intent;Ljava/lang/String;)Lcom/android/server/wm/ActivityStarter;

    move-result-object v1

    iget v2, p0, Lcom/android/server/wm/ZeekrDeskChange;->mRecentsUid:I

    .line 216
    invoke-virtual {v1, v2}, Lcom/android/server/wm/ActivityStarter;->setCallingUid(I)Lcom/android/server/wm/ActivityStarter;

    move-result-object v1

    iget-object v2, p0, Lcom/android/server/wm/ZeekrDeskChange;->mRecentsFeatureId:Ljava/lang/String;

    .line 218
    invoke-virtual {v1, v2}, Lcom/android/server/wm/ActivityStarter;->setCallingFeatureId(Ljava/lang/String;)Lcom/android/server/wm/ActivityStarter;

    move-result-object v1

    new-instance v2, Lcom/android/server/wm/SafeActivityOptions;

    invoke-direct {v2, v0}, Lcom/android/server/wm/SafeActivityOptions;-><init>(Landroid/app/ActivityOptions;)V

    .line 219
    invoke-virtual {v1, v2}, Lcom/android/server/wm/ActivityStarter;->setActivityOptions(Lcom/android/server/wm/SafeActivityOptions;)Lcom/android/server/wm/ActivityStarter;

    move-result-object v1

    iget v2, p0, Lcom/android/server/wm/ZeekrDeskChange;->mUserId:I

    .line 220
    invoke-virtual {v1, v2}, Lcom/android/server/wm/ActivityStarter;->setUserId(I)Lcom/android/server/wm/ActivityStarter;

    move-result-object v1

    .line 221
    invoke-virtual {v1}, Lcom/android/server/wm/ActivityStarter;->execute()I

    .line 222
    return-void
.end method


# virtual methods
.method public synthetic lambda$startChangeDesk$0$ZeekrDeskChange()V
    .locals 11

    .line 87
    const-wide/16 v0, 0x20

    const-string v2, "RecentsAnimation#onAnimationFinished_inSurfaceTransaction"

    invoke-static {v0, v1, v2}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    .line 89
    iget-object v2, p0, Lcom/android/server/wm/ZeekrDeskChange;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    invoke-virtual {v2}, Lcom/android/server/wm/ActivityTaskManagerService;->deferWindowLayout()V

    .line 92
    :try_start_0
    iget-object v2, p0, Lcom/android/server/wm/ZeekrDeskChange;->mDefaultTaskDisplayArea:Lcom/android/server/wm/TaskDisplayArea;

    iget v3, p0, Lcom/android/server/wm/ZeekrDeskChange;->mTargetActivityType:I

    iget-object v4, p0, Lcom/android/server/wm/ZeekrDeskChange;->mTargetIntent:Landroid/content/Intent;

    const/4 v5, 0x0

    invoke-virtual {v2, v5, v3, v4}, Lcom/android/server/wm/TaskDisplayArea;->getStack(IILandroid/content/Intent;)Lcom/android/server/wm/ActivityStack;

    move-result-object v2

    .line 96
    .local v2, "targetStack":Lcom/android/server/wm/ActivityStack;
    const/4 v3, 0x0

    if-eqz v2, :cond_0

    .line 97
    invoke-direct {p0, v2}, Lcom/android/server/wm/ZeekrDeskChange;->getTargetActivity(Lcom/android/server/wm/ActivityStack;)Lcom/android/server/wm/ActivityRecord;

    move-result-object v4

    goto :goto_0

    .line 98
    :cond_0
    move-object v4, v3

    :goto_0
    nop

    .line 100
    .local v4, "targetActivity":Lcom/android/server/wm/ActivityRecord;
    iget v6, p0, Lcom/android/server/wm/ZeekrDeskChange;->mTargetActivityType:I

    const/4 v7, 0x2

    const/4 v8, 0x1

    if-ne v6, v7, :cond_1

    if-nez v4, :cond_1

    .line 101
    iget-object v6, p0, Lcom/android/server/wm/ZeekrDeskChange;->mDefaultTaskDisplayArea:Lcom/android/server/wm/TaskDisplayArea;

    iget-object v7, p0, Lcom/android/server/wm/ZeekrDeskChange;->mTargetIntent:Landroid/content/Intent;

    invoke-virtual {v6, v5, v8, v7}, Lcom/android/server/wm/TaskDisplayArea;->getStack(IILandroid/content/Intent;)Lcom/android/server/wm/ActivityStack;

    move-result-object v6

    move-object v2, v6

    .line 103
    invoke-direct {p0, v2}, Lcom/android/server/wm/ZeekrDeskChange;->getTargetActivity(Lcom/android/server/wm/ActivityStack;)Lcom/android/server/wm/ActivityRecord;

    move-result-object v6

    move-object v4, v6

    .line 106
    :cond_1
    if-nez v4, :cond_3

    .line 107
    sget-object v3, Lcom/android/server/wm/ZeekrDeskChange;->TAG:Ljava/lang/String;

    const-string v5, "TargetActivity not found"

    invoke-static {v3, v5}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 160
    iget-object v3, p0, Lcom/android/server/wm/ZeekrDeskChange;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    invoke-virtual {v3}, Lcom/android/server/wm/ActivityTaskManagerService;->continueWindowLayout()V

    .line 164
    iget-object v3, p0, Lcom/android/server/wm/ZeekrDeskChange;->mWindowManager:Lcom/android/server/wm/WindowManagerService;

    iget-object v3, v3, Lcom/android/server/wm/WindowManagerService;->mRoot:Lcom/android/server/wm/RootWindowContainer;

    invoke-virtual {v3}, Lcom/android/server/wm/RootWindowContainer;->isLayoutNeeded()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 165
    iget-object v3, p0, Lcom/android/server/wm/ZeekrDeskChange;->mWindowManager:Lcom/android/server/wm/WindowManagerService;

    iget-object v3, v3, Lcom/android/server/wm/WindowManagerService;->mRoot:Lcom/android/server/wm/RootWindowContainer;

    invoke-virtual {v3}, Lcom/android/server/wm/RootWindowContainer;->performSurfacePlacement()V

    .line 167
    :cond_2
    invoke-static {v0, v1}, Landroid/os/Trace;->traceEnd(J)V

    .line 108
    return-void

    .line 111
    :cond_3
    if-eqz v4, :cond_5

    .line 112
    :try_start_1
    invoke-static {v2}, Lcom/android/server/wm/TaskDisplayArea;->getStackAbove(Lcom/android/server/wm/ActivityStack;)Lcom/android/server/wm/ActivityStack;

    move-result-object v6

    .line 113
    .local v6, "restoreTargetBehindStack":Lcom/android/server/wm/ActivityStack;
    if-nez v6, :cond_5

    .line 114
    sget-object v3, Lcom/android/server/wm/ZeekrDeskChange;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "No stack above target stack:"

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v5}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 160
    iget-object v3, p0, Lcom/android/server/wm/ZeekrDeskChange;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    invoke-virtual {v3}, Lcom/android/server/wm/ActivityTaskManagerService;->continueWindowLayout()V

    .line 164
    iget-object v3, p0, Lcom/android/server/wm/ZeekrDeskChange;->mWindowManager:Lcom/android/server/wm/WindowManagerService;

    iget-object v3, v3, Lcom/android/server/wm/WindowManagerService;->mRoot:Lcom/android/server/wm/RootWindowContainer;

    invoke-virtual {v3}, Lcom/android/server/wm/RootWindowContainer;->isLayoutNeeded()Z

    move-result v3

    if-eqz v3, :cond_4

    .line 165
    iget-object v3, p0, Lcom/android/server/wm/ZeekrDeskChange;->mWindowManager:Lcom/android/server/wm/WindowManagerService;

    iget-object v3, v3, Lcom/android/server/wm/WindowManagerService;->mRoot:Lcom/android/server/wm/RootWindowContainer;

    invoke-virtual {v3}, Lcom/android/server/wm/RootWindowContainer;->performSurfacePlacement()V

    .line 167
    :cond_4
    invoke-static {v0, v1}, Landroid/os/Trace;->traceEnd(J)V

    .line 116
    return-void

    .line 120
    .end local v6    # "restoreTargetBehindStack":Lcom/android/server/wm/ActivityStack;
    :cond_5
    :try_start_2
    invoke-virtual {v4}, Lcom/android/server/wm/ActivityRecord;->getDisplayArea()Lcom/android/server/wm/TaskDisplayArea;

    move-result-object v6

    .line 121
    .local v6, "taskDisplayArea":Lcom/android/server/wm/TaskDisplayArea;
    invoke-virtual {v6}, Lcom/android/server/wm/TaskDisplayArea;->getTopStack()Lcom/android/server/wm/ActivityStack;

    move-result-object v7

    invoke-virtual {v7}, Lcom/android/server/wm/ActivityStack;->getTopNonFinishingActivity()Lcom/android/server/wm/ActivityRecord;

    move-result-object v7

    .line 122
    .local v7, "currentTopActivity":Lcom/android/server/wm/ActivityRecord;
    if-eqz v7, :cond_8

    const-string v9, "com.zeekr.automap"

    iget-object v10, v7, Lcom/android/server/wm/ActivityRecord;->packageName:Ljava/lang/String;

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_6

    const-string v9, "ecarx.launcher3"

    iget-object v10, v7, Lcom/android/server/wm/ActivityRecord;->packageName:Ljava/lang/String;

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_8

    .line 124
    :cond_6
    sget-object v3, Lcom/android/server/wm/ZeekrDeskChange;->TAG:Ljava/lang/String;

    const-string v5, "Desk is on top,launcher app do the desk change"

    invoke-static {v3, v5}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 160
    iget-object v3, p0, Lcom/android/server/wm/ZeekrDeskChange;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    invoke-virtual {v3}, Lcom/android/server/wm/ActivityTaskManagerService;->continueWindowLayout()V

    .line 164
    iget-object v3, p0, Lcom/android/server/wm/ZeekrDeskChange;->mWindowManager:Lcom/android/server/wm/WindowManagerService;

    iget-object v3, v3, Lcom/android/server/wm/WindowManagerService;->mRoot:Lcom/android/server/wm/RootWindowContainer;

    invoke-virtual {v3}, Lcom/android/server/wm/RootWindowContainer;->isLayoutNeeded()Z

    move-result v3

    if-eqz v3, :cond_7

    .line 165
    iget-object v3, p0, Lcom/android/server/wm/ZeekrDeskChange;->mWindowManager:Lcom/android/server/wm/WindowManagerService;

    iget-object v3, v3, Lcom/android/server/wm/WindowManagerService;->mRoot:Lcom/android/server/wm/RootWindowContainer;

    invoke-virtual {v3}, Lcom/android/server/wm/RootWindowContainer;->performSurfacePlacement()V

    .line 167
    :cond_7
    invoke-static {v0, v1}, Landroid/os/Trace;->traceEnd(J)V

    .line 125
    return-void

    .line 128
    :cond_8
    :try_start_3
    const-string v9, "persist.sys.zeekr.home"

    iget-object v10, p0, Lcom/android/server/wm/ZeekrDeskChange;->mTargetIntent:Landroid/content/Intent;

    invoke-virtual {v10}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v10

    invoke-virtual {v10}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 131
    iput-boolean v5, v4, Lcom/android/server/wm/ActivityRecord;->mLaunchTaskBehind:Z

    .line 134
    iget-object v9, p0, Lcom/android/server/wm/ZeekrDeskChange;->mStackSupervisor:Lcom/android/server/wm/ActivityStackSupervisor;

    iget-object v9, v9, Lcom/android/server/wm/ActivityStackSupervisor;->mNoAnimActivities:Ljava/util/ArrayList;

    invoke-virtual {v9, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 137
    nop

    .line 138
    invoke-virtual {v6}, Lcom/android/server/wm/TaskDisplayArea;->getTopStack()Lcom/android/server/wm/ActivityStack;

    move-result-object v9

    .line 137
    invoke-virtual {v6, v2, v9}, Lcom/android/server/wm/TaskDisplayArea;->moveStackBehindStack(Lcom/android/server/wm/ActivityStack;Lcom/android/server/wm/ActivityStack;)V

    .line 140
    iget-object v9, p0, Lcom/android/server/wm/ZeekrDeskChange;->mWindowManager:Lcom/android/server/wm/WindowManagerService;

    invoke-virtual {v9, v5, v5}, Lcom/android/server/wm/WindowManagerService;->prepareAppTransition(IZ)V

    .line 141
    iget-object v9, p0, Lcom/android/server/wm/ZeekrDeskChange;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    iget-object v9, v9, Lcom/android/server/wm/ActivityTaskManagerService;->mRootWindowContainer:Lcom/android/server/wm/RootWindowContainer;

    invoke-virtual {v9, v3, v5, v5}, Lcom/android/server/wm/RootWindowContainer;->ensureActivitiesVisible(Lcom/android/server/wm/ActivityRecord;IZ)V

    .line 142
    iget-object v3, p0, Lcom/android/server/wm/ZeekrDeskChange;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    iget-object v3, v3, Lcom/android/server/wm/ActivityTaskManagerService;->mRootWindowContainer:Lcom/android/server/wm/RootWindowContainer;

    invoke-virtual {v3}, Lcom/android/server/wm/RootWindowContainer;->resumeFocusedStacksTopActivities()Z

    .line 146
    iget-object v3, p0, Lcom/android/server/wm/ZeekrDeskChange;->mWindowManager:Lcom/android/server/wm/WindowManagerService;

    invoke-virtual {v3}, Lcom/android/server/wm/WindowManagerService;->executeAppTransition()V

    .line 148
    invoke-virtual {v2}, Lcom/android/server/wm/ActivityStack;->getRootTask()Lcom/android/server/wm/Task;

    move-result-object v3

    .line 149
    .local v3, "rootTask":Lcom/android/server/wm/Task;
    invoke-virtual {v3}, Lcom/android/server/wm/Task;->isOrganized()Z

    move-result v5

    if-eqz v5, :cond_9

    .line 152
    iget-object v5, p0, Lcom/android/server/wm/ZeekrDeskChange;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    iget-object v5, v5, Lcom/android/server/wm/ActivityTaskManagerService;->mTaskOrganizerController:Lcom/android/server/wm/TaskOrganizerController;

    invoke-virtual {v5, v3, v8}, Lcom/android/server/wm/TaskOrganizerController;->dispatchTaskInfoChanged(Lcom/android/server/wm/Task;Z)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 160
    .end local v2    # "targetStack":Lcom/android/server/wm/ActivityStack;
    .end local v3    # "rootTask":Lcom/android/server/wm/Task;
    .end local v4    # "targetActivity":Lcom/android/server/wm/ActivityRecord;
    .end local v6    # "taskDisplayArea":Lcom/android/server/wm/TaskDisplayArea;
    .end local v7    # "currentTopActivity":Lcom/android/server/wm/ActivityRecord;
    :cond_9
    iget-object v2, p0, Lcom/android/server/wm/ZeekrDeskChange;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    invoke-virtual {v2}, Lcom/android/server/wm/ActivityTaskManagerService;->continueWindowLayout()V

    .line 164
    iget-object v2, p0, Lcom/android/server/wm/ZeekrDeskChange;->mWindowManager:Lcom/android/server/wm/WindowManagerService;

    iget-object v2, v2, Lcom/android/server/wm/WindowManagerService;->mRoot:Lcom/android/server/wm/RootWindowContainer;

    invoke-virtual {v2}, Lcom/android/server/wm/RootWindowContainer;->isLayoutNeeded()Z

    move-result v2

    if-eqz v2, :cond_a

    .line 165
    iget-object v2, p0, Lcom/android/server/wm/ZeekrDeskChange;->mWindowManager:Lcom/android/server/wm/WindowManagerService;

    iget-object v2, v2, Lcom/android/server/wm/WindowManagerService;->mRoot:Lcom/android/server/wm/RootWindowContainer;

    invoke-virtual {v2}, Lcom/android/server/wm/RootWindowContainer;->performSurfacePlacement()V

    .line 167
    :cond_a
    invoke-static {v0, v1}, Landroid/os/Trace;->traceEnd(J)V

    .line 168
    nop

    .line 169
    return-void

    .line 160
    :catchall_0
    move-exception v2

    goto :goto_1

    .line 155
    :catch_0
    move-exception v2

    .line 156
    .local v2, "e":Ljava/lang/Exception;
    :try_start_4
    sget-object v3, Lcom/android/server/wm/ZeekrDeskChange;->TAG:Ljava/lang/String;

    const-string v4, "Failed to change desk"

    invoke-static {v3, v4, v2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 157
    invoke-virtual {v2}, Ljava/lang/Exception;->printStackTrace()V

    .line 158
    nop

    .end local p0    # "this":Lcom/android/server/wm/ZeekrDeskChange;
    throw v2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 160
    .end local v2    # "e":Ljava/lang/Exception;
    .restart local p0    # "this":Lcom/android/server/wm/ZeekrDeskChange;
    :goto_1
    iget-object v3, p0, Lcom/android/server/wm/ZeekrDeskChange;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    invoke-virtual {v3}, Lcom/android/server/wm/ActivityTaskManagerService;->continueWindowLayout()V

    .line 164
    iget-object v3, p0, Lcom/android/server/wm/ZeekrDeskChange;->mWindowManager:Lcom/android/server/wm/WindowManagerService;

    iget-object v3, v3, Lcom/android/server/wm/WindowManagerService;->mRoot:Lcom/android/server/wm/RootWindowContainer;

    invoke-virtual {v3}, Lcom/android/server/wm/RootWindowContainer;->isLayoutNeeded()Z

    move-result v3

    if-eqz v3, :cond_b

    .line 165
    iget-object v3, p0, Lcom/android/server/wm/ZeekrDeskChange;->mWindowManager:Lcom/android/server/wm/WindowManagerService;

    iget-object v3, v3, Lcom/android/server/wm/WindowManagerService;->mRoot:Lcom/android/server/wm/RootWindowContainer;

    invoke-virtual {v3}, Lcom/android/server/wm/RootWindowContainer;->performSurfacePlacement()V

    .line 167
    :cond_b
    invoke-static {v0, v1}, Landroid/os/Trace;->traceEnd(J)V

    .line 168
    throw v2
.end method

.method startChangeDesk()V
    .locals 3

    .line 85
    iget-object v0, p0, Lcom/android/server/wm/ZeekrDeskChange;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    iget-object v0, v0, Lcom/android/server/wm/ActivityTaskManagerService;->mGlobalLock:Lcom/android/server/wm/WindowManagerGlobalLock;

    monitor-enter v0

    :try_start_0
    invoke-static {}, Lcom/android/server/wm/WindowManagerService;->boostPriorityForLockedSection()V

    .line 86
    iget-object v1, p0, Lcom/android/server/wm/ZeekrDeskChange;->mWindowManager:Lcom/android/server/wm/WindowManagerService;

    new-instance v2, Lcom/android/server/wm/-$$Lambda$ZeekrDeskChange$6W2nEx53PgMsiOvp8PJNqsRT1Qo;

    invoke-direct {v2, p0}, Lcom/android/server/wm/-$$Lambda$ZeekrDeskChange$6W2nEx53PgMsiOvp8PJNqsRT1Qo;-><init>(Lcom/android/server/wm/ZeekrDeskChange;)V

    invoke-virtual {v1, v2}, Lcom/android/server/wm/WindowManagerService;->inSurfaceTransaction(Ljava/lang/Runnable;)V

    .line 170
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-static {}, Lcom/android/server/wm/WindowManagerService;->resetPriorityAfterLockedSection()V

    .line 171
    return-void

    .line 170
    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    invoke-static {}, Lcom/android/server/wm/WindowManagerService;->resetPriorityAfterLockedSection()V

    throw v1
.end method
