% Generated Code Do Not Modify

jclass('JcPCKeyFactory', 'JObject', [], [f_keyEventWrapper = null, f_UNKNOWN = null, f_ENTER = null, f__A = null, f__B = null, f__C = null, f__D = null, f__E = null, f__F = null, f__G = null, f__H = null, f__I = null, f__J = null, f__K = null, f__L = null, f__M = null, f__N = null, f__O = null, f__P = null, f__Q = null, f__R = null, f__S = null, f__T = null, f__U = null, f__V = null, f__W = null, f__X = null, f__Y = null, f__Z = null, f_a = null, f_b = null, f_c = null, f_d = null, f_e = null, f_f = null, f_g = null, f_h = null, f_i = null, f_j = null, f_k = null, f_l = null, f_m = null, f_n = null, f_o = null, f_p = null, f_q = null, f_r = null, f_s = null, f_t = null, f_u = null, f_v = null, f_w = null, f_x = null, f_y = null, f_z = null, f_ZERO = null, f_ONE = null, f_TWO = null, f_THREE = null, f_FOUR = null, f_FIVE = null, f_SIX = null, f_SEVEN = null, f_EIGHT = null, f_NINE = null, f_DPAD_UP = null, f_DPAD_DOWN = null, f_DPAD_LEFT = null, f_DPAD_RIGHT = null, f_DPAD_UP2 = null, f_DPAD_DOWN2 = null, f_DPAD_LEFT2 = null, f_DPAD_RIGHT2 = null, f_COMMA = null, f_SPACE = null, f_DEL = null, f_STAR = null, f_QUESTION = null, f_PERIOD = null, f_ESCAPE = null, f_BACK_SPACE = null], ['SINGLETON' = null], 'org.allbinary.game.input', class).

jmethod('JcPCKeyFactory', s, jclinit, [],
    [nop,
        set(sf('JcPCKeyFactory', 'SINGLETON'), new('JcPCKeyFactory', []))]).

jmethod('JcPCKeyFactory', s, jnew, [],
    [ret(alloc('JcPCKeyFactory', jinit_JcPCKeyFactory, [], false))]).

