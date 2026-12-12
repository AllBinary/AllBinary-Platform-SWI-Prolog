% Generated Code Do Not Modify

jclass('JcOpenGLImageSpecificFactory', 'JObject', [], [f_updating = false], ['instance' = null], 'org.allbinary.image.opengles', class).

jmethod('JcOpenGLImageSpecificFactory', s, jclinit, [],
    [nop,
        set(sf('JcOpenGLImageSpecificFactory', 'instance'), new('JcOpenGLImageSpecificFactory', []))]).

jmethod('JcOpenGLImageSpecificFactory', s, jnew, [],
    [ret(alloc('JcOpenGLImageSpecificFactory', jinit_JcOpenGLImageSpecificFactory, [], false))]).

jmethod('JcOpenGLImageSpecificFactory', i, jinit_JcOpenGLImageSpecificFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_updating), false)]).

    
jmethod('JcOpenGLImageSpecificFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcOpenGLImageSpecificFactory', 'instance'))]).

