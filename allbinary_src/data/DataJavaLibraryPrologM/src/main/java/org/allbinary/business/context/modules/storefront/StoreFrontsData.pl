% Generated Code Do Not Modify

jclass('JcStoreFrontsData', 'JObject', [], [f_TYPE = null, f_RETAIL = null, f_SUBSCRIPTION = null, f_AUCTION = null, f_NEWS = null, f_BLOG = null, f_FORUM = null], ['instance' = null], 'org.allbinary.business.context.modules.storefront', class).

jmethod('JcStoreFrontsData', s, jclinit, [],
    [nop,
        set(sf('JcStoreFrontsData', 'instance'), new('JcStoreFrontsData', []))]).

jmethod('JcStoreFrontsData', s, jnew, [],
    [ret(alloc('JcStoreFrontsData', jinit_JcStoreFrontsData, [], false))]).

jmethod('JcStoreFrontsData', i, jinit_JcStoreFrontsData, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_TYPE), "STOREFRONTS_TYPE"),
        set(fld(this, f_RETAIL), "STOREFRONTS_RETAIL"),
        set(fld(this, f_SUBSCRIPTION), "STOREFRONTS_SUBSCRIPTION"),
        set(fld(this, f_AUCTION), "STOREFRONTS_AUCTION"),
        set(fld(this, f_NEWS), "STOREFRONTS_NEWS"),
        set(fld(this, f_BLOG), "STOREFRONTS_BLOG"),
        set(fld(this, f_FORUM), "STOREFRONTS_FORUM")]).

    
jmethod('JcStoreFrontsData', s, jm_getInstance, [],
    [nop,
        ret(sf('JcStoreFrontsData', 'instance'))]).

