% Generated Code Do Not Modify

jclass('JcGroupFactory', 'JObject', [], [f_logUtil = null, f_NULL_GROUP_ARRAY = null, f_list = null, f_index = 0], ['instance' = null], 'org.allbinary.game.identification', class).

jmethod('JcGroupFactory', s, jclinit, [],
    [nop,
        set(sf('JcGroupFactory', 'instance'), new('JcGroupFactory', []))]).

jmethod('JcGroupFactory', s, jnew, [],
    [ret(alloc('JcGroupFactory', jinit_JcGroupFactory, [], false))]).

jmethod('JcGroupFactory', i, jinit_JcGroupFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_NULL_GROUP_ARRAY), newarr([0], null)),
        set(fld(this, f_list), new('JcBasicArrayListD', [])),
        set(fld(this, f_index), 0)]).

    
jmethod('JcGroupFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcGroupFactory', 'instance'))]).

    
jmethod('JcGroupFactory', i, jm_getNextGroup, [],
    [nop,
        local(l_group, idx(fld(fld(this, f_list), f_objectArray), fld(this, f_index))),
        do(pre(fld(this, f_index), i, 1)),
        ret(l_group)]).

    
jmethod('JcGroupFactory', i, jm_getNextGroupByName, [l_name],
    [nop,
        local(l_group, send(this, jm_getNextGroup, [])),
        do(send(l_group, jm_setName, [l_name])),
        ret(l_group)]).

    
jmethod('JcGroupFactory', i, jm_init, [l_groups, l_nameArray],
    [nop,
        local(l_stringMaker, new('JcStringMaker', [])),
        local(l_stringUtil, scall('JcStringUtil', jm_getInstance, [])),
        local(l_TEAM, "Team "),
        do(send(fld(this, f_list), jm_clear, [])),
        set(fld(this, f_index), 0),
        local(l_size, send(fld(this, f_list), jm_size, [])),
        local(l_name, null),
        while(cmp(lt, l_size, conv(i, l_groups)), [
            set(l_name, fld(l_stringUtil, f_EMPTY_STRING)),
            if(cmp(lt, l_size, alen(l_nameArray)), [
                set(l_name, idx(l_nameArray, l_size))], [
                do(send(l_stringMaker, jm_delete, [0, send(l_stringMaker, jm_length, [])])),
                set(l_name, send(send(send(l_stringMaker, jm_append, [l_TEAM]), jm_appendint, [l_size]), jm_toString, []))]),
            do(send(fld(this, f_list), jm_add, [new('JcGroup', [l_name, conv(s, bin(i, add, l_size, 3))])])),
            do(pre(l_size, i, 1))])]).

