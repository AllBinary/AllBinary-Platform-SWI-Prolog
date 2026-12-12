% Generated Code Do Not Modify

jclass('JcShapeTypeFactory', 'JObject', [], [f_KEY_LINE = null, f_KEY_CIRCLE = null, f_KEY_RECTANGLE = null, f_KEY_RECT = null, f_LINE = null, f_CIRCLE = null, f_RECTANGLE = null], ['instance' = null], 'org.allbinary.animation', class).

jmethod('JcShapeTypeFactory', s, jclinit, [],
    [nop,
        set(sf('JcShapeTypeFactory', 'instance'), new('JcShapeTypeFactory', []))]).

    
jmethod('JcShapeTypeFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcShapeTypeFactory', 'instance'))]).

    
jmethod('JcShapeTypeFactory', s, jnew, [],
    [ret(alloc('JcShapeTypeFactory', jinit_JcShapeTypeFactory, [], false))]).

jmethod('JcShapeTypeFactory', i, jinit_JcShapeTypeFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_KEY_LINE), "line"),
        set(fld(this, f_KEY_CIRCLE), "circle"),
        set(fld(this, f_KEY_RECTANGLE), "rectangle"),
        set(fld(this, f_KEY_RECT), "rect"),
        set(fld(this, f_LINE), new('JcShapeType', [fld(this, f_KEY_LINE)])),
        set(fld(this, f_CIRCLE), new('JcShapeType', [fld(this, f_KEY_CIRCLE)])),
        set(fld(this, f_RECTANGLE), new('JcShapeType', [fld(this, f_KEY_RECTANGLE)]))]).

