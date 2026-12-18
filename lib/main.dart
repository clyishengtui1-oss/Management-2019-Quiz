import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main()=>runApp(const ManagementApp());

class ManagementApp extends StatelessWidget {
 const ManagementApp({super.key});
 @override Widget build(BuildContext context)=>MaterialApp(
  title:'管理学·考试通',debugShowCheckedModeBanner:false,
  theme:ThemeData(useMaterial3:true,colorScheme:ColorScheme.fromSeed(seedColor:const Color(0xFF315FCB)),scaffoldBackgroundColor:const Color(0xFFF5F7FB)),
  home:const MainPage(),
 );
}

class Chapter { final int id; final String title; const Chapter(this.id,this.title); }
const chapters=[
 Chapter(0,'绪论'),Chapter(1,'管理导论'),Chapter(2,'管理理论的历史演变'),
 Chapter(3,'决策与决策过程'),Chapter(4,'环境分析与理性决策'),
 Chapter(5,'决策的实施与调整'),Chapter(6,'组织设计'),Chapter(7,'人员配备'),
 Chapter(8,'组织文化'),Chapter(9,'领导的一般理论'),Chapter(10,'激励'),
];

enum QType{single,multiple,judge,short}
class Question{
 final String id,stem,explanation,knowledge;
 final int chapter;
 final QType type;
 final List<String> options;
 final List<int> answers;
 const Question({required this.id,required this.chapter,required this.type,required this.stem,required this.explanation,required this.knowledge,this.options=const[],this.answers=const[]});
}

