// #include <gctypes.h>

//
// WIIUSE
//

// /* led bit masks */
// #define WIIMOTE_LED_NONE    0x00 // bit struct?
// #define WIIMOTE_LED_1     0x10
// #define WIIMOTE_LED_2     0x20
// #define WIIMOTE_LED_3     0x40
// #define WIIMOTE_LED_4     0x80

// /* button codes */
pub const WiimoteButtons = packed struct(u32) {
    two: bool, // 0001
    one: bool,
    b: bool,
    a: bool,
    minus: bool, // 0010
    z_accel_bit6: bool,
    z_accel_bit7: bool,
    home: bool,
    left: bool, // 0100
    right: bool,
    down: bool,
    up: bool,
    plus: bool, // 1000
    zaccel_bit4: bool,
    zaccel_bit5: bool,
    // unknown: bool, // 8000
    reserved: u17,
};

// /* nunchuk button codes */
// #define NUNCHUK_BUTTON_Z    0x01
// #define NUNCHUK_BUTTON_C    0x02
// #define NUNCHUK_BUTTON_ALL    0x03

// /* classic controller button codes */
// #define CLASSIC_CTRL_BUTTON_UP   0x0001
// #define CLASSIC_CTRL_BUTTON_LEFT  0x0002
// #define CLASSIC_CTRL_BUTTON_ZR   0x0004
// #define CLASSIC_CTRL_BUTTON_X   0x0008
// #define CLASSIC_CTRL_BUTTON_A   0x0010
// #define CLASSIC_CTRL_BUTTON_Y   0x0020
// #define CLASSIC_CTRL_BUTTON_B   0x0040
// #define CLASSIC_CTRL_BUTTON_ZL   0x0080
// #define CLASSIC_CTRL_BUTTON_FULL_R  0x0200
// #define CLASSIC_CTRL_BUTTON_PLUS  0x0400
// #define CLASSIC_CTRL_BUTTON_HOME  0x0800
// #define CLASSIC_CTRL_BUTTON_MINUS  0x1000
// #define CLASSIC_CTRL_BUTTON_FULL_L  0x2000
// #define CLASSIC_CTRL_BUTTON_DOWN  0x4000
// #define CLASSIC_CTRL_BUTTON_RIGHT  0x8000
// #define CLASSIC_CTRL_BUTTON_ALL   0xFEFF

// /* wii u pro controller extra button codes */
// #define WII_U_PRO_CTRL_BUTTON_RSTICK 0x00010000
// #define WII_U_PRO_CTRL_BUTTON_LSTICK 0x00020000
// #define WII_U_PRO_CTRL_BUTTON_EXTRA  0x00030000
// #define WII_U_PRO_CTRL_BUTTON_ALL  (WII_U_PRO_CTRL_BUTTON_EXTRA | CLASSIC_CTRL_BUTTON_ALL)

// /* wii u pro controller extra data */
// #define WII_U_PRO_CTRL_CHARGING   0x04
// #define WII_U_PRO_CTRL_WIRED   0x08
// #define WII_U_PRO_CTRL_BATTERY   0x70

// /* guitar hero 3 button codes */
// #define GUITAR_HERO_3_BUTTON_STRUM_UP 0x0001
// #define GUITAR_HERO_3_BUTTON_YELLOW  0x0008
// #define GUITAR_HERO_3_BUTTON_GREEN  0x0010
// #define GUITAR_HERO_3_BUTTON_BLUE  0x0020
// #define GUITAR_HERO_3_BUTTON_RED  0x0040
// #define GUITAR_HERO_3_BUTTON_ORANGE  0x0080
// #define GUITAR_HERO_3_BUTTON_PLUS  0x0400
// #define GUITAR_HERO_3_BUTTON_MINUS  0x1000
// #define GUITAR_HERO_3_BUTTON_STRUM_DOWN 0x4000
// #define GUITAR_HERO_3_BUTTON_ALL  0xFEFF

// /* guitar hero world tour touch bar codes */
// #define GUITAR_HERO_3_TOUCH_AVAILABLE 0x1000
// #define GUITAR_HERO_3_TOUCH_GREEN  0x1001
// #define GUITAR_HERO_3_TOUCH_RED   0x1002
// #define GUITAR_HERO_3_TOUCH_YELLOW  0x1004
// #define GUITAR_HERO_3_TOUCH_BLUE  0x1008
// #define GUITAR_HERO_3_TOUCH_ORANGE  0x1010

// /* wiimote option flags */
// #define WIIUSE_SMOOTHING    0x01
// #define WIIUSE_CONTINUOUS    0x02
// #define WIIUSE_ACCEL_THRESH    0x04
// #define WIIUSE_IR_THRESH    0x08
// #define WIIUSE_JS_THRESH    0x10
// #define WIIUSE_INIT_FLAGS    WIIUSE_SMOOTHING

// #define WIIUSE_ORIENT_PRECISION   100.0f

/// expansion codes
pub const ExpansionCodes = enum(u32) {
    none = 0,
    nunchuk = 1,
    classic = 2,
    guitar_hero_3 = 3,
    wii_board = 4,
    motion_plus = 5,
};

/// classic controller types
const ClassicType = enum(u8) {
    /// original classic controller (analog triggers)
    orig,
    /// classic controller pro (no analog triggers)
    pro,
    wiiu,
};

