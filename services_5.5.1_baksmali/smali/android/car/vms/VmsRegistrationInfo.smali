.class public Landroid/car/vms/VmsRegistrationInfo;
.super Ljava/lang/Object;
.source "VmsRegistrationInfo.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Landroid/car/vms/VmsRegistrationInfo;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private mAvailableLayers:Landroid/car/vms/VmsAvailableLayers;

.field private mSubscriptionState:Landroid/car/vms/VmsSubscriptionState;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 143
    new-instance v0, Landroid/car/vms/VmsRegistrationInfo$1;

    invoke-direct {v0}, Landroid/car/vms/VmsRegistrationInfo$1;-><init>()V

    sput-object v0, Landroid/car/vms/VmsRegistrationInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>(Landroid/car/vms/VmsAvailableLayers;Landroid/car/vms/VmsSubscriptionState;)V
    .locals 2
    .param p1, "availableLayers"    # Landroid/car/vms/VmsAvailableLayers;
    .param p2, "subscriptionState"    # Landroid/car/vms/VmsSubscriptionState;

    .line 58
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 59
    iput-object p1, p0, Landroid/car/vms/VmsRegistrationInfo;->mAvailableLayers:Landroid/car/vms/VmsAvailableLayers;

    .line 60
    const-class v0, Landroid/annotation/NonNull;

    const/4 v1, 0x0

    invoke-static {v0, v1, p1}, Lcom/android/internal/util/AnnotationValidations;->validate(Ljava/lang/Class;Landroid/annotation/NonNull;Ljava/lang/Object;)V

    .line 62
    iput-object p2, p0, Landroid/car/vms/VmsRegistrationInfo;->mSubscriptionState:Landroid/car/vms/VmsSubscriptionState;

    .line 63
    const-class v0, Landroid/annotation/NonNull;

    invoke-static {v0, v1, p2}, Lcom/android/internal/util/AnnotationValidations;->validate(Ljava/lang/Class;Landroid/annotation/NonNull;Ljava/lang/Object;)V

    .line 67
    return-void
.end method

.method protected constructor <init>(Landroid/os/Parcel;)V
    .locals 4
    .param p1, "in"    # Landroid/os/Parcel;

    .line 125
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 129
    sget-object v0, Landroid/car/vms/VmsAvailableLayers;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/car/vms/VmsAvailableLayers;

    .line 130
    .local v0, "availableLayers":Landroid/car/vms/VmsAvailableLayers;
    sget-object v1, Landroid/car/vms/VmsSubscriptionState;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/car/vms/VmsSubscriptionState;

    .line 132
    .local v1, "subscriptionState":Landroid/car/vms/VmsSubscriptionState;
    iput-object v0, p0, Landroid/car/vms/VmsRegistrationInfo;->mAvailableLayers:Landroid/car/vms/VmsAvailableLayers;

    .line 133
    const-class v2, Landroid/annotation/NonNull;

    const/4 v3, 0x0

    invoke-static {v2, v3, v0}, Lcom/android/internal/util/AnnotationValidations;->validate(Ljava/lang/Class;Landroid/annotation/NonNull;Ljava/lang/Object;)V

    .line 135
    iput-object v1, p0, Landroid/car/vms/VmsRegistrationInfo;->mSubscriptionState:Landroid/car/vms/VmsSubscriptionState;

    .line 136
    const-class v2, Landroid/annotation/NonNull;

    invoke-static {v2, v3, v1}, Lcom/android/internal/util/AnnotationValidations;->validate(Ljava/lang/Class;Landroid/annotation/NonNull;Ljava/lang/Object;)V

    .line 140
    return-void
.end method

.method private __metadata()V
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 162
    return-void
.end method


# virtual methods
.method public describeContents()I
    .locals 1

    .line 120
    const/4 v0, 0x0

    return v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 5
    .param p1, "o"    # Ljava/lang/Object;

    .line 86
    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    .line 87
    :cond_0
    const/4 v1, 0x0

    if-eqz p1, :cond_3

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_1

    goto :goto_1

    .line 89
    :cond_1
    move-object v2, p1

    check-cast v2, Landroid/car/vms/VmsRegistrationInfo;

    .line 91
    .local v2, "that":Landroid/car/vms/VmsRegistrationInfo;
    iget-object v3, p0, Landroid/car/vms/VmsRegistrationInfo;->mAvailableLayers:Landroid/car/vms/VmsAvailableLayers;

    iget-object v4, v2, Landroid/car/vms/VmsRegistrationInfo;->mAvailableLayers:Landroid/car/vms/VmsAvailableLayers;

    .line 92
    invoke-static {v3, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    iget-object v3, p0, Landroid/car/vms/VmsRegistrationInfo;->mSubscriptionState:Landroid/car/vms/VmsSubscriptionState;

    iget-object v4, v2, Landroid/car/vms/VmsRegistrationInfo;->mSubscriptionState:Landroid/car/vms/VmsSubscriptionState;

    .line 93
    invoke-static {v3, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    goto :goto_0

    :cond_2
    move v0, v1

    .line 91
    :goto_0
    return v0

    .line 87
    .end local v2    # "that":Landroid/car/vms/VmsRegistrationInfo;
    :cond_3
    :goto_1
    return v1
.end method

.method public getAvailableLayers()Landroid/car/vms/VmsAvailableLayers;
    .locals 1

    .line 71
    iget-object v0, p0, Landroid/car/vms/VmsRegistrationInfo;->mAvailableLayers:Landroid/car/vms/VmsAvailableLayers;

    return-object v0
.end method

.method public getSubscriptionState()Landroid/car/vms/VmsSubscriptionState;
    .locals 1

    .line 76
    iget-object v0, p0, Landroid/car/vms/VmsRegistrationInfo;->mSubscriptionState:Landroid/car/vms/VmsSubscriptionState;

    return-object v0
.end method

.method public hashCode()I
    .locals 3

    .line 102
    const/4 v0, 0x1

    .line 103
    .local v0, "_hash":I
    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Landroid/car/vms/VmsRegistrationInfo;->mAvailableLayers:Landroid/car/vms/VmsAvailableLayers;

    invoke-static {v2}, Ljava/util/Objects;->hashCode(Ljava/lang/Object;)I

    move-result v2

    add-int/2addr v1, v2

    .line 104
    .end local v0    # "_hash":I
    .local v1, "_hash":I
    mul-int/lit8 v0, v1, 0x1f

    iget-object v2, p0, Landroid/car/vms/VmsRegistrationInfo;->mSubscriptionState:Landroid/car/vms/VmsSubscriptionState;

    invoke-static {v2}, Ljava/util/Objects;->hashCode(Ljava/lang/Object;)I

    move-result v2

    add-int/2addr v0, v2

    .line 105
    .end local v1    # "_hash":I
    .restart local v0    # "_hash":I
    return v0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 1
    .param p1, "dest"    # Landroid/os/Parcel;
    .param p2, "flags"    # I

    .line 114
    iget-object v0, p0, Landroid/car/vms/VmsRegistrationInfo;->mAvailableLayers:Landroid/car/vms/VmsAvailableLayers;

    invoke-virtual {p1, v0, p2}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 115
    iget-object v0, p0, Landroid/car/vms/VmsRegistrationInfo;->mSubscriptionState:Landroid/car/vms/VmsSubscriptionState;

    invoke-virtual {p1, v0, p2}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 116
    return-void
.end method