const questions=<Question>[
 Question(id:'00-01',chapter:0,type:QType.single,stem:'资料中将管理学概括为研究什么的科学？',knowledge:'管理学基本概念',options:['人类管理活动一般规律','自然环境变化规律','单纯的财务核算方法','个体心理疾病'],answers:[0],explanation:'资料将管理学概括为研究人类管理活动一般规律的科学。'),
 Question(id:'00-02',chapter:0,type:QType.multiple,stem:'资料中列出的管理活动职能有哪些？',knowledge:'管理学研究体系与职能',options:['决策','组织','领导','控制','创新'],answers:[0,1,2,3,4],explanation:'资料列出决策、组织、领导、控制和创新五项职能。'),
 Question(id:'00-03',chapter:0,type:QType.short,stem:'简述管理学的学习意义。',knowledge:'管理学学习意义与方法',explanation:'可从了解管理一般规律、形成理性分析和直觉判断能力、指导管理实践等方面作答。'),
 Question(id:'01-01',chapter:1,type:QType.single,stem:'资料中组织的“双重含义”是指什么？',knowledge:'组织的概念与特征',options:['作为动词是管理职能，作为名词是协同行动的集合体','作为动词是决策，作为名词是市场','作为动词是控制，作为名词是制度','作为动词是领导，作为名词是个人'],answers:[0],explanation:'组织作为动词是管理的基本职能；作为名词是为实现共同目标而结合起来协同行动的集合体。'),
 Question(id:'01-02',chapter:1,type:QType.multiple,stem:'资料列出的管理工作的五大内容有哪些？',knowledge:'管理工作的五大内容',options:['决策','组织','领导','控制','创新'],answers:[0,1,2,3,4],explanation:'五大内容为决策、组织、领导、控制和创新。'),
 Question(id:'01-03',chapter:1,type:QType.judge,stem:'管理的本质是对人的行为进行协调。',knowledge:'管理的本质特征',options:['正确','错误'],answers:[0],explanation:'正确。资料强调管理是对人或对人的行为的管理，其本质是对人的行为进行协调。'),
 Question(id:'02-01',chapter:2,type:QType.single,stem:'泰勒的科学管理理论强调将生产过程分解为动作和动素，以形成什么？',knowledge:'泰勒制的主要内容',options:['标准作业方法和标准作业时间','非正式组织','双因素激励','组织文化'],answers:[0],explanation:'资料强调操作方法标准化，形成标准作业方法和标准作业时间。'),
 Question(id:'02-02',chapter:2,type:QType.multiple,stem:'法约尔管理理论中的管理五要素包括哪些？',knowledge:'法约尔的管理五要素',options:['计划','组织','指挥','协调','控制'],answers:[0,1,2,3,4],explanation:'资料列出计划、组织、指挥、协调和控制五项管理要素。'),
 Question(id:'02-03',chapter:2,type:QType.short,stem:'简述法约尔提出的14条管理原则中的任意五条。',knowledge:'法约尔的14条管理原则',explanation:'可从劳动分工、权力和责任、纪律、统一指挥、统一领导、个人利益服从整体利益、人员报酬、集中、等级制度、秩序、公平、人员稳定、首创精神、人员团结中任选五条并作简要说明。'),
 Question(id:'03-01',chapter:3,type:QType.single,stem:'资料中，决策是指为实现一定目标，在多个备选方案中选择一个方案的什么过程？',knowledge:'决策的概念和要素',options:['分析判断','人员培训','文化塑造','绩效考核'],answers:[0],explanation:'决策是为实现一定目标，在多个备选方案中选择一个方案的分析判断过程。'),
 Question(id:'03-02',chapter:3,type:QType.multiple,stem:'资料列出的决策过程六个阶段有哪些？',knowledge:'决策过程的六个阶段',options:['识别问题','诊断原因','确定目标','制定备选方案','评价选择方案','实施和监督'],answers:[0,1,2,3,4,5],explanation:'六阶段依次为识别问题、诊断原因、确定目标、制定备选方案、评价选择方案、实施和监督。'),
 Question(id:'03-03',chapter:3,type:QType.judge,stem:'群体决策一定比个体决策速度更快。',knowledge:'群体决策的优缺点',options:['正确','错误'],answers:[1],explanation:'错误。资料指出群体决策可能集中专家智慧、提高全面性，但速度效率可能较低，也可能受个人或子群体左右。'),
 Question(id:'04-01',chapter:4,type:QType.single,stem:'PEST分析中的字母E代表什么环境？',knowledge:'PEST分析方法',options:['经济环境','技术环境','社会文化环境','政治法律环境'],answers:[0],explanation:'PEST分别指政治与法律环境（P）、经济环境（E）、社会与文化环境（S）、技术环境（T）。'),
 Question(id:'04-02',chapter:4,type:QType.multiple,stem:'SWOT分析包括哪四个方面？',knowledge:'SWOT分析方法',options:['优势','劣势','机会','威胁'],answers:[0,1,2,3],explanation:'SWOT包括优势（Strengths）、劣势（Weaknesses）、机会（Opportunities）和威胁（Threats）。'),
 Question(id:'04-03',chapter:4,type:QType.short,stem:'简述组织环境的三层次分类。',knowledge:'组织环境的三层次分类',explanation:'一般环境（宏观环境）对所有组织均可能产生影响；具体环境（微观环境）对组织影响更频繁、更直接；组织内部环境是对组织影响最频繁、最直接的内部因素。'),
 Question(id:'05-01',chapter:5,type:QType.single,stem:'PDCA循环中的C代表什么？',knowledge:'PDCA循环的基本内容',options:['检查','计划','实施','改进'],answers:[0],explanation:'PDCA依次为P计划、D实施、C检查、A改进。'),
 Question(id:'05-02',chapter:5,type:QType.multiple,stem:'资料列出的计划编制过程包括哪些工作？',knowledge:'计划编制的过程',options:['制定计划目标','估量现状与目标差距','预测未来情况','制定计划方案','实施和总结计划方案'],answers:[0,1,2,3,4],explanation:'资料列出制定目标、估量差距、预测未来、制定方案、实施和总结五个环节。'),
 Question(id:'05-03',chapter:5,type:QType.judge,stem:'目标管理强调下属积极参与目标制定，并在实施中进行自我控制。',knowledge:'目标管理的基本理论',options:['正确','错误'],answers:[0],explanation:'正确。资料强调下属积极参与目标制定，并在实施中进行自我控制。'),
 Question(id:'06-01',chapter:6,type:QType.single,stem:'组织设计的任务之一，是按照组织目标进行哪两类分工？',knowledge:'组织设计的任务',options:['横向和纵向分工','内部和外部融资','短期和长期投资','生产和销售定价'],answers:[0],explanation:'组织设计按照组织目标进行横向和纵向分工，通过部门化形成组织框架并整合。'),
 Question(id:'06-02',chapter:6,type:QType.multiple,stem:'资料列出的组织运行制度设计包括哪些？',knowledge:'组织运行制度设计',options:['沟通系统设计','管理规范设计','激励设计','市场定价设计'],answers:[0,1,2],explanation:'组织运行制度设计包括沟通系统设计、管理规范设计和激励设计。'),
 Question(id:'06-03',chapter:6,type:QType.judge,stem:'机械式组织强调灵活、创新和信息分散。',knowledge:'机械式组织与有机式组织',options:['正确','错误'],answers:[1],explanation:'错误。机械式组织强调稳定、效率、职权专门化和信息集中；有机式组织更强调灵活、创新和信息分散。'),
 Question(id:'07-01',chapter:7,type:QType.single,stem:'人员配备的首要任务之一，是根据岗位任务性质寻找或培养具有什么结构的人员？',knowledge:'人员配备的任务',options:['匹配的知识结构和能力结构','完全相同的兴趣爱好','相同的工作年限','相同的社会关系'],answers:[0],explanation:'资料指出要根据不同部门和岗位的任务性质，寻找或培训具有匹配知识结构、能力结构的人员。'),
 Question(id:'07-02',chapter:7,type:QType.multiple,stem:'资料列出的人员录用方式有哪些？',knowledge:'人员录用方式',options:['多重淘汰式','补偿式','结合式','随机抽签式'],answers:[0,1,2],explanation:'人员录用方式包括多重淘汰式、补偿式和结合式。'),
 Question(id:'07-03',chapter:7,type:QType.short,stem:'简述人员录用的基本流程。',knowledge:'人员录用流程',explanation:'录用准备（根据人力资源规划制定计划并发布信息）、甄选（简历筛选并确定考评内容和方式）、录用实施（综合评价并办理手续）、录用评估（总结评价、成本核算和质量评估）。'),
 Question(id:'08-01',chapter:8,type:QType.single,stem:'组织文化的三层构成中，核心文化是哪一层？',knowledge:'组织文化的三层构成',options:['精神层','制度层','物质层','市场层'],answers:[0],explanation:'组织文化分为物质层、制度层和精神层，其中精神层是核心文化，是组织文化的灵魂和精神支柱。'),
 Question(id:'08-02',chapter:8,type:QType.multiple,stem:'资料列出的组织文化正功能有哪些？',knowledge:'组织文化的正功能',options:['导向功能','凝聚功能','激励和约束功能','辐射功能','调适功能'],answers:[0,1,2,3,4],explanation:'组织文化正功能包括导向、凝聚、激励和约束、辐射、调适五项。'),
 Question(id:'08-03',chapter:8,type:QType.judge,stem:'组织文化只有正功能，不会产生负面影响。',knowledge:'组织文化的反功能',options:['正确','错误'],answers:[1],explanation:'错误。资料指出组织文化具有两面性，除正功能外，也可能形成变革障碍、强势文化障碍和并购障碍。'),
 Question(id:'09-01',chapter:9,type:QType.single,stem:'资料列出的领导权力五种来源中，不包括哪一项？',knowledge:'领导权力的五种来源',options:['奖励权力','强制权力','法定权力','市场定价权力'],answers:[3],explanation:'五种来源为奖励权力、强制权力、法定权力、参照权力和专家权力。'),
 Question(id:'09-02',chapter:9,type:QType.multiple,stem:'情境领导模型列出的四种领导风格有哪些？',knowledge:'情境领导模型',options:['告知','推销','参与','授权'],answers:[0,1,2,3],explanation:'四种风格为告知（S1）、推销（S2）、参与（S3）和授权（S4）。'),
 Question(id:'09-03',chapter:9,type:QType.short,stem:'简述领导与管理的主要区别。',knowledge:'领导与管理的区别',explanation:'可从职能范围、权力来源和主要功能三方面作答：领导是管理的一部分，管理还包括决策、组织和控制；管理权力主要来自组织结构，领导权力还可能来自职位、个人魅力和专家权威；管理侧重维持秩序和实现计划，领导侧重变革和创新。'),
 Question(id:'10-01',chapter:10,type:QType.single,stem:'资料中激励的定义强调，促使个体行为与什么趋同？',knowledge:'激励的定义与必要性',options:['组织目标','个人兴趣','短期收益','外部环境'],answers:[0],explanation:'激励是组织诱发个体产生满足某种需要的动机，进而促使个体行为与组织目标趋同的管理过程。'),
 Question(id:'10-02',chapter:10,type:QType.multiple,stem:'激励机制包含哪三类变量？',knowledge:'激励机制',options:['刺激变量','机体变量','反应变量','财务变量'],answers:[0,1,2],explanation:'刺激变量指外界刺激；机体变量指个体内部特征；反应变量指个体行为变化。'),
 Question(id:'10-03',chapter:10,type:QType.judge,stem:'马斯洛需要层次理论认为，前三级低层次需要主要通过外部条件满足。',knowledge:'马斯洛需要层次理论',options:['正确','错误'],answers:[0],explanation:'正确。资料指出生理、安全、社会需要属于低层次需要，主要通过外部条件满足；尊重和自我实现需要属于高层次需要，主要通过内部因素满足。'),
 Question(id:'10-04',chapter:10,type:QType.short,stem:'简述赫茨伯格双因素理论中保健因素与激励因素的区别。',knowledge:'赫茨伯格双因素理论',explanation:'保健因素属于工作环境方面，只能消除不满意，如企业政策、工资水平、工作环境、人际关系和安全等；激励因素属于工作内容方面，是调动积极性的关键，如工作成就感、奖励、发展期望和责任感等。'),
];