/// IR correction types
pub const IrPosition = enum(u32) { above, below };

// /**
//  * @brief Check if a button is pressed.
//  * @param dev  Pointer to a wiimote_t or expansion structure.
//  * @param button The button you are interested in.
//  * @return 1 if the button is pressed, 0 if not.
//  */
// #define IS_PRESSED(dev, button)  ((dev->btns & button) == button)

// /**
//  * @brief Check if a button is being held.
//  * @param dev  Pointer to a wiimote_t or expansion structure.
//  * @param button The button you are interested in.
//  * @return 1 if the button is held, 0 if not.
//  */
// #define IS_HELD(dev, button)   ((dev->btns_held & button) == button)

// /**
//  * @brief Check if a button is released on this event.     \n\n
//  *   This does not mean the button is not pressed, it means  \n
//  *   this button was just now released.
//  * @param dev  Pointer to a wiimote_t or expansion structure.
//  * @param button The button you are interested in.
//  * @return 1 if the button is released, 0 if not.
//  *
//  */
// #define IS_RELEASED(dev, button)  ((dev->btns_released & button) == button)

// /**
//  * @brief Check if a button has just been pressed this event.
//  * @param dev  Pointer to a wiimote_t or expansion structure.
//  * @param button The button you are interested in.
//  * @return 1 if the button is pressed, 0 if not.
//  */
// #define IS_JUST_PRESSED(dev, button) (IS_PRESSED(dev, button) && !IS_HELD(dev, button))

// /**
//  * @brief Return the IR sensitivity level.
//  * @param wm  Pointer to a wiimote_t structure.
//  * @param lvl  [out] Pointer to an int that will hold the level setting.
//  * If no level is set 'lvl' will be set to 0.
//  */
// #define WIIUSE_GET_IR_SENSITIVITY(dev, lvl)        \
//    do {              \
//     if ((wm->state & 0x01000) == 0x01000)   *lvl = 1; \
//     else if ((wm->state & 0x02000) == 0x02000)  *lvl = 2; \
//     else if ((wm->state & 0x04000) == 0x04000)  *lvl = 3; \
//     else if ((wm->state & 0x08000) == 0x08000)  *lvl = 4; \
//     else if ((wm->state & 0x10000) == 0x10000)  *lvl = 5; \
//     else          *lvl = 0; \
//    } while (0)

// #define WIIUSE_USING_ACC(wm)   ((wm->state & 0x00100) == 0x00100)
// #define WIIUSE_USING_EXP(wm)   ((wm->state & 0x00200) == 0x00200)
// #define WIIUSE_USING_IR(wm)    ((wm->state & 0x00400) == 0x00400)
// #define WIIUSE_USING_SPEAKER(wm)  ((wm->state & 0x00800) == 0x00800)

// #define WIIUSE_IS_LED_SET(wm, num)  ((wm->leds & WIIMOTE_LED_##num) == WIIMOTE_LED_##num)

// /*
//  * Largest known payload is 21 bytes.
//  * Add 2 for the prefix and round up to a power of 2.
//  */
pub const MAX_PAYLOAD = 32;

// /*
//  * This is left over from an old hack, but it may actually
//  * be a useful feature to keep so it wasn't removed.
//  */
// #ifdef WIN32
//  #define WIIMOTE_DEFAULT_TIMEOUT  100
//  #define WIIMOTE_EXP_TIMEOUT   100
// #endif

// #ifdef GEKKO
//  typedef void (*wii_event_cb)(struct wiimote_t*, s32 event);
// #endif

// /*
//  *      @brief Callback that handles a read event.
//  *
//  *      @param wm               Pointer to a wiimote_t structure.
//  *      @param data             Pointer to the filled data block.
//  *      @param len              Length in bytes of the data block.
//  *
//  *      @see wiiuse_init()
//  *
//  *      A registered function of this type is called automatically by the wiiuse
//  *      library when the wiimote has returned the full data requested by a previous
//  *      call to wiiuse_read_data().
//  */
// typedef void (*wiiuse_data_cb)(struct wiimote_t* wm, ubyte* data, unsigned short len);

// typedef enum data_req_s
// {
//  REQ_READY = 0,
//  REQ_SENT,
//  REQ_DONE
// } data_req_s;

// /**
//  * @struct data_req_t
//  * @brief Data read request structure.
//  */
// struct data_req_t {
//  lwp_node node;
//  ubyte data[48];     /**< buffer where read data is written      */
//  unsigned int len;
//  data_req_s state;   /**< set to 1 if not using callback and needs to be cleaned up */
//  wiiuse_data_cb cb;   /**< read data callback           */
//  struct data_req_t *next;
// };

// typedef void (*cmd_blk_cb)(struct wiimote_t *wm,ubyte *data,uword len);

// typedef enum cmd_blk_s
// {
//  CMD_READY = 0,
//  CMD_SENT,
//  CMD_DONE,
//  CMD_FAILED
// } cmd_blk_s;

// struct cmd_blk_t
// {
//  lwp_node node;

//  ubyte data[48];
//  uint len;

//  cmd_blk_s state;
//  cmd_blk_cb cb;

//  struct cmd_blk_t *next;
// };

