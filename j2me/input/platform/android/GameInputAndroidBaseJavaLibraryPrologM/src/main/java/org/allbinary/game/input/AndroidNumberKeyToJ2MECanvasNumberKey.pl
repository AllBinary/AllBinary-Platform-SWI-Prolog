% Generated Code Do Not Modify

jclass('JcAndroidNumberKeyToJ2MECanvasNumberKey', 'JObject', [], [], ['androidtoJavaMicroEditionKeyMap' = null], 'org.allbinary.game.input', class).

jmethod('JcAndroidNumberKeyToJ2MECanvasNumberKey', s, jclinit, [],
    [nop,
        set(sf('JcAndroidNumberKeyToJ2MECanvasNumberKey', 'androidtoJavaMicroEditionKeyMap'), newarr([17], 0))]).

    
jmethod('JcAndroidNumberKeyToJ2MECanvasNumberKey', s, jm_init, [],
    [nop,
        set(idx(sf('JcAndroidNumberKeyToJ2MECanvasNumberKey', 'androidtoJavaMicroEditionKeyMap'), sf('JcKeyEvent', 'KEYCODE_0')), sf('JcCanvas', 'KEY_NUM0')),
        set(idx(sf('JcAndroidNumberKeyToJ2MECanvasNumberKey', 'androidtoJavaMicroEditionKeyMap'), sf('JcKeyEvent', 'KEYCODE_1')), sf('JcCanvas', 'KEY_NUM1')),
        set(idx(sf('JcAndroidNumberKeyToJ2MECanvasNumberKey', 'androidtoJavaMicroEditionKeyMap'), sf('JcKeyEvent', 'KEYCODE_2')), sf('JcCanvas', 'KEY_NUM2')),
        set(idx(sf('JcAndroidNumberKeyToJ2MECanvasNumberKey', 'androidtoJavaMicroEditionKeyMap'), sf('JcKeyEvent', 'KEYCODE_3')), sf('JcCanvas', 'KEY_NUM3')),
        set(idx(sf('JcAndroidNumberKeyToJ2MECanvasNumberKey', 'androidtoJavaMicroEditionKeyMap'), sf('JcKeyEvent', 'KEYCODE_4')), sf('JcCanvas', 'KEY_NUM4')),
        set(idx(sf('JcAndroidNumberKeyToJ2MECanvasNumberKey', 'androidtoJavaMicroEditionKeyMap'), sf('JcKeyEvent', 'KEYCODE_5')), sf('JcCanvas', 'KEY_NUM5')),
        set(idx(sf('JcAndroidNumberKeyToJ2MECanvasNumberKey', 'androidtoJavaMicroEditionKeyMap'), sf('JcKeyEvent', 'KEYCODE_6')), sf('JcCanvas', 'KEY_NUM6')),
        set(idx(sf('JcAndroidNumberKeyToJ2MECanvasNumberKey', 'androidtoJavaMicroEditionKeyMap'), sf('JcKeyEvent', 'KEYCODE_7')), sf('JcCanvas', 'KEY_NUM7')),
        set(idx(sf('JcAndroidNumberKeyToJ2MECanvasNumberKey', 'androidtoJavaMicroEditionKeyMap'), sf('JcKeyEvent', 'KEYCODE_8')), sf('JcCanvas', 'KEY_NUM8')),
        set(idx(sf('JcAndroidNumberKeyToJ2MECanvasNumberKey', 'androidtoJavaMicroEditionKeyMap'), sf('JcKeyEvent', 'KEYCODE_9')), sf('JcCanvas', 'KEY_NUM9'))]).

    
jmethod('JcAndroidNumberKeyToJ2MECanvasNumberKey', s, jnew, [],
    [ret(alloc('JcAndroidNumberKeyToJ2MECanvasNumberKey', jinit_JcAndroidNumberKeyToJ2MECanvasNumberKey, [], false))]).

jmethod('JcAndroidNumberKeyToJ2MECanvasNumberKey', i, jinit_JcAndroidNumberKeyToJ2MECanvasNumberKey, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcAndroidNumberKeyToJ2MECanvasNumberKey', s, jm_getKey, [l_key],
    [nop,
        if(cmp(lt, l_key, alen(sf('JcAndroidNumberKeyToJ2MECanvasNumberKey', 'androidtoJavaMicroEditionKeyMap'))), [
            local(l_value, idx(sf('JcAndroidNumberKeyToJ2MECanvasNumberKey', 'androidtoJavaMicroEditionKeyMap'), l_key)),
            if(ne(l_value, 0), [
                ret(l_value)], [])], []),
        ret(l_key)]).