class MainPage extends StatefulWidget { const MainPage({super.key}); @override State<MainPage> createState()=>_MainPageState(); }
class _MainPageState extends State<MainPage>{
 int tab=0; Set<String> done={},wrong={},favorites={};
 @override void initState(){super.initState();_load();}
 Future<void> _load()async{final p=await SharedPreferences.getInstance();if(!mounted)return;setState((){done=(p.getStringList('done')??[]).toSet();wrong=(p.getStringList('wrong')??[]).toSet();favorites=(p.getStringList('favorites')??[]).toSet();});}
 Future<void> _save()async{final p=await SharedPreferences.getInstance();await p.setStringList('done',done.toList());await p.setStringList('wrong',wrong.toList());await p.setStringList('favorites',favorites.toList());}
 void _record(Question q,bool correct){setState((){done.add(q.id);if(correct){wrong.remove(q.id);}else{wrong.add(q.id);}});_save();}
 void _open(Chapter c)=>Navigator.push(context,MaterialPageRoute(builder:(_)=>ChapterPage(chapter:c,done:done,wrong:wrong,onRecord:_record)));
 @override Widget build(BuildContext context){
 final pages=[
  HomeTab(done:done.length,wrong:wrong.length,onTab:(v)=>setState(()=>tab=v),onOpen:_open,onRecord:_record),
  ChaptersTab(onOpen:_open),
  const FlashcardsTab(),
  ReviewTab(wrongIds:wrong,onOpenQuestion:(q)=>Navigator.push(context,MaterialPageRoute(builder:(_)=>PracticePage(items:[q],onRecord:_record)))),
  ProfileTab(done:done.length,wrong:wrong.length,favorites:favorites.length),
 ];
 return Scaffold(body:IndexedStack(index:tab,children:pages),bottomNavigationBar:NavigationBar(selectedIndex:tab,onDestinationSelected:(v)=>setState(()=>tab=v),destinations:const[
  NavigationDestination(icon:Icon(Icons.home_outlined),label:'首页'),NavigationDestination(icon:Icon(Icons.menu_book_outlined),label:'章节'),
  NavigationDestination(icon:Icon(Icons.style_outlined),label:'背诵'),NavigationDestination(icon:Icon(Icons.assignment_outlined),label:'错题'),
  NavigationDestination(icon:Icon(Icons.person_outline),label:'我的'),
 ]));
 }
}

