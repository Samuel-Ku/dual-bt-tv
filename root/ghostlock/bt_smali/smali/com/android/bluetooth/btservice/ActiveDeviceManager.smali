.class Lcom/android/bluetooth/btservice/ActiveDeviceManager;
.super Ljava/lang/Object;
.source "ActiveDeviceManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/bluetooth/btservice/ActiveDeviceManager$AudioManagerAudioDeviceCallback;,
        Lcom/android/bluetooth/btservice/ActiveDeviceManager$ActiveDeviceManagerHandler;
    }
.end annotation


# static fields
.field private static final DBG:Z = true

.field private static final MESSAGE_A2DP_ACTION_ACTIVE_DEVICE_CHANGED:I = 0x3

.field private static final MESSAGE_A2DP_ACTION_CONNECTION_STATE_CHANGED:I = 0x2

.field private static final MESSAGE_ADAPTER_ACTION_STATE_CHANGED:I = 0x1

.field private static final MESSAGE_HEARING_AID_ACTION_ACTIVE_DEVICE_CHANGED:I = 0x6

.field private static final MESSAGE_HFP_ACTION_ACTIVE_DEVICE_CHANGED:I = 0x5

.field private static final MESSAGE_HFP_ACTION_CONNECTION_STATE_CHANGED:I = 0x4

.field private static final TAG:Ljava/lang/String; = "BluetoothActiveDeviceManager"


# instance fields
.field private mA2dpActiveDevice:Landroid/bluetooth/BluetoothDevice;

.field private final mA2dpConnectedDevices:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/bluetooth/BluetoothDevice;",
            ">;"
        }
    .end annotation
.end field

.field private final mAdapterService:Lcom/android/bluetooth/btservice/AdapterService;

.field private final mAudioManager:Landroid/media/AudioManager;

.field private final mAudioManagerAudioDeviceCallback:Lcom/android/bluetooth/btservice/ActiveDeviceManager$AudioManagerAudioDeviceCallback;

.field private final mFactory:Lcom/android/bluetooth/btservice/ServiceFactory;

.field private mHandler:Landroid/os/Handler;

.field private mHandlerThread:Landroid/os/HandlerThread;

.field private mHearingAidActiveDevice:Landroid/bluetooth/BluetoothDevice;

.field private mHfpActiveDevice:Landroid/bluetooth/BluetoothDevice;

.field private final mHfpConnectedDevices:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/bluetooth/BluetoothDevice;",
            ">;"
        }
    .end annotation
.end field

.field private final mReceiver:Landroid/content/BroadcastReceiver;


# direct methods
.method constructor <init>(Lcom/android/bluetooth/btservice/AdapterService;Lcom/android/bluetooth/btservice/ServiceFactory;)V
    .locals 2

    .line 367
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 116
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/bluetooth/btservice/ActiveDeviceManager;->mHandlerThread:Landroid/os/HandlerThread;

    .line 117
    iput-object v0, p0, Lcom/android/bluetooth/btservice/ActiveDeviceManager;->mHandler:Landroid/os/Handler;

    .line 121
    new-instance v1, Ljava/util/LinkedList;

    invoke-direct {v1}, Ljava/util/LinkedList;-><init>()V

    iput-object v1, p0, Lcom/android/bluetooth/btservice/ActiveDeviceManager;->mA2dpConnectedDevices:Ljava/util/List;

    .line 122
    new-instance v1, Ljava/util/LinkedList;

    invoke-direct {v1}, Ljava/util/LinkedList;-><init>()V

    iput-object v1, p0, Lcom/android/bluetooth/btservice/ActiveDeviceManager;->mHfpConnectedDevices:Ljava/util/List;

    .line 123
    iput-object v0, p0, Lcom/android/bluetooth/btservice/ActiveDeviceManager;->mA2dpActiveDevice:Landroid/bluetooth/BluetoothDevice;

    .line 124
    iput-object v0, p0, Lcom/android/bluetooth/btservice/ActiveDeviceManager;->mHfpActiveDevice:Landroid/bluetooth/BluetoothDevice;

    .line 125
    iput-object v0, p0, Lcom/android/bluetooth/btservice/ActiveDeviceManager;->mHearingAidActiveDevice:Landroid/bluetooth/BluetoothDevice;

    .line 128
    new-instance v1, Lcom/android/bluetooth/btservice/ActiveDeviceManager$1;

    invoke-direct {v1, p0}, Lcom/android/bluetooth/btservice/ActiveDeviceManager$1;-><init>(Lcom/android/bluetooth/btservice/ActiveDeviceManager;)V

    iput-object v1, p0, Lcom/android/bluetooth/btservice/ActiveDeviceManager;->mReceiver:Landroid/content/BroadcastReceiver;

    .line 368
    iput-object p1, p0, Lcom/android/bluetooth/btservice/ActiveDeviceManager;->mAdapterService:Lcom/android/bluetooth/btservice/AdapterService;

    .line 369
    iput-object p2, p0, Lcom/android/bluetooth/btservice/ActiveDeviceManager;->mFactory:Lcom/android/bluetooth/btservice/ServiceFactory;

    .line 370
    const-string p2, "audio"

    invoke-virtual {p1, p2}, Lcom/android/bluetooth/btservice/AdapterService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/media/AudioManager;

    iput-object p1, p0, Lcom/android/bluetooth/btservice/ActiveDeviceManager;->mAudioManager:Landroid/media/AudioManager;

    .line 371
    new-instance p1, Lcom/android/bluetooth/btservice/ActiveDeviceManager$AudioManagerAudioDeviceCallback;

    invoke-direct {p1, p0, v0}, Lcom/android/bluetooth/btservice/ActiveDeviceManager$AudioManagerAudioDeviceCallback;-><init>(Lcom/android/bluetooth/btservice/ActiveDeviceManager;Lcom/android/bluetooth/btservice/ActiveDeviceManager$1;)V

    iput-object p1, p0, Lcom/android/bluetooth/btservice/ActiveDeviceManager;->mAudioManagerAudioDeviceCallback:Lcom/android/bluetooth/btservice/ActiveDeviceManager$AudioManagerAudioDeviceCallback;

    .line 372
    return-void
