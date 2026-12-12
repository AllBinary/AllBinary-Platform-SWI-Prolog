% Generated Code Do Not Modify

jclass('JcOpenGLESImageProperties', 'JObject', [], [f_textureID = 0, f_scaleX = 0.0, f_scaleY = 0.0, f_scaleX2 = 0.0, f_scaleY2 = 0.0, f_angle = 0, f_redf = 0.0, f_greenf = 0.0, f_bluef = 0.0, f_alphaf = 0.0], [], 'org.allbinary.image.opengles', class).

jmethod('JcOpenGLESImageProperties', s, jclinit, [],
    [nop]).

jmethod('JcOpenGLESImageProperties', s, jnew, [],
    [ret(alloc('JcOpenGLESImageProperties', jinit_JcOpenGLESImageProperties, [], false))]).

jmethod('JcOpenGLESImageProperties', i, jinit_JcOpenGLESImageProperties, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_textureID), neg(i, 1)),
        set(fld(this, f_scaleX), 1.0),
        set(fld(this, f_scaleY), 1.0),
        set(fld(this, f_scaleX2), 1.0),
        set(fld(this, f_scaleY2), 1.0),
        set(fld(this, f_redf), 1.0),
        set(fld(this, f_greenf), 1.0),
        set(fld(this, f_bluef), 1.0),
        set(fld(this, f_alphaf), 1.0)]).