class HomeTab extends StatelessWidget{
 final int done,wrong;final ValueChanged<int> onTab;final ValueChanged<Chapter> onOpen;final void Function(Question,bool) onRecord;
 const HomeTab({super.key,required this.done,required this.wrong,required this.onTab,required this.onOpen,required this.onRecord});
 @override Widget build(BuildContext context)=>SafeArea(child:ListView(padding:const EdgeInsets.all(20),children:[
 const Text('管理学 · 考试通',style:TextStyle(fontSize:22,fontWeight:FontWeight.w800)),
 const SizedBox(height:18),Container(padding:const EdgeInsets.all(22),decoration:BoxDecoration(gradient:const LinearGradient(colors:[Color(0xFF234EA9),Color(0xFF5788E5)]),borderRadius:BorderRadius.circular(22)),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
 const Text('每天进步一点点',style:TextStyle(color:Colors.white,fontSize:22,fontWeight:FontWeight.bold)),const SizedBox(height:8),
 const Text('2019年版《管理学》学习与刷题',style:TextStyle(color:Colors.white70)),const SizedBox(height:18),
 Text('已练习 $done 题    待复习 $wrong 题',style:const TextStyle(color:Colors.white)),
 ])),
 const SizedBox(height:22),const Text('学习入口',style:TextStyle(fontSize:18,fontWeight:FontWeight.bold)),const SizedBox(height:12),
 GridView.count(shrinkWrap:true,physics:const NeverScrollableScrollPhysics(),crossAxisCount:2,crossAxisSpacing:12,mainAxisSpacing:12,childAspectRatio:1.65,children:[
 _Feature(icon:Icons.menu_book,title:'章节学习',subtitle:'按教材顺序学习',onTap:()=>onTab(1)),
 _Feature(icon:Icons.style,title:'知识背诵',subtitle:'重点概念记忆',onTap:()=>onTab(2)),
 _Feature(icon:Icons.quiz,title:'全部练习',subtitle:'单选、多选、判断、简答',onTap:()=>Navigator.push(context,MaterialPageRoute(builder:(_)=>PracticePage(items:questions,onRecord:onRecord)))),
 _Feature(icon:Icons.history,title:'错题复习',subtitle:'回顾易错知识点',onTap:()=>onTab(3)),
 ]),
 const SizedBox(height:20),Row(mainAxisAlignment:MainAxisAlignment.spaceBetween,children:[const Text('教材章节',style:TextStyle(fontSize:18,fontWeight:FontWeight.bold)),TextButton(onPressed:()=>onTab(1),child:const Text('全部章节'))]),
 ...chapters.take(4).map((c)=>_ChapterTile(chapter:c,count:questions.where((q)=>q.chapter==c.id).length,onTap:()=>onOpen(c))),
 const Text('题目根据资料已核对页面整理，后续会继续补全各章剩余考点。',style:TextStyle(color:Colors.grey,fontSize:12)),
 ]));
}

