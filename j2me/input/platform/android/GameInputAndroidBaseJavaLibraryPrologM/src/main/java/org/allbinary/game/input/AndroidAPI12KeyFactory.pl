% Generated Code Do Not Modify

jclass('JcAndroidAPI12KeyFactory', 'JcAndroidAPI9KeyFactory', [], [], ['instance12' = null], 'org.allbinary.game.input', class).

jmethod('JcAndroidAPI12KeyFactory', s, jclinit, [],
    [nop,
        do(scall('JcAndroidAPI9KeyFactory', jclinit, [])),
        set(sf('JcAndroidAPI12KeyFactory', 'instance12'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT))]).

    
jmethod('JcAndroidAPI12KeyFactory', s, jm_getAPI12Instance, [],
    [nop,
        if(eq(sf('JcAndroidAPI12KeyFactory', 'instance12'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT)), [
            set(sf('JcAndroidAPI12KeyFactory', 'instance12'), new('JcAndroidAPI12KeyFactory', []))], []),
        ret(sf('JcAndroidAPI12KeyFactory', 'instance12'))]).

    
jmethod('JcAndroidAPI12KeyFactory', s, jnew, [],
    [ret(alloc('JcAndroidAPI12KeyFactory', jinit_JcAndroidAPI12KeyFactory, [], false))]).

jmethod('JcAndroidAPI12KeyFactory', i, jinit_JcAndroidAPI12KeyFactory, [],
    [nop,
        do(nv(this, 'JcAndroidAPI9KeyFactory', jinit_JcAndroidAPI9KeyFactory, [])),
        set(fld(this, f_KEYCODE_BUTTON_1), new('JcAndroidGameKey', [sf('JcKeyEvent', 'KEYCODE_BUTTON_1'), "BUTTON 1"])),
        set(fld(this, f_KEYCODE_BUTTON_10), new('JcAndroidGameKey', [sf('JcKeyEvent', 'KEYCODE_BUTTON_10'), "BUTTON 10"])),
        set(fld(this, f_KEYCODE_BUTTON_11), new('JcAndroidGameKey', [sf('JcKeyEvent', 'KEYCODE_BUTTON_11'), "BUTTON 11"])),
        set(fld(this, f_KEYCODE_BUTTON_12), new('JcAndroidGameKey', [sf('JcKeyEvent', 'KEYCODE_BUTTON_12'), "BUTTON 12"])),
        set(fld(this, f_KEYCODE_BUTTON_13), new('JcAndroidGameKey', [sf('JcKeyEvent', 'KEYCODE_BUTTON_13'), "BUTTON 13"])),
        set(fld(this, f_KEYCODE_BUTTON_14), new('JcAndroidGameKey', [sf('JcKeyEvent', 'KEYCODE_BUTTON_14'), "BUTTON 14"])),
        set(fld(this, f_KEYCODE_BUTTON_15), new('JcAndroidGameKey', [sf('JcKeyEvent', 'KEYCODE_BUTTON_15'), "BUTTON 15"])),
        set(fld(this, f_KEYCODE_BUTTON_16), new('JcAndroidGameKey', [sf('JcKeyEvent', 'KEYCODE_BUTTON_16'), "BUTTON 16"])),
        set(fld(this, f_KEYCODE_BUTTON_2), new('JcAndroidGameKey', [sf('JcKeyEvent', 'KEYCODE_BUTTON_2'), "BUTTON 2"])),
        set(fld(this, f_KEYCODE_BUTTON_3), new('JcAndroidGameKey', [sf('JcKeyEvent', 'KEYCODE_BUTTON_3'), "BUTTON 3"])),
        set(fld(this, f_KEYCODE_BUTTON_4), new('JcAndroidGameKey', [sf('JcKeyEvent', 'KEYCODE_BUTTON_4'), "BUTTON 4"])),
        set(fld(this, f_KEYCODE_BUTTON_5), new('JcAndroidGameKey', [sf('JcKeyEvent', 'KEYCODE_BUTTON_5'), "BUTTON 5"])),
        set(fld(this, f_KEYCODE_BUTTON_6), new('JcAndroidGameKey', [sf('JcKeyEvent', 'KEYCODE_BUTTON_6'), "BUTTON 6"])),
        set(fld(this, f_KEYCODE_BUTTON_7), new('JcAndroidGameKey', [sf('JcKeyEvent', 'KEYCODE_BUTTON_7'), "BUTTON 7"])),
        set(fld(this, f_KEYCODE_BUTTON_8), new('JcAndroidGameKey', [sf('JcKeyEvent', 'KEYCODE_BUTTON_8'), "BUTTON 8"])),
        set(fld(this, f_KEYCODE_BUTTON_9), new('JcAndroidGameKey', [sf('JcKeyEvent', 'KEYCODE_BUTTON_9'), "BUTTON 9"]))]).

