% Generated Code Do Not Modify

jclass('JcViewPositionBase', 'JcGPoint', [], [], ['NULL_VIEW_POSITION' = null], 'org.allbinary.view', class).

jmethod('JcViewPositionBase', s, jclinit, [],
    [nop,
        do(scall('JcGPoint', jclinit, [])),
        set(sf('JcViewPositionBase', 'NULL_VIEW_POSITION'), new('JcViewPositionBase', [0, 0, 0]))]).

    
jmethod('JcViewPositionBase', s, jnew, [l_x, l_y, l_z],
    [ret(alloc('JcViewPositionBase', jinit_JcViewPositionBase, [l_x, l_y, l_z], false))]).

jmethod('JcViewPositionBase', i, jinit_JcViewPositionBase, [l_x, l_y, l_z],
    [nop,
        do(nv(this, 'JcGPoint', jinit_JcGPoint, [l_x, l_y, l_z]))]).

    
jmethod('JcViewPositionBase', i, jm_getX2, [],
    [nop,
        ret(send(this, jm_getX, []))]).

    
jmethod('JcViewPositionBase', i, jm_getY2, [],
    [nop,
        ret(send(this, jm_getY, []))]).

    
jmethod('JcViewPositionBase', i, jm_getZ2, [],
    [nop,
        ret(send(this, jm_getZ, []))]).

    
jmethod('JcViewPositionBase', i, jm_setAllbinaryLayer, [l_allbinaryLayer],
    [nop]).

