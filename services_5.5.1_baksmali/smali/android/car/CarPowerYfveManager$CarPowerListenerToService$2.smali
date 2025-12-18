.class Landroid/car/CarPowerYfveManager$CarPowerListenerToService$2;
.super Ljava/lang/Object;
.source "CarPowerYfveManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Landroid/car/CarPowerYfveManager$CarPowerListenerToService;->onPowerSysStateChangeComplete(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Landroid/car/CarPowerYfveManager$CarPowerListenerToService;

.field final synthetic val$state:I


# direct methods
.method constructor <init>(Landroid/car/CarPowerYfveManager$CarPowerListenerToService;I)V
    .locals 0
    .param p1, "this$1"    # Landroid/car/CarPowerYfveManager$CarPowerListenerToService;

    .line 242
    iput-object p1, p0, Landroid/car/CarPowerYfveManager$CarPowerListenerToService$2;->this$1:Landroid/car/CarPowerYfveManager$CarPowerListenerToService;

    iput p2, p0, Landroid/car/CarPowerYfveManager$CarPowerListenerToService$2;->val$state:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 245
    iget-object v0, p0, Landroid/car/CarPowerYfveManager$CarPowerListenerToService$2;->this$1:Landroid/car/CarPowerYfveManager$CarPowerListenerToService;

    iget-object v0, v0, Landroid/car/CarPowerYfveManager$CarPowerListenerToService;->this$0:Landroid/car/CarPowerYfveManager;

    iget v1, p0, Landroid/car/CarPowerYfveManager$CarPowerListenerToService$2;->val$state:I

    invoke-static {v0, v1}, Landroid/car/CarPowerYfveManager;->access$200(Landroid/car/CarPowerYfveManager;I)V

    .line 246
    return-void
.end method
