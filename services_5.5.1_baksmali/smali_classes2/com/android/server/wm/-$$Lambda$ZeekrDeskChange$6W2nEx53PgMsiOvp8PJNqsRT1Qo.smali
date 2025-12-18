.class public final synthetic Lcom/android/server/wm/-$$Lambda$ZeekrDeskChange$6W2nEx53PgMsiOvp8PJNqsRT1Qo;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wm/ZeekrDeskChange;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wm/ZeekrDeskChange;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wm/-$$Lambda$ZeekrDeskChange$6W2nEx53PgMsiOvp8PJNqsRT1Qo;->f$0:Lcom/android/server/wm/ZeekrDeskChange;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    iget-object v0, p0, Lcom/android/server/wm/-$$Lambda$ZeekrDeskChange$6W2nEx53PgMsiOvp8PJNqsRT1Qo;->f$0:Lcom/android/server/wm/ZeekrDeskChange;

    invoke-virtual {v0}, Lcom/android/server/wm/ZeekrDeskChange;->lambda$startChangeDesk$0$ZeekrDeskChange()V

    return-void
.end method
