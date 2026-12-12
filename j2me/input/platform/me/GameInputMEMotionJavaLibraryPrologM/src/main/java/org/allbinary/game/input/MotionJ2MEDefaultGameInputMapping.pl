% Generated Code Do Not Modify

jclass('JcMotionJ2MEDefaultGameInputMapping', 'JcPersistentInputMapping', [], [], [], 'org.allbinary.game.input', class).

jmethod('JcMotionJ2MEDefaultGameInputMapping', s, jclinit, [],
    [nop,
        do(scall('JcPersistentInputMapping', jclinit, []))]).

    
jmethod('JcMotionJ2MEDefaultGameInputMapping', s, jnew, [],
    [ret(alloc('JcMotionJ2MEDefaultGameInputMapping', jinit_JcMotionJ2MEDefaultGameInputMapping, [], false))]).

jmethod('JcMotionJ2MEDefaultGameInputMapping', i, jinit_JcMotionJ2MEDefaultGameInputMapping, [],
    [nop,
        do(nv(this, 'JcPersistentInputMapping', jinit_JcPersistentInputMapping, [fld(scall('JcGamePersistanceStrings', jm_getInstance, []), f_DEFAULT_INPUT_MAPPING_RECORD_ID)])),
        local(l_inputToGameKeyMapping, send(this, jm_getInputMapping, [])),
        local(l_gameKeyFactory, scall('JcGameKeyFactory', jm_getInstance, [])),
        do(send(l_inputToGameKeyMapping, jm_add, [fld(l_gameKeyFactory, f_UP), fld(l_gameKeyFactory, f_KEY_NUM2)])),
        do(send(l_inputToGameKeyMapping, jm_add, [fld(l_gameKeyFactory, f_LEFT), fld(l_gameKeyFactory, f_KEY_NUM4)])),
        do(send(l_inputToGameKeyMapping, jm_add, [fld(l_gameKeyFactory, f_RIGHT), fld(l_gameKeyFactory, f_KEY_NUM6)])),
        do(send(l_inputToGameKeyMapping, jm_add, [fld(l_gameKeyFactory, f_DOWN), fld(l_gameKeyFactory, f_KEY_NUM8)])),
        do(send(l_inputToGameKeyMapping, jm_add, [fld(l_gameKeyFactory, f_KEY_NUM1), fld(l_gameKeyFactory, f_GAME_A)])),
        do(send(l_inputToGameKeyMapping, jm_add, [fld(l_gameKeyFactory, f_KEY_NUM3), fld(l_gameKeyFactory, f_GAME_B)])),
        do(send(l_inputToGameKeyMapping, jm_add, [fld(l_gameKeyFactory, f_KEY_NUM7), fld(l_gameKeyFactory, f_GAME_C)])),
        do(send(l_inputToGameKeyMapping, jm_add, [fld(l_gameKeyFactory, f_KEY_NUM9), fld(l_gameKeyFactory, f_GAME_D)])),
        do(send(l_inputToGameKeyMapping, jm_add, [fld(l_gameKeyFactory, f_LEVEL_DOWN), fld(l_gameKeyFactory, f_LEVEL_DOWN)])),
        do(send(l_inputToGameKeyMapping, jm_add, [fld(l_gameKeyFactory, f_LEVEL_UP), fld(l_gameKeyFactory, f_LEVEL_UP)])),
        do(send(l_inputToGameKeyMapping, jm_add, [fld(l_gameKeyFactory, f_UP), fld(l_gameKeyFactory, f_UP)])),
        do(send(l_inputToGameKeyMapping, jm_add, [fld(l_gameKeyFactory, f_DOWN), fld(l_gameKeyFactory, f_DOWN)])),
        do(send(l_inputToGameKeyMapping, jm_add, [fld(l_gameKeyFactory, f_LEFT), fld(l_gameKeyFactory, f_LEFT)])),
        do(send(l_inputToGameKeyMapping, jm_add, [fld(l_gameKeyFactory, f_RIGHT), fld(l_gameKeyFactory, f_RIGHT)])),
        do(send(l_inputToGameKeyMapping, jm_add, [fld(l_gameKeyFactory, f_KEY_POUND), fld(l_gameKeyFactory, f_KEY_POUND)])),
        do(send(l_inputToGameKeyMapping, jm_add, [fld(l_gameKeyFactory, f_KEY_STAR), fld(l_gameKeyFactory, f_KEY_STAR)])),
        do(send(l_inputToGameKeyMapping, jm_add, [fld(l_gameKeyFactory, f_KEY_NUM1), fld(l_gameKeyFactory, f_KEY_NUM1)])),
        do(send(l_inputToGameKeyMapping, jm_add, [fld(l_gameKeyFactory, f_KEY_NUM3), fld(l_gameKeyFactory, f_KEY_NUM3)])),
        do(send(l_inputToGameKeyMapping, jm_add, [fld(l_gameKeyFactory, f_KEY_NUM5), fld(l_gameKeyFactory, f_KEY_NUM5)])),
        do(send(l_inputToGameKeyMapping, jm_add, [fld(l_gameKeyFactory, f_KEY_NUM7), fld(l_gameKeyFactory, f_KEY_NUM7)])),
        do(send(l_inputToGameKeyMapping, jm_add, [fld(l_gameKeyFactory, f_KEY_NUM9), fld(l_gameKeyFactory, f_KEY_NUM9)])),
        do(send(l_inputToGameKeyMapping, jm_add, [fld(l_gameKeyFactory, f_KEY_NUM0), fld(l_gameKeyFactory, f_KEY_NUM0)])),
        do(send(l_inputToGameKeyMapping, jm_add, [fld(l_gameKeyFactory, f_KEY_NUM1), fld(l_gameKeyFactory, f_FIRE)])),
        do(send(l_inputToGameKeyMapping, jm_add, [fld(l_gameKeyFactory, f_UP), fld(scall('JcTouchMotionGestureFactory', jm_getInstance, []), f_UP)])),
        do(send(l_inputToGameKeyMapping, jm_add, [fld(l_gameKeyFactory, f_DOWN), fld(scall('JcTouchMotionGestureFactory', jm_getInstance, []), f_DOWN)])),
        do(send(l_inputToGameKeyMapping, jm_add, [fld(l_gameKeyFactory, f_LEFT), fld(scall('JcTouchMotionGestureFactory', jm_getInstance, []), f_LEFT)])),
        do(send(l_inputToGameKeyMapping, jm_add, [fld(l_gameKeyFactory, f_RIGHT), fld(scall('JcTouchMotionGestureFactory', jm_getInstance, []), f_RIGHT)])),
        local(l_basicTouchInputFactory, scall('JcBasicTouchInputFactory', jm_getInstance, [])),
        do(send(l_inputToGameKeyMapping, jm_add, [fld(l_gameKeyFactory, f_UP), fld(l_basicTouchInputFactory, f_UP)])),
        do(send(l_inputToGameKeyMapping, jm_add, [fld(l_gameKeyFactory, f_LEFT), fld(l_basicTouchInputFactory, f_LEFT)])),
        do(send(l_inputToGameKeyMapping, jm_add, [fld(l_gameKeyFactory, f_RIGHT), fld(l_basicTouchInputFactory, f_RIGHT)])),
        do(send(l_inputToGameKeyMapping, jm_add, [fld(l_gameKeyFactory, f_DOWN), fld(l_basicTouchInputFactory, f_DOWN)])),
        do(send(l_inputToGameKeyMapping, jm_add, [fld(l_gameKeyFactory, f_KEY_NUM0), fld(l_basicTouchInputFactory, f_SPECIAL_BUTTON_FIVE)])),
        do(send(l_inputToGameKeyMapping, jm_add, [fld(l_gameKeyFactory, f_KEY_NUM7), fld(l_basicTouchInputFactory, f_SPECIAL_BUTTON_FOUR)])),
        do(send(l_inputToGameKeyMapping, jm_add, [fld(l_gameKeyFactory, f_KEY_NUM9), fld(l_basicTouchInputFactory, f_SPECIAL_BUTTON_THREE)])),
        do(send(l_inputToGameKeyMapping, jm_add, [fld(l_gameKeyFactory, f_KEY_NUM1), fld(l_basicTouchInputFactory, f_SPECIAL_BUTTON_TWO)])),
        do(send(l_inputToGameKeyMapping, jm_add, [fld(l_gameKeyFactory, f_KEY_NUM3), fld(l_basicTouchInputFactory, f_SPECIAL_BUTTON_ONE)])),
        do(send(l_inputToGameKeyMapping, jm_add, [fld(l_gameKeyFactory, f_KEY_NUM2), fld(l_basicTouchInputFactory, f_SPECIAL_BUTTON_SIX)]))]).

