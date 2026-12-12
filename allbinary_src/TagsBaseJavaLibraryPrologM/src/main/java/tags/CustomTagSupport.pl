% Generated Code Do Not Modify

jclass('JcCustomTagSupport', 'JcTagSupport', [], [f_commonStrings = null, f_tagStrings = null], [], 'tags', class).

jmethod('JcCustomTagSupport', s, jclinit, [],
    [nop,
        do(scall('JcTagSupport', jclinit, []))]).

jmethod('JcCustomTagSupport', s, jnew, [],
    [ret(alloc('JcCustomTagSupport', jinit_JcCustomTagSupport, [], false))]).

jmethod('JcCustomTagSupport', i, jinit_JcCustomTagSupport, [],
    [do(nv(this, 'JcTagSupport', jinit_JcTagSupport, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_tagStrings), scall('JcTagStrings', jm_getInstance, []))]).

