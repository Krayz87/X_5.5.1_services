.class public Lcom/android/server/systemHMI/data/CarNotificationInfo;
.super Ljava/lang/Object;
.source "CarNotificationInfo.java"


# instance fields
.field private Notification_Content:Ljava/lang/String;

.field private Notification_Id:I

.field private Notification_Title:Ljava/lang/String;

.field private Symbol_ID:I

.field private Text_ID:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    return-void
.end method


# virtual methods
.method public getNotification_Content()Ljava/lang/String;
    .locals 1

    .line 37
    iget-object v0, p0, Lcom/android/server/systemHMI/data/CarNotificationInfo;->Notification_Content:Ljava/lang/String;

    return-object v0
.end method

.method public getNotification_Id()I
    .locals 1

    .line 29
    iget v0, p0, Lcom/android/server/systemHMI/data/CarNotificationInfo;->Notification_Id:I

    return v0
.end method

.method public getNotification_Title()Ljava/lang/String;
    .locals 1

    .line 33
    iget-object v0, p0, Lcom/android/server/systemHMI/data/CarNotificationInfo;->Notification_Title:Ljava/lang/String;

    return-object v0
.end method

.method public setNotification_Content(Ljava/lang/String;)V
    .locals 0
    .param p1, "notification_Content"    # Ljava/lang/String;

    .line 26
    iput-object p1, p0, Lcom/android/server/systemHMI/data/CarNotificationInfo;->Notification_Content:Ljava/lang/String;

    .line 27
    return-void
.end method

.method public setNotification_Id(I)V
    .locals 0
    .param p1, "notification_Id"    # I

    .line 18
    iput p1, p0, Lcom/android/server/systemHMI/data/CarNotificationInfo;->Notification_Id:I

    .line 19
    return-void
.end method

.method public setNotification_Title(Ljava/lang/String;)V
    .locals 0
    .param p1, "notification_Title"    # Ljava/lang/String;

    .line 22
    iput-object p1, p0, Lcom/android/server/systemHMI/data/CarNotificationInfo;->Notification_Title:Ljava/lang/String;

    .line 23
    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 42
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "CarNotificationInfo{Notification_Id="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/systemHMI/data/CarNotificationInfo;->Notification_Id:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", Notification_Title=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/systemHMI/data/CarNotificationInfo;->Notification_Title:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x27

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", Notification_Content=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/systemHMI/data/CarNotificationInfo;->Notification_Content:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
