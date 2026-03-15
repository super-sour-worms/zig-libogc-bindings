// file dsp.h (DSP subsystem)

/// DSP task state indicating DSP task's current operation
pub const TaskState = enum(u32) {
    /// DSP task is initializing
    init = 0,
    /// DSP task is running
    run = 1,
    /// DSP task has yield
    yield = 2,
    /// DSP task is done/ready
    done = 3,
};

/// DSP task queue state flag indicating the task's current queue state.
pub const TaskFlags = packed struct(u32) { attach: bool, cancel: bool };

// \brief forward typdef to struct _dsp_task. This struture holds certain DSP task information for execution.
// typedef struct _dsp_task dsptask_t;

// typedef void (*DSPTaskCallback)(dsptask_t *task);
/// Function type for the user's DSP task callbacks
/// `task`: Pointer to the `Task` structure.
const TaskCallback = fn (task: *Task) callconv(.c) void;

// typedef void (*DSPCallback)(void);
/// Function type for the user's DSP interrupt callback
const DSPCallback = fn () callconv(.c) void;

pub const Task = extern struct {
    /// Current task "state" set.
    state: TaskState,
    /// Priority of the task.
    prio: u32,
    /// Currnet task "flag(s)" set.
    flags: TaskFlags,

    /// Main memory address of i-ram image.
    iram_maddr: *align(32) void,
    /// Size of i-ram image. NOTE: Should be a multiple of 32.
    iram_len: u32,
    /// DSP i-ram address to load the image to.
    iram_addr: u32,

    /// Main memory address of d-ram image.
    dram_maddr: *align(32) void,
    /// Size of d-ram image. NOTE: Should be a multiple of 32
    dram_len: u32,
    /// DSP d-ram address to load the image to.
    dram_addr: u32,

    /// Initialization vector. Depends on the DSP code to execute.
    init_vec: u16,
    /// Resume vector. Depends on the DSP code to execute.
    resume_vec: u16,

    // Pointer to the user's init callback function. Called durring task initialization.
    init_cb: *const TaskCallback,
    // Pointer to the user's resume callback function. Called when the task should resume.
    res_cb: *const TaskCallback,
    // Pointer to the user's done callback function. Called when the task has finished.
    done_cb: *const TaskCallback,
    // Pointer to the user's request callback function. Used to retrieve data from main application durring execution.
    req_cb: *const TaskCallback,

    // Pointer to the next task in the doubly linked list.
    next: *Task,
    // Pointer to the previous task in the doubly linked list.
    prev: *Task,
};

// void DSP_Init(void);
/// Initialize DSP subsystem.
pub const init = @extern(*const fn () callconv(.c) void, .{ .name = "DSP_Init" });

// \brief Check if mail was sent to DSP
// \return 1: mail sent, 0: mail on route
// u32 DSP_CheckMailTo(void);

// \brief Check for mail from DSP
// \return 1: has mail, 0: no mail
// u32 DSP_CheckMailFrom(void);

// \brief Read mail from DSP
// \return mail value received
// u32 DSP_ReadMailFrom(void);

// \brief Asserts the processor interface interrupt
// void DSP_AssertInt(void);

// \brief Send mail to DSP
// \param[in] mail value to send
// void DSP_SendMailTo(u32 mail);

// \brief Read back CPU->DSP mailbox
// \return mail value received
// u32 DSP_ReadCPUtoDSP(void);

// TODO: specify what exactly the function returns
// dsptask_t* DSP_AddTask(dsptask_t *task);
/// Adds a DSP task to the tasklist and start executing if necessary.
/// Returns current task.
/// `task`: pointer to a dsptask_t structure which holds all necessary values for DSP task execution.
const addTask = @extern(*const fn (task: *Task) callconv(.c) *Task, .{ .name = "DSP_AddTask" });

// dsptask_t* DSP_AssertTask(dsptask_t *task);
const assertTask = @extern(*const fn (task: *Task) callconv(.c) *Task, .{ .name = "DSP_AssertTask" });

// void DSP_CancelTask(dsptask_t *task);
const cancelTask = @extern(*const fn (task: *Task) callconv(.c) void, .{ .name = "DSP_CancelTask" });

// void DSP_Reset(void);
const reset = @extern(*const fn () callconv(.c) void, .{ .name = "DSP_Reset" });

// void DSP_Halt(void);
const halt = @extern(*const fn () callconv(.c) void, .{ .name = "DSP_Halt" });

// void DSP_Unhalt(void);
const unhalt = @extern(*const fn () callconv(.c) void, .{ .name = "DSP_Unhalt" });

// u32 DSP_GetDMAStatus(void);

// \brief Register an user's interrupt callback. This may be used to handle DSP interrupts on its own. By default a system default callback is installed on DSP_Init().
// \param[in] user_cb pointer to the user's interrupt callback function.
// \return pointer to old interrupt callback function.
// DSPCallback DSP_RegisterCallback(DSPCallback usr_cb);
