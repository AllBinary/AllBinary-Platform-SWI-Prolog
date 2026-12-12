% Generated Code Do Not Modify

jclass('JcGraphicsStrings', 'JObject', [], [f_ANIMATION = null, f_ANGLE = null, f_MOVEMENT_ANGLE = null, f_ROTATION = null, f_OPACITY = null, f_HTML = null, f_WIDTH = null, f_HEIGHT = null], ['instance' = null], 'org.allbinary.graphics', class).

jmethod('JcGraphicsStrings', s, jclinit, [],
    [nop,
        set(sf('JcGraphicsStrings', 'instance'), new('JcGraphicsStrings', []))]).

jmethod('JcGraphicsStrings', s, jnew, [],
    [ret(alloc('JcGraphicsStrings', jinit_JcGraphicsStrings, [], false))]).

jmethod('JcGraphicsStrings', i, jinit_JcGraphicsStrings, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_ANIMATION), "animation"),
        set(fld(this, f_ANGLE), "angle"),
        set(fld(this, f_MOVEMENT_ANGLE), "movement_angle"),
        set(fld(this, f_ROTATION), "rotation"),
        set(fld(this, f_OPACITY), "opacity"),
        set(fld(this, f_HTML), "HTML"),
        set(fld(this, f_WIDTH), "width"),
        set(fld(this, f_HEIGHT), "height")]).

    
jmethod('JcGraphicsStrings', s, jm_getInstance, [],
    [nop,
        ret(sf('JcGraphicsStrings', 'instance'))]).

