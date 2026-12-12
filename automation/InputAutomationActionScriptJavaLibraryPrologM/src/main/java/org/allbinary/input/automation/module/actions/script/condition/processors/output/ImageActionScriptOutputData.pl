% Generated Code Do Not Modify

jclass('JcImageActionScriptOutputData', 'JObject', [], [], ['NAME' = null, 'SAVE' = null, 'DISPLAY' = null, 'TYPE' = null, 'TYPES' = null], 'org.allbinary.input.automation.module.actions.script.condition.processors.output', class).

jmethod('JcImageActionScriptOutputData', s, jclinit, [],
    [nop,
        set(sf('JcImageActionScriptOutputData', 'NAME'), "IMAGE_ACTION_OUTPUT_NAME"),
        set(sf('JcImageActionScriptOutputData', 'SAVE'), "SAVE_IMAGE_ACTION_OUTPUT_NAME"),
        set(sf('JcImageActionScriptOutputData', 'DISPLAY'), "DISPLAY_IMAGE_ACTION_OUTPUT_NAME"),
        set(sf('JcImageActionScriptOutputData', 'TYPE'), "TYPE_IMAGE_ACTION_OUTPUT_NAME"),
        set(sf('JcImageActionScriptOutputData', 'TYPES'), "TYPES_IMAGE_ACTION_OUTPUT_NAME")]).

    
jmethod('JcImageActionScriptOutputData', s, jnew, [],
    [ret(alloc('JcImageActionScriptOutputData', jinit_JcImageActionScriptOutputData, [], false))]).

jmethod('JcImageActionScriptOutputData', i, jinit_JcImageActionScriptOutputData, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

