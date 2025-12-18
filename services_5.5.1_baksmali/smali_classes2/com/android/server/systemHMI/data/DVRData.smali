.class public Lcom/android/server/systemHMI/data/DVRData;
.super Ljava/lang/Object;
.source "DVRData.java"


# instance fields
.field private Record_Mode:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getRecord_Mode()I
    .locals 1

    .line 40
    iget v0, p0, Lcom/android/server/systemHMI/data/DVRData;->Record_Mode:I

    return v0
.end method

.method public setRecord_Mode(I)V
    .locals 0
    .param p1, "record_Mode"    # I

    .line 44
    iput p1, p0, Lcom/android/server/systemHMI/data/DVRData;->Record_Mode:I

    .line 45
    return-void
.end method
