% Generated Code Do Not Modify

jclass('JcLockedResources', 'JObject', [], [f_LOCKED_DEMO_GAME_FEATURE_RESOURCE = null], ['instance' = null], 'org.allbinary.logic.system.security.licensing', class).

jmethod('JcLockedResources', s, jclinit, [],
    [nop,
        set(sf('JcLockedResources', 'instance'), new('JcLockedResources', []))]).

jmethod('JcLockedResources', s, jnew, [],
    [ret(alloc('JcLockedResources', jinit_JcLockedResources, [], false))]).

jmethod('JcLockedResources', i, jinit_JcLockedResources, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_LOCKED_DEMO_GAME_FEATURE_RESOURCE), "/locked_demo_game_feature_64_by_64.png")]).

    
jmethod('JcLockedResources', s, jm_getInstance, [],
    [nop,
        ret(sf('JcLockedResources', 'instance'))]).

