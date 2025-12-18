.class Landroid/car/content/pm/CarAppBlockingPolicyService$ICarAppBlockingPolicyImpl;
.super Landroid/car/content/pm/ICarAppBlockingPolicy$Stub;
.source "CarAppBlockingPolicyService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/content/pm/CarAppBlockingPolicyService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ICarAppBlockingPolicyImpl"
.end annotation


# instance fields
.field final synthetic this$0:Landroid/car/content/pm/CarAppBlockingPolicyService;


# direct methods
.method private constructor <init>(Landroid/car/content/pm/CarAppBlockingPolicyService;)V
    .locals 0

    .line 71
    iput-object p1, p0, Landroid/car/content/pm/CarAppBlockingPolicyService$ICarAppBlockingPolicyImpl;->this$0:Landroid/car/content/pm/CarAppBlockingPolicyService;

    invoke-direct {p0}, Landroid/car/content/pm/ICarAppBlockingPolicy$Stub;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Landroid/car/content/pm/CarAppBlockingPolicyService;Landroid/car/content/pm/CarAppBlockingPolicyService$1;)V
    .locals 0
    .param p1, "x0"    # Landroid/car/content/pm/CarAppBlockingPolicyService;
    .param p2, "x1"    # Landroid/car/content/pm/CarAppBlockingPolicyService$1;

    .line 71
    invoke-direct {p0, p1}, Landroid/car/content/pm/CarAppBlockingPolicyService$ICarAppBlockingPolicyImpl;-><init>(Landroid/car/content/pm/CarAppBlockingPolicyService;)V

    return-void
.end method


# virtual methods
.method public setAppBlockingPolicySetter(Landroid/car/content/pm/ICarAppBlockingPolicySetter;)V
    .locals 3
    .param p1, "setter"    # Landroid/car/content/pm/ICarAppBlockingPolicySetter;

    .line 75
    invoke-static {}, Landroid/car/content/pm/CarAppBlockingPolicyService;->access$100()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "setAppBlockingPolicySetter will set policy"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 76
    iget-object v0, p0, Landroid/car/content/pm/CarAppBlockingPolicyService$ICarAppBlockingPolicyImpl;->this$0:Landroid/car/content/pm/CarAppBlockingPolicyService;

    invoke-virtual {v0}, Landroid/car/content/pm/CarAppBlockingPolicyService;->getAppBlockingPolicy()Landroid/car/content/pm/CarAppBlockingPolicy;

    move-result-object v0

    .line 78
    .local v0, "policy":Landroid/car/content/pm/CarAppBlockingPolicy;
    :try_start_0
    invoke-interface {p1, v0}, Landroid/car/content/pm/ICarAppBlockingPolicySetter;->setAppBlockingPolicy(Landroid/car/content/pm/CarAppBlockingPolicy;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 81
    goto :goto_0

    .line 79
    :catch_0
    move-exception v1

    .line 80
    .local v1, "e":Landroid/os/RemoteException;
    iget-object v2, p0, Landroid/car/content/pm/CarAppBlockingPolicyService$ICarAppBlockingPolicyImpl;->this$0:Landroid/car/content/pm/CarAppBlockingPolicyService;

    invoke-static {v2, v1}, Landroid/car/Car;->handleRemoteExceptionFromCarService(Landroid/app/Service;Landroid/os/RemoteException;)V

    .line 82
    .end local v1    # "e":Landroid/os/RemoteException;
    :goto_0
    return-void
.end method