class ChaptersTab extends StatelessWidget{
 final ValueChanged<Chapter> onOpen;const ChaptersTab({super.key,required this.onOpen});
 @override Widget build(BuildContext context)=>SafeArea(child:ListView(padding:const EdgeInsets.all(20),children:[
 const Text('教材章节',style:TextStyle(fontSize:25,fontWeight:FontWeight.bold)),const SizedBox(height:6),const Text('按2019年版《管理学》资料顺序组织'),
 const SizedBox(height:14),...chapters.map((c)=>_ChapterTile(chapter:c,count:questions.where((q)=>q.chapter==c.id).length,onTap:()=>onOpen(c))),
 ]));
}

class ChapterPage extends StatelessWidget{
 final Chapter chapter;final Set<String> done,wrong;final void Function(Question,bool) onRecord;
 const ChapterPage({super.key,required this.chapter,required this.done,required this.wrong,required this.onRecord});
 @override Widget build(BuildContext context){
 final qs=questions.where((q)=>q.chapter==chapter.id).toList();
 return Scaffold(appBar:AppBar(title:Text(chapter.title)),body:ListView(padding:const EdgeInsets.all(20),children:[
 Container(padding:const EdgeInsets.all(20),decoration:BoxDecoration(color:const Color(0xFFEAF0FF),borderRadius:BorderRadius.circular(20)),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
 Text(chapter.id==0?'绪论':'第${chapter.id}章',style:const TextStyle(color:Color(0xFF315FCB),fontWeight:FontWeight.bold)),const SizedBox(height:8),
 Text(chapter.title,style:const TextStyle(fontSize:22,fontWeight:FontWeight.bold)),const SizedBox(height:10),
 Text('已整理 ${qs.length} 道练习题 · 已完成 ${qs.where((q)=>done.contains(q.id)).length} 道'),
 ])),
 const SizedBox(height:16),
 if(qs.isNotEmpty)FilledButton.icon(onPressed:()=>Navigator.push(context,MaterialPageRoute(builder:(_)=>PracticePage(items:qs,onRecord:onRecord))),icon:const Icon(Icons.play_arrow),label:const Text('开始本章练习')),
 ...qs.map((q)=>Card(child:ListTile(title:Text(q.stem,maxLines:2,overflow:TextOverflow.ellipsis),subtitle:Text('${typeName(q.type)} · ${q.knowledge}'),trailing:Icon(done.contains(q.id)?Icons.check_circle:Icons.chevron_right,color:done.contains(q.id)?Colors.green:null),onTap:()=>Navigator.push(context,MaterialPageRoute(builder:(_)=>PracticePage(items:[q],onRecord:onRecord)))))),
 const SizedBox(height:8),const Text('说明：当前题目根据资料已核对页面整理；后续会补充更多题目及章节余下页面内容。',style:TextStyle(color:Colors.grey,fontSize:12)),
 ]));
 }
}

