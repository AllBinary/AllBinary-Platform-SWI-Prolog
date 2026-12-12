% Generated Code Do Not Modify

jclass('JcInGameFeatureChoiceGroups', 'JObject', [], [f_hashtable = null], ['gameFeatureChoiceGroupsExclusive' = null, 'gameFeatureChoiceGroupsMultiple' = null], 'org.allbinary.game.configuration.feature', class).

jmethod('JcInGameFeatureChoiceGroups', s, jclinit, [],
    [nop,
        set(sf('JcInGameFeatureChoiceGroups', 'gameFeatureChoiceGroupsExclusive'), new('JcInGameFeatureChoiceGroups', [])),
        set(sf('JcInGameFeatureChoiceGroups', 'gameFeatureChoiceGroupsMultiple'), new('JcInGameFeatureChoiceGroups', []))]).

    
jmethod('JcInGameFeatureChoiceGroups', s, jnew, [],
    [ret(alloc('JcInGameFeatureChoiceGroups', jinit_JcInGameFeatureChoiceGroups, [], false))]).

jmethod('JcInGameFeatureChoiceGroups', i, jinit_JcInGameFeatureChoiceGroups, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_hashtable), send(scall('JcStdUtil', jm_getInstance, []), jm_createHashtable, []))]).

    
jmethod('JcInGameFeatureChoiceGroups', s, jm_getExclusiveInstance, [],
    [nop,
        ret(sf('JcInGameFeatureChoiceGroups', 'gameFeatureChoiceGroupsExclusive'))]).

    
jmethod('JcInGameFeatureChoiceGroups', s, jm_getMultipleInstance, [],
    [nop,
        ret(sf('JcInGameFeatureChoiceGroups', 'gameFeatureChoiceGroupsMultiple'))]).

    
jmethod('JcInGameFeatureChoiceGroups', i, jm_get, [],
    [nop,
        ret(fld(this, f_hashtable))]).

    
jmethod('JcInGameFeatureChoiceGroups', i, jm_add, [l_name, l_list],
    [nop,
        do(send(fld(this, f_hashtable), jm_put, [l_name, l_list]))]).

