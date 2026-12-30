.class Lcom/android/bluetooth/avrcp/AvrcpVolumeManager;
.super Landroid/media/AudioDeviceCallback;
.source "AvrcpVolumeManager.java"


# static fields
.field private static final AVRCP_MAX_VOL:I = 0x7f

.field public static final DEBUG:Z = true

.field private static final STREAM_MUSIC:I = 0x3

.field public static final TAG:Ljava/lang/String; = "AvrcpVolumeManager"

.field private static final VOLUME_BLACKLIST:Ljava/lang/String; = "absolute_volume_blacklist"

.field private static final VOLUME_CHANGE_LOGGER_SIZE:I = 0x1e

.field private static final VOLUME_CHANGE_LOG_TITLE:Ljava/lang/String; = "Volume Events"

.field private static final VOLUME_MAP:Ljava/lang/String; = "bluetooth_volume_map"

.field private static sDeviceMaxVolume:I

.field private static sNewDeviceVolume:I


# instance fields
.field private IgnoreUISync:Z

.field private avrcpVolumeFlag:Z

.field mAbsoluteVolumeSupported:Z

.field mAudioManager:Landroid/media/AudioManager;

.field private final mClearUISyncFlag:Ljava/lang/Runnable;

.field mContext:Landroid/content/Context;

.field mCurrentDevice:Landroid/bluetooth/BluetoothDevice;

.field mDeviceMap:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Landroid/bluetooth/BluetoothDevice;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private final mHandler:Landroid/os/Handler;

.field mNativeInterface:Lcom/android/bluetooth/avrcp/AvrcpNativeInterface;

.field private final mVolumeEventLogger:Lcom/android/bluetooth/avrcp/AvrcpEventLogger;

