% Generated Code Do Not Modify

jclass('JcStaticViewPosition', 'JcViewPosition', [], [], [], 'org.allbinary.view', class).

jmethod('JcStaticViewPosition', s, jclinit, [],
    [nop,
        do(scall('JcViewPosition', jclinit, []))]).

    
jmethod('JcStaticViewPosition', s, jnew, [l_x, l_y, l_z],
    [ret(alloc('JcStaticViewPosition', jinit_JcStaticViewPosition, [l_x, l_y, l_z], false))]).

jmethod('JcStaticViewPosition', i, jinit_JcStaticViewPosition, [l_x, l_y, l_z],
    [nop,
        do(nv(this, 'JcViewPosition', jinit_JcViewPosition, [l_x, l_y, l_z]))]).

    
jmethod('JcStaticViewPosition', i, jm_getX, [],
    [nop,
        ret(send(this, jm_getRawX, []))]).

    
jmethod('JcStaticViewPosition', i, jm_getY, [],
    [nop,
        ret(send(this, jm_getRawY, []))]).

    
jmethod('JcStaticViewPosition', i, jm_getZ, [],
    [nop,
        ret(send(this, jm_getRawZ, []))]).

