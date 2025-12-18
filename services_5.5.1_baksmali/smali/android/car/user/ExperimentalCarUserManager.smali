.class public final Landroid/car/user/ExperimentalCarUserManager;
.super Landroid/car/CarManagerBase;
.source "ExperimentalCarUserManager.java"


# static fields
.field private static final INVALID_USER_ID:I = -0x2710

.field private static final TAG:Ljava/lang/String;


# instance fields
.field private final mService:Landroid/car/ICarUserService;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 48
    const-class v0, Landroid/car/user/ExperimentalCarUserManager;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Landroid/car/user/ExperimentalCarUserManager;->TAG:Ljava/lang/String;

    return-void
.end method

.method constructor <init>(Landroid/car/Car;Landroid/car/ICarUserService;)V
    .locals 0
    .param p1, "car"    # Landroid/car/Car;
    .param p2, "service"    # Landroid/car/ICarUserService;

    .line 65
    invoke-direct {p0, p1}, Landroid/car/CarManagerBase;-><init>(Landroid/car/Car;)V

    .line 67
    iput-object p2, p0, Landroid/car/user/ExperimentalCarUserManager;->mService:Landroid/car/ICarUserService;

    .line 68
    return-void
.end method

.method static synthetic access$000()Ljava/lang/String;
    .locals 1

    .line 46
    sget-object v0, Landroid/car/user/ExperimentalCarUserManager;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method public static from(Landroid/car/user/CarUserManager;)Landroid/car/user/ExperimentalCarUserManager;
    .locals 1
    .param p0, "carUserManager"    # Landroid/car/user/CarUserManager;

    .line 61
    invoke-virtual {p0}, Landroid/car/user/CarUserManager;->newExperimentalCarUserManager()Landroid/car/user/ExperimentalCarUserManager;

    move-result-object v0

    return-object v0
.end method

.method private getUserIdsFromUserInfos(Ljava/util/List;)Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/content/pm/UserInfo;",
            ">;)",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 224
    .local p1, "infos":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/UserInfo;>;"
    new-instance v0, Ljava/util/ArrayList;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 225
    .local v0, "ids":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/pm/UserInfo;

    .line 226
    .local v2, "ui":Landroid/content/pm/UserInfo;
    iget v3, v2, Landroid/content/pm/UserInfo;->id:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 227
    .end local v2    # "ui":Landroid/content/pm/UserInfo;
    goto :goto_0

    .line 228
    :cond_0
    return-object v0
.end method


