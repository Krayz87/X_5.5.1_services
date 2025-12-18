.class Lcom/android/server/systemHMI/data/CarNotificationInfoManager$1;
.super Ljava/lang/Object;
.source "CarNotificationInfoManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/server/systemHMI/data/CarNotificationInfoManager;->initCarNotificationInfo()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/systemHMI/data/CarNotificationInfoManager;

.field final synthetic val$file:Ljava/io/File;


# direct methods
.method constructor <init>(Lcom/android/server/systemHMI/data/CarNotificationInfoManager;Ljava/io/File;)V
    .locals 0
    .param p1, "this$0"    # Lcom/android/server/systemHMI/data/CarNotificationInfoManager;

    .line 36
    iput-object p1, p0, Lcom/android/server/systemHMI/data/CarNotificationInfoManager$1;->this$0:Lcom/android/server/systemHMI/data/CarNotificationInfoManager;

    iput-object p2, p0, Lcom/android/server/systemHMI/data/CarNotificationInfoManager$1;->val$file:Ljava/io/File;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 40
    :try_start_0
    iget-object v0, p0, Lcom/android/server/systemHMI/data/CarNotificationInfoManager$1;->this$0:Lcom/android/server/systemHMI/data/CarNotificationInfoManager;

    iget-object v1, p0, Lcom/android/server/systemHMI/data/CarNotificationInfoManager$1;->val$file:Ljava/io/File;

    invoke-static {v0, v1}, Lcom/android/server/systemHMI/data/CarNotificationInfoManager;->access$000(Lcom/android/server/systemHMI/data/CarNotificationInfoManager;Ljava/io/File;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 43
    :catch_0
    move-exception v0

    .line 44
    .local v0, "e":Lorg/xmlpull/v1/XmlPullParserException;
    invoke-virtual {v0}, Lorg/xmlpull/v1/XmlPullParserException;->printStackTrace()V

    goto :goto_1

    .line 41
    .end local v0    # "e":Lorg/xmlpull/v1/XmlPullParserException;
    :catch_1
    move-exception v0

    .line 42
    .local v0, "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 45
    .end local v0    # "e":Ljava/io/IOException;
    :goto_0
    nop

    .line 46
    :goto_1
    return-void
.end method
