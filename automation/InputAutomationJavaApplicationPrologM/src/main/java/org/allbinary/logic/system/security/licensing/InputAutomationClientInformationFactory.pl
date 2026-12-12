% Generated Code Do Not Modify

jclass('JcInputAutomationClientInformationFactory', 'JObject', [], [], ['instance' = null], 'org.allbinary.logic.system.security.licensing', class).

jmethod('JcInputAutomationClientInformationFactory', s, jclinit, [],
    [nop,
        set(sf('JcInputAutomationClientInformationFactory', 'instance'), new('JcInputAutomationClientInformation', []))]).

jmethod('JcInputAutomationClientInformationFactory', s, jnew, [],
    [ret(alloc('JcInputAutomationClientInformationFactory', jinit_JcInputAutomationClientInformationFactory, [], false))]).

jmethod('JcInputAutomationClientInformationFactory', i, jinit_JcInputAutomationClientInformationFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcInputAutomationClientInformationFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcInputAutomationClientInformationFactory', 'instance'))]).