// vec2b_t
/// Unsigned x,y byte vector.
pub const Vec2u8 = extern struct { x: u8, y: u8 };

// vec3b_t
/// Unsigned x,y,z byte vector.
// const Vec3u8 = extern struct { x: u8, y: u8, z: u8 };

// vec3w_t
/// Unsigned x,y,z word vector.
pub const Vec3u32 = extern struct { x: u32, y: u32, z: u32 };

// /**
//  * @struct vec3f_t
//  * @brief Signed x,y,z float struct.
//  */
// typedef struct vec3f_t {
//  float x, y, z;
// } vec3f_t;

/// Orientation struct. Yaw, pitch, and roll range from -180 to 180 degrees.
pub const Orient = extern struct {
    /// roll, this may be smoothed if enabled
    roll: f32,
    /// pitch, this may be smoothed if enabled
    pitch: f32,
    yaw: f32,

    /// absolute roll, unsmoothed
    a_roll: f32,
    /// absolute pitch, unsmoothed
    a_pitch: f32,
};

/// Gravity force struct.
pub const GForce = extern struct { x: f32, y: f32, z: f32 };

/// Accelerometer struct. For any device with an accelerometer.
pub const Accel = extern struct {
    /// zero calibration
    cal_zero: Vec3u32,
    /// 1g difference around 0cal
    cal_g: Vec3u32,

    /// last smoothed roll value
    st_roll: f32,
    /// last smoothed roll pitch
    st_pitch: f32,
    /// alpha value for smoothing [0-1]
    st_alpha: f32,
};

/// A single IR source.
pub const IrDot = extern struct {
    /// if the IR source is visible
    visible: u8,
    /// raw X coordinate (0-1023)
    rx: i16,
    /// raw Y coordinate (0-767)
    ry: i16,
    /// size of the IR dot (0-15)
    size: u8,
};

pub const FDot = extern struct { x: f32, y: f32 };

pub const Sb = extern struct {
    dots: [2]FDot,
    acc_dots: [2]FDot,
    rot_dots: [2]FDot,
    angle: f32,
    off_angle: f32,
    score: f32,
};

/// Screen aspect ratio.
pub const Aspect = enum(u32) { // TODO: recheck enum size
    /// 4:3
    fullscreen = 0,
    /// 16:9
    widescreen = 1,
};

/// IR struct. Hold all data related to the IR tracking.
pub const Ir = extern struct {
    /// IR dots
    dots: [4]IrDot,
    /// number of dots at this time
    num_dots: u8,

    /// keeps track of the IR state
    state: i32,

    /// is the raw position valid?
    raw_valid: i32,
    /// sensor bar, detected or guessed
    sensorbar: Sb,
    // raw X coordinate
    ax: f32,
    // raw Y coordinate
    ay: f32,
    /// pixel width of the sensor bar
    distance: f32,
    /// calculated distance in meters
    z: f32,
    /// angle of the wiimote to the sensor bar
    angle: f32,

    /// is the smoothed position valid?
    smooth_valid: i32,
    /// smoothed X coordinate
    sx: f32,
    /// smoothed Y coordinate
    sy: f32,
    /// error count, for smoothing algorithm
    error_cnt: f32,
    /// glitch count, for smoothing algorithm
    glitch_cnt: f32,

    /// is the bounded position valid?
    valid: i32,
    /// bounded X coordinate
    x: f32,
    /// bounded Y coordinate
    y: f32,
    /// aspect ratio of the screen
    aspect: Aspect,
    /// IR sensor bar position
    pos: IrPosition,
    /// IR sensor bar position
    vres: [2]u32,
    /// IR XY correction offset
    offset: [2]i32,
};

/// Joystick calibration structure.
///
/// The `angle` is relative to the positive y-axis into quadrant I and ranges from 0 to 360 degrees. So if the joystick
/// is held straight upwards then angle is 0 degrees. If it is held to the right it is 90, down is 180, and left is 270.
///
/// The `magnitude` is the distance from the center to where the joystick is being held. The magnitude ranges from 0 to
/// 1. If the joystick is only slightly tilted from the center the magnitude will be low, but if it is closer to the
/// outter edge the value will be higher.
pub const Joystick = extern struct {
    /// maximum joystick values
    max: Vec2u8,
    /// minimum joystick values
    min: Vec2u8,
    /// center joystick values
    center: Vec2u8,
    /// raw position values
    pos: Vec2u8,

    /// angle the joystick is being held
    angle: f32,
    /// magnitude of the joystick (range 0-1)
    magnitude: f32,
};

/// Nunchuk expansion device
pub const Nunchuk = extern struct {
    /// nunchuk accelerometer calibration
    accel_calib: Accel,
    /// joystick calibration
    js: Joystick,

    /// options flag (points to wiimote_t.flags)
    flags: *i32,

    /// what buttons have just been pressed
    btns: u8,
    /// what buttons have just been pressed
    btns_last: u8,
    /// what buttons are being held down
    btns_held: u8,
    /// what buttons were just released this
    btns_released: u8,

    /// current raw acceleration data
    accel: Vec3u32,
    /// current orientation on each axis
    orient: Orient,
    /// current gravity forces on each axis
    gforce: GForce,
};