.field mVolumeMap:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Landroid/bluetooth/BluetoothDevice;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 50
    const/4 v0, 0x0

    sput v0, Lcom/android/bluetooth/avrcp/AvrcpVolumeManager;->sDeviceMaxVolume:I

    .line 51
    sput v0, Lcom/android/bluetooth/avrcp/AvrcpVolumeManager;->sNewDeviceVolume:I

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Landroid/media/AudioManager;Lcom/android/bluetooth/avrcp/AvrcpNativeInterface;)V
    .locals 4

    .line 125
    invoke-direct {p0}, Landroid/media/AudioDeviceCallback;-><init>()V

    .line 53
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/bluetooth/avrcp/AvrcpVolumeManager;->IgnoreUISync:Z

    .line 55
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/android/bluetooth/avrcp/AvrcpVolumeManager;->avrcpVolumeFlag:Z

    .line 57
    new-instance v1, Landroid/os/Handler;

    invoke-direct {v1}, Landroid/os/Handler;-><init>()V

    iput-object v1, p0, Lcom/android/bluetooth/avrcp/AvrcpVolumeManager;->mHandler:Landroid/os/Handler;

    .line 58
    new-instance v1, Lcom/android/bluetooth/avrcp/AvrcpVolumeManager$1;

    invoke-direct {v1, p0}, Lcom/android/bluetooth/avrcp/AvrcpVolumeManager$1;-><init>(Lcom/android/bluetooth/avrcp/AvrcpVolumeManager;)V

    iput-object v1, p0, Lcom/android/bluetooth/avrcp/AvrcpVolumeManager;->mClearUISyncFlag:Ljava/lang/Runnable;

    .line 65
    new-instance v1, Lcom/android/bluetooth/avrcp/AvrcpEventLogger;

    const/16 v2, 0x1e

    const-string v3, "Volume Events"

    invoke-direct {v1, v2, v3}, Lcom/android/bluetooth/avrcp/AvrcpEventLogger;-><init>(ILjava/lang/String;)V

    iput-object v1, p0, Lcom/android/bluetooth/avrcp/AvrcpVolumeManager;->mVolumeEventLogger:Lcom/android/bluetooth/avrcp/AvrcpEventLogger;

    .line 72
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Lcom/android/bluetooth/avrcp/AvrcpVolumeManager;->mDeviceMap:Ljava/util/HashMap;

    .line 73
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Lcom/android/bluetooth/avrcp/AvrcpVolumeManager;->mVolumeMap:Ljava/util/HashMap;

    .line 74
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/android/bluetooth/avrcp/AvrcpVolumeManager;->mCurrentDevice:Landroid/bluetooth/BluetoothDevice;

    .line 75
    iput-boolean v0, p0, Lcom/android/bluetooth/avrcp/AvrcpVolumeManager;->mAbsoluteVolumeSupported:Z

    .line 126
    iput-object p1, p0, Lcom/android/bluetooth/avrcp/AvrcpVolumeManager;->mContext:Landroid/content/Context;

    .line 127
    iput-object p2, p0, Lcom/android/bluetooth/avrcp/AvrcpVolumeManager;->mAudioManager:Landroid/media/AudioManager;

    .line 128
    iput-object p3, p0, Lcom/android/bluetooth/avrcp/AvrcpVolumeManager;->mNativeInterface:Lcom/android/bluetooth/avrcp/AvrcpNativeInterface;

    .line 129
    const/4 p1, 0x3

    invoke-virtual {p2, p1}, Landroid/media/AudioManager;->getStreamMaxVolume(I)I

    move-result p1

    sput p1, Lcom/android/bluetooth/avrcp/AvrcpVolumeManager;->sDeviceMaxVolume:I

    .line 130
    div-int/lit8 p1, p1, 0x2

    sput p1, Lcom/android/bluetooth/avrcp/AvrcpVolumeManager;->sNewDeviceVolume:I

    .line 132
    iget-object p1, p0, Lcom/android/bluetooth/avrcp/AvrcpVolumeManager;->mAudioManager:Landroid/media/AudioManager;

    invoke-virtual {p1, p0, v1}, Landroid/media/AudioManager;->registerAudioDeviceCallback(Landroid/media/AudioDeviceCallback;Landroid/os/Handler;)V

    .line 137
    invoke-direct {p0}, Lcom/android/bluetooth/avrcp/AvrcpVolumeManager;->getVolumeMap()Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object p1

    .line 138
    invoke-direct {p0}, Lcom/android/bluetooth/avrcp/AvrcpVolumeManager;->getVolumeMap()Landroid/content/SharedPreferences;

    move-result-object p2

    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    .line 139
    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/util/Map$Entry;

    .line 140
    invoke-interface {p3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 141
    invoke-interface {p3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p3

    .line 142
    invoke-static {}, Landroid/bluetooth/BluetoothAdapter;->getDefaultAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/bluetooth/BluetoothAdapter;->getRemoteDevice(Ljava/lang/String;)Landroid/bluetooth/BluetoothDevice;

    move-result-object v1

    .line 144
    instance-of v2, p3, Ljava/lang/Integer;

    if-eqz v2, :cond_0

    invoke-virtual {v1}, Landroid/bluetooth/BluetoothDevice;->getBondState()I

    move-result v2

    const/16 v3, 0xc

    if-ne v2, v3, :cond_0

    .line 145
    iget-object v0, p0, Lcom/android/bluetooth/avrcp/AvrcpVolumeManager;->mVolumeMap:Ljava/util/HashMap;

    check-cast p3, Ljava/lang/Integer;

    invoke-virtual {v0, v1, p3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    .line 147
    :cond_0
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Removing "

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " from the volume map"

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p3}, Lcom/android/bluetooth/avrcp/AvrcpVolumeManager;->d(Ljava/lang/String;)V

    .line 148
    invoke-interface {p2, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 150
    :goto_1
    goto :goto_0

    .line 151
    :cond_1
    invoke-interface {p2}, Landroid/content/SharedPreferences$Editor;->apply()V

    invoke-static {p0}, Lcom/android/bluetooth/avrcp/VolHook;->init(Ljava/lang/Object;)V

    .line 152
    return-void
.end method

.method static synthetic access$002(Lcom/android/bluetooth/avrcp/AvrcpVolumeManager;Z)Z
    .locals 0

    .line 39
    iput-boolean p1, p0, Lcom/android/bluetooth/avrcp/AvrcpVolumeManager;->IgnoreUISync:Z

    return p1
.end method

.method static avrcpToSystemVolume(I)I
    .locals 4

    .line 79
    int-to-double v0, p0

    sget p0, Lcom/android/bluetooth/avrcp/AvrcpVolumeManager;->sDeviceMaxVolume:I

    int-to-double v2, p0

    mul-double/2addr v0, v2

    const-wide v2, 0x405fc00000000000L    # 127.0

    div-double/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->round(D)J

    move-result-wide v0

    long-to-int p0, v0

    return p0
.end method

.method static d(Ljava/lang/String;)V
    .locals 1

    .line 388
    const-string v0, "AvrcpVolumeManager"

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 390
    return-void
.end method

.method private getVolumeMap()Landroid/content/SharedPreferences;
    .locals 3

    .line 91
    iget-object v0, p0, Lcom/android/bluetooth/avrcp/AvrcpVolumeManager;->mContext:Landroid/content/Context;

    const-string v1, "bluetooth_volume_map"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0
.end method

.method private switchVolumeDevice(Landroid/bluetooth/BluetoothDevice;)V
    .locals 6

    .line 97
    iget-object v0, p0, Lcom/android/bluetooth/avrcp/AvrcpVolumeManager;->mDeviceMap:Ljava/util/HashMap;

    monitor-enter v0

    .line 98
    :try_start_0
    iget-object v1, p0, Lcom/android/bluetooth/avrcp/AvrcpVolumeManager;->mDeviceMap:Ljava/util/HashMap;

    invoke-virtual {v1, p1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 99
    const-string v1, "AvrcpVolumeManager"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "switchVolumeDevice: Device isn\'t connected: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 100
    monitor-exit v0

    return-void

    .line 105
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "switchVolumeDevice: Set Absolute volume support to "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/bluetooth/avrcp/AvrcpVolumeManager;->mDeviceMap:Ljava/util/HashMap;

    invoke-virtual {v2, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/android/bluetooth/avrcp/AvrcpVolumeManager;->d(Ljava/lang/String;)V

    .line 106
    iget-object v1, p0, Lcom/android/bluetooth/avrcp/AvrcpVolumeManager;->mAudioManager:Landroid/media/AudioManager;

    invoke-virtual {p1}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/android/bluetooth/avrcp/AvrcpVolumeManager;->mDeviceMap:Ljava/util/HashMap;

    invoke-virtual {v3, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    invoke-virtual {v1, v2, v3}, Landroid/media/AudioManager;->avrcpSupportsAbsoluteVolume(Ljava/lang/String;Z)V

    .line 109
    sget v1, Lcom/android/bluetooth/avrcp/AvrcpVolumeManager;->sNewDeviceVolume:I

    invoke-virtual {p0, p1, v1}, Lcom/android/bluetooth/avrcp/AvrcpVolumeManager;->getVolume(Landroid/bluetooth/BluetoothDevice;I)I

    move-result v1

    .line 111
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "switchVolumeDevice: savedVolume="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/android/bluetooth/avrcp/AvrcpVolumeManager;->d(Ljava/lang/String;)V

    .line 114
    iget-object v2, p0, Lcom/android/bluetooth/avrcp/AvrcpVolumeManager;->mDeviceMap:Ljava/util/HashMap;

    invoke-virtual {v2, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 115
    invoke-static {v1}, Lcom/android/bluetooth/avrcp/AvrcpVolumeManager;->systemToAvrcpVolume(I)I

    move-result v1

    .line 116
    iget-object v2, p0, Lcom/android/bluetooth/avrcp/AvrcpVolumeManager;->mVolumeEventLogger:Lcom/android/bluetooth/avrcp/AvrcpEventLogger;

    const-string v3, "AvrcpVolumeManager"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "switchVolumeDevice: Updating device volume: avrcpVolume="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Lcom/android/bluetooth/avrcp/AvrcpEventLogger;->logd(Ljava/lang/String;Ljava/lang/String;)V

    .line 118
    iget-object v2, p0, Lcom/android/bluetooth/avrcp/AvrcpVolumeManager;->mNativeInterface:Lcom/android/bluetooth/avrcp/AvrcpNativeInterface;

    invoke-virtual {p1}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1, v1}, Lcom/android/bluetooth/avrcp/AvrcpNativeInterface;->sendVolumeChanged(Ljava/lang/String;I)V

    .line 121
    :cond_1
    monitor-exit v0

    .line 122
    return-void

    .line 121
    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method static systemToAvrcpVolume(I)I
    .locals 4

    .line 84
    int-to-double v0, p0

    const-wide v2, 0x405fc00000000000L    # 127.0

    mul-double/2addr v0, v2

    sget p0, Lcom/android/bluetooth/avrcp/AvrcpVolumeManager;->sDeviceMaxVolume:I

    int-to-double v2, p0

    div-double/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->floor(D)D

    move-result-wide v0

    double-to-int p0, v0

    .line 86
    const/16 v0, 0x7f

    if-le p0, v0, :cond_0

    move p0, v0

    .line 87
    :cond_0
    return p0
.end method


# virtual methods
.method declared-synchronized deviceConnected(Landroid/bluetooth/BluetoothDevice;Z)V
    .locals 2

    monitor-enter p0

    .line 321
    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "deviceConnected: device="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " absoluteVolume="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/bluetooth/avrcp/AvrcpVolumeManager;->d(Ljava/lang/String;)V

    .line 323
    iget-object v0, p0, Lcom/android/bluetooth/avrcp/AvrcpVolumeManager;->mDeviceMap:Ljava/util/HashMap;

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 327
    iget-object p2, p0, Lcom/android/bluetooth/avrcp/AvrcpVolumeManager;->mCurrentDevice:Landroid/bluetooth/BluetoothDevice;

    invoke-virtual {p1, p2}, Landroid/bluetooth/BluetoothDevice;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 328
    invoke-direct {p0, p1}, Lcom/android/bluetooth/avrcp/AvrcpVolumeManager;->switchVolumeDevice(Landroid/bluetooth/BluetoothDevice;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 330
    :cond_0
    monitor-exit p0

    return-void

    .line 320
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method declared-synchronized deviceDisconnected(Landroid/bluetooth/BluetoothDevice;)V
    .locals 2

    monitor-enter p0

    .line 344
    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "deviceDisconnected: device="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/bluetooth/avrcp/AvrcpVolumeManager;->d(Ljava/lang/String;)V

    .line 345
    iget-object v0, p0, Lcom/android/bluetooth/avrcp/AvrcpVolumeManager;->mDeviceMap:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 346
    monitor-exit p0

    return-void

    .line 343
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public dump(Ljava/lang/StringBuilder;)V
    .locals 12

    .line 349
    const-string v0, "AvrcpVolumeManager:\n"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 350
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "  mCurrentDevice: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/bluetooth/avrcp/AvrcpVolumeManager;->mCurrentDevice:Landroid/bluetooth/BluetoothDevice;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 351
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "  Current System Volume: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/bluetooth/avrcp/AvrcpVolumeManager;->mAudioManager:Landroid/media/AudioManager;

    const/4 v3, 0x3

    invoke-virtual {v2, v3}, Landroid/media/AudioManager;->getStreamVolume(I)I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 352
    const-string v0, "  Device Volume Memory Map:\n"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 353
    const/4 v0, 0x4

    new-array v2, v0, [Ljava/lang/Object;

    const-string v4, "Device Address"

    const/4 v5, 0x0

    aput-object v4, v2, v5

    const-string v4, "Device Name"

    const/4 v6, 0x1

    aput-object v4, v2, v6

    const-string v4, "Vol"

    const/4 v7, 0x2

    aput-object v4, v2, v7

    const-string v4, "AbsVol"

    aput-object v4, v2, v3

    const-string v4, "    %-17s : %-14s : %3s : %s\n"

    invoke-static {v4, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 355
    invoke-direct {p0}, Lcom/android/bluetooth/avrcp/AvrcpVolumeManager;->getVolumeMap()Landroid/content/SharedPreferences;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object v2

    .line 356
    invoke-interface {v2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_4

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    .line 357
    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v8

    .line 358
    invoke-static {}, Landroid/bluetooth/BluetoothAdapter;->getDefaultAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object v9

    .line 359
    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v9, v4}, Landroid/bluetooth/BluetoothAdapter;->getRemoteDevice(Ljava/lang/String;)Landroid/bluetooth/BluetoothDevice;

    move-result-object v4

    .line 361
    invoke-virtual {v4}, Landroid/bluetooth/BluetoothDevice;->getName()Ljava/lang/String;

    move-result-object v9

    .line 362
    if-nez v9, :cond_0

    .line 363
    const-string v9, ""

    goto :goto_1

    .line 364
    :cond_0
    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v10

    const/16 v11, 0xe

    if-le v10, v11, :cond_1

    .line 365
    const/16 v10, 0xb

    invoke-virtual {v9, v5, v10}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v9

    const-string v10, "..."

    invoke-virtual {v9, v10}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 368
    :cond_1
    :goto_1
    nop

    .line 369
    iget-object v10, p0, Lcom/android/bluetooth/avrcp/AvrcpVolumeManager;->mDeviceMap:Ljava/util/HashMap;

    invoke-virtual {v10, v4}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_2

    .line 370
    iget-object v10, p0, Lcom/android/bluetooth/avrcp/AvrcpVolumeManager;->mDeviceMap:Ljava/util/HashMap;

    invoke-virtual {v10, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Boolean;

    invoke-virtual {v10}, Ljava/lang/Boolean;->toString()Ljava/lang/String;

    move-result-object v10

    goto :goto_2

    .line 369
    :cond_2
    const-string v10, "NotConnected"

    .line 373
    :goto_2
    instance-of v11, v8, Ljava/lang/Integer;

    if-eqz v11, :cond_3

    .line 374
    new-array v11, v0, [Ljava/lang/Object;

    .line 375
    invoke-virtual {v4}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v11, v5

    aput-object v9, v11, v6

    check-cast v8, Ljava/lang/Integer;

    aput-object v8, v11, v7

    aput-object v10, v11, v3

    .line 374
    const-string v4, "    %-17s : %-14s : %3d : %s\n"

    invoke-static {v4, v11}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 377
    :cond_3
    goto :goto_0

    .line 379
    :cond_4
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 380
    iget-object v2, p0, Lcom/android/bluetooth/avrcp/AvrcpVolumeManager;->mVolumeEventLogger:Lcom/android/bluetooth/avrcp/AvrcpEventLogger;

    invoke-virtual {v2, v0}, Lcom/android/bluetooth/avrcp/AvrcpEventLogger;->dump(Ljava/lang/StringBuilder;)V

    .line 382
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "(?m)^"

    const-string v4, "  "

    invoke-virtual {v2, v3, v4}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 383
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 384
    return-void
.end method

.method getAbsoluteVolumeSupported(Landroid/bluetooth/BluetoothDevice;)Z
    .locals 1

    .line 280
    iget-object v0, p0, Lcom/android/bluetooth/avrcp/AvrcpVolumeManager;->mDeviceMap:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 281
    iget-object v0, p0, Lcom/android/bluetooth/avrcp/AvrcpVolumeManager;->mDeviceMap:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    return p1

    .line 283
    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public getNewDeviceVolume()I
    .locals 1

    .line 209
    sget v0, Lcom/android/bluetooth/avrcp/AvrcpVolumeManager;->sNewDeviceVolume:I

    return v0
.end method

.method declared-synchronized getVolume(Landroid/bluetooth/BluetoothDevice;I)I
    .locals 3

    monitor-enter p0

    .line 188
    :try_start_0
    iget-object p2, p0, Lcom/android/bluetooth/avrcp/AvrcpVolumeManager;->mVolumeMap:Ljava/util/HashMap;

    invoke-virtual {p2, p1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 191
    iget-object p1, p0, Lcom/android/bluetooth/avrcp/AvrcpVolumeManager;->mContext:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    const-string p2, "volume_music_bt_a2dp"

    const/16 v0, 0x19

    invoke-static {p1, p2, v0}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p1

    .line 192
    const-string p2, "AvrcpVolumeManager"

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "getVolume Default Volume: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 193
    monitor-exit p0

    return p1

    .line 198
    :cond_0
    const/4 p1, 0x0

    .line 200
    :try_start_1
    iget-object p2, p0, Lcom/android/bluetooth/avrcp/AvrcpVolumeManager;->mContext:Landroid/content/Context;

    invoke-virtual {p2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p2

    const-string v0, "volume_music_bt_a2dp"

    invoke-static {p2, v0}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;)I

    move-result p1

    .line 201
    const-string p2, "AvrcpVolumeManager"

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "getVolume: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catch Landroid/provider/Settings$SettingNotFoundException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 204
    goto :goto_0

    .line 202
    :catch_0
    move-exception p2

    .line 203
    :try_start_2
    const-string v0, "AvrcpVolumeManager"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "gSettingNotFoundException: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v0, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 205
    :goto_0
    monitor-exit p0

    return p1

    .line 187
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized onAudioDevicesAdded([Landroid/media/AudioDeviceInfo;)V
    .locals 4

    monitor-enter p0

    .line 288
    :try_start_0
    iget-object v0, p0, Lcom/android/bluetooth/avrcp/AvrcpVolumeManager;->mCurrentDevice:Landroid/bluetooth/BluetoothDevice;

    if-nez v0, :cond_0

    .line 289
    const-string p1, "onAudioDevicesAdded: Not expecting device changed"

    invoke-static {p1}, Lcom/android/bluetooth/avrcp/AvrcpVolumeManager;->d(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 290
    monitor-exit p0

    return-void

    .line 293
    :cond_0
    nop

    .line 294
    :try_start_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onAudioDevicesAdded: size: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    array-length v1, p1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/bluetooth/avrcp/AvrcpVolumeManager;->d(Ljava/lang/String;)V

    .line 295
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    array-length v2, p1

    if-ge v1, v2, :cond_2

    .line 296
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onAudioDevicesAdded: address="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v3, p1, v1

    invoke-virtual {v3}, Landroid/media/AudioDeviceInfo;->getAddress()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/android/bluetooth/avrcp/AvrcpVolumeManager;->d(Ljava/lang/String;)V

    .line 297
    aget-object v2, p1, v1

    invoke-virtual {v2}, Landroid/media/AudioDeviceInfo;->getType()I

    move-result v2

    const/16 v3, 0x8

    if-ne v2, v3, :cond_1

    aget-object v2, p1, v1

    .line 298
    invoke-virtual {v2}, Landroid/media/AudioDeviceInfo;->getAddress()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/android/bluetooth/avrcp/AvrcpVolumeManager;->mCurrentDevice:Landroid/bluetooth/BluetoothDevice;

    invoke-virtual {v3}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 299
    nop

    .line 300
    const/4 v0, 0x1

    goto :goto_1

    .line 295
    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 304
    :cond_2
    :goto_1
    if-nez v0, :cond_3

    .line 305
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Didn\'t find deferred device in list: device="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/android/bluetooth/avrcp/AvrcpVolumeManager;->mCurrentDevice:Landroid/bluetooth/BluetoothDevice;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/android/bluetooth/avrcp/AvrcpVolumeManager;->d(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 306
    monitor-exit p0

    return-void

    .line 312
    :cond_3
    :try_start_2
    iget-object p1, p0, Lcom/android/bluetooth/avrcp/AvrcpVolumeManager;->mDeviceMap:Ljava/util/HashMap;

    iget-object v0, p0, Lcom/android/bluetooth/avrcp/AvrcpVolumeManager;->mCurrentDevice:Landroid/bluetooth/BluetoothDevice;

    invoke-virtual {p1, v0}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    .line 313
    const-string p1, "AvrcpVolumeManager"

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "volumeDeviceSwitched: Device isn\'t connected: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/bluetooth/avrcp/AvrcpVolumeManager;->mCurrentDevice:Landroid/bluetooth/BluetoothDevice;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 314
    monitor-exit p0

    return-void

    .line 317
    :cond_4
    :try_start_3
    iget-object p1, p0, Lcom/android/bluetooth/avrcp/AvrcpVolumeManager;->mCurrentDevice:Landroid/bluetooth/BluetoothDevice;

    invoke-direct {p0, p1}, Lcom/android/bluetooth/avrcp/AvrcpVolumeManager;->switchVolumeDevice(Landroid/bluetooth/BluetoothDevice;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 318
    monitor-exit p0

    return-void

    .line 287
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method declared-synchronized removeStoredVolumeForDevice(Landroid/bluetooth/BluetoothDevice;)V
    .locals 5

    monitor-enter p0

    .line 174
    :try_start_0
    invoke-virtual {p1}, Landroid/bluetooth/BluetoothDevice;->getBondState()I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/16 v1, 0xa

    if-eq v0, v1, :cond_0

    .line 175
    monitor-exit p0

    return-void

    .line 177
    :cond_0
    :try_start_1
    invoke-direct {p0}, Lcom/android/bluetooth/avrcp/AvrcpVolumeManager;->getVolumeMap()Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 178
    iget-object v1, p0, Lcom/android/bluetooth/avrcp/AvrcpVolumeManager;->mVolumeEventLogger:Lcom/android/bluetooth/avrcp/AvrcpEventLogger;

    const-string v2, "AvrcpVolumeManager"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "RemoveStoredVolume: Remove stored stream volume level for device "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lcom/android/bluetooth/avrcp/AvrcpEventLogger;->logd(Ljava/lang/String;Ljava/lang/String;)V

    .line 180
    iget-object v1, p0, Lcom/android/bluetooth/avrcp/AvrcpVolumeManager;->mVolumeMap:Ljava/util/HashMap;

    invoke-virtual {v1, p1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 181
    invoke-virtual {p1}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 184
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 185
    monitor-exit p0

    return-void

    .line 173
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method sendVolumeChanged(Landroid/bluetooth/BluetoothDevice;I)V
    .locals 9

    .line 240
    iget-object v0, p0, Lcom/android/bluetooth/avrcp/AvrcpVolumeManager;->mAudioManager:Landroid/media/AudioManager;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->isStreamMute(I)Z

    move-result v0

    .line 241
    int-to-double v1, p2

    const-wide v3, 0x405fc00000000000L    # 127.0

    mul-double/2addr v1, v3

    sget v3, Lcom/android/bluetooth/avrcp/AvrcpVolumeManager;->sDeviceMaxVolume:I

    int-to-double v3, v3

    div-double/2addr v1, v3

    .line 242
    invoke-static {v1, v2}, Ljava/lang/Math;->round(D)J

    move-result-wide v1

    long-to-int v1, v1

    .line 243
    const/16 v2, 0x7f

    if-le v1, v2, :cond_0

    move v1, v2

    .line 244
    :cond_0
    const/4 v3, 0x0

    if-gez v1, :cond_1

    move v1, v3

    .line 248
    :cond_1
    const/4 v4, 0x1

    if-lez v1, :cond_2

    if-ge v1, v2, :cond_2

    iput-boolean v4, p0, Lcom/android/bluetooth/avrcp/AvrcpVolumeManager;->avrcpVolumeFlag:Z

    .line 250
    :cond_2
    iput-boolean v4, p0, Lcom/android/bluetooth/avrcp/AvrcpVolumeManager;->IgnoreUISync:Z

    .line 251
    iget-object v5, p0, Lcom/android/bluetooth/avrcp/AvrcpVolumeManager;->mHandler:Landroid/os/Handler;

    iget-object v6, p0, Lcom/android/bluetooth/avrcp/AvrcpVolumeManager;->mClearUISyncFlag:Ljava/lang/Runnable;

    invoke-virtual {v5, v6}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 252
    iget-object v5, p0, Lcom/android/bluetooth/avrcp/AvrcpVolumeManager;->mHandler:Landroid/os/Handler;

    iget-object v6, p0, Lcom/android/bluetooth/avrcp/AvrcpVolumeManager;->mClearUISyncFlag:Ljava/lang/Runnable;

    const-wide/16 v7, 0x1f4

    invoke-virtual {v5, v6, v7, v8}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 255
    iget-object v5, p0, Lcom/android/bluetooth/avrcp/AvrcpVolumeManager;->mVolumeEventLogger:Lcom/android/bluetooth/avrcp/AvrcpEventLogger;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "sendVolumeChanged: device="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v7, " avrcpVolume="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, " deviceVolume="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, " sDeviceMaxVolume="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v7, Lcom/android/bluetooth/avrcp/AvrcpVolumeManager;->sDeviceMaxVolume:I

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const-string v7, "AvrcpVolumeManager"

    invoke-virtual {v5, v4, v7, v6}, Lcom/android/bluetooth/avrcp/AvrcpEventLogger;->logd(ZLjava/lang/String;Ljava/lang/String;)V

    .line 262
    if-nez v0, :cond_5

    iget-boolean v0, p0, Lcom/android/bluetooth/avrcp/AvrcpVolumeManager;->avrcpVolumeFlag:Z

    if-ne v0, v4, :cond_5

    .line 263
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "sendVolumeChanged: avrcpVolume="

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, "deviceVolume="

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v7, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 264
    iget-object p2, p0, Lcom/android/bluetooth/avrcp/AvrcpVolumeManager;->mNativeInterface:Lcom/android/bluetooth/avrcp/AvrcpNativeInterface;

    invoke-virtual {p1}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0, v1}, Lcom/android/bluetooth/avrcp/AvrcpNativeInterface;->sendVolumeChanged(Ljava/lang/String;I)V

    .line 265
    if-eqz v1, :cond_4

    if-ne v1, v2, :cond_3

    goto :goto_0

    .line 268
    :cond_3
    iput-boolean v4, p0, Lcom/android/bluetooth/avrcp/AvrcpVolumeManager;->avrcpVolumeFlag:Z

    goto :goto_1

    .line 266
    :cond_4
    :goto_0
    iput-boolean v3, p0, Lcom/android/bluetooth/avrcp/AvrcpVolumeManager;->avrcpVolumeFlag:Z

    .line 272
    :cond_5
    :goto_1
    invoke-virtual {p0, p1}, Lcom/android/bluetooth/avrcp/AvrcpVolumeManager;->storeVolumeForDevice(Landroid/bluetooth/BluetoothDevice;)V

    .line 273
    return-void
.end method

.method setVolume(Landroid/bluetooth/BluetoothDevice;I)V
    .locals 4

    .line 214
    int-to-double v0, p2

    sget v2, Lcom/android/bluetooth/avrcp/AvrcpVolumeManager;->sDeviceMaxVolume:I

    int-to-double v2, v2

    mul-double/2addr v0, v2

    const-wide v2, 0x405fc00000000000L    # 127.0

    div-double/2addr v0, v2

    .line 215
    invoke-static {v0, v1}, Ljava/lang/Math;->round(D)J

    move-result-wide v0

    long-to-int v0, v0

    .line 217
    iget-object v1, p0, Lcom/android/bluetooth/avrcp/AvrcpVolumeManager;->mVolumeEventLogger:Lcom/android/bluetooth/avrcp/AvrcpEventLogger;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "setVolume: device="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, " avrcpVolume="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " deviceVolume="

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " sDeviceMaxVolume="

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget p2, Lcom/android/bluetooth/avrcp/AvrcpVolumeManager;->sDeviceMaxVolume:I

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const/4 v2, 0x1

    const-string v3, "AvrcpVolumeManager"

    invoke-virtual {v1, v2, v3, p2}, Lcom/android/bluetooth/avrcp/AvrcpEventLogger;->logd(ZLjava/lang/String;Ljava/lang/String;)V

    .line 223
    iget-boolean p2, p0, Lcom/android/bluetooth/avrcp/AvrcpVolumeManager;->IgnoreUISync:Z

    if-nez p2, :cond_1

    .line 225
    iget-object p2, p0, Lcom/android/bluetooth/avrcp/AvrcpVolumeManager;->mAudioManager:Landroid/media/AudioManager;

    const/4 v1, 0x3

    .line 226
    const/4 v3, -0x1

    invoke-virtual {p0, p1, v3}, Lcom/android/bluetooth/avrcp/AvrcpVolumeManager;->getVolume(Landroid/bluetooth/BluetoothDevice;I)I

    move-result v3

    if-eq v0, v3, :cond_0

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    or-int/lit8 v2, v2, 0x40

    .line 225
    invoke-virtual {p2, v1, v0, v2}, Landroid/media/AudioManager;->setStreamVolume(III)V

    goto :goto_1

    .line 231
    :cond_1
    const-string p2, "TPV patch - IgnoreUISync"

    invoke-static {v3, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 235
    :goto_1
    invoke-virtual {p0, p1}, Lcom/android/bluetooth/avrcp/AvrcpVolumeManager;->storeVolumeForDevice(Landroid/bluetooth/BluetoothDevice;)V

    .line 236
    return-void
.end method

.method declared-synchronized storeVolumeForDevice(Landroid/bluetooth/BluetoothDevice;)V
    .locals 2

    monitor-enter p0

    .line 169
    :try_start_0
    iget-object v0, p0, Lcom/android/bluetooth/avrcp/AvrcpVolumeManager;->mAudioManager:Landroid/media/AudioManager;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->getLastAudibleStreamVolume(I)I

    move-result v0

    .line 170
    invoke-virtual {p0, p1, v0}, Lcom/android/bluetooth/avrcp/AvrcpVolumeManager;->storeVolumeForDevice(Landroid/bluetooth/BluetoothDevice;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 171
    monitor-exit p0

    return-void

    .line 168
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method declared-synchronized storeVolumeForDevice(Landroid/bluetooth/BluetoothDevice;I)V
    .locals 5

    monitor-enter p0

    .line 155
    :try_start_0
    invoke-virtual {p1}, Landroid/bluetooth/BluetoothDevice;->getBondState()I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/16 v1, 0xc

    if-eq v0, v1, :cond_0

    .line 156
    monitor-exit p0

    return-void

    .line 158
    :cond_0
    :try_start_1
    invoke-direct {p0}, Lcom/android/bluetooth/avrcp/AvrcpVolumeManager;->getVolumeMap()Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 159
    iget-object v1, p0, Lcom/android/bluetooth/avrcp/AvrcpVolumeManager;->mVolumeEventLogger:Lcom/android/bluetooth/avrcp/AvrcpEventLogger;

    const-string v2, "AvrcpVolumeManager"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "storeVolume: Storing stream volume level for device "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, " : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lcom/android/bluetooth/avrcp/AvrcpEventLogger;->logd(Ljava/lang/String;Ljava/lang/String;)V

    .line 161
    iget-object v1, p0, Lcom/android/bluetooth/avrcp/AvrcpVolumeManager;->mVolumeMap:Ljava/util/HashMap;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, p1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 162
    invoke-virtual {p1}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 165
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 166
    monitor-exit p0

    return-void

    .line 154
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method declared-synchronized volumeDeviceSwitched(Landroid/bluetooth/BluetoothDevice;)V
    .locals 2

    monitor-enter p0

    .line 333
    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "volumeDeviceSwitched: mCurrentDevice="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/bluetooth/avrcp/AvrcpVolumeManager;->mCurrentDevice:Landroid/bluetooth/BluetoothDevice;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " device="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/bluetooth/avrcp/AvrcpVolumeManager;->d(Ljava/lang/String;)V

    .line 335
    iget-object v0, p0, Lcom/android/bluetooth/avrcp/AvrcpVolumeManager;->mCurrentDevice:Landroid/bluetooth/BluetoothDevice;

    invoke-static {p1, v0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_0

    .line 336
    monitor-exit p0

    return-void

    .line 340
    :cond_0
    :try_start_1
    iput-object p1, p0, Lcom/android/bluetooth/avrcp/AvrcpVolumeManager;->mCurrentDevice:Landroid/bluetooth/BluetoothDevice;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 341
    monitor-exit p0

    return-void

    .line 332
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method
