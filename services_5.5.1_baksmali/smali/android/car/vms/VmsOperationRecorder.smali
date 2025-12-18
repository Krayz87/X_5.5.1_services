.class public final Landroid/car/vms/VmsOperationRecorder;
.super Ljava/lang/Object;
.source "VmsOperationRecorder.java"


# annotations
.annotation runtime Landroid/annotation/SystemApi;
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/car/vms/VmsOperationRecorder$Writer;
    }
.end annotation

.annotation runtime Ljava/lang/Deprecated;
.end annotation


# static fields
.field private static final INSTANCE:Landroid/car/vms/VmsOperationRecorder;

.field private static final TAG:Ljava/lang/String; = "VmsOperationRecorder"


# instance fields
.field private final mWriter:Landroid/car/vms/VmsOperationRecorder$Writer;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 48
    new-instance v0, Landroid/car/vms/VmsOperationRecorder;

    new-instance v1, Landroid/car/vms/VmsOperationRecorder$Writer;

    invoke-direct {v1}, Landroid/car/vms/VmsOperationRecorder$Writer;-><init>()V

    invoke-direct {v0, v1}, Landroid/car/vms/VmsOperationRecorder;-><init>(Landroid/car/vms/VmsOperationRecorder$Writer;)V

    sput-object v0, Landroid/car/vms/VmsOperationRecorder;->INSTANCE:Landroid/car/vms/VmsOperationRecorder;

    return-void
.end method

.method public constructor <init>(Landroid/car/vms/VmsOperationRecorder$Writer;)V
    .locals 0
    .param p1, "writer"    # Landroid/car/vms/VmsOperationRecorder$Writer;

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 54
    iput-object p1, p0, Landroid/car/vms/VmsOperationRecorder;->mWriter:Landroid/car/vms/VmsOperationRecorder$Writer;

    .line 55
    return-void
.end method

.method public static get()Landroid/car/vms/VmsOperationRecorder;
    .locals 1

    .line 59
    sget-object v0, Landroid/car/vms/VmsOperationRecorder;->INSTANCE:Landroid/car/vms/VmsOperationRecorder;

    return-object v0
.end method

.method private isEnabled()Z
    .locals 1

    .line 285
    iget-object v0, p0, Landroid/car/vms/VmsOperationRecorder;->mWriter:Landroid/car/vms/VmsOperationRecorder$Writer;

    invoke-virtual {v0}, Landroid/car/vms/VmsOperationRecorder$Writer;->isEnabled()Z

    move-result v0

    return v0
.end method

