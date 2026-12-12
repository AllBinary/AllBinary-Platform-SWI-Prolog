% Generated Code Do Not Modify

jclass('JcLastKeyAIVisitorFactory', 'JObject', [], [], ['instance' = null], 'org.allbinary.game.ag.ai', class).

jmethod('JcLastKeyAIVisitorFactory', s, jclinit, [],
    [nop,
        set(sf('JcLastKeyAIVisitorFactory', 'instance'), new('JcLastKeyAIVisitor', []))]).

jmethod('JcLastKeyAIVisitorFactory', s, jnew, [],
    [ret(alloc('JcLastKeyAIVisitorFactory', jinit_JcLastKeyAIVisitorFactory, [], false))]).

jmethod('JcLastKeyAIVisitorFactory', i, jinit_JcLastKeyAIVisitorFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcLastKeyAIVisitorFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcLastKeyAIVisitorFactory', 'instance'))]).