.end method

.method static synthetic access$000(Lcom/android/bluetooth/btservice/ActiveDeviceManager;)Landroid/os/Handler;
    .locals 0

    .line 102
    iget-object p0, p0, Lcom/android/bluetooth/btservice/ActiveDeviceManager;->mHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$100(Lcom/android/bluetooth/btservice/ActiveDeviceManager;)V
    .locals 0

    .line 102
    invoke-direct {p0}, Lcom/android/bluetooth/btservice/ActiveDeviceManager;->resetState()V

    return-void
.end method

.method static synthetic access$200(Lcom/android/bluetooth/btservice/ActiveDeviceManager;)Ljava/util/List;
    .locals 0

    .line 102
    iget-object p0, p0, Lcom/android/bluetooth/btservice/ActiveDeviceManager;->mA2dpConnectedDevices:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$300(Lcom/android/bluetooth/btservice/ActiveDeviceManager;)Landroid/bluetooth/BluetoothDevice;
    .locals 0

    .line 102
    iget-object p0, p0, Lcom/android/bluetooth/btservice/ActiveDeviceManager;->mHearingAidActiveDevice:Landroid/bluetooth/BluetoothDevice;

    return-object p0
.end method

.method static synthetic access$302(Lcom/android/bluetooth/btservice/ActiveDeviceManager;Landroid/bluetooth/BluetoothDevice;)Landroid/bluetooth/BluetoothDevice;
    .locals 0

    .line 102
    iput-object p1, p0, Lcom/android/bluetooth/btservice/ActiveDeviceManager;->mHearingAidActiveDevice:Landroid/bluetooth/BluetoothDevice;

    return-object p1
.end method

.method static synthetic access$400(Lcom/android/bluetooth/btservice/ActiveDeviceManager;Landroid/bluetooth/BluetoothDevice;)V
    .locals 0

    .line 102
    invoke-direct {p0, p1}, Lcom/android/bluetooth/btservice/ActiveDeviceManager;->setA2dpActiveDevice(Landroid/bluetooth/BluetoothDevice;)V

    return-void
.end method

.method static synthetic access$500(Lcom/android/bluetooth/btservice/ActiveDeviceManager;)Landroid/bluetooth/BluetoothDevice;
    .locals 0

    .line 102
    iget-object p0, p0, Lcom/android/bluetooth/btservice/ActiveDeviceManager;->mA2dpActiveDevice:Landroid/bluetooth/BluetoothDevice;

    return-object p0
.end method

.method static synthetic access$502(Lcom/android/bluetooth/btservice/ActiveDeviceManager;Landroid/bluetooth/BluetoothDevice;)Landroid/bluetooth/BluetoothDevice;
    .locals 0

    .line 102
    iput-object p1, p0, Lcom/android/bluetooth/btservice/ActiveDeviceManager;->mA2dpActiveDevice:Landroid/bluetooth/BluetoothDevice;

    return-object p1
