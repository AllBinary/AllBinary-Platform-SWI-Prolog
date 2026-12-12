% Generated Code Do Not Modify

jclass('JcViewPosition', 'JcViewPositionBase', [], [f_allbinaryLayer = null], [], 'org.allbinary.view', class).

jmethod('JcViewPosition', s, jclinit, [],
    [nop,
        do(scall('JcViewPositionBase', jclinit, []))]).

    
jmethod('JcViewPosition', s, jm_getInstanceD, [],
    [nop,
        ret(new('JcViewPosition', [0, 0, 0]))]).

    
jmethod('JcViewPosition', s, jnew, [l_x, l_y, l_z],
    [ret(alloc('JcViewPosition', jinit_JcViewPosition, [l_x, l_y, l_z], false))]).

jmethod('JcViewPosition', i, jinit_JcViewPosition, [l_x, l_y, l_z],
    [nop,
        do(nv(this, 'JcViewPositionBase', jinit_JcViewPositionBase, [l_x, l_y, l_z])),
        set(fld(this, f_allbinaryLayer), sf('JcAllBinaryLayer', 'NULL_ALLBINARY_LAYER'))]).

    
jmethod('JcViewPosition', i, jm_getX, [],
    [nop,
        ret(send(fld(this, f_allbinaryLayer), jm_getXP, []))]).

    
jmethod('JcViewPosition', i, jm_getY, [],
    [nop,
        ret(send(fld(this, f_allbinaryLayer), jm_getYP, []))]).

    
jmethod('JcViewPosition', i, jm_getZ, [],
    [nop,
        ret(send(fld(this, f_allbinaryLayer), jm_getZP, []))]).

    
jmethod('JcViewPosition', i, jm_getX2, [],
    [nop,
        ret(bin(i, add, send(this, jm_getX, []), send(fld(this, f_allbinaryLayer), jm_getWidth, [])))]).

    
jmethod('JcViewPosition', i, jm_getY2, [],
    [nop,
        ret(bin(i, add, send(this, jm_getY, []), send(fld(this, f_allbinaryLayer), jm_getHeight, [])))]).

    
jmethod('JcViewPosition', i, jm_getZ2, [],
    [nop,
        ret(conv(i, bin(l, add, conv(l, send(this, jm_getZ, [])), send(fld(this, f_allbinaryLayer), jm_getDepth, []))))]).

    
jmethod('JcViewPosition', i, jm_setAllbinaryLayer, [l_allbinaryLayer],
    [nop,
        set(fld(this, f_allbinaryLayer), l_allbinaryLayer)]).