/// Classic controller expansion device.
pub const ClassicCtrl = extern struct {
    /// what buttons have just been pressed
    btns: u32,
    /// what buttons have just been pressed
    btns_last: u32,
    /// what buttons are being held down
    btns_held: u32,
    /// what buttons were just released this
    btns_released: u32,

    rs_raw: u8,
    ls_raw: u8,

    /// right shoulder button (range 0-1)
    r_shoulder: f32,
    /// left shoulder button (range 0-1)
    l_shoulder: f32,

    /// left joystick calibration
    ljs: Joystick,
    /// right joystick calibration
    rjs: Joystick,
    /// original, pro, wiiu pro
    type: ClassicType,

    charging: u8,
    wired: u8,
    battery: u8,
};

/// Guitar Hero 3 expansion device
const GuitarHero3 = extern struct {
    /// what buttons have just been pressed
    btns: i16,
    /// what buttons have just been pressed
    btns_last: i16,
    /// what buttons are being held down
    btns_held: i16,
    /// what buttons were just released this
    btns_released: i16,

    wb_raw: u8,
    /// whammy bar (range 0-1)
    whammy_bar: f32,

    tb_raw: u8,
    touch_bar: i32,

    /// joystick calibration
    js: Joystick,
};

/// Wii Balance Board expansion device.
pub const WiiBoard = extern struct { // TODO: Better field names
    // Interpolated
    t_left: f32,
    t_right: f32,
    b_left: f32,
    b_right: f32,

    // Raw
    raw_t_left: i32,
    raw_t_right: i32,
    raw_b_left: i32,
    raw_b_right: i32,

    // Calibration
    calibration_t_left: [3]i32,
    calibration_t_right: [3]i32,
    calibration_b_left: [3]i32,
    calibration_b_right: [3]i32,

    x: f32,
    y: f32,
};

pub const MotionPlus = extern struct {
    rx: i16,
    ry: i16,
    rz: i16,

    status: u8,
    ext: u8,
};

/// Generic expansion device plugged into wiimote.
pub const Expansion = extern struct {
    /// type of expansion attached
    type: i32,
    data: extern union {
        nunchuk: Nunchuk,
        classic: ClassicCtrl,
        guitar_hero3: GuitarHero3,
        wii_board: WiiBoard,
        motion_plus: MotionPlus,
    },
};

// /**
//  * @enum win32_bt_stack_t
//  * @brief Available bluetooth stacks for Windows.
//  */
// typedef enum win_bt_stack_t {
//  WIIUSE_STACK_UNKNOWN,
//  WIIUSE_STACK_MS,
//  WIIUSE_STACK_BLUESOLEIL
// } win_bt_stack_t;

// /**
//  * @struct wiimote_state_t
//  * @brief Significant data from the previous event.
//  */
// typedef struct wiimote_state_t {
//  unsigned short btns;

//  struct ir_t ir;
//  struct vec3w_t accel;
//  struct expansion_t exp;
// } wiimote_state_t;

// /**
//  * @enum WIIUSE_EVENT_TYPE
//  * @brief Events that wiiuse can generate from a poll.
//  */
// typedef enum WIIUSE_EVENT_TYPE {
//  WIIUSE_NONE = 0,
//  WIIUSE_EVENT,
//  WIIUSE_STATUS,
//  WIIUSE_CONNECT,
//  WIIUSE_DISCONNECT,
//  WIIUSE_UNEXPECTED_DISCONNECT,
//  WIIUSE_READ_DATA,
//  WIIUSE_ACK,
//  WIIUSE_NUNCHUK_INSERTED,
//  WIIUSE_NUNCHUK_REMOVED,
//  WIIUSE_CLASSIC_CTRL_INSERTED,
//  WIIUSE_CLASSIC_CTRL_REMOVED,
//  WIIUSE_GUITAR_HERO_3_CTRL_INSERTED,
//   WIIUSE_GUITAR_HERO_3_CTRL_REMOVED,
//   WIIUSE_WII_BOARD_INSERTED,
//   WIIUSE_WII_BOARD_REMOVED,
//   WIIUSE_MOTION_PLUS_ACTIVATED,
//   WIIUSE_MOTION_PLUS_REMOVED
// } WIIUSE_EVENT_TYPE;

// /**
//  * @struct wiimote_t
//  * @brief Wiimote structure.
//  */
// typedef struct wiimote_t {
//  WCONST int unid;      /**< user specified id      */

//  #if defined(_WIN32)
//   WCONST HANDLE dev_handle;   /**< HID handle        */
//   WCONST OVERLAPPED hid_overlap;  /**< overlap handle       */
//   WCONST enum win_bt_stack_t stack; /**< type of bluetooth stack to use   */
//   WCONST int timeout;     /**< read timeout       */
//   WCONST ubyte normal_timeout;   /**< normal timeout       */
//   WCONST ubyte exp_timeout;   /**< timeout for expansion handshake  */
//  #elif defined(GEKKO)
//   WCONST lwp_queue cmdq;
//   WCONST struct bd_addr bdaddr;  /**< bt address        */
//   WCONST char bdaddr_str[18];   /**< readable bt address     */
//   WCONST struct bte_pcb *sock; /**< output socket       */
//   WCONST wii_event_cb event_cb;  /**< event callback       */
//  #elif defined(unix)
//   WCONST bdaddr_t bdaddr;    /**< bt address        */
//   WCONST char bdaddr_str[18];   /**< readable bt address     */
//   WCONST int out_sock;    /**< output socket       */
//   WCONST int in_sock;     /**< input socket        */
//  #endif

