% Generated Code Do Not Modify

jclass('JcAndroidKeyFactory', 'JcActivityFractureUtil', [], [f_logUtil = null, f_UNKNOWN = null, f_KEYCODE_BUTTON_L1 = null, f_KEYCODE_BUTTON_R1 = null, f_KEYCODE_BUTTON_THUMBR = null, f_KEYCODE_BUTTON_THUMBL = null, f_KEYCODE_BUTTON_START = null, f_KEYCODE_BUTTON_MODE = null, f_KEYCODE_BUTTON_B = null, f_KEYCODE_BUTTON_A = null, f_KEYCODE_BUTTON_X = null, f_KEYCODE_BUTTON_Y = null, f_KEYCODE_BUTTON_L2 = null, f_KEYCODE_BUTTON_R2 = null, f_KEYCODE_BUTTON_SELECT = null, f_KEYCODE_BUTTON_C = null, f_KEYCODE_BUTTON_Z = null, f_KEYCODE_BUTTON_1 = null, f_KEYCODE_BUTTON_10 = null, f_KEYCODE_BUTTON_11 = null, f_KEYCODE_BUTTON_12 = null, f_KEYCODE_BUTTON_13 = null, f_KEYCODE_BUTTON_14 = null, f_KEYCODE_BUTTON_15 = null, f_KEYCODE_BUTTON_16 = null, f_KEYCODE_BUTTON_2 = null, f_KEYCODE_BUTTON_3 = null, f_KEYCODE_BUTTON_4 = null, f_KEYCODE_BUTTON_5 = null, f_KEYCODE_BUTTON_6 = null, f_KEYCODE_BUTTON_7 = null, f_KEYCODE_BUTTON_8 = null, f_KEYCODE_BUTTON_9 = null, f_SOFT_LEFT = null, f_SOFT_RIGHT = null, f_HOME = null, f_BACK = null, f_CALL = null, f_ENDCALL = null, f_ZERO = null, f_ONE = null, f_TWO = null, f_THREE = null, f_FOUR = null, f_FIVE = null, f_SIX = null, f_SEVEN = null, f_EIGHT = null, f_NINE = null, f_STAR = null, f_POUND = null, f_DPAD_UP = null, f_DPAD_DOWN = null, f_DPAD_LEFT = null, f_DPAD_RIGHT = null, f_DPAD_CENTER = null, f_VOLUME_UP = null, f_VOLUME_DOWN = null, f_POWER = null, f_CAMERA = null, f_CLEAR = null, f_A = null, f_B = null, f_C = null, f_D = null, f_E = null, f_F = null, f_G = null, f_H = null, f_I = null, f_J = null, f_K = null, f_L = null, f_M = null, f_N = null, f_O = null, f_P = null, f_Q = null, f_R = null, f_S = null, f_T = null, f_U = null, f_V = null, f_W = null, f_X = null, f_Y = null, f_Z = null, f_COMMA = null, f_PERIOD = null, f_ALT_LEFT = null, f_ALT_RIGHT = null, f_SHIFT_LEFT = null, f_SHIFT_RIGHT = null, f_TAB = null, f_SPACE = null, f_SYM = null, f_EXPLORER = null, f_ENVELOPE = null, f_ENTER = null, f_DEL = null, f_GRAVE = null, f_MINUS = null, f_EQUALS = null, f_LEFT_BRACKET = null, f_RIGHT_BRACKET = null, f_BACKSLASH = null, f_SEMICOLON = null, f_APOSTROPHE = null, f_SLASH = null, f_AT = null, f_NUM = null, f_HEADSETHOOK = null, f_FOCUS = null, f_PLUS = null, f_MENU = null, f_NOTIFICATION = null, f_SEARCH = null], [], 'org.allbinary.game.input', class).

jmethod('JcAndroidKeyFactory', s, jclinit, [],
    [nop,
        do(scall('JcActivityFractureUtil', jclinit, []))]).

jmethod('JcAndroidKeyFactory', s, jnew, [],
    [ret(alloc('JcAndroidKeyFactory', jinit_JcAndroidKeyFactory, [], false))]).

