% Generated Code Do Not Modify

jclass('JcPositionStrings', 'JObject', [], [f_X = null, f_Y = null, f_X_LABEL = null, f_Y_LABEL = null, f_Z_LABEL = null, f_DX_LABEL = null, f_DY_LABEL = null, f_DZ_LABEL = null], ['instance' = null], 'org.allbinary.math', class).

jmethod('JcPositionStrings', s, jclinit, [],
    [nop,
        set(sf('JcPositionStrings', 'instance'), new('JcPositionStrings', []))]).

jmethod('JcPositionStrings', s, jnew, [],
    [ret(alloc('JcPositionStrings', jinit_JcPositionStrings, [], false))]).

jmethod('JcPositionStrings', i, jinit_JcPositionStrings, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_X), "x"),
        set(fld(this, f_Y), "y"),
        set(fld(this, f_X_LABEL), "x: "),
        set(fld(this, f_Y_LABEL), "y: "),
        set(fld(this, f_Z_LABEL), "z: "),
        set(fld(this, f_DX_LABEL), "dx: "),
        set(fld(this, f_DY_LABEL), "dy: "),
        set(fld(this, f_DZ_LABEL), "dz: ")]).

    
jmethod('JcPositionStrings', s, jm_getInstance, [],
    [nop,
        ret(sf('JcPositionStrings', 'instance'))]).

