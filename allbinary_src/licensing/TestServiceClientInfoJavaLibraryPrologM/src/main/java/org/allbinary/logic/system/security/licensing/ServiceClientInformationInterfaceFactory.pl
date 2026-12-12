% Generated Code Do Not Modify

jclass('JcServiceClientInformationInterfaceFactory', 'JObject', [], [], ['instance' = null], 'org.allbinary.logic.system.security.licensing', class).

jmethod('JcServiceClientInformationInterfaceFactory', s, jclinit, [],
    [nop,
        set(sf('JcServiceClientInformationInterfaceFactory', 'instance'), new('JcTestClientInformation', []))]).

jmethod('JcServiceClientInformationInterfaceFactory', s, jnew, [],
    [ret(alloc('JcServiceClientInformationInterfaceFactory', jinit_JcServiceClientInformationInterfaceFactory, [], false))]).

jmethod('JcServiceClientInformationInterfaceFactory', i, jinit_JcServiceClientInformationInterfaceFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcServiceClientInformationInterfaceFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcServiceClientInformationInterfaceFactory', 'instance'))]).

