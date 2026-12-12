% Generated Code Do Not Modify

jclass('JcInputAutomationData', 'JObject', [], [], ['NAME' = null, 'INSTALLATION' = null], 'org.allbinary.input.automation', class).

jmethod('JcInputAutomationData', s, jclinit, [],
    [nop,
        set(sf('JcInputAutomationData', 'NAME'), "INPUT_AUTOMATION"),
        set(sf('JcInputAutomationData', 'INSTALLATION'), "INPUT_AUTOMATION_INSTALLATION")]).

    
jmethod('JcInputAutomationData', s, jnew, [],
    [ret(alloc('JcInputAutomationData', jinit_JcInputAutomationData, [], false))]).

jmethod('JcInputAutomationData', i, jinit_JcInputAutomationData, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

