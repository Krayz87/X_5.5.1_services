.class public Lcom/android/server/systemHMI/data/CarNotificationInfoManager;
.super Ljava/lang/Object;
.source "CarNotificationInfoManager.java"


# static fields
.field private static instance:Lcom/android/server/systemHMI/data/CarNotificationInfoManager;


# instance fields
.field private carNotificationInfo:Lcom/android/server/systemHMI/data/CarNotificationInfo;

.field private carNotifications:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Integer;",
            "Lcom/android/server/systemHMI/data/CarNotificationInfo;",
            ">;"
        }
    .end annotation
.end field

.field private eventType:I

.field private tempId:I


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    const/4 v0, -0x1

    iput v0, p0, Lcom/android/server/systemHMI/data/CarNotificationInfoManager;->eventType:I

    .line 22
    iput v0, p0, Lcom/android/server/systemHMI/data/CarNotificationInfoManager;->tempId:I

    .line 25
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/systemHMI/data/CarNotificationInfoManager;->carNotifications:Ljava/util/HashMap;

    .line 29
    invoke-direct {p0}, Lcom/android/server/systemHMI/data/CarNotificationInfoManager;->initCarNotificationInfo()V

    .line 30
    return-void
.end method

.method static synthetic access$000(Lcom/android/server/systemHMI/data/CarNotificationInfoManager;Ljava/io/File;)V
    .locals 0
    .param p0, "x0"    # Lcom/android/server/systemHMI/data/CarNotificationInfoManager;
    .param p1, "x1"    # Ljava/io/File;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    .line 18
    invoke-direct {p0, p1}, Lcom/android/server/systemHMI/data/CarNotificationInfoManager;->parseXmlData(Ljava/io/File;)V

    return-void
.end method

.method public static getInstance()Lcom/android/server/systemHMI/data/CarNotificationInfoManager;
    .locals 2

    .line 102
    sget-object v0, Lcom/android/server/systemHMI/data/CarNotificationInfoManager;->instance:Lcom/android/server/systemHMI/data/CarNotificationInfoManager;

    if-nez v0, :cond_1

    .line 103
    const-class v0, Lcom/android/server/systemHMI/data/CarNotificationInfoManager;

    monitor-enter v0

    .line 104
    :try_start_0
    sget-object v1, Lcom/android/server/systemHMI/data/CarNotificationInfoManager;->instance:Lcom/android/server/systemHMI/data/CarNotificationInfoManager;

    if-nez v1, :cond_0

    .line 105
    new-instance v1, Lcom/android/server/systemHMI/data/CarNotificationInfoManager;

    invoke-direct {v1}, Lcom/android/server/systemHMI/data/CarNotificationInfoManager;-><init>()V

    sput-object v1, Lcom/android/server/systemHMI/data/CarNotificationInfoManager;->instance:Lcom/android/server/systemHMI/data/CarNotificationInfoManager;

    .line 107
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 109
    :cond_1
    :goto_0
    sget-object v0, Lcom/android/server/systemHMI/data/CarNotificationInfoManager;->instance:Lcom/android/server/systemHMI/data/CarNotificationInfoManager;

    return-object v0
.end method

