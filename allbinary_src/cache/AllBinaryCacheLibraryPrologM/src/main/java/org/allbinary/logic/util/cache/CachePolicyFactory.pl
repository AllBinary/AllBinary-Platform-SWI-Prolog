% Generated Code Do Not Modify

jclass('JcCachePolicyFactory', 'JObject', [], [f_NAME = null, f_MAX_TIME_THOUSAND_MAX = null, f_THIRTY_MINUTES_TEN_THOUSAND_MAX = null, f_THIRTY_MINUTES_FIFTY_THOUSAND_MAX = null, f_ONE_MINUTE_FIVE_MAX = null, f_ONE_MINUTE_TEN_MAX = null, f_ONE_MINUTE_ONE_HUNDRED_MAX = null], ['instance' = null], 'org.allbinary.logic.util.cache', class).

jmethod('JcCachePolicyFactory', s, jclinit, [],
    [nop,
        set(sf('JcCachePolicyFactory', 'instance'), new('JcCachePolicyFactory', []))]).

jmethod('JcCachePolicyFactory', s, jnew, [],
    [ret(alloc('JcCachePolicyFactory', jinit_JcCachePolicyFactory, [], false))]).

jmethod('JcCachePolicyFactory', i, jinit_JcCachePolicyFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_NAME), "lru"),
        set(fld(this, f_MAX_TIME_THOUSAND_MAX), new('JcCachePolicy', [fld(this, f_NAME), sf('JcLong', 'MAX_VALUE'), 1000])),
        set(fld(this, f_THIRTY_MINUTES_TEN_THOUSAND_MAX), new('JcCachePolicy', [fld(this, f_NAME), bin(i, mul, bin(i, mul, 1000, 60), 30), 10000])),
        set(fld(this, f_THIRTY_MINUTES_FIFTY_THOUSAND_MAX), new('JcCachePolicy', [fld(this, f_NAME), bin(i, mul, bin(i, mul, 1000, 60), 30), 100000])),
        set(fld(this, f_ONE_MINUTE_FIVE_MAX), new('JcCachePolicy', [fld(this, f_NAME), bin(i, mul, bin(i, mul, 1000, 60), 1), 5])),
        set(fld(this, f_ONE_MINUTE_TEN_MAX), new('JcCachePolicy', [fld(this, f_NAME), bin(i, mul, bin(i, mul, 1000, 60), 1), 10])),
        set(fld(this, f_ONE_MINUTE_ONE_HUNDRED_MAX), new('JcCachePolicy', [fld(this, f_NAME), bin(i, mul, bin(i, mul, 1000, 60), 1), 100]))]).

    
jmethod('JcCachePolicyFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcCachePolicyFactory', 'instance'))]).