.method private recordOp(Ljava/lang/String;)V
    .locals 3
    .param p1, "operation"    # Ljava/lang/String;

    .line 190
    invoke-direct {p0}, Landroid/car/vms/VmsOperationRecorder;->isEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 192
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {v0, p1, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/car/vms/VmsOperationRecorder;->write(Lorg/json/JSONObject;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 195
    goto :goto_0

    .line 193
    :catch_0
    move-exception v0

    .line 194
    .local v0, "e":Lorg/json/JSONException;
    invoke-virtual {v0}, Lorg/json/JSONException;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "VmsOperationRecorder"

    invoke-static {v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 197
    .end local v0    # "e":Lorg/json/JSONException;
    :cond_0
    :goto_0
    return-void
.end method

.method private recordOp(Ljava/lang/String;Landroid/car/vms/VmsLayer;)V
    .locals 3
    .param p1, "operation"    # Ljava/lang/String;
    .param p2, "layer"    # Landroid/car/vms/VmsLayer;

    .line 200
    invoke-direct {p0}, Landroid/car/vms/VmsOperationRecorder;->isEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 202
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string/jumbo v1, "layer"

    invoke-static {p2}, Landroid/car/vms/VmsOperationRecorder;->toJson(Landroid/car/vms/VmsLayer;)Lorg/json/JSONObject;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Landroid/car/vms/VmsOperationRecorder;->recordOp(Ljava/lang/String;Lorg/json/JSONObject;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 205
    goto :goto_0

    .line 203
    :catch_0
    move-exception v0

    .line 204
    .local v0, "e":Lorg/json/JSONException;
    invoke-virtual {v0}, Lorg/json/JSONException;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "VmsOperationRecorder"

    invoke-static {v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 207
    .end local v0    # "e":Lorg/json/JSONException;
    :cond_0
    :goto_0
    return-void
.end method

.method private recordOp(Ljava/lang/String;Landroid/car/vms/VmsLayersOffering;)V
    .locals 3
    .param p1, "operation"    # Ljava/lang/String;
    .param p2, "layersOffering"    # Landroid/car/vms/VmsLayersOffering;

    .line 210
    invoke-direct {p0}, Landroid/car/vms/VmsOperationRecorder;->isEnabled()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 212
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 213
    .local v0, "args":Lorg/json/JSONObject;
    const-string/jumbo v1, "publisherId"

    invoke-virtual {p2}, Landroid/car/vms/VmsLayersOffering;->getPublisherId()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 214
    invoke-static {p2}, Landroid/car/vms/VmsOperationRecorder;->toJson(Landroid/car/vms/VmsLayersOffering;)Lorg/json/JSONArray;

    move-result-object v1

    .line 215
    .local v1, "offering":Lorg/json/JSONArray;
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-lez v2, :cond_0

    .line 216
    const-string/jumbo v2, "layerDependency"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 218
    :cond_0
    invoke-direct {p0, p1, v0}, Landroid/car/vms/VmsOperationRecorder;->recordOp(Ljava/lang/String;Lorg/json/JSONObject;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 221
    .end local v0    # "args":Lorg/json/JSONObject;
    .end local v1    # "offering":Lorg/json/JSONArray;
    goto :goto_0

    .line 219
    :catch_0
    move-exception v0

    .line 220
    .local v0, "e":Lorg/json/JSONException;
    invoke-virtual {v0}, Lorg/json/JSONException;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "VmsOperationRecorder"

    invoke-static {v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 223
    .end local v0    # "e":Lorg/json/JSONException;
    :cond_1
    :goto_0
    return-void
.end method

.method private recordOp(Ljava/lang/String;Ljava/lang/String;I)V
    .locals 3
    .param p1, "operation"    # Ljava/lang/String;
    .param p2, "intArgName"    # Ljava/lang/String;
    .param p3, "arg"    # I

    .line 226
    invoke-direct {p0}, Landroid/car/vms/VmsOperationRecorder;->isEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 228
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {v0, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Landroid/car/vms/VmsOperationRecorder;->recordOp(Ljava/lang/String;Lorg/json/JSONObject;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 231
    goto :goto_0

    .line 229
    :catch_0
    move-exception v0

    .line 230
    .local v0, "e":Lorg/json/JSONException;
    invoke-virtual {v0}, Lorg/json/JSONException;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "VmsOperationRecorder"

    invoke-static {v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 233
    .end local v0    # "e":Lorg/json/JSONException;
    :cond_0
    :goto_0
    return-void
.end method

.method private recordOp(Ljava/lang/String;Ljava/lang/String;ILandroid/car/vms/VmsLayer;)V
    .locals 3
    .param p1, "operation"    # Ljava/lang/String;
    .param p2, "intArgName"    # Ljava/lang/String;
    .param p3, "arg"    # I
    .param p4, "layer"    # Landroid/car/vms/VmsLayer;

    .line 236
    invoke-direct {p0}, Landroid/car/vms/VmsOperationRecorder;->isEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 238
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 239
    invoke-virtual {v0, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v0

    const-string/jumbo v1, "layer"

    invoke-static {p4}, Landroid/car/vms/VmsOperationRecorder;->toJson(Landroid/car/vms/VmsLayer;)Lorg/json/JSONObject;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    .line 238
    invoke-direct {p0, p1, v0}, Landroid/car/vms/VmsOperationRecorder;->recordOp(Ljava/lang/String;Lorg/json/JSONObject;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 242
    goto :goto_0

    .line 240
    :catch_0
    move-exception v0

    .line 241
    .local v0, "e":Lorg/json/JSONException;
    invoke-virtual {v0}, Lorg/json/JSONException;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "VmsOperationRecorder"

    invoke-static {v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 244
    .end local v0    # "e":Lorg/json/JSONException;
    :cond_0
    :goto_0
    return-void
.end method

.method private recordOp(Ljava/lang/String;Lorg/json/JSONObject;)V
    .locals 3
    .param p1, "operation"    # Ljava/lang/String;
    .param p2, "args"    # Lorg/json/JSONObject;

    .line 247
    invoke-direct {p0}, Landroid/car/vms/VmsOperationRecorder;->isEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 249
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {v0, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/car/vms/VmsOperationRecorder;->write(Lorg/json/JSONObject;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 252
    goto :goto_0

    .line 250
    :catch_0
    move-exception v0

    .line 251
    .local v0, "e":Lorg/json/JSONException;
    invoke-virtual {v0}, Lorg/json/JSONException;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "VmsOperationRecorder"

    invoke-static {v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 254
    .end local v0    # "e":Lorg/json/JSONException;
    :cond_0
    :goto_0
    return-void
.end method

.method private static toJson(Landroid/car/vms/VmsLayersOffering;)Lorg/json/JSONArray;
    .locals 4
    .param p0, "layersOffering"    # Landroid/car/vms/VmsLayersOffering;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 277
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 278
    .local v0, "offerings":Lorg/json/JSONArray;
    invoke-virtual {p0}, Landroid/car/vms/VmsLayersOffering;->getDependencies()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/car/vms/VmsLayerDependency;

    .line 279
    .local v2, "layerDependency":Landroid/car/vms/VmsLayerDependency;
    invoke-static {v2}, Landroid/car/vms/VmsOperationRecorder;->toJson(Landroid/car/vms/VmsLayerDependency;)Lorg/json/JSONObject;

    move-result-object v3

    invoke-virtual {v0, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 280
    .end local v2    # "layerDependency":Landroid/car/vms/VmsLayerDependency;
    goto :goto_0

    .line 281
    :cond_0
    return-object v0
.end method

.method private static toJson(Landroid/car/vms/VmsLayer;)Lorg/json/JSONObject;
    .locals 3
    .param p0, "layer"    # Landroid/car/vms/VmsLayer;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 257
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 258
    invoke-virtual {p0}, Landroid/car/vms/VmsLayer;->getType()I

    move-result v1

    const-string/jumbo v2, "type"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v0

    .line 259
    invoke-virtual {p0}, Landroid/car/vms/VmsLayer;->getSubtype()I

    move-result v1

    const-string/jumbo v2, "subtype"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v0

    .line 260
    invoke-virtual {p0}, Landroid/car/vms/VmsLayer;->getVersion()I

    move-result v1

    const-string/jumbo v2, "version"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v0

    .line 257
    return-object v0
.end method

.method private static toJson(Landroid/car/vms/VmsLayerDependency;)Lorg/json/JSONObject;
    .locals 5
    .param p0, "layerDependency"    # Landroid/car/vms/VmsLayerDependency;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 264
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 265
    .local v0, "dep":Lorg/json/JSONObject;
    invoke-virtual {p0}, Landroid/car/vms/VmsLayerDependency;->getLayer()Landroid/car/vms/VmsLayer;

    move-result-object v1

    invoke-static {v1}, Landroid/car/vms/VmsOperationRecorder;->toJson(Landroid/car/vms/VmsLayer;)Lorg/json/JSONObject;

    move-result-object v1

    const-string/jumbo v2, "layer"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 266
    invoke-virtual {p0}, Landroid/car/vms/VmsLayerDependency;->getDependencies()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    .line 267
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    .line 268
    .local v1, "dependencies":Lorg/json/JSONArray;
    invoke-virtual {p0}, Landroid/car/vms/VmsLayerDependency;->getDependencies()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/car/vms/VmsLayer;

    .line 269
    .local v3, "dependency":Landroid/car/vms/VmsLayer;
    invoke-static {v3}, Landroid/car/vms/VmsOperationRecorder;->toJson(Landroid/car/vms/VmsLayer;)Lorg/json/JSONObject;

    move-result-object v4

    invoke-virtual {v1, v4}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 270
    .end local v3    # "dependency":Landroid/car/vms/VmsLayer;
    goto :goto_0

    .line 271
    :cond_0
    const-string v2, "dependency"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 273
    .end local v1    # "dependencies":Lorg/json/JSONArray;
    :cond_1
    return-object v0
.end method

.method private write(Lorg/json/JSONObject;)V
    .locals 2
    .param p1, "object"    # Lorg/json/JSONObject;

    .line 289
    iget-object v0, p0, Landroid/car/vms/VmsOperationRecorder;->mWriter:Landroid/car/vms/VmsOperationRecorder$Writer;

    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/car/vms/VmsOperationRecorder$Writer;->write(Ljava/lang/String;)V

    .line 290
    return-void
.end method


# virtual methods
.method public addHalSubscription(ILandroid/car/vms/VmsLayer;)V
    .locals 2
    .param p1, "sequenceNumber"    # I
    .param p2, "layer"    # Landroid/car/vms/VmsLayer;

    .line 162
    const-string v0, "addHalSubscription"

    const-string/jumbo v1, "sequenceNumber"

    invoke-direct {p0, v0, v1, p1, p2}, Landroid/car/vms/VmsOperationRecorder;->recordOp(Ljava/lang/String;Ljava/lang/String;ILandroid/car/vms/VmsLayer;)V

    .line 163
    return-void
.end method

.method public addPromiscuousSubscription(I)V
    .locals 2
    .param p1, "sequenceNumber"    # I

    .line 146
    const-string v0, "addPromiscuousSubscription"

    const-string/jumbo v1, "sequenceNumber"

    invoke-direct {p0, v0, v1, p1}, Landroid/car/vms/VmsOperationRecorder;->recordOp(Ljava/lang/String;Ljava/lang/String;I)V

    .line 147
    return-void
.end method

.method public addSubscription(ILandroid/car/vms/VmsLayer;)V
    .locals 2
    .param p1, "sequenceNumber"    # I
    .param p2, "layer"    # Landroid/car/vms/VmsLayer;

    .line 130
    const-string v0, "addSubscription"

    const-string/jumbo v1, "sequenceNumber"

    invoke-direct {p0, v0, v1, p1, p2}, Landroid/car/vms/VmsOperationRecorder;->recordOp(Ljava/lang/String;Ljava/lang/String;ILandroid/car/vms/VmsLayer;)V

    .line 131
    return-void
.end method

.method public getPublisherId(I)V
    .locals 2
    .param p1, "publisherId"    # I

    .line 120
    const-string v0, "getPublisherId"

    const-string/jumbo v1, "publisherId"

    invoke-direct {p0, v0, v1, p1}, Landroid/car/vms/VmsOperationRecorder;->recordOp(Ljava/lang/String;Ljava/lang/String;I)V

    .line 121
    return-void
.end method

.method public removeHalSubscription(ILandroid/car/vms/VmsLayer;)V
    .locals 2
    .param p1, "sequenceNumber"    # I
    .param p2, "layer"    # Landroid/car/vms/VmsLayer;

    .line 170
    const-string/jumbo v0, "removeHalSubscription"

    const-string/jumbo v1, "sequenceNumber"

    invoke-direct {p0, v0, v1, p1, p2}, Landroid/car/vms/VmsOperationRecorder;->recordOp(Ljava/lang/String;Ljava/lang/String;ILandroid/car/vms/VmsLayer;)V

    .line 171
    return-void
.end method

.method public removePromiscuousSubscription(I)V
    .locals 2
    .param p1, "sequenceNumber"    # I

    .line 154
    const-string/jumbo v0, "removePromiscuousSubscription"

    const-string/jumbo v1, "sequenceNumber"

    invoke-direct {p0, v0, v1, p1}, Landroid/car/vms/VmsOperationRecorder;->recordOp(Ljava/lang/String;Ljava/lang/String;I)V

    .line 155
    return-void
.end method

.method public removeSubscription(ILandroid/car/vms/VmsLayer;)V
    .locals 2
    .param p1, "sequenceNumber"    # I
    .param p2, "layer"    # Landroid/car/vms/VmsLayer;

    .line 138
    const-string/jumbo v0, "removeSubscription"

    const-string/jumbo v1, "sequenceNumber"

    invoke-direct {p0, v0, v1, p1, p2}, Landroid/car/vms/VmsOperationRecorder;->recordOp(Ljava/lang/String;Ljava/lang/String;ILandroid/car/vms/VmsLayer;)V

    .line 139
    return-void
.end method

.method public setHalPublisherLayersOffering(Landroid/car/vms/VmsLayersOffering;)V
    .locals 1
    .param p1, "layersOffering"    # Landroid/car/vms/VmsLayersOffering;

    .line 186
    const-string/jumbo v0, "setHalPublisherLayersOffering"

    invoke-direct {p0, v0, p1}, Landroid/car/vms/VmsOperationRecorder;->recordOp(Ljava/lang/String;Landroid/car/vms/VmsLayersOffering;)V

    .line 187
    return-void
.end method

.method public setLayersOffering(Landroid/car/vms/VmsLayersOffering;)V
    .locals 1
    .param p1, "layersOffering"    # Landroid/car/vms/VmsLayersOffering;

    .line 113
    const-string/jumbo v0, "setLayersOffering"

    invoke-direct {p0, v0, p1}, Landroid/car/vms/VmsOperationRecorder;->recordOp(Ljava/lang/String;Landroid/car/vms/VmsLayersOffering;)V

    .line 114
    return-void
.end method

.method public setPublisherLayersOffering(Landroid/car/vms/VmsLayersOffering;)V
    .locals 1
    .param p1, "layersOffering"    # Landroid/car/vms/VmsLayersOffering;

    .line 178
    const-string/jumbo v0, "setPublisherLayersOffering"

    invoke-direct {p0, v0, p1}, Landroid/car/vms/VmsOperationRecorder;->recordOp(Ljava/lang/String;Landroid/car/vms/VmsLayersOffering;)V

    .line 179
    return-void
.end method

.method public startMonitoring()V
    .locals 1

    .line 98
    const-string/jumbo v0, "startMonitoring"

    invoke-direct {p0, v0}, Landroid/car/vms/VmsOperationRecorder;->recordOp(Ljava/lang/String;)V

    .line 99
    return-void
.end method

.method public stopMonitoring()V
    .locals 1

    .line 105
    const-string/jumbo v0, "stopMonitoring"

    invoke-direct {p0, v0}, Landroid/car/vms/VmsOperationRecorder;->recordOp(Ljava/lang/String;)V

    .line 106
    return-void
.end method

.method public subscribe(Landroid/car/vms/VmsLayer;)V
    .locals 1
    .param p1, "layer"    # Landroid/car/vms/VmsLayer;

    .line 68
    const-string/jumbo v0, "subscribe"

    invoke-direct {p0, v0, p1}, Landroid/car/vms/VmsOperationRecorder;->recordOp(Ljava/lang/String;Landroid/car/vms/VmsLayer;)V

    .line 69
    return-void
.end method

.method public subscribe(Landroid/car/vms/VmsLayer;I)V
    .locals 2
    .param p1, "layer"    # Landroid/car/vms/VmsLayer;
    .param p2, "publisherId"    # I

    .line 83
    const-string/jumbo v0, "subscribe"

    const-string/jumbo v1, "publisherId"

    invoke-direct {p0, v0, v1, p2, p1}, Landroid/car/vms/VmsOperationRecorder;->recordOp(Ljava/lang/String;Ljava/lang/String;ILandroid/car/vms/VmsLayer;)V

    .line 84
    return-void
.end method

.method public unsubscribe(Landroid/car/vms/VmsLayer;)V
    .locals 1
    .param p1, "layer"    # Landroid/car/vms/VmsLayer;

    .line 75
    const-string/jumbo v0, "unsubscribe"

    invoke-direct {p0, v0, p1}, Landroid/car/vms/VmsOperationRecorder;->recordOp(Ljava/lang/String;Landroid/car/vms/VmsLayer;)V

    .line 76
    return-void
.end method

.method public unsubscribe(Landroid/car/vms/VmsLayer;I)V
    .locals 2
    .param p1, "layer"    # Landroid/car/vms/VmsLayer;
    .param p2, "publisherId"    # I

    .line 91
    const-string/jumbo v0, "unsubscribe"

    const-string/jumbo v1, "publisherId"

    invoke-direct {p0, v0, v1, p2, p1}, Landroid/car/vms/VmsOperationRecorder;->recordOp(Ljava/lang/String;Ljava/lang/String;ILandroid/car/vms/VmsLayer;)V

    .line 92
    return-void
.end method
