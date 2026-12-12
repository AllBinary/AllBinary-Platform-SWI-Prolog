% Generated Code Do Not Modify

jclass('JcOpenGLImageSpecificFactory', 'JObject', [], [f_imageFactory = null, f_updating = false], ['instance' = null], 'org.allbinary.image.opengles', class).

jmethod('JcOpenGLImageSpecificFactory', s, jclinit, [],
    [nop,
        set(sf('JcOpenGLImageSpecificFactory', 'instance'), new('JcOpenGLImageSpecificFactory', []))]).

jmethod('JcOpenGLImageSpecificFactory', s, jnew, [],
    [ret(alloc('JcOpenGLImageSpecificFactory', jinit_JcOpenGLImageSpecificFactory, [], false))]).

jmethod('JcOpenGLImageSpecificFactory', i, jinit_JcOpenGLImageSpecificFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_imageFactory), sf('JcOpenGLImageFactory', 'NULL_OPENGL_IMAGE_FACTORY')),
        set(fld(this, f_updating), false)]).

    
jmethod('JcOpenGLImageSpecificFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcOpenGLImageSpecificFactory', 'instance'))]).

    
jmethod('JcOpenGLImageSpecificFactory', i, jm_setImageFactory, [l_imageFactory],
    [nop,
        set(fld(this, f_imageFactory), l_imageFactory),
        do(scall('JcPreLogUtil', jm_put, [send(send(send(new('JcStringMaker', []), jm_append, ["Selected Image Factory: "]), jm_append, [send(scall('JcStringUtil', jm_getInstance, []), jm_toString, [fld(this, f_imageFactory)])]), jm_toString, []), this, "setImageFactory"]))]).

    
jmethod('JcOpenGLImageSpecificFactory', i, jm_getImageFactory, [],
    [nop,
        ret(fld(this, f_imageFactory))]).

