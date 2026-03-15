// Based on gu.h (GU/Matrix subsystem)

// The GU/Matrix subsystem is used for many matrix- , vector- and quaternion-related operations.
//
// The matrix functions are coupled tightly with GX (GX will take Matrix for many of its own matrix-related functions,
// for example).
// This library supports 3x3, 3x4, 4x3 and 4x4 matrices.
//
// This library has functions for manipulating vectors as well; some of its functions are for transforming matrices
// using vectors.
//
// It also includes functions for using and converting between quaternions. Although quaternions are not used natively
// in libogc, they work well with rotation functions as they aren't susceptible to "gimbal lock". You can use the
// appropriate functions to freely convert between quaternions and matrices.
//
// Note: Many of the functions come in two flavors: C and "paired single". Both perform the same exact operations, but
// with a key difference: the C versions are written in pure C and are slightly more accurate, while the PS versions are
// hand-written assembly routines utilizing the Gekko's "paired-single" extension, which is much faster for almost every
// operation but slightly less accurate. When building for the GameCube or Wii (which is probably always), the library
// is configured to automatically use the paired-single tuned versions, as the speed difference is worth the accuracy
// hit. If you want to use the C routine and take the performance hit instead, prefix the function with "c_". You are
// not limited to using only one or the other collection; you can use both in your code if you wish.
//
// Warning: Some functions (notably guFrustum() and related) take a 4x4 matrix, while the rest work only on 4x3
// matrices. Make sure you are passing the correct matrix type to each function, as passing the wrong one can create
// subtle bugs.

const std = @import("std");

// #ifdef GEKKO
//     #define MTX_USE_PS
//     #undef MTX_USE_C
// #endif

// #ifndef GEKKO
//     #define MTX_USE_C
//     #undef MTX_USE_PS
// #endif

// #ifndef MAX
// #define MAX(a,b) (((a)>(b))?(a):(b))
// #endif
// #ifndef MIN
// #define MIN(a,b) (((a)<(b))?(a):(b))
// #endif

// #define  FTOFIX32(x)  (s32)((x) * (f32)0x00010000)
// #define  FIX32TOF(x)  ((f32)(x) * (1.0f / (f32)0x00010000))
// #define  FTOFRAC8(x)  ((s32) MIN(((x) * (128.0f)), 127.0f) & 0xff)

// \brief Provides storage-safe access to elements of Mtx and Mtx44.
//
// This macro provides storage-safe access to elements of Mtx and Mtx44. Matrix storage format is transparent to the
// programmer as long as matrices are initialized and manipulated exclusively with the matrix API. Do not initialize
// matrices when they are first declared and do not set values by hand. To insulate code from changes to matrix storage
// format, you should use this macro instead of directly accessing individual matrix elements.
//
// Note: when using this function, think of the matrix in row-major format.
//
// `mt`: Matrix to be accessed.
// `r`: Row index of element to access.
// `c`: Column index of element to access.
//
// Returns nothing
// #define guMtxRowCol(mt,row,col)   (mt[row][col])

