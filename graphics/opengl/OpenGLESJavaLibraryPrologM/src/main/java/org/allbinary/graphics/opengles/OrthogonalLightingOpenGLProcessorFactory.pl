% Generated Code Do Not Modify

jclass('JcOrthogonalLightingOpenGLProcessorFactory', 'JObject', [], [f_sceneLightingOrthogonalModeOpenGLProcessor = null, f_sceneLightsOrthogonalModeOpenGLProcessor = null], ['instance' = null], 'org.allbinary.graphics.opengles', class).

jmethod('JcOrthogonalLightingOpenGLProcessorFactory', s, jclinit, [],
    [nop,
        set(sf('JcOrthogonalLightingOpenGLProcessorFactory', 'instance'), new('JcOrthogonalLightingOpenGLProcessorFactory', []))]).

jmethod('JcOrthogonalLightingOpenGLProcessorFactory', s, jnew, [],
    [ret(alloc('JcOrthogonalLightingOpenGLProcessorFactory', jinit_JcOrthogonalLightingOpenGLProcessorFactory, [], false))]).

jmethod('JcOrthogonalLightingOpenGLProcessorFactory', i, jinit_JcOrthogonalLightingOpenGLProcessorFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_sceneLightingOrthogonalModeOpenGLProcessor), scall('JcNullOpenGLProcessorFactory', jm_getInstance, [])),
        set(fld(this, f_sceneLightsOrthogonalModeOpenGLProcessor), scall('JcNullOpenGLProcessorFactory', jm_getInstance, []))]).

    
jmethod('JcOrthogonalLightingOpenGLProcessorFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcOrthogonalLightingOpenGLProcessorFactory', 'instance'))]).

