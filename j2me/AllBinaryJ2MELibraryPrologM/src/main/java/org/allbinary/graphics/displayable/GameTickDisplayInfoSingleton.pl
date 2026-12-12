% Generated Code Do Not Modify

jclass('JcGameTickDisplayInfoSingleton', 'JObject', [], [f_displayInfoSingleton = null, f_lastWidth = 0, f_lastHeight = 0, f_lastHalfWidth = 0, f_lastHalfHeight = 0], ['instance' = null], 'org.allbinary.graphics.displayable', class).

jmethod('JcGameTickDisplayInfoSingleton', s, jclinit, [],
    [nop,
        set(sf('JcGameTickDisplayInfoSingleton', 'instance'), new('JcGameTickDisplayInfoSingleton', []))]).

jmethod('JcGameTickDisplayInfoSingleton', s, jnew, [],
    [ret(alloc('JcGameTickDisplayInfoSingleton', jinit_JcGameTickDisplayInfoSingleton, [], false))]).

jmethod('JcGameTickDisplayInfoSingleton', i, jinit_JcGameTickDisplayInfoSingleton, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_displayInfoSingleton), scall('JcDisplayInfoSingleton', jm_getInstance, [])),
        set(fld(this, f_lastWidth), send(fld(this, f_displayInfoSingleton), jm_getLastWidth, [])),
        set(fld(this, f_lastHeight), send(fld(this, f_displayInfoSingleton), jm_getLastHeight, [])),
        set(fld(this, f_lastHalfWidth), send(fld(this, f_displayInfoSingleton), jm_getLastHalfWidth, [])),
        set(fld(this, f_lastHalfHeight), send(fld(this, f_displayInfoSingleton), jm_getLastHalfHeight, []))]).

    
jmethod('JcGameTickDisplayInfoSingleton', s, jm_getInstance, [],
    [nop,
        ret(sf('JcGameTickDisplayInfoSingleton', 'instance'))]).

    
jmethod('JcGameTickDisplayInfoSingleton', i, jm_update, [],
    [nop,
        set(fld(this, f_lastWidth), send(fld(this, f_displayInfoSingleton), jm_getLastWidth, [])),
        set(fld(this, f_lastHeight), send(fld(this, f_displayInfoSingleton), jm_getLastHeight, [])),
        set(fld(this, f_lastHalfWidth), send(fld(this, f_displayInfoSingleton), jm_getLastHalfWidth, [])),
        set(fld(this, f_lastHalfHeight), send(fld(this, f_displayInfoSingleton), jm_getLastHalfHeight, []))]).

    
jmethod('JcGameTickDisplayInfoSingleton', i, jm_getLastWidth, [],
    [nop,
        ret(fld(this, f_lastWidth))]).

    
jmethod('JcGameTickDisplayInfoSingleton', i, jm_getLastHeight, [],
    [nop,
        ret(fld(this, f_lastHeight))]).

    
jmethod('JcGameTickDisplayInfoSingleton', i, jm_getLastHalfWidth, [],
    [nop,
        ret(fld(this, f_lastHalfWidth))]).

    
jmethod('JcGameTickDisplayInfoSingleton', i, jm_getLastHalfHeight, [],
    [nop,
        ret(fld(this, f_lastHalfHeight))]).

