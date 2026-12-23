.class public final Lcom/isaigu/gymapp/wearable/vr/VrWire;
.super Ljava/lang/Object;
.source "VrWire.java"


# static fields
.field public static final APP_HOME:I = 0x3

.field public static final APP_LAUNCH:I = 0x2

.field public static final APP_LIST:I = 0x1

.field public static final CMD_FINISH:I = 0x4

.field public static final CMD_LEVEL:I = 0x5

.field public static final CMD_MARK:I = 0x9

.field public static final CMD_PAUSE:I = 0x2

.field public static final CMD_RECENTER:I = 0x1

.field public static final CMD_ROOM:I = 0xa

.field public static final CMD_SAY:I = 0x6

.field public static final CMD_SKIP:I = 0x7

.field public static final CMD_START:I = 0x3

.field public static final CMD_TRACK:I = 0x8

.field public static final CMD_TUTORIAL:I = 0xb

.field public static final CTRL_FLOOR:I = 0x3

.field public static final CTRL_PAUSE:I = 0x1

.field public static final CTRL_QUERY:I = 0x0

.field public static final CTRL_RESET:I = 0x7

.field public static final CTRL_REST:I = 0x6

.field public static final CTRL_SENS:I = 0x4

.field public static final CTRL_SMOOTH:I = 0x5

.field public static final CTRL_STRENGTH:I = 0x2

.field public static final HAND_BOTH:I = 0x3

.field public static final HAND_LEFT:I = 0x1

.field public static final HAND_RIGHT:I = 0x2

.field public static final HAND_UNKNOWN:I = 0x0

.field public static final HEADER:I = 0x18

.field public static final HF_APPEND:I = 0x10

.field public static final HF_ENVELOPE:I = 0x4

.field public static final HF_FREQ_UNSPEC:I = 0x2

.field public static final HF_MIN_DURATION:I = 0x1

.field public static final HF_PCM:I = 0x8

.field public static final HS_LAUNCH:I = 0x1

.field public static final HS_NOTES:I = 0x4

.field public static final HS_USAGE:I = 0x2

.field public static final LEN_APPCMD:I = 0xa0

.field public static final LEN_AUDIO:I = 0x48

.field public static final LEN_BUZZ:I = 0x24

.field public static final LEN_CMD:I = 0x64

.field public static final LEN_CTRL:I = 0x20

.field public static final LEN_HAPTIC:I = 0x28

.field public static final LEN_HELLO:I = 0x78

.field public static final LEN_NOTE:I = 0xa0

.field public static final LEN_NOW:I = 0xa0

.field public static final LEN_PONG:I = 0x28

.field public static final LEN_POSE:I = 0x50

.field public static final LEN_STATE:I = 0x30

.field public static final LEN_STOP:I = 0x1c

.field public static final LEN_VIEW:I = 0xa8

.field public static final LEN_ZHIT:I = 0x40

.field public static final MAGIC:I = 0x48525658

.field public static final PORT:I = 0xbab8

.field public static final SR_APP:I = 0x0

.field public static final SR_SHUTDOWN:I = 0x2

.field public static final SR_UNFOCUS:I = 0x1

.field public static final ST_DRIVING:I = 0x2

.field public static final ST_LINKED:I = 0x1

.field public static final ST_MUSIC:I = 0x8

.field public static final ST_PAUSED:I = 0x4

.field public static final TEXT_MAX:I = 0x80

.field public static final T_ACK:I = 0x81

.field public static final T_APPCMD:I = 0x87

.field public static final T_APPS:I = 0xa

.field public static final T_AUDIO:I = 0x9

.field public static final T_BUZZ:I = 0x85

.field public static final T_CMD:I = 0x84

.field public static final T_CTRL:I = 0x5

.field public static final T_HAPTIC:I = 0x1

.field public static final T_HELLO:I = 0x3

.field public static final T_NOTE:I = 0x86

.field public static final T_NOW:I = 0xb

.field public static final T_PING:I = 0x82

.field public static final T_PONG:I = 0x4

.field public static final T_POSE:I = 0x8

.field public static final T_STATE:I = 0x83

.field public static final T_STOP:I = 0x2

.field public static final T_VIEW:I = 0x7

.field public static final T_ZHIT:I = 0x6

.field public static final VERSION:I = 0x1

.field public static final ZHIT_LEVELS:I = 0x20

.field public static final ZR_FOOT_L:I = 0x8

.field public static final ZR_FOOT_R:I = 0x9

.field public static final ZR_FOREARM_L:I = 0x6

.field public static final ZR_FOREARM_R:I = 0x7

.field public static final ZR_GLOVE_L:I = 0xa

.field public static final ZR_GLOVE_R:I = 0xb

.field public static final ZR_HAND_L:I = 0x1

.field public static final ZR_HAND_R:I = 0x2

.field public static final ZR_HEAD:I = 0x5

.field public static final ZR_UNKNOWN:I = 0x0

.field public static final ZR_VEST_BACK:I = 0x4

.field public static final ZR_VEST_FRONT:I = 0x3


# direct methods
.method private constructor <init>()V
    .registers 1

    .prologue
    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