/// 3-element vector with x, y and z components.
/// When used in 3D transformations, it is treated as a column vector with an implied fourth 'w' coordinate of 1.
///
/// For example, to multiply a vector `old_vector` by a matrix `mat`: `new_vector` = `mat` x `old_vector`. In code:
/// `const new_vector = old_vector.multiply(&mat);`
// This is a generic structure which can be used in any situation or function that accepts an array or struct with
// three f32 values.
pub const Vector = extern struct {
    x: f32,
    y: f32,
    z: f32,

    pub const ZERO: Vector = .{ .x = 0, .y = 0, .z = 0 };
    pub const RIGHT: Vector = .{ .x = 1, .y = 0, .z = 0 };
    pub const LEFT: Vector = .{ .x = -1, .y = 0, .z = 0 };
    pub const UP: Vector = .{ .x = 0, .y = 1, .z = 0 };
    pub const DOWN: Vector = .{ .x = 0, .y = -1, .z = 0 };
    pub const FRONT: Vector = .{ .x = 0, .y = 0, .z = 1 };
    pub const BACK: Vector = .{ .x = 0, .y = 0, .z = -1 };

    // void ps_guVecAdd(const guVector *a, const guVector *b, guVector *ab);
    pub inline fn add(left: *const Vector, right: *const Vector) Vector {
        const cAdd = @extern(*const fn (a: *const Vector, b: *const Vector, ab: *Vector) callconv(.c) void, .{ .name = "ps_guVecAdd" });
        var res: Vector = undefined;
        cAdd(left, right, &res);
        return res;
    }
    // void ps_guVecSub(const guVector *a, const guVector *b, guVector *ab);
    pub inline fn sub(left: *const Vector, right: *const Vector) Vector {
        const cSub = @extern(*const fn (a: *const Vector, b: *const Vector, ab: *Vector) callconv(.c) void, .{ .name = "ps_guVecSub" });
        var res: Vector = undefined;
        cSub(left, right, &res);
        return res;
    }
    // void ps_guVecScale(const guVector *src, guVector *dst,f32 scale);
    pub inline fn scale(vec: *const Vector, scl: f32) Vector {
        const cScale = @extern(*const fn (src: *const Vector, dst: *Vector, scale: f32) callconv(.c) void, .{ .name = "ps_guVecScale" });
        var res: Vector = undefined;
        cScale(vec, &res, scl);
        return res;
    }
    // void ps_guVecNormalize(guVector *v);
    pub inline fn normalize(vec: *Vector) void {
        const cNormalize = @extern(*const fn (v: *Vector) callconv(.c) void, .{ .name = "ps_guVecNormalize" });
        cNormalize(vec);
    }
    // TODO: more verbose name
    // void ps_guVecCross(const guVector *a, const guVector *b, guVector *axb);
    pub inline fn cross(left: *const Vector, right: *const Vector) Vector {
        const cDotProduct = @extern(*const fn (a: *const Vector, b: *const Vector, axb: *Vector) callconv(.c) void, .{ .name = "ps_guVecCross" });
        var res: Vector = undefined;
        cDotProduct(left, right, &res);
        return res;
    }
    // void ps_guVecMultiply(const Mtx mt, const guVector *src, guVector *dst);
    pub inline fn multiply(vec: *const Vector, mat: *const Matrix3x4) Vector {
        const cMultiply = @extern(*const fn (mt: *const Matrix3x4, src: *const Vector, dst: *Vector) callconv(.c) void, .{ .name = "ps_guVecMultiply" });
        var res: Vector = undefined;
        cMultiply(mat, vec, &res);
        return res;
    }
    // void ps_guVecMultiplySR(const Mtx mt, const guVector *src, guVector *dst); // TODO: document, and wrap this one
    // f32 ps_guVecDotProduct(const guVector *a, const guVector *b);
    pub inline fn dotProduct(left: *const Vector, right: *const Vector) f32 {
        const cDotProduct = @extern(*const fn (a: *const Vector, b: *const Vector) callconv(.c) f32, .{ .name = "ps_guVecDotProduct" });
        return cDotProduct(left, right);
    }
};

// Quaternion type consisting of an (x, y, z) vector component and a (w) scalar component.
//
// This struct is used by gu library function such as guQuatMtx(), which generates a rotation matrix from a
// quaternion.
//
// \note This is a generic structure which can be used in any situation or function that accepts an array or struct with
// four f32 values.
// typedef struct _qrtn {
//   f32 x,y,z,w;
// } guQuaternion;

// void ps_guQuatAdd(const guQuaternion *a, const guQuaternion *b, guQuaternion *ab);
// void ps_guQuatSub(const guQuaternion *a, const guQuaternion *b, guQuaternion *ab);
// void ps_guQuatMultiply(const guQuaternion *a, const guQuaternion *b, guQuaternion *ab);
// void ps_guQuatNormalize(const guQuaternion *a, guQuaternion *d);
// void ps_guQuatInverse(const guQuaternion *a, guQuaternion *d);

