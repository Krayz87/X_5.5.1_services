.class public final Landroid/car/vms/VmsLayersOffering;
.super Ljava/lang/Object;
.source "VmsLayersOffering.java"

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation runtime Landroid/annotation/SystemApi;
.end annotation

.annotation runtime Ljava/lang/Deprecated;
.end annotation


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Landroid/car/vms/VmsLayersOffering;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private mDependencies:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Landroid/car/vms/VmsLayerDependency;",
            ">;"
        }
    .end annotation
.end field

.field private final mPublisherId:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 193
    new-instance v0, Landroid/car/vms/VmsLayersOffering$1;

    invoke-direct {v0}, Landroid/car/vms/VmsLayersOffering$1;-><init>()V

    sput-object v0, Landroid/car/vms/VmsLayersOffering;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method constructor <init>(Landroid/os/Parcel;)V
    .locals 4
    .param p1, "in"    # Landroid/os/Parcel;

    .line 177
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 181
    invoke-direct {p0, p1}, Landroid/car/vms/VmsLayersOffering;->unparcelDependencies(Landroid/os/Parcel;)Ljava/util/Set;

    move-result-object v0

    .line 182
    .local v0, "dependencies":Ljava/util/Set;, "Ljava/util/Set<Landroid/car/vms/VmsLayerDependency;>;"
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 184
    .local v1, "publisherId":I
    iput-object v0, p0, Landroid/car/vms/VmsLayersOffering;->mDependencies:Ljava/util/Set;

    .line 185
    const-class v2, Landroid/annotation/NonNull;

    const/4 v3, 0x0

    invoke-static {v2, v3, v0}, Lcom/android/internal/util/AnnotationValidations;->validate(Ljava/lang/Class;Landroid/annotation/NonNull;Ljava/lang/Object;)V

    .line 187
    iput v1, p0, Landroid/car/vms/VmsLayersOffering;->mPublisherId:I

    .line 189
    invoke-direct {p0}, Landroid/car/vms/VmsLayersOffering;->onConstructed()V

    .line 190
    return-void
.end method

.method public constructor <init>(Ljava/util/Set;I)V
    .locals 2
    .param p2, "publisherId"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Landroid/car/vms/VmsLayerDependency;",
            ">;I)V"
        }
    .end annotation

    .line 94
    .local p1, "dependencies":Ljava/util/Set;, "Ljava/util/Set<Landroid/car/vms/VmsLayerDependency;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 95
    iput-object p1, p0, Landroid/car/vms/VmsLayersOffering;->mDependencies:Ljava/util/Set;

    .line 96
    const-class v0, Landroid/annotation/NonNull;

    const/4 v1, 0x0

    invoke-static {v0, v1, p1}, Lcom/android/internal/util/AnnotationValidations;->validate(Ljava/lang/Class;Landroid/annotation/NonNull;Ljava/lang/Object;)V

    .line 98
    iput p2, p0, Landroid/car/vms/VmsLayersOffering;->mPublisherId:I

    .line 100
    invoke-direct {p0}, Landroid/car/vms/VmsLayersOffering;->onConstructed()V

    .line 101
    return-void
.end method

.method private __metadata()V
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 212
    return-void
.end method

.method private onConstructed()V
    .locals 1

    .line 56
    iget-object v0, p0, Landroid/car/vms/VmsLayersOffering;->mDependencies:Ljava/util/Set;

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, Landroid/car/vms/VmsLayersOffering;->mDependencies:Ljava/util/Set;

    .line 57
    return-void
.end method

.method private parcelDependencies(Landroid/os/Parcel;I)V
    .locals 2
    .param p1, "dest"    # Landroid/os/Parcel;
    .param p2, "flags"    # I

    .line 60
    new-instance v0, Landroid/util/ArraySet;

    iget-object v1, p0, Landroid/car/vms/VmsLayersOffering;->mDependencies:Ljava/util/Set;

    invoke-direct {v0, v1}, Landroid/util/ArraySet;-><init>(Ljava/util/Collection;)V

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeArraySet(Landroid/util/ArraySet;)V

    .line 61
    return-void