jmethod('JcAndroidKeyFactory', i, jinit_JcAndroidKeyFactory, [],
    [do(nv(this, 'JcActivityFractureUtil', jinit_JcActivityFractureUtil, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_UNKNOWN), new('JcAndroidGameKey', [sf('JcKeyEvent', 'KEYCODE_UNKNOWN'), "UNKNOWN"])),
        set(fld(this, f_KEYCODE_BUTTON_L1), fld(this, f_UNKNOWN)),
        set(fld(this, f_KEYCODE_BUTTON_R1), fld(this, f_UNKNOWN)),
        set(fld(this, f_KEYCODE_BUTTON_THUMBR), fld(this, f_UNKNOWN)),
        set(fld(this, f_KEYCODE_BUTTON_THUMBL), fld(this, f_UNKNOWN)),
        set(fld(this, f_KEYCODE_BUTTON_START), fld(this, f_UNKNOWN)),
        set(fld(this, f_KEYCODE_BUTTON_MODE), fld(this, f_UNKNOWN)),
        set(fld(this, f_KEYCODE_BUTTON_B), fld(this, f_UNKNOWN)),
        set(fld(this, f_KEYCODE_BUTTON_A), fld(this, f_UNKNOWN)),
        set(fld(this, f_KEYCODE_BUTTON_X), fld(this, f_UNKNOWN)),
        set(fld(this, f_KEYCODE_BUTTON_Y), fld(this, f_UNKNOWN)),
        set(fld(this, f_KEYCODE_BUTTON_L2), fld(this, f_UNKNOWN)),
        set(fld(this, f_KEYCODE_BUTTON_R2), fld(this, f_UNKNOWN)),
        set(fld(this, f_KEYCODE_BUTTON_SELECT), fld(this, f_UNKNOWN)),
        set(fld(this, f_KEYCODE_BUTTON_C), fld(this, f_UNKNOWN)),
        set(fld(this, f_KEYCODE_BUTTON_Z), fld(this, f_UNKNOWN)),
        set(fld(this, f_KEYCODE_BUTTON_1), fld(this, f_UNKNOWN)),
        set(fld(this, f_KEYCODE_BUTTON_10), fld(this, f_UNKNOWN)),
        set(fld(this, f_KEYCODE_BUTTON_11), fld(this, f_UNKNOWN)),
        set(fld(this, f_KEYCODE_BUTTON_12), fld(this, f_UNKNOWN)),
        set(fld(this, f_KEYCODE_BUTTON_13), fld(this, f_UNKNOWN)),
        set(fld(this, f_KEYCODE_BUTTON_14), fld(this, f_UNKNOWN)),
        set(fld(this, f_KEYCODE_BUTTON_15), fld(this, f_UNKNOWN)),
        set(fld(this, f_KEYCODE_BUTTON_16), fld(this, f_UNKNOWN)),
        set(fld(this, f_KEYCODE_BUTTON_2), fld(this, f_UNKNOWN)),
        set(fld(this, f_KEYCODE_BUTTON_3), fld(this, f_UNKNOWN)),
        set(fld(this, f_KEYCODE_BUTTON_4), fld(this, f_UNKNOWN)),
        set(fld(this, f_KEYCODE_BUTTON_5), fld(this, f_UNKNOWN)),
        set(fld(this, f_KEYCODE_BUTTON_6), fld(this, f_UNKNOWN)),
        set(fld(this, f_KEYCODE_BUTTON_7), fld(this, f_UNKNOWN)),
        set(fld(this, f_KEYCODE_BUTTON_8), fld(this, f_UNKNOWN)),
        set(fld(this, f_KEYCODE_BUTTON_9), fld(this, f_UNKNOWN)),
        set(fld(this, f_SOFT_LEFT), new('JcAndroidGameKey', [sf('JcKeyEvent', 'KEYCODE_SOFT_LEFT'), "SOFT_LEFT"])),
        set(fld(this, f_SOFT_RIGHT), new('JcAndroidGameKey', [sf('JcKeyEvent', 'KEYCODE_SOFT_RIGHT'), "SOFT_RIGHT"])),
        set(fld(this, f_HOME), new('JcAndroidGameKey', [sf('JcKeyEvent', 'KEYCODE_HOME'), "HOME"])),
        set(fld(this, f_BACK), new('JcAndroidGameKey', [sf('JcKeyEvent', 'KEYCODE_BACK'), "BACK"])),
        set(fld(this, f_CALL), new('JcAndroidGameKey', [sf('JcKeyEvent', 'KEYCODE_CALL'), "CALL"])),
        set(fld(this, f_ENDCALL), new('JcAndroidGameKey', [sf('JcKeyEvent', 'KEYCODE_ENDCALL'), "ENDCALL"])),
        set(fld(this, f_ZERO), new('JcAndroidGameKey', [sf('JcKeyEvent', 'KEYCODE_0'), fld(scall('JcCommonPhoneStrings', jm_getInstance, []), f_ZERO)])),
        set(fld(this, f_ONE), new('JcAndroidGameKey', [sf('JcKeyEvent', 'KEYCODE_1'), fld(scall('JcCommonPhoneStrings', jm_getInstance, []), f_ONE)])),
        set(fld(this, f_TWO), new('JcAndroidGameKey', [sf('JcKeyEvent', 'KEYCODE_2'), fld(scall('JcCommonPhoneStrings', jm_getInstance, []), f_TWO)])),
        set(fld(this, f_THREE), new('JcAndroidGameKey', [sf('JcKeyEvent', 'KEYCODE_3'), fld(scall('JcCommonPhoneStrings', jm_getInstance, []), f_THREE)])),
        set(fld(this, f_FOUR), new('JcAndroidGameKey', [sf('JcKeyEvent', 'KEYCODE_4'), fld(scall('JcCommonPhoneStrings', jm_getInstance, []), f_FOUR)])),
        set(fld(this, f_FIVE), new('JcAndroidGameKey', [sf('JcKeyEvent', 'KEYCODE_5'), fld(scall('JcCommonPhoneStrings', jm_getInstance, []), f_FIVE)])),
        set(fld(this, f_SIX), new('JcAndroidGameKey', [sf('JcKeyEvent', 'KEYCODE_6'), fld(scall('JcCommonPhoneStrings', jm_getInstance, []), f_SIX)])),
        set(fld(this, f_SEVEN), new('JcAndroidGameKey', [sf('JcKeyEvent', 'KEYCODE_7'), fld(scall('JcCommonPhoneStrings', jm_getInstance, []), f_SEVEN)])),
        set(fld(this, f_EIGHT), new('JcAndroidGameKey', [sf('JcKeyEvent', 'KEYCODE_8'), fld(scall('JcCommonPhoneStrings', jm_getInstance, []), f_EIGHT)])),
        set(fld(this, f_NINE), new('JcAndroidGameKey', [sf('JcKeyEvent', 'KEYCODE_9'), fld(scall('JcCommonPhoneStrings', jm_getInstance, []), f_NINE)])),
        set(fld(this, f_STAR), new('JcAndroidGameKey', [sf('JcKeyEvent', 'KEYCODE_STAR'), fld(scall('JcCommonPhoneStrings', jm_getInstance, []), f_STAR)])),
        set(fld(this, f_POUND), new('JcAndroidGameKey', [sf('JcKeyEvent', 'KEYCODE_POUND'), fld(scall('JcCommonPhoneStrings', jm_getInstance, []), f_POUND)])),
        set(fld(this, f_DPAD_UP), new('JcAndroidGameKey', [sf('JcKeyEvent', 'KEYCODE_DPAD_UP'), "UP"])),
        set(fld(this, f_DPAD_DOWN), new('JcAndroidGameKey', [sf('JcKeyEvent', 'KEYCODE_DPAD_DOWN'), "DOWN"])),
        set(fld(this, f_DPAD_LEFT), new('JcAndroidGameKey', [sf('JcKeyEvent', 'KEYCODE_DPAD_LEFT'), "LEFT"])),
        set(fld(this, f_DPAD_RIGHT), new('JcAndroidGameKey', [sf('JcKeyEvent', 'KEYCODE_DPAD_RIGHT'), "RIGHT"])),
        set(fld(this, f_DPAD_CENTER), new('JcAndroidGameKey', [sf('JcKeyEvent', 'KEYCODE_DPAD_CENTER'), "CENTER"])),
        set(fld(this, f_VOLUME_UP), new('JcAndroidGameKey', [sf('JcKeyEvent', 'KEYCODE_VOLUME_UP'), "VOLUME_UP"])),
        set(fld(this, f_VOLUME_DOWN), new('JcAndroidGameKey', [sf('JcKeyEvent', 'KEYCODE_VOLUME_DOWN'), "VOLUME_DOWN"])),
        set(fld(this, f_POWER), new('JcAndroidGameKey', [sf('JcKeyEvent', 'KEYCODE_POWER'), "POWER"])),
        set(fld(this, f_CAMERA), new('JcAndroidGameKey', [sf('JcKeyEvent', 'KEYCODE_CAMERA'), "CAMERA"])),
        set(fld(this, f_CLEAR), new('JcAndroidGameKey', [sf('JcKeyEvent', 'KEYCODE_CLEAR'), "CLEAR"])),
        set(fld(this, f_A), new('JcAndroidGameKey', [sf('JcKeyEvent', 'KEYCODE_A'), "A"])),
        set(fld(this, f_B), new('JcAndroidGameKey', [sf('JcKeyEvent', 'KEYCODE_B'), "B"])),
        set(fld(this, f_C), new('JcAndroidGameKey', [sf('JcKeyEvent', 'KEYCODE_C'), "C"])),
        set(fld(this, f_D), new('JcAndroidGameKey', [sf('JcKeyEvent', 'KEYCODE_D'), "D"])),
        set(fld(this, f_E), new('JcAndroidGameKey', [sf('JcKeyEvent', 'KEYCODE_E'), "E"])),
        set(fld(this, f_F), new('JcAndroidGameKey', [sf('JcKeyEvent', 'KEYCODE_F'), "F"])),
        set(fld(this, f_G), new('JcAndroidGameKey', [sf('JcKeyEvent', 'KEYCODE_G'), "G"])),
        set(fld(this, f_H), new('JcAndroidGameKey', [sf('JcKeyEvent', 'KEYCODE_H'), "H"])),
        set(fld(this, f_I), new('JcAndroidGameKey', [sf('JcKeyEvent', 'KEYCODE_I'), "I"])),
        set(fld(this, f_J), new('JcAndroidGameKey', [sf('JcKeyEvent', 'KEYCODE_J'), "J"])),
        set(fld(this, f_K), new('JcAndroidGameKey', [sf('JcKeyEvent', 'KEYCODE_K'), "K"])),
        set(fld(this, f_L), new('JcAndroidGameKey', [sf('JcKeyEvent', 'KEYCODE_L'), "L"])),
        set(fld(this, f_M), new('JcAndroidGameKey', [sf('JcKeyEvent', 'KEYCODE_M'), "M"])),
        set(fld(this, f_N), new('JcAndroidGameKey', [sf('JcKeyEvent', 'KEYCODE_N'), "N"])),
        set(fld(this, f_O), new('JcAndroidGameKey', [sf('JcKeyEvent', 'KEYCODE_O'), "O"])),
        set(fld(this, f_P), new('JcAndroidGameKey', [sf('JcKeyEvent', 'KEYCODE_P'), "P"])),
        set(fld(this, f_Q), new('JcAndroidGameKey', [sf('JcKeyEvent', 'KEYCODE_Q'), "Q"])),
        set(fld(this, f_R), new('JcAndroidGameKey', [sf('JcKeyEvent', 'KEYCODE_R'), "R"])),
        set(fld(this, f_S), new('JcAndroidGameKey', [sf('JcKeyEvent', 'KEYCODE_S'), "S"])),
        set(fld(this, f_T), new('JcAndroidGameKey', [sf('JcKeyEvent', 'KEYCODE_T'), "T"])),
        set(fld(this, f_U), new('JcAndroidGameKey', [sf('JcKeyEvent', 'KEYCODE_U'), "U"])),
        set(fld(this, f_V), new('JcAndroidGameKey', [sf('JcKeyEvent', 'KEYCODE_V'), "V"])),
        set(fld(this, f_W), new('JcAndroidGameKey', [sf('JcKeyEvent', 'KEYCODE_W'), "W"])),
        set(fld(this, f_X), new('JcAndroidGameKey', [sf('JcKeyEvent', 'KEYCODE_X'), "X"])),
        set(fld(this, f_Y), new('JcAndroidGameKey', [sf('JcKeyEvent', 'KEYCODE_Y'), "Y"])),
        set(fld(this, f_Z), new('JcAndroidGameKey', [sf('JcKeyEvent', 'KEYCODE_Z'), "Z"])),
        set(fld(this, f_COMMA), new('JcAndroidGameKey', [sf('JcKeyEvent', 'KEYCODE_COMMA'), "COMMA"])),
        set(fld(this, f_PERIOD), new('JcAndroidGameKey', [sf('JcKeyEvent', 'KEYCODE_PERIOD'), fld(scall('JcAbPathData', jm_getInstance, []), f_EXTENSION_SEP)])),
        set(fld(this, f_ALT_LEFT), new('JcAndroidGameKey', [sf('JcKeyEvent', 'KEYCODE_ALT_LEFT'), "ALT_LEFT"])),
        set(fld(this, f_ALT_RIGHT), new('JcAndroidGameKey', [sf('JcKeyEvent', 'KEYCODE_ALT_RIGHT'), "ALT_RIGHT"])),
        set(fld(this, f_SHIFT_LEFT), new('JcAndroidGameKey', [sf('JcKeyEvent', 'KEYCODE_SHIFT_LEFT'), "SHIFT_LEFT"])),
        set(fld(this, f_SHIFT_RIGHT), new('JcAndroidGameKey', [sf('JcKeyEvent', 'KEYCODE_SHIFT_RIGHT'), "SHIFT_RIGHT"])),
        set(fld(this, f_TAB), new('JcAndroidGameKey', [sf('JcKeyEvent', 'KEYCODE_TAB'), "TAB"])),
        set(fld(this, f_SPACE), new('JcAndroidGameKey', [sf('JcKeyEvent', 'KEYCODE_SPACE'), "SPACE"])),
        set(fld(this, f_SYM), new('JcAndroidGameKey', [sf('JcKeyEvent', 'KEYCODE_SYM'), "SYM"])),
        set(fld(this, f_EXPLORER), new('JcAndroidGameKey', [sf('JcKeyEvent', 'KEYCODE_EXPLORER'), "EXPLORER"])),
        set(fld(this, f_ENVELOPE), new('JcAndroidGameKey', [sf('JcKeyEvent', 'KEYCODE_ENVELOPE'), "ENVELOPE"])),
        set(fld(this, f_ENTER), new('JcAndroidGameKey', [sf('JcKeyEvent', 'KEYCODE_ENTER'), "ENTER"])),
        set(fld(this, f_DEL), new('JcAndroidGameKey', [sf('JcKeyEvent', 'KEYCODE_DEL'), "DEL"])),
        set(fld(this, f_GRAVE), new('JcAndroidGameKey', [sf('JcKeyEvent', 'KEYCODE_GRAVE'), "GRAVE"])),
        set(fld(this, f_MINUS), new('JcAndroidGameKey', [sf('JcKeyEvent', 'KEYCODE_MINUS'), "MINUS"])),
        set(fld(this, f_EQUALS), new('JcAndroidGameKey', [sf('JcKeyEvent', 'KEYCODE_EQUALS'), "EQUALS"])),
        set(fld(this, f_LEFT_BRACKET), new('JcAndroidGameKey', [sf('JcKeyEvent', 'KEYCODE_LEFT_BRACKET'), "LEFT_BRACKET"])),
        set(fld(this, f_RIGHT_BRACKET), new('JcAndroidGameKey', [sf('JcKeyEvent', 'KEYCODE_RIGHT_BRACKET'), "RIGHT_BRACKET"])),
        set(fld(this, f_BACKSLASH), new('JcAndroidGameKey', [sf('JcKeyEvent', 'KEYCODE_BACKSLASH'), "BACKSLASH"])),
        set(fld(this, f_SEMICOLON), new('JcAndroidGameKey', [sf('JcKeyEvent', 'KEYCODE_SEMICOLON'), "SEMICOLON"])),
        set(fld(this, f_APOSTROPHE), new('JcAndroidGameKey', [sf('JcKeyEvent', 'KEYCODE_APOSTROPHE'), "APOSTROPHE"])),
        set(fld(this, f_SLASH), new('JcAndroidGameKey', [sf('JcKeyEvent', 'KEYCODE_SLASH'), "SLASH"])),
        set(fld(this, f_AT), new('JcAndroidGameKey', [sf('JcKeyEvent', 'KEYCODE_AT'), "AT"])),
        set(fld(this, f_NUM), new('JcAndroidGameKey', [sf('JcKeyEvent', 'KEYCODE_NUM'), "NUM"])),
        set(fld(this, f_HEADSETHOOK), new('JcAndroidGameKey', [sf('JcKeyEvent', 'KEYCODE_HEADSETHOOK'), "HEADSETHOOK"])),
        set(fld(this, f_FOCUS), new('JcAndroidGameKey', [sf('JcKeyEvent', 'KEYCODE_FOCUS'), "FOCUS"])),
        set(fld(this, f_PLUS), new('JcAndroidGameKey', [sf('JcKeyEvent', 'KEYCODE_PLUS'), "PLUS"])),
        set(fld(this, f_MENU), new('JcAndroidGameKey', [sf('JcKeyEvent', 'KEYCODE_MENU'), "MENU"])),
        set(fld(this, f_NOTIFICATION), new('JcAndroidGameKey', [sf('JcKeyEvent', 'KEYCODE_NOTIFICATION'), "NOTIFICATION"])),
        set(fld(this, f_SEARCH), new('JcAndroidGameKey', [sf('JcKeyEvent', 'KEYCODE_SEARCH'), "SEARCH"]))]).

    