// void guMtx44Identity(Mtx44 mt);
// void guMtx44Copy(const Mtx44 src,Mtx44 dst);
// u32 guMtx44Inverse(const Mtx44 src,Mtx44 inv);

/// Standard 3x4 matrix.
// Some functions take the 4x4 matrix type rather than this one, so make sure you don't mix up the two.
pub const Matrix3x4 = extern struct {
    values: [3][4]f32 = .{
        .{ 1, 0, 0, 0 },
        .{ 0, 1, 0, 0 },
        .{ 0, 0, 1, 0 },
    },

    pub const IDENTITY: Matrix3x4 = .{};

    // void ps_guMtxCopy(const Mtx src, Mtx dst);
    // void ps_guMtxConcat(const Mtx a, const Mtx b, Mtx ab);
    pub inline fn concat(left: *const Matrix3x4, right: *const Matrix3x4) Matrix3x4 {
        const cConcat = @extern(*const fn (a: *const Matrix3x4, b: *const Matrix3x4, ab: *Matrix3x4) callconv(.c) void, .{ .name = "ps_guMtxConcat" });
        var res: Matrix3x4 = undefined;
        cConcat(left, right, &res);
        return res;
    }
    // void ps_guMtxTranspose(const Mtx src, Mtx xPose);
    pub const transpose = @extern(*const fn (src: *const Matrix3x4, xPose: *Matrix3x4) callconv(.c) void, .{ .name = "ps_guMtxTranspose" });
    // u32 ps_guMtxInverse(const Mtx src, Mtx inv);
    pub const inverse = @extern(*const fn (src: *const Matrix3x4, inv: *Matrix3x4) callconv(.c) u32, .{ .name = "ps_guMtxInverse" });
    // u32 ps_guMtxInvXpose(const Mtx src, Mtx xPose);
    // void ps_guMtxScale( Mtx mt, f32 xS, f32 yS, f32 zS);
    // void ps_guMtxScaleApply(const Mtx src, Mtx dst, f32 xS, f32 yS, f32 zS);
    // void ps_guMtxApplyScale(const Mtx src, Mtx dst, f32 xS, f32 yS, f32 zS);

    // TODO: Figure out why this shit breaks everything
    // pub const trans = @extern(*const fn (mt: *Matrix, xT: f32, yT: f32, zT: f32) callconv(.c) void, .{ .name = "ps_guMtxTrans" });

    // void ps_guMtxTransApply(const Mtx src, Mtx dst, f32 xT, f32 yT, f32 zT);
    pub inline fn transApply(mat: *const Matrix3x4, x: f32, y: f32, z: f32) Matrix3x4 {
        const cTransApply = @extern(*const fn (src: *const Matrix3x4, dst: *Matrix3x4, xT: f32, yT: f32, zT: f32) callconv(.c) void, .{ .name = "ps_guMtxTransApply" });
        var res: Matrix3x4 = undefined;
        cTransApply(mat, &res, x, y, z);
        return res;
    }
    // void ps_guMtxApplyTrans(const Mtx src, Mtx dst, f32 xT, f32 yT, f32 zT);

    // void ps_guMtxRotRad(Mtx mt, const char axis, f32 rad);
    // void ps_guMtxRotTrig(Mtx mt, const char axis, f32 sinA, f32 cosA);
    // void ps_guMtxRotAxisRad(Mtx mt, guVector *axis, f32 tmp0);
    pub inline fn rotAxisRad(mat: *Matrix3x4, axis: *const Vector, rad: f32) void {
        // NOTE: axis is non constant in the original type, but its never mutated
        const cRotAxisRad = @extern(*const fn (mt: *Matrix3x4, axis: *const Vector, tmp0: f32) callconv(.c) void, .{ .name = "ps_guMtxRotAxisRad" });
        cRotAxisRad(mat, axis, rad);
    }
    // void ps_guMtxReflect( Mtx m, const guVector *p, const guVector *n);
    // void ps_guMtx44Concat(const Mtx44 a, const Mtx44 b, Mtx44 ab);
    pub inline fn rotAxisDeg(mt: *Matrix3x4, axis: *Vector, deg: f32) void {
        rotAxisRad(mt, axis, std.math.degreesToRadians(deg));
    }
};
// typedef f32 (*MtxP)[4];

