% Generated Code Do Not Modify

jclass('JcShaderUpdater', 'JObject', [], [f_commonStrings = null, f_rendererStrings = null], ['instance' = null], 'org.allbinary.graphics.opengles.shader', class).

jmethod('JcShaderUpdater', s, jclinit, [],
    [nop,
        set(sf('JcShaderUpdater', 'instance'), new('JcShaderUpdater', []))]).

jmethod('JcShaderUpdater', s, jnew, [],
    [ret(alloc('JcShaderUpdater', jinit_JcShaderUpdater, [], false))]).

jmethod('JcShaderUpdater', i, jinit_JcShaderUpdater, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_rendererStrings), scall('JcRendererStrings', jm_getInstance, []))]).

    
jmethod('JcShaderUpdater', s, jm_getInstance, [],
    [nop,
        ret(sf('JcShaderUpdater', 'instance'))]).

    
jmethod('JcShaderUpdater', i, jm_onSurfaceCreated, [l_gl, l_eglConfig],
    [nop]).

