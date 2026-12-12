% Generated Code Do Not Modify

jclass('JcKeySingletonFactory', 'JObject', [], [f_logUtil = null], ['keyStringHashtable' = null, 'keyArray' = null], 'org.allbinary.input', class).

jmethod('JcKeySingletonFactory', s, jclinit, [],
    [nop,
        set(sf('JcKeySingletonFactory', 'keyStringHashtable'), send(scall('JcStdUtil', jm_getInstance, []), jm_createHashtable, [])),
        set(sf('JcKeySingletonFactory', 'keyArray'), arr([sf('JcKeyEvent', 'VK_0'), sf('JcKeyEvent', 'VK_1'), sf('JcKeyEvent', 'VK_2'), sf('JcKeyEvent', 'VK_3'), sf('JcKeyEvent', 'VK_4'), sf('JcKeyEvent', 'VK_5'), sf('JcKeyEvent', 'VK_6'), sf('JcKeyEvent', 'VK_7'), sf('JcKeyEvent', 'VK_8'), sf('JcKeyEvent', 'VK_9'), sf('JcKeyEvent', 'VK_A'), sf('JcKeyEvent', 'VK_B'), sf('JcKeyEvent', 'VK_C'), sf('JcKeyEvent', 'VK_D'), sf('JcKeyEvent', 'VK_E'), sf('JcKeyEvent', 'VK_F'), sf('JcKeyEvent', 'VK_G'), sf('JcKeyEvent', 'VK_H'), sf('JcKeyEvent', 'VK_I'), sf('JcKeyEvent', 'VK_J'), sf('JcKeyEvent', 'VK_K'), sf('JcKeyEvent', 'VK_L'), sf('JcKeyEvent', 'VK_M'), sf('JcKeyEvent', 'VK_N'), sf('JcKeyEvent', 'VK_O'), sf('JcKeyEvent', 'VK_Q'), sf('JcKeyEvent', 'VK_R'), sf('JcKeyEvent', 'VK_S'), sf('JcKeyEvent', 'VK_T'), sf('JcKeyEvent', 'VK_U'), sf('JcKeyEvent', 'VK_V'), sf('JcKeyEvent', 'VK_W'), sf('JcKeyEvent', 'VK_X'), sf('JcKeyEvent', 'VK_Y'), sf('JcKeyEvent', 'VK_Z'), sf('JcKeyEvent', 'VK_NUMPAD0'), sf('JcKeyEvent', 'VK_NUMPAD1'), sf('JcKeyEvent', 'VK_NUMPAD2'), sf('JcKeyEvent', 'VK_NUMPAD3'), sf('JcKeyEvent', 'VK_NUMPAD4'), sf('JcKeyEvent', 'VK_NUMPAD5'), sf('JcKeyEvent', 'VK_NUMPAD6'), sf('JcKeyEvent', 'VK_NUMPAD7'), sf('JcKeyEvent', 'VK_NUMPAD8'), sf('JcKeyEvent', 'VK_NUMPAD9'), sf('JcKeyEvent', 'VK_NUM_LOCK'), sf('JcKeyEvent', 'VK_F1'), sf('JcKeyEvent', 'VK_F2'), sf('JcKeyEvent', 'VK_F3'), sf('JcKeyEvent', 'VK_F4'), sf('JcKeyEvent', 'VK_F5'), sf('JcKeyEvent', 'VK_F6'), sf('JcKeyEvent', 'VK_F7'), sf('JcKeyEvent', 'VK_F8'), sf('JcKeyEvent', 'VK_F9'), sf('JcKeyEvent', 'VK_F10'), sf('JcKeyEvent', 'VK_F11'), sf('JcKeyEvent', 'VK_F12'), sf('JcKeyEvent', 'VK_F13'), sf('JcKeyEvent', 'VK_F14'), sf('JcKeyEvent', 'VK_F15'), sf('JcKeyEvent', 'VK_F16'), sf('JcKeyEvent', 'VK_F17'), sf('JcKeyEvent', 'VK_F18'), sf('JcKeyEvent', 'VK_F19'), sf('JcKeyEvent', 'VK_F20'), sf('JcKeyEvent', 'VK_F21'), sf('JcKeyEvent', 'VK_F22'), sf('JcKeyEvent', 'VK_F23'), sf('JcKeyEvent', 'VK_F24'), sf('JcKeyEvent', 'VK_ACCEPT'), sf('JcKeyEvent', 'VK_ADD'), sf('JcKeyEvent', 'VK_AGAIN'), sf('JcKeyEvent', 'VK_ALL_CANDIDATES'), sf('JcKeyEvent', 'VK_ALPHANUMERIC'), sf('JcKeyEvent', 'VK_ALT'), sf('JcKeyEvent', 'VK_ALT_GRAPH'), sf('JcKeyEvent', 'VK_AMPERSAND'), sf('JcKeyEvent', 'VK_ASTERISK'), sf('JcKeyEvent', 'VK_AT'), sf('JcKeyEvent', 'VK_BACK_QUOTE'), sf('JcKeyEvent', 'VK_BACK_SLASH'), sf('JcKeyEvent', 'VK_BACK_SPACE'), sf('JcKeyEvent', 'VK_BEGIN'), sf('JcKeyEvent', 'VK_BRACELEFT'), sf('JcKeyEvent', 'VK_BRACERIGHT'), sf('JcKeyEvent', 'VK_CANCEL'), sf('JcKeyEvent', 'VK_CAPS_LOCK'), sf('JcKeyEvent', 'VK_CIRCUMFLEX'), sf('JcKeyEvent', 'VK_CLEAR'), sf('JcKeyEvent', 'VK_CLOSE_BRACKET'), sf('JcKeyEvent', 'VK_CODE_INPUT'), sf('JcKeyEvent', 'VK_COLON'), sf('JcKeyEvent', 'VK_COMMA'), sf('JcKeyEvent', 'VK_COMPOSE'), sf('JcKeyEvent', 'VK_CONTEXT_MENU'), sf('JcKeyEvent', 'VK_CONTROL'), sf('JcKeyEvent', 'VK_CONVERT'), sf('JcKeyEvent', 'VK_COPY'), sf('JcKeyEvent', 'VK_CUT'), sf('JcKeyEvent', 'VK_DEAD_ABOVEDOT'), sf('JcKeyEvent', 'VK_DEAD_ABOVERING'), sf('JcKeyEvent', 'VK_DEAD_ACUTE'), sf('JcKeyEvent', 'VK_DEAD_BREVE'), sf('JcKeyEvent', 'VK_DEAD_CARON'), sf('JcKeyEvent', 'VK_DEAD_CEDILLA'), sf('JcKeyEvent', 'VK_DEAD_CIRCUMFLEX'), sf('JcKeyEvent', 'VK_DEAD_DIAERESIS'), sf('JcKeyEvent', 'VK_DEAD_DOUBLEACUTE'), sf('JcKeyEvent', 'VK_DEAD_GRAVE'), sf('JcKeyEvent', 'VK_DEAD_IOTA'), sf('JcKeyEvent', 'VK_DEAD_MACRON'), sf('JcKeyEvent', 'VK_DEAD_OGONEK'), sf('JcKeyEvent', 'VK_DEAD_SEMIVOICED_SOUND'), sf('JcKeyEvent', 'VK_DEAD_TILDE'), sf('JcKeyEvent', 'VK_DEAD_VOICED_SOUND'), sf('JcKeyEvent', 'VK_DECIMAL'), sf('JcKeyEvent', 'VK_DELETE'), sf('JcKeyEvent', 'VK_DIVIDE'), sf('JcKeyEvent', 'VK_DOLLAR'), sf('JcKeyEvent', 'VK_DOWN'), sf('JcKeyEvent', 'VK_END'), sf('JcKeyEvent', 'VK_ENTER'), sf('JcKeyEvent', 'VK_EQUALS'), sf('JcKeyEvent', 'VK_ESCAPE'), sf('JcKeyEvent', 'VK_EURO_SIGN'), sf('JcKeyEvent', 'VK_EXCLAMATION_MARK'), sf('JcKeyEvent', 'VK_FINAL'), sf('JcKeyEvent', 'VK_FIND'), sf('JcKeyEvent', 'VK_FULL_WIDTH'), sf('JcKeyEvent', 'VK_GREATER'), sf('JcKeyEvent', 'VK_HALF_WIDTH'), sf('JcKeyEvent', 'VK_HELP'), sf('JcKeyEvent', 'VK_HIRAGANA'), sf('JcKeyEvent', 'VK_HOME'), sf('JcKeyEvent', 'VK_INPUT_METHOD_ON_OFF'), sf('JcKeyEvent', 'VK_INSERT'), sf('JcKeyEvent', 'VK_INVERTED_EXCLAMATION_MARK'), sf('JcKeyEvent', 'VK_JAPANESE_HIRAGANA'), sf('JcKeyEvent', 'VK_JAPANESE_KATAKANA'), sf('JcKeyEvent', 'VK_JAPANESE_ROMAN'), sf('JcKeyEvent', 'VK_KANA'), sf('JcKeyEvent', 'VK_KANA_LOCK'), sf('JcKeyEvent', 'VK_KANJI'), sf('JcKeyEvent', 'VK_KATAKANA'), sf('JcKeyEvent', 'VK_KP_DOWN'), sf('JcKeyEvent', 'VK_KP_LEFT'), sf('JcKeyEvent', 'VK_KP_RIGHT'), sf('JcKeyEvent', 'VK_KP_UP'), sf('JcKeyEvent', 'VK_LEFT'), sf('JcKeyEvent', 'VK_LEFT_PARENTHESIS'), sf('JcKeyEvent', 'VK_LESS'), sf('JcKeyEvent', 'VK_META'), sf('JcKeyEvent', 'VK_MINUS'), sf('JcKeyEvent', 'VK_MODECHANGE'), sf('JcKeyEvent', 'VK_MULTIPLY'), sf('JcKeyEvent', 'VK_NONCONVERT'), sf('JcKeyEvent', 'VK_NUMBER_SIGN'), sf('JcKeyEvent', 'VK_OPEN_BRACKET'), sf('JcKeyEvent', 'VK_PAGE_DOWN'), sf('JcKeyEvent', 'VK_PAGE_UP'), sf('JcKeyEvent', 'VK_PASTE'), sf('JcKeyEvent', 'VK_PAUSE'), sf('JcKeyEvent', 'VK_PERIOD'), sf('JcKeyEvent', 'VK_PLUS'), sf('JcKeyEvent', 'VK_PREVIOUS_CANDIDATE'), sf('JcKeyEvent', 'VK_PRINTSCREEN'), sf('JcKeyEvent', 'VK_PROPS'), sf('JcKeyEvent', 'VK_QUOTE'), sf('JcKeyEvent', 'VK_QUOTEDBL'), sf('JcKeyEvent', 'VK_RIGHT'), sf('JcKeyEvent', 'VK_RIGHT_PARENTHESIS'), sf('JcKeyEvent', 'VK_SCROLL_LOCK'), sf('JcKeyEvent', 'VK_SEMICOLON'), sf('JcKeyEvent', 'VK_SEPARATER'), sf('JcKeyEvent', 'VK_SEPARATOR'), sf('JcKeyEvent', 'VK_SHIFT'), sf('JcKeyEvent', 'VK_SLASH'), sf('JcKeyEvent', 'VK_SPACE'), sf('JcKeyEvent', 'VK_STOP'), sf('JcKeyEvent', 'VK_SUBTRACT'), sf('JcKeyEvent', 'VK_TAB'), sf('JcKeyEvent', 'VK_UNDEFINED'), sf('JcKeyEvent', 'VK_UNDERSCORE'), sf('JcKeyEvent', 'VK_UNDO'), sf('JcKeyEvent', 'VK_UP'), sf('JcKeyEvent', 'VK_WINDOWS')])),
        do(scall('JcKeySingletonFactory', jclinitBlock1, []))]).

    
