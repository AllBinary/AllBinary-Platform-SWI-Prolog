% Generated Code Do Not Modify

jclass('JcBasicGroupFactory', 'JObject', [], [f_NAME = null, f_NO_SUCH_GROUP = null, f_GOOD = null, f_ENEMY = null, f_ENEMY_ON_LEVEL = null, f_NONE = null, f_GOOD_ARRAY = null, f_ENEMY_ARRAY = null, f_ENEMY_ON_LEVEL_ARRAY = null, f_NONE_ARRAY = null], ['instance' = null], 'org.allbinary.game.identification', class).

jmethod('JcBasicGroupFactory', s, jclinit, [],
    [nop,
        set(sf('JcBasicGroupFactory', 'instance'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT))]).

jmethod('JcBasicGroupFactory', s, jnew, [],
    [ret(alloc('JcBasicGroupFactory', jinit_JcBasicGroupFactory, [], false))]).

jmethod('JcBasicGroupFactory', i, jinit_JcBasicGroupFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_NAME), "GROUP_NAME"),
        set(fld(this, f_NO_SUCH_GROUP), "No Such Group: "),
        set(fld(this, f_GOOD), new('JcGroup', ["Good Guys", conv(s, 0)])),
        set(fld(this, f_ENEMY), new('JcGroup', ["Bad Guys", conv(s, 1)])),
        set(fld(this, f_ENEMY_ON_LEVEL), new('JcGroup', ["Bad Guys on Level", conv(s, 2)])),
        set(fld(this, f_NONE), new('JcGroup', ["Not On A Team", conv(s, 3)])),
        set(fld(this, f_GOOD_ARRAY), arr([fld(this, f_GOOD)])),
        set(fld(this, f_ENEMY_ARRAY), arr([fld(this, f_ENEMY)])),
        set(fld(this, f_ENEMY_ON_LEVEL_ARRAY), arr([fld(this, f_ENEMY), fld(this, f_ENEMY_ON_LEVEL)])),
        set(fld(this, f_NONE_ARRAY), arr([fld(this, f_NONE)]))]).

    
jmethod('JcBasicGroupFactory', s, jm_getInstance, [],
    [nop,
        if(eq(sf('JcBasicGroupFactory', 'instance'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT)), [
            set(sf('JcBasicGroupFactory', 'instance'), new('JcBasicGroupFactory', []))], []),
        ret(sf('JcBasicGroupFactory', 'instance'))]).

