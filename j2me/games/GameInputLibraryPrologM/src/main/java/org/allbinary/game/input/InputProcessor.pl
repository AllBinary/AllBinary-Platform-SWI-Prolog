% Generated Code Do Not Modify

jclass('JcInputProcessor', 'JObject', [], [f_gameInputStrings = null], [], 'org.allbinary.game.input', class).

jmethod('JcInputProcessor', s, jclinit, [],
    [nop]).

jmethod('JcInputProcessor', s, jnew, [],
    [ret(alloc('JcInputProcessor', jinit_JcInputProcessor, [], false))]).

jmethod('JcInputProcessor', i, jinit_JcInputProcessor, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_gameInputStrings), scall('JcGameInputStrings', jm_getInstance, []))]).

    
jmethod('JcInputProcessor', i, jm_keyPressedByDevice, [l_keyCode, l_deviceId],
    [nop]).

    
jmethod('JcInputProcessor', i, jm_keyReleasedByDevice, [l_canvas, l_keyCode, l_deviceId],
    [nop]).

