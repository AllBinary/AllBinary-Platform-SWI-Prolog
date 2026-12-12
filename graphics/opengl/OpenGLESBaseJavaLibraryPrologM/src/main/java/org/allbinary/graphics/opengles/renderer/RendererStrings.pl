% Generated Code Do Not Modify

jclass('JcRendererStrings', 'JObject', [], [f_ON_SURFACE_CREATED = null, f_ON_SURFACE_CHANGED = null, f_ON_DRAW_FRAME = null, f_ON_DRAW_FRAME_THREED = null, f_ON_DRAW_FRAME_2D = null], ['instance' = null], 'org.allbinary.graphics.opengles.renderer', class).

jmethod('JcRendererStrings', s, jclinit, [],
    [nop,
        set(sf('JcRendererStrings', 'instance'), new('JcRendererStrings', []))]).

jmethod('JcRendererStrings', s, jnew, [],
    [ret(alloc('JcRendererStrings', jinit_JcRendererStrings, [], false))]).

jmethod('JcRendererStrings', i, jinit_JcRendererStrings, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_ON_SURFACE_CREATED), "onSurfaceCreated"),
        set(fld(this, f_ON_SURFACE_CHANGED), "onSurfaceChanged"),
        set(fld(this, f_ON_DRAW_FRAME), "onDrawFrame"),
        set(fld(this, f_ON_DRAW_FRAME_THREED), "onDrawFrameThreed"),
        set(fld(this, f_ON_DRAW_FRAME_2D), "onDrawFrame2d")]).

    
jmethod('JcRendererStrings', s, jm_getInstance, [],
    [nop,
        ret(sf('JcRendererStrings', 'instance'))]).

