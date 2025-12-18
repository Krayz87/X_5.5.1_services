.class public interface abstract Lcom/android/server/audio/MicFocusControl$OnMicFocusStackListener;
.super Ljava/lang/Object;
.source "MicFocusControl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/audio/MicFocusControl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "OnMicFocusStackListener"
.end annotation


# virtual methods
.method public abstract onMicFocusStackChange(ILjava/util/List;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation
.end method
