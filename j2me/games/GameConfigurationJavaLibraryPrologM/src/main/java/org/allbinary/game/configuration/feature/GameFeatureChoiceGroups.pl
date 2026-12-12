% Generated Code Do Not Modify

jclass('JcGameFeatureChoiceGroups', 'JObject', [], [f_hashtable = null], ['gameFeatureChoiceGroupsExclusive' = null, 'gameFeatureChoiceGroupsMultiple' = null], 'org.allbinary.game.configuration.feature', class).

jmethod('JcGameFeatureChoiceGroups', s, jclinit, [],
    [nop,
        set(sf('JcGameFeatureChoiceGroups', 'gameFeatureChoiceGroupsExclusive'), new('JcGameFeatureChoiceGroups', [])),
        set(sf('JcGameFeatureChoiceGroups', 'gameFeatureChoiceGroupsMultiple'), new('JcGameFeatureChoiceGroups', []))]).

    
jmethod('JcGameFeatureChoiceGroups', s, jnew, [],
    [ret(alloc('JcGameFeatureChoiceGroups', jinit_JcGameFeatureChoiceGroups, [], false))]).

jmethod('JcGameFeatureChoiceGroups', i, jinit_JcGameFeatureChoiceGroups, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_hashtable), send(scall('JcStdUtil', jm_getInstance, []), jm_createHashtable, []))]).

    
jmethod('JcGameFeatureChoiceGroups', s, jm_getExclusiveInstance, [],
    [nop,
        ret(sf('JcGameFeatureChoiceGroups', 'gameFeatureChoiceGroupsExclusive'))]).

    
jmethod('JcGameFeatureChoiceGroups', s, jm_getMultipleInstance, [],
    [nop,
        ret(sf('JcGameFeatureChoiceGroups', 'gameFeatureChoiceGroupsMultiple'))]).

    
jmethod('JcGameFeatureChoiceGroups', i, jm_get, [],
    [nop,
        ret(fld(this, f_hashtable))]).

    
jmethod('JcGameFeatureChoiceGroups', i, jm_add, [l_name, l_list],
    [nop,
        do(send(fld(this, f_hashtable), jm_put, [l_name, l_list]))]).

