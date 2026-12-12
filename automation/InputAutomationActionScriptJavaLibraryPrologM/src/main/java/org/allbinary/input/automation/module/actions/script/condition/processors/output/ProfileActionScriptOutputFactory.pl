% Generated Code Do Not Modify

jclass('JcProfileActionScriptOutputFactory', 'JObject', [], [], [], 'org.allbinary.input.automation.module.actions.script.condition.processors.output', class).

jmethod('JcProfileActionScriptOutputFactory', s, jclinit, [],
    [nop]).

    
jmethod('JcProfileActionScriptOutputFactory', s, jnew, [],
    [ret(alloc('JcProfileActionScriptOutputFactory', jinit_JcProfileActionScriptOutputFactory, [], false))]).

jmethod('JcProfileActionScriptOutputFactory', i, jinit_JcProfileActionScriptOutputFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcProfileActionScriptOutputFactory', s, jm_getInstance, [l_node],
    [nop,
        local(l_profileActionScriptOutputInterface, null),
        if(ne(scall('JcDomSearchHelper', jm_getNodeNoThrow, [sf('JcImageActionScriptOutputData', 'NAME'), send(l_node, jm_getChildNodes, [])]), null), [
            set(l_profileActionScriptOutputInterface, new('JcImageActionScriptOutput', [l_node]))], [
            throw(new('JcException', ["No Such ActionScript Output"]))]),
        ret(l_profileActionScriptOutputInterface)]).

