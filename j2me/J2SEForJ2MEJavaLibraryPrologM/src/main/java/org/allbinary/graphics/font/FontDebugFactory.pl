% Generated Code Do Not Modify

jclass('JcFontDebugFactory', 'JObject', [], [], ['instance' = null], 'org.allbinary.graphics.font', class).

jmethod('JcFontDebugFactory', s, jclinit, [],
    [nop,
        set(sf('JcFontDebugFactory', 'instance'), new('JcFontDebugFactory', []))]).

jmethod('JcFontDebugFactory', s, jnew, [],
    [ret(alloc('JcFontDebugFactory', jinit_JcFontDebugFactory, [], false))]).

jmethod('JcFontDebugFactory', i, jinit_JcFontDebugFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcFontDebugFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcFontDebugFactory', 'instance'))]).

    
jmethod('JcFontDebugFactory', i, jm_setFont, [l_font, l_graphics],
    [nop,
        do(send(l_graphics, jm_setFont, [l_font]))]).