# virtual methods
.method public createDriver(Ljava/lang/String;Z)Lcom/android/internal/infra/AndroidFuture;
    .locals 5
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "admin"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Z)",
            "Lcom/android/internal/infra/AndroidFuture<",
            "Landroid/car/user/UserCreationResult;",
            ">;"
        }
    .end annotation

    .line 83
    :try_start_0
    iget-object v0, p0, Landroid/car/user/ExperimentalCarUserManager;->mService:Landroid/car/ICarUserService;

    invoke-interface {v0, p1, p2}, Landroid/car/ICarUserService;->createDriver(Ljava/lang/String;Z)Lcom/android/internal/infra/AndroidFuture;

    move-result-object v0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 84
    :catch_0
    move-exception v0

    .line 85
    .local v0, "e":Landroid/os/RemoteException;
    new-instance v1, Lcom/android/internal/infra/AndroidFuture;

    invoke-direct {v1}, Lcom/android/internal/infra/AndroidFuture;-><init>()V

    .line 86
    .local v1, "future":Lcom/android/internal/infra/AndroidFuture;, "Lcom/android/internal/infra/AndroidFuture<Landroid/car/user/UserCreationResult;>;"
    new-instance v2, Landroid/car/user/UserCreationResult;

    const/4 v3, 0x4

    const/4 v4, 0x0

    invoke-direct {v2, v3, v4, v4}, Landroid/car/user/UserCreationResult;-><init>(ILandroid/content/pm/UserInfo;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Lcom/android/internal/infra/AndroidFuture;->complete(Ljava/lang/Object;)Z

    .line 88
    invoke-virtual {p0, v0}, Landroid/car/user/ExperimentalCarUserManager;->handleRemoteExceptionFromCarService(Landroid/os/RemoteException;)V

    .line 89
    return-object v1
.end method

.method public createPassenger(Ljava/lang/String;I)I
    .locals 2
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "driverId"    # I

    .line 107
    :try_start_0
    iget-object v0, p0, Landroid/car/user/ExperimentalCarUserManager;->mService:Landroid/car/ICarUserService;

    invoke-interface {v0, p1, p2}, Landroid/car/ICarUserService;->createPassenger(Ljava/lang/String;I)Landroid/content/pm/UserInfo;

    move-result-object v0

    .line 108
    .local v0, "ui":Landroid/content/pm/UserInfo;
    if-eqz v0, :cond_0

    iget v1, v0, Landroid/content/pm/UserInfo;->id:I
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :cond_0
    const/16 v1, -0x2710

    :goto_0
    return v1

    .line 109
    .end local v0    # "ui":Landroid/content/pm/UserInfo;
    :catch_0
    move-exception v0

    .line 110
    .local v0, "e":Landroid/os/RemoteException;
    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/car/user/ExperimentalCarUserManager;->handleRemoteExceptionFromCarService(Landroid/os/RemoteException;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    return v1
.end method

.method public getAllDrivers()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 157
    :try_start_0
    iget-object v0, p0, Landroid/car/user/ExperimentalCarUserManager;->mService:Landroid/car/ICarUserService;

    invoke-interface {v0}, Landroid/car/ICarUserService;->getAllDrivers()Ljava/util/List;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/car/user/ExperimentalCarUserManager;->getUserIdsFromUserInfos(Ljava/util/List;)Ljava/util/List;

    move-result-object v0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 158
    :catch_0
    move-exception v0

    .line 159
    .local v0, "e":Landroid/os/RemoteException;
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Landroid/car/user/ExperimentalCarUserManager;->handleRemoteExceptionFromCarService(Landroid/os/RemoteException;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    return-object v1
.end method

.method public getPassengers(I)Ljava/util/List;
    .locals 2
    .param p1, "driverId"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 175
    :try_start_0
    iget-object v0, p0, Landroid/car/user/ExperimentalCarUserManager;->mService:Landroid/car/ICarUserService;

    invoke-interface {v0, p1}, Landroid/car/ICarUserService;->getPassengers(I)Ljava/util/List;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/car/user/ExperimentalCarUserManager;->getUserIdsFromUserInfos(Ljava/util/List;)Ljava/util/List;

    move-result-object v0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 176
    :catch_0
    move-exception v0

    .line 177
    .local v0, "e":Landroid/os/RemoteException;
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Landroid/car/user/ExperimentalCarUserManager;->handleRemoteExceptionFromCarService(Landroid/os/RemoteException;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    return-object v1
.end method

.method public onCarDisconnected()V
    .locals 0

    .line 221
    return-void
.end method

.method public startPassenger(II)Z
    .locals 2
    .param p1, "passengerId"    # I
    .param p2, "zoneId"    # I

    .line 194
    :try_start_0
    iget-object v0, p0, Landroid/car/user/ExperimentalCarUserManager;->mService:Landroid/car/ICarUserService;

    invoke-interface {v0, p1, p2}, Landroid/car/ICarUserService;->startPassenger(II)Z

    move-result v0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    .line 195
    :catch_0
    move-exception v0

    .line 196
    .local v0, "e":Landroid/os/RemoteException;
    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Landroid/car/user/ExperimentalCarUserManager;->handleRemoteExceptionFromCarService(Landroid/os/RemoteException;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    return v1
.end method

.method public stopPassenger(I)Z
    .locals 2
    .param p1, "passengerId"    # I

    .line 211
    :try_start_0
    iget-object v0, p0, Landroid/car/user/ExperimentalCarUserManager;->mService:Landroid/car/ICarUserService;

    invoke-interface {v0, p1}, Landroid/car/ICarUserService;->stopPassenger(I)Z

    move-result v0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    .line 212
    :catch_0
    move-exception v0

    .line 213
    .local v0, "e":Landroid/os/RemoteException;
    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Landroid/car/user/ExperimentalCarUserManager;->handleRemoteExceptionFromCarService(Landroid/os/RemoteException;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    return v1
.end method

.method public switchDriver(I)Lcom/android/internal/infra/AndroidFuture;
    .locals 5
    .param p1, "driverId"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Lcom/android/internal/infra/AndroidFuture<",
            "Landroid/car/user/UserSwitchResult;",
            ">;"
        }
    .end annotation

    .line 126
    :try_start_0
    new-instance v0, Landroid/car/user/ExperimentalCarUserManager$1;

    invoke-direct {v0, p0, p1}, Landroid/car/user/ExperimentalCarUserManager$1;-><init>(Landroid/car/user/ExperimentalCarUserManager;I)V

    .line 135
    .local v0, "future":Lcom/android/internal/infra/AndroidFuture;, "Lcom/android/internal/infra/AndroidFuture<Landroid/car/user/UserSwitchResult;>;"
    iget-object v1, p0, Landroid/car/user/ExperimentalCarUserManager;->mService:Landroid/car/ICarUserService;

    invoke-interface {v1, p1, v0}, Landroid/car/ICarUserService;->switchDriver(ILcom/android/internal/infra/AndroidFuture;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 136
    return-object v0

    .line 137
    .end local v0    # "future":Lcom/android/internal/infra/AndroidFuture;, "Lcom/android/internal/infra/AndroidFuture<Landroid/car/user/UserSwitchResult;>;"
    :catch_0
    move-exception v0

    .line 138
    .local v0, "e":Landroid/os/RemoteException;
    new-instance v1, Lcom/android/internal/infra/AndroidFuture;

    invoke-direct {v1}, Lcom/android/internal/infra/AndroidFuture;-><init>()V

    .line 139
    .local v1, "future":Lcom/android/internal/infra/AndroidFuture;, "Lcom/android/internal/infra/AndroidFuture<Landroid/car/user/UserSwitchResult;>;"
    new-instance v2, Landroid/car/user/UserSwitchResult;

    const/4 v3, 0x4

    const/4 v4, 0x0

    invoke-direct {v2, v3, v4}, Landroid/car/user/UserSwitchResult;-><init>(ILjava/lang/String;)V

    invoke-virtual {v1, v2}, Lcom/android/internal/infra/AndroidFuture;->complete(Ljava/lang/Object;)Z

    .line 141
    invoke-virtual {p0, v0}, Landroid/car/user/ExperimentalCarUserManager;->handleRemoteExceptionFromCarService(Landroid/os/RemoteException;)V

    .line 142
    return-object v1
.end method
