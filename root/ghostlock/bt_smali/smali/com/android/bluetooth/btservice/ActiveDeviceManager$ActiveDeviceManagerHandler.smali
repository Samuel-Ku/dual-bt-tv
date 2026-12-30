.class Lcom/android/bluetooth/btservice/ActiveDeviceManager$ActiveDeviceManagerHandler;
.super Landroid/os/Handler;
.source "ActiveDeviceManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/bluetooth/btservice/ActiveDeviceManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "ActiveDeviceManagerHandler"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/bluetooth/btservice/ActiveDeviceManager;


# direct methods
.method constructor <init>(Lcom/android/bluetooth/btservice/ActiveDeviceManager;Landroid/os/Looper;)V
    .locals 0

    .line 169
    iput-object p1, p0, Lcom/android/bluetooth/btservice/ActiveDeviceManager$ActiveDeviceManagerHandler;->this$0:Lcom/android/bluetooth/btservice/ActiveDeviceManager;

    .line 170
    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 171
    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 10

    .line 175
    iget v0, p1, Landroid/os/Message;->what:I

    const-string v1, " disconnected"

    const-string v2, " connected"

    const-string v3, "android.bluetooth.profile.extra.STATE"

    const-string v4, "android.bluetooth.profile.extra.PREVIOUS_STATE"

    const/4 v5, 0x2

    const-string v6, "android.bluetooth.device.extra.DEVICE"

    const/4 v7, -0x1

    const/4 v8, 0x0

    const-string v9, "BluetoothActiveDeviceManager"

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_0

    .line 308
    :pswitch_0
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/content/Intent;

    .line 309
    nop

    .line 310
    invoke-virtual {p1, v6}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Landroid/bluetooth/BluetoothDevice;

    .line 312
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "handleMessage(MESSAGE_HA_ACTION_ACTIVE_DEVICE_CHANGED): device= "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v9, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 316
    iget-object v0, p0, Lcom/android/bluetooth/btservice/ActiveDeviceManager$ActiveDeviceManagerHandler;->this$0:Lcom/android/bluetooth/btservice/ActiveDeviceManager;

    invoke-static {v0, p1}, Lcom/android/bluetooth/btservice/ActiveDeviceManager;->access$302(Lcom/android/bluetooth/btservice/ActiveDeviceManager;Landroid/bluetooth/BluetoothDevice;)Landroid/bluetooth/BluetoothDevice;

    .line 317
    if-eqz p1, :cond_b

    .line 318
    iget-object p1, p0, Lcom/android/bluetooth/btservice/ActiveDeviceManager$ActiveDeviceManagerHandler;->this$0:Lcom/android/bluetooth/btservice/ActiveDeviceManager;

    invoke-static {p1, v8}, Lcom/android/bluetooth/btservice/ActiveDeviceManager;->access$400(Lcom/android/bluetooth/btservice/ActiveDeviceManager;Landroid/bluetooth/BluetoothDevice;)V

    .line 319
    iget-object p1, p0, Lcom/android/bluetooth/btservice/ActiveDeviceManager$ActiveDeviceManagerHandler;->this$0:Lcom/android/bluetooth/btservice/ActiveDeviceManager;

    invoke-static {p1, v8}, Lcom/android/bluetooth/btservice/ActiveDeviceManager;->access$800(Lcom/android/bluetooth/btservice/ActiveDeviceManager;Landroid/bluetooth/BluetoothDevice;)V

    goto/16 :goto_0

    .line 292
    :pswitch_1
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/content/Intent;

    .line 293
    nop

    .line 294
    invoke-virtual {p1, v6}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Landroid/bluetooth/BluetoothDevice;

    .line 296
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "handleMessage(MESSAGE_HFP_ACTION_ACTIVE_DEVICE_CHANGED): device= "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v9, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 299
    if-eqz p1, :cond_0

    iget-object v0, p0, Lcom/android/bluetooth/btservice/ActiveDeviceManager$ActiveDeviceManagerHandler;->this$0:Lcom/android/bluetooth/btservice/ActiveDeviceManager;

    invoke-static {v0}, Lcom/android/bluetooth/btservice/ActiveDeviceManager;->access$900(Lcom/android/bluetooth/btservice/ActiveDeviceManager;)Landroid/bluetooth/BluetoothDevice;

    move-result-object v0

    invoke-static {v0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 300
    iget-object v0, p0, Lcom/android/bluetooth/btservice/ActiveDeviceManager$ActiveDeviceManagerHandler;->this$0:Lcom/android/bluetooth/btservice/ActiveDeviceManager;

    invoke-static {v0, v8}, Lcom/android/bluetooth/btservice/ActiveDeviceManager;->access$600(Lcom/android/bluetooth/btservice/ActiveDeviceManager;Landroid/bluetooth/BluetoothDevice;)V

    .line 303
    :cond_0
    iget-object v0, p0, Lcom/android/bluetooth/btservice/ActiveDeviceManager$ActiveDeviceManagerHandler;->this$0:Lcom/android/bluetooth/btservice/ActiveDeviceManager;

    invoke-static {v0, p1}, Lcom/android/bluetooth/btservice/ActiveDeviceManager;->access$902(Lcom/android/bluetooth/btservice/ActiveDeviceManager;Landroid/bluetooth/BluetoothDevice;)Landroid/bluetooth/BluetoothDevice;

    .line 305
    goto/16 :goto_0

    .line 249
    :pswitch_2
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/content/Intent;

    .line 250
    nop

    .line 251
    invoke-virtual {p1, v6}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Landroid/bluetooth/BluetoothDevice;

    .line 252
    invoke-virtual {p1, v4, v7}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v4

    .line 253
    invoke-virtual {p1, v3, v7}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    .line 254
    if-ne v4, p1, :cond_1

    .line 256
    goto/16 :goto_0

    .line 258
    :cond_1
    const-string v3, "handleMessage(MESSAGE_HFP_ACTION_CONNECTION_STATE_CHANGED): device "

    if-ne p1, v5, :cond_3

    .line 261
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v9, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 265
    iget-object p1, p0, Lcom/android/bluetooth/btservice/ActiveDeviceManager$ActiveDeviceManagerHandler;->this$0:Lcom/android/bluetooth/btservice/ActiveDeviceManager;

    invoke-static {p1}, Lcom/android/bluetooth/btservice/ActiveDeviceManager;->access$700(Lcom/android/bluetooth/btservice/ActiveDeviceManager;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 266
    goto/16 :goto_0

    .line 268
    :cond_2
    iget-object p1, p0, Lcom/android/bluetooth/btservice/ActiveDeviceManager$ActiveDeviceManagerHandler;->this$0:Lcom/android/bluetooth/btservice/ActiveDeviceManager;

    invoke-static {p1}, Lcom/android/bluetooth/btservice/ActiveDeviceManager;->access$700(Lcom/android/bluetooth/btservice/ActiveDeviceManager;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 269
    iget-object p1, p0, Lcom/android/bluetooth/btservice/ActiveDeviceManager$ActiveDeviceManagerHandler;->this$0:Lcom/android/bluetooth/btservice/ActiveDeviceManager;

    invoke-static {p1}, Lcom/android/bluetooth/btservice/ActiveDeviceManager;->access$300(Lcom/android/bluetooth/btservice/ActiveDeviceManager;)Landroid/bluetooth/BluetoothDevice;

    move-result-object p1

    if-nez p1, :cond_b

    .line 271
    iget-object p1, p0, Lcom/android/bluetooth/btservice/ActiveDeviceManager$ActiveDeviceManagerHandler;->this$0:Lcom/android/bluetooth/btservice/ActiveDeviceManager;

    invoke-static {p1, v0}, Lcom/android/bluetooth/btservice/ActiveDeviceManager;->access$800(Lcom/android/bluetooth/btservice/ActiveDeviceManager;Landroid/bluetooth/BluetoothDevice;)V

    .line 272
    goto/16 :goto_0

    .line 276
    :cond_3
    if-ne v4, v5, :cond_4

    .line 279
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v9, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 283
    iget-object p1, p0, Lcom/android/bluetooth/btservice/ActiveDeviceManager$ActiveDeviceManagerHandler;->this$0:Lcom/android/bluetooth/btservice/ActiveDeviceManager;

    invoke-static {p1}, Lcom/android/bluetooth/btservice/ActiveDeviceManager;->access$700(Lcom/android/bluetooth/btservice/ActiveDeviceManager;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1, v0}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 284
    iget-object p1, p0, Lcom/android/bluetooth/btservice/ActiveDeviceManager$ActiveDeviceManagerHandler;->this$0:Lcom/android/bluetooth/btservice/ActiveDeviceManager;

    invoke-static {p1}, Lcom/android/bluetooth/btservice/ActiveDeviceManager;->access$900(Lcom/android/bluetooth/btservice/ActiveDeviceManager;)Landroid/bluetooth/BluetoothDevice;

    move-result-object p1

    invoke-static {p1, v0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4

    .line 285
    iget-object p1, p0, Lcom/android/bluetooth/btservice/ActiveDeviceManager$ActiveDeviceManagerHandler;->this$0:Lcom/android/bluetooth/btservice/ActiveDeviceManager;

    invoke-static {p1, v8}, Lcom/android/bluetooth/btservice/ActiveDeviceManager;->access$800(Lcom/android/bluetooth/btservice/ActiveDeviceManager;Landroid/bluetooth/BluetoothDevice;)V

    .line 289
    :cond_4
    goto/16 :goto_0

    .line 233
    :pswitch_3
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/content/Intent;

    .line 234
    nop

    .line 235
    invoke-virtual {p1, v6}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Landroid/bluetooth/BluetoothDevice;

    .line 237
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "handleMessage(MESSAGE_A2DP_ACTION_ACTIVE_DEVICE_CHANGED): device= "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v9, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 240
    if-eqz p1, :cond_5

    iget-object v0, p0, Lcom/android/bluetooth/btservice/ActiveDeviceManager$ActiveDeviceManagerHandler;->this$0:Lcom/android/bluetooth/btservice/ActiveDeviceManager;

    invoke-static {v0}, Lcom/android/bluetooth/btservice/ActiveDeviceManager;->access$500(Lcom/android/bluetooth/btservice/ActiveDeviceManager;)Landroid/bluetooth/BluetoothDevice;

    move-result-object v0

    invoke-static {v0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5

    .line 241
    iget-object v0, p0, Lcom/android/bluetooth/btservice/ActiveDeviceManager$ActiveDeviceManagerHandler;->this$0:Lcom/android/bluetooth/btservice/ActiveDeviceManager;

    invoke-static {v0, v8}, Lcom/android/bluetooth/btservice/ActiveDeviceManager;->access$600(Lcom/android/bluetooth/btservice/ActiveDeviceManager;Landroid/bluetooth/BluetoothDevice;)V

    .line 244
    :cond_5
    iget-object v0, p0, Lcom/android/bluetooth/btservice/ActiveDeviceManager$ActiveDeviceManagerHandler;->this$0:Lcom/android/bluetooth/btservice/ActiveDeviceManager;

    invoke-static {v0, p1}, Lcom/android/bluetooth/btservice/ActiveDeviceManager;->access$502(Lcom/android/bluetooth/btservice/ActiveDeviceManager;Landroid/bluetooth/BluetoothDevice;)Landroid/bluetooth/BluetoothDevice;

    .line 246
    goto/16 :goto_0

    .line 190
    :pswitch_4
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/content/Intent;

    .line 191
    nop

    .line 192
    invoke-virtual {p1, v6}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Landroid/bluetooth/BluetoothDevice;

    .line 193
    invoke-virtual {p1, v4, v7}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v4

    .line 194
    invoke-virtual {p1, v3, v7}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    .line 195
    if-ne v4, p1, :cond_6

    .line 197
    goto/16 :goto_0

    .line 199
    :cond_6
    const-string v3, "handleMessage(MESSAGE_A2DP_ACTION_CONNECTION_STATE_CHANGED): device "

    if-ne p1, v5, :cond_8

    .line 202
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v9, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 206
    iget-object p1, p0, Lcom/android/bluetooth/btservice/ActiveDeviceManager$ActiveDeviceManagerHandler;->this$0:Lcom/android/bluetooth/btservice/ActiveDeviceManager;

    invoke-static {p1}, Lcom/android/bluetooth/btservice/ActiveDeviceManager;->access$200(Lcom/android/bluetooth/btservice/ActiveDeviceManager;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_7

    .line 207
    goto :goto_0

    .line 209
    :cond_7
    iget-object p1, p0, Lcom/android/bluetooth/btservice/ActiveDeviceManager$ActiveDeviceManagerHandler;->this$0:Lcom/android/bluetooth/btservice/ActiveDeviceManager;

    invoke-static {p1}, Lcom/android/bluetooth/btservice/ActiveDeviceManager;->access$200(Lcom/android/bluetooth/btservice/ActiveDeviceManager;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 210
    iget-object p1, p0, Lcom/android/bluetooth/btservice/ActiveDeviceManager$ActiveDeviceManagerHandler;->this$0:Lcom/android/bluetooth/btservice/ActiveDeviceManager;

    invoke-static {p1}, Lcom/android/bluetooth/btservice/ActiveDeviceManager;->access$500(Lcom/android/bluetooth/btservice/ActiveDeviceManager;)Landroid/bluetooth/BluetoothDevice;

    move-result-object p1

    if-nez p1, :cond_b

    .line 212
    iget-object p1, p0, Lcom/android/bluetooth/btservice/ActiveDeviceManager$ActiveDeviceManagerHandler;->this$0:Lcom/android/bluetooth/btservice/ActiveDeviceManager;

    invoke-static {p1, v0}, Lcom/android/bluetooth/btservice/ActiveDeviceManager;->access$400(Lcom/android/bluetooth/btservice/ActiveDeviceManager;Landroid/bluetooth/BluetoothDevice;)V

    .line 213
    goto :goto_0

    .line 217
    :cond_8
    if-ne v4, v5, :cond_9

    .line 220
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v9, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 224
    iget-object p1, p0, Lcom/android/bluetooth/btservice/ActiveDeviceManager$ActiveDeviceManagerHandler;->this$0:Lcom/android/bluetooth/btservice/ActiveDeviceManager;

    invoke-static {p1}, Lcom/android/bluetooth/btservice/ActiveDeviceManager;->access$200(Lcom/android/bluetooth/btservice/ActiveDeviceManager;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1, v0}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 225
    iget-object p1, p0, Lcom/android/bluetooth/btservice/ActiveDeviceManager$ActiveDeviceManagerHandler;->this$0:Lcom/android/bluetooth/btservice/ActiveDeviceManager;

    invoke-static {p1}, Lcom/android/bluetooth/btservice/ActiveDeviceManager;->access$500(Lcom/android/bluetooth/btservice/ActiveDeviceManager;)Landroid/bluetooth/BluetoothDevice;

    move-result-object p1

    invoke-static {p1, v0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_9

    .line 226
    iget-object p1, p0, Lcom/android/bluetooth/btservice/ActiveDeviceManager$ActiveDeviceManagerHandler;->this$0:Lcom/android/bluetooth/btservice/ActiveDeviceManager;

    invoke-static {p1, v8}, Lcom/android/bluetooth/btservice/ActiveDeviceManager;->access$400(Lcom/android/bluetooth/btservice/ActiveDeviceManager;Landroid/bluetooth/BluetoothDevice;)V

    .line 230
    :cond_9
    goto :goto_0

    .line 177
    :pswitch_5
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/content/Intent;

    .line 178
    const-string v0, "android.bluetooth.adapter.extra.STATE"

    invoke-virtual {p1, v0, v7}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    .line 180
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "handleMessage(MESSAGE_ADAPTER_ACTION_STATE_CHANGED): newState="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v9, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 183
    const/16 v0, 0xc

    if-ne p1, v0, :cond_a

    .line 184
    iget-object p1, p0, Lcom/android/bluetooth/btservice/ActiveDeviceManager$ActiveDeviceManagerHandler;->this$0:Lcom/android/bluetooth/btservice/ActiveDeviceManager;

    invoke-static {p1}, Lcom/android/bluetooth/btservice/ActiveDeviceManager;->access$100(Lcom/android/bluetooth/btservice/ActiveDeviceManager;)V

    .line 187
    :cond_a
    nop

    .line 324
    :cond_b
    :goto_0
    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