.method private initCarNotificationInfo()V
    .locals 4

    .line 33
    const-string v0, "/system/etc/car_notification_info.xml"

    .line 34
    .local v0, "path":Ljava/lang/String;
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 35
    .local v1, "file":Ljava/io/File;
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {v1}, Ljava/io/File;->canRead()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 36
    new-instance v2, Ljava/lang/Thread;

    new-instance v3, Lcom/android/server/systemHMI/data/CarNotificationInfoManager$1;

    invoke-direct {v3, p0, v1}, Lcom/android/server/systemHMI/data/CarNotificationInfoManager$1;-><init>(Lcom/android/server/systemHMI/data/CarNotificationInfoManager;Ljava/io/File;)V

    invoke-direct {v2, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 47
    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    .line 49
    :cond_0
    return-void
.end method

.method private parseXmlData(Ljava/io/File;)V
    .locals 6
    .param p1, "file"    # Ljava/io/File;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    .line 54
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_8

    invoke-virtual {p1}, Ljava/io/File;->canRead()Z

    move-result v0

    if-eqz v0, :cond_8

    .line 55
    invoke-static {}, Landroid/util/Xml;->newPullParser()Lorg/xmlpull/v1/XmlPullParser;

    move-result-object v0

    .line 57
    .local v0, "xmlPullParser":Lorg/xmlpull/v1/XmlPullParser;
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 58
    .local v1, "is":Ljava/io/InputStream;
    const-string v2, "utf-8"

    invoke-interface {v0, v1, v2}, Lorg/xmlpull/v1/XmlPullParser;->setInput(Ljava/io/InputStream;Ljava/lang/String;)V

    .line 60
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v2

    iput v2, p0, Lcom/android/server/systemHMI/data/CarNotificationInfoManager;->eventType:I

    .line 62
    :goto_0
    iget v2, p0, Lcom/android/server/systemHMI/data/CarNotificationInfoManager;->eventType:I

    const/4 v3, 0x1

    if-eq v2, v3, :cond_7

    .line 63
    const/4 v3, 0x2

    if-eq v2, v3, :cond_1

    const/4 v3, 0x3

    if-eq v2, v3, :cond_0

    goto/16 :goto_2

    .line 84
    :cond_0
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "car_notification"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_6

    .line 85
    iget-object v2, p0, Lcom/android/server/systemHMI/data/CarNotificationInfoManager;->carNotifications:Ljava/util/HashMap;

    monitor-enter v2

    .line 86
    :try_start_0
    iget-object v3, p0, Lcom/android/server/systemHMI/data/CarNotificationInfoManager;->carNotifications:Ljava/util/HashMap;

    iget v4, p0, Lcom/android/server/systemHMI/data/CarNotificationInfoManager;->tempId:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    iget-object v5, p0, Lcom/android/server/systemHMI/data/CarNotificationInfoManager;->carNotificationInfo:Lcom/android/server/systemHMI/data/CarNotificationInfo;

    invoke-virtual {v3, v4, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 87
    monitor-exit v2

    goto :goto_2

    :catchall_0
    move-exception v3

    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v3

    .line 66
    :cond_1
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "car_notification"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 67
    new-instance v2, Lcom/android/server/systemHMI/data/CarNotificationInfo;

    invoke-direct {v2}, Lcom/android/server/systemHMI/data/CarNotificationInfo;-><init>()V

    iput-object v2, p0, Lcom/android/server/systemHMI/data/CarNotificationInfoManager;->carNotificationInfo:Lcom/android/server/systemHMI/data/CarNotificationInfo;

    goto :goto_2

    .line 68
    :cond_2
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "id"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 70
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    move-result-object v2

    .line 71
    .local v2, "id":Ljava/lang/String;
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    iput v3, p0, Lcom/android/server/systemHMI/data/CarNotificationInfoManager;->tempId:I

    .line 72
    iget-object v4, p0, Lcom/android/server/systemHMI/data/CarNotificationInfoManager;->carNotificationInfo:Lcom/android/server/systemHMI/data/CarNotificationInfo;

    invoke-virtual {v4, v3}, Lcom/android/server/systemHMI/data/CarNotificationInfo;->setNotification_Id(I)V

    .line 73
    .end local v2    # "id":Ljava/lang/String;
    goto :goto_2

    :cond_3
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "title"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 75
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    move-result-object v2

    .line 76
    .local v2, "title":Ljava/lang/String;
    iget-object v3, p0, Lcom/android/server/systemHMI/data/CarNotificationInfoManager;->carNotificationInfo:Lcom/android/server/systemHMI/data/CarNotificationInfo;

    invoke-virtual {v3, v2}, Lcom/android/server/systemHMI/data/CarNotificationInfo;->setNotification_Title(Ljava/lang/String;)V

    .end local v2    # "title":Ljava/lang/String;
    goto :goto_1

    .line 77
    :cond_4
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "content"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5

    .line 78
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    move-result-object v2

    .line 79
    .local v2, "content":Ljava/lang/String;
    iget-object v3, p0, Lcom/android/server/systemHMI/data/CarNotificationInfoManager;->carNotificationInfo:Lcom/android/server/systemHMI/data/CarNotificationInfo;

    invoke-virtual {v3, v2}, Lcom/android/server/systemHMI/data/CarNotificationInfo;->setNotification_Content(Ljava/lang/String;)V

    .line 80
    .end local v2    # "content":Ljava/lang/String;
    goto :goto_2

    .line 77
    :cond_5
    :goto_1
    nop

    .line 92
    :cond_6
    :goto_2
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v2

    iput v2, p0, Lcom/android/server/systemHMI/data/CarNotificationInfoManager;->eventType:I

    goto/16 :goto_0

    .line 95
    :cond_7
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    .line 98
    .end local v0    # "xmlPullParser":Lorg/xmlpull/v1/XmlPullParser;
    .end local v1    # "is":Ljava/io/InputStream;
    :cond_8
    return-void
.end method


# virtual methods
.method public getCarNotificationInfo(I)Lcom/android/server/systemHMI/data/CarNotificationInfo;
    .locals 3
    .param p1, "id"    # I

    .line 114
    iget-object v0, p0, Lcom/android/server/systemHMI/data/CarNotificationInfoManager;->carNotifications:Ljava/util/HashMap;

    monitor-enter v0

    .line 115
    :try_start_0
    iget-object v1, p0, Lcom/android/server/systemHMI/data/CarNotificationInfoManager;->carNotifications:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/systemHMI/data/CarNotificationInfo;

    monitor-exit v0

    return-object v1

    .line 116
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method