// Column-major representation of the standard Mtx structure.
// It is not a true transpose, as it is a 4x3 matrix. These structures are only accepted by functions that explicitly
// require reordered matrices.
// typedef f32 ROMtx[4][3];
// typedef f32 (*ROMtxP)[3];

// 3x3 matrix.
// typedef f32 Mtx33[3][3];
// typedef f32 (*Mtx33P)[3];

/// 4x4 matrix.
// Some functions take this instead of the 3x4 matrix, so make sure you don't mix up the two.
pub const Matrix4x4 = struct {
    values: [4][4]f32,
};
// typedef f32 (*Mtx44P)[4];

// Sets a 4x4 perspective projection matrix from viewing volume dimensions.
//
// This matrix is used by the GX API to transform points to screen space.
//
// For normal perspective projection, the axis of projection is the -z axis, so `t` = positive, `b` = -`t`, `r` =
// positive, `l` = -`r`. `n` and `f` must both be given as positive distances.
//
// Note: `m` negates a point's 'z' values, so pre-transformed points should have negative 'z' values in eye space in
// order to be visible after projection.
//
// param[out] `mt`: New projection matrix.
// `t`: Top edge of view volume at the near clipping plane.
// `b`: Bottom edge of view volume at the near clipping plane.
// `l`: Left edge of view volume at the near clipping plane.
// `r`: Right edge of view volume at the near clipping plane.
// `n`: Positive distance to the near clipping plane.
// `f`: Positive distance to the far clipping plane.
// void guFrustum(Mtx44 mt, f32 t, f32 b, f32 l, f32 r, f32 n, f32 f);

// void guPerspective(Mtx44 mt, f32 fovy, f32 aspect, f32 n, f32 f);
// TODO: figure out what note is about
/// Sets a 4x4 perspective projection matrix from field of view and aspect ratio parameters.
///
/// This matrix is used by the GX API to transform points to screen space.
///
/// This function generates a projection matrix equivalent to that created by `guFrustum()` with the axis of projection
/// centered around Z. It is included to provide an alternative method of specifying view volume dimensions.
///
/// \note \a m negates a point's 'z' values, so pre-transformed points should have negative 'z' values in eye space in
/// order to be visible after projection.
///
/// `fov_y`: Total field of view in the Y-Z plane measured in degrees.
/// `aspect`: Ratio (width/height) of the view window (in screen space).
/// `near`: Positive distance to near clipping plane.
/// `far`: Positive distance to far clipping plane.
///
/// Returns a new perspective projection matrix.
pub fn perspective(fov_y: f32, aspect: f32, near: f32, far: f32) Matrix4x4 {
    const cPerspective = @extern(*const fn (mt: *Matrix4x4, fovy: f32, aspect: f32, n: f32, f: f32) callconv(.c) void, .{ .name = "guPerspective" });
    var mat: Matrix4x4 = undefined;
    cPerspective(&mat, fov_y, aspect, near, far);
    return mat;
}

// Sets a 4x4 matrix for orthographic projection.
//
// This matrix is used by the GX API to transform points from eye space to screen space.
//
// For normal parallel projections, the axis of projection is the -z axis, so \a t = positive, \a b = -\a t, \a r =
// positive, \a l = -\a r. \a n and \a f must both be given as positive distances.
//
// Note: `m` negates `a` point's 'z' values, so pre-transformed points should have negative 'z' values in eye space in
// order to be visible after projection.
//
// param[out] `mt`: New parallel projection matrix.
// `t`: Top edge of view volume.
// `b`: Bottom edge of view volume.
// `l`: Left edge of view volume.
// `r`: Right edge of view volume.
// `n`: Positive distance to the near clipping plane.
// `f`: Positive distance to the far clipping plane.
// void guOrtho(Mtx44 mt, f32 t, f32 b, f32 l, f32 r, f32 n, f32 f);

