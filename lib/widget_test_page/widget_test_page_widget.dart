import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/custom_code/widgets/index.dart' as custom_widgets;
import 'package:flutter/material.dart';
import 'widget_test_page_model.dart';
export 'widget_test_page_model.dart';

class WidgetTestPageWidget extends StatefulWidget {
  const WidgetTestPageWidget({super.key});

  static String routeName = 'widgetTestPage';
  static String routePath = '/widgetTestPage';

  @override
  State<WidgetTestPageWidget> createState() => _WidgetTestPageWidgetState();
}

class _WidgetTestPageWidgetState extends State<WidgetTestPageWidget> {
  late WidgetTestPageModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => WidgetTestPageModel());
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
        appBar: AppBar(
          backgroundColor: FlutterFlowTheme.of(context).primary,
          automaticallyImplyLeading: true,
          actions: [],
          centerTitle: true,
          elevation: 0.0,
        ),
        body: SafeArea(
          top: true,
          child: Container(
            width: double.infinity,
            height: double.infinity,
            decoration: BoxDecoration(),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.max,
                children: [
                  custom_widgets.GptMarkdownWidget(
                    width: 55.0,
                    height: 55.0,
                    content:
                        'In the wake of heartbreak, the world becomes a riddle. What was real? What was illusion? Why does your brain feel like it’s betraying you, flooding you with longing, regret, or shame?  \nThis is the **Love Fog**, a cognitive haze where emotion disguises itself as fact, and the mind bends reality to soften the blow. It feels like **truth**, but it’s a trick of the light.  \nIn the **Clarity Caverns**, we begin the sacred task of disentangling thought from truth. That means naming the distortions: old mental reflexes born of pain, fear, and survival instinct. They aren’t signs of weakness. They’re echoes. Left unchecked, though, these echoes shape our inner story, reinforcing cycles of self-blame and hopelessness.  \nBut when named, they lose power. When seen, they soften.  \nLet’s step into the light.  \n\nBelow are the distortions most commonly stirred during heartbreak, drawn from the practices of **Cognitive Behavioral Therapy (CBT)** and evidence-based psychology. These are the shadows you may confront in the **Clarity Caverns**:\n\n### 1. Emotional Reasoning\nYou feel worthless, so **you must be worthless**. You feel like they were your soulmate, so they **must have been the one**.  \n→ But emotions are not evidence. They are signals, not verdicts. Your sadness means you’re grieving. It doesn’t mean you were unlovable.\n\n### 2. “Should” Statements\nYou replay the past with “shoulds”: “I should have noticed the signs,” “They should have fought for me.”  \n→ “Should” statements often reflect internalized guilt or unspoken rules about how life **ought** to work. They keep us stuck in battles with reality.\n\n### 3. Black-and-White Thinking (All-or-Nothing)\nYou see the relationship as either perfect or a disaster. You were either the villain or the victim.  \n→ Truth is rarely this clean-cut. Most relationships contain light and shadow. Growth comes when you begin to see the **spectrum** in between.\n\n### 4. Personalization\nYou take full responsibility: “If I had been better, they wouldn’t have left.”  \n→ This is the illusion of control. Two people shape a relationship’s outcome. You cannot carry the weight of both.\n\n### 5. Catastrophizing (a.k.a. Awfulizing)\nYou imagine the worst-case scenario: “I’ll never find love again,” or “This pain will destroy me.”  \n→ The brain overestimates danger and underestimates your ability to cope. Remember: You have survived every bad day so far.\n\n### 6. Jumping to Conclusions\nYou predict doom: “They’re already with someone else.” You assume thoughts: “Everyone thinks I failed.”  \n→ These are mind-reading and fortune-telling tricks of the brain. Your mind is trying to fill in gaps—but not all gaps need guesses.\n\n### 7. Negative Filtering / Discounting the Positive\nYou remember only the fights. Or, you dismiss every compliment as pity. “They said they cared, but they didn’t mean it.”  \n→ Love did exist. Kindness did happen. It’s okay to honor it, even if it ended.\n\n### 8. Overgeneralization\nOne rejection becomes a rule: “Nobody wants me.” One failed relationship becomes a prophecy: “I’ll always be alone.”  \n→ This is faulty pattern-making. One data point is not a destiny.\n\n### 9. Labeling\nYou sum up yourself or them in one harsh word: “I’m pathetic.” “They’re a monster.”  \n→ These labels offer control, but rob you of complexity. Healing requires seeing the whole mosaic—not just one tile.\n\nAs the Mystic says: **“Distortions are not curses. They are echoes. And echoes can be quieted.”**\n\n## 🔍 Distortion Spotting in Daily Life\nHere are a few common post-breakup thoughts and the distortions hidden inside them:\n- “They never really loved me.” → Black-and-white thinking, emotional reasoning\n- “I’ll never find love again.” → Catastrophizing, overgeneralization\n- “Everyone knows I failed.” → Mind reading, personalization\n- “They’re already happier without me.” → Fortune telling, negative filtering  \n\nNotice how many of these distortions wear the mask of insight. That’s the danger—they sound wise but come from fear.\n\n## 🌱 Where Do These Distortions Come From?\nCognitive distortions often begin as protective mechanisms from our **formative relationships**. A child who felt unsafe might grow up with a tendency to blame themselves because believing “I’m the problem” was safer than believing love was unstable.  \nOthers arise from cultural scripts: “Good relationships last forever,” “Breakups mean failure,” or “Your worth is tied to being chosen.”  \nThese patterns are not your fault. They are simply unexamined inheritances and now, you are the first of your lineage to rewrite the spellbook.\n\n## 💔 Why Some Thoughts Are Hard to Let Go\nNot all distorted thoughts are cruel. Some are familiar. Others once made you feel safe.  \n- “If I believe I was the problem, at least I can change.”  \n- “If I believe they were perfect, I don’t have to face the gray.”\n\nThese thoughts are remnants of a love that wanted to survive at all costs. But you are no longer surviving. You are healing. And healing requires truth.\n\n## 🧙 Distortions as Spells\nImagine each distortion as an old incantation. A shortcut the brain chants to keep you small, safe, and unseen.  \n- “I’m too much.”  \n- “I don’t deserve better.”  \n- “They were everything.”\n\nBut here in the Clarity Caverns, we unbind spells with language. We speak new truths. We hold light to old fears until they dissolve into mist.  \nYou are not your distortions. You are the light behind them.\n\n## 🧪 Spellbreaking Ritual: Fog Journal Sprint\n\nSet a 2-minute timer.  \nWrite down **as many breakup thoughts** as you can remember. Don’t edit or judge.  \nThen pick one, and try to spot the distortion.',
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
