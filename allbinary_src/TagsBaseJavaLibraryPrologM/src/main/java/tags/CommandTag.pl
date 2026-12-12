% Generated Code Do Not Modify

jclass('JcCommandTag', 'JcCustomTagSupport', [], [f_tagStrings_CommandTag = null, f_command = null], [], 'tags', class).

jmethod('JcCommandTag', s, jclinit, [],
    [nop,
        do(scall('JcCustomTagSupport', jclinit, []))]).

    
jmethod('JcCommandTag', s, jnew, [],
    [ret(alloc('JcCommandTag', jinit_JcCommandTag, [], false))]).

jmethod('JcCommandTag', i, jinit_JcCommandTag, [],
    [nop,
        do(nv(this, 'JcCustomTagSupport', jinit_JcCustomTagSupport, [])),
        set(fld(this, f_tagStrings_CommandTag), scall('JcTagStrings', jm_getInstance, []))]).

    
jmethod('JcCommandTag', i, jm_setCommand, [l_command],
    [nop,
        set(fld(this, f_command), l_command)]).

    
jmethod('JcCommandTag', i, jm_getCommand, [],
    [nop,
        ret(fld(this, f_command))]).