// void guLightPerspective(Mtx mt,f32 fovY,f32 aspect,f32 scaleS,f32 scaleT,f32 transS,f32 transT);
/// Sets a 3x4 perspective projection matrix from field of view and aspect ratio parameters, two scale values, and two translation values.
///
/// This matrix is used to project points into texture space and yield texture coordinates.
///
/// This function generates a projection matrix, equivalent to that created by guLightFrustum(), with the axis of projection
/// centered around Z. This function is included to provide an alternative method of specifying texture projection volume
/// dimensions.
///
/// Standard projection yields values ranging from -1.0 to 1.0 in both dimensions of the front clipping plane. Since texture
/// coordinates should usually be within the range of 0.0 to 1.0, we have added a scale and translation value for both S and T.
/// The most common way to use these values is to set all of them to 0.5 (so that points in the range of -1.0 to 1.0 are first
/// scaled by 0.5) to be in the range of -0.5 to 0.5. Then they are translated by 0.5 to be in the range of 0.0 to 1.0. Other
/// values can be used for translation and scale to yield different effects.
///
/// `fovy`: Total field of view in the Y-Z plane measured in degrees.
/// `aspect`: Ratio (width/height) of the view window.
/// `scale_s`: Scale in the S direction for projected coordinates (usually 0.5).
/// `scale_t`: Scale in the T direction for projected coordinates (usually 0.5).
/// `trans_s`: Translate in the S direction for projected coordinates (usually 0.5).
/// `trans_t`: Translate in the T direction for projected coordinates (usually 0.5).
///
/// Returns a new light projection matrix.
pub fn lightPerspective(fovy: f32, aspect: f32, scale_s: f32, scale_t: f32, trans_s: f32, trans_t: f32) Matrix3x4 {
    const cLightPerspective = @extern(*const fn (mt: *Matrix3x4, fovY: f32, aspect: f32, scaleS: f32, scaleT: f32, transS: f32, transT: f32) callconv(.c) void, .{ .name = "guLightPerspective" });
    var mat: Matrix3x4 = undefined;
    cLightPerspective(&mat, fovy, aspect, scale_s, scale_t, trans_s, trans_t);
    return mat;
}

// Sets a 3x4 matrix for orthographic projection.
//
// Use this matrix to project points into texture space and yield texture coordinates.
//
// For normal parallel projections, the axis of projection is the -z axis, so `t` = positive, `b` = -`t`, `r` =
// positive, `l` = -`r`.
//
// Standard projection yields values ranging from -1.0 to 1.0 in both dimensions of the front clipping plane. Since
// texture coordinates should usually be within the range of 0.0 to 1.0, we have added a scale and translation value
// for both S and T. The most common way to use these values is to set all of them to 0.5 so that points in the range
// of -1.0 to 1.0 are first scaled by 0.5 (to be in the range of -0.5 to 0.5). Then they are translated by 0.5 to be in
// the range of 0.0 to 1.0. Other values can be used for translation and scale to yield different effects.
//
// param[out] `mt`: New parallel projection matrix.
// `t`: Top edge of view volume.
// `b`: Bottom edge of view volume.
// `l`: Left edge of view volume.
// `r`: Right edge of view volume.
// `scaleS`: Scale in the S direction for projected coordinates (usually 0.5).
// `scaleT`: Scale in the T direction for projected coordinates (usually 0.5).
// `transS`: Translate in the S direction for projected coordinates (usually 0.5).
// `transT`: Translate in the T direction for projected coordinates (usually 0.5).
// void guLightOrtho(Mtx mt, f32 t, f32 b, f32 l, f32 r, f32 scaleS, f32 scaleT, f32 transS, f32 transT);

