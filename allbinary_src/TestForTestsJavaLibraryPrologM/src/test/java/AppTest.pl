% Generated Code Do Not Modify

jclass('JcAppTest', 'JObject', [], [], [], '', class).

jmethod('JcAppTest', s, jclinit, [],
    [nop]).

jmethod('JcAppTest', s, jnew, [],
    [ret(alloc('JcAppTest', jinit_JcAppTest, [], false))]).

jmethod('JcAppTest', i, jinit_JcAppTest, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcAppTest', i, jm_testAddition, [],
    [nop,
        do(scall('JcAssertions', jm_assertEquals, [2, bin(i, add, 1, 1)]))]).

    
jmethod('JcAppTest', i, jm_testStringEquality, [],
    [nop,
        local(l_expected, "Hello World!"),
        local(l_actual, "Hello World!"),
        do(scall('JcAssertions', jm_assertEquals, [l_expected, l_actual]))]).

    
jmethod('JcAppTest', i, jm_testBooleanAssertions, [],
    [nop,
        do(scall('JcAssertions', jm_assertTrue, [true])),
        do(scall('JcAssertions', jm_assertFalse, [false]))]).

