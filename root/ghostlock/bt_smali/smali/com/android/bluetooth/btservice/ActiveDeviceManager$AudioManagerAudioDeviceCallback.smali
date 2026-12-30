.class Lcom/android/bluetooth/btservice/ActiveDeviceManager$AudioManagerAudioDeviceCallback;
.super Landroid/media/AudioDeviceCallback;
.source "ActiveDeviceManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/bluetooth/btservice/ActiveDeviceManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "AudioManagerAudioDeviceCallback"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/bluetooth/btservice/ActiveDeviceManager;


# direct methods
.method private constructor <init>(Lcom/android/bluetooth/btservice/ActiveDeviceManager;)V
    .locals 0

    .line 328
    iput-object p1, p0, Lcom/android/bluetooth/btservice/ActiveDeviceManager$AudioManagerAudioDeviceCallback;->this$0:Lcom/android/bluetooth/btservice/ActiveDeviceManager;

    invoke-direct {p0}, Landroid/media/AudioDeviceCallback;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/bluetooth/btservice/ActiveDeviceManager;Lcom/android/bluetooth/btservice/ActiveDeviceManager$1;)V
    .locals 0

    .line 328
    invoke-direct {p0, p1}, Lcom/android/bluetooth/btservice/ActiveDeviceManager$AudioManagerAudioDeviceCallback;-><init>(Lcom/android/bluetooth/btservice/ActiveDeviceManager;)V

    return-void
.end method

.method private isWiredAudioHeadset(Landroid/media/AudioDeviceInfo;)Z
    .locals 1

    .line 330
    invoke-virtual {p1}, Landroid/media/AudioDeviceInfo;->getType()I

    move-result p1

    const/4 v0, 0x3

    if-eq p1, v0, :cond_0

    const/4 v0, 0x4

    if-eq p1, v0, :cond_0

    const/16 v0, 0x16

    if-eq p1, v0, :cond_0

    .line 338
    const/4 p1, 0x0

    return p1

    .line 334
    :cond_0
    const/4 p1, 0x1

    return p1
.end method


# virtual methods
.method public onAudioDevicesAdded([Landroid/media/AudioDeviceInfo;)V
    .locals 7

    .line 344
    const-string v0, "BluetoothActiveDeviceManager"

    const-string v1, "onAudioDevicesAdded"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 346
    nop

    .line 347
    array-length v1, p1

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_1

    aget-object v4, p1, v3

    .line 349
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Audio device added: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Landroid/media/AudioDeviceInfo;->getProductName()Ljava/lang/CharSequence;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v6, " type: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 350
    invoke-virtual {v4}, Landroid/media/AudioDeviceInfo;->getType()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 349
    invoke-static {v0, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 352
    invoke-direct {p0, v4}, Lcom/android/bluetooth/btservice/ActiveDeviceManager$AudioManagerAudioDeviceCallback;->isWiredAudioHeadset(Landroid/media/AudioDeviceInfo;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 353
    nop

    .line 354
    const/4 v2, 0x1

    goto :goto_1

    .line 347
    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 357
    :cond_1
    :goto_1
    if-eqz v2, :cond_2

    .line 358
    iget-object p1, p0, Lcom/android/bluetooth/btservice/ActiveDeviceManager$AudioManagerAudioDeviceCallback;->this$0:Lcom/android/bluetooth/btservice/ActiveDeviceManager;

    invoke-virtual {p1}, Lcom/android/bluetooth/btservice/ActiveDeviceManager;->wiredAudioDeviceConnected()V

    .line 360
    :cond_2
    return-void
.end method

.method public onAudioDevicesRemoved([Landroid/media/AudioDeviceInfo;)V
    .locals 0

    .line 364
    return-void
.end method