//  WCONST int state;      /**< various state flags     */
//  WCONST ubyte leds;      /**< currently lit leds      */
// #ifdef GEKKO
//  WCONST ubyte battery_level;    /**< battery level       */
// #else
//  WCONST float battery_level;    /**< battery level       */
// #endif

//  WCONST int flags;      /**< options flag       */

//  WCONST ubyte handshake_state;   /**< the state of the connection handshake */
//  WCONST ubyte expansion_state;   /**< the state of the expansion handshake */

//  WCONST struct data_req_t* data_req;  /**< list of data read requests    */

//  WCONST struct cmd_blk_t *cmd_head;
//  WCONST struct cmd_blk_t *cmd_tail;

//  WCONST struct accel_t accel_calib;  /**< wiimote accelerometer calibration  */
//  WCONST struct expansion_t exp;   /**< wiimote expansion device    */

//  WCONST struct vec3w_t accel;   /**< current raw acceleration data   */
//  WCONST struct orient_t orient;   /**< current orientation on each axis  */
//  WCONST struct gforce_t gforce;   /**< current gravity forces on each axis */

//  WCONST struct ir_t ir;     /**< IR data        */

//  WCONST unsigned short btns;    /**< what buttons are down     */
//  WCONST unsigned short btns_last;  /**< what buttons were down before   */
//  WCONST unsigned short btns_held;  /**< what buttons are and were held down */
//  WCONST unsigned short btns_released; /**< what buttons were just released  */

//  WCONST struct wiimote_state_t lstate; /**< last saved state      */

//  WCONST WIIUSE_EVENT_TYPE event;   /**< type of event that occured    */
//  WCONST ubyte event_buf[MAX_PAYLOAD];  /**< event buffer       */

//  WCONST ubyte motion_plus_id[6];
// } wiimote;

// #if defined(GEKKO)
// /**
//  * @struct wiimote_listen_t
//  * @brief Wiimote listen structure.
//  */
// typedef struct wiimote_listen_t {
//  WCONST u8 name[0x40];
//  WCONST struct bd_addr bdaddr;
//  WCONST struct bte_pcb *sock;
//  WCONST struct wiimote_t *(*assign_cb)(struct wiimote_listen_t *wml, u8 err);
//  WCONST struct wiimote_t *wm;
// } wiimote_listen;
// #endif

// /*****************************************
//  *
//  * Include API specific stuff
//  *
//  *****************************************/

// #ifdef _WIN32
//  #define WIIUSE_EXPORT_DECL __declspec(dllexport)
//  #define WIIUSE_IMPORT_DECL __declspec(dllimport)
// #else
//  #define WIIUSE_EXPORT_DECL
//  #define WIIUSE_IMPORT_DECL
// #endif

// #ifdef WIIUSE_COMPILE_LIB
//  #define WIIUSE_EXPORT WIIUSE_EXPORT_DECL
// #else
//  #define WIIUSE_EXPORT WIIUSE_IMPORT_DECL
// #endif

// /* wiiuse.c */
// WIIUSE_EXPORT extern const char* wiiuse_version();

// #ifndef GEKKO
// WIIUSE_EXPORT extern struct wiimote_t** wiiuse_init(int wiimotes);
// #else
// WIIUSE_EXPORT extern int wiiuse_accept(struct wiimote_listen_t *wml, struct bd_addr *bdaddr, u8 *name, struct wiimote_t *(*assign_cb)(wiimote_listen *wml, u8 err));
// WIIUSE_EXPORT extern int wiiuse_connect(struct wiimote_listen_t *wml, struct bd_addr *bdaddr, u8 *name, struct wiimote_t *(*assign_cb)(wiimote_listen *wml, u8 err));
// WIIUSE_EXPORT extern struct wiimote_t** wiiuse_init(int wiimotes, wii_event_cb event_cb);
// WIIUSE_EXPORT extern void wiiuse_sensorbar_enable(int enable);
// #endif

// WIIUSE_EXPORT extern void wiiuse_disconnected(struct wiimote_t* wm);
// WIIUSE_EXPORT extern void wiiuse_cleanup(struct wiimote_t** wm, int wiimotes);
// WIIUSE_EXPORT extern void wiiuse_rumble(struct wiimote_t* wm, int status);
// WIIUSE_EXPORT extern void wiiuse_toggle_rumble(struct wiimote_t* wm);
// WIIUSE_EXPORT extern void wiiuse_set_leds(struct wiimote_t* wm, int leds,cmd_blk_cb cb);
// WIIUSE_EXPORT extern void wiiuse_motion_sensing(struct wiimote_t* wm, int status);
// WIIUSE_EXPORT extern int wiiuse_read_data(struct wiimote_t* wm, ubyte* buffer, unsigned int offset, unsigned short len, cmd_blk_cb cb);
// WIIUSE_EXPORT extern int wiiuse_write_data(struct wiimote_t *wm,unsigned int addr,ubyte *data,ubyte len,cmd_blk_cb cb);
// WIIUSE_EXPORT extern void wiiuse_status(struct wiimote_t *wm,cmd_blk_cb cb);
// WIIUSE_EXPORT extern struct wiimote_t* wiiuse_get_by_id(struct wiimote_t** wm, int wiimotes, int unid);
// WIIUSE_EXPORT extern int wiiuse_set_flags(struct wiimote_t* wm, int enable, int disable);
// WIIUSE_EXPORT extern float wiiuse_set_smooth_alpha(struct wiimote_t* wm, float alpha);
// WIIUSE_EXPORT extern void wiiuse_set_bluetooth_stack(struct wiimote_t** wm, int wiimotes, enum win_bt_stack_t type);
// WIIUSE_EXPORT extern void wiiuse_resync(struct wiimote_t* wm);
// WIIUSE_EXPORT extern void wiiuse_set_timeout(struct wiimote_t** wm, int wiimotes, ubyte normal_timeout, ubyte exp_timeout);
// WIIUSE_EXPORT extern int wiiuse_write_streamdata(struct wiimote_t *wm,ubyte *data,ubyte len,cmd_blk_cb cb);