.end method

.method static synthetic access$600(Lcom/android/bluetooth/btservice/ActiveDeviceManager;Landroid/bluetooth/BluetoothDevice;)V
    .locals 0

    .line 102
    invoke-direct {p0, p1}, Lcom/android/bluetooth/btservice/ActiveDeviceManager;->setHearingAidActiveDevice(Landroid/bluetooth/BluetoothDevice;)V

    return-void
.end method

.method static synthetic access$700(Lcom/android/bluetooth/btservice/ActiveDeviceManager;)Ljava/util/List;
    .locals 0

    .line 102
    iget-object p0, p0, Lcom/android/bluetooth/btservice/ActiveDeviceManager;->mHfpConnectedDevices:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$800(Lcom/android/bluetooth/btservice/ActiveDeviceManager;Landroid/bluetooth/BluetoothDevice;)V
    .locals 0

    .line 102
    invoke-direct {p0, p1}, Lcom/android/bluetooth/btservice/ActiveDeviceManager;->setHfpActiveDevice(Landroid/bluetooth/BluetoothDevice;)V

    return-void
.end method

.method static synthetic access$900(Lcom/android/bluetooth/btservice/ActiveDeviceManager;)Landroid/bluetooth/BluetoothDevice;
    .locals 0

    .line 102
    iget-object p0, p0, Lcom/android/bluetooth/btservice/ActiveDeviceManager;->mHfpActiveDevice:Landroid/bluetooth/BluetoothDevice;

    return-object p0
.end method

.method static synthetic access$902(Lcom/android/bluetooth/btservice/ActiveDeviceManager;Landroid/bluetooth/BluetoothDevice;)Landroid/bluetooth/BluetoothDevice;
    .locals 0

    .line 102
    iput-object p1, p0, Lcom/android/bluetooth/btservice/ActiveDeviceManager;->mHfpActiveDevice:Landroid/bluetooth/BluetoothDevice;

    return-object p1
.end method

.method private resetState()V
    .locals 2

    .line 466
    iget-object v0, p0, Lcom/android/bluetooth/btservice/ActiveDeviceManager;->mA2dpConnectedDevices:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 467
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/bluetooth/btservice/ActiveDeviceManager;->mA2dpActiveDevice:Landroid/bluetooth/BluetoothDevice;

    .line 469
    iget-object v1, p0, Lcom/android/bluetooth/btservice/ActiveDeviceManager;->mHfpConnectedDevices:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 470
    iput-object v0, p0, Lcom/android/bluetooth/btservice/ActiveDeviceManager;->mHfpActiveDevice:Landroid/bluetooth/BluetoothDevice;

    .line 472
    iput-object v0, p0, Lcom/android/bluetooth/btservice/ActiveDeviceManager;->mHearingAidActiveDevice:Landroid/bluetooth/BluetoothDevice;

    .line 473
    return-void
.end method

