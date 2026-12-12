% Generated Code Do Not Modify

jclass('JcRendererStateFactory', 'JObject', [], [f_loaded = false, f_surfaceChanged = false], ['instance' = null], 'org.allbinary.graphics', class).

jmethod('JcRendererStateFactory', s, jclinit, [],
    [nop,
        set(sf('JcRendererStateFactory', 'instance'), new('JcRendererStateFactory', []))]).

jmethod('JcRendererStateFactory', s, jnew, [],
    [ret(alloc('JcRendererStateFactory', jinit_JcRendererStateFactory, [], false))]).

jmethod('JcRendererStateFactory', i, jinit_JcRendererStateFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_loaded), false),
        set(fld(this, f_surfaceChanged), false)]).

    
jmethod('JcRendererStateFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcRendererStateFactory', 'instance'))]).

    
jmethod('JcRendererStateFactory', i, jm_setLoaded, [l_loaded],
    [nop,
        set(fld(this, f_loaded), l_loaded)]).

    
jmethod('JcRendererStateFactory', i, jm_isLoaded, [],
    [nop,
        ret(fld(this, f_loaded))]).

    
jmethod('JcRendererStateFactory', i, jm_setSurfaceChanged, [l_initialized],
    [nop,
        set(fld(this, f_surfaceChanged), l_initialized)]).

    
jmethod('JcRendererStateFactory', i, jm_isSurfaceChanged, [],
    [nop,
        ret(fld(this, f_surfaceChanged))]).

