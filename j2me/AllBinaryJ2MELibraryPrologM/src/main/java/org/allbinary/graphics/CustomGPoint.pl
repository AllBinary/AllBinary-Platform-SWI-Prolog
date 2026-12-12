% Generated Code Do Not Modify

jclass('JcCustomGPoint', 'JcGPoint', [], [f_cx = 0, f_cy = 0, f_cz = 0], ['NULL_CUSTOM_POINT' = null], 'org.allbinary.graphics', class).

jmethod('JcCustomGPoint', s, jclinit, [],
    [nop,
        do(scall('JcGPoint', jclinit, [])),
        set(sf('JcCustomGPoint', 'NULL_CUSTOM_POINT'), new('JcCustomGPoint', [0, 0, 0]))]).

    
jmethod('JcCustomGPoint', s, jm_getInstance, [l_point],
    [nop,
        ret(new('JcCustomGPoint', [send(l_point, jm_getX, []), send(l_point, jm_getY, []), send(l_point, jm_getZ, [])]))]).

    
jmethod('JcCustomGPoint', s, jm_getInstance3, [l_x, l_y],
    [nop,
        ret(new('JcCustomGPoint', [l_x, l_y, 3]))]).

    
jmethod('JcCustomGPoint', s, jnew, [l_x, l_y, l_z],
    [ret(alloc('JcCustomGPoint', jinit_JcCustomGPoint, [l_x, l_y, l_z], false))]).

jmethod('JcCustomGPoint', i, jinit_JcCustomGPoint, [l_x, l_y, l_z],
    [nop,
        do(nv(this, 'JcGPoint', jinit_JcGPoint, [l_x, l_y, l_z]))]).

    
jmethod('JcCustomGPoint', i, jm_setX, [l_x],
    [nop,
        set(fld(this, f_cx), l_x)]).

    
jmethod('JcCustomGPoint', i, jm_getX, [],
    [nop,
        ret(fld(this, f_cx))]).

    
jmethod('JcCustomGPoint', i, jm_setY, [l_y],
    [nop,
        set(fld(this, f_cy), l_y)]).

    
jmethod('JcCustomGPoint', i, jm_getY, [],
    [nop,
        ret(fld(this, f_cy))]).

    
jmethod('JcCustomGPoint', i, jm_setZ, [l_z],
    [nop,
        set(fld(this, f_cz), l_z)]).

    
jmethod('JcCustomGPoint', i, jm_getZ, [],
    [nop,
        ret(fld(this, f_cz))]).

