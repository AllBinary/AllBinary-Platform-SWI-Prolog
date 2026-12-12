% Generated Code Do Not Modify

jclass('JcLicenseLoadingTypeFactory', 'JObject', [], [f_INITIAL_LOADING = null, f_GAME_START = null, f_LOGIN = null, f_OTHER = null], ['instance' = null], 'org.allbinary.game.midlet', class).

jmethod('JcLicenseLoadingTypeFactory', s, jclinit, [],
    [nop,
        set(sf('JcLicenseLoadingTypeFactory', 'instance'), new('JcLicenseLoadingTypeFactory', []))]).

jmethod('JcLicenseLoadingTypeFactory', s, jnew, [],
    [ret(alloc('JcLicenseLoadingTypeFactory', jinit_JcLicenseLoadingTypeFactory, [], false))]).

jmethod('JcLicenseLoadingTypeFactory', i, jinit_JcLicenseLoadingTypeFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_INITIAL_LOADING), new('JcLicenseLoadingType', ["Initial Loading"])),
        set(fld(this, f_GAME_START), new('JcLicenseLoadingType', ["Game Start"])),
        set(fld(this, f_LOGIN), new('JcLicenseLoadingType', ["Login"])),
        set(fld(this, f_OTHER), new('JcLicenseLoadingType', ["Other/Usually The First Non Demo Level"]))]).

    
jmethod('JcLicenseLoadingTypeFactory', s, jm_getIntance, [],
    [nop,
        ret(sf('JcLicenseLoadingTypeFactory', 'instance'))]).