// /* connect.c */
// WIIUSE_EXPORT extern int wiiuse_find(struct wiimote_t** wm, int max_wiimotes, int timeout);
// WIIUSE_EXPORT extern void wiiuse_disconnect(struct wiimote_t* wm);

// /* events.c */
// WIIUSE_EXPORT extern int wiiuse_poll(struct wiimote_t** wm, int wiimotes);

// /* ir.c */
// WIIUSE_EXPORT extern void wiiuse_set_ir_mode(struct wiimote_t *wm);
// WIIUSE_EXPORT extern void wiiuse_set_ir(struct wiimote_t* wm, int status);
// WIIUSE_EXPORT extern void wiiuse_set_ir_vres(struct wiimote_t* wm, unsigned int x, unsigned int y);
// WIIUSE_EXPORT extern void wiiuse_set_ir_position(struct wiimote_t* wm, enum ir_position_t pos);
// WIIUSE_EXPORT extern void wiiuse_set_aspect_ratio(struct wiimote_t* wm, enum aspect_t aspect);
// WIIUSE_EXPORT extern void wiiuse_set_ir_sensitivity(struct wiimote_t* wm, int level);

// /* motion_plus.c */
// WIIUSE_EXPORT extern void wiiuse_set_motion_plus(struct wiimote_t *wm, int status);

// /* speaker.c */
// WIIUSE_EXPORT extern void wiiuse_set_speaker(struct wiimote_t *wm, int status);

//
// WPAD
//

pub const WPAD_MAX_IR_DOTS = 4;

pub const Channel = enum(i32) {
    all = -1,
    wiimote0 = 0,
    wiimote1 = 1,
    wiimote2 = 2,
    wiimote3 = 3,
    balance_board = 4,
    unknown = 5,
};
pub const MAX_DEVICES = 6;

// // Compatibility with old apps
// #define WPAD_MAX_WIIMOTES WPAD_MAX_DEVICES

// #define WPAD_BUTTON_2       0x0001
// #define WPAD_BUTTON_1       0x0002
// #define WPAD_BUTTON_B       0x0004
// #define WPAD_BUTTON_A       0x0008
// #define WPAD_BUTTON_MINUS      0x0010
// #define WPAD_BUTTON_HOME      0x0080
// #define WPAD_BUTTON_LEFT      0x0100
// #define WPAD_BUTTON_RIGHT      0x0200
// #define WPAD_BUTTON_DOWN      0x0400
// #define WPAD_BUTTON_UP       0x0800
// #define WPAD_BUTTON_PLUS      0x1000

// #define WPAD_NUNCHUK_BUTTON_Z     (0x0001<<16)
// #define WPAD_NUNCHUK_BUTTON_C     (0x0002<<16)

// #define WPAD_CLASSIC_BUTTON_UP     (0x0001u<<16)
// #define WPAD_CLASSIC_BUTTON_LEFT    (0x0002u<<16)
// #define WPAD_CLASSIC_BUTTON_ZR     (0x0004u<<16)
// #define WPAD_CLASSIC_BUTTON_X     (0x0008u<<16)
// #define WPAD_CLASSIC_BUTTON_A     (0x0010u<<16)
// #define WPAD_CLASSIC_BUTTON_Y     (0x0020u<<16)
// #define WPAD_CLASSIC_BUTTON_B     (0x0040u<<16)
// #define WPAD_CLASSIC_BUTTON_ZL     (0x0080u<<16)
// #define WPAD_CLASSIC_BUTTON_FULL_R    (0x0200u<<16)
// #define WPAD_CLASSIC_BUTTON_PLUS    (0x0400u<<16)
// #define WPAD_CLASSIC_BUTTON_HOME    (0x0800u<<16)
// #define WPAD_CLASSIC_BUTTON_MINUS    (0x1000u<<16)
// #define WPAD_CLASSIC_BUTTON_FULL_L    (0x2000u<<16)
// #define WPAD_CLASSIC_BUTTON_DOWN    (0x4000u<<16)
// #define WPAD_CLASSIC_BUTTON_RIGHT    (0x8000u<<16)

// #define WPAD_WII_U_PRO_BUTTON_RSTICK   0x0001
// #define WPAD_WII_U_PRO_BUTTON_LSTICK   0x0002