jmethod('JcAndroidKeyFactory', i, jm_init, [],
    [nop,
        local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
        do(send(fld(this, f_logUtil), jm_putF, ["Start/End", this, fld(l_commonStrings, f_INIT)]))]).

    
jmethod('JcAndroidKeyFactory', i, jm_isSubmission, [l_input],
    [nop,
        if(eq(l_input, fld(this, f_ENTER)), [
            ret(true)], [
            if(eq(l_input, fld(this, f_DPAD_CENTER)), [
            ret(true)], [])]),
        ret(false)]).

    
jmethod('JcAndroidKeyFactory', i, jm_isDelete, [l_input],
    [nop,
        ret(false)]).

    
jmethod('JcAndroidKeyFactory', i, jm_isBackSpace, [l_input],
    [nop,
        if(eq(l_input, fld(this, f_DEL)), [
            ret(true)], []),
        ret(false)]).

    
jmethod('JcAndroidKeyFactory', i, jm_isLeft, [l_input],
    [nop,
        if(eq(l_input, fld(this, f_DPAD_LEFT)), [
            ret(true)], []),
        ret(false)]).

    
jmethod('JcAndroidKeyFactory', i, jm_isRight, [l_input],
    [nop,
        if(eq(l_input, fld(this, f_DPAD_RIGHT)), [
            ret(true)], []),
        ret(false)]).

    
jmethod('JcAndroidKeyFactory', i, jm_isUp, [l_input],
    [nop,
        if(eq(l_input, fld(this, f_DPAD_UP)), [
            ret(true)], []),
        ret(false)]).

    
jmethod('JcAndroidKeyFactory', i, jm_isDown, [l_input],
    [nop,
        if(eq(l_input, fld(this, f_DPAD_DOWN)), [
            ret(true)], []),
        ret(false)]).

    
jmethod('JcAndroidKeyFactory', i, jm_isEnter, [l_input],
    [nop,
        if(eq(l_input, fld(this, f_DPAD_CENTER)), [
            ret(true)], [
            if(eq(l_input, fld(this, f_ENTER)), [
            ret(true)], [
            if(eq(l_input, fld(this, f_CALL)), [
            ret(true)], [])])]),
        ret(false)]).