jmethod('JcKeySingletonFactory', s, jclinitBlock1, [],
    [nop,
        local(l_logUtil, scall('JcLogUtil', jm_getInstance, [])),
        local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
        local(l_STATIC_BLOCK, "Static Block"),
        try([
            for([local(l_index, 0)], cmp(lt, l_index, alen(sf('JcKeySingletonFactory', 'keyArray'))), [do(pre(l_index, i, 1))], [
                local(l_keyAsString, scall('JcKeyEvent', jm_getKeyText, [idx(sf('JcKeySingletonFactory', 'keyArray'), l_index)])),
                do(send(sf('JcKeySingletonFactory', 'keyStringHashtable'), jm_put, [l_keyAsString, idx(sf('JcKeySingletonFactory', 'keyArray'), l_index)]))])], [c(['JcException'], l_e, [
            do(send(l_logUtil, jm_put, [fld(l_commonStrings, f_EXCEPTION), "KeySingleFactory", l_STATIC_BLOCK, l_e]))])], none)]).

    
jmethod('JcKeySingletonFactory', s, jnew, [],
    [ret(alloc('JcKeySingletonFactory', jinit_JcKeySingletonFactory, [], false))]).

jmethod('JcKeySingletonFactory', i, jinit_JcKeySingletonFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcKeySingletonFactory', s, jm_getHashtable, [],
    [nop,
        ret(sf('JcKeySingletonFactory', 'keyStringHashtable'))]).

    
jmethod('JcKeySingletonFactory', s, jm_getInstance, [l_index],
    [nop,
        ret(l_index)]).

    
jmethod('JcKeySingletonFactory', s, jm_getArray, [],
    [nop,
        ret(sf('JcKeySingletonFactory', 'keyArray'))]).

