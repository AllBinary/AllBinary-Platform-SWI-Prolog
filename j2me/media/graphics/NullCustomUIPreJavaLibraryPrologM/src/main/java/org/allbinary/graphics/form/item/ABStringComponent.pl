% Generated Code Do Not Modify

jclass('JcABStringComponent', 'JObject', [], [], ['NULL_STRING_COMPONENT' = null], 'org.allbinary.graphics.form.item', class).

jmethod('JcABStringComponent', s, jclinit, [],
    [nop,
        set(sf('JcABStringComponent', 'NULL_STRING_COMPONENT'), new('JcABStringComponent', [fld(scall('JcBasicColorFactory', jm_getInstance, []), f_BLACK), fld(scall('JcBasicColorFactory', jm_getInstance, []), f_WHITE)]))]).

    
jmethod('JcABStringComponent', i, jm_getBackgroundBasicColor, [],
    [nop,
        ret(fld(scall('JcBasicColorFactory', jm_getInstance, []), f_WHITE))]).

    
jmethod('JcABStringComponent', s, jnew, [l_backgroundBasicColor, l_foregroundBasicColor],
    [ret(alloc('JcABStringComponent', jinit_JcABStringComponent, [l_backgroundBasicColor, l_foregroundBasicColor], false))]).

jmethod('JcABStringComponent', i, jinit_JcABStringComponent, [l_backgroundBasicColor, l_foregroundBasicColor],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcABStringComponent', i, jm_getForegroundBasicColor, [],
    [nop,
        ret(fld(scall('JcBasicColorFactory', jm_getInstance, []), f_WHITE))]).

    
jmethod('JcABStringComponent', i, jm_setForegroundBasicColor, [l_foregroundBasicColor],
    [nop]).

