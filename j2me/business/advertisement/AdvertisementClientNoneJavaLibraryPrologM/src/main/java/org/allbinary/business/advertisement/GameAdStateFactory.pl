% Generated Code Do Not Modify

jclass('JcGameAdStateFactory', 'JObject', ['JcGameAdStateFactoryInterface'], [f_gameAdStateArray = null, f_gameAdState = null], ['instance' = null], 'org.allbinary.business.advertisement', class).

jmethod('JcGameAdStateFactory', s, jclinit, [],
    [nop,
        set(sf('JcGameAdStateFactory', 'instance'), new('JcGameAdStateFactory', []))]).

jmethod('JcGameAdStateFactory', s, jnew, [],
    [ret(alloc('JcGameAdStateFactory', jinit_JcGameAdStateFactory, [], false))]).

jmethod('JcGameAdStateFactory', i, jinit_JcGameAdStateFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_gameAdStateArray), arr([new('JcGameAdState', [new('JcAppNameLicensingAdConfiguration', [])])])),
        set(fld(this, f_gameAdState), idx(fld(this, f_gameAdStateArray), 0))]).

    
jmethod('JcGameAdStateFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcGameAdStateFactory', 'instance'))]).

    
jmethod('JcGameAdStateFactory', i, jm_getCurrentInstance, [],
    [nop,
        ret(fld(this, f_gameAdState))]).

    
jmethod('JcGameAdStateFactory', i, jm_getInstanceForApp, [l_softwareInformation],
    [nop,
        set(fld(this, f_gameAdState), idx(fld(this, f_gameAdStateArray), 0)),
        ret(idx(fld(this, f_gameAdStateArray), 0))]).

    
jmethod('JcGameAdStateFactory', i, jm_isEnabled, [],
    [nop,
        ret(false)]).