.method private setA2dpActiveDevice(Landroid/bluetooth/BluetoothDevice;)V
    .locals 2

    .line 425
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setA2dpActiveDevice("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "BluetoothActiveDeviceManager"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 427
    iget-object v0, p0, Lcom/android/bluetooth/btservice/ActiveDeviceManager;->mFactory:Lcom/android/bluetooth/btservice/ServiceFactory;

    invoke-virtual {v0}, Lcom/android/bluetooth/btservice/ServiceFactory;->getA2dpService()Lcom/android/bluetooth/a2dp/A2dpService;

    move-result-object v0

    .line 428
    if-nez v0, :cond_0

    .line 429
    return-void

    .line 431
    :cond_0
    invoke-virtual {v0, p1}, Lcom/android/bluetooth/a2dp/A2dpService;->setActiveDevice(Landroid/bluetooth/BluetoothDevice;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 432
    return-void

    .line 434
    :cond_1
    iput-object p1, p0, Lcom/android/bluetooth/btservice/ActiveDeviceManager;->mA2dpActiveDevice:Landroid/bluetooth/BluetoothDevice;

    .line 435
    return-void
.end method

.method private setHearingAidActiveDevice(Landroid/bluetooth/BluetoothDevice;)V
    .locals 2

    .line 453
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setHearingAidActiveDevice("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "BluetoothActiveDeviceManager"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 455
    iget-object v0, p0, Lcom/android/bluetooth/btservice/ActiveDeviceManager;->mFactory:Lcom/android/bluetooth/btservice/ServiceFactory;

    invoke-virtual {v0}, Lcom/android/bluetooth/btservice/ServiceFactory;->getHearingAidService()Lcom/android/bluetooth/hearingaid/HearingAidService;

    move-result-object v0

    .line 456
    if-nez v0, :cond_0

    .line 457
    return-void

    .line 459
    :cond_0
    invoke-virtual {v0, p1}, Lcom/android/bluetooth/hearingaid/HearingAidService;->setActiveDevice(Landroid/bluetooth/BluetoothDevice;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 460
    return-void

    .line 462
    :cond_1
    iput-object p1, p0, Lcom/android/bluetooth/btservice/ActiveDeviceManager;->mHearingAidActiveDevice:Landroid/bluetooth/BluetoothDevice;

    .line 463
    return-void
.end method

.method private setHfpActiveDevice(Landroid/bluetooth/BluetoothDevice;)V
    .locals 2

    .line 439
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setHfpActiveDevice("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "BluetoothActiveDeviceManager"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 441
    iget-object v0, p0, Lcom/android/bluetooth/btservice/ActiveDeviceManager;->mFactory:Lcom/android/bluetooth/btservice/ServiceFactory;

    invoke-virtual {v0}, Lcom/android/bluetooth/btservice/ServiceFactory;->getHeadsetService()Lcom/android/bluetooth/hfp/HeadsetService;

    move-result-object v0

    .line 442
    if-nez v0, :cond_0

    .line 443
    return-void

    .line 445
    :cond_0
    invoke-virtual {v0, p1}, Lcom/android/bluetooth/hfp/HeadsetService;->setActiveDevice(Landroid/bluetooth/BluetoothDevice;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 446
    return-void

    .line 448
    :cond_1
    iput-object p1, p0, Lcom/android/bluetooth/btservice/ActiveDeviceManager;->mHfpActiveDevice:Landroid/bluetooth/BluetoothDevice;

    .line 449
    return-void
.end method


# virtual methods
.method cleanup()V
    .locals 2

    .line 397
    const-string v0, "BluetoothActiveDeviceManager"

    const-string v1, "cleanup()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 400
    iget-object v0, p0, Lcom/android/bluetooth/btservice/ActiveDeviceManager;->mAudioManager:Landroid/media/AudioManager;

    iget-object v1, p0, Lcom/android/bluetooth/btservice/ActiveDeviceManager;->mAudioManagerAudioDeviceCallback:Lcom/android/bluetooth/btservice/ActiveDeviceManager$AudioManagerAudioDeviceCallback;

    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->unregisterAudioDeviceCallback(Landroid/media/AudioDeviceCallback;)V

    .line 401
    iget-object v0, p0, Lcom/android/bluetooth/btservice/ActiveDeviceManager;->mAdapterService:Lcom/android/bluetooth/btservice/AdapterService;

    iget-object v1, p0, Lcom/android/bluetooth/btservice/ActiveDeviceManager;->mReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Lcom/android/bluetooth/btservice/AdapterService;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 402
    iget-object v0, p0, Lcom/android/bluetooth/btservice/ActiveDeviceManager;->mHandlerThread:Landroid/os/HandlerThread;

    if-eqz v0, :cond_0

    .line 403
    invoke-virtual {v0}, Landroid/os/HandlerThread;->quit()Z

    .line 404
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/bluetooth/btservice/ActiveDeviceManager;->mHandlerThread:Landroid/os/HandlerThread;

    .line 406
    :cond_0
    invoke-direct {p0}, Lcom/android/bluetooth/btservice/ActiveDeviceManager;->resetState()V

    .line 407
    return-void
.end method

.method getA2dpActiveDevice()Landroid/bluetooth/BluetoothDevice;
    .locals 1

    .line 482
    iget-object v0, p0, Lcom/android/bluetooth/btservice/ActiveDeviceManager;->mA2dpActiveDevice:Landroid/bluetooth/BluetoothDevice;

    return-object v0
.end method

.method getBroadcastReceiver()Landroid/content/BroadcastReceiver;
    .locals 1

    .line 477
    iget-object v0, p0, Lcom/android/bluetooth/btservice/ActiveDeviceManager;->mReceiver:Landroid/content/BroadcastReceiver;

    return-object v0
.end method

.method public getHandlerLooper()Landroid/os/Looper;
    .locals 1

    .line 417
    iget-object v0, p0, Lcom/android/bluetooth/btservice/ActiveDeviceManager;->mHandlerThread:Landroid/os/HandlerThread;

    if-nez v0, :cond_0

    .line 418
    const/4 v0, 0x0

    return-object v0

    .line 420
    :cond_0
    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v0

    return-object v0
.end method

.method getHearingAidActiveDevice()Landroid/bluetooth/BluetoothDevice;
    .locals 1

    .line 492
    iget-object v0, p0, Lcom/android/bluetooth/btservice/ActiveDeviceManager;->mHearingAidActiveDevice:Landroid/bluetooth/BluetoothDevice;

    return-object v0
.end method

.method getHfpActiveDevice()Landroid/bluetooth/BluetoothDevice;
    .locals 1

    .line 487
    iget-object v0, p0, Lcom/android/bluetooth/btservice/ActiveDeviceManager;->mHfpActiveDevice:Landroid/bluetooth/BluetoothDevice;

    return-object v0
.end method

.method start()V
    .locals 3

    .line 376
    const-string v0, "BluetoothActiveDeviceManager"

    const-string v1, "start()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 379
    new-instance v1, Landroid/os/HandlerThread;

    invoke-direct {v1, v0}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object v1, p0, Lcom/android/bluetooth/btservice/ActiveDeviceManager;->mHandlerThread:Landroid/os/HandlerThread;

    .line 380
    invoke-virtual {v1}, Landroid/os/HandlerThread;->start()V

    .line 381
    new-instance v0, Lcom/android/bluetooth/btservice/ActiveDeviceManager$ActiveDeviceManagerHandler;

    iget-object v1, p0, Lcom/android/bluetooth/btservice/ActiveDeviceManager;->mHandlerThread:Landroid/os/HandlerThread;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/android/bluetooth/btservice/ActiveDeviceManager$ActiveDeviceManagerHandler;-><init>(Lcom/android/bluetooth/btservice/ActiveDeviceManager;Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/android/bluetooth/btservice/ActiveDeviceManager;->mHandler:Landroid/os/Handler;

    .line 383
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 384
    const-string v1, "android.bluetooth.adapter.action.STATE_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 385
    const-string v1, "android.bluetooth.a2dp.profile.action.CONNECTION_STATE_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 386
    const-string v1, "android.bluetooth.a2dp.profile.action.ACTIVE_DEVICE_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 387
    const-string v1, "android.bluetooth.headset.profile.action.CONNECTION_STATE_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 388
    const-string v1, "android.bluetooth.headset.profile.action.ACTIVE_DEVICE_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 389
    const-string v1, "android.bluetooth.hearingaid.profile.action.ACTIVE_DEVICE_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 390
    iget-object v1, p0, Lcom/android/bluetooth/btservice/ActiveDeviceManager;->mAdapterService:Lcom/android/bluetooth/btservice/AdapterService;

    iget-object v2, p0, Lcom/android/bluetooth/btservice/ActiveDeviceManager;->mReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v1, v2, v0}, Lcom/android/bluetooth/btservice/AdapterService;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 392
    iget-object v0, p0, Lcom/android/bluetooth/btservice/ActiveDeviceManager;->mAudioManager:Landroid/media/AudioManager;

    iget-object v1, p0, Lcom/android/bluetooth/btservice/ActiveDeviceManager;->mAudioManagerAudioDeviceCallback:Lcom/android/bluetooth/btservice/ActiveDeviceManager$AudioManagerAudioDeviceCallback;

    iget-object v2, p0, Lcom/android/bluetooth/btservice/ActiveDeviceManager;->mHandler:Landroid/os/Handler;

    invoke-virtual {v0, v1, v2}, Landroid/media/AudioManager;->registerAudioDeviceCallback(Landroid/media/AudioDeviceCallback;Landroid/os/Handler;)V

    .line 393
    return-void
.end method

.method wiredAudioDeviceConnected()V
    .locals 2

    .line 502
    const-string v0, "BluetoothActiveDeviceManager"

    const-string v1, "wiredAudioDeviceConnected"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 504
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/android/bluetooth/btservice/ActiveDeviceManager;->setA2dpActiveDevice(Landroid/bluetooth/BluetoothDevice;)V

    .line 505
    invoke-direct {p0, v0}, Lcom/android/bluetooth/btservice/ActiveDeviceManager;->setHfpActiveDevice(Landroid/bluetooth/BluetoothDevice;)V

    .line 506
    invoke-direct {p0, v0}, Lcom/android/bluetooth/btservice/ActiveDeviceManager;->setHearingAidActiveDevice(Landroid/bluetooth/BluetoothDevice;)V

    .line 507
    return-void
.end method
