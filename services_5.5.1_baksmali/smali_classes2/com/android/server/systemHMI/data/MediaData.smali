.class public Lcom/android/server/systemHMI/data/MediaData;
.super Ljava/lang/Object;
.source "MediaData.java"


# instance fields
.field private sourceType:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getSourceType()I
    .locals 1

    .line 43
    iget v0, p0, Lcom/android/server/systemHMI/data/MediaData;->sourceType:I

    return v0
.end method

.method public setSourceType(I)V
    .locals 0
    .param p1, "sourceType"    # I

    .line 47
    iput p1, p0, Lcom/android/server/systemHMI/data/MediaData;->sourceType:I

    .line 48
    return-void
.end method
