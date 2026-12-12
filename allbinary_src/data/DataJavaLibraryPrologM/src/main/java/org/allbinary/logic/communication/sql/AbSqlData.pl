% Generated Code Do Not Modify

jclass('JcAbSqlData', 'JObject', [], [], ['ANYSINGLECHARACTERMATCH' = null, 'ANYMULTICHARACTERMATCH' = null, 'MAXNUM' = 0, 'MINSTRING' = 0, 'MAXSTRING' = 0, 'MAXBLOB' = 0], 'org.allbinary.logic.communication.sql', class).

jmethod('JcAbSqlData', s, jclinit, [],
    [nop,
        set(sf('JcAbSqlData', 'ANYSINGLECHARACTERMATCH'), "_"),
        set(sf('JcAbSqlData', 'ANYMULTICHARACTERMATCH'), "%"),
        set(sf('JcAbSqlData', 'MAXNUM'), 19),
        set(sf('JcAbSqlData', 'MINSTRING'), 1),
        set(sf('JcAbSqlData', 'MAXSTRING'), 255),
        set(sf('JcAbSqlData', 'MAXBLOB'), 32000)]).

    
jmethod('JcAbSqlData', s, jnew, [],
    [ret(alloc('JcAbSqlData', jinit_JcAbSqlData, [], false))]).

jmethod('JcAbSqlData', i, jinit_JcAbSqlData, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

