.class public Lcom/android/bluetooth/avrcp/VolReceiver;
.super Landroid/content/BroadcastReceiver;
.source "VolReceiver.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 7
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 0

    .line 10
    invoke-static {p2}, Lcom/android/bluetooth/avrcp/VolHook;->handle(Landroid/content/Intent;)V

    .line 11
    return-void
.end method
