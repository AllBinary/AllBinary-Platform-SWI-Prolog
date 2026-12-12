% Generated Code Do Not Modify

jclass('JcGameInitializedEvent', 'JcAllBinaryEventObject', [], [f_resourceLoadingLevel = null, f_level = 0], [], 'org.allbinary.game.configuration.event', class).

jmethod('JcGameInitializedEvent', s, jclinit, [],
    [nop,
        do(scall('JcAllBinaryEventObject', jclinit, []))]).

    
jmethod('JcGameInitializedEvent', s, jnew, [l_anyType],
    [ret(alloc('JcGameInitializedEvent', jinit_JcGameInitializedEvent, [l_anyType], false))]).

jmethod('JcGameInitializedEvent', i, jinit_JcGameInitializedEvent, [l_anyType],
    [nop,
        do(nv(this, 'JcAllBinaryEventObject', jinit_JcAllBinaryEventObject, [l_anyType])),
        set(fld(this, f_resourceLoadingLevel), fld(scall('JcResourceLoadingLevelFactory', jm_getInstance, []), f_LEVEL))]).

    
jmethod('JcGameInitializedEvent', i, jm_setLevel, [l_level],
    [nop,
        set(fld(this, f_level), l_level),
        set(fld(this, f_resourceLoadingLevel), fld(scall('JcResourceLoadingLevelFactory', jm_getInstance, []), f_LEVEL))]).

    
jmethod('JcGameInitializedEvent', i, jm_getLevel, [],
    [nop,
        ret(fld(this, f_level))]).

    
jmethod('JcGameInitializedEvent', i, jm_setResourceLoadingLevel, [l_resourceLoadingLevel],
    [nop,
        set(fld(this, f_resourceLoadingLevel), l_resourceLoadingLevel),
        set(fld(this, f_level), send(fld(this, f_resourceLoadingLevel), jm_getLevel, []))]).

    
jmethod('JcGameInitializedEvent', i, jm_getResourceLoadingLevel, [],
    [nop,
        ret(fld(this, f_resourceLoadingLevel))]).