class PracticePage extends StatefulWidget{
 final List<Question> items;final void Function(Question,bool) onRecord;
 const PracticePage({super.key,required this.items,required this.onRecord});
 @override State<PracticePage> createState()=>_PracticePageState();
}
class _PracticePageState extends State<PracticePage>{
 int index=0;Set<int> selected={};bool submitted=false;final answer=TextEditingController();
 @override void dispose(){answer.dispose();super.dispose();}
 @override Widget build(BuildContext context){
 if(widget.items.isEmpty)return const Scaffold(body:Center(child:Text('暂无题目')));
 final q=widget.items[index];final ok=selected.length==q.answers.length&&selected.containsAll(q.answers);
 return Scaffold(appBar:AppBar(title:Text('${typeName(q.type)} · ${index+1}/${widget.items.length}')),body:ListView(padding:const EdgeInsets.all(20),children:[
 LinearProgressIndicator(value:(index+1)/widget.items.length),const SizedBox(height:20),
 Text(q.knowledge,style:const TextStyle(color:Color(0xFF315FCB),fontWeight:FontWeight.bold)),const SizedBox(height:10),
 Text(q.stem,style:const TextStyle(fontSize:21,fontWeight:FontWeight.bold,height:1.45)),const SizedBox(height:18),
 if(q.type==QType.short)TextField(controller:answer,minLines:4,maxLines:8,decoration:const InputDecoration(hintText:'写下你的答案…',border:OutlineInputBorder(),filled:true,fillColor:Colors.white))
 else ...q.options.asMap().entries.map((e)=>Card(color:submitted&&q.answers.contains(e.key)?const Color(0xFFE8F7EE):Colors.white,child:q.type==QType.multiple?CheckboxListTile(value:selected.contains(e.key),onChanged:submitted?null:(v)=>setState(()=>v==true?selected.add(e.key):selected.remove(e.key)),title:Text(e.value),controlAffinity:ListTileControlAffinity.leading):RadioListTile<int>(value:e.key,groupValue:selected.isEmpty?null:selected.first,onChanged:submitted?null:(v)=>setState(()=>selected={v!}),title:Text(e.value)))),
 const SizedBox(height:12),
 if(submitted)Container(padding:const EdgeInsets.all(16),decoration:BoxDecoration(color:const Color(0xFFEAF8F0),borderRadius:BorderRadius.circular(16)),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
 Text(q.type==QType.short?'参考答案':(ok?'回答正确':'正确答案：${q.answers.map((i)=>q.options[i]).join('、')}'),style:const TextStyle(fontWeight:FontWeight.bold,color:Color(0xFF20834C))),
 const SizedBox(height:8),Text(q.explanation),
 ])),
 if(!submitted)FilledButton(onPressed:()=>setState(()=>submitted=true),child:const Text('提交答案'))
 else FilledButton(onPressed:(){
 widget.onRecord(q,q.type==QType.short?true:ok);
 if(index<widget.items.length-1){setState((){index++;selected={};submitted=false;answer.clear();});}else{Navigator.pop(context);}
 },child:Text(index<widget.items.length-1?'下一题':'完成练习')),
 ]));
 }
}

