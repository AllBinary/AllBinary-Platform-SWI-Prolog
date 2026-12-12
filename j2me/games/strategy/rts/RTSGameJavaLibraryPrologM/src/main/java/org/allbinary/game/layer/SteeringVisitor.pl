% Generated Code Do Not Modify

jclass('JcSteeringVisitor', 'JcVisitor', [], [f_list = null], [], 'org.allbinary.game.layer', class).

jmethod('JcSteeringVisitor', s, jclinit, [],
    [nop,
        do(scall('JcVisitor', jclinit, []))]).

jmethod('JcSteeringVisitor', s, jnew, [],
    [ret(alloc('JcSteeringVisitor', jinit_JcSteeringVisitor, [], false))]).

jmethod('JcSteeringVisitor', i, jinit_JcSteeringVisitor, [],
    [do(nv(this, 'JcVisitor', jinit_JcVisitor, [])),
        set(fld(this, f_list), new('JcBasicArrayListD', []))]).

    
jmethod('JcSteeringVisitor', i, jm_getList, [],
    [nop,
        ret(fld(this, f_list))]).

