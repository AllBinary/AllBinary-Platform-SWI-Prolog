% Generated Code Do Not Modify

jclass('JcGroupCommonFactory', 'JObject', [], [f_ID = null, f_GROUP_NAME_LABEL = null, f_ID_LABEL = null, f_ADDING_LABEL = null, f_TO_LABEL = null], ['instance' = null], 'org.allbinary.game.identification', class).

jmethod('JcGroupCommonFactory', s, jclinit, [],
    [nop,
        set(sf('JcGroupCommonFactory', 'instance'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT))]).

jmethod('JcGroupCommonFactory', s, jnew, [],
    [ret(alloc('JcGroupCommonFactory', jinit_JcGroupCommonFactory, [], false))]).

jmethod('JcGroupCommonFactory', i, jinit_JcGroupCommonFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_ID), send(scall('JcSmallIntegerSingletonFactory', jm_getInstance, []), jm_getAt, [10])),
        set(fld(this, f_GROUP_NAME_LABEL), "Group Name: "),
        set(fld(this, f_ID_LABEL), " Id: "),
        set(fld(this, f_ADDING_LABEL), "Adding: "),
        set(fld(this, f_TO_LABEL), " to: ")]).

    
jmethod('JcGroupCommonFactory', s, jm_getInstance, [],
    [nop,
        if(eq(sf('JcGroupCommonFactory', 'instance'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT)), [
            set(sf('JcGroupCommonFactory', 'instance'), new('JcGroupCommonFactory', []))], []),
        ret(sf('JcGroupCommonFactory', 'instance'))]).

