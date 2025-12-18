.class public Lcom/android/server/systemHMI/data/CarNotifyData;
.super Ljava/lang/Object;
.source "CarNotifyData.java"


# instance fields
.field private Notification_Id:I

.field private Symbol_Id:I

.field private Text_Id:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getNotification_Id()I
    .locals 1

    .line 44
    iget v0, p0, Lcom/android/server/systemHMI/data/CarNotifyData;->Notification_Id:I

    return v0
.end method

.method public getSymbol_Id()I
    .locals 1

    .line 60
    iget v0, p0, Lcom/android/server/systemHMI/data/CarNotifyData;->Symbol_Id:I

    return v0
.end method

.method public getText_Id()I
    .locals 1

    .line 52
    iget v0, p0, Lcom/android/server/systemHMI/data/CarNotifyData;->Text_Id:I

    return v0
.end method

.method public setNotification_Id(I)V
    .locals 0
    .param p1, "notification_Id"    # I

    .line 48
    iput p1, p0, Lcom/android/server/systemHMI/data/CarNotifyData;->Notification_Id:I

    .line 49
    return-void
.end method

.method public setSymbol_Id(I)V
    .locals 0
    .param p1, "symbol_Id"    # I

    .line 64
    iput p1, p0, Lcom/android/server/systemHMI/data/CarNotifyData;->Symbol_Id:I

    .line 65
    return-void
.end method

.method public setText_Id(I)V
    .locals 0
    .param p1, "text_Id"    # I

    .line 56
    iput p1, p0, Lcom/android/server/systemHMI/data/CarNotifyData;->Text_Id:I

    .line 57
    return-void
.end method
