% Generated Code Do Not Modify

jclass('JcProfileActionScriptConditionInterface', 'JObject', ['JcProfileActionScriptNodeInterface', 'JcCustomTreeNodeInterface', 'JcProfileActionScriptItemInterface'], [], [], 'org.allbinary.input.automation.actions.script.condition', interface).

jmethod('JcProfileActionScriptConditionInterface', s, jclinit, [],
    [nop]).

    
jmethod('JcProfileActionScriptConditionInterface', i, jm_addProcessor, [l_profileActionProcessorInterface],
    [abstract('JcProfileActionScriptConditionInterface.addProcessor')]).

    
jmethod('JcProfileActionScriptConditionInterface', i, jm_removeProcessor, [l_profileActionProcessorInterface],
    [abstract('JcProfileActionScriptConditionInterface.removeProcessor')]).

    
jmethod('JcProfileActionScriptConditionInterface', i, jm_shouldProcess, [l_frame],
    [abstract('JcProfileActionScriptConditionInterface.shouldProcess')]).

