% Generated Code Do Not Modify

jclass('JcQuoteRequestData', 'JObject', [], [f_ID = null, f_PROJECT_INFO = null, f_CUSTOMER_COMMENTS = null, f_BUDGET = null, f_TIMEFRAME = null, f_COMMENTS = null], ['instance' = null], 'org.allbinary.business.quoterequest', class).

jmethod('JcQuoteRequestData', s, jclinit, [],
    [nop,
        set(sf('JcQuoteRequestData', 'instance'), new('JcQuoteRequestData', []))]).

    
jmethod('JcQuoteRequestData', s, jm_getInstance, [],
    [nop,
        ret(sf('JcQuoteRequestData', 'instance'))]).

    
jmethod('JcQuoteRequestData', s, jnew, [],
    [ret(alloc('JcQuoteRequestData', jinit_JcQuoteRequestData, [], false))]).

jmethod('JcQuoteRequestData', i, jinit_JcQuoteRequestData, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_ID), "QUOTEREQUEST_ID"),
        set(fld(this, f_PROJECT_INFO), "QUOTEREQUEST_PROJECT_INFO"),
        set(fld(this, f_CUSTOMER_COMMENTS), "QUOTEREQUEST_CUSTOMER_COMMENTS"),
        set(fld(this, f_BUDGET), "QUOTEREQUEST_BUDGET"),
        set(fld(this, f_TIMEFRAME), "QUOTEREQUEST_TIMEFRAME"),
        set(fld(this, f_COMMENTS), "QUOTEREQUEST_COMMENTS")]).

