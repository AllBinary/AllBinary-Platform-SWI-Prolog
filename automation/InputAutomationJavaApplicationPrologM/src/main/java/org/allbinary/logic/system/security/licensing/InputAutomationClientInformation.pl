% Generated Code Do Not Modify

jclass('JcInputAutomationClientInformation', 'JcAbeClientInformation', [], [], [], 'org.allbinary.logic.system.security.licensing', class).

jmethod('JcInputAutomationClientInformation', s, jclinit, [],
    [nop,
        do(scall('JcAbeClientInformation', jclinit, []))]).

    
jmethod('JcInputAutomationClientInformation', s, jnew, [],
    [ret(alloc('JcInputAutomationClientInformation', jinit_JcInputAutomationClientInformation, [], false))]).

jmethod('JcInputAutomationClientInformation', i, jinit_JcInputAutomationClientInformation, [],
    [nop,
        do(nv(this, 'JcAbeClientInformation', jinit_JcAbeClientInformation, ["InputAutomationTool", "0.0.1", "InputAutomationTool 0.0.1", "IA"]))]).

