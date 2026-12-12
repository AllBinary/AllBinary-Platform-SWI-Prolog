% Generated Code Do Not Modify

jclass('JcUrlGlobalsData', 'JObject', [], [], ['NAME' = null, 'WEBAPPPATH' = null, 'TESTINGMODE' = null, 'TESTINGHTMLPATH' = null, 'MAINPATH' = null], 'org.allbinary.globals', class).

jmethod('JcUrlGlobalsData', s, jclinit, [],
    [nop,
        set(sf('JcUrlGlobalsData', 'NAME'), "URLGLOBALS_NAME"),
        set(sf('JcUrlGlobalsData', 'WEBAPPPATH'), "URLGLOBALS_WEBAPPPATH"),
        set(sf('JcUrlGlobalsData', 'TESTINGMODE'), "URLGLOBALS_TESTINGMODE"),
        set(sf('JcUrlGlobalsData', 'TESTINGHTMLPATH'), "URLGLOBALS_TESTINGHTMLPATH"),
        set(sf('JcUrlGlobalsData', 'MAINPATH'), "URLGLOBALS_MAINPATH")]).

    
jmethod('JcUrlGlobalsData', s, jnew, [],
    [ret(alloc('JcUrlGlobalsData', jinit_JcUrlGlobalsData, [], false))]).

jmethod('JcUrlGlobalsData', i, jinit_JcUrlGlobalsData, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

