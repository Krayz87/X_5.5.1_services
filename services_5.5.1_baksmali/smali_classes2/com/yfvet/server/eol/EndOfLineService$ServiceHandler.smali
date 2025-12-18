.class Lcom/yfvet/server/eol/EndOfLineService$ServiceHandler;
.super Landroid/os/Handler;
.source "EndOfLineService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yfvet/server/eol/EndOfLineService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ServiceHandler"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yfvet/server/eol/EndOfLineService;


# direct methods
.method public constructor <init>(Lcom/yfvet/server/eol/EndOfLineService;Landroid/os/Looper;)V
    .locals 0
    .param p2, "looper"    # Landroid/os/Looper;

    .line 275
    iput-object p1, p0, Lcom/yfvet/server/eol/EndOfLineService$ServiceHandler;->this$0:Lcom/yfvet/server/eol/EndOfLineService;

    .line 276
    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 277
    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 4
    .param p1, "msg"    # Landroid/os/Message;

    .line 282
    const/4 v0, 0x0

    .line 283
    .local v0, "pl":[B
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v1

    .line 284
    .local v1, "bundle":Landroid/os/Bundle;
    if-eqz v1, :cond_0

    .line 285
    const-string v2, "pl"

    invoke-virtual {v1, v2}, Landroid/os/Bundle;->getByteArray(Ljava/lang/String;)[B

    move-result-object v0

    .line 288
    :cond_0
    iget v2, p1, Landroid/os/Message;->what:I

    packed-switch v2, :pswitch_data_0

    :pswitch_0
    goto/16 :goto_0

    .line 331
    :pswitch_1
    iget-object v2, p0, Lcom/yfvet/server/eol/EndOfLineService$ServiceHandler;->this$0:Lcom/yfvet/server/eol/EndOfLineService;

    invoke-static {v2}, Lcom/yfvet/server/eol/EndOfLineService;->access$1200(Lcom/yfvet/server/eol/EndOfLineService;)Lcom/yfvet/server/eol/dto/SystemDiagTest;

    move-result-object v2

    iget v3, p1, Landroid/os/Message;->arg1:I

    invoke-virtual {v2, v3, v0}, Lcom/yfvet/server/eol/dto/SystemDiagTest;->handleEolCommand(I[B)V

    goto/16 :goto_0

    .line 327
    :pswitch_2
    iget-object v2, p0, Lcom/yfvet/server/eol/EndOfLineService$ServiceHandler;->this$0:Lcom/yfvet/server/eol/EndOfLineService;

    invoke-static {v2}, Lcom/yfvet/server/eol/EndOfLineService;->access$1100(Lcom/yfvet/server/eol/EndOfLineService;)Lcom/yfvet/server/eol/dto/EolDabTest;

    move-result-object v2

    iget v3, p1, Landroid/os/Message;->arg1:I

    invoke-virtual {v2, v3, v0}, Lcom/yfvet/server/eol/dto/EolDabTest;->handleEolCommand(I[B)V

    .line 329
    goto :goto_0

    .line 323
    :pswitch_3
    iget-object v2, p0, Lcom/yfvet/server/eol/EndOfLineService$ServiceHandler;->this$0:Lcom/yfvet/server/eol/EndOfLineService;

    invoke-static {v2}, Lcom/yfvet/server/eol/EndOfLineService;->access$1000(Lcom/yfvet/server/eol/EndOfLineService;)Lcom/yfvet/server/eol/dto/EolDiagTest;

    move-result-object v2

    iget v3, p1, Landroid/os/Message;->arg1:I

    invoke-virtual {v2, v3, v0}, Lcom/yfvet/server/eol/dto/EolDiagTest;->handleEolCommand(I[B)V

    .line 325
    goto :goto_0

    .line 319
    :pswitch_4
    iget-object v2, p0, Lcom/yfvet/server/eol/EndOfLineService$ServiceHandler;->this$0:Lcom/yfvet/server/eol/EndOfLineService;

    invoke-static {v2}, Lcom/yfvet/server/eol/EndOfLineService;->access$900(Lcom/yfvet/server/eol/EndOfLineService;)Lcom/yfvet/server/eol/dto/EolCdiagTest;

    move-result-object v2

    iget v3, p1, Landroid/os/Message;->arg1:I

    invoke-virtual {v2, v3, v0}, Lcom/yfvet/server/eol/dto/EolCdiagTest;->handleEolCommand(I[B)V

    .line 321
    goto :goto_0

    .line 315
    :pswitch_5
    iget-object v2, p0, Lcom/yfvet/server/eol/EndOfLineService$ServiceHandler;->this$0:Lcom/yfvet/server/eol/EndOfLineService;

    invoke-static {v2}, Lcom/yfvet/server/eol/EndOfLineService;->access$800(Lcom/yfvet/server/eol/EndOfLineService;)Lcom/yfvet/server/eol/dto/EolCamTest;

    move-result-object v2

    iget v3, p1, Landroid/os/Message;->arg1:I

    invoke-virtual {v2, v3, v0}, Lcom/yfvet/server/eol/dto/EolCamTest;->handleEolCommand(I[B)V

    .line 317
    goto :goto_0

    .line 311
    :pswitch_6
    iget-object v2, p0, Lcom/yfvet/server/eol/EndOfLineService$ServiceHandler;->this$0:Lcom/yfvet/server/eol/EndOfLineService;

    invoke-static {v2}, Lcom/yfvet/server/eol/EndOfLineService;->access$700(Lcom/yfvet/server/eol/EndOfLineService;)Lcom/yfvet/server/eol/dto/EolAudioTest;

    move-result-object v2

    iget v3, p1, Landroid/os/Message;->arg1:I

    invoke-virtual {v2, v3, v0}, Lcom/yfvet/server/eol/dto/EolAudioTest;->handleEolCommand(I[B)V

    .line 313
    goto :goto_0

    .line 307
    :pswitch_7
    iget-object v2, p0, Lcom/yfvet/server/eol/EndOfLineService$ServiceHandler;->this$0:Lcom/yfvet/server/eol/EndOfLineService;

    invoke-static {v2}, Lcom/yfvet/server/eol/EndOfLineService;->access$600(Lcom/yfvet/server/eol/EndOfLineService;)Lcom/yfvet/server/eol/dto/EolMediaTest;

    move-result-object v2

    iget v3, p1, Landroid/os/Message;->arg1:I

    invoke-virtual {v2, v3, v0}, Lcom/yfvet/server/eol/dto/EolMediaTest;->handleEolCommand(I[B)V

    .line 309
    goto :goto_0

    .line 303
    :pswitch_8
    iget-object v2, p0, Lcom/yfvet/server/eol/EndOfLineService$ServiceHandler;->this$0:Lcom/yfvet/server/eol/EndOfLineService;

    invoke-static {v2}, Lcom/yfvet/server/eol/EndOfLineService;->access$500(Lcom/yfvet/server/eol/EndOfLineService;)Lcom/yfvet/server/eol/dto/EolRadioTest;

    move-result-object v2

    iget v3, p1, Landroid/os/Message;->arg1:I

    invoke-virtual {v2, v3, v0}, Lcom/yfvet/server/eol/dto/EolRadioTest;->handleEolCommand(I[B)V

    .line 305
    goto :goto_0

    .line 299
    :pswitch_9
    iget-object v2, p0, Lcom/yfvet/server/eol/EndOfLineService$ServiceHandler;->this$0:Lcom/yfvet/server/eol/EndOfLineService;

    invoke-static {v2}, Lcom/yfvet/server/eol/EndOfLineService;->access$400(Lcom/yfvet/server/eol/EndOfLineService;)Lcom/yfvet/server/eol/dto/EolBlueTest;

    move-result-object v2

    iget v3, p1, Landroid/os/Message;->arg1:I

    invoke-virtual {v2, v3, v0}, Lcom/yfvet/server/eol/dto/EolBlueTest;->handleEolCommand(I[B)V

    .line 301
    goto :goto_0

    .line 295
    :pswitch_a
    iget-object v2, p0, Lcom/yfvet/server/eol/EndOfLineService$ServiceHandler;->this$0:Lcom/yfvet/server/eol/EndOfLineService;

    invoke-static {v2}, Lcom/yfvet/server/eol/EndOfLineService;->access$300(Lcom/yfvet/server/eol/EndOfLineService;)Lcom/yfvet/server/eol/dto/EolWlanTest;

    move-result-object v2

    iget v3, p1, Landroid/os/Message;->arg1:I

    invoke-virtual {v2, v3, v0}, Lcom/yfvet/server/eol/dto/EolWlanTest;->handleEolCommand(I[B)V

    .line 297
    goto :goto_0

    .line 290
    :pswitch_b
    iget-object v2, p0, Lcom/yfvet/server/eol/EndOfLineService$ServiceHandler;->this$0:Lcom/yfvet/server/eol/EndOfLineService;

    invoke-static {v2}, Lcom/yfvet/server/eol/EndOfLineService;->access$200(Lcom/yfvet/server/eol/EndOfLineService;)V

    .line 292
    nop

    .line 335
    :goto_0
    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_0
        :pswitch_0
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method