jmethod('JcPCKeyFactory', i, jinit_JcPCKeyFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_keyEventWrapper), scall('JcABKeyEventWrapper', jm_getInstance, [])),
        set(fld(this, f_UNKNOWN), new('JcPCGameKey', [fld(fld(this, f_keyEventWrapper), f_VK_UNDEFINED), "UNKNOWN"])),
        set(fld(this, f_ENTER), new('JcPCGameKey', [5, "Enter"])),
        set(fld(this, f__A), new('JcPCGameKey', [fld(fld(this, f_keyEventWrapper), f_VK_A), "A"])),
        set(fld(this, f__B), new('JcPCGameKey', [fld(fld(this, f_keyEventWrapper), f_VK_B), "B"])),
        set(fld(this, f__C), new('JcPCGameKey', [fld(fld(this, f_keyEventWrapper), f_VK_C), "C"])),
        set(fld(this, f__D), new('JcPCGameKey', [fld(fld(this, f_keyEventWrapper), f_VK_D), "D"])),
        set(fld(this, f__E), new('JcPCGameKey', [fld(fld(this, f_keyEventWrapper), f_VK_E), "E"])),
        set(fld(this, f__F), new('JcPCGameKey', [fld(fld(this, f_keyEventWrapper), f_VK_F), "F"])),
        set(fld(this, f__G), new('JcPCGameKey', [fld(fld(this, f_keyEventWrapper), f_VK_G), "G"])),
        set(fld(this, f__H), new('JcPCGameKey', [fld(fld(this, f_keyEventWrapper), f_VK_H), "H"])),
        set(fld(this, f__I), new('JcPCGameKey', [fld(fld(this, f_keyEventWrapper), f_VK_I), "I"])),
        set(fld(this, f__J), new('JcPCGameKey', [fld(fld(this, f_keyEventWrapper), f_VK_J), "J"])),
        set(fld(this, f__K), new('JcPCGameKey', [fld(fld(this, f_keyEventWrapper), f_VK_K), "K"])),
        set(fld(this, f__L), new('JcPCGameKey', [fld(fld(this, f_keyEventWrapper), f_VK_L), "L"])),
        set(fld(this, f__M), new('JcPCGameKey', [fld(fld(this, f_keyEventWrapper), f_VK_M), "M"])),
        set(fld(this, f__N), new('JcPCGameKey', [fld(fld(this, f_keyEventWrapper), f_VK_N), "N"])),
        set(fld(this, f__O), new('JcPCGameKey', [fld(fld(this, f_keyEventWrapper), f_VK_O), "O"])),
        set(fld(this, f__P), new('JcPCGameKey', [fld(fld(this, f_keyEventWrapper), f_VK_P), "P"])),
        set(fld(this, f__Q), new('JcPCGameKey', [fld(fld(this, f_keyEventWrapper), f_VK_Q), "Q"])),
        set(fld(this, f__R), new('JcPCGameKey', [fld(fld(this, f_keyEventWrapper), f_VK_R), "R"])),
        set(fld(this, f__S), new('JcPCGameKey', [fld(fld(this, f_keyEventWrapper), f_VK_S), "S"])),
        set(fld(this, f__T), new('JcPCGameKey', [fld(fld(this, f_keyEventWrapper), f_VK_T), "T"])),
        set(fld(this, f__U), new('JcPCGameKey', [fld(fld(this, f_keyEventWrapper), f_VK_U), "U"])),
        set(fld(this, f__V), new('JcPCGameKey', [fld(fld(this, f_keyEventWrapper), f_VK_V), "V"])),
        set(fld(this, f__W), new('JcPCGameKey', [fld(fld(this, f_keyEventWrapper), f_VK_W), "W"])),
        set(fld(this, f__X), new('JcPCGameKey', [fld(fld(this, f_keyEventWrapper), f_VK_X), "X"])),
        set(fld(this, f__Y), new('JcPCGameKey', [fld(fld(this, f_keyEventWrapper), f_VK_Y), "Y"])),
        set(fld(this, f__Z), new('JcPCGameKey', [fld(fld(this, f_keyEventWrapper), f_VK_Z), "Z"])),
        set(fld(this, f_a), new('JcPCGameKey', [97, "a"])),
        set(fld(this, f_b), new('JcPCGameKey', [98, "b"])),
        set(fld(this, f_c), new('JcPCGameKey', [99, "c"])),
        set(fld(this, f_d), new('JcPCGameKey', [100, "d"])),
        set(fld(this, f_e), new('JcPCGameKey', [101, "e"])),
        set(fld(this, f_f), new('JcPCGameKey', [102, "f"])),
        set(fld(this, f_g), new('JcPCGameKey', [103, "g"])),
        set(fld(this, f_h), new('JcPCGameKey', [104, "h"])),
        set(fld(this, f_i), new('JcPCGameKey', [105, "i"])),
        set(fld(this, f_j), new('JcPCGameKey', [106, "j"])),
        set(fld(this, f_k), new('JcPCGameKey', [107, "k"])),
        set(fld(this, f_l), new('JcPCGameKey', [108, "l"])),
        set(fld(this, f_m), new('JcPCGameKey', [109, "m"])),
        set(fld(this, f_n), new('JcPCGameKey', [110, "n"])),
        set(fld(this, f_o), new('JcPCGameKey', [111, "o"])),
        set(fld(this, f_p), new('JcPCGameKey', [112, "p"])),
        set(fld(this, f_q), new('JcPCGameKey', [113, "q"])),
        set(fld(this, f_r), new('JcPCGameKey', [114, "r"])),
        set(fld(this, f_s), new('JcPCGameKey', [115, "s"])),
        set(fld(this, f_t), new('JcPCGameKey', [116, "t"])),
        set(fld(this, f_u), new('JcPCGameKey', [117, "u"])),
        set(fld(this, f_v), new('JcPCGameKey', [118, "v"])),
        set(fld(this, f_w), new('JcPCGameKey', [119, "w"])),
        set(fld(this, f_x), new('JcPCGameKey', [120, fld(scall('JcPositionStrings', jm_getInstance, []), f_X)])),
        set(fld(this, f_y), new('JcPCGameKey', [121, fld(scall('JcPositionStrings', jm_getInstance, []), f_Y)])),
        set(fld(this, f_z), new('JcPCGameKey', [122, "z"])),
        set(fld(this, f_ZERO), new('JcPCGameKey', [fld(fld(this, f_keyEventWrapper), f_VK_0), fld(scall('JcCommonPhoneStrings', jm_getInstance, []), f_ZERO)])),
        set(fld(this, f_ONE), new('JcPCGameKey', [fld(fld(this, f_keyEventWrapper), f_VK_1), fld(scall('JcCommonPhoneStrings', jm_getInstance, []), f_ONE)])),
        set(fld(this, f_TWO), new('JcPCGameKey', [fld(fld(this, f_keyEventWrapper), f_VK_2), fld(scall('JcCommonPhoneStrings', jm_getInstance, []), f_TWO)])),
        set(fld(this, f_THREE), new('JcPCGameKey', [fld(fld(this, f_keyEventWrapper), f_VK_3), fld(scall('JcCommonPhoneStrings', jm_getInstance, []), f_THREE)])),
        set(fld(this, f_FOUR), new('JcPCGameKey', [fld(fld(this, f_keyEventWrapper), f_VK_4), fld(scall('JcCommonPhoneStrings', jm_getInstance, []), f_FOUR)])),
        set(fld(this, f_FIVE), new('JcPCGameKey', [fld(fld(this, f_keyEventWrapper), f_VK_5), fld(scall('JcCommonPhoneStrings', jm_getInstance, []), f_FIVE)])),
        set(fld(this, f_SIX), new('JcPCGameKey', [fld(fld(this, f_keyEventWrapper), f_VK_6), fld(scall('JcCommonPhoneStrings', jm_getInstance, []), f_SIX)])),
        set(fld(this, f_SEVEN), new('JcPCGameKey', [fld(fld(this, f_keyEventWrapper), f_VK_7), fld(scall('JcCommonPhoneStrings', jm_getInstance, []), f_SEVEN)])),
        set(fld(this, f_EIGHT), new('JcPCGameKey', [fld(fld(this, f_keyEventWrapper), f_VK_8), fld(scall('JcCommonPhoneStrings', jm_getInstance, []), f_EIGHT)])),
        set(fld(this, f_NINE), new('JcPCGameKey', [fld(fld(this, f_keyEventWrapper), f_VK_9), fld(scall('JcCommonPhoneStrings', jm_getInstance, []), f_NINE)])),
        set(fld(this, f_DPAD_UP), new('JcPCGameKey', [fld(fld(this, f_keyEventWrapper), f_VK_UP), fld(scall('JcCommonPhoneStrings', jm_getInstance, []), f_UP)])),
        set(fld(this, f_DPAD_DOWN), new('JcPCGameKey', [fld(fld(this, f_keyEventWrapper), f_VK_DOWN), fld(scall('JcCommonPhoneStrings', jm_getInstance, []), f_DOWN)])),
        set(fld(this, f_DPAD_LEFT), new('JcPCGameKey', [fld(fld(this, f_keyEventWrapper), f_VK_LEFT), fld(scall('JcCommonPhoneStrings', jm_getInstance, []), f_LEFT)])),
        set(fld(this, f_DPAD_RIGHT), new('JcPCGameKey', [fld(fld(this, f_keyEventWrapper), f_VK_RIGHT), fld(scall('JcCommonPhoneStrings', jm_getInstance, []), f_RIGHT)])),
        set(fld(this, f_DPAD_UP2), fld(this, f_DPAD_UP)),
        set(fld(this, f_DPAD_DOWN2), fld(this, f_DPAD_DOWN)),
        set(fld(this, f_DPAD_LEFT2), fld(this, f_DPAD_LEFT)),
        set(fld(this, f_DPAD_RIGHT2), fld(this, f_DPAD_RIGHT)),
        set(fld(this, f_COMMA), new('JcPCGameKey', [fld(fld(this, f_keyEventWrapper), f_VK_COMMA), "COMMA"])),
        set(fld(this, f_SPACE), new('JcPCGameKey', [fld(fld(this, f_keyEventWrapper), f_VK_SPACE), "SPACE"])),
        set(fld(this, f_DEL), new('JcPCGameKey', [fld(fld(this, f_keyEventWrapper), f_VK_DELETE), "DEL"])),
        set(fld(this, f_STAR), new('JcPCGameKey', [42, fld(scall('JcCommonPhoneStrings', jm_getInstance, []), f_STAR)])),
        set(fld(this, f_QUESTION), new('JcPCGameKey', [47, "?"])),
        set(fld(this, f_PERIOD), new('JcPCGameKey', [fld(fld(this, f_keyEventWrapper), f_VK_PERIOD), fld(scall('JcCommonSeps', jm_getInstance, []), f_PERIOD)])),
        set(fld(this, f_ESCAPE), new('JcPCGameKey', [fld(fld(this, f_keyEventWrapper), f_VK_ESCAPE), "Esc"])),
        set(fld(this, f_BACK_SPACE), new('JcPCGameKey', [fld(fld(this, f_keyEventWrapper), f_VK_BACK_SPACE), "Backspace"]))]).

    