// #define WPAD_GUITAR_HERO_3_BUTTON_STRUM_UP  (0x0001<<16)
// #define WPAD_GUITAR_HERO_3_BUTTON_YELLOW  (0x0008<<16)
// #define WPAD_GUITAR_HERO_3_BUTTON_GREEN   (0x0010<<16)
// #define WPAD_GUITAR_HERO_3_BUTTON_BLUE   (0x0020<<16)
// #define WPAD_GUITAR_HERO_3_BUTTON_RED   (0x0040<<16)
// #define WPAD_GUITAR_HERO_3_BUTTON_ORANGE  (0x0080<<16)
// #define WPAD_GUITAR_HERO_3_BUTTON_PLUS   (0x0400<<16)
// #define WPAD_GUITAR_HERO_3_BUTTON_MINUS   (0x1000<<16)
// #define WPAD_GUITAR_HERO_3_BUTTON_STRUM_DOWN (0x4000<<16)

// enum {
//  WPAD_EXP_NONE = 0,
//  WPAD_EXP_NUNCHUK,
//  WPAD_EXP_CLASSIC,
//  WPAD_EXP_GUITARHERO3,
//   WPAD_EXP_WIIBOARD,
//  WPAD_EXP_UNKNOWN = 255
// };

// enum {
//  WPAD_FMT_BTNS = 0,
//  WPAD_FMT_BTNS_ACC,
//  WPAD_FMT_BTNS_ACC_IR
// };

// enum {
//  WPAD_STATE_DISABLED,
//  WPAD_STATE_ENABLING,
//  WPAD_STATE_ENABLED
// };

// #define WPAD_ERR_NONE       0
// #define WPAD_ERR_NO_CONTROLLER     -1
// #define WPAD_ERR_NOT_READY      -2
// #define WPAD_ERR_TRANSFER      -3
// #define WPAD_ERR_NONEREGISTERED     -4
// #define WPAD_ERR_UNKNOWN      -5
// #define WPAD_ERR_BAD_CHANNEL     -6
// #define WPAD_ERR_QUEUE_EMPTY     -7
// #define WPAD_ERR_BADVALUE      -8
// #define WPAD_ERR_BADCONF                        -9

// #define WPAD_DATA_BUTTONS      0x01
// #define WPAD_DATA_ACCEL       0x02
// #define WPAD_DATA_EXPANSION      0x04
// #define WPAD_DATA_IR       0x08

// #define WPAD_ENC_FIRST       0x00
// #define WPAD_ENC_CONT       0x01

// #define WPAD_THRESH_IGNORE      -1
// #define WPAD_THRESH_ANY       0
// #define WPAD_THRESH_DEFAULT_BUTTONS    0
// #define WPAD_THRESH_DEFAULT_IR     WPAD_THRESH_IGNORE
// #define WPAD_THRESH_DEFAULT_ACCEL    20
// #define WPAD_THRESH_DEFAULT_JOYSTICK   2
// #define WPAD_THRESH_DEFAULT_BALANCEBOARD  60
// #define WPAD_THRESH_DEFAULT_MOTION_PLUS   100

pub const DisconnectReason = enum(u8) {
    authentication_failure = 0x05,
    timeout = 0x08,
    /// Other end terminated connection: User ended
    sync_pressed = 0x13,
    /// Other end terminated connection: Low resources
    battery_died = 0x14,
    /// Other end terminated connection: About to power off
    power_off = 0x15,
    /// Connection terminated by local host
    idle_timeout = 0x16,
    repeated_attempts = 0x17,
};

pub const Data = extern struct {
    err: i16,

    data_present: u32,
    battery_level: u8,

    btns_h: u32,
    btns_l: u32,
    btns_d: u32,
    btns_u: u32,

    ir: Ir,
    accel: Vec3u32,
    orient: Orient,
    gforce: GForce,
    exp: Expansion,
};

// typedef struct _wpad_encstatus
// {
//  u8 data[32];
// }WPADEncStatus;

pub const DataCallback = *fn (channel: Channel, data: *const Data) void;
pub const ShutdownCallback = *fn (channel: Channel) void;
pub const DisconnectCallback = *fn (channel: Channel, reason: DisconnectReason) void;
pub const StatusCallback = *fn (channel: Channel) void;
pub const HostSyncBtnCallback = *fn (held: u32) void; // why u32

