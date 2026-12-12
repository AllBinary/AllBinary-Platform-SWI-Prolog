% Generated Code Do Not Modify

jclass('JcMyFontProcessor', 'JObject', [], [], ['instance' = null], 'org.allbinary.graphics.font', class).

jmethod('JcMyFontProcessor', s, jclinit, [],
    [nop,
        set(sf('JcMyFontProcessor', 'instance'), new('JcMyFontProcessor', []))]).

jmethod('JcMyFontProcessor', s, jnew, [],
    [ret(alloc('JcMyFontProcessor', jinit_JcMyFontProcessor, [], false))]).

jmethod('JcMyFontProcessor', i, jinit_JcMyFontProcessor, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcMyFontProcessor', s, jm_defaultCharWidth, [l_font],
    [nop,
        ret(sendh(l_font, jm_charWidth, [67], ['C']))]).

    
jmethod('JcMyFontProcessor', s, jm_defaultStringWidth, [l_font, l_size],
    [nop,
        ret(bin(i, mul, scall('JcMyFontProcessor', jm_defaultCharWidth, [l_font]), l_size))]).

    
jmethod('JcMyFontProcessor', s, jm_getInstance, [],
    [nop,
        ret(sf('JcMyFontProcessor', 'instance'))]).

    
jmethod('JcMyFontProcessor', i, jm_process, [l_graphics],
    [nop]).