//  * \brief Sets a 3x4 perspective projection matrix from viewing volume dimensions, two scale values, and two translation values.
//  *
//  * \details This matrix is used to project points into texture space and yield texture coordinates.
//  *
//  * For normal perspective projection, the axis of projection is the -z axis, so \a t = positive, \a b = -\a t, \a r = positive,
//  * \a l = -\a r. \a n must be given as a positive distance.
//  *
//  * Standard projection yields values ranging from -1.0 to 1.0 in both dimensions of the front clipping plane.  Since texture
//  * coordinates usually should be within the range of 0.0 to 1.0, we have added a scale and translation value for both S and T.
//  * The most common usage of these values is to set all of them to 0.5 so that points in the range of -1.0 to 1.0 are first
//  * scaled by 0.5 to be in the range of -0.5 to 0.5, and are then translated by 0.5 to be in the range of 0.0 to 1.0.  Other
//  * values can be used for translation and scale to yield different effects.
//  *
//  * \param[out] mt New projection matrix.
//  * \param[in] t Top edge of view volume at the near clipping plane.
//  * \param[in] b Bottom edge of view volume at the near clipping plane.
//  * \param[in] l Left edge of view volume at the near clipping plane.
//  * \param[in] r Right edge of view volume at the near clipping plane.
//  * \param[in] n Positive distance to the near clipping plane.
//  * \param[in] scaleS Scale in the S direction for projected coordinates (usually 0.5).
//  * \param[in] scaleT Scale in the T direction for projected coordinates (usually 0.5).
//  * \param[in] transS Translate in the S direction for projected coordinates (usually 0.5).
//  * \param[in] transT Translate in the T direction for projected coordinates (usually 0.5).
// void guLightFrustum(Mtx mt, f32 t, f32 b, f32 l, f32 r, f32 n, f32 scaleS, f32 scaleT, f32 transS, f32 transT);

// void guLookAt(Mtx mt,guVector *camPos,guVector *camUp,guVector *target);
/// Creates a world-space to camera-space transformation matrix by specifying a camera position (`camPos`), a camera "up"
/// direction (`camUp`), and a target position (`target`).
///
/// The camera's reference viewing direction is the -z axis. The camera's reference 'up' direction is the +y axis.
///
/// This function is especially convenient for creating a tethered camera, aiming at an object, panning, or specifying an
/// arbitrary view.
///
/// `cameraPosition`: Vector giving 3D camera position in world space.
/// `cameraUp`: Vector containing camera "up" vector; does not have to be a unit vector.
/// `target`: Vector giving 3D target position in world space.
///
/// Returns new viewing matrix.
pub fn lookAt(camera_position: *const Vector, camera_up: *const Vector, target: *const Vector) Matrix3x4 {
    const cLookAt = @extern(*const fn (mt: *Matrix3x4, camPos: *const Vector, camUp: *const Vector, target: *const Vector) callconv(.c) void, .{ .name = "guLookAt" });
    var mat: Matrix3x4 = undefined;
    cLookAt(&mat, camera_position, camera_up, target);
    return mat;
}

// \brief Computes a vector that lies halfway between \a a and \a b.
//
// \details The halfway vector is useful in specular reflection calculations. It is interpreted as pointing from the reflecting
// surface to the general viewing direction.
//
// \a a and \a b do not have to be unit vectors. Both of these vectors are assumed to be pointing towards the surface from the
// light or viewer, respectively. Local copies of these vectors are negated, normalized and added head to tail.
//
// \a half is computed as a unit vector that points from the surface to halfway between the light and the viewing direction.
//
// \param[in] a Pointer to incident vector. Must point from the light source to the surface.
// \param[in] b Pointer to viewing vector. Must point from the viewer to the surface.
// \param[out] half Pointer to resultant half-angle unit vector; points from the surface to halfway between the light and the viewing direction.
//
// \return none
// void guVecHalfAngle(const guVector *a,const guVector *b,guVector *half);
