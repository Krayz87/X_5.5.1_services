.class public Lcom/android/server/systemHMI/SystemHMIManagerService$Lifecycle;
.super Lcom/android/server/SystemService;
.source "SystemHMIManagerService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/systemHMI/SystemHMIManagerService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Lifecycle"
.end annotation


# instance fields
.field private mSystemHMIManagerService:Lcom/android/server/systemHMI/SystemHMIManagerService;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;

    .line 242
    invoke-direct {p0, p1}, Lcom/android/server/SystemService;-><init>(Landroid/content/Context;)V

    .line 243
    new-instance v0, Lcom/android/server/systemHMI/SystemHMIManagerService;

    invoke-direct {v0, p1}, Lcom/android/server/systemHMI/SystemHMIManagerService;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/android/server/systemHMI/SystemHMIManagerService$Lifecycle;->mSystemHMIManagerService:Lcom/android/server/systemHMI/SystemHMIManagerService;

    .line 244
    return-void
.end method


# virtual methods
.method public onBootPhase(I)V
    .locals 2
    .param p1, "phase"    # I

    .line 253
    invoke-static {}, Lcom/android/server/systemHMI/SystemHMIManagerService;->access$000()Z

    move-result v0

    if-nez v0, :cond_0

    .line 254
    iget-object v0, p0, Lcom/android/server/systemHMI/SystemHMIManagerService$Lifecycle;->mSystemHMIManagerService:Lcom/android/server/systemHMI/SystemHMIManagerService;

    invoke-static {v0}, Lcom/android/server/systemHMI/SystemHMIManagerService;->access$100(Lcom/android/server/systemHMI/SystemHMIManagerService;)V

    .line 255
    const/4 v0, 0x1

    invoke-static {v0}, Lcom/android/server/systemHMI/SystemHMIManagerService;->access$002(Z)Z

    .line 257
    :cond_0
    const/16 v0, 0x3e8

    if-ne p1, v0, :cond_1

    .line 259
    const-string v0, "SystemHMIManagerService"

    const-string v1, "onBootPhase"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 261
    iget-object v0, p0, Lcom/android/server/systemHMI/SystemHMIManagerService$Lifecycle;->mSystemHMIManagerService:Lcom/android/server/systemHMI/SystemHMIManagerService;

    invoke-static {v0}, Lcom/android/server/systemHMI/SystemHMIManagerService;->access$200(Lcom/android/server/systemHMI/SystemHMIManagerService;)V

    .line 262
    iget-object v0, p0, Lcom/android/server/systemHMI/SystemHMIManagerService$Lifecycle;->mSystemHMIManagerService:Lcom/android/server/systemHMI/SystemHMIManagerService;

    invoke-static {v0}, Lcom/android/server/systemHMI/SystemHMIManagerService;->access$300(Lcom/android/server/systemHMI/SystemHMIManagerService;)V

    .line 264
    :cond_1
    return-void
.end method

.method public onStart()V
    .locals 2

    .line 248
    iget-object v0, p0, Lcom/android/server/systemHMI/SystemHMIManagerService$Lifecycle;->mSystemHMIManagerService:Lcom/android/server/systemHMI/SystemHMIManagerService;

    const-string v1, "systemhmi"

    invoke-virtual {p0, v1, v0}, Lcom/android/server/systemHMI/SystemHMIManagerService$Lifecycle;->publishBinderService(Ljava/lang/String;Landroid/os/IBinder;)V

    .line 249
    return-void
.end method
