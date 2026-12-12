% Generated Code Do Not Modify

jclass('JcBaseSoundsFactory', 'JObject', ['JcSoundsFactoryInterface'], [f_initialized = false], [], 'org.allbinary.media.audio', class).

jmethod('JcBaseSoundsFactory', s, jclinit, [],
    [nop]).

jmethod('JcBaseSoundsFactory', s, jnew, [],
    [ret(alloc('JcBaseSoundsFactory', jinit_JcBaseSoundsFactory, [], false))]).

jmethod('JcBaseSoundsFactory', i, jinit_JcBaseSoundsFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcBaseSoundsFactory', i, jm_init, [],
    [nop]).

    
jmethod('JcBaseSoundsFactory', i, jm_getSoundInterfaceArray, [],
    [nop,
        ret(newarr([0], null))]).

    
jmethod('JcBaseSoundsFactory', i, jm_setInitialized, [l_initialized],
    [nop,
        set(fld(this, f_initialized), l_initialized)]).

    
jmethod('JcBaseSoundsFactory', i, jm_isInitialized, [],
    [nop,
        ret(fld(this, f_initialized))]).

