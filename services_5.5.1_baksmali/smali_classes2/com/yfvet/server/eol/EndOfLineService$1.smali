.class Lcom/yfvet/server/eol/EndOfLineService$1;
.super Ljava/lang/Object;
.source "EndOfLineService.java"

# interfaces
.implements Lcom/yfvet/javadbus/Dbus$DbusCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yfvet/server/eol/EndOfLineService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yfvet/server/eol/EndOfLineService;


# direct methods
.method constructor <init>(Lcom/yfvet/server/eol/EndOfLineService;)V
    .locals 0
    .param p1, "this$0"    # Lcom/yfvet/server/eol/EndOfLineService;

    .line 102
    iput-object p1, p0, Lcom/yfvet/server/eol/EndOfLineService$1;->this$0:Lcom/yfvet/server/eol/EndOfLineService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public OnReceiveMessage(Ljava/lang/String;Ljava/lang/String;I[B)Z
    .locals 4
    .param p1, "ifName"    # Ljava/lang/String;
    .param p2, "mbName"    # Ljava/lang/String;
    .param p3, "len"    # I
    .param p4, "pl"    # [B

    .line 105
    iget-object v0, p0, Lcom/yfvet/server/eol/EndOfLineService$1;->this$0:Lcom/yfvet/server/eol/EndOfLineService;

    invoke-static {v0}, Lcom/yfvet/server/eol/EndOfLineService;->access$000(Lcom/yfvet/server/eol/EndOfLineService;)Z

    move-result v0

    const-string v1, "EolService"

    if-eqz v0, :cond_0

    .line 106
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Received: ifName="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", mbName="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", len="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 107
    :cond_0
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    if-ge v0, p3, :cond_2

    .line 108
    iget-object v2, p0, Lcom/yfvet/server/eol/EndOfLineService$1;->this$0:Lcom/yfvet/server/eol/EndOfLineService;

    invoke-static {v2}, Lcom/yfvet/server/eol/EndOfLineService;->access$000(Lcom/yfvet/server/eol/EndOfLineService;)Z

    move-result v2

    if-eqz v2, :cond_1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "pl["

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "]="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v3, p4, v0

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 107
    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 111
    .end local v0    # "i":I
    :cond_2
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 112
    .local v0, "bundle":Landroid/os/Bundle;
    const-string v1, "pl"

    invoke-virtual {v0, v1, p4}, Landroid/os/Bundle;->putByteArray(Ljava/lang/String;[B)V

    .line 114
    const-string v1, "AI.eol.sigout"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const-string v2, "CarDiag_Request_Message"

    if-eqz v1, :cond_b

    .line 115
    const-string v1, "eol_to_car_diag"

    invoke-virtual {v1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 116
    iget-object v1, p0, Lcom/yfvet/server/eol/EndOfLineService$1;->this$0:Lcom/yfvet/server/eol/EndOfLineService;

    invoke-static {v1}, Lcom/yfvet/server/eol/EndOfLineService;->access$100(Lcom/yfvet/server/eol/EndOfLineService;)Lcom/yfvet/server/eol/EndOfLineService$ServiceHandler;

    move-result-object v1

    const/4 v2, 0x3

    invoke-virtual {v1, v2}, Lcom/yfvet/server/eol/EndOfLineService$ServiceHandler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    .line 117
    .local v1, "msg":Landroid/os/Message;
    iput p3, v1, Landroid/os/Message;->arg1:I

    .line 118
    invoke-virtual {v1, v0}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    .line 119
    iget-object v2, p0, Lcom/yfvet/server/eol/EndOfLineService$1;->this$0:Lcom/yfvet/server/eol/EndOfLineService;

    invoke-static {v2}, Lcom/yfvet/server/eol/EndOfLineService;->access$100(Lcom/yfvet/server/eol/EndOfLineService;)Lcom/yfvet/server/eol/EndOfLineService$ServiceHandler;

    move-result-object v2

    invoke-virtual {v2, v1}, Lcom/yfvet/server/eol/EndOfLineService$ServiceHandler;->sendMessage(Landroid/os/Message;)Z

    .line 120
    .end local v1    # "msg":Landroid/os/Message;
    goto/16 :goto_2

    :cond_3
    const-string v1, "Tuner_Request_Message"

    invoke-virtual {v1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 121
    iget-object v1, p0, Lcom/yfvet/server/eol/EndOfLineService$1;->this$0:Lcom/yfvet/server/eol/EndOfLineService;

    invoke-static {v1}, Lcom/yfvet/server/eol/EndOfLineService;->access$100(Lcom/yfvet/server/eol/EndOfLineService;)Lcom/yfvet/server/eol/EndOfLineService$ServiceHandler;

    move-result-object v1

    const/4 v2, 0x6

    invoke-virtual {v1, v2}, Lcom/yfvet/server/eol/EndOfLineService$ServiceHandler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    .line 122
    .restart local v1    # "msg":Landroid/os/Message;
    iput p3, v1, Landroid/os/Message;->arg1:I

    .line 123
    invoke-virtual {v1, v0}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    .line 124
    iget-object v2, p0, Lcom/yfvet/server/eol/EndOfLineService$1;->this$0:Lcom/yfvet/server/eol/EndOfLineService;

    invoke-static {v2}, Lcom/yfvet/server/eol/EndOfLineService;->access$100(Lcom/yfvet/server/eol/EndOfLineService;)Lcom/yfvet/server/eol/EndOfLineService$ServiceHandler;

    move-result-object v2

    invoke-virtual {v2, v1}, Lcom/yfvet/server/eol/EndOfLineService$ServiceHandler;->sendMessage(Landroid/os/Message;)Z

    .line 125
    .end local v1    # "msg":Landroid/os/Message;
    goto/16 :goto_2

    :cond_4
    const-string v1, "Media_Request_Message"

    invoke-virtual {v1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 126
    iget-object v1, p0, Lcom/yfvet/server/eol/EndOfLineService$1;->this$0:Lcom/yfvet/server/eol/EndOfLineService;

    invoke-static {v1}, Lcom/yfvet/server/eol/EndOfLineService;->access$100(Lcom/yfvet/server/eol/EndOfLineService;)Lcom/yfvet/server/eol/EndOfLineService$ServiceHandler;

    move-result-object v1

    const/4 v2, 0x7

    invoke-virtual {v1, v2}, Lcom/yfvet/server/eol/EndOfLineService$ServiceHandler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    .line 127
    .restart local v1    # "msg":Landroid/os/Message;
    iput p3, v1, Landroid/os/Message;->arg1:I

    .line 128
    invoke-virtual {v1, v0}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    .line 129
    iget-object v2, p0, Lcom/yfvet/server/eol/EndOfLineService$1;->this$0:Lcom/yfvet/server/eol/EndOfLineService;

    invoke-static {v2}, Lcom/yfvet/server/eol/EndOfLineService;->access$100(Lcom/yfvet/server/eol/EndOfLineService;)Lcom/yfvet/server/eol/EndOfLineService$ServiceHandler;

    move-result-object v2

    invoke-virtual {v2, v1}, Lcom/yfvet/server/eol/EndOfLineService$ServiceHandler;->sendMessage(Landroid/os/Message;)Z

    .line 130
    .end local v1    # "msg":Landroid/os/Message;
    goto/16 :goto_2

    :cond_5
    const-string v1, "Audio_Request_Message"

    invoke-virtual {v1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    .line 131
    iget-object v1, p0, Lcom/yfvet/server/eol/EndOfLineService$1;->this$0:Lcom/yfvet/server/eol/EndOfLineService;

    invoke-static {v1}, Lcom/yfvet/server/eol/EndOfLineService;->access$100(Lcom/yfvet/server/eol/EndOfLineService;)Lcom/yfvet/server/eol/EndOfLineService$ServiceHandler;

    move-result-object v1

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Lcom/yfvet/server/eol/EndOfLineService$ServiceHandler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    .line 132
    .restart local v1    # "msg":Landroid/os/Message;
    iput p3, v1, Landroid/os/Message;->arg1:I

    .line 133
    invoke-virtual {v1, v0}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    .line 134
    iget-object v2, p0, Lcom/yfvet/server/eol/EndOfLineService$1;->this$0:Lcom/yfvet/server/eol/EndOfLineService;

    invoke-static {v2}, Lcom/yfvet/server/eol/EndOfLineService;->access$100(Lcom/yfvet/server/eol/EndOfLineService;)Lcom/yfvet/server/eol/EndOfLineService$ServiceHandler;

    move-result-object v2

    invoke-virtual {v2, v1}, Lcom/yfvet/server/eol/EndOfLineService$ServiceHandler;->sendMessage(Landroid/os/Message;)Z

    .line 135
    .end local v1    # "msg":Landroid/os/Message;
    goto/16 :goto_2

    :cond_6
    const-string v1, "Camera_Request_Message"

    invoke-virtual {v1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_7

    .line 136
    iget-object v1, p0, Lcom/yfvet/server/eol/EndOfLineService$1;->this$0:Lcom/yfvet/server/eol/EndOfLineService;

    invoke-static {v1}, Lcom/yfvet/server/eol/EndOfLineService;->access$100(Lcom/yfvet/server/eol/EndOfLineService;)Lcom/yfvet/server/eol/EndOfLineService$ServiceHandler;

    move-result-object v1

    const/16 v2, 0x9

    invoke-virtual {v1, v2}, Lcom/yfvet/server/eol/EndOfLineService$ServiceHandler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    .line 137
    .restart local v1    # "msg":Landroid/os/Message;
    iput p3, v1, Landroid/os/Message;->arg1:I

    .line 138
    invoke-virtual {v1, v0}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    .line 139
    iget-object v2, p0, Lcom/yfvet/server/eol/EndOfLineService$1;->this$0:Lcom/yfvet/server/eol/EndOfLineService;

    invoke-static {v2}, Lcom/yfvet/server/eol/EndOfLineService;->access$100(Lcom/yfvet/server/eol/EndOfLineService;)Lcom/yfvet/server/eol/EndOfLineService$ServiceHandler;

    move-result-object v2

    invoke-virtual {v2, v1}, Lcom/yfvet/server/eol/EndOfLineService$ServiceHandler;->sendMessage(Landroid/os/Message;)Z

    .line 140
    .end local v1    # "msg":Landroid/os/Message;
    goto/16 :goto_2

    :cond_7
    invoke-virtual {v2, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8

    .line 141
    iget-object v1, p0, Lcom/yfvet/server/eol/EndOfLineService$1;->this$0:Lcom/yfvet/server/eol/EndOfLineService;

    invoke-static {v1}, Lcom/yfvet/server/eol/EndOfLineService;->access$100(Lcom/yfvet/server/eol/EndOfLineService;)Lcom/yfvet/server/eol/EndOfLineService$ServiceHandler;

    move-result-object v1

    const/16 v2, 0xa

    invoke-virtual {v1, v2}, Lcom/yfvet/server/eol/EndOfLineService$ServiceHandler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    .line 142
    .restart local v1    # "msg":Landroid/os/Message;
    iput p3, v1, Landroid/os/Message;->arg1:I

    .line 143
    invoke-virtual {v1, v0}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    .line 144
    iget-object v2, p0, Lcom/yfvet/server/eol/EndOfLineService$1;->this$0:Lcom/yfvet/server/eol/EndOfLineService;

    invoke-static {v2}, Lcom/yfvet/server/eol/EndOfLineService;->access$100(Lcom/yfvet/server/eol/EndOfLineService;)Lcom/yfvet/server/eol/EndOfLineService$ServiceHandler;

    move-result-object v2

    invoke-virtual {v2, v1}, Lcom/yfvet/server/eol/EndOfLineService$ServiceHandler;->sendMessage(Landroid/os/Message;)Z

    .line 145
    .end local v1    # "msg":Landroid/os/Message;
    goto/16 :goto_2

    :cond_8
    const-string v1, "Wifi_Request_Message"

    invoke-virtual {v1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_9

    .line 146
    iget-object v1, p0, Lcom/yfvet/server/eol/EndOfLineService$1;->this$0:Lcom/yfvet/server/eol/EndOfLineService;

    invoke-static {v1}, Lcom/yfvet/server/eol/EndOfLineService;->access$100(Lcom/yfvet/server/eol/EndOfLineService;)Lcom/yfvet/server/eol/EndOfLineService$ServiceHandler;

    move-result-object v1

    const/4 v2, 0x2

    invoke-virtual {v1, v2}, Lcom/yfvet/server/eol/EndOfLineService$ServiceHandler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    .line 147
    .restart local v1    # "msg":Landroid/os/Message;
    iput p3, v1, Landroid/os/Message;->arg1:I

    .line 148
    invoke-virtual {v1, v0}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    .line 149
    iget-object v2, p0, Lcom/yfvet/server/eol/EndOfLineService$1;->this$0:Lcom/yfvet/server/eol/EndOfLineService;

    invoke-static {v2}, Lcom/yfvet/server/eol/EndOfLineService;->access$100(Lcom/yfvet/server/eol/EndOfLineService;)Lcom/yfvet/server/eol/EndOfLineService$ServiceHandler;

    move-result-object v2

    invoke-virtual {v2, v1}, Lcom/yfvet/server/eol/EndOfLineService$ServiceHandler;->sendMessage(Landroid/os/Message;)Z

    .end local v1    # "msg":Landroid/os/Message;
    goto :goto_1

    .line 150
    :cond_9
    const-string v1, "dab_ctrl_message"

    invoke-virtual {v1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_a

    .line 151
    iget-object v1, p0, Lcom/yfvet/server/eol/EndOfLineService$1;->this$0:Lcom/yfvet/server/eol/EndOfLineService;

    invoke-static {v1}, Lcom/yfvet/server/eol/EndOfLineService;->access$100(Lcom/yfvet/server/eol/EndOfLineService;)Lcom/yfvet/server/eol/EndOfLineService$ServiceHandler;

    move-result-object v1

    const/16 v2, 0xc

    invoke-virtual {v1, v2}, Lcom/yfvet/server/eol/EndOfLineService$ServiceHandler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    .line 152
    .restart local v1    # "msg":Landroid/os/Message;
    iput p3, v1, Landroid/os/Message;->arg1:I

    .line 153
    invoke-virtual {v1, v0}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    .line 154
    iget-object v2, p0, Lcom/yfvet/server/eol/EndOfLineService$1;->this$0:Lcom/yfvet/server/eol/EndOfLineService;

    invoke-static {v2}, Lcom/yfvet/server/eol/EndOfLineService;->access$100(Lcom/yfvet/server/eol/EndOfLineService;)Lcom/yfvet/server/eol/EndOfLineService$ServiceHandler;

    move-result-object v2

    invoke-virtual {v2, v1}, Lcom/yfvet/server/eol/EndOfLineService$ServiceHandler;->sendMessage(Landroid/os/Message;)Z

    .line 155
    .end local v1    # "msg":Landroid/os/Message;
    goto :goto_2

    .line 150
    :cond_a
    :goto_1
    goto :goto_2

    .line 156
    :cond_b
    const-string v1, "AI.diag.sigout"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_d

    .line 157
    invoke-virtual {v2, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_c

    .line 158
    iget-object v1, p0, Lcom/yfvet/server/eol/EndOfLineService$1;->this$0:Lcom/yfvet/server/eol/EndOfLineService;

    invoke-static {v1}, Lcom/yfvet/server/eol/EndOfLineService;->access$100(Lcom/yfvet/server/eol/EndOfLineService;)Lcom/yfvet/server/eol/EndOfLineService$ServiceHandler;

    move-result-object v1

    const/16 v2, 0xb

    invoke-virtual {v1, v2}, Lcom/yfvet/server/eol/EndOfLineService$ServiceHandler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    .line 159
    .restart local v1    # "msg":Landroid/os/Message;
    iput p3, v1, Landroid/os/Message;->arg1:I

    .line 160
    invoke-virtual {v1, v0}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    .line 161
    iget-object v2, p0, Lcom/yfvet/server/eol/EndOfLineService$1;->this$0:Lcom/yfvet/server/eol/EndOfLineService;

    invoke-static {v2}, Lcom/yfvet/server/eol/EndOfLineService;->access$100(Lcom/yfvet/server/eol/EndOfLineService;)Lcom/yfvet/server/eol/EndOfLineService$ServiceHandler;

    move-result-object v2

    invoke-virtual {v2, v1}, Lcom/yfvet/server/eol/EndOfLineService$ServiceHandler;->sendMessage(Landroid/os/Message;)Z

    .end local v1    # "msg":Landroid/os/Message;
    goto :goto_2

    .line 162
    :cond_c
    const-string v1, "SystemHMI"

    invoke-virtual {v1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_d

    .line 163
    iget-object v1, p0, Lcom/yfvet/server/eol/EndOfLineService$1;->this$0:Lcom/yfvet/server/eol/EndOfLineService;

    invoke-static {v1}, Lcom/yfvet/server/eol/EndOfLineService;->access$100(Lcom/yfvet/server/eol/EndOfLineService;)Lcom/yfvet/server/eol/EndOfLineService$ServiceHandler;

    move-result-object v1

    const/16 v2, 0xd

    invoke-virtual {v1, v2}, Lcom/yfvet/server/eol/EndOfLineService$ServiceHandler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    .line 164
    .restart local v1    # "msg":Landroid/os/Message;
    iput p3, v1, Landroid/os/Message;->arg1:I

    .line 165
    invoke-virtual {v1, v0}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    .line 166
    iget-object v2, p0, Lcom/yfvet/server/eol/EndOfLineService$1;->this$0:Lcom/yfvet/server/eol/EndOfLineService;

    invoke-static {v2}, Lcom/yfvet/server/eol/EndOfLineService;->access$100(Lcom/yfvet/server/eol/EndOfLineService;)Lcom/yfvet/server/eol/EndOfLineService$ServiceHandler;

    move-result-object v2

    invoke-virtual {v2, v1}, Lcom/yfvet/server/eol/EndOfLineService$ServiceHandler;->sendMessage(Landroid/os/Message;)Z

    nop

    .line 169
    .end local v1    # "msg":Landroid/os/Message;
    :cond_d
    :goto_2
    const/4 v1, 0x1

    return v1
.end method
