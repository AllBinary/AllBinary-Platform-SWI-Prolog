% Generated Code Do Not Modify

jclass('JcAnimation', 'JObject', ['JcAnimationInterface', 'JcOpenGLSurfaceChangedInterface'], [f_basicSetColorUtil = null, f_basicColor = null, f_colorP = 0, f_changeBasicColorP = null, f_changeColorP = 0, f_alphaP = 0], [], 'org.allbinary.animation', class).

jmethod('JcAnimation', s, jclinit, [],
    [nop]).

    
jmethod('JcAnimation', s, jnew, [],
    [ret(alloc('JcAnimation', jinit_JcAnimation, [], false))]).

jmethod('JcAnimation', i, jinit_JcAnimation, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_basicSetColorUtil), scall('JcBasicColorSetUtil', jm_getInstance, [])),
        set(fld(this, f_basicColor), fld(scall('JcBasicColorFactory', jm_getInstance, []), f_WHITE)),
        set(fld(this, f_changeBasicColorP), fld(scall('JcBasicColorFactory', jm_getInstance, []), f_NULL_COLOR))]).

    
jmethod('JcAnimation', i, jm_setAlpha, [l_alpha],
    [nop,
        set(fld(this, f_alphaP), l_alpha)]).

    
jmethod('JcAnimation', i, jm_nextFrame, [],
    [nop]).

    
jmethod('JcAnimation', i, jm_paintXY, [l_graphics, l_x, l_y],
    [nop,
        do(send(fld(this, f_basicSetColorUtil), jm_setBasicColorP3, [l_graphics, send(this, jm_getBasicColorP, []), send(this, jm_getColor, [])]))]).

    
jmethod('JcAnimation', i, jm_paintThreedXYZ, [l_graphics, l_x, l_y, l_z],
    [nop]).

    
jmethod('JcAnimation', i, jm_isThreed, [],
    [nop,
        ret(false)]).

    
jmethod('JcAnimation', i, jm_getBasicColorP, [],
    [nop,
        ret(fld(this, f_basicColor))]).

    
jmethod('JcAnimation', i, jm_setBasicColorP, [l_basicColor],
    [nop,
        set(fld(this, f_basicColor), l_basicColor),
        set(fld(this, f_colorP), send(fld(this, f_basicColor), jm_intValue, []))]).

    
jmethod('JcAnimation', i, jm_setBackgroundBasicColorP, [l_basicColor],
    [nop]).

    
jmethod('JcAnimation', i, jm_getChangeBasicColor, [],
    [nop,
        ret(fld(this, f_changeBasicColorP))]).

    
jmethod('JcAnimation', i, jm_changeBasicColor, [l_basicColor],
    [nop,
        set(fld(this, f_changeBasicColorP), l_basicColor),
        set(fld(this, f_changeColorP), send(fld(this, f_changeBasicColorP), jm_intValue, []))]).

    
jmethod('JcAnimation', i, jm_getChangeColor, [],
    [nop,
        ret(fld(this, f_changeColorP))]).

    
jmethod('JcAnimation', i, jm_getColor, [],
    [nop,
        ret(fld(this, f_colorP))]).

    
jmethod('JcAnimation', i, jm_setScale, [l_scaleX, l_scaleY],
    [nop]).

    
jmethod('JcAnimation', i, jm_setMaxScale, [l_maxScaleX, l_maxScaleY],
    [nop]).

    
jmethod('JcAnimation', i, jm_set, [l_gl],
    [nop]).

    
jmethod('JcAnimation', i, jm_setDx, [l_dx],
    [nop]).

    
jmethod('JcAnimation', i, jm_getDx, [],
    [nop,
        ret(0)]).

    
jmethod('JcAnimation', i, jm_setDy, [l_dy],
    [nop]).

    
jmethod('JcAnimation', i, jm_getDy, [],
    [nop,
        ret(0)]).