class FlashcardsTab extends StatefulWidget{const FlashcardsTab({super.key});@override State<FlashcardsTab> createState()=>_FlashcardsTabState();}
class _FlashcardsTabState extends State<FlashcardsTab>{
 int index=0;bool reveal=false;
 final cards=const [
 ['组织的双重含义是什么？','作为动词是管理的基本职能；作为名词是为实现共同目标而结合起来协同行动的集合体。'],
 ['管理工作的五大内容是什么？','决策、组织、领导、控制、创新。'],
 ['法约尔的管理五要素是什么？','计划、组织、指挥、协调、控制。'],
 ['决策过程的六个阶段是什么？','识别问题、诊断原因、确定目标、制定备选方案、评价选择方案、实施和监督。'],
 ['PEST分析包括什么？','政治与法律环境（P）、经济环境（E）、社会与文化环境（S）、技术环境（T）。'],
 ['SWOT分析包括什么？','优势（S）、劣势（W）、机会（O）、威胁（T）。'],
 ['PDCA循环的四个步骤是什么？','P计划、D实施、C检查、A改进。'],
 ['组织设计的五项原则是什么？','目标一致原则、分工与协作原则、有效管理幅度原则、权责对等原则、柔性经济原则。'],
 ['组织文化的三层构成是什么？','物质层、制度层、精神层；精神层是核心文化。'],
 ['领导权力的五种来源是什么？','奖励权力、强制权力、法定权力、参照权力、专家权力。'],
 ['激励理论按研究侧重点分为哪三类？','行为基础理论、过程激励理论和行为强化理论。'],
 ];
 @override Widget build(BuildContext context){final c=cards[index];return SafeArea(child:Padding(padding:const EdgeInsets.all(20),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
 const Text('知识背诵',style:TextStyle(fontSize:25,fontWeight:FontWeight.bold)),const SizedBox(height:6),const Text('先回忆，再翻面核对',style:TextStyle(color:Colors.grey)),
 const SizedBox(height:20),Text('第${index+1} / ${cards.length}张',style:const TextStyle(color:Color(0xFF315FCB))),
 const SizedBox(height:12),Expanded(child:GestureDetector(onTap:()=>setState(()=>reveal=!reveal),child:Container(width:double.infinity,padding:const EdgeInsets.all(24),decoration:BoxDecoration(color:Colors.white,borderRadius:BorderRadius.circular(24)),child:Column(mainAxisAlignment:MainAxisAlignment.center,children:[
 const Icon(Icons.style,color:Color(0xFF315FCB),size:36),const SizedBox(height:20),Text(reveal?'参考答案':'问题',style:const TextStyle(color:Colors.grey)),const SizedBox(height:14),
 Text(c[reveal?1:0],textAlign:TextAlign.center,style:const TextStyle(fontSize:21,fontWeight:FontWeight.bold,height:1.5)),const SizedBox(height:20),const Text('点击卡片翻面',style:TextStyle(color:Colors.grey,fontSize:12)),
 ])))),
 const SizedBox(height:16),Row(children:[
 Expanded(child:OutlinedButton(onPressed:index==0?null:()=>setState((){index--;reveal=false;}),child:const Text('上一张'))),const SizedBox(width:12),
 Expanded(child:FilledButton(onPressed:()=>setState((){index=(index+1)%cards.length;reveal=false;}),child:const Text('下一张'))),
 ]),
 ])));}
}

class ReviewTab extends StatelessWidget{
 final Set<String> wrongIds;final ValueChanged<Question> onOpenQuestion;
 const ReviewTab({super.key,required this.wrongIds,required this.onOpenQuestion});
 @override Widget build(BuildContext context){final items=questions.where((q)=>wrongIds.contains(q.id)).toList();return SafeArea(child:ListView(padding:const EdgeInsets.all(20),children:[
 const Text('错题复习',style:TextStyle(fontSize:25,fontWeight:FontWeight.bold)),const SizedBox(height:14),
 if(items.isEmpty)const _InfoCard(title:'暂时没有错题',detail:'练习中答错的客观题会自动收录到这里。'),
 ...items.map((q)=>Card(child:ListTile(title:Text(q.stem),subtitle:Text(q.knowledge),trailing:const Icon(Icons.chevron_right),onTap:()=>onOpenQuestion(q)))),
 ]));}
}