.end method

.method private unparcelDependencies(Landroid/os/Parcel;)Ljava/util/Set;
    .locals 1
    .param p1, "in"    # Landroid/os/Parcel;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/os/Parcel;",
            ")",
            "Ljava/util/Set<",
            "Landroid/car/vms/VmsLayerDependency;",
            ">;"
        }
    .end annotation

    .line 65
    const-class v0, Landroid/car/vms/VmsLayerDependency;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readArraySet(Ljava/lang/ClassLoader;)Landroid/util/ArraySet;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public describeContents()I
    .locals 1

    .line 172
    const/4 v0, 0x0

    return v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 5
    .param p1, "o"    # Ljava/lang/Object;

    .line 138
    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    .line 139
    :cond_0
    const/4 v1, 0x0

    if-eqz p1, :cond_3

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_1

    goto :goto_1

    .line 141
    :cond_1
    move-object v2, p1

    check-cast v2, Landroid/car/vms/VmsLayersOffering;

    .line 143
    .local v2, "that":Landroid/car/vms/VmsLayersOffering;
    iget-object v3, p0, Landroid/car/vms/VmsLayersOffering;->mDependencies:Ljava/util/Set;

    iget-object v4, v2, Landroid/car/vms/VmsLayersOffering;->mDependencies:Ljava/util/Set;

    .line 144
    invoke-static {v3, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    iget v3, p0, Landroid/car/vms/VmsLayersOffering;->mPublisherId:I

    iget v4, v2, Landroid/car/vms/VmsLayersOffering;->mPublisherId:I

    if-ne v3, v4, :cond_2

    goto :goto_0

    :cond_2
    move v0, v1

    .line 143
    :goto_0
    return v0

    .line 139
    .end local v2    # "that":Landroid/car/vms/VmsLayersOffering;
    :cond_3
    :goto_1
    return v1
.end method

.method public getDependencies()Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Landroid/car/vms/VmsLayerDependency;",
            ">;"
        }
    .end annotation

    .line 108
    iget-object v0, p0, Landroid/car/vms/VmsLayersOffering;->mDependencies:Ljava/util/Set;

    return-object v0
.end method

.method public getPublisherId()I
    .locals 1

    .line 116
    iget v0, p0, Landroid/car/vms/VmsLayersOffering;->mPublisherId:I

    return v0
.end method

.method public hashCode()I
    .locals 3

    .line 154
    const/4 v0, 0x1

    .line 155
    .local v0, "_hash":I
    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Landroid/car/vms/VmsLayersOffering;->mDependencies:Ljava/util/Set;

    invoke-static {v2}, Ljava/util/Objects;->hashCode(Ljava/lang/Object;)I

    move-result v2

    add-int/2addr v1, v2

    .line 156
    .end local v0    # "_hash":I
    .local v1, "_hash":I
    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Landroid/car/vms/VmsLayersOffering;->mPublisherId:I

    add-int/2addr v0, v2

    .line 157
    .end local v1    # "_hash":I
    .restart local v0    # "_hash":I
    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 125
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "VmsLayersOffering { dependencies = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/car/vms/VmsLayersOffering;->mDependencies:Ljava/util/Set;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", publisherId = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Landroid/car/vms/VmsLayersOffering;->mPublisherId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " }"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 1
    .param p1, "dest"    # Landroid/os/Parcel;
    .param p2, "flags"    # I

    .line 166
    invoke-direct {p0, p1, p2}, Landroid/car/vms/VmsLayersOffering;->parcelDependencies(Landroid/os/Parcel;I)V

    .line 167
    iget v0, p0, Landroid/car/vms/VmsLayersOffering;->mPublisherId:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 168
    return-void
.end method