jmethod('JcPCKeyFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcPCKeyFactory', 'SINGLETON'))]).

    
jmethod('JcPCKeyFactory', i, jm_isSubmission, [l_input],
    [nop,
        if(eq(l_input, fld(this, f_ENTER)), [
            ret(true)], []),
        ret(false)]).

    
jmethod('JcPCKeyFactory', i, jm_isDelete, [l_input],
    [nop,
        if(eq(l_input, fld(this, f_DEL)), [
            ret(true)], []),
        ret(false)]).

    
jmethod('JcPCKeyFactory', i, jm_isBackSpace, [l_input],
    [nop,
        if(eq(l_input, fld(this, f_BACK_SPACE)), [
            ret(true)], []),
        ret(false)]).

    
jmethod('JcPCKeyFactory', i, jm_isUp, [l_input],
    [nop,
        if(or(eq(l_input, fld(this, f_DPAD_UP)), eq(l_input, fld(this, f_DPAD_UP2))), [
            ret(true)], []),
        ret(false)]).

    
jmethod('JcPCKeyFactory', i, jm_isDown, [l_input],
    [nop,
        if(or(eq(l_input, fld(this, f_DPAD_DOWN)), eq(l_input, fld(this, f_DPAD_DOWN2))), [
            ret(true)], []),
        ret(false)]).

    
jmethod('JcPCKeyFactory', i, jm_isLeft, [l_input],
    [nop,
        if(or(eq(l_input, fld(this, f_DPAD_LEFT)), eq(l_input, fld(this, f_DPAD_LEFT2))), [
            ret(true)], []),
        ret(false)]).

    
jmethod('JcPCKeyFactory', i, jm_isRight, [l_input],
    [nop,
        if(or(eq(l_input, fld(this, f_DPAD_RIGHT)), eq(l_input, fld(this, f_DPAD_RIGHT2))), [
            ret(true)], []),
        ret(false)]).

    
jmethod('JcPCKeyFactory', i, jm_isEnter, [l_input],
    [nop,
        if(eq(l_input, fld(this, f_ENTER)), [
            ret(true)], []),
        ret(false)]).