class ProfileTab extends StatelessWidget{
 final int done,wrong,favorites;const ProfileTab({super.key,required this.done,required this.wrong,required this.favorites});
 @override Widget build(BuildContext context)=>SafeArea(child:ListView(padding:const EdgeInsets.all(20),children:[
 const Text('我的学习',style:TextStyle(fontSize:25,fontWeight:FontWeight.bold)),const SizedBox(height:18),
 Card(child:Padding(padding:const EdgeInsets.all(20),child:Row(mainAxisAlignment:MainAxisAlignment.spaceAround,children:[
 _Stat(value:'$done',label:'累计练习'),_Stat(value:'$wrong',label:'错题数量'),_Stat(value:'$favorites',label:'收藏题目'),
 ]))),
 const SizedBox(height:16),const _InfoCard(title:'永久免费 · 本地学习',detail:'不含广告、会员、订阅或内购。学习记录保存在本机，无需注册账号。'),
 const Center(child:Text('版本 0.2.0 · 题库持续更新',style:TextStyle(color:Colors.grey,fontSize:12))),
 ]));
}

class _Feature extends StatelessWidget{
 final IconData icon;final String title,subtitle;final VoidCallback onTap;
 const _Feature({required this.icon,required this.title,required this.subtitle,required this.onTap});
 @override Widget build(BuildContext context)=>InkWell(onTap:onTap,borderRadius:BorderRadius.circular(18),child:Container(padding:const EdgeInsets.all(15),decoration:BoxDecoration(color:Colors.white,borderRadius:BorderRadius.circular(18)),child:Column(crossAxisAlignment:CrossAxisAlignment.start,mainAxisAlignment:MainAxisAlignment.center,children:[
 Icon(icon,color:const Color(0xFF315FCB),size:26),const SizedBox(height:8),Text(title,style:const TextStyle(fontWeight:FontWeight.bold)),Text(subtitle,style:const TextStyle(color:Colors.grey,fontSize:11)),
 ])));
}
class _ChapterTile extends StatelessWidget{
 final Chapter chapter;final int count;final VoidCallback onTap;
 const _ChapterTile({required this.chapter,required this.count,required this.onTap});
 @override Widget build(BuildContext context)=>Card(child:ListTile(onTap:onTap,leading:CircleAvatar(backgroundColor:const Color(0xFFEAF0FF),child:Text(chapter.id==0?'绪':'${chapter.id}',style:const TextStyle(color:Color(0xFF315FCB)))),title:Text(chapter.title,style:const TextStyle(fontWeight:FontWeight.w600)),subtitle:Text('$count 道练习题'),trailing:const Icon(Icons.chevron_right)));
}
class _InfoCard extends StatelessWidget{
 final String title,detail;const _InfoCard({required this.title,required this.detail});
 @override Widget build(BuildContext context)=>Container(margin:const EdgeInsets.only(bottom:12),padding:const EdgeInsets.all(18),decoration:BoxDecoration(color:Colors.white,borderRadius:BorderRadius.circular(18)),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
 Text(title,style:const TextStyle(fontWeight:FontWeight.bold,fontSize:16)),const SizedBox(height:8),Text(detail,style:const TextStyle(color:Colors.black54,height:1.5)),
 ]));
}
class _Stat extends StatelessWidget{
 final String value,label;const _Stat({required this.value,required this.label});
 @override Widget build(BuildContext context)=>Column(children:[Text(value,style:const TextStyle(fontSize:24,fontWeight:FontWeight.bold,color:Color(0xFF315FCB))),Text(label,style:const TextStyle(color:Colors.grey,fontSize:12))]);
}
String typeName(QType t)=>switch(t){QType.single=>'单选题',QType.multiple=>'多选题',QType.judge=>'判断题',QType.short=>'简答题'};