pub const init = @extern(*const fn () callconv(.c) i32, .{ .name = "WPAD_Init" });
pub const controlSpeaker = @extern(*const fn (channel: Channel, enable: i32) callconv(.c) i32, .{ .name = "WPAD_ControlSpeaker" });
pub const readEvent = @extern(*const fn (channel: Channel, data: *Data) callconv(.c) *Data, .{ .name = "WPAD_ReadEvent" });
pub const droppedEvents = @extern(*const fn (channel: Channel) callconv(.c) i32, .{ .name = "WPAD_DroppedEvents" });
pub const flush = @extern(*const fn (channel: Channel) callconv(.c) i32, .{ .name = "WPAD_Flush" });
pub const readPending = @extern(*const fn (channel: Channel, datacb: DataCallback) callconv(.c) i32, .{ .name = "WPAD_ReadPending" });
// s32 WPAD_SetDataFormat(s32 chan, s32 fmt);
pub const setMotionPlus = @extern(*const fn (channel: Channel, enable: u8) callconv(.c) i32, .{ .name = "WPAD_SetMotionPlus" });
pub const setVRes = @extern(*const fn (channel: Channel, xres: u32, yres: u32) callconv(.c) i32, .{ .name = "WPAD_SetVRes" });
pub const getStatus = @extern(*const fn () callconv(.c) i32, .{ .name = "WPAD_GetStatus" });
// s32 WPAD_Probe(s32 chan, u32 *type);
pub const setEventBufs = @extern(*const fn (channel: Channel, bufs: [*]Data, cnt: u32) callconv(.c) i32, .{ .name = "WPAD_SetEventBufs" });
pub const disconnect = @extern(*const fn (channel: Channel) callconv(.c) i32, .{ .name = "WPAD_Disconnect" });
pub const isSpeakerEnabled = @extern(*const fn (channel: Channel) callconv(.c) i32, .{ .name = "WPAD_IsSpeakerEnabled" });
pub const sendStreamData = @extern(*const fn (channel: Channel, buffer: [*]void, len: u32) callconv(.c) i32, .{ .name = "WPAD_SendStreamData" });
pub const search = @extern(*const fn () callconv(.c) i32, .{ .name = "WPAD_Search" });
pub const stopSearch = @extern(*const fn () callconv(.c) i32, .{ .name = "WPAD_StopSearch" });
pub const startPairing = @extern(*const fn () callconv(.c) i32, .{ .name = "WPAD_StartPairing" });
pub const wipeSavedControllers = @extern(*const fn () callconv(.c) i32, .{ .name = "WPAD_WipeSavedControllers" });
pub const shutdown = @extern(*const fn () callconv(.c) i32, .{ .name = "WPAD_Shutdown" });
pub const setIdleTimeout = @extern(*const fn (seconds: u32) callconv(.c) void, .{ .name = "WPAD_SetIdleTimeout" });
pub const setPowerButtonCallback = @extern(*const fn (callback: ShutdownCallback) callconv(.c) void, .{ .name = "WPAD_SetPowerButtonCallback" });
pub const setBatteryDeadCallback = @extern(*const fn (callback: ShutdownCallback) callconv(.c) void, .{ .name = "WPAD_SetBatteryDeadCallback" });
pub const setDisconnectCallback = @extern(*const fn (callback: DisconnectCallback) callconv(.c) void, .{ .name = "WPAD_SetDisconnectCallback" });
pub const setHostSyncButtonCallback = @extern(*const fn (callback: HostSyncBtnCallback) callconv(.c) void, .{ .name = "WPAD_SetHostSyncButtonCallback" });
pub const setStatusCallback = @extern(*const fn (callback: StatusCallback) callconv(.c) void, .{ .name = "WPAD_SetStatusCallback" });
pub const scanPads = @extern(*const fn () callconv(.c) i32, .{ .name = "WPAD_ScanPads" });
pub const rumble = @extern(*const fn (channel: Channel, status: i32) callconv(.c) i32, .{ .name = "WPAD_Rumble" });
pub const setIdleThresholds = @extern(*const fn (channel: Channel, btns: i32, ir: i32, accel: i32, js: i32, wb: i32, mp: i32) callconv(.c) i32, .{ .name = "WPAD_SetIdleThresholds" });
// void WPAD_EncodeData(WPADEncStatus *info,u32 flag,const s16 *pcmSamples,s32 numSamples,u8 *encData);
pub const getData = @extern(*const fn (channel: Channel) callconv(.c) *Data, .{ .name = "WPAD_Data" });
pub const batteryLevel = @extern(*const fn (channel: Channel) callconv(.c) u8, .{ .name = "WPAD_BatteryLevel" });
pub const buttonsUp = @extern(*const fn (channel: Channel) callconv(.c) WiimoteButtons, .{ .name = "WPAD_ButtonsUp" });
pub const buttonsDown = @extern(*const fn (channel: Channel) callconv(.c) WiimoteButtons, .{ .name = "WPAD_ButtonsDown" });
pub const buttonsHeld = @extern(*const fn (channel: Channel) callconv(.c) WiimoteButtons, .{ .name = "WPAD_ButtonsHeld" });
pub const ir = @extern(*const fn (channel: Channel, ir: *Ir) callconv(.c) void, .{ .name = "WPAD_IR" });
pub const orientation = @extern(*const fn (channel: Channel, orient: *Orient) callconv(.c) void, .{ .name = "WPAD_Orientation" });
pub const gforce = @extern(*const fn (channel: Channel, gforce: *GForce) callconv(.c) void, .{ .name = "WPAD_GForce" });
pub const accel = @extern(*const fn (channel: Channel, accel: *Vec3u32) callconv(.c) void, .{ .name = "WPAD_Accel" });
pub const expansion = @extern(*const fn (channel: Channel, exp: *Expansion) callconv(.c) void, .{ .name = "WPAD_Expansion" });
pub const padStatus = @extern(*const fn (channel: Channel) callconv(.c) void, .{ .name = "WPAD_PadStatus" });
pub const isBatteryCritical = @extern(*const fn (channel: Channel) callconv(.c) bool, .{ .name = "WPAD_IsBatteryCritical" });
