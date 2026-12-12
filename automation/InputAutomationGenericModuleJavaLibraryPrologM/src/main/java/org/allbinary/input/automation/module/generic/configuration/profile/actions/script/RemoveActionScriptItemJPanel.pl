% Generated Code Do Not Modify

jclass('JcRemoveActionScriptItemJPanel', 'JcPanel', [], [f_logUtil = null, f_genericProfileActionJPanel = null, f_profileActionScriptConditionInterface = null, f_removeJButton = null], [], 'org.allbinary.input.automation.module.generic.configuration.profile.actions.script', class).

jmethod('JcRemoveActionScriptItemJPanel', s, jclinit, [],
    [nop,
        do(scall('JcPanel', jclinit, []))]).

    
jmethod('JcRemoveActionScriptItemJPanel', s, jnew, [l_genericProfileActionJPanel, l_profileActionScriptConditionInterface],
    [ret(alloc('JcRemoveActionScriptItemJPanel', jinit_JcRemoveActionScriptItemJPanel, [l_genericProfileActionJPanel, l_profileActionScriptConditionInterface], false))]).

jmethod('JcRemoveActionScriptItemJPanel', i, jinit_JcRemoveActionScriptItemJPanel, [l_genericProfileActionJPanel, l_profileActionScriptConditionInterface],
    [nop,
        do(nv(this, 'JcPanel', jinit_JcPanel, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        do(send(this, jm_initComponents, [])),
        set(fld(this, f_genericProfileActionJPanel), l_genericProfileActionJPanel),
        set(fld(this, f_profileActionScriptConditionInterface), l_profileActionScriptConditionInterface)]).

    
jmethod('JcRemoveActionScriptItemJPanel', i, jm_initComponents, [],
    [nop,
        set(fld(this, f_removeJButton), new('JcJButton', [])),
        do(send(this, jm_setLayout, [new('JcGridLayout', [])])),
        do(send(fld(this, f_removeJButton), jm_setText, ["Remove"])),
        do(send(fld(this, f_removeJButton), jm_addActionListener, [anon(1, 'JcAnon_org_allbinary_input_automation_module_generic_configuration_profile_actions_script_RemoveActionScriptItemJPanel_1', 'JcActionListener', [], [m(jm_actionPerformed, [l_evt], [nop,
                do(send(this, jm_removeJButtonActionPerformed, [l_evt]))])], [])])),
        do(send(this, jm_add, [fld(this, f_removeJButton)]))]).

    
jmethod('JcRemoveActionScriptItemJPanel', i, jm_removeJButtonActionPerformed, [l_evt],
    [nop,
        local(l_genericProfileAction, send(fld(this, f_genericProfileActionJPanel), jm_getGenericProfileAction, [])),
        if(eq(l_genericProfileAction, null), [
            do(send(fld(this, f_logUtil), jm_putF, ["GenericProfileAction was null", this, "removeJButtonActionPerformed"])),
            ret], []),
        do(send(send(l_genericProfileAction, jm_getGenericProfileActionScript, []), jm_removeCondition, [fld(this, f_profileActionScriptConditionInterface)])),
        do(send(fld(this, f_genericProfileActionJPanel), jm_updateProfileActionUI, []))]).

jclass('JcAnon_org_allbinary_input_automation_module_generic_configuration_profile_actions_script_RemoveActionScriptItemJPanel_1', 'JcActionListener', [], [jcap = []], [], 'org.allbinary.input.automation.module.generic.configuration.profile.actions.script', anonymous).

