% Generated Code Do Not Modify

jclass('JcKeyUtil', 'JObject', [], [], [], 'org.allbinary.input', class).

jmethod('JcKeyUtil', s, jclinit, [],
    [nop]).

    
jmethod('JcKeyUtil', s, jnew, [],
    [ret(alloc('JcKeyUtil', jinit_JcKeyUtil, [], false))]).

jmethod('JcKeyUtil', i, jinit_JcKeyUtil, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcKeyUtil', s, jm_isNormallyDisplayed, [l_keyCode],
    [nop,
        switch(l_keyCode, [
        g([sf('JcKeyEvent', 'VK_SPACE'), sf('JcKeyEvent', 'VK_COMMA'), sf('JcKeyEvent', 'VK_MINUS'), sf('JcKeyEvent', 'VK_PERIOD'), sf('JcKeyEvent', 'VK_SLASH'), sf('JcKeyEvent', 'VK_0'), sf('JcKeyEvent', 'VK_1'), sf('JcKeyEvent', 'VK_2'), sf('JcKeyEvent', 'VK_3'), sf('JcKeyEvent', 'VK_4'), sf('JcKeyEvent', 'VK_5'), sf('JcKeyEvent', 'VK_6'), sf('JcKeyEvent', 'VK_7'), sf('JcKeyEvent', 'VK_8'), sf('JcKeyEvent', 'VK_9'), sf('JcKeyEvent', 'VK_SEMICOLON'), sf('JcKeyEvent', 'VK_EQUALS'), sf('JcKeyEvent', 'VK_A'), sf('JcKeyEvent', 'VK_B'), sf('JcKeyEvent', 'VK_C'), sf('JcKeyEvent', 'VK_D'), sf('JcKeyEvent', 'VK_E'), sf('JcKeyEvent', 'VK_F'), sf('JcKeyEvent', 'VK_G'), sf('JcKeyEvent', 'VK_H'), sf('JcKeyEvent', 'VK_I'), sf('JcKeyEvent', 'VK_J'), sf('JcKeyEvent', 'VK_K'), sf('JcKeyEvent', 'VK_L'), sf('JcKeyEvent', 'VK_M'), sf('JcKeyEvent', 'VK_N'), sf('JcKeyEvent', 'VK_O'), sf('JcKeyEvent', 'VK_P'), sf('JcKeyEvent', 'VK_Q'), sf('JcKeyEvent', 'VK_R'), sf('JcKeyEvent', 'VK_S'), sf('JcKeyEvent', 'VK_T'), sf('JcKeyEvent', 'VK_U'), sf('JcKeyEvent', 'VK_V'), sf('JcKeyEvent', 'VK_W'), sf('JcKeyEvent', 'VK_X'), sf('JcKeyEvent', 'VK_Y'), sf('JcKeyEvent', 'VK_Z'), sf('JcKeyEvent', 'VK_OPEN_BRACKET'), sf('JcKeyEvent', 'VK_BACK_SLASH'), sf('JcKeyEvent', 'VK_CLOSE_BRACKET'), sf('JcKeyEvent', 'VK_NUMPAD0'), sf('JcKeyEvent', 'VK_NUMPAD1'), sf('JcKeyEvent', 'VK_NUMPAD2'), sf('JcKeyEvent', 'VK_NUMPAD3'), sf('JcKeyEvent', 'VK_NUMPAD4'), sf('JcKeyEvent', 'VK_NUMPAD5'), sf('JcKeyEvent', 'VK_NUMPAD6'), sf('JcKeyEvent', 'VK_NUMPAD7'), sf('JcKeyEvent', 'VK_NUMPAD8'), sf('JcKeyEvent', 'VK_NUMPAD9'), sf('JcKeyEvent', 'VK_MULTIPLY'), sf('JcKeyEvent', 'VK_ADD'), sf('JcKeyEvent', 'VK_SEPARATER'), sf('JcKeyEvent', 'VK_SUBTRACT'), sf('JcKeyEvent', 'VK_DECIMAL'), sf('JcKeyEvent', 'VK_DIVIDE')], false, [
                ret(true)]),
        g([], true, [
                ret(false)])])]).

