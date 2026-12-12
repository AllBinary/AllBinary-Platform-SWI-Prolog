% Generated Code Do Not Modify

jclass('JcAndroidAPI9KeyFactory', 'JcAndroidKeyFactory', [], [], ['instance' = null], 'org.allbinary.game.input', class).

jmethod('JcAndroidAPI9KeyFactory', s, jclinit, [],
    [nop,
        do(scall('JcAndroidKeyFactory', jclinit, [])),
        set(sf('JcAndroidAPI9KeyFactory', 'instance'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT))]).

    
jmethod('JcAndroidAPI9KeyFactory', s, jm_getInstance, [],
    [nop,
        if(eq(sf('JcAndroidAPI9KeyFactory', 'instance'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT)), [
            set(sf('JcAndroidAPI9KeyFactory', 'instance'), new('JcAndroidAPI9KeyFactory', []))], []),
        ret(sf('JcAndroidAPI9KeyFactory', 'instance'))]).

    
jmethod('JcAndroidAPI9KeyFactory', s, jnew, [],
    [ret(alloc('JcAndroidAPI9KeyFactory', jinit_JcAndroidAPI9KeyFactory, [], false))]).

jmethod('JcAndroidAPI9KeyFactory', i, jinit_JcAndroidAPI9KeyFactory, [],
    [nop,
        do(nv(this, 'JcAndroidKeyFactory', jinit_JcAndroidKeyFactory, [])),
        set(fld(this, f_KEYCODE_BUTTON_L1), new('JcAndroidGameKey', [sf('JcKeyEvent', 'KEYCODE_BUTTON_L1'), "BUTTON L1"])),
        set(fld(this, f_KEYCODE_BUTTON_R1), new('JcAndroidGameKey', [sf('JcKeyEvent', 'KEYCODE_BUTTON_R1'), "BUTTON R1"])),
        set(fld(this, f_KEYCODE_BUTTON_THUMBR), new('JcAndroidGameKey', [sf('JcKeyEvent', 'KEYCODE_BUTTON_THUMBR'), "BUTTON THUMBR"])),
        set(fld(this, f_KEYCODE_BUTTON_THUMBL), new('JcAndroidGameKey', [sf('JcKeyEvent', 'KEYCODE_BUTTON_THUMBL'), "BUTTON THUMBL"])),
        set(fld(this, f_KEYCODE_BUTTON_START), new('JcAndroidGameKey', [sf('JcKeyEvent', 'KEYCODE_BUTTON_START'), "BUTTON START"])),
        set(fld(this, f_KEYCODE_BUTTON_MODE), new('JcAndroidGameKey', [sf('JcKeyEvent', 'KEYCODE_BUTTON_MODE'), "BUTTON MODE"])),
        set(fld(this, f_KEYCODE_BUTTON_B), new('JcAndroidGameKey', [sf('JcKeyEvent', 'KEYCODE_BUTTON_B'), "BUTTON B"])),
        set(fld(this, f_KEYCODE_BUTTON_A), new('JcAndroidGameKey', [sf('JcKeyEvent', 'KEYCODE_BUTTON_A'), "BUTTON A"])),
        set(fld(this, f_KEYCODE_BUTTON_X), new('JcAndroidGameKey', [sf('JcKeyEvent', 'KEYCODE_BUTTON_X'), "BUTTON X"])),
        set(fld(this, f_KEYCODE_BUTTON_Y), new('JcAndroidGameKey', [sf('JcKeyEvent', 'KEYCODE_BUTTON_Y'), "BUTTON Y"])),
        set(fld(this, f_KEYCODE_BUTTON_L2), new('JcAndroidGameKey', [sf('JcKeyEvent', 'KEYCODE_BUTTON_L2'), "BUTTON L2"])),
        set(fld(this, f_KEYCODE_BUTTON_R2), new('JcAndroidGameKey', [sf('JcKeyEvent', 'KEYCODE_BUTTON_R2'), "BUTTON R2"])),
        set(fld(this, f_KEYCODE_BUTTON_SELECT), new('JcAndroidGameKey', [sf('JcKeyEvent', 'KEYCODE_BUTTON_SELECT'), "BUTTON SELECT"])),
        set(fld(this, f_KEYCODE_BUTTON_C), new('JcAndroidGameKey', [sf('JcKeyEvent', 'KEYCODE_BUTTON_C'), "BUTTON C"])),
        set(fld(this, f_KEYCODE_BUTTON_Z), new('JcAndroidGameKey', [sf('JcKeyEvent', 'KEYCODE_BUTTON_Z'), "BUTTON Z"]))]).

