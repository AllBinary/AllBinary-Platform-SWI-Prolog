% Generated Code Do Not Modify

jclass('JcMainFeatureFactory', 'JObject', [], [f_FULL_SCREEN = null, f_TITLE_BAR = null, f_STATIC = null, f_LOAD_ONDEMAND = null, f_LOAD_ALL = null], ['instance' = null], 'org.allbinary.game.configuration.feature', class).

jmethod('JcMainFeatureFactory', s, jclinit, [],
    [nop,
        set(sf('JcMainFeatureFactory', 'instance'), new('JcMainFeatureFactory', []))]).

jmethod('JcMainFeatureFactory', s, jnew, [],
    [ret(alloc('JcMainFeatureFactory', jinit_JcMainFeatureFactory, [], false))]).

jmethod('JcMainFeatureFactory', i, jinit_JcMainFeatureFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_FULL_SCREEN), new('JcFeature', ["Full Screen"])),
        set(fld(this, f_TITLE_BAR), new('JcFeature', ["Title Bar"])),
        set(fld(this, f_STATIC), new('JcFeature', ["Static Dependent Feature"])),
        set(fld(this, f_LOAD_ONDEMAND), new('JcFeature', ["Load OnDemand"])),
        set(fld(this, f_LOAD_ALL), new('JcFeature', ["Load All"]))]).

    
jmethod('JcMainFeatureFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcMainFeatureFactory', 'instance'))]).

