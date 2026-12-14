CREATE TABLE IF NOT EXISTS tang_poems (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    num INTEGER DEFAULT 0,
    title TEXT NOT NULL,
    author TEXT NOT NULL,
    dynasty TEXT DEFAULT '唐',
    grade TEXT DEFAULT '',
    content TEXT NOT NULL,
    pinyin TEXT DEFAULT '',
    katakana TEXT DEFAULT '',
    chars TEXT DEFAULT '[]',
    note TEXT DEFAULT '',
    ja_note TEXT DEFAULT '',
    tip TEXT DEFAULT '',
    sort INTEGER DEFAULT 0,
    created_at TEXT DEFAULT CURRENT_TIMESTAMP,
    updated_at TEXT DEFAULT CURRENT_TIMESTAMP
);
CREATE INDEX IF NOT EXISTS idx_tang_poems_grade ON tang_poems (grade);
CREATE INDEX IF NOT EXISTS idx_tang_poems_title ON tang_poems (title);
INSERT OR IGNORE INTO menus (id, parent_id, title, name, path, component, icon, type, perm, sort) VALUES (126, 0, '拼音片假名', 'PinyinKatakana', '/pinyin-katakana', '', 'Notebook', 0, '', 19);
INSERT OR IGNORE INTO role_menus (menu_id, role_id) VALUES (126, 1);
INSERT OR IGNORE INTO menus (id, parent_id, title, name, path, component, icon, type, perm, sort) VALUES (127, 126, '唐诗学习', 'PinyinKatakanaPoems', '/pinyin-katakana/poems', 'pinyin-katakana/poems/index', 'Reading', 1, '', 1);
INSERT OR IGNORE INTO role_menus (menu_id, role_id) VALUES (127, 1);
INSERT OR IGNORE INTO menus (id, parent_id, title, name, path, component, icon, type, perm, sort) VALUES (128, 126, '拼音转换', 'PinyinKatakanaConverter', '/pinyin-katakana/converter', 'pinyin-katakana/converter/index', 'MagicStick', 1, '', 2);
INSERT OR IGNORE INTO role_menus (menu_id, role_id) VALUES (128, 1);
INSERT OR IGNORE INTO menus (id, parent_id, title, name, path, component, icon, type, perm, sort) VALUES (129, 126, '内容管理', 'PinyinKatakanaManage', '/pinyin-katakana/manage', 'pinyin-katakana/manage/index', 'EditPen', 1, 'pinyin-katakana:list', 3);
INSERT OR IGNORE INTO role_menus (menu_id, role_id) VALUES (129, 1);
INSERT OR IGNORE INTO menus (id, parent_id, title, name, path, component, icon, type, perm, sort) VALUES (130, 129, '新增内容', '', '', '', '', 2, 'pinyin-katakana:create', 1);
INSERT OR IGNORE INTO role_menus (menu_id, role_id) VALUES (130, 1);
INSERT OR IGNORE INTO menus (id, parent_id, title, name, path, component, icon, type, perm, sort) VALUES (131, 129, '编辑内容', '', '', '', '', 2, 'pinyin-katakana:update', 2);
INSERT OR IGNORE INTO role_menus (menu_id, role_id) VALUES (131, 1);
INSERT OR IGNORE INTO menus (id, parent_id, title, name, path, component, icon, type, perm, sort) VALUES (132, 129, '删除内容', '', '', '', '', 2, 'pinyin-katakana:delete', 3);
INSERT OR IGNORE INTO role_menus (menu_id, role_id) VALUES (132, 1);
INSERT INTO tang_poems (num, title, author, dynasty, grade, content, pinyin, katakana, chars, note, ja_note, tip, sort) SELECT 1, '咏鹅', '骆宾王', '唐', '一年级上册', '鹅鹅鹅
曲项向天歌
白毛浮绿水
红掌拨清波', 'é é é
qū xiàng xiàng tiān gē
bái máo fú lǜ shuǐ
hóng zhǎng bō qīng bō', 'エー エー エー
チュー シヤン シヤン ティエン ゲー
バイ マオ フー リュー シュイ
ホン ジャン ボー チン ボー', '[{"c":"鹅","p":"é","k":"エー","tone":2,"punct":false},{"c":"鹅","p":"é","k":"エー","tone":2,"punct":false},{"c":"鹅","p":"é","k":"エー","tone":2,"punct":false},{"c":"曲","p":"qū","k":"チュー","tone":1,"punct":false},{"c":"项","p":"xiàng","k":"シヤン","tone":4,"punct":false},{"c":"向","p":"xiàng","k":"シヤン","tone":4,"punct":false},{"c":"天","p":"tiān","k":"ティエン","tone":1,"punct":false},{"c":"歌","p":"gē","k":"ゲー","tone":1,"punct":false},{"c":"白","p":"bái","k":"バイ","tone":2,"punct":false},{"c":"毛","p":"máo","k":"マオ","tone":2,"punct":false},{"c":"浮","p":"fú","k":"フー","tone":2,"punct":false},{"c":"绿","p":"lǜ","k":"リュー","tone":4,"punct":false},{"c":"水","p":"shuǐ","k":"シュイ","tone":3,"punct":false},{"c":"红","p":"hóng","k":"ホン","tone":2,"punct":false},{"c":"掌","p":"zhǎng","k":"ジャン","tone":3,"punct":false},{"c":"拨","p":"bō","k":"ボー","tone":1,"punct":false},{"c":"清","p":"qīng","k":"チン","tone":1,"punct":false},{"c":"波","p":"bō","k":"ボー","tone":1,"punct":false}]', '鹅呀，鹅呀，鹅，它弯着长长的脖子，仰起头对着湛蓝的天空高声歌唱。那雪白的羽毛轻轻漂浮在碧绿碧绿的水面上，鲜红的脚掌像小船的桨一样，在水里自由自在地拨动着清澈的水波，红白绿相映，画面格外活泼美丽。', 'ガチョウよ、ガチョウよ、ガチョウよ。長い首を曲げて、青空に向かって高らかに歌っている。白い羽毛が緑の水面に浮かび、赤い足蹼が水をかいて、さざ波を立てている。白・緑・赤のコントラストが鮮やかで、生き生きとした光景だ。', '相传为骆宾王七岁所作。「曲项」指弯着脖子，「拨」读 bō，全诗色彩鲜明，充满童趣。', 1 WHERE NOT EXISTS (SELECT 1 FROM tang_poems WHERE title = '咏鹅' AND author = '骆宾王');
INSERT INTO tang_poems (num, title, author, dynasty, grade, content, pinyin, katakana, chars, note, ja_note, tip, sort) SELECT 2, '悯农·其二', '李绅', '唐', '一年级上册', '锄禾日当午
汗滴禾下土
谁知盘中餐
粒粒皆辛苦', 'chú hé rì dāng wǔ
hàn dī hé xià tǔ
shéi zhī pán zhōng cān
lì lì jiē xīn kǔ', 'チウー ヘー ル ダン ウ
ハン ディー ヘー シヤ トゥ
シェイ ジ パン ジョン ツァン
リ リ ジエ シン ク', '[{"c":"锄","p":"chú","k":"チウー","tone":2,"punct":false},{"c":"禾","p":"hé","k":"ヘー","tone":2,"punct":false},{"c":"日","p":"rì","k":"ル","tone":4,"punct":false},{"c":"当","p":"dāng","k":"ダン","tone":1,"punct":false},{"c":"午","p":"wǔ","k":"ウ","tone":3,"punct":false},{"c":"汗","p":"hàn","k":"ハン","tone":4,"punct":false},{"c":"滴","p":"dī","k":"ディー","tone":1,"punct":false},{"c":"禾","p":"hé","k":"ヘー","tone":2,"punct":false},{"c":"下","p":"xià","k":"シヤ","tone":4,"punct":false},{"c":"土","p":"tǔ","k":"トゥ","tone":3,"punct":false},{"c":"谁","p":"shéi","k":"シェイ","tone":2,"punct":false},{"c":"知","p":"zhī","k":"ジ","tone":1,"punct":false},{"c":"盘","p":"pán","k":"パン","tone":2,"punct":false},{"c":"中","p":"zhōng","k":"ジョン","tone":1,"punct":false},{"c":"餐","p":"cān","k":"ツァン","tone":1,"punct":false},{"c":"粒","p":"lì","k":"リ","tone":4,"punct":false},{"c":"粒","p":"lì","k":"リ","tone":4,"punct":false},{"c":"皆","p":"jiē","k":"ジエ","tone":1,"punct":false},{"c":"辛","p":"xīn","k":"シン","tone":1,"punct":false},{"c":"苦","p":"kǔ","k":"ク","tone":3,"punct":false}]', '烈日炎炎的正午，农民还在田里辛勤地锄草松土，汗水一滴滴地落进禾苗下的泥土里。谁能想到我们碗中香喷喷的米饭，每一粒都饱含着农民的辛劳与汗水，实在来之不易，我们应当倍加珍惜粮食，尊重农民的劳动。', '炎天下の正午、農民は畑で草取りと土耕しに勤しみ、汗が一粒また一粒と苗の根元の土に滴っている。誰が思うだろうか、茶碗に盛られた美味しいご飯の一粒一粒に、農民の辛苦と汗が込められていることを。食べ物を大切にしなければならない。', '「餐」读 cān，指饭食；「皆」是都的意思。诗句语言朴实，劝诫人们珍惜粮食、体恤农人。', 2 WHERE NOT EXISTS (SELECT 1 FROM tang_poems WHERE title = '悯农·其二' AND author = '李绅');
INSERT INTO tang_poems (num, title, author, dynasty, grade, content, pinyin, katakana, chars, note, ja_note, tip, sort) SELECT 3, '古朗月行·节选', '李白', '唐', '一年级上册', '小时不识月
呼作白玉盘
又疑瑶台镜
飞在青云端', 'xiǎo shí bù shí yuè
hū zuò bái yù pán
yòu yí yáo tái jìng
fēi zài qīng yún duān', 'シアオ シ ブ シ ユエ
フー ズオ バイ ユ パン
オウ イー ヤオー タイ ジン
フェイ ザイ チン ユン ドゥアン', '[{"c":"小","p":"xiǎo","k":"シアオ","tone":3,"punct":false},{"c":"时","p":"shí","k":"シ","tone":2,"punct":false},{"c":"不","p":"bù","k":"ブ","tone":4,"punct":false},{"c":"识","p":"shí","k":"シ","tone":2,"punct":false},{"c":"月","p":"yuè","k":"ユエ","tone":4,"punct":false},{"c":"呼","p":"hū","k":"フー","tone":1,"punct":false},{"c":"作","p":"zuò","k":"ズオ","tone":4,"punct":false},{"c":"白","p":"bái","k":"バイ","tone":2,"punct":false},{"c":"玉","p":"yù","k":"ユ","tone":4,"punct":false},{"c":"盘","p":"pán","k":"パン","tone":2,"punct":false},{"c":"又","p":"yòu","k":"オウ","tone":4,"punct":false},{"c":"疑","p":"yí","k":"イー","tone":2,"punct":false},{"c":"瑶","p":"yáo","k":"ヤオー","tone":2,"punct":false},{"c":"台","p":"tái","k":"タイ","tone":2,"punct":false},{"c":"镜","p":"jìng","k":"ジン","tone":4,"punct":false},{"c":"飞","p":"fēi","k":"フェイ","tone":1,"punct":false},{"c":"在","p":"zài","k":"ザイ","tone":4,"punct":false},{"c":"青","p":"qīng","k":"チン","tone":1,"punct":false},{"c":"云","p":"yún","k":"ユン","tone":2,"punct":false},{"c":"端","p":"duān","k":"ドゥアン","tone":1,"punct":false}]', '小时候我不认识天上的月亮，把它称作白玉雕成的圆盘。又怀疑那是王母娘娘瑶台上的明镜，飞到了夜空中，悬挂在青云的顶端。诗人用奇特的想象，写出了月亮的洁白、明亮与神秘，充满了孩童天真烂漫的情趣。', '子供の頃、空の月が何か分からず、白玉で作った丸い盆だと呼んでいた。また、西王母の瑶台にある明鏡が、夜の空高く青雲の頂に飛んでいったのではないかと疑った。子供らしい豊かな想像力で、月の白さと明るさ、神秘的な美しさを描いている。', '「识」读 shí，认识；「瑶台」指传说中神仙的居所。节选前四句，想象奇特，童趣盎然。', 3 WHERE NOT EXISTS (SELECT 1 FROM tang_poems WHERE title = '古朗月行·节选' AND author = '李白');
INSERT INTO tang_poems (num, title, author, dynasty, grade, content, pinyin, katakana, chars, note, ja_note, tip, sort) SELECT 4, '风', '李峤', '唐', '一年级上册', '解落三秋叶
能开二月花
过江千尺浪
入竹万竿斜', 'jiě luò sān qiū yè
néng kāi èr yuè huā
guò jiāng qiān chǐ làng
rù zhú wàn gān xié', 'ジエ ルオ サン チウ イエ
ネン カイ アル ユエ フワー
グオ ジヤン チエン チ ラン
ル ジウー ワン ガン シエ', '[{"c":"解","p":"jiě","k":"ジエ","tone":3,"punct":false},{"c":"落","p":"luò","k":"ルオ","tone":4,"punct":false},{"c":"三","p":"sān","k":"サン","tone":1,"punct":false},{"c":"秋","p":"qiū","k":"チウ","tone":1,"punct":false},{"c":"叶","p":"yè","k":"イエ","tone":4,"punct":false},{"c":"能","p":"néng","k":"ネン","tone":2,"punct":false},{"c":"开","p":"kāi","k":"カイ","tone":1,"punct":false},{"c":"二","p":"èr","k":"アル","tone":4,"punct":false},{"c":"月","p":"yuè","k":"ユエ","tone":4,"punct":false},{"c":"花","p":"huā","k":"フワー","tone":1,"punct":false},{"c":"过","p":"guò","k":"グオ","tone":4,"punct":false},{"c":"江","p":"jiāng","k":"ジヤン","tone":1,"punct":false},{"c":"千","p":"qiān","k":"チエン","tone":1,"punct":false},{"c":"尺","p":"chǐ","k":"チ","tone":3,"punct":false},{"c":"浪","p":"làng","k":"ラン","tone":4,"punct":false},{"c":"入","p":"rù","k":"ル","tone":4,"punct":false},{"c":"竹","p":"zhú","k":"ジウー","tone":2,"punct":false},{"c":"万","p":"wàn","k":"ワン","tone":4,"punct":false},{"c":"竿","p":"gān","k":"ガン","tone":1,"punct":false},{"c":"斜","p":"xié","k":"シエ","tone":2,"punct":false}]', '风能吹落深秋时节的树叶，也能吹开早春二月里含苞待放的花朵。它掠过宽阔的江面时，能掀起千尺高的惊涛骇浪；它吹进幽深的竹林时，又能让成千上万根翠竹东倒西歪。全诗没有出现一个风字，却展现出风无穷的力量。', '風は晩秋の紅葉を散らし、早春二月のつぼみを開かせる。広い川面を吹き抜ければ千尺もの高波を立て、深い竹林に吹き込めば、何千本もの青竹を右に左に揺さぶる。風の目に見えない不思議な力を、具体的な自然の情景を通して描き出した名篇である。', '作者李峤读 lǐ qiáo。「解落」即吹落；「斜」按现代普通话统读 xié（古音常读 xiá），此处全篇统一读 xié。', 4 WHERE NOT EXISTS (SELECT 1 FROM tang_poems WHERE title = '风' AND author = '李峤');
INSERT INTO tang_poems (num, title, author, dynasty, grade, content, pinyin, katakana, chars, note, ja_note, tip, sort) SELECT 5, '春晓', '孟浩然', '唐', '一年级下册', '春眠不觉晓
处处闻啼鸟
夜来风雨声
花落知多少', 'chūn mián bù jué xiǎo
chù chù wén tí niǎo
yè lái fēng yǔ shēng
huā luò zhī duō shǎo', 'チュン ミエン ブ ジュエ シアオ
チウ チウ ウェン ティー ニアオ
イエ ライ フェン ユ シェン
フワー ルオ ジ ドゥオー シャオ', '[{"c":"春","p":"chūn","k":"チュン","tone":1,"punct":false},{"c":"眠","p":"mián","k":"ミエン","tone":2,"punct":false},{"c":"不","p":"bù","k":"ブ","tone":4,"punct":false},{"c":"觉","p":"jué","k":"ジュエ","tone":2,"punct":false},{"c":"晓","p":"xiǎo","k":"シアオ","tone":3,"punct":false},{"c":"处","p":"chù","k":"チウ","tone":4,"punct":false},{"c":"处","p":"chù","k":"チウ","tone":4,"punct":false},{"c":"闻","p":"wén","k":"ウェン","tone":2,"punct":false},{"c":"啼","p":"tí","k":"ティー","tone":2,"punct":false},{"c":"鸟","p":"niǎo","k":"ニアオ","tone":3,"punct":false},{"c":"夜","p":"yè","k":"イエ","tone":4,"punct":false},{"c":"来","p":"lái","k":"ライ","tone":2,"punct":false},{"c":"风","p":"fēng","k":"フェン","tone":1,"punct":false},{"c":"雨","p":"yǔ","k":"ユ","tone":3,"punct":false},{"c":"声","p":"shēng","k":"シェン","tone":1,"punct":false},{"c":"花","p":"huā","k":"フワー","tone":1,"punct":false},{"c":"落","p":"luò","k":"ルオ","tone":4,"punct":false},{"c":"知","p":"zhī","k":"ジ","tone":1,"punct":false},{"c":"多","p":"duō","k":"ドゥオー","tone":1,"punct":false},{"c":"少","p":"shǎo","k":"シャオ","tone":3,"punct":false}]', '春天的夜晚睡得格外香甜，不知不觉天已经亮了，到处都能听到鸟儿清脆婉转的啼鸣声。回想昨夜听到的一阵阵风雨交加的声音，不知道有多少娇艳的花朵被风吹落，散落在地上了，令人不禁心生怜惜与惋惜。', '春の夜はぐっすりと眠り、気がつけばすっかり明るくなっていた。あちこちで鳥のさえずりが聞こえる。昨夜は風雨の音が激しかったが、どれほど多くの美しい花びらが散ってしまったのだろうか。春の朝の目覚めと、落花への惜しみを詠んだ詩である。', '「觉」读 jué，此处是感觉之意；「晓」指天亮。全诗语言平易，惜春之情自然流露。', 5 WHERE NOT EXISTS (SELECT 1 FROM tang_poems WHERE title = '春晓' AND author = '孟浩然');
INSERT INTO tang_poems (num, title, author, dynasty, grade, content, pinyin, katakana, chars, note, ja_note, tip, sort) SELECT 6, '赠汪伦', '李白', '唐', '一年级下册', '李白乘舟将欲行
忽闻岸上踏歌声
桃花潭水深千尺
不及汪伦送我情', 'lǐ bái chéng zhōu jiāng yù xíng
hū wén àn shàng tà gē shēng
táo huā tán shuǐ shēn qiān chǐ
bù jí wāng lún sòng wǒ qíng', 'リ バイ チェン ジョウ ジヤン ユ シン
フー ウェン アン シャン タ ゲー シェン
タオ フワー タン シュイ シェン チエン チ
ブ ジー ワン ルン ソン ウォ チン', '[{"c":"李","p":"lǐ","k":"リ","tone":3,"punct":false},{"c":"白","p":"bái","k":"バイ","tone":2,"punct":false},{"c":"乘","p":"chéng","k":"チェン","tone":2,"punct":false},{"c":"舟","p":"zhōu","k":"ジョウ","tone":1,"punct":false},{"c":"将","p":"jiāng","k":"ジヤン","tone":1,"punct":false},{"c":"欲","p":"yù","k":"ユ","tone":4,"punct":false},{"c":"行","p":"xíng","k":"シン","tone":2,"punct":false},{"c":"忽","p":"hū","k":"フー","tone":1,"punct":false},{"c":"闻","p":"wén","k":"ウェン","tone":2,"punct":false},{"c":"岸","p":"àn","k":"アン","tone":4,"punct":false},{"c":"上","p":"shàng","k":"シャン","tone":4,"punct":false},{"c":"踏","p":"tà","k":"タ","tone":4,"punct":false},{"c":"歌","p":"gē","k":"ゲー","tone":1,"punct":false},{"c":"声","p":"shēng","k":"シェン","tone":1,"punct":false},{"c":"桃","p":"táo","k":"タオ","tone":2,"punct":false},{"c":"花","p":"huā","k":"フワー","tone":1,"punct":false},{"c":"潭","p":"tán","k":"タン","tone":2,"punct":false},{"c":"水","p":"shuǐ","k":"シュイ","tone":3,"punct":false},{"c":"深","p":"shēn","k":"シェン","tone":1,"punct":false},{"c":"千","p":"qiān","k":"チエン","tone":1,"punct":false},{"c":"尺","p":"chǐ","k":"チ","tone":3,"punct":false},{"c":"不","p":"bù","k":"ブ","tone":4,"punct":false},{"c":"及","p":"jí","k":"ジー","tone":2,"punct":false},{"c":"汪","p":"wāng","k":"ワン","tone":1,"punct":false},{"c":"伦","p":"lún","k":"ルン","tone":2,"punct":false},{"c":"送","p":"sòng","k":"ソン","tone":4,"punct":false},{"c":"我","p":"wǒ","k":"ウォ","tone":3,"punct":false},{"c":"情","p":"qíng","k":"チン","tone":2,"punct":false}]', '李白乘坐小船即将启程离开，忽然听到岸上传来阵阵踏着节拍唱歌的声音，原来是好友汪伦赶来送行。纵然桃花潭的水有千尺那么深，也比不上汪伦赶来送别我的这份深厚真挚的情谊，令人感动不已。', '李白が舟に乗り、まさに出発しようとしたとき、突然岸辺から足踏みのリズムに合わせた歌声が聞こえてきた。親友の汪倫が見送りに来てくれたのだ。たとえ桃花潭の水が千尺の深さがあっても、私を見送ってくれる汪倫の深くまごころのこもった友情には及ばない。', '「将欲」即将要；「踏歌」指边唱歌边用脚踏地打节拍；「不及」即比不上。以潭水之深衬托友情之深。', 6 WHERE NOT EXISTS (SELECT 1 FROM tang_poems WHERE title = '赠汪伦' AND author = '李白');
INSERT INTO tang_poems (num, title, author, dynasty, grade, content, pinyin, katakana, chars, note, ja_note, tip, sort) SELECT 7, '静夜思', '李白', '唐', '一年级下册', '床前明月光
疑是地上霜
举头望明月
低头思故乡', 'chuáng qián míng yuè guāng
yí shì dì shàng shuāng
jǔ tóu wàng míng yuè
dī tóu sī gù xiāng', 'チュアン チエン ミン ユエ グアン
イー シ ディ シャン シュアン
ジュ トウ ワン ミン ユエ
ディー トウ ス グ シヤン', '[{"c":"床","p":"chuáng","k":"チュアン","tone":2,"punct":false},{"c":"前","p":"qián","k":"チエン","tone":2,"punct":false},{"c":"明","p":"míng","k":"ミン","tone":2,"punct":false},{"c":"月","p":"yuè","k":"ユエ","tone":4,"punct":false},{"c":"光","p":"guāng","k":"グアン","tone":1,"punct":false},{"c":"疑","p":"yí","k":"イー","tone":2,"punct":false},{"c":"是","p":"shì","k":"シ","tone":4,"punct":false},{"c":"地","p":"dì","k":"ディ","tone":4,"punct":false},{"c":"上","p":"shàng","k":"シャン","tone":4,"punct":false},{"c":"霜","p":"shuāng","k":"シュアン","tone":1,"punct":false},{"c":"举","p":"jǔ","k":"ジュ","tone":3,"punct":false},{"c":"头","p":"tóu","k":"トウ","tone":2,"punct":false},{"c":"望","p":"wàng","k":"ワン","tone":4,"punct":false},{"c":"明","p":"míng","k":"ミン","tone":2,"punct":false},{"c":"月","p":"yuè","k":"ユエ","tone":4,"punct":false},{"c":"低","p":"dī","k":"ディー","tone":1,"punct":false},{"c":"头","p":"tóu","k":"トウ","tone":2,"punct":false},{"c":"思","p":"sī","k":"ス","tone":1,"punct":false},{"c":"故","p":"gù","k":"グ","tone":4,"punct":false},{"c":"乡","p":"xiāng","k":"シヤン","tone":1,"punct":false}]', '明亮的月光洒在床前，好像地上泛起了一层白霜。我禁不住抬起头来，看那天窗外空中的一轮明月，不由得低头沉思，想起远方的家乡。客居他乡的游子，在这样寂静的深夜里，怎能不思念故土与亲人。', '床の前に明るい月光が差し込み、地上に霜が降りたかのようだ。思わず頭を上げて窓外の満月を眺め、ふとうつむいて故郷を懐かしく思う。他郷で暮らす旅人にとって、こんな静かな夜に故郷や家族を思わずにはいられない。', '「疑」是好像的意思；「举头」即抬头。全诗语言清新朴素，抒发游子思乡之情。', 7 WHERE NOT EXISTS (SELECT 1 FROM tang_poems WHERE title = '静夜思' AND author = '李白');
INSERT INTO tang_poems (num, title, author, dynasty, grade, content, pinyin, katakana, chars, note, ja_note, tip, sort) SELECT 8, '寻隐者不遇', '贾岛', '唐', '一年级下册', '松下问童子
言师采药去
只在此山中
云深不知处', 'sōng xià wèn tóng zǐ
yán shī cǎi yào qù
zhǐ zài cǐ shān zhōng
yún shēn bù zhī chù', 'ソン シヤ ウェン トン ズ
イエン シ ツァイ ヤオ チュ
ジ ザイ ツ シャン ジョン
ユン シェン ブ ジ チウ', '[{"c":"松","p":"sōng","k":"ソン","tone":1,"punct":false},{"c":"下","p":"xià","k":"シヤ","tone":4,"punct":false},{"c":"问","p":"wèn","k":"ウェン","tone":4,"punct":false},{"c":"童","p":"tóng","k":"トン","tone":2,"punct":false},{"c":"子","p":"zǐ","k":"ズ","tone":3,"punct":false},{"c":"言","p":"yán","k":"イエン","tone":2,"punct":false},{"c":"师","p":"shī","k":"シ","tone":1,"punct":false},{"c":"采","p":"cǎi","k":"ツァイ","tone":3,"punct":false},{"c":"药","p":"yào","k":"ヤオ","tone":4,"punct":false},{"c":"去","p":"qù","k":"チュ","tone":4,"punct":false},{"c":"只","p":"zhǐ","k":"ジ","tone":3,"punct":false},{"c":"在","p":"zài","k":"ザイ","tone":4,"punct":false},{"c":"此","p":"cǐ","k":"ツ","tone":3,"punct":false},{"c":"山","p":"shān","k":"シャン","tone":1,"punct":false},{"c":"中","p":"zhōng","k":"ジョン","tone":1,"punct":false},{"c":"云","p":"yún","k":"ユン","tone":2,"punct":false},{"c":"深","p":"shēn","k":"シェン","tone":1,"punct":false},{"c":"不","p":"bù","k":"ブ","tone":4,"punct":false},{"c":"知","p":"zhī","k":"ジ","tone":1,"punct":false},{"c":"处","p":"chù","k":"チウ","tone":4,"punct":false}]', '我在苍翠的松树下询问隐者的小徒弟，他说师父已经出门采药去了。徒弟还告诉我，师父就在这座大山之中，可是山上云雾缭绕、林深草密，谁也不知道他具体在什么地方，寻访者不禁感到有些失落与怅惘。', '青々とした松の下で隠者の弟子に尋ねると、師匠は薬草を採りに出かけたとのことだった。弟子は続けて、師匠はこの山の中にいると言うが、山は霧が深く立ち込め、誰も正確な居場所は分からない。尋ねてきた人の残念な気持ちが伝わってくる。', '「言」是回答、说的意思；「云深」指云雾缭绕。全诗一问三答，简净中寓有寻隐不遇的怅惘。', 8 WHERE NOT EXISTS (SELECT 1 FROM tang_poems WHERE title = '寻隐者不遇' AND author = '贾岛');
INSERT INTO tang_poems (num, title, author, dynasty, grade, content, pinyin, katakana, chars, note, ja_note, tip, sort) SELECT 9, '池上', '白居易', '唐', '一年级下册', '小娃撑小艇
偷采白莲回
不解藏踪迹
浮萍一道开', 'xiǎo wá chēng xiǎo tǐng
tōu cǎi bái lián huí
bù jiě cáng zōng jì
fú píng yí dào kāi', 'シアオ ワー チェン シアオ ティン
トウ ツァイ バイ リエン フイ
ブ ジエ ツァン ゾン ジ
フー ピン イー ダオ カイ', '[{"c":"小","p":"xiǎo","k":"シアオ","tone":3,"punct":false},{"c":"娃","p":"wá","k":"ワー","tone":2,"punct":false},{"c":"撑","p":"chēng","k":"チェン","tone":1,"punct":false},{"c":"小","p":"xiǎo","k":"シアオ","tone":3,"punct":false},{"c":"艇","p":"tǐng","k":"ティン","tone":3,"punct":false},{"c":"偷","p":"tōu","k":"トウ","tone":1,"punct":false},{"c":"采","p":"cǎi","k":"ツァイ","tone":3,"punct":false},{"c":"白","p":"bái","k":"バイ","tone":2,"punct":false},{"c":"莲","p":"lián","k":"リエン","tone":2,"punct":false},{"c":"回","p":"huí","k":"フイ","tone":2,"punct":false},{"c":"不","p":"bù","k":"ブ","tone":4,"punct":false},{"c":"解","p":"jiě","k":"ジエ","tone":3,"punct":false},{"c":"藏","p":"cáng","k":"ツァン","tone":2,"punct":false},{"c":"踪","p":"zōng","k":"ゾン","tone":1,"punct":false},{"c":"迹","p":"jì","k":"ジ","tone":4,"punct":false},{"c":"浮","p":"fú","k":"フー","tone":2,"punct":false},{"c":"萍","p":"píng","k":"ピン","tone":2,"punct":false},{"c":"一","p":"yí","k":"イー","tone":2,"punct":false},{"c":"道","p":"dào","k":"ダオ","tone":4,"punct":false},{"c":"开","p":"kāi","k":"カイ","tone":1,"punct":false}]', '一个天真活泼的小孩撑着小船，偷偷地去池塘里采了白莲花回来。他高兴得不知如何隐藏自己的踪迹，小船划过水面，把原本密密层层铺满水面的浮萍，分开了一道清清楚楚的水路，孩子的天真可爱跃然纸上。', 'いたずら好きな子供が小さな舟を漕ぎ、こっそり池で白蓮の花を摘んで帰ってきた。彼は足跡を隠す術も知らず、舟が水面を進むにつれ、びっしりと浮かんでいた浮萍が左右に分かれ、はっきりとした水の道ができた。子供の無邪気さが愛らしい。', '「小娃」指小孩子；「解」读 jiě，懂得；「踪迹」指小船划过后浮萍分开留下的痕迹。', 9 WHERE NOT EXISTS (SELECT 1 FROM tang_poems WHERE title = '池上' AND author = '白居易');
INSERT INTO tang_poems (num, title, author, dynasty, grade, content, pinyin, katakana, chars, note, ja_note, tip, sort) SELECT 10, '登鹳雀楼', '王之涣', '唐', '二年级上册', '白日依山尽
黄河入海流
欲穷千里目
更上一层楼', 'bái rì yī shān jìn
huáng hé rù hǎi liú
yù qióng qiān lǐ mù
gèng shàng yì céng lóu', 'バイ ル イー シャン ジン
フアン ヘー ル ハイ リウ
ユ チョン チエン リ ム
ゲン シャン イ ツェン ロウ', '[{"c":"白","p":"bái","k":"バイ","tone":2,"punct":false},{"c":"日","p":"rì","k":"ル","tone":4,"punct":false},{"c":"依","p":"yī","k":"イー","tone":1,"punct":false},{"c":"山","p":"shān","k":"シャン","tone":1,"punct":false},{"c":"尽","p":"jìn","k":"ジン","tone":4,"punct":false},{"c":"黄","p":"huáng","k":"フアン","tone":2,"punct":false},{"c":"河","p":"hé","k":"ヘー","tone":2,"punct":false},{"c":"入","p":"rù","k":"ル","tone":4,"punct":false},{"c":"海","p":"hǎi","k":"ハイ","tone":3,"punct":false},{"c":"流","p":"liú","k":"リウ","tone":2,"punct":false},{"c":"欲","p":"yù","k":"ユ","tone":4,"punct":false},{"c":"穷","p":"qióng","k":"チョン","tone":2,"punct":false},{"c":"千","p":"qiān","k":"チエン","tone":1,"punct":false},{"c":"里","p":"lǐ","k":"リ","tone":3,"punct":false},{"c":"目","p":"mù","k":"ム","tone":4,"punct":false},{"c":"更","p":"gèng","k":"ゲン","tone":4,"punct":false},{"c":"上","p":"shàng","k":"シャン","tone":4,"punct":false},{"c":"一","p":"yì","k":"イ","tone":4,"punct":false},{"c":"层","p":"céng","k":"ツェン","tone":2,"punct":false},{"c":"楼","p":"lóu","k":"ロウ","tone":2,"punct":false}]', '傍晚，一轮红日傍着连绵的群山缓缓落下，奔腾的黄河向着东方流入浩瀚的大海。如果想要看得更远，把千里之外的景色都尽收眼底，那就需要再登上一层楼。诗句告诉我们，站得更高才能望得更远。', '夕方、赤い太陽が連なる山々の端に沿ってゆっくり沈み、奔騰する黄河は東へ向かって広大な海へ流れ込む。もっと遠くを見渡し、千里先の景色を一望したいなら、もう一段階上の階へ登らなければならない。高く登るほど遠くが見えるという哲理が込められている。', '「依」是靠着的意思；「尽」指落下消失；「更」读 gèng，再。全诗气势磅礴，蕴含站高望远的哲理。', 10 WHERE NOT EXISTS (SELECT 1 FROM tang_poems WHERE title = '登鹳雀楼' AND author = '王之涣');
INSERT INTO tang_poems (num, title, author, dynasty, grade, content, pinyin, katakana, chars, note, ja_note, tip, sort) SELECT 11, '望庐山瀑布', '李白', '唐', '二年级上册', '日照香炉生紫烟
遥看瀑布挂前川
飞流直下三千尺
疑是银河落九天', 'rì zhào xiāng lú shēng zǐ yān
yáo kàn pù bù guà qián chuān
fēi liú zhí xià sān qiān chǐ
yí shì yín hé luò jiǔ tiān', 'ル ジャオ シヤン ルー シェン ズ イエン
ヤオー カン プ ブ グワ チエン チュアン
フェイ リウ ジ シヤ サン チエン チ
イー シ イン ヘー ルオ ジウ ティエン', '[{"c":"日","p":"rì","k":"ル","tone":4,"punct":false},{"c":"照","p":"zhào","k":"ジャオ","tone":4,"punct":false},{"c":"香","p":"xiāng","k":"シヤン","tone":1,"punct":false},{"c":"炉","p":"lú","k":"ルー","tone":2,"punct":false},{"c":"生","p":"shēng","k":"シェン","tone":1,"punct":false},{"c":"紫","p":"zǐ","k":"ズ","tone":3,"punct":false},{"c":"烟","p":"yān","k":"イエン","tone":1,"punct":false},{"c":"遥","p":"yáo","k":"ヤオー","tone":2,"punct":false},{"c":"看","p":"kàn","k":"カン","tone":4,"punct":false},{"c":"瀑","p":"pù","k":"プ","tone":4,"punct":false},{"c":"布","p":"bù","k":"ブ","tone":4,"punct":false},{"c":"挂","p":"guà","k":"グワ","tone":4,"punct":false},{"c":"前","p":"qián","k":"チエン","tone":2,"punct":false},{"c":"川","p":"chuān","k":"チュアン","tone":1,"punct":false},{"c":"飞","p":"fēi","k":"フェイ","tone":1,"punct":false},{"c":"流","p":"liú","k":"リウ","tone":2,"punct":false},{"c":"直","p":"zhí","k":"ジ","tone":2,"punct":false},{"c":"下","p":"xià","k":"シヤ","tone":4,"punct":false},{"c":"三","p":"sān","k":"サン","tone":1,"punct":false},{"c":"千","p":"qiān","k":"チエン","tone":1,"punct":false},{"c":"尺","p":"chǐ","k":"チ","tone":3,"punct":false},{"c":"疑","p":"yí","k":"イー","tone":2,"punct":false},{"c":"是","p":"shì","k":"シ","tone":4,"punct":false},{"c":"银","p":"yín","k":"イン","tone":2,"punct":false},{"c":"河","p":"hé","k":"ヘー","tone":2,"punct":false},{"c":"落","p":"luò","k":"ルオ","tone":4,"punct":false},{"c":"九","p":"jiǔ","k":"ジウ","tone":3,"punct":false},{"c":"天","p":"tiān","k":"ティエン","tone":1,"punct":false}]', '阳光照耀着庐山的香炉峰，山间升起紫色的云雾，远远望去，瀑布像一条巨大的白绸带悬挂在山前的河流上。湍急的水流从高处笔直地飞泻而下，足有三千尺长，让人怀疑是璀璨的银河从九天之上倾泻到了人间。', '日差しが廬山の香炉峰を照らし、山間には紫色の雲気が立ち上っている。遠くから眺めると、滝は巨大な白い絹の帯のように山前の川にかかっている。激しい水流が高所から真っ直ぐに三千尺も落ちるさまは、まるで天の川が九天の上から地上に流れ落ちてきたかのようだ。', '「挂前川」的「川」指河流；「直」写山势陡峭、水流笔直；「疑是」运用比喻与夸张，想象奇特。', 11 WHERE NOT EXISTS (SELECT 1 FROM tang_poems WHERE title = '望庐山瀑布' AND author = '李白');
INSERT INTO tang_poems (num, title, author, dynasty, grade, content, pinyin, katakana, chars, note, ja_note, tip, sort) SELECT 12, '小儿垂钓', '胡令能', '唐', '二年级上册', '蓬头稚子学垂纶
侧坐莓苔草映身
路人借问遥招手
怕得鱼惊不应人', 'péng tóu zhì zǐ xué chuí lún
cè zuò méi tái cǎo yìng shēn
lù rén jiè wèn yáo zhāo shǒu
pà dé yú jīng bù yìng rén', 'ペン トウ ジ ズ シュエ チュイ ルン
ツ ズオ メイ タイ ツァオ イン シェン
ル レン ジエ ウェン ヤオー ジャオ ショウ
パ デー ユー ジン ブ イン レン', '[{"c":"蓬","p":"péng","k":"ペン","tone":2,"punct":false},{"c":"头","p":"tóu","k":"トウ","tone":2,"punct":false},{"c":"稚","p":"zhì","k":"ジ","tone":4,"punct":false},{"c":"子","p":"zǐ","k":"ズ","tone":3,"punct":false},{"c":"学","p":"xué","k":"シュエ","tone":2,"punct":false},{"c":"垂","p":"chuí","k":"チュイ","tone":2,"punct":false},{"c":"纶","p":"lún","k":"ルン","tone":2,"punct":false},{"c":"侧","p":"cè","k":"ツ","tone":4,"punct":false},{"c":"坐","p":"zuò","k":"ズオ","tone":4,"punct":false},{"c":"莓","p":"méi","k":"メイ","tone":2,"punct":false},{"c":"苔","p":"tái","k":"タイ","tone":2,"punct":false},{"c":"草","p":"cǎo","k":"ツァオ","tone":3,"punct":false},{"c":"映","p":"yìng","k":"イン","tone":4,"punct":false},{"c":"身","p":"shēn","k":"シェン","tone":1,"punct":false},{"c":"路","p":"lù","k":"ル","tone":4,"punct":false},{"c":"人","p":"rén","k":"レン","tone":2,"punct":false},{"c":"借","p":"jiè","k":"ジエ","tone":4,"punct":false},{"c":"问","p":"wèn","k":"ウェン","tone":4,"punct":false},{"c":"遥","p":"yáo","k":"ヤオー","tone":2,"punct":false},{"c":"招","p":"zhāo","k":"ジャオ","tone":1,"punct":false},{"c":"手","p":"shǒu","k":"ショウ","tone":3,"punct":false},{"c":"怕","p":"pà","k":"パ","tone":4,"punct":false},{"c":"得","p":"dé","k":"デー","tone":2,"punct":false},{"c":"鱼","p":"yú","k":"ユー","tone":2,"punct":false},{"c":"惊","p":"jīng","k":"ジン","tone":1,"punct":false},{"c":"不","p":"bù","k":"ブ","tone":4,"punct":false},{"c":"应","p":"yìng","k":"イン","tone":4,"punct":false},{"c":"人","p":"rén","k":"レン","tone":2,"punct":false}]', '一个头发蓬乱的小孩在河边学着大人的样子钓鱼，他侧着身子坐在长满青苔的草丛里，野草掩映着他的身影。有路人想向他打听道路，远远地向他招手询问，他怕惊动了水里的鱼儿，只是连连摆手，不敢开口回答。', 'ぼさぼさ頭の子供が大人の真似をして川辺で釣りを覚えている。苔の生えた草むらに横座りし、草に身を隠している。通行人が道を尋ねようと遠くから手招きするが、子供は水の魚を驚かせないかと心配し、手で合図を返すだけで声も出さない。子供の真剣さと愛らしさが描かれている。', '「垂纶」读 chuí lún，指钓鱼；「莓苔」指青苔；「应」读 yìng，回答。细节描写生动传神。', 12 WHERE NOT EXISTS (SELECT 1 FROM tang_poems WHERE title = '小儿垂钓' AND author = '胡令能');
INSERT INTO tang_poems (num, title, author, dynasty, grade, content, pinyin, katakana, chars, note, ja_note, tip, sort) SELECT 13, '夜宿山寺', '李白', '唐', '二年级上册', '危楼高百尺
手可摘星辰
不敢高声语
恐惊天上人', 'wēi lóu gāo bǎi chǐ
shǒu kě zhāi xīng chén
bù gǎn gāo shēng yǔ
kǒng jīng tiān shàng rén', 'ウェイー ロウ ガオ バイ チ
ショウ ケ ジャイ シン チェン
ブ ガン ガオ シェン ユ
コン ジン ティエン シャン レン', '[{"c":"危","p":"wēi","k":"ウェイー","tone":1,"punct":false},{"c":"楼","p":"lóu","k":"ロウ","tone":2,"punct":false},{"c":"高","p":"gāo","k":"ガオ","tone":1,"punct":false},{"c":"百","p":"bǎi","k":"バイ","tone":3,"punct":false},{"c":"尺","p":"chǐ","k":"チ","tone":3,"punct":false},{"c":"手","p":"shǒu","k":"ショウ","tone":3,"punct":false},{"c":"可","p":"kě","k":"ケ","tone":3,"punct":false},{"c":"摘","p":"zhāi","k":"ジャイ","tone":1,"punct":false},{"c":"星","p":"xīng","k":"シン","tone":1,"punct":false},{"c":"辰","p":"chén","k":"チェン","tone":2,"punct":false},{"c":"不","p":"bù","k":"ブ","tone":4,"punct":false},{"c":"敢","p":"gǎn","k":"ガン","tone":3,"punct":false},{"c":"高","p":"gāo","k":"ガオ","tone":1,"punct":false},{"c":"声","p":"shēng","k":"シェン","tone":1,"punct":false},{"c":"语","p":"yǔ","k":"ユ","tone":3,"punct":false},{"c":"恐","p":"kǒng","k":"コン","tone":3,"punct":false},{"c":"惊","p":"jīng","k":"ジン","tone":1,"punct":false},{"c":"天","p":"tiān","k":"ティエン","tone":1,"punct":false},{"c":"上","p":"shàng","k":"シャン","tone":4,"punct":false},{"c":"人","p":"rén","k":"レン","tone":2,"punct":false}]', '山上寺院的高楼真高啊，好像有一百尺那么高，站在楼顶伸手就能摘下天上的星星。我站在这里，连大声说话都不敢，生怕惊动了天上居住的神仙。诗人用大胆的夸张与奇特的想象，写出了山寺楼阁的高耸入云。', '山の寺の高い楼閣は本当に高く、百尺もあるかのようで、屋上に立てば手を伸ばせば天の星を摘めるほどだ。ここに立つと大声で話すことさえできず、天上に住む仙人を驚かせないかと恐れる。大胆な誇張によって、山寺の楼閣が雲を突くほど高い様子を描き出している。', '「危楼」指高楼，「危」是高耸的意思；「星辰」的「辰」读 chén；「恐」读 kǒng，生怕。', 13 WHERE NOT EXISTS (SELECT 1 FROM tang_poems WHERE title = '夜宿山寺' AND author = '李白');
INSERT INTO tang_poems (num, title, author, dynasty, grade, content, pinyin, katakana, chars, note, ja_note, tip, sort) SELECT 14, '咏柳', '贺知章', '唐', '二年级下册', '碧玉妆成一树高
万条垂下绿丝绦
不知细叶谁裁出
二月春风似剪刀', 'bì yù zhuāng chéng yì shù gāo
wàn tiáo chuí xià lǜ sī tāo
bù zhī xì yè shéi cái chū
èr yuè chūn fēng sì jiǎn dāo', 'ビ ユ ジュアン チェン イ シウ ガオ
ワン ティアオ チュイ シヤ リュー ス タオ
ブ ジ シ イエ シェイ ツァイ チウー
アル ユエ チュン フェン ス ジエン ダオ', '[{"c":"碧","p":"bì","k":"ビ","tone":4,"punct":false},{"c":"玉","p":"yù","k":"ユ","tone":4,"punct":false},{"c":"妆","p":"zhuāng","k":"ジュアン","tone":1,"punct":false},{"c":"成","p":"chéng","k":"チェン","tone":2,"punct":false},{"c":"一","p":"yì","k":"イ","tone":4,"punct":false},{"c":"树","p":"shù","k":"シウ","tone":4,"punct":false},{"c":"高","p":"gāo","k":"ガオ","tone":1,"punct":false},{"c":"万","p":"wàn","k":"ワン","tone":4,"punct":false},{"c":"条","p":"tiáo","k":"ティアオ","tone":2,"punct":false},{"c":"垂","p":"chuí","k":"チュイ","tone":2,"punct":false},{"c":"下","p":"xià","k":"シヤ","tone":4,"punct":false},{"c":"绿","p":"lǜ","k":"リュー","tone":4,"punct":false},{"c":"丝","p":"sī","k":"ス","tone":1,"punct":false},{"c":"绦","p":"tāo","k":"タオ","tone":1,"punct":false},{"c":"不","p":"bù","k":"ブ","tone":4,"punct":false},{"c":"知","p":"zhī","k":"ジ","tone":1,"punct":false},{"c":"细","p":"xì","k":"シ","tone":4,"punct":false},{"c":"叶","p":"yè","k":"イエ","tone":4,"punct":false},{"c":"谁","p":"shéi","k":"シェイ","tone":2,"punct":false},{"c":"裁","p":"cái","k":"ツァイ","tone":2,"punct":false},{"c":"出","p":"chū","k":"チウー","tone":1,"punct":false},{"c":"二","p":"èr","k":"アル","tone":4,"punct":false},{"c":"月","p":"yuè","k":"ユエ","tone":4,"punct":false},{"c":"春","p":"chūn","k":"チュン","tone":1,"punct":false},{"c":"风","p":"fēng","k":"フェン","tone":1,"punct":false},{"c":"似","p":"sì","k":"ス","tone":4,"punct":false},{"c":"剪","p":"jiǎn","k":"ジエン","tone":3,"punct":false},{"c":"刀","p":"dāo","k":"ダオ","tone":1,"punct":false}]', '早春的柳树像一位经过精心梳妆打扮的碧玉美人，高高地挺立着，千万条下垂的柳枝像绿色的丝带随风飘舞。这纤细娇嫩的柳叶是谁裁剪出来的呢？原来是二月的春风，它就像一把灵巧的剪刀，裁出了满园春色。', '早春の柳は、入念に化粧した碧玉の美人のように高く立ち、何千もの垂れた柳の枝は緑の帯のように風になびいている。この細くて愛らしい柳の葉は誰が裁ち上げたのだろうか。それは二月の春風であり、まるで器用な剪刀のようだ。春の生命力を巧みに表現している。', '「妆成」指打扮好；「丝绦」读 sī tāo，指丝带；「似」读 sì，好像。比喻新奇，赞美春风与春天。', 14 WHERE NOT EXISTS (SELECT 1 FROM tang_poems WHERE title = '咏柳' AND author = '贺知章');
INSERT INTO tang_poems (num, title, author, dynasty, grade, content, pinyin, katakana, chars, note, ja_note, tip, sort) SELECT 15, '赋得古原草送别', '白居易', '唐', '二年级下册', '离离原上草
一岁一枯荣
野火烧不尽
春风吹又生
远芳侵古道
晴翠接荒城
又送王孙去
萋萋满别情', 'lí lí yuán shàng cǎo
yí suì yī kū róng
yě huǒ shāo bù jìn
chūn fēng chuī yòu shēng
yuǎn fāng qīn gǔ dào
qíng cuì jiē huāng chéng
yòu sòng wáng sūn qù
qī qī mǎn bié qíng', 'リー リー ユエン シャン ツァオ
イー スイ イー クー ロン
イエ フオ シャオ ブ ジン
チュン フェン チュイ オウ シェン
ユエン ファン チン グ ダオ
チン ツイ ジエ フアン チェン
オウ ソン ワン スン チュ
チー チー マン ビエ チン', '[{"c":"离","p":"lí","k":"リー","tone":2,"punct":false},{"c":"离","p":"lí","k":"リー","tone":2,"punct":false},{"c":"原","p":"yuán","k":"ユエン","tone":2,"punct":false},{"c":"上","p":"shàng","k":"シャン","tone":4,"punct":false},{"c":"草","p":"cǎo","k":"ツァオ","tone":3,"punct":false},{"c":"一","p":"yí","k":"イー","tone":2,"punct":false},{"c":"岁","p":"suì","k":"スイ","tone":4,"punct":false},{"c":"一","p":"yī","k":"イー","tone":1,"punct":false},{"c":"枯","p":"kū","k":"クー","tone":1,"punct":false},{"c":"荣","p":"róng","k":"ロン","tone":2,"punct":false},{"c":"野","p":"yě","k":"イエ","tone":3,"punct":false},{"c":"火","p":"huǒ","k":"フオ","tone":3,"punct":false},{"c":"烧","p":"shāo","k":"シャオ","tone":1,"punct":false},{"c":"不","p":"bù","k":"ブ","tone":4,"punct":false},{"c":"尽","p":"jìn","k":"ジン","tone":4,"punct":false},{"c":"春","p":"chūn","k":"チュン","tone":1,"punct":false},{"c":"风","p":"fēng","k":"フェン","tone":1,"punct":false},{"c":"吹","p":"chuī","k":"チュイ","tone":1,"punct":false},{"c":"又","p":"yòu","k":"オウ","tone":4,"punct":false},{"c":"生","p":"shēng","k":"シェン","tone":1,"punct":false},{"c":"远","p":"yuǎn","k":"ユエン","tone":3,"punct":false},{"c":"芳","p":"fāng","k":"ファン","tone":1,"punct":false},{"c":"侵","p":"qīn","k":"チン","tone":1,"punct":false},{"c":"古","p":"gǔ","k":"グ","tone":3,"punct":false},{"c":"道","p":"dào","k":"ダオ","tone":4,"punct":false},{"c":"晴","p":"qíng","k":"チン","tone":2,"punct":false},{"c":"翠","p":"cuì","k":"ツイ","tone":4,"punct":false},{"c":"接","p":"jiē","k":"ジエ","tone":1,"punct":false},{"c":"荒","p":"huāng","k":"フアン","tone":1,"punct":false},{"c":"城","p":"chéng","k":"チェン","tone":2,"punct":false},{"c":"又","p":"yòu","k":"オウ","tone":4,"punct":false},{"c":"送","p":"sòng","k":"ソン","tone":4,"punct":false},{"c":"王","p":"wáng","k":"ワン","tone":2,"punct":false},{"c":"孙","p":"sūn","k":"スン","tone":1,"punct":false},{"c":"去","p":"qù","k":"チュ","tone":4,"punct":false},{"c":"萋","p":"qī","k":"チー","tone":1,"punct":false},{"c":"萋","p":"qī","k":"チー","tone":1,"punct":false},{"c":"满","p":"mǎn","k":"マン","tone":3,"punct":false},{"c":"别","p":"bié","k":"ビエ","tone":2,"punct":false},{"c":"情","p":"qíng","k":"チン","tone":2,"punct":false}]', '原野上的春草长得多么茂盛啊，每年秋冬枯黄，来年春天又恢复生机。野火再猛也烧不尽它的根，春风一吹，它又顽强地生长出来。远处芬芳的春草蔓延到古老的道路上，阳光下的翠色连接着荒凉的城池。今天又要送别友人远行，茂盛的春草仿佛也充满了依依不舍的离别之情。', '野原の春草は年々枯れては、春になると再び茂る。野火で焼かれても根は残り、春風が吹けばまた芽吹く。遠くの草の香りは古道に広がり、晴れた翠色は荒城へとつながる。今日また友人を見送るのか、茂る草も別れを惜しむ情で満ちているようだ。', '课本节选前四句，此处收录全诗。「侵」读 qīn，蔓延侵入；「翠」读 cuì。后四句由咏草转入送别，情景交融。', 15 WHERE NOT EXISTS (SELECT 1 FROM tang_poems WHERE title = '赋得古原草送别' AND author = '白居易');
INSERT INTO tang_poems (num, title, author, dynasty, grade, content, pinyin, katakana, chars, note, ja_note, tip, sort) SELECT 16, '绝句·两个黄鹂鸣翠柳', '杜甫', '唐', '二年级下册', '两个黄鹂鸣翠柳
一行白鹭上青天
窗含西岭千秋雪
门泊东吴万里船', 'liǎng gè huáng lí míng cuì liǔ
yī háng bái lù shàng qīng tiān
chuāng hán xī lǐng qiān qiū xuě
mén bó dōng wú wàn lǐ chuán', 'リヤン ゲ フアン リー ミン ツイ リウ
イー ハン バイ ル シャン チン ティエン
チュアン ハン シー リン チエン チウ シュエ
メン ボー ドン ウー ワン リ チュアン', '[{"c":"两","p":"liǎng","k":"リヤン","tone":3,"punct":false},{"c":"个","p":"gè","k":"ゲ","tone":4,"punct":false},{"c":"黄","p":"huáng","k":"フアン","tone":2,"punct":false},{"c":"鹂","p":"lí","k":"リー","tone":2,"punct":false},{"c":"鸣","p":"míng","k":"ミン","tone":2,"punct":false},{"c":"翠","p":"cuì","k":"ツイ","tone":4,"punct":false},{"c":"柳","p":"liǔ","k":"リウ","tone":3,"punct":false},{"c":"一","p":"yī","k":"イー","tone":1,"punct":false},{"c":"行","p":"háng","k":"ハン","tone":2,"punct":false},{"c":"白","p":"bái","k":"バイ","tone":2,"punct":false},{"c":"鹭","p":"lù","k":"ル","tone":4,"punct":false},{"c":"上","p":"shàng","k":"シャン","tone":4,"punct":false},{"c":"青","p":"qīng","k":"チン","tone":1,"punct":false},{"c":"天","p":"tiān","k":"ティエン","tone":1,"punct":false},{"c":"窗","p":"chuāng","k":"チュアン","tone":1,"punct":false},{"c":"含","p":"hán","k":"ハン","tone":2,"punct":false},{"c":"西","p":"xī","k":"シー","tone":1,"punct":false},{"c":"岭","p":"lǐng","k":"リン","tone":3,"punct":false},{"c":"千","p":"qiān","k":"チエン","tone":1,"punct":false},{"c":"秋","p":"qiū","k":"チウ","tone":1,"punct":false},{"c":"雪","p":"xuě","k":"シュエ","tone":3,"punct":false},{"c":"门","p":"mén","k":"メン","tone":2,"punct":false},{"c":"泊","p":"bó","k":"ボー","tone":2,"punct":false},{"c":"东","p":"dōng","k":"ドン","tone":1,"punct":false},{"c":"吴","p":"wú","k":"ウー","tone":2,"punct":false},{"c":"万","p":"wàn","k":"ワン","tone":4,"punct":false},{"c":"里","p":"lǐ","k":"リ","tone":3,"punct":false},{"c":"船","p":"chuán","k":"チュアン","tone":2,"punct":false}]', '两只黄鹂在翠绿的柳树枝头欢快地鸣叫，一行白鹭排着整齐的队伍飞上湛蓝的天空。推窗望去，西边岷山上终年不化的积雪仿佛镶嵌在窗框里；门外江面上停泊着来自万里之外东吴的船只，画面明丽开阔。', '二羽の黄鸝が翠緑の柳の枝先で楽しそうに鳴き、一列の白鷺が整然と群れをなして青空へ飛んでいく。窓の外には西嶺の万年雪が窓枠にはめ込まれたように見え、門前の川面には万里の彼方の東呉から来た船が停泊している。明るく開放的な春の光景だ。', '「行」读 háng，「一行」指一列；「泊」读 bó，停泊；「含」运用拟人，将远山雪景收入窗中。', 16 WHERE NOT EXISTS (SELECT 1 FROM tang_poems WHERE title = '绝句·两个黄鹂鸣翠柳' AND author = '杜甫');
INSERT INTO tang_poems (num, title, author, dynasty, grade, content, pinyin, katakana, chars, note, ja_note, tip, sort) SELECT 17, '悯农·其一', '李绅', '唐', '二年级下册', '春种一粒粟
秋收万颗子
四海无闲田
农夫犹饿死', 'chūn zhǒng yí lì sù
qiū shōu wàn kē zǐ
sì hǎi wú xián tián
nóng fū yóu è sǐ', 'チュン ジョン イー リ ス
チウ ショウ ワン ケー ズ
ス ハイ ウー シエン ティエン
ノン フー オウー エ ス', '[{"c":"春","p":"chūn","k":"チュン","tone":1,"punct":false},{"c":"种","p":"zhǒng","k":"ジョン","tone":3,"punct":false},{"c":"一","p":"yí","k":"イー","tone":2,"punct":false},{"c":"粒","p":"lì","k":"リ","tone":4,"punct":false},{"c":"粟","p":"sù","k":"ス","tone":4,"punct":false},{"c":"秋","p":"qiū","k":"チウ","tone":1,"punct":false},{"c":"收","p":"shōu","k":"ショウ","tone":1,"punct":false},{"c":"万","p":"wàn","k":"ワン","tone":4,"punct":false},{"c":"颗","p":"kē","k":"ケー","tone":1,"punct":false},{"c":"子","p":"zǐ","k":"ズ","tone":3,"punct":false},{"c":"四","p":"sì","k":"ス","tone":4,"punct":false},{"c":"海","p":"hǎi","k":"ハイ","tone":3,"punct":false},{"c":"无","p":"wú","k":"ウー","tone":2,"punct":false},{"c":"闲","p":"xián","k":"シエン","tone":2,"punct":false},{"c":"田","p":"tián","k":"ティエン","tone":2,"punct":false},{"c":"农","p":"nóng","k":"ノン","tone":2,"punct":false},{"c":"夫","p":"fū","k":"フー","tone":1,"punct":false},{"c":"犹","p":"yóu","k":"オウー","tone":2,"punct":false},{"c":"饿","p":"è","k":"エ","tone":4,"punct":false},{"c":"死","p":"sǐ","k":"ス","tone":3,"punct":false}]', '春天播种下一粒种子，到了秋天就能收获万颗粮食。普天之下没有一块荒废闲置的田地，可为什么还会有辛苦耕种的农夫被活活饿死呢？诗句揭示了农民的悲惨命运，表达了诗人对劳动人民的深切同情与对不公的愤慨。', '春に一粒の種を蒔けば、秋には万粒の穀物が実る。天下に耕されていない土地は一つもないのに、なぜ汗流して働く農夫が餓死してしまうのか。農民の過酷な運命を鋭く浮き彫りにし、詩人の深い同情と怒りを込めた作品である。', '「种」读 zhǒng；「粟」读 sù，指谷子；「犹」读 yóu，仍然。前后对比强烈，揭露社会不公。', 17 WHERE NOT EXISTS (SELECT 1 FROM tang_poems WHERE title = '悯农·其一' AND author = '李绅');
INSERT INTO tang_poems (num, title, author, dynasty, grade, content, pinyin, katakana, chars, note, ja_note, tip, sort) SELECT 18, '山行', '杜牧', '唐', '三年级上册', '远上寒山石径斜
白云生处有人家
停车坐爱枫林晚
霜叶红于二月花', 'yuǎn shàng hán shān shí jìng xié
bái yún shēng chù yǒu rén jiā
tíng chē zuò ài fēng lín wǎn
shuāng yè hóng yú èr yuè huā', 'ユエン シャン ハン シャン シ ジン シエ
バイ ユン シェン チウ オウ レン ジヤー
ティン チャー ズオ アイ フェン リン ワン
シュアン イエ ホン ユー アル ユエ フワー', '[{"c":"远","p":"yuǎn","k":"ユエン","tone":3,"punct":false},{"c":"上","p":"shàng","k":"シャン","tone":4,"punct":false},{"c":"寒","p":"hán","k":"ハン","tone":2,"punct":false},{"c":"山","p":"shān","k":"シャン","tone":1,"punct":false},{"c":"石","p":"shí","k":"シ","tone":2,"punct":false},{"c":"径","p":"jìng","k":"ジン","tone":4,"punct":false},{"c":"斜","p":"xié","k":"シエ","tone":2,"punct":false},{"c":"白","p":"bái","k":"バイ","tone":2,"punct":false},{"c":"云","p":"yún","k":"ユン","tone":2,"punct":false},{"c":"生","p":"shēng","k":"シェン","tone":1,"punct":false},{"c":"处","p":"chù","k":"チウ","tone":4,"punct":false},{"c":"有","p":"yǒu","k":"オウ","tone":3,"punct":false},{"c":"人","p":"rén","k":"レン","tone":2,"punct":false},{"c":"家","p":"jiā","k":"ジヤー","tone":1,"punct":false},{"c":"停","p":"tíng","k":"ティン","tone":2,"punct":false},{"c":"车","p":"chē","k":"チャー","tone":1,"punct":false},{"c":"坐","p":"zuò","k":"ズオ","tone":4,"punct":false},{"c":"爱","p":"ài","k":"アイ","tone":4,"punct":false},{"c":"枫","p":"fēng","k":"フェン","tone":1,"punct":false},{"c":"林","p":"lín","k":"リン","tone":2,"punct":false},{"c":"晚","p":"wǎn","k":"ワン","tone":3,"punct":false},{"c":"霜","p":"shuāng","k":"シュアン","tone":1,"punct":false},{"c":"叶","p":"yè","k":"イエ","tone":4,"punct":false},{"c":"红","p":"hóng","k":"ホン","tone":2,"punct":false},{"c":"于","p":"yú","k":"ユー","tone":2,"punct":false},{"c":"二","p":"èr","k":"アル","tone":4,"punct":false},{"c":"月","p":"yuè","k":"ユエ","tone":4,"punct":false},{"c":"花","p":"huā","k":"フワー","tone":1,"punct":false}]', '沿着弯弯曲曲的石头小路远远地登上深秋的山峦，在白云缭绕升腾的地方，隐隐约约有几户人家居住。因为喜爱这傍晚时分枫林的迷人景色，我特意停下车来观赏，被霜打过的枫叶比二月的春花还要红艳。', '曲がりくねった石の小道をたどり、遠く晩秋の山へ登っていく。白雲が立ちのぼるあたりに、人里がぽつりと見える。夕暮れ時の楓林の美しさに夢中になり、わざわざ車を止めて眺める。霜に打たれた楓の葉は、二月の春花よりもなお鮮やかに赤い。', '「坐爱」的「坐」是因为；「斜」按教材现统读 xié（古音常读 xiá，为押韵可了解，本模块统一读 xié）。', 18 WHERE NOT EXISTS (SELECT 1 FROM tang_poems WHERE title = '山行' AND author = '杜牧');
INSERT INTO tang_poems (num, title, author, dynasty, grade, content, pinyin, katakana, chars, note, ja_note, tip, sort) SELECT 19, '望天门山', '李白', '唐', '三年级上册', '天门中断楚江开
碧水东流至此回
两岸青山相对出
孤帆一片日边来', 'tiān mén zhōng duàn chǔ jiāng kāi
bì shuǐ dōng liú zhì cǐ huí
liǎng àn qīng shān xiāng duì chū
gū fān yí piàn rì biān lái', 'ティエン メン ジョン ドゥアン チウ ジヤン カイ
ビ シュイ ドン リウ ジ ツ フイ
リヤン アン チン シャン シヤン ドゥイ チウー
グー ファン イー ピエン ル ビエン ライ', '[{"c":"天","p":"tiān","k":"ティエン","tone":1,"punct":false},{"c":"门","p":"mén","k":"メン","tone":2,"punct":false},{"c":"中","p":"zhōng","k":"ジョン","tone":1,"punct":false},{"c":"断","p":"duàn","k":"ドゥアン","tone":4,"punct":false},{"c":"楚","p":"chǔ","k":"チウ","tone":3,"punct":false},{"c":"江","p":"jiāng","k":"ジヤン","tone":1,"punct":false},{"c":"开","p":"kāi","k":"カイ","tone":1,"punct":false},{"c":"碧","p":"bì","k":"ビ","tone":4,"punct":false},{"c":"水","p":"shuǐ","k":"シュイ","tone":3,"punct":false},{"c":"东","p":"dōng","k":"ドン","tone":1,"punct":false},{"c":"流","p":"liú","k":"リウ","tone":2,"punct":false},{"c":"至","p":"zhì","k":"ジ","tone":4,"punct":false},{"c":"此","p":"cǐ","k":"ツ","tone":3,"punct":false},{"c":"回","p":"huí","k":"フイ","tone":2,"punct":false},{"c":"两","p":"liǎng","k":"リヤン","tone":3,"punct":false},{"c":"岸","p":"àn","k":"アン","tone":4,"punct":false},{"c":"青","p":"qīng","k":"チン","tone":1,"punct":false},{"c":"山","p":"shān","k":"シャン","tone":1,"punct":false},{"c":"相","p":"xiāng","k":"シヤン","tone":1,"punct":false},{"c":"对","p":"duì","k":"ドゥイ","tone":4,"punct":false},{"c":"出","p":"chū","k":"チウー","tone":1,"punct":false},{"c":"孤","p":"gū","k":"グー","tone":1,"punct":false},{"c":"帆","p":"fān","k":"ファン","tone":1,"punct":false},{"c":"一","p":"yí","k":"イー","tone":2,"punct":false},{"c":"片","p":"piàn","k":"ピエン","tone":4,"punct":false},{"c":"日","p":"rì","k":"ル","tone":4,"punct":false},{"c":"边","p":"biān","k":"ビエン","tone":1,"punct":false},{"c":"来","p":"lái","k":"ライ","tone":2,"punct":false}]', '高高的天门山被奔腾的楚江从中间劈开，碧绿的江水向东流去，在这里回旋激荡。两岸的青山隔着江面相对耸立，迎面而来，一只孤独的小帆船沐浴着阳光，从遥远的水天相接处缓缓驶来，画面雄浑而壮丽。', '高くそびえる天門山は、奔騰する楚江によって真ん中から切り開かれ、碧緑の江水は東へ流れながらここで渦を巻く。両岸の青山は江を挟んで相対してそびえ立ち、日差しを浴びた一隻の小舟が、水天相接する彼方からゆっくりと近づいてくる。', '「回」读 huí，指江水回旋；「出」读 chū，突出、出现。动静结合，展现祖国山河的雄伟壮丽。', 19 WHERE NOT EXISTS (SELECT 1 FROM tang_poems WHERE title = '望天门山' AND author = '李白');
INSERT INTO tang_poems (num, title, author, dynasty, grade, content, pinyin, katakana, chars, note, ja_note, tip, sort) SELECT 20, '望洞庭', '刘禹锡', '唐', '三年级上册', '湖光秋月两相和
潭面无风镜未磨
遥望洞庭山水翠
白银盘里一青螺', 'hú guāng qiū yuè liǎng xiāng hé
tán miàn wú fēng jìng wèi mó
yáo wàng dòng tíng shān shuǐ cuì
bái yín pán lǐ yì qīng luó', 'フー グアン チウ ユエ リヤン シヤン ヘー
タン ミエン ウー フェン ジン ウェイ モー
ヤオー ワン ドン ティン シャン シュイ ツイ
バイ イン パン リ イ チン ルオー', '[{"c":"湖","p":"hú","k":"フー","tone":2,"punct":false},{"c":"光","p":"guāng","k":"グアン","tone":1,"punct":false},{"c":"秋","p":"qiū","k":"チウ","tone":1,"punct":false},{"c":"月","p":"yuè","k":"ユエ","tone":4,"punct":false},{"c":"两","p":"liǎng","k":"リヤン","tone":3,"punct":false},{"c":"相","p":"xiāng","k":"シヤン","tone":1,"punct":false},{"c":"和","p":"hé","k":"ヘー","tone":2,"punct":false},{"c":"潭","p":"tán","k":"タン","tone":2,"punct":false},{"c":"面","p":"miàn","k":"ミエン","tone":4,"punct":false},{"c":"无","p":"wú","k":"ウー","tone":2,"punct":false},{"c":"风","p":"fēng","k":"フェン","tone":1,"punct":false},{"c":"镜","p":"jìng","k":"ジン","tone":4,"punct":false},{"c":"未","p":"wèi","k":"ウェイ","tone":4,"punct":false},{"c":"磨","p":"mó","k":"モー","tone":2,"punct":false},{"c":"遥","p":"yáo","k":"ヤオー","tone":2,"punct":false},{"c":"望","p":"wàng","k":"ワン","tone":4,"punct":false},{"c":"洞","p":"dòng","k":"ドン","tone":4,"punct":false},{"c":"庭","p":"tíng","k":"ティン","tone":2,"punct":false},{"c":"山","p":"shān","k":"シャン","tone":1,"punct":false},{"c":"水","p":"shuǐ","k":"シュイ","tone":3,"punct":false},{"c":"翠","p":"cuì","k":"ツイ","tone":4,"punct":false},{"c":"白","p":"bái","k":"バイ","tone":2,"punct":false},{"c":"银","p":"yín","k":"イン","tone":2,"punct":false},{"c":"盘","p":"pán","k":"パン","tone":2,"punct":false},{"c":"里","p":"lǐ","k":"リ","tone":3,"punct":false},{"c":"一","p":"yì","k":"イ","tone":4,"punct":false},{"c":"青","p":"qīng","k":"チン","tone":1,"punct":false},{"c":"螺","p":"luó","k":"ルオー","tone":2,"punct":false}]', '洞庭湖的湖光和秋天的月色交相辉映，显得十分和谐宁静。湖面风平浪静，像一面还没有打磨过的铜镜，朦胧而柔美。远远眺望洞庭湖中的山水，一片苍翠欲滴，就像白银盘里托着一颗小巧玲珑的青螺，惹人喜爱。', '洞庭湖の湖面の光と秋の月の光が互いに照り映え、とても調和のとれた静けさを見せている。風のない湖面はまだ磨かれていない銅鏡のように、ぼんやりと柔らかい。遠く洞庭湖の山水を望むと一面に翠色が濃く、まるで白銀の盆に小さな青い巻貝を乗せたようだ。', '「和」读 hé，和谐；「磨」读 mó，打磨。连用「镜」「白银盘」「青螺」三个比喻，小巧别致。', 20 WHERE NOT EXISTS (SELECT 1 FROM tang_poems WHERE title = '望洞庭' AND author = '刘禹锡');
INSERT INTO tang_poems (num, title, author, dynasty, grade, content, pinyin, katakana, chars, note, ja_note, tip, sort) SELECT 21, '绝句·迟日江山丽', '杜甫', '唐', '三年级下册', '迟日江山丽
春风花草香
泥融飞燕子
沙暖睡鸳鸯', 'chí rì jiāng shān lì
chūn fēng huā cǎo xiāng
ní róng fēi yàn zi
shā nuǎn shuì yuān yāng', 'チ ル ジヤン シャン リ
チュン フェン フワー ツァオ シヤン
ニー ロン フェイ イエン ズ
シャー ヌアン シュイ ユエン ヤン', '[{"c":"迟","p":"chí","k":"チ","tone":2,"punct":false},{"c":"日","p":"rì","k":"ル","tone":4,"punct":false},{"c":"江","p":"jiāng","k":"ジヤン","tone":1,"punct":false},{"c":"山","p":"shān","k":"シャン","tone":1,"punct":false},{"c":"丽","p":"lì","k":"リ","tone":4,"punct":false},{"c":"春","p":"chūn","k":"チュン","tone":1,"punct":false},{"c":"风","p":"fēng","k":"フェン","tone":1,"punct":false},{"c":"花","p":"huā","k":"フワー","tone":1,"punct":false},{"c":"草","p":"cǎo","k":"ツァオ","tone":3,"punct":false},{"c":"香","p":"xiāng","k":"シヤン","tone":1,"punct":false},{"c":"泥","p":"ní","k":"ニー","tone":2,"punct":false},{"c":"融","p":"róng","k":"ロン","tone":2,"punct":false},{"c":"飞","p":"fēi","k":"フェイ","tone":1,"punct":false},{"c":"燕","p":"yàn","k":"イエン","tone":4,"punct":false},{"c":"子","p":"zi","k":"ズ","tone":0,"punct":false},{"c":"沙","p":"shā","k":"シャー","tone":1,"punct":false},{"c":"暖","p":"nuǎn","k":"ヌアン","tone":3,"punct":false},{"c":"睡","p":"shuì","k":"シュイ","tone":4,"punct":false},{"c":"鸳","p":"yuān","k":"ユエン","tone":1,"punct":false},{"c":"鸯","p":"yāng","k":"ヤン","tone":1,"punct":false}]', '春天来了，江山在春日暖阳的照耀下显得格外明丽秀美，春风拂过，送来阵阵花草的清香。泥土变得松软湿润，燕子飞来飞去忙着衔泥筑巢；沙滩被太阳晒得暖洋洋的，成对的鸳鸯静静地睡在上面，尽享春光。', '春が来て、山河は春の暖かな日差しに照らされ、一層明るく美しく見える。春風が吹くたび、草花のさわやかな香りが漂ってくる。土が柔らかく湿り気を帯び、燕が土を運んで巣作りに忙しく飛び交う。日差しで暖められた砂浜では、つがいの鴛鴦が静かに眠り、春の日差しを満喫している。', '「迟日」指春日；「泥融」指泥土湿润松软；「燕子」的「子」可读轻声 zi，也可读 zǐ。动静相映，春意盎然。', 21 WHERE NOT EXISTS (SELECT 1 FROM tang_poems WHERE title = '绝句·迟日江山丽' AND author = '杜甫');
INSERT INTO tang_poems (num, title, author, dynasty, grade, content, pinyin, katakana, chars, note, ja_note, tip, sort) SELECT 22, '清明', '杜牧', '唐', '三年级下册', '清明时节雨纷纷
路上行人欲断魂
借问酒家何处有
牧童遥指杏花村', 'qīng míng shí jié yǔ fēn fēn
lù shàng xíng rén yù duàn hún
jiè wèn jiǔ jiā hé chù yǒu
mù tóng yáo zhǐ xìng huā cūn', 'チン ミン シ ジエ ユ フェン フェン
ル シャン シン レン ユ ドゥアン フン
ジエ ウェン ジウ ジヤー ヘー チウ オウ
ム トン ヤオー ジ シン フワー ツン', '[{"c":"清","p":"qīng","k":"チン","tone":1,"punct":false},{"c":"明","p":"míng","k":"ミン","tone":2,"punct":false},{"c":"时","p":"shí","k":"シ","tone":2,"punct":false},{"c":"节","p":"jié","k":"ジエ","tone":2,"punct":false},{"c":"雨","p":"yǔ","k":"ユ","tone":3,"punct":false},{"c":"纷","p":"fēn","k":"フェン","tone":1,"punct":false},{"c":"纷","p":"fēn","k":"フェン","tone":1,"punct":false},{"c":"路","p":"lù","k":"ル","tone":4,"punct":false},{"c":"上","p":"shàng","k":"シャン","tone":4,"punct":false},{"c":"行","p":"xíng","k":"シン","tone":2,"punct":false},{"c":"人","p":"rén","k":"レン","tone":2,"punct":false},{"c":"欲","p":"yù","k":"ユ","tone":4,"punct":false},{"c":"断","p":"duàn","k":"ドゥアン","tone":4,"punct":false},{"c":"魂","p":"hún","k":"フン","tone":2,"punct":false},{"c":"借","p":"jiè","k":"ジエ","tone":4,"punct":false},{"c":"问","p":"wèn","k":"ウェン","tone":4,"punct":false},{"c":"酒","p":"jiǔ","k":"ジウ","tone":3,"punct":false},{"c":"家","p":"jiā","k":"ジヤー","tone":1,"punct":false},{"c":"何","p":"hé","k":"ヘー","tone":2,"punct":false},{"c":"处","p":"chù","k":"チウ","tone":4,"punct":false},{"c":"有","p":"yǒu","k":"オウ","tone":3,"punct":false},{"c":"牧","p":"mù","k":"ム","tone":4,"punct":false},{"c":"童","p":"tóng","k":"トン","tone":2,"punct":false},{"c":"遥","p":"yáo","k":"ヤオー","tone":2,"punct":false},{"c":"指","p":"zhǐ","k":"ジ","tone":3,"punct":false},{"c":"杏","p":"xìng","k":"シン","tone":4,"punct":false},{"c":"花","p":"huā","k":"フワー","tone":1,"punct":false},{"c":"村","p":"cūn","k":"ツン","tone":1,"punct":false}]', '清明节这天，天空下着纷纷扬扬的细雨，路上的行人们个个神情凄迷，好像断了魂魄一样悲伤。请问附近哪里有卖酒的店家呢？一个牧童抬起手，远远地指着开满杏花的村庄，给人以温暖的希望和慰藉。', '清明節のこの日、空からは細かな雨がしとしとと降り、道行く人々は皆、魂が抜けたかのように悲しそうな表情をしている。近くに酒屋はどこかと尋ねると、牧童が手を上げ、杏の花が満開の村を遠く指さした。哀愁の中に温かな希望が感じられる。', '「纷纷」形容细雨连绵不断；「欲断魂」形容极度悲伤失落；「借问」即请问、向人打听。', 22 WHERE NOT EXISTS (SELECT 1 FROM tang_poems WHERE title = '清明' AND author = '杜牧');
INSERT INTO tang_poems (num, title, author, dynasty, grade, content, pinyin, katakana, chars, note, ja_note, tip, sort) SELECT 23, '九月九日忆山东兄弟', '王维', '唐', '三年级下册', '独在异乡为异客
每逢佳节倍思亲
遥知兄弟登高处
遍插茱萸少一人', 'dú zài yì xiāng wéi yì kè
měi féng jiā jié bèi sī qīn
yáo zhī xiōng dì dēng gāo chù
biàn chā zhū yú shǎo yì rén', 'ドゥー ザイ イ シヤン ウェイー イ ケ
メイ フェン ジヤー ジエ ベイ ス チン
ヤオー ジ ション ディ デン ガオ チウ
ビエン チャー ジウー ユー シャオ イ レン', '[{"c":"独","p":"dú","k":"ドゥー","tone":2,"punct":false},{"c":"在","p":"zài","k":"ザイ","tone":4,"punct":false},{"c":"异","p":"yì","k":"イ","tone":4,"punct":false},{"c":"乡","p":"xiāng","k":"シヤン","tone":1,"punct":false},{"c":"为","p":"wéi","k":"ウェイー","tone":2,"punct":false},{"c":"异","p":"yì","k":"イ","tone":4,"punct":false},{"c":"客","p":"kè","k":"ケ","tone":4,"punct":false},{"c":"每","p":"měi","k":"メイ","tone":3,"punct":false},{"c":"逢","p":"féng","k":"フェン","tone":2,"punct":false},{"c":"佳","p":"jiā","k":"ジヤー","tone":1,"punct":false},{"c":"节","p":"jié","k":"ジエ","tone":2,"punct":false},{"c":"倍","p":"bèi","k":"ベイ","tone":4,"punct":false},{"c":"思","p":"sī","k":"ス","tone":1,"punct":false},{"c":"亲","p":"qīn","k":"チン","tone":1,"punct":false},{"c":"遥","p":"yáo","k":"ヤオー","tone":2,"punct":false},{"c":"知","p":"zhī","k":"ジ","tone":1,"punct":false},{"c":"兄","p":"xiōng","k":"ション","tone":1,"punct":false},{"c":"弟","p":"dì","k":"ディ","tone":4,"punct":false},{"c":"登","p":"dēng","k":"デン","tone":1,"punct":false},{"c":"高","p":"gāo","k":"ガオ","tone":1,"punct":false},{"c":"处","p":"chù","k":"チウ","tone":4,"punct":false},{"c":"遍","p":"biàn","k":"ビエン","tone":4,"punct":false},{"c":"插","p":"chā","k":"チャー","tone":1,"punct":false},{"c":"茱","p":"zhū","k":"ジウー","tone":1,"punct":false},{"c":"萸","p":"yú","k":"ユー","tone":2,"punct":false},{"c":"少","p":"shǎo","k":"シャオ","tone":3,"punct":false},{"c":"一","p":"yì","k":"イ","tone":4,"punct":false},{"c":"人","p":"rén","k":"レン","tone":2,"punct":false}]', '我独自一人在他乡漂泊，每逢遇到美好的节日，对家乡亲人的思念就格外深切。今天又是重阳节，远在故乡的兄弟们一定都登上高处了吧，他们头上都插满了避邪的茱萸，唯独少了我一个人，该多么遗憾啊。', '私は一人旅先で暮らしており、佳き節句に出会うたび、故郷の家族への思いが一層深くなる。今日もまた重陽の節句、故郷の兄弟たちは皆きっと高い所へ登っているだろう。頭に邪気払いの茱萸を挿しながら、ただ一人私が欠けているのを、どれほど残念に思っていることか。', '「山东」指华山以东的故乡蒲州；「倍」读 bèi，格外；「茱萸」读 zhū yú，一种香草。思亲之情真挚动人。', 23 WHERE NOT EXISTS (SELECT 1 FROM tang_poems WHERE title = '九月九日忆山东兄弟' AND author = '王维');
INSERT INTO tang_poems (num, title, author, dynasty, grade, content, pinyin, katakana, chars, note, ja_note, tip, sort) SELECT 24, '滁州西涧', '韦应物', '唐', '三年级下册', '独怜幽草涧边生
上有黄鹂深树鸣
春潮带雨晚来急
野渡无人舟自横', 'dú lián yōu cǎo jiàn biān shēng
shàng yǒu huáng lí shēn shù míng
chūn cháo dài yǔ wǎn lái jí
yě dù wú rén zhōu zì héng', 'ドゥー リエン オウー ツァオ ジエン ビエン シェン
シャン オウ フアン リー シェン シウ ミン
チュン チャオ ダイ ユ ワン ライ ジー
イエ ドゥ ウー レン ジョウ ズ ヘン', '[{"c":"独","p":"dú","k":"ドゥー","tone":2,"punct":false},{"c":"怜","p":"lián","k":"リエン","tone":2,"punct":false},{"c":"幽","p":"yōu","k":"オウー","tone":1,"punct":false},{"c":"草","p":"cǎo","k":"ツァオ","tone":3,"punct":false},{"c":"涧","p":"jiàn","k":"ジエン","tone":4,"punct":false},{"c":"边","p":"biān","k":"ビエン","tone":1,"punct":false},{"c":"生","p":"shēng","k":"シェン","tone":1,"punct":false},{"c":"上","p":"shàng","k":"シャン","tone":4,"punct":false},{"c":"有","p":"yǒu","k":"オウ","tone":3,"punct":false},{"c":"黄","p":"huáng","k":"フアン","tone":2,"punct":false},{"c":"鹂","p":"lí","k":"リー","tone":2,"punct":false},{"c":"深","p":"shēn","k":"シェン","tone":1,"punct":false},{"c":"树","p":"shù","k":"シウ","tone":4,"punct":false},{"c":"鸣","p":"míng","k":"ミン","tone":2,"punct":false},{"c":"春","p":"chūn","k":"チュン","tone":1,"punct":false},{"c":"潮","p":"cháo","k":"チャオ","tone":2,"punct":false},{"c":"带","p":"dài","k":"ダイ","tone":4,"punct":false},{"c":"雨","p":"yǔ","k":"ユ","tone":3,"punct":false},{"c":"晚","p":"wǎn","k":"ワン","tone":3,"punct":false},{"c":"来","p":"lái","k":"ライ","tone":2,"punct":false},{"c":"急","p":"jí","k":"ジー","tone":2,"punct":false},{"c":"野","p":"yě","k":"イエ","tone":3,"punct":false},{"c":"渡","p":"dù","k":"ドゥ","tone":4,"punct":false},{"c":"无","p":"wú","k":"ウー","tone":2,"punct":false},{"c":"人","p":"rén","k":"レン","tone":2,"punct":false},{"c":"舟","p":"zhōu","k":"ジョウ","tone":1,"punct":false},{"c":"自","p":"zì","k":"ズ","tone":4,"punct":false},{"c":"横","p":"héng","k":"ヘン","tone":2,"punct":false}]', '我唯独喜爱山涧边那幽静的小草，在树木浓荫的深处，还有黄鹂在婉转地啼鸣。傍晚时分，春雨夹着潮水急急地涨起来，荒野的渡口空无一人，只有一条小船悠闲地横泊在水面上，自在而宁静，令人心生向往。', '私は山涧のほとりに生えるひっそりとした草を何より愛している。木々の濃い蔭の奥では、黄鸝がさえずっている。夕方になると、春雨を帯びた潮が急激に満ちてくる。人気のない野の渡し場には誰もおらず、一隻の小舟だけが水面に横たわり、自在で静かだ。', '「怜」是喜爱的意思；「涧」读 jiàn；「横」读 héng，横着。以动衬静，表达悠然自得的恬淡心境。', 24 WHERE NOT EXISTS (SELECT 1 FROM tang_poems WHERE title = '滁州西涧' AND author = '韦应物');
INSERT INTO tang_poems (num, title, author, dynasty, grade, content, pinyin, katakana, chars, note, ja_note, tip, sort) SELECT 25, '鹿柴', '王维', '唐', '四年级上册', '空山不见人
但闻人语响
返景入深林
复照青苔上', 'kōng shān bú jiàn rén
dàn wén rén yǔ xiǎng
fǎn yǐng rù shēn lín
fù zhào qīng tái shàng', 'コン シャン ブー ジエン レン
ダン ウェン レン ユ シヤン
ファン イン ル シェン リン
フ ジャオ チン タイ シャン', '[{"c":"空","p":"kōng","k":"コン","tone":1,"punct":false},{"c":"山","p":"shān","k":"シャン","tone":1,"punct":false},{"c":"不","p":"bú","k":"ブー","tone":2,"punct":false},{"c":"见","p":"jiàn","k":"ジエン","tone":4,"punct":false},{"c":"人","p":"rén","k":"レン","tone":2,"punct":false},{"c":"但","p":"dàn","k":"ダン","tone":4,"punct":false},{"c":"闻","p":"wén","k":"ウェン","tone":2,"punct":false},{"c":"人","p":"rén","k":"レン","tone":2,"punct":false},{"c":"语","p":"yǔ","k":"ユ","tone":3,"punct":false},{"c":"响","p":"xiǎng","k":"シヤン","tone":3,"punct":false},{"c":"返","p":"fǎn","k":"ファン","tone":3,"punct":false},{"c":"景","p":"yǐng","k":"イン","tone":3,"punct":false},{"c":"入","p":"rù","k":"ル","tone":4,"punct":false},{"c":"深","p":"shēn","k":"シェン","tone":1,"punct":false},{"c":"林","p":"lín","k":"リン","tone":2,"punct":false},{"c":"复","p":"fù","k":"フ","tone":4,"punct":false},{"c":"照","p":"zhào","k":"ジャオ","tone":4,"punct":false},{"c":"青","p":"qīng","k":"チン","tone":1,"punct":false},{"c":"苔","p":"tái","k":"タイ","tone":2,"punct":false},{"c":"上","p":"shàng","k":"シャン","tone":4,"punct":false}]', '空旷寂静的山林里看不见一个人影，只听到有人说话的声音在林间回荡。夕阳的余晖照进幽深的树林，又洒落在青青的苔藓上。诗人以声音反衬空山，以光影点缀深林，营造出一种空灵幽静的禅意境界。', '広く静まり返った山の中では人影も見えず、人の話し声だけが林間にこだましている。夕日の残光が深い林の中に差し込み、青々とした苔の上にまた照り映えている。音で空山の静けさを引き立て、光と影で深い林を彩り、幽玄で禅の趣のある境地を作り上げている。', '「鹿柴」的「柴」读 zhài，指栅栏；「返景」的「景」读 yǐng，同「影」，指夕阳返照的光影。', 25 WHERE NOT EXISTS (SELECT 1 FROM tang_poems WHERE title = '鹿柴' AND author = '王维');
INSERT INTO tang_poems (num, title, author, dynasty, grade, content, pinyin, katakana, chars, note, ja_note, tip, sort) SELECT 26, '暮江吟', '白居易', '唐', '四年级上册', '一道残阳铺水中
半江瑟瑟半江红
可怜九月初三夜
露似真珠月似弓', 'yí dào cán yáng pū shuǐ zhōng
bàn jiāng sè sè bàn jiāng hóng
kě lián jiǔ yuè chū sān yè
lù sì zhēn zhū yuè sì gōng', 'イー ダオ ツァン ヤン プー シュイ ジョン
バン ジヤン ス ス バン ジヤン ホン
ケ リエン ジウ ユエ チウー サン イエ
ル ス ジェン ジウー ユエ ス ゴン', '[{"c":"一","p":"yí","k":"イー","tone":2,"punct":false},{"c":"道","p":"dào","k":"ダオ","tone":4,"punct":false},{"c":"残","p":"cán","k":"ツァン","tone":2,"punct":false},{"c":"阳","p":"yáng","k":"ヤン","tone":2,"punct":false},{"c":"铺","p":"pū","k":"プー","tone":1,"punct":false},{"c":"水","p":"shuǐ","k":"シュイ","tone":3,"punct":false},{"c":"中","p":"zhōng","k":"ジョン","tone":1,"punct":false},{"c":"半","p":"bàn","k":"バン","tone":4,"punct":false},{"c":"江","p":"jiāng","k":"ジヤン","tone":1,"punct":false},{"c":"瑟","p":"sè","k":"ス","tone":4,"punct":false},{"c":"瑟","p":"sè","k":"ス","tone":4,"punct":false},{"c":"半","p":"bàn","k":"バン","tone":4,"punct":false},{"c":"江","p":"jiāng","k":"ジヤン","tone":1,"punct":false},{"c":"红","p":"hóng","k":"ホン","tone":2,"punct":false},{"c":"可","p":"kě","k":"ケ","tone":3,"punct":false},{"c":"怜","p":"lián","k":"リエン","tone":2,"punct":false},{"c":"九","p":"jiǔ","k":"ジウ","tone":3,"punct":false},{"c":"月","p":"yuè","k":"ユエ","tone":4,"punct":false},{"c":"初","p":"chū","k":"チウー","tone":1,"punct":false},{"c":"三","p":"sān","k":"サン","tone":1,"punct":false},{"c":"夜","p":"yè","k":"イエ","tone":4,"punct":false},{"c":"露","p":"lù","k":"ル","tone":4,"punct":false},{"c":"似","p":"sì","k":"ス","tone":4,"punct":false},{"c":"真","p":"zhēn","k":"ジェン","tone":1,"punct":false},{"c":"珠","p":"zhū","k":"ジウー","tone":1,"punct":false},{"c":"月","p":"yuè","k":"ユエ","tone":4,"punct":false},{"c":"似","p":"sì","k":"ス","tone":4,"punct":false},{"c":"弓","p":"gōng","k":"ゴン","tone":1,"punct":false}]', '一道夕阳的余晖柔和地铺在江面上，半边的江水呈现出碧绿色，另一半的江水在晚霞映照下红得耀眼。最可爱的是九月初三的夜晚，晶莹的露珠像珍珠一样圆润闪亮，弯弯的新月像一张精巧的弓挂在天上。', '一筋の夕日の残光がやさしく江面に広がり、半分の江水は碧緑に、もう半分は夕焼けに照らされてまぶしいほど赤く染まっている。最も愛らしいのは九月三日の夜で、透き通った露の玉は真珠のようにまん丸で輝き、細い三日月は精巧な弓のように空にかかっている。', '「铺」读 pū，柔和地铺开；「瑟瑟」形容碧绿色；「真珠」即珍珠。比喻精妙，尽显自然之美。', 26 WHERE NOT EXISTS (SELECT 1 FROM tang_poems WHERE title = '暮江吟' AND author = '白居易');
INSERT INTO tang_poems (num, title, author, dynasty, grade, content, pinyin, katakana, chars, note, ja_note, tip, sort) SELECT 27, '出塞', '王昌龄', '唐', '四年级上册', '秦时明月汉时关
万里长征人未还
但使龙城飞将在
不教胡马度阴山', 'qín shí míng yuè hàn shí guān
wàn lǐ cháng zhēng rén wèi huán
dàn shǐ lóng chéng fēi jiàng zài
bù jiào hú mǎ dù yīn shān', 'チン シ ミン ユエ ハン シ グアン
ワン リ チャン ジェン レン ウェイ フアン
ダン シ ロン チェン フェイ ジヤン ザイ
ブ ジアオ フー マ ドゥ イン シャン', '[{"c":"秦","p":"qín","k":"チン","tone":2,"punct":false},{"c":"时","p":"shí","k":"シ","tone":2,"punct":false},{"c":"明","p":"míng","k":"ミン","tone":2,"punct":false},{"c":"月","p":"yuè","k":"ユエ","tone":4,"punct":false},{"c":"汉","p":"hàn","k":"ハン","tone":4,"punct":false},{"c":"时","p":"shí","k":"シ","tone":2,"punct":false},{"c":"关","p":"guān","k":"グアン","tone":1,"punct":false},{"c":"万","p":"wàn","k":"ワン","tone":4,"punct":false},{"c":"里","p":"lǐ","k":"リ","tone":3,"punct":false},{"c":"长","p":"cháng","k":"チャン","tone":2,"punct":false},{"c":"征","p":"zhēng","k":"ジェン","tone":1,"punct":false},{"c":"人","p":"rén","k":"レン","tone":2,"punct":false},{"c":"未","p":"wèi","k":"ウェイ","tone":4,"punct":false},{"c":"还","p":"huán","k":"フアン","tone":2,"punct":false},{"c":"但","p":"dàn","k":"ダン","tone":4,"punct":false},{"c":"使","p":"shǐ","k":"シ","tone":3,"punct":false},{"c":"龙","p":"lóng","k":"ロン","tone":2,"punct":false},{"c":"城","p":"chéng","k":"チェン","tone":2,"punct":false},{"c":"飞","p":"fēi","k":"フェイ","tone":1,"punct":false},{"c":"将","p":"jiàng","k":"ジヤン","tone":4,"punct":false},{"c":"在","p":"zài","k":"ザイ","tone":4,"punct":false},{"c":"不","p":"bù","k":"ブ","tone":4,"punct":false},{"c":"教","p":"jiào","k":"ジアオ","tone":4,"punct":false},{"c":"胡","p":"hú","k":"フー","tone":2,"punct":false},{"c":"马","p":"mǎ","k":"マ","tone":3,"punct":false},{"c":"度","p":"dù","k":"ドゥ","tone":4,"punct":false},{"c":"阴","p":"yīn","k":"イン","tone":1,"punct":false},{"c":"山","p":"shān","k":"シャン","tone":1,"punct":false}]', '依旧是秦汉时期的明月照耀着边关，出征万里的将士们还没有回来。倘若当年镇守龙城的飞将军李广还在世，绝不会让北方胡人的战马越过阴山，侵犯我们的边疆。诗句表达了保家卫国的豪情与对良将的期盼。', '今もなお秦漢時代の明月が辺境の関所を照らし、万里の遠征に出た兵士たちはまだ帰っていない。もし昔、竜城を守った飛将軍李広が生きていたなら、北方の胡人の軍馬が陰山を越えて我が国に侵入することなど許さなかっただろう。国を守る志と名将への憧れが込められている。', '「还」读 huán，归来；「将」读 jiàng；「教」读 jiào，使、让；「不教」即不让。气势雄浑，意境开阔。', 27 WHERE NOT EXISTS (SELECT 1 FROM tang_poems WHERE title = '出塞' AND author = '王昌龄');
INSERT INTO tang_poems (num, title, author, dynasty, grade, content, pinyin, katakana, chars, note, ja_note, tip, sort) SELECT 28, '凉州词', '王翰', '唐', '四年级上册', '葡萄美酒夜光杯
欲饮琵琶马上催
醉卧沙场君莫笑
古来征战几人回', 'pú táo měi jiǔ yè guāng bēi
yù yǐn pí pa mǎ shàng cuī
zuì wò shā chǎng jūn mò xiào
gǔ lái zhēng zhàn jǐ rén huí', 'プー タオ メイ ジウ イエ グアン ベイ
ユ イン ピー パ マ シャン ツイ
ズイ ウォ シャー チャン ジュン モ シアオ
グ ライ ジェン ジャン ジ レン フイ', '[{"c":"葡","p":"pú","k":"プー","tone":2,"punct":false},{"c":"萄","p":"táo","k":"タオ","tone":2,"punct":false},{"c":"美","p":"měi","k":"メイ","tone":3,"punct":false},{"c":"酒","p":"jiǔ","k":"ジウ","tone":3,"punct":false},{"c":"夜","p":"yè","k":"イエ","tone":4,"punct":false},{"c":"光","p":"guāng","k":"グアン","tone":1,"punct":false},{"c":"杯","p":"bēi","k":"ベイ","tone":1,"punct":false},{"c":"欲","p":"yù","k":"ユ","tone":4,"punct":false},{"c":"饮","p":"yǐn","k":"イン","tone":3,"punct":false},{"c":"琵","p":"pí","k":"ピー","tone":2,"punct":false},{"c":"琶","p":"pa","k":"パ","tone":0,"punct":false},{"c":"马","p":"mǎ","k":"マ","tone":3,"punct":false},{"c":"上","p":"shàng","k":"シャン","tone":4,"punct":false},{"c":"催","p":"cuī","k":"ツイ","tone":1,"punct":false},{"c":"醉","p":"zuì","k":"ズイ","tone":4,"punct":false},{"c":"卧","p":"wò","k":"ウォ","tone":4,"punct":false},{"c":"沙","p":"shā","k":"シャー","tone":1,"punct":false},{"c":"场","p":"chǎng","k":"チャン","tone":3,"punct":false},{"c":"君","p":"jūn","k":"ジュン","tone":1,"punct":false},{"c":"莫","p":"mò","k":"モ","tone":4,"punct":false},{"c":"笑","p":"xiào","k":"シアオ","tone":4,"punct":false},{"c":"古","p":"gǔ","k":"グ","tone":3,"punct":false},{"c":"来","p":"lái","k":"ライ","tone":2,"punct":false},{"c":"征","p":"zhēng","k":"ジェン","tone":1,"punct":false},{"c":"战","p":"zhàn","k":"ジャン","tone":4,"punct":false},{"c":"几","p":"jǐ","k":"ジ","tone":3,"punct":false},{"c":"人","p":"rén","k":"レン","tone":2,"punct":false},{"c":"回","p":"huí","k":"フイ","tone":2,"punct":false}]', '醇香的葡萄美酒倒满了华美的夜光杯，将士们刚想举杯痛饮，马背上就响起了催促进军的琵琶声。如果我们喝醉了倒在战场上，请诸位不要见笑，自古以来出征打仗的人，又有几个能平安活着回来呢？语气豪放而悲壮。', '芳醇な葡萄の美酒が豪華な夜光杯に満たされ、兵士たちが杯を挙げようとした途端、馬上から進軍を促す琵琶の音が響いてきた。もし私たちが酔って戦場に倒れたら、どうか皆さん笑わないでほしい。古来、遠征に旅立った兵士のうち、無事に生きて帰れた者が何人いただろうか。', '「葡萄」常读 pú táo（口语也读轻声 pú tao）；「琵琶」常读 pí pa。语言豪放洒脱，尽显边塞将士的旷达与悲壮。', 28 WHERE NOT EXISTS (SELECT 1 FROM tang_poems WHERE title = '凉州词' AND author = '王翰');
INSERT INTO tang_poems (num, title, author, dynasty, grade, content, pinyin, katakana, chars, note, ja_note, tip, sort) SELECT 29, '芙蓉楼送辛渐', '王昌龄', '唐', '四年级下册', '寒雨连江夜入吴
平明送客楚山孤
洛阳亲友如相问
一片冰心在玉壶', 'hán yǔ lián jiāng yè rù wú
píng míng sòng kè chǔ shān gū
luò yáng qīn yǒu rú xiāng wèn
yí piàn bīng xīn zài yù hú', 'ハン ユ リエン ジヤン イエ ル ウー
ピン ミン ソン ケ チウ シャン グー
ルオ ヤン チン オウ ルー シヤン ウェン
イー ピエン ビン シン ザイ ユ フー', '[{"c":"寒","p":"hán","k":"ハン","tone":2,"punct":false},{"c":"雨","p":"yǔ","k":"ユ","tone":3,"punct":false},{"c":"连","p":"lián","k":"リエン","tone":2,"punct":false},{"c":"江","p":"jiāng","k":"ジヤン","tone":1,"punct":false},{"c":"夜","p":"yè","k":"イエ","tone":4,"punct":false},{"c":"入","p":"rù","k":"ル","tone":4,"punct":false},{"c":"吴","p":"wú","k":"ウー","tone":2,"punct":false},{"c":"平","p":"píng","k":"ピン","tone":2,"punct":false},{"c":"明","p":"míng","k":"ミン","tone":2,"punct":false},{"c":"送","p":"sòng","k":"ソン","tone":4,"punct":false},{"c":"客","p":"kè","k":"ケ","tone":4,"punct":false},{"c":"楚","p":"chǔ","k":"チウ","tone":3,"punct":false},{"c":"山","p":"shān","k":"シャン","tone":1,"punct":false},{"c":"孤","p":"gū","k":"グー","tone":1,"punct":false},{"c":"洛","p":"luò","k":"ルオ","tone":4,"punct":false},{"c":"阳","p":"yáng","k":"ヤン","tone":2,"punct":false},{"c":"亲","p":"qīn","k":"チン","tone":1,"punct":false},{"c":"友","p":"yǒu","k":"オウ","tone":3,"punct":false},{"c":"如","p":"rú","k":"ルー","tone":2,"punct":false},{"c":"相","p":"xiāng","k":"シヤン","tone":1,"punct":false},{"c":"问","p":"wèn","k":"ウェン","tone":4,"punct":false},{"c":"一","p":"yí","k":"イー","tone":2,"punct":false},{"c":"片","p":"piàn","k":"ピエン","tone":4,"punct":false},{"c":"冰","p":"bīng","k":"ビン","tone":1,"punct":false},{"c":"心","p":"xīn","k":"シン","tone":1,"punct":false},{"c":"在","p":"zài","k":"ザイ","tone":4,"punct":false},{"c":"玉","p":"yù","k":"ユ","tone":4,"punct":false},{"c":"壶","p":"hú","k":"フー","tone":2,"punct":false}]', '寒冷的秋雨连夜洒满吴地，江水与夜色连成一片，清晨我送友人辛渐远行，只留下楚地的青山孤零零地伫立在江边。如果洛阳的亲朋好友问起我的近况，请告诉他们，我依然像玉壶中的冰一样，保持着纯洁高洁的品格。', '冷たい秋雨が一晩中呉の地に降り注ぎ、江水と夜の闇が一つにつながっている。明け方、友人の辛漸を見送ると、楚の地の青山だけが川辺にぽつんと佇んでいた。洛陽の親戚や友人が私の近況を尋ねたら、玉の壺の中の氷のように、今もなお清く高潔な志を保っていると伝えてほしい。', '「平明」指天刚亮；「孤」读 gū，既写山形，也衬离情；「冰心」比喻心地纯洁、操守清白。', 29 WHERE NOT EXISTS (SELECT 1 FROM tang_poems WHERE title = '芙蓉楼送辛渐' AND author = '王昌龄');
INSERT INTO tang_poems (num, title, author, dynasty, grade, content, pinyin, katakana, chars, note, ja_note, tip, sort) SELECT 30, '塞下曲·月黑雁飞高', '卢纶', '唐', '四年级下册', '月黑雁飞高
单于夜遁逃
欲将轻骑逐
大雪满弓刀', 'yuè hēi yàn fēi gāo
chán yú yè dùn táo
yù jiāng qīng qí zhú
dà xuě mǎn gōng dāo', 'ユエ ヘイ イエン フェイ ガオ
チャン ユー イエ ドゥン タオ
ユ ジヤン チン チー ジウー
ダ シュエ マン ゴン ダオ', '[{"c":"月","p":"yuè","k":"ユエ","tone":4,"punct":false},{"c":"黑","p":"hēi","k":"ヘイ","tone":1,"punct":false},{"c":"雁","p":"yàn","k":"イエン","tone":4,"punct":false},{"c":"飞","p":"fēi","k":"フェイ","tone":1,"punct":false},{"c":"高","p":"gāo","k":"ガオ","tone":1,"punct":false},{"c":"单","p":"chán","k":"チャン","tone":2,"punct":false},{"c":"于","p":"yú","k":"ユー","tone":2,"punct":false},{"c":"夜","p":"yè","k":"イエ","tone":4,"punct":false},{"c":"遁","p":"dùn","k":"ドゥン","tone":4,"punct":false},{"c":"逃","p":"táo","k":"タオ","tone":2,"punct":false},{"c":"欲","p":"yù","k":"ユ","tone":4,"punct":false},{"c":"将","p":"jiāng","k":"ジヤン","tone":1,"punct":false},{"c":"轻","p":"qīng","k":"チン","tone":1,"punct":false},{"c":"骑","p":"qí","k":"チー","tone":2,"punct":false},{"c":"逐","p":"zhú","k":"ジウー","tone":2,"punct":false},{"c":"大","p":"dà","k":"ダ","tone":4,"punct":false},{"c":"雪","p":"xuě","k":"シュエ","tone":3,"punct":false},{"c":"满","p":"mǎn","k":"マン","tone":3,"punct":false},{"c":"弓","p":"gōng","k":"ゴン","tone":1,"punct":false},{"c":"刀","p":"dāo","k":"ダオ","tone":1,"punct":false}]', '夜黑风高，没有月光，大雁受惊展翅高飞。敌军的单于趁着夜色狼狈地逃跑，我军将士得知后，立刻骑上轻快的战马奋勇追击。此时大雪纷飞，厚厚的积雪落满了将士们手中的弓和腰间的战刀，场面威武壮烈。', '月も出ない暗い夜、風が吹き、雁が驚いて羽ばたき高く飛んでいく。敵軍の単于が夜の闇に乗じて慌てて逃げ出したのを知り、我が軍の将兵は直ちに軽快な軍馬に乗って勇敢に追撃した。ちょうど大雪が降りしきり、厚い雪が将兵たちの手の弓や腰の戦刀に積もっていく。威武で壮絶な場面だ。', '「单于」读 chán yú，匈奴首领；「骑」现统读 qí（旧读 jì）；「将」读 jiāng，率领。用词凝练，动感十足。', 30 WHERE NOT EXISTS (SELECT 1 FROM tang_poems WHERE title = '塞下曲·月黑雁飞高' AND author = '卢纶');
INSERT INTO tang_poems (num, title, author, dynasty, grade, content, pinyin, katakana, chars, note, ja_note, tip, sort) SELECT 31, '江畔独步寻花·其六', '杜甫', '唐', '四年级下册', '黄四娘家花满蹊
千朵万朵压枝低
留连戏蝶时时舞
自在娇莺恰恰啼', 'huáng sì niáng jiā huā mǎn xī
qiān duǒ wàn duǒ yā zhī dī
liú lián xì dié shí shí wǔ
zì zài jiāo yīng qià qià tí', 'フアン ス ニヤン ジヤー フワー マン シー
チエン ドゥオ ワン ドゥオ ヤー ジ ディー
リウ リエン シ ディエ シ シ ウ
ズ ザイ ジアオ イン チヤ チヤ ティー', '[{"c":"黄","p":"huáng","k":"フアン","tone":2,"punct":false},{"c":"四","p":"sì","k":"ス","tone":4,"punct":false},{"c":"娘","p":"niáng","k":"ニヤン","tone":2,"punct":false},{"c":"家","p":"jiā","k":"ジヤー","tone":1,"punct":false},{"c":"花","p":"huā","k":"フワー","tone":1,"punct":false},{"c":"满","p":"mǎn","k":"マン","tone":3,"punct":false},{"c":"蹊","p":"xī","k":"シー","tone":1,"punct":false},{"c":"千","p":"qiān","k":"チエン","tone":1,"punct":false},{"c":"朵","p":"duǒ","k":"ドゥオ","tone":3,"punct":false},{"c":"万","p":"wàn","k":"ワン","tone":4,"punct":false},{"c":"朵","p":"duǒ","k":"ドゥオ","tone":3,"punct":false},{"c":"压","p":"yā","k":"ヤー","tone":1,"punct":false},{"c":"枝","p":"zhī","k":"ジ","tone":1,"punct":false},{"c":"低","p":"dī","k":"ディー","tone":1,"punct":false},{"c":"留","p":"liú","k":"リウ","tone":2,"punct":false},{"c":"连","p":"lián","k":"リエン","tone":2,"punct":false},{"c":"戏","p":"xì","k":"シ","tone":4,"punct":false},{"c":"蝶","p":"dié","k":"ディエ","tone":2,"punct":false},{"c":"时","p":"shí","k":"シ","tone":2,"punct":false},{"c":"时","p":"shí","k":"シ","tone":2,"punct":false},{"c":"舞","p":"wǔ","k":"ウ","tone":3,"punct":false},{"c":"自","p":"zì","k":"ズ","tone":4,"punct":false},{"c":"在","p":"zài","k":"ザイ","tone":4,"punct":false},{"c":"娇","p":"jiāo","k":"ジアオ","tone":1,"punct":false},{"c":"莺","p":"yīng","k":"イン","tone":1,"punct":false},{"c":"恰","p":"qià","k":"チヤ","tone":4,"punct":false},{"c":"恰","p":"qià","k":"チヤ","tone":4,"punct":false},{"c":"啼","p":"tí","k":"ティー","tone":2,"punct":false}]', '黄四娘家的小路旁开满了五颜六色的鲜花，千朵万朵沉甸甸的花朵把枝条都压得低垂下来。嬉闹留恋的彩蝶在花丛中时时翩翩起舞，自由自在的娇小黄莺在枝头恰恰啼鸣，声音婉转动听，让人流连忘返。', '黄四娘の家の小道には色とりどりの花が満開し、千輪万輪もの重たい花が枝を低く垂れ下がらせている。戯れて花に留まる色とりどりの蝶が時おりひらひらと舞い、自由気ままな愛らしい鶯が枝先でかん高くさえずっている。そのさえずりは調べのように美しく、人を夢中にさせる。', '「蹊」读 xī，小路；「留连」即留恋不舍；「恰恰」形容黄莺啼声和谐动听。全诗色彩明丽，充满生机。', 31 WHERE NOT EXISTS (SELECT 1 FROM tang_poems WHERE title = '江畔独步寻花·其六' AND author = '杜甫');
INSERT INTO tang_poems (num, title, author, dynasty, grade, content, pinyin, katakana, chars, note, ja_note, tip, sort) SELECT 32, '独坐敬亭山', '李白', '唐', '四年级下册', '众鸟高飞尽
孤云独去闲
相看两不厌
只有敬亭山', 'zhòng niǎo gāo fēi jìn
gū yún dú qù xián
xiāng kàn liǎng bú yàn
zhǐ yǒu jìng tíng shān', 'ジョン ニアオ ガオ フェイ ジン
グー ユン ドゥー チュ シエン
シヤン カン リヤン ブー イエン
ジ オウ ジン ティン シャン', '[{"c":"众","p":"zhòng","k":"ジョン","tone":4,"punct":false},{"c":"鸟","p":"niǎo","k":"ニアオ","tone":3,"punct":false},{"c":"高","p":"gāo","k":"ガオ","tone":1,"punct":false},{"c":"飞","p":"fēi","k":"フェイ","tone":1,"punct":false},{"c":"尽","p":"jìn","k":"ジン","tone":4,"punct":false},{"c":"孤","p":"gū","k":"グー","tone":1,"punct":false},{"c":"云","p":"yún","k":"ユン","tone":2,"punct":false},{"c":"独","p":"dú","k":"ドゥー","tone":2,"punct":false},{"c":"去","p":"qù","k":"チュ","tone":4,"punct":false},{"c":"闲","p":"xián","k":"シエン","tone":2,"punct":false},{"c":"相","p":"xiāng","k":"シヤン","tone":1,"punct":false},{"c":"看","p":"kàn","k":"カン","tone":4,"punct":false},{"c":"两","p":"liǎng","k":"リヤン","tone":3,"punct":false},{"c":"不","p":"bú","k":"ブー","tone":2,"punct":false},{"c":"厌","p":"yàn","k":"イエン","tone":4,"punct":false},{"c":"只","p":"zhǐ","k":"ジ","tone":3,"punct":false},{"c":"有","p":"yǒu","k":"オウ","tone":3,"punct":false},{"c":"敬","p":"jìng","k":"ジン","tone":4,"punct":false},{"c":"亭","p":"tíng","k":"ティン","tone":2,"punct":false},{"c":"山","p":"shān","k":"シャン","tone":1,"punct":false}]', '天上的群鸟高飞远走，直到消失在天际，一片孤云也独自悠闲地飘去，四周显得更加寂静。我和敬亭山默默相对，怎么看也看不厌烦，此时此刻，能理解我、陪伴我的，只有眼前这座静静的敬亭山了，寄托了诗人的孤独。', '空の鳥の群れは高く遠くへ飛び去り、ついには地平の彼方に消え、一筋の孤雲もひとりでにのんびりと流れ去って、周囲は一層静寂を増す。私と敬亭山は黙って向かい合い、見飽きることがない。この瞬間、私を理解し寄り添ってくれるのは、目の前の静かな敬亭山だけだ。', '「闲」形容云彩悠闲自在；「相看」的「看」读 kàn；「厌」读 yàn，满足。以山为友，寄托孤独与高洁。', 32 WHERE NOT EXISTS (SELECT 1 FROM tang_poems WHERE title = '独坐敬亭山' AND author = '李白');
INSERT INTO tang_poems (num, title, author, dynasty, grade, content, pinyin, katakana, chars, note, ja_note, tip, sort) SELECT 33, '山居秋暝', '王维', '唐', '五年级上册', '空山新雨后
天气晚来秋
明月松间照
清泉石上流
竹喧归浣女
莲动下渔舟
随意春芳歇
王孙自可留', 'kōng shān xīn yǔ hòu
tiān qì wǎn lái qiū
míng yuè sōng jiān zhào
qīng quán shí shàng liú
zhú xuān guī huàn nǚ
lián dòng xià yú zhōu
suí yì chūn fāng xiē
wáng sūn zì kě liú', 'コン シャン シン ユ ホウ
ティエン チ ワン ライ チウ
ミン ユエ ソン ジエン ジャオ
チン チュエン シ シャン リウ
ジウー シュエン グイ フアン ヌー
リエン ドン シヤ ユー ジョウ
スイ イ チュン ファン シエ
ワン スン ズ ケ リウ', '[{"c":"空","p":"kōng","k":"コン","tone":1,"punct":false},{"c":"山","p":"shān","k":"シャン","tone":1,"punct":false},{"c":"新","p":"xīn","k":"シン","tone":1,"punct":false},{"c":"雨","p":"yǔ","k":"ユ","tone":3,"punct":false},{"c":"后","p":"hòu","k":"ホウ","tone":4,"punct":false},{"c":"天","p":"tiān","k":"ティエン","tone":1,"punct":false},{"c":"气","p":"qì","k":"チ","tone":4,"punct":false},{"c":"晚","p":"wǎn","k":"ワン","tone":3,"punct":false},{"c":"来","p":"lái","k":"ライ","tone":2,"punct":false},{"c":"秋","p":"qiū","k":"チウ","tone":1,"punct":false},{"c":"明","p":"míng","k":"ミン","tone":2,"punct":false},{"c":"月","p":"yuè","k":"ユエ","tone":4,"punct":false},{"c":"松","p":"sōng","k":"ソン","tone":1,"punct":false},{"c":"间","p":"jiān","k":"ジエン","tone":1,"punct":false},{"c":"照","p":"zhào","k":"ジャオ","tone":4,"punct":false},{"c":"清","p":"qīng","k":"チン","tone":1,"punct":false},{"c":"泉","p":"quán","k":"チュエン","tone":2,"punct":false},{"c":"石","p":"shí","k":"シ","tone":2,"punct":false},{"c":"上","p":"shàng","k":"シャン","tone":4,"punct":false},{"c":"流","p":"liú","k":"リウ","tone":2,"punct":false},{"c":"竹","p":"zhú","k":"ジウー","tone":2,"punct":false},{"c":"喧","p":"xuān","k":"シュエン","tone":1,"punct":false},{"c":"归","p":"guī","k":"グイ","tone":1,"punct":false},{"c":"浣","p":"huàn","k":"フアン","tone":4,"punct":false},{"c":"女","p":"nǚ","k":"ヌー","tone":3,"punct":false},{"c":"莲","p":"lián","k":"リエン","tone":2,"punct":false},{"c":"动","p":"dòng","k":"ドン","tone":4,"punct":false},{"c":"下","p":"xià","k":"シヤ","tone":4,"punct":false},{"c":"渔","p":"yú","k":"ユー","tone":2,"punct":false},{"c":"舟","p":"zhōu","k":"ジョウ","tone":1,"punct":false},{"c":"随","p":"suí","k":"スイ","tone":2,"punct":false},{"c":"意","p":"yì","k":"イ","tone":4,"punct":false},{"c":"春","p":"chūn","k":"チュン","tone":1,"punct":false},{"c":"芳","p":"fāng","k":"ファン","tone":1,"punct":false},{"c":"歇","p":"xiē","k":"シエ","tone":1,"punct":false},{"c":"王","p":"wáng","k":"ワン","tone":2,"punct":false},{"c":"孙","p":"sūn","k":"スン","tone":1,"punct":false},{"c":"自","p":"zì","k":"ズ","tone":4,"punct":false},{"c":"可","p":"kě","k":"ケ","tone":3,"punct":false},{"c":"留","p":"liú","k":"リウ","tone":2,"punct":false}]', '空旷的群山沐浴过一场新雨，傍晚时分，天气格外凉爽，充满了秋意。皎洁的明月在松林间洒下清辉，清澈的泉水在山石上淙淙流淌。竹林里传来欢声笑语，是洗衣的女子归来；荷叶轻轻晃动，是渔船顺流而下。春日的芳菲任凭它消逝，秋天的山中依然美好，让人乐意长久停留。', '空山は新雨に洗われ、夕方はひときわ涼しく秋の趣に満ちる。明月が松林に清輝を注ぎ、清泉が岩上をせせらぎ流れる。竹林に笑い声が響くのは浣女の帰り、蓮が揺れるのは漁舟の下りだ。春の芳菲は散っても、秋山はなお美しく、人をして長く留まらせるに足る。', '「暝」读 míng，指傍晚；「浣女」读 huàn nǚ，洗衣女子。全诗诗中有画，动静相宜，寄托高洁情怀。', 33 WHERE NOT EXISTS (SELECT 1 FROM tang_poems WHERE title = '山居秋暝' AND author = '王维');
INSERT INTO tang_poems (num, title, author, dynasty, grade, content, pinyin, katakana, chars, note, ja_note, tip, sort) SELECT 34, '枫桥夜泊', '张继', '唐', '五年级上册', '月落乌啼霜满天
江枫渔火对愁眠
姑苏城外寒山寺
夜半钟声到客船', 'yuè luò wū tí shuāng mǎn tiān
jiāng fēng yú huǒ duì chóu mián
gū sū chéng wài hán shān sì
yè bàn zhōng shēng dào kè chuán', 'ユエ ルオ ウー ティー シュアン マン ティエン
ジヤン フェン ユー フオ ドゥイ チョウ ミエン
グー スー チェン ワイ ハン シャン ス
イエ バン ジョン シェン ダオ ケ チュアン', '[{"c":"月","p":"yuè","k":"ユエ","tone":4,"punct":false},{"c":"落","p":"luò","k":"ルオ","tone":4,"punct":false},{"c":"乌","p":"wū","k":"ウー","tone":1,"punct":false},{"c":"啼","p":"tí","k":"ティー","tone":2,"punct":false},{"c":"霜","p":"shuāng","k":"シュアン","tone":1,"punct":false},{"c":"满","p":"mǎn","k":"マン","tone":3,"punct":false},{"c":"天","p":"tiān","k":"ティエン","tone":1,"punct":false},{"c":"江","p":"jiāng","k":"ジヤン","tone":1,"punct":false},{"c":"枫","p":"fēng","k":"フェン","tone":1,"punct":false},{"c":"渔","p":"yú","k":"ユー","tone":2,"punct":false},{"c":"火","p":"huǒ","k":"フオ","tone":3,"punct":false},{"c":"对","p":"duì","k":"ドゥイ","tone":4,"punct":false},{"c":"愁","p":"chóu","k":"チョウ","tone":2,"punct":false},{"c":"眠","p":"mián","k":"ミエン","tone":2,"punct":false},{"c":"姑","p":"gū","k":"グー","tone":1,"punct":false},{"c":"苏","p":"sū","k":"スー","tone":1,"punct":false},{"c":"城","p":"chéng","k":"チェン","tone":2,"punct":false},{"c":"外","p":"wài","k":"ワイ","tone":4,"punct":false},{"c":"寒","p":"hán","k":"ハン","tone":2,"punct":false},{"c":"山","p":"shān","k":"シャン","tone":1,"punct":false},{"c":"寺","p":"sì","k":"ス","tone":4,"punct":false},{"c":"夜","p":"yè","k":"イエ","tone":4,"punct":false},{"c":"半","p":"bàn","k":"バン","tone":4,"punct":false},{"c":"钟","p":"zhōng","k":"ジョン","tone":1,"punct":false},{"c":"声","p":"shēng","k":"シェン","tone":1,"punct":false},{"c":"到","p":"dào","k":"ダオ","tone":4,"punct":false},{"c":"客","p":"kè","k":"ケ","tone":4,"punct":false},{"c":"船","p":"chuán","k":"チュアン","tone":2,"punct":false}]', '月亮缓缓落下，乌鸦在枝头啼叫，寒霜弥漫在江边的夜空。我对着岸边的枫树和江中闪烁的渔火，怀着满腹乡愁难以入眠。半夜时分，姑苏城外寒山寺的钟声穿过夜空，悠悠地传到了我乘坐的客船上，余韵悠长。', '月がゆっくり沈み、鴉が枝先で啼き、川辺の夜空に冷たい霜が満ちている。岸辺の楓と川面にまたたく漁火を眺めながら、故郷への思いに胸がいっぱいで眠れない。夜中、姑蘇城外の寒山寺の鐘の音が夜空を突き抜け、ゆったりと私の乗る客船まで届いてきた。', '「泊」读 bó，停船；「对愁眠」指伴着愁绪入眠。以「钟声」反衬夜静，意境幽深，余韵悠长。', 34 WHERE NOT EXISTS (SELECT 1 FROM tang_poems WHERE title = '枫桥夜泊' AND author = '张继');
INSERT INTO tang_poems (num, title, author, dynasty, grade, content, pinyin, katakana, chars, note, ja_note, tip, sort) SELECT 35, '游子吟', '孟郊', '唐', '五年级下册', '慈母手中线
游子身上衣
临行密密缝
意恐迟迟归
谁言寸草心
报得三春晖', 'cí mǔ shǒu zhōng xiàn
yóu zǐ shēn shàng yī
lín xíng mì mì féng
yì kǒng chí chí guī
shéi yán cùn cǎo xīn
bào dé sān chūn huī', 'ツ ム ショウ ジョン シエン
オウー ズ シェン シャン イー
リン シン ミ ミ フェン
イ コン チ チ グイ
シェイ イエン ツン ツァオ シン
バオ デー サン チュン フイ', '[{"c":"慈","p":"cí","k":"ツ","tone":2,"punct":false},{"c":"母","p":"mǔ","k":"ム","tone":3,"punct":false},{"c":"手","p":"shǒu","k":"ショウ","tone":3,"punct":false},{"c":"中","p":"zhōng","k":"ジョン","tone":1,"punct":false},{"c":"线","p":"xiàn","k":"シエン","tone":4,"punct":false},{"c":"游","p":"yóu","k":"オウー","tone":2,"punct":false},{"c":"子","p":"zǐ","k":"ズ","tone":3,"punct":false},{"c":"身","p":"shēn","k":"シェン","tone":1,"punct":false},{"c":"上","p":"shàng","k":"シャン","tone":4,"punct":false},{"c":"衣","p":"yī","k":"イー","tone":1,"punct":false},{"c":"临","p":"lín","k":"リン","tone":2,"punct":false},{"c":"行","p":"xíng","k":"シン","tone":2,"punct":false},{"c":"密","p":"mì","k":"ミ","tone":4,"punct":false},{"c":"密","p":"mì","k":"ミ","tone":4,"punct":false},{"c":"缝","p":"féng","k":"フェン","tone":2,"punct":false},{"c":"意","p":"yì","k":"イ","tone":4,"punct":false},{"c":"恐","p":"kǒng","k":"コン","tone":3,"punct":false},{"c":"迟","p":"chí","k":"チ","tone":2,"punct":false},{"c":"迟","p":"chí","k":"チ","tone":2,"punct":false},{"c":"归","p":"guī","k":"グイ","tone":1,"punct":false},{"c":"谁","p":"shéi","k":"シェイ","tone":2,"punct":false},{"c":"言","p":"yán","k":"イエン","tone":2,"punct":false},{"c":"寸","p":"cùn","k":"ツン","tone":4,"punct":false},{"c":"草","p":"cǎo","k":"ツァオ","tone":3,"punct":false},{"c":"心","p":"xīn","k":"シン","tone":1,"punct":false},{"c":"报","p":"bào","k":"バオ","tone":4,"punct":false},{"c":"得","p":"dé","k":"デー","tone":2,"punct":false},{"c":"三","p":"sān","k":"サン","tone":1,"punct":false},{"c":"春","p":"chūn","k":"チュン","tone":1,"punct":false},{"c":"晖","p":"huī","k":"フイ","tone":1,"punct":false}]', '慈祥的母亲手里拿着针线，为即将远行的儿子缝制身上的衣服。临走前一针一针缝得密密实实，生怕儿子在外面耽搁太久、迟迟不能归来。谁说像小草一样微弱的孝心，能够报答得了春天阳光般博大温暖的母爱呢？', '優しい母親が針と糸を手に、遠くへ旅立つ息子の服を縫い上げている。旅立ちの間際、一针一针丹念に縫い込み、息子が向こうで長く足止めを食らい、なかなか帰れないのではと心配している。小草のようなささやかな孝心が、春の日差しのように温かい母の愛に報いられるだろうか。', '「临行」指临走的时候；「意恐」指心里担心；「三春晖」指春天的阳光，比喻母爱。情感深挚，感人肺腑。', 35 WHERE NOT EXISTS (SELECT 1 FROM tang_poems WHERE title = '游子吟' AND author = '孟郊');
INSERT INTO tang_poems (num, title, author, dynasty, grade, content, pinyin, katakana, chars, note, ja_note, tip, sort) SELECT 36, '鸟鸣涧', '王维', '唐', '五年级下册', '人闲桂花落
夜静春山空
月出惊山鸟
时鸣春涧中', 'rén xián guì huā luò
yè jìng chūn shān kōng
yuè chū jīng shān niǎo
shí míng chūn jiàn zhōng', 'レン シエン グイ フワー ルオ
イエ ジン チュン シャン コン
ユエ チウー ジン シャン ニアオ
シ ミン チュン ジエン ジョン', '[{"c":"人","p":"rén","k":"レン","tone":2,"punct":false},{"c":"闲","p":"xián","k":"シエン","tone":2,"punct":false},{"c":"桂","p":"guì","k":"グイ","tone":4,"punct":false},{"c":"花","p":"huā","k":"フワー","tone":1,"punct":false},{"c":"落","p":"luò","k":"ルオ","tone":4,"punct":false},{"c":"夜","p":"yè","k":"イエ","tone":4,"punct":false},{"c":"静","p":"jìng","k":"ジン","tone":4,"punct":false},{"c":"春","p":"chūn","k":"チュン","tone":1,"punct":false},{"c":"山","p":"shān","k":"シャン","tone":1,"punct":false},{"c":"空","p":"kōng","k":"コン","tone":1,"punct":false},{"c":"月","p":"yuè","k":"ユエ","tone":4,"punct":false},{"c":"出","p":"chū","k":"チウー","tone":1,"punct":false},{"c":"惊","p":"jīng","k":"ジン","tone":1,"punct":false},{"c":"山","p":"shān","k":"シャン","tone":1,"punct":false},{"c":"鸟","p":"niǎo","k":"ニアオ","tone":3,"punct":false},{"c":"时","p":"shí","k":"シ","tone":2,"punct":false},{"c":"鸣","p":"míng","k":"ミン","tone":2,"punct":false},{"c":"春","p":"chūn","k":"チュン","tone":1,"punct":false},{"c":"涧","p":"jiàn","k":"ジエン","tone":4,"punct":false},{"c":"中","p":"zhōng","k":"ジョン","tone":1,"punct":false}]', '山中的人们十分悠闲，连桂花悄然飘落的声音都能察觉。夜深了，春天的山林显得格外空旷寂静。忽然月亮升起，惊动了栖息在山林中的鸟儿，它们不时在幽深的山涧中清脆地鸣叫几声，更衬托出山谷的幽静。', '山中の人々はとても心が穏やかで、桂花がひっそりと散る音さえ感じ取れる。夜が更けると、春の山林は一層広く静かに見える。突然月が昇ると、山林に止まっていた鳥が驚き、時おり深い山涧の中でさえずり声を上げ、その声がかえって谷の静けさを際立たせている。', '「闲」指安静、悠闲；「空」读 kōng，空旷；「涧」读 jiàn。以动衬静，营造空灵静谧的意境。', 36 WHERE NOT EXISTS (SELECT 1 FROM tang_poems WHERE title = '鸟鸣涧' AND author = '王维');
INSERT INTO tang_poems (num, title, author, dynasty, grade, content, pinyin, katakana, chars, note, ja_note, tip, sort) SELECT 37, '从军行·其四', '王昌龄', '唐', '五年级下册', '青海长云暗雪山
孤城遥望玉门关
黄沙百战穿金甲
不破楼兰终不还', 'qīng hǎi cháng yún àn xuě shān
gū chéng yáo wàng yù mén guān
huáng shā bǎi zhàn chuān jīn jiǎ
bú pò lóu lán zhōng bù huán', 'チン ハイ チャン ユン アン シュエ シャン
グー チェン ヤオー ワン ユ メン グアン
フアン シャー バイ ジャン チュアン ジン ジヤ
ブー ポ ロウ ラン ジョン ブ フアン', '[{"c":"青","p":"qīng","k":"チン","tone":1,"punct":false},{"c":"海","p":"hǎi","k":"ハイ","tone":3,"punct":false},{"c":"长","p":"cháng","k":"チャン","tone":2,"punct":false},{"c":"云","p":"yún","k":"ユン","tone":2,"punct":false},{"c":"暗","p":"àn","k":"アン","tone":4,"punct":false},{"c":"雪","p":"xuě","k":"シュエ","tone":3,"punct":false},{"c":"山","p":"shān","k":"シャン","tone":1,"punct":false},{"c":"孤","p":"gū","k":"グー","tone":1,"punct":false},{"c":"城","p":"chéng","k":"チェン","tone":2,"punct":false},{"c":"遥","p":"yáo","k":"ヤオー","tone":2,"punct":false},{"c":"望","p":"wàng","k":"ワン","tone":4,"punct":false},{"c":"玉","p":"yù","k":"ユ","tone":4,"punct":false},{"c":"门","p":"mén","k":"メン","tone":2,"punct":false},{"c":"关","p":"guān","k":"グアン","tone":1,"punct":false},{"c":"黄","p":"huáng","k":"フアン","tone":2,"punct":false},{"c":"沙","p":"shā","k":"シャー","tone":1,"punct":false},{"c":"百","p":"bǎi","k":"バイ","tone":3,"punct":false},{"c":"战","p":"zhàn","k":"ジャン","tone":4,"punct":false},{"c":"穿","p":"chuān","k":"チュアン","tone":1,"punct":false},{"c":"金","p":"jīn","k":"ジン","tone":1,"punct":false},{"c":"甲","p":"jiǎ","k":"ジヤ","tone":3,"punct":false},{"c":"不","p":"bú","k":"ブー","tone":2,"punct":false},{"c":"破","p":"pò","k":"ポ","tone":4,"punct":false},{"c":"楼","p":"lóu","k":"ロウ","tone":2,"punct":false},{"c":"兰","p":"lán","k":"ラン","tone":2,"punct":false},{"c":"终","p":"zhōng","k":"ジョン","tone":1,"punct":false},{"c":"不","p":"bù","k":"ブ","tone":4,"punct":false},{"c":"还","p":"huán","k":"フアン","tone":2,"punct":false}]', '青海湖上蒸腾的云雾连绵不断，把远处终年积雪的祁连山都遮得暗淡无光。远远眺望孤城之外的玉门关，边塞将士们在黄沙漫天的战场上身经百战，连坚固的铁甲都被磨穿了。不打败进犯的敌人，我们誓死也不回家！', '青海湖から立ちのぼる雲気が果てしなく広がり、遠くの万年雪の祁连山まで薄暗く覆い隠している。孤城の彼方の玉門関を遠望する。辺境の将兵たちは黄砂舞う戦場で百戦を経験し、頑丈な鉄の鎧さえ摩耗して穴が開くほどだ。侵入してくる敵を倒さずして、私たちは決して帰還しない！', '「暗」读 àn，使暗淡；「穿」指磨穿；「还」读 huán。前两句写景苍凉，后两句直抒破敌报国的壮志。', 37 WHERE NOT EXISTS (SELECT 1 FROM tang_poems WHERE title = '从军行·其四' AND author = '王昌龄');
INSERT INTO tang_poems (num, title, author, dynasty, grade, content, pinyin, katakana, chars, note, ja_note, tip, sort) SELECT 38, '闻官军收河南河北', '杜甫', '唐', '五年级下册', '剑外忽传收蓟北
初闻涕泪满衣裳
却看妻子愁何在
漫卷诗书喜欲狂
白日放歌须纵酒
青春作伴好还乡
即从巴峡穿巫峡
便下襄阳向洛阳', 'jiàn wài hū chuán shōu jì běi
chū wén tì lèi mǎn yī cháng
què kàn qī zi chóu hé zài
màn juǎn shī shū xǐ yù kuáng
bái rì fàng gē xū zòng jiǔ
qīng chūn zuò bàn hǎo huán xiāng
jí cóng bā xiá chuān wū xiá
biàn xià xiāng yáng xiàng luò yáng', 'ジエン ワイ フー チュアン ショウ ジ ベイ
チウー ウェン ティ レイ マン イー チャン
チュエ カン チー ズ チョウ ヘー ザイ
マン ジュエン シ シウー シ ユ クアン
バイ ル ファン ゲー シュー ゾン ジウ
チン チュン ズオ バン ハオ フアン シヤン
ジー ツォン バー シヤー チュアン ウー シヤー
ビエン シヤ シヤン ヤン シヤン ルオ ヤン', '[{"c":"剑","p":"jiàn","k":"ジエン","tone":4,"punct":false},{"c":"外","p":"wài","k":"ワイ","tone":4,"punct":false},{"c":"忽","p":"hū","k":"フー","tone":1,"punct":false},{"c":"传","p":"chuán","k":"チュアン","tone":2,"punct":false},{"c":"收","p":"shōu","k":"ショウ","tone":1,"punct":false},{"c":"蓟","p":"jì","k":"ジ","tone":4,"punct":false},{"c":"北","p":"běi","k":"ベイ","tone":3,"punct":false},{"c":"初","p":"chū","k":"チウー","tone":1,"punct":false},{"c":"闻","p":"wén","k":"ウェン","tone":2,"punct":false},{"c":"涕","p":"tì","k":"ティ","tone":4,"punct":false},{"c":"泪","p":"lèi","k":"レイ","tone":4,"punct":false},{"c":"满","p":"mǎn","k":"マン","tone":3,"punct":false},{"c":"衣","p":"yī","k":"イー","tone":1,"punct":false},{"c":"裳","p":"cháng","k":"チャン","tone":2,"punct":false},{"c":"却","p":"què","k":"チュエ","tone":4,"punct":false},{"c":"看","p":"kàn","k":"カン","tone":4,"punct":false},{"c":"妻","p":"qī","k":"チー","tone":1,"punct":false},{"c":"子","p":"zi","k":"ズ","tone":0,"punct":false},{"c":"愁","p":"chóu","k":"チョウ","tone":2,"punct":false},{"c":"何","p":"hé","k":"ヘー","tone":2,"punct":false},{"c":"在","p":"zài","k":"ザイ","tone":4,"punct":false},{"c":"漫","p":"màn","k":"マン","tone":4,"punct":false},{"c":"卷","p":"juǎn","k":"ジュエン","tone":3,"punct":false},{"c":"诗","p":"shī","k":"シ","tone":1,"punct":false},{"c":"书","p":"shū","k":"シウー","tone":1,"punct":false},{"c":"喜","p":"xǐ","k":"シ","tone":3,"punct":false},{"c":"欲","p":"yù","k":"ユ","tone":4,"punct":false},{"c":"狂","p":"kuáng","k":"クアン","tone":2,"punct":false},{"c":"白","p":"bái","k":"バイ","tone":2,"punct":false},{"c":"日","p":"rì","k":"ル","tone":4,"punct":false},{"c":"放","p":"fàng","k":"ファン","tone":4,"punct":false},{"c":"歌","p":"gē","k":"ゲー","tone":1,"punct":false},{"c":"须","p":"xū","k":"シュー","tone":1,"punct":false},{"c":"纵","p":"zòng","k":"ゾン","tone":4,"punct":false},{"c":"酒","p":"jiǔ","k":"ジウ","tone":3,"punct":false},{"c":"青","p":"qīng","k":"チン","tone":1,"punct":false},{"c":"春","p":"chūn","k":"チュン","tone":1,"punct":false},{"c":"作","p":"zuò","k":"ズオ","tone":4,"punct":false},{"c":"伴","p":"bàn","k":"バン","tone":4,"punct":false},{"c":"好","p":"hǎo","k":"ハオ","tone":3,"punct":false},{"c":"还","p":"huán","k":"フアン","tone":2,"punct":false},{"c":"乡","p":"xiāng","k":"シヤン","tone":1,"punct":false},{"c":"即","p":"jí","k":"ジー","tone":2,"punct":false},{"c":"从","p":"cóng","k":"ツォン","tone":2,"punct":false},{"c":"巴","p":"bā","k":"バー","tone":1,"punct":false},{"c":"峡","p":"xiá","k":"シヤー","tone":2,"punct":false},{"c":"穿","p":"chuān","k":"チュアン","tone":1,"punct":false},{"c":"巫","p":"wū","k":"ウー","tone":1,"punct":false},{"c":"峡","p":"xiá","k":"シヤー","tone":2,"punct":false},{"c":"便","p":"biàn","k":"ビエン","tone":4,"punct":false},{"c":"下","p":"xià","k":"シヤ","tone":4,"punct":false},{"c":"襄","p":"xiāng","k":"シヤン","tone":1,"punct":false},{"c":"阳","p":"yáng","k":"ヤン","tone":2,"punct":false},{"c":"向","p":"xiàng","k":"シヤン","tone":4,"punct":false},{"c":"洛","p":"luò","k":"ルオ","tone":4,"punct":false},{"c":"阳","p":"yáng","k":"ヤン","tone":2,"punct":false}]', '剑门关外忽然传来收复蓟北的好消息，我刚听到时激动得涕泪横流，沾满了衣裳。回头再看妻子儿女，平日的忧愁哪里去了？我胡乱卷起诗书，高兴得快要发狂。白天放声高歌，还要开怀痛饮美酒，趁着明媚春光与家人一起返回故乡。心想着马上从巴峡穿过巫峡，顺流而下经过襄阳，直奔洛阳。', '剣門関の外で蓟北奪還の吉報が届き、聞いた瞬間、感激の涙が衣を濡らした。妻子を見れば日頃の憂いは消え、詩書を巻き上げ、嬉しさに狂いそうだ。白昼に高歌し、酒を酌み、麗らかな春光を伴に故郷へ帰ろう。巴峡から巫峡を抜け、襄陽を経て洛陽へ向かう我が身が目に浮かぶ。', '「裳」读 cháng，指下裙；「妻子」读 qī zi（古义指妻子儿女）；「卷」读 juǎn；「纵」读 zòng。全诗一气贯串，喜极而泣。', 38 WHERE NOT EXISTS (SELECT 1 FROM tang_poems WHERE title = '闻官军收河南河北' AND author = '杜甫');
INSERT INTO tang_poems (num, title, author, dynasty, grade, content, pinyin, katakana, chars, note, ja_note, tip, sort) SELECT 39, '凉州词', '王之涣', '唐', '五年级下册', '黄河远上白云间
一片孤城万仞山
羌笛何须怨杨柳
春风不度玉门关', 'huáng hé yuǎn shàng bái yún jiān
yí piàn gū chéng wàn rèn shān
qiāng dí hé xū yuàn yáng liǔ
chūn fēng bú dù yù mén guān', 'フアン ヘー ユエン シャン バイ ユン ジエン
イー ピエン グー チェン ワン レン シャン
チヤン ディー ヘー シュー ユエン ヤン リウ
チュン フェン ブー ドゥ ユ メン グアン', '[{"c":"黄","p":"huáng","k":"フアン","tone":2,"punct":false},{"c":"河","p":"hé","k":"ヘー","tone":2,"punct":false},{"c":"远","p":"yuǎn","k":"ユエン","tone":3,"punct":false},{"c":"上","p":"shàng","k":"シャン","tone":4,"punct":false},{"c":"白","p":"bái","k":"バイ","tone":2,"punct":false},{"c":"云","p":"yún","k":"ユン","tone":2,"punct":false},{"c":"间","p":"jiān","k":"ジエン","tone":1,"punct":false},{"c":"一","p":"yí","k":"イー","tone":2,"punct":false},{"c":"片","p":"piàn","k":"ピエン","tone":4,"punct":false},{"c":"孤","p":"gū","k":"グー","tone":1,"punct":false},{"c":"城","p":"chéng","k":"チェン","tone":2,"punct":false},{"c":"万","p":"wàn","k":"ワン","tone":4,"punct":false},{"c":"仞","p":"rèn","k":"レン","tone":4,"punct":false},{"c":"山","p":"shān","k":"シャン","tone":1,"punct":false},{"c":"羌","p":"qiāng","k":"チヤン","tone":1,"punct":false},{"c":"笛","p":"dí","k":"ディー","tone":2,"punct":false},{"c":"何","p":"hé","k":"ヘー","tone":2,"punct":false},{"c":"须","p":"xū","k":"シュー","tone":1,"punct":false},{"c":"怨","p":"yuàn","k":"ユエン","tone":4,"punct":false},{"c":"杨","p":"yáng","k":"ヤン","tone":2,"punct":false},{"c":"柳","p":"liǔ","k":"リウ","tone":3,"punct":false},{"c":"春","p":"chūn","k":"チュン","tone":1,"punct":false},{"c":"风","p":"fēng","k":"フェン","tone":1,"punct":false},{"c":"不","p":"bú","k":"ブー","tone":2,"punct":false},{"c":"度","p":"dù","k":"ドゥ","tone":4,"punct":false},{"c":"玉","p":"yù","k":"ユ","tone":4,"punct":false},{"c":"门","p":"mén","k":"メン","tone":2,"punct":false},{"c":"关","p":"guān","k":"グアン","tone":1,"punct":false}]', '远远望去，奔腾的黄河好像从白云缭绕的天际间奔流而来，一座孤独的边城矗立在万仞高山之中。羌笛何必吹奏那哀怨的《杨柳曲》来埋怨春光迟迟不来呢？因为和煦的春风本来就吹不到玉门关外这片荒凉的土地啊。', '遠く望むと、奔騰する黄河は白雲の立ち込める天際から流れてくるかのようだ。一つの孤城が万仞もの高い山々に囲まれて佇んでいる。羌笛がどうして哀切な「楊柳曲」を吹いて春の遅来を嘆くのか。それは温かな春風がもともと玉門関の外の荒涼とした土地までは吹いてこないからだ。', '「仞」读 rèn，古代长度单位；「羌笛」读 qiāng dí；「不度」的「度」读 dù，越过。意境苍凉悲壮，尽显边塞苦寒。', 39 WHERE NOT EXISTS (SELECT 1 FROM tang_poems WHERE title = '凉州词' AND author = '王之涣');
INSERT INTO tang_poems (num, title, author, dynasty, grade, content, pinyin, katakana, chars, note, ja_note, tip, sort) SELECT 40, '过故人庄', '孟浩然', '唐', '六年级上册', '故人具鸡黍
邀我至田家
绿树村边合
青山郭外斜
开轩面场圃
把酒话桑麻
待到重阳日
还来就菊花', 'gù rén jù jī shǔ
yāo wǒ zhì tián jiā
lǜ shù cūn biān hé
qīng shān guō wài xié
kāi xuān miàn cháng pǔ
bǎ jiǔ huà sāng má
dài dào chóng yáng rì
huán lái jiù jú huā', 'グ レン ジュ ジー シウ
ヤオー ウォ ジ ティエン ジヤー
リュー シウ ツン ビエン ヘー
チン シャン グオー ワイ シエ
カイ シュエン ミエン チャン プ
バ ジウ フワ サン マー
ダイ ダオ チョン ヤン ル
フアン ライ ジウ ジュー フワー', '[{"c":"故","p":"gù","k":"グ","tone":4,"punct":false},{"c":"人","p":"rén","k":"レン","tone":2,"punct":false},{"c":"具","p":"jù","k":"ジュ","tone":4,"punct":false},{"c":"鸡","p":"jī","k":"ジー","tone":1,"punct":false},{"c":"黍","p":"shǔ","k":"シウ","tone":3,"punct":false},{"c":"邀","p":"yāo","k":"ヤオー","tone":1,"punct":false},{"c":"我","p":"wǒ","k":"ウォ","tone":3,"punct":false},{"c":"至","p":"zhì","k":"ジ","tone":4,"punct":false},{"c":"田","p":"tián","k":"ティエン","tone":2,"punct":false},{"c":"家","p":"jiā","k":"ジヤー","tone":1,"punct":false},{"c":"绿","p":"lǜ","k":"リュー","tone":4,"punct":false},{"c":"树","p":"shù","k":"シウ","tone":4,"punct":false},{"c":"村","p":"cūn","k":"ツン","tone":1,"punct":false},{"c":"边","p":"biān","k":"ビエン","tone":1,"punct":false},{"c":"合","p":"hé","k":"ヘー","tone":2,"punct":false},{"c":"青","p":"qīng","k":"チン","tone":1,"punct":false},{"c":"山","p":"shān","k":"シャン","tone":1,"punct":false},{"c":"郭","p":"guō","k":"グオー","tone":1,"punct":false},{"c":"外","p":"wài","k":"ワイ","tone":4,"punct":false},{"c":"斜","p":"xié","k":"シエ","tone":2,"punct":false},{"c":"开","p":"kāi","k":"カイ","tone":1,"punct":false},{"c":"轩","p":"xuān","k":"シュエン","tone":1,"punct":false},{"c":"面","p":"miàn","k":"ミエン","tone":4,"punct":false},{"c":"场","p":"cháng","k":"チャン","tone":2,"punct":false},{"c":"圃","p":"pǔ","k":"プ","tone":3,"punct":false},{"c":"把","p":"bǎ","k":"バ","tone":3,"punct":false},{"c":"酒","p":"jiǔ","k":"ジウ","tone":3,"punct":false},{"c":"话","p":"huà","k":"フワ","tone":4,"punct":false},{"c":"桑","p":"sāng","k":"サン","tone":1,"punct":false},{"c":"麻","p":"má","k":"マー","tone":2,"punct":false},{"c":"待","p":"dài","k":"ダイ","tone":4,"punct":false},{"c":"到","p":"dào","k":"ダオ","tone":4,"punct":false},{"c":"重","p":"chóng","k":"チョン","tone":2,"punct":false},{"c":"阳","p":"yáng","k":"ヤン","tone":2,"punct":false},{"c":"日","p":"rì","k":"ル","tone":4,"punct":false},{"c":"还","p":"huán","k":"フアン","tone":2,"punct":false},{"c":"来","p":"lái","k":"ライ","tone":2,"punct":false},{"c":"就","p":"jiù","k":"ジウ","tone":4,"punct":false},{"c":"菊","p":"jú","k":"ジュー","tone":2,"punct":false},{"c":"花","p":"huā","k":"フワー","tone":1,"punct":false}]', '老朋友准备了丰盛的农家饭菜，邀请我到他乡下的家里做客。翠绿的树木环绕着村庄，将村子合抱起来；苍翠的青山横斜在城郭之外。推开窗户，面对着谷场和菜园，我们端起酒杯，悠闲地谈论着桑树和麻的长势。等到重阳节那天，我还要再来这里，观赏菊花，共饮美酒。', '旧友がご馳走を用意し、私を田舎の家に招いてくれた。緑の木々が村を取り囲み、翠色の青山が城郭の外に横たわっている。窓を開ければ打穀場や菜園に面し、杯を挙げながら桑や麻の生育を語り合う。重陽の日を待って、またここに来て菊を観賞し、共に酒を酌み交わそう。', '「鸡黍」的「黍」读 shǔ，指黄米饭；「郭」读 guō；「斜」统读 xié；「场圃」的「场」读 cháng；「还」读 huán。', 40 WHERE NOT EXISTS (SELECT 1 FROM tang_poems WHERE title = '过故人庄' AND author = '孟浩然');
INSERT INTO tang_poems (num, title, author, dynasty, grade, content, pinyin, katakana, chars, note, ja_note, tip, sort) SELECT 41, '回乡偶书·其一', '贺知章', '唐', '六年级上册', '少小离家老大回
乡音无改鬓毛衰
儿童相见不相识
笑问客从何处来', 'shào xiǎo lí jiā lǎo dà huí
xiāng yīn wú gǎi bìn máo shuāi
ér tóng xiāng jiàn bù xiāng shí
xiào wèn kè cóng hé chù lái', 'シャオ シアオ リー ジヤー ラオ ダ フイ
シヤン イン ウー ガイ ビン マオ シュワイ
アル トン シヤン ジエン ブ シヤン シ
シアオ ウェン ケ ツォン ヘー チウ ライ', '[{"c":"少","p":"shào","k":"シャオ","tone":4,"punct":false},{"c":"小","p":"xiǎo","k":"シアオ","tone":3,"punct":false},{"c":"离","p":"lí","k":"リー","tone":2,"punct":false},{"c":"家","p":"jiā","k":"ジヤー","tone":1,"punct":false},{"c":"老","p":"lǎo","k":"ラオ","tone":3,"punct":false},{"c":"大","p":"dà","k":"ダ","tone":4,"punct":false},{"c":"回","p":"huí","k":"フイ","tone":2,"punct":false},{"c":"乡","p":"xiāng","k":"シヤン","tone":1,"punct":false},{"c":"音","p":"yīn","k":"イン","tone":1,"punct":false},{"c":"无","p":"wú","k":"ウー","tone":2,"punct":false},{"c":"改","p":"gǎi","k":"ガイ","tone":3,"punct":false},{"c":"鬓","p":"bìn","k":"ビン","tone":4,"punct":false},{"c":"毛","p":"máo","k":"マオ","tone":2,"punct":false},{"c":"衰","p":"shuāi","k":"シュワイ","tone":1,"punct":false},{"c":"儿","p":"ér","k":"アル","tone":2,"punct":false},{"c":"童","p":"tóng","k":"トン","tone":2,"punct":false},{"c":"相","p":"xiāng","k":"シヤン","tone":1,"punct":false},{"c":"见","p":"jiàn","k":"ジエン","tone":4,"punct":false},{"c":"不","p":"bù","k":"ブ","tone":4,"punct":false},{"c":"相","p":"xiāng","k":"シヤン","tone":1,"punct":false},{"c":"识","p":"shí","k":"シ","tone":2,"punct":false},{"c":"笑","p":"xiào","k":"シアオ","tone":4,"punct":false},{"c":"问","p":"wèn","k":"ウェン","tone":4,"punct":false},{"c":"客","p":"kè","k":"ケ","tone":4,"punct":false},{"c":"从","p":"cóng","k":"ツォン","tone":2,"punct":false},{"c":"何","p":"hé","k":"ヘー","tone":2,"punct":false},{"c":"处","p":"chù","k":"チウ","tone":4,"punct":false},{"c":"来","p":"lái","k":"ライ","tone":2,"punct":false}]', '我少年时离开家乡，如今直到头发花白、年老体衰才回来。家乡的口音虽然没有改变，但两鬓的头发已经变得稀疏斑白、脱落不少。村里的孩子们看见我，都不认识我，笑着问这位客人是从哪里来的，令人既亲切又感伤。', '少年の頃に故郷を離れ、今では白髪になり年老いてから帰ってきた。故郷の訛りは変わっていないが、こめかみの髪はすっかり薄く白くなり、抜け落ちてしまった。村の子供たちは私を見ても誰だか分からず、このお客さんはどこから来たのかと笑いながら尋ねる。懐かしさと哀愁が交錯する。', '「少小」的「少」读 shào；「鬓」读 bìn；「衰」按教材现统读 shuāi（古音常读 cuī）。对比鲜明，感慨深沉。', 41 WHERE NOT EXISTS (SELECT 1 FROM tang_poems WHERE title = '回乡偶书·其一' AND author = '贺知章');
INSERT INTO tang_poems (num, title, author, dynasty, grade, content, pinyin, katakana, chars, note, ja_note, tip, sort) SELECT 42, '江南春', '杜牧', '唐', '六年级上册', '千里莺啼绿映红
水村山郭酒旗风
南朝四百八十寺
多少楼台烟雨中', 'qiān lǐ yīng tí lǜ yìng hóng
shuǐ cūn shān guō jiǔ qí fēng
nán cháo sì bǎi bā shí sì
duō shǎo lóu tái yān yǔ zhōng', 'チエン リ イン ティー リュー イン ホン
シュイ ツン シャン グオー ジウ チー フェン
ナン チャオ ス バイ バー シ ス
ドゥオー シャオ ロウ タイ イエン ユ ジョン', '[{"c":"千","p":"qiān","k":"チエン","tone":1,"punct":false},{"c":"里","p":"lǐ","k":"リ","tone":3,"punct":false},{"c":"莺","p":"yīng","k":"イン","tone":1,"punct":false},{"c":"啼","p":"tí","k":"ティー","tone":2,"punct":false},{"c":"绿","p":"lǜ","k":"リュー","tone":4,"punct":false},{"c":"映","p":"yìng","k":"イン","tone":4,"punct":false},{"c":"红","p":"hóng","k":"ホン","tone":2,"punct":false},{"c":"水","p":"shuǐ","k":"シュイ","tone":3,"punct":false},{"c":"村","p":"cūn","k":"ツン","tone":1,"punct":false},{"c":"山","p":"shān","k":"シャン","tone":1,"punct":false},{"c":"郭","p":"guō","k":"グオー","tone":1,"punct":false},{"c":"酒","p":"jiǔ","k":"ジウ","tone":3,"punct":false},{"c":"旗","p":"qí","k":"チー","tone":2,"punct":false},{"c":"风","p":"fēng","k":"フェン","tone":1,"punct":false},{"c":"南","p":"nán","k":"ナン","tone":2,"punct":false},{"c":"朝","p":"cháo","k":"チャオ","tone":2,"punct":false},{"c":"四","p":"sì","k":"ス","tone":4,"punct":false},{"c":"百","p":"bǎi","k":"バイ","tone":3,"punct":false},{"c":"八","p":"bā","k":"バー","tone":1,"punct":false},{"c":"十","p":"shí","k":"シ","tone":2,"punct":false},{"c":"寺","p":"sì","k":"ス","tone":4,"punct":false},{"c":"多","p":"duō","k":"ドゥオー","tone":1,"punct":false},{"c":"少","p":"shǎo","k":"シャオ","tone":3,"punct":false},{"c":"楼","p":"lóu","k":"ロウ","tone":2,"punct":false},{"c":"台","p":"tái","k":"タイ","tone":2,"punct":false},{"c":"烟","p":"yān","k":"イエン","tone":1,"punct":false},{"c":"雨","p":"yǔ","k":"ユ","tone":3,"punct":false},{"c":"中","p":"zhōng","k":"ジョン","tone":1,"punct":false}]', '辽阔的江南大地上，到处能听到黄莺婉转的啼鸣，绿树红花相互映衬，格外鲜艳。水边的村庄、山麓的城郭，处处酒旗招展，随风飘动。南朝修建的四百八十多座寺庙，如今有多少亭台楼阁，都笼罩在朦胧的烟雨之中，别有一番韵味。', '広大な江南の地では、あちこちで鶯のさえずりが聞こえ、緑の木々と赤い花が互いに映え合って鮮やかだ。水辺の村や山ふもとの城郭では酒旗が風になびく。南朝に建てられた四百八十もの寺院の楼閣は、今やどれもぼんやりとした煙雨の中に包まれ、独特の趣を漂わせている。', '「山郭」指山城；「朝」读 cháo，朝代；「南朝」指宋齐梁陈。写景有声有色，虚实结合，意境深远。', 42 WHERE NOT EXISTS (SELECT 1 FROM tang_poems WHERE title = '江南春' AND author = '杜牧');
INSERT INTO tang_poems (num, title, author, dynasty, grade, content, pinyin, katakana, chars, note, ja_note, tip, sort) SELECT 43, '寒食', '韩翃', '唐', '六年级下册', '春城无处不飞花
寒食东风御柳斜
日暮汉宫传蜡烛
轻烟散入五侯家', 'chūn chéng wú chù bù fēi huā
hán shí dōng fēng yù liǔ xié
rì mù hàn gōng chuán là zhú
qīng yān sàn rù wǔ hóu jiā', 'チュン チェン ウー チウ ブ フェイ フワー
ハン シ ドン フェン ユ リウ シエ
ル ム ハン ゴン チュアン ラ ジウー
チン イエン サン ル ウ ホウ ジヤー', '[{"c":"春","p":"chūn","k":"チュン","tone":1,"punct":false},{"c":"城","p":"chéng","k":"チェン","tone":2,"punct":false},{"c":"无","p":"wú","k":"ウー","tone":2,"punct":false},{"c":"处","p":"chù","k":"チウ","tone":4,"punct":false},{"c":"不","p":"bù","k":"ブ","tone":4,"punct":false},{"c":"飞","p":"fēi","k":"フェイ","tone":1,"punct":false},{"c":"花","p":"huā","k":"フワー","tone":1,"punct":false},{"c":"寒","p":"hán","k":"ハン","tone":2,"punct":false},{"c":"食","p":"shí","k":"シ","tone":2,"punct":false},{"c":"东","p":"dōng","k":"ドン","tone":1,"punct":false},{"c":"风","p":"fēng","k":"フェン","tone":1,"punct":false},{"c":"御","p":"yù","k":"ユ","tone":4,"punct":false},{"c":"柳","p":"liǔ","k":"リウ","tone":3,"punct":false},{"c":"斜","p":"xié","k":"シエ","tone":2,"punct":false},{"c":"日","p":"rì","k":"ル","tone":4,"punct":false},{"c":"暮","p":"mù","k":"ム","tone":4,"punct":false},{"c":"汉","p":"hàn","k":"ハン","tone":4,"punct":false},{"c":"宫","p":"gōng","k":"ゴン","tone":1,"punct":false},{"c":"传","p":"chuán","k":"チュアン","tone":2,"punct":false},{"c":"蜡","p":"là","k":"ラ","tone":4,"punct":false},{"c":"烛","p":"zhú","k":"ジウー","tone":2,"punct":false},{"c":"轻","p":"qīng","k":"チン","tone":1,"punct":false},{"c":"烟","p":"yān","k":"イエン","tone":1,"punct":false},{"c":"散","p":"sàn","k":"サン","tone":4,"punct":false},{"c":"入","p":"rù","k":"ル","tone":4,"punct":false},{"c":"五","p":"wǔ","k":"ウ","tone":3,"punct":false},{"c":"侯","p":"hóu","k":"ホウ","tone":2,"punct":false},{"c":"家","p":"jiā","k":"ジヤー","tone":1,"punct":false}]', '春天的长安城里，处处都有花瓣随风飞舞，寒食节这天，东风吹拂着皇家园林里的杨柳，枝条随风摇曳。傍晚时分，皇宫里开始传送新火点燃的蜡烛，轻烟袅袅，飘散进了王侯贵族的家中。诗歌描绘了寒食节的皇家气象与习俗。', '春の長安城では、あちこちで花びらが風に舞い、寒食節には東風が御苑の柳を吹き、枝が風になびいている。日暮れには宮中から新しい火で点けた蝋燭が伝えられ、かすかな煙がたなびいて王侯貴族の家々へと流れ込んでいく。寒食節の宮廷の風物と習俗を優美に描き出した作品である。', '「寒食」指清明节前一两天禁火吃冷食的节日；「传」读 chuán，传送；「侯」读 hóu。白描手法，含蓄隽永。', 43 WHERE NOT EXISTS (SELECT 1 FROM tang_poems WHERE title = '寒食' AND author = '韩翃');
INSERT INTO tang_poems (num, title, author, dynasty, grade, content, pinyin, katakana, chars, note, ja_note, tip, sort) SELECT 44, '马诗·其五', '李贺', '唐', '六年级下册', '大漠沙如雪
燕山月似钩
何当金络脑
快走踏清秋', 'dà mò shā rú xuě
yān shān yuè sì gōu
hé dāng jīn luò nǎo
kuài zǒu tà qīng qiū', 'ダ モ シャー ルー シュエ
イエン シャン ユエ ス ゴウ
ヘー ダン ジン ルオ ナオ
クワイ ゾウ タ チン チウ', '[{"c":"大","p":"dà","k":"ダ","tone":4,"punct":false},{"c":"漠","p":"mò","k":"モ","tone":4,"punct":false},{"c":"沙","p":"shā","k":"シャー","tone":1,"punct":false},{"c":"如","p":"rú","k":"ルー","tone":2,"punct":false},{"c":"雪","p":"xuě","k":"シュエ","tone":3,"punct":false},{"c":"燕","p":"yān","k":"イエン","tone":1,"punct":false},{"c":"山","p":"shān","k":"シャン","tone":1,"punct":false},{"c":"月","p":"yuè","k":"ユエ","tone":4,"punct":false},{"c":"似","p":"sì","k":"ス","tone":4,"punct":false},{"c":"钩","p":"gōu","k":"ゴウ","tone":1,"punct":false},{"c":"何","p":"hé","k":"ヘー","tone":2,"punct":false},{"c":"当","p":"dāng","k":"ダン","tone":1,"punct":false},{"c":"金","p":"jīn","k":"ジン","tone":1,"punct":false},{"c":"络","p":"luò","k":"ルオ","tone":4,"punct":false},{"c":"脑","p":"nǎo","k":"ナオ","tone":3,"punct":false},{"c":"快","p":"kuài","k":"クワイ","tone":4,"punct":false},{"c":"走","p":"zǒu","k":"ゾウ","tone":3,"punct":false},{"c":"踏","p":"tà","k":"タ","tone":4,"punct":false},{"c":"清","p":"qīng","k":"チン","tone":1,"punct":false},{"c":"秋","p":"qiū","k":"チウ","tone":1,"punct":false}]', '一望无际的沙漠里，白沙在月光下像皑皑白雪；燕山之上，弯弯的新月像一把精致的弯钩悬挂在夜空。骏马啊，你什么时候才能戴上黄金装饰的马笼头，在清爽宜人的秋日里纵横驰骋，大显身手呢？诗人借马抒怀，渴望建功立业。', '果てしない砂漠では、白沙が月光に照らされて雪のように見え、燕山の上では細い三日月が精巧な鉤のようにかかっている。駿馬よ、いつ黄金の轡を付け、爽やかな秋の空の下を縦横無尽に駆け抜け、腕を振るえるのか。詩人は馬に託して志を語り、功名成就への切望を込めた。', '「燕」读 yān，指燕山；「似」读 sì；「钩」读 gōu；「络脑」读 luò nǎo，马笼头。托物言志，渴望重用。', 44 WHERE NOT EXISTS (SELECT 1 FROM tang_poems WHERE title = '马诗·其五' AND author = '李贺');
INSERT INTO tang_poems (num, title, author, dynasty, grade, content, pinyin, katakana, chars, note, ja_note, tip, sort) SELECT 45, '相思', '王维', '唐', '课外拓展', '红豆生南国
春来发几枝
愿君多采撷
此物最相思', 'hóng dòu shēng nán guó
chūn lái fā jǐ zhī
yuàn jūn duō cǎi xié
cǐ wù zuì xiāng sī', 'ホン ドウ シェン ナン グオー
チュン ライ ファー ジ ジ
ユエン ジュン ドゥオー ツァイ シエ
ツ ウ ズイ シヤン ス', '[{"c":"红","p":"hóng","k":"ホン","tone":2,"punct":false},{"c":"豆","p":"dòu","k":"ドウ","tone":4,"punct":false},{"c":"生","p":"shēng","k":"シェン","tone":1,"punct":false},{"c":"南","p":"nán","k":"ナン","tone":2,"punct":false},{"c":"国","p":"guó","k":"グオー","tone":2,"punct":false},{"c":"春","p":"chūn","k":"チュン","tone":1,"punct":false},{"c":"来","p":"lái","k":"ライ","tone":2,"punct":false},{"c":"发","p":"fā","k":"ファー","tone":1,"punct":false},{"c":"几","p":"jǐ","k":"ジ","tone":3,"punct":false},{"c":"枝","p":"zhī","k":"ジ","tone":1,"punct":false},{"c":"愿","p":"yuàn","k":"ユエン","tone":4,"punct":false},{"c":"君","p":"jūn","k":"ジュン","tone":1,"punct":false},{"c":"多","p":"duō","k":"ドゥオー","tone":1,"punct":false},{"c":"采","p":"cǎi","k":"ツァイ","tone":3,"punct":false},{"c":"撷","p":"xié","k":"シエ","tone":2,"punct":false},{"c":"此","p":"cǐ","k":"ツ","tone":3,"punct":false},{"c":"物","p":"wù","k":"ウ","tone":4,"punct":false},{"c":"最","p":"zuì","k":"ズイ","tone":4,"punct":false},{"c":"相","p":"xiāng","k":"シヤン","tone":1,"punct":false},{"c":"思","p":"sī","k":"ス","tone":1,"punct":false}]', '鲜红的红豆生长在温暖的南方，春天到来时，不知又萌发出几根新的枝条？希望你多多采摘一些红豆，因为红豆最能寄托人们对远方亲人或恋人的相思之情。语言朴素自然，借物抒情，委婉动人，韵味悠长。', '真っ赤な红豆は暖かな南国に生え、春が来ると、また何本の新しい枝が芽吹くのだろうか。あなたにもどうぞたくさん红豆を摘んでほしい。この実は、遠く離れた家族や恋人への恋しさを一番よく託してくれるものだからだ。素朴で自然な言葉で、物に託して情を詠い、余韻が長い。', '「红豆」即相思豆；「几」读 jǐ；「撷」读 xié，采摘。借红豆寄托相思，语浅情深，委婉动人。', 45 WHERE NOT EXISTS (SELECT 1 FROM tang_poems WHERE title = '相思' AND author = '王维');
INSERT INTO tang_poems (num, title, author, dynasty, grade, content, pinyin, katakana, chars, note, ja_note, tip, sort) SELECT 46, '乌衣巷', '刘禹锡', '唐', '课外拓展', '朱雀桥边野草花
乌衣巷口夕阳斜
旧时王谢堂前燕
飞入寻常百姓家', 'zhū què qiáo biān yě cǎo huā
wū yī xiàng kǒu xī yáng xié
jiù shí wáng xiè táng qián yàn
fēi rù xún cháng bǎi xìng jiā', 'ジウー チュエ チアオ ビエン イエ ツァオ フワー
ウー イー シヤン コウ シー ヤン シエ
ジウ シ ワン シエ タン チエン イエン
フェイ ル シュン チャン バイ シン ジヤー', '[{"c":"朱","p":"zhū","k":"ジウー","tone":1,"punct":false},{"c":"雀","p":"què","k":"チュエ","tone":4,"punct":false},{"c":"桥","p":"qiáo","k":"チアオ","tone":2,"punct":false},{"c":"边","p":"biān","k":"ビエン","tone":1,"punct":false},{"c":"野","p":"yě","k":"イエ","tone":3,"punct":false},{"c":"草","p":"cǎo","k":"ツァオ","tone":3,"punct":false},{"c":"花","p":"huā","k":"フワー","tone":1,"punct":false},{"c":"乌","p":"wū","k":"ウー","tone":1,"punct":false},{"c":"衣","p":"yī","k":"イー","tone":1,"punct":false},{"c":"巷","p":"xiàng","k":"シヤン","tone":4,"punct":false},{"c":"口","p":"kǒu","k":"コウ","tone":3,"punct":false},{"c":"夕","p":"xī","k":"シー","tone":1,"punct":false},{"c":"阳","p":"yáng","k":"ヤン","tone":2,"punct":false},{"c":"斜","p":"xié","k":"シエ","tone":2,"punct":false},{"c":"旧","p":"jiù","k":"ジウ","tone":4,"punct":false},{"c":"时","p":"shí","k":"シ","tone":2,"punct":false},{"c":"王","p":"wáng","k":"ワン","tone":2,"punct":false},{"c":"谢","p":"xiè","k":"シエ","tone":4,"punct":false},{"c":"堂","p":"táng","k":"タン","tone":2,"punct":false},{"c":"前","p":"qián","k":"チエン","tone":2,"punct":false},{"c":"燕","p":"yàn","k":"イエン","tone":4,"punct":false},{"c":"飞","p":"fēi","k":"フェイ","tone":1,"punct":false},{"c":"入","p":"rù","k":"ル","tone":4,"punct":false},{"c":"寻","p":"xún","k":"シュン","tone":2,"punct":false},{"c":"常","p":"cháng","k":"チャン","tone":2,"punct":false},{"c":"百","p":"bǎi","k":"バイ","tone":3,"punct":false},{"c":"姓","p":"xìng","k":"シン","tone":4,"punct":false},{"c":"家","p":"jiā","k":"ジヤー","tone":1,"punct":false}]', '朱雀桥边长满了荒草野花，乌衣巷口只剩下夕阳斜照，显得格外冷清。当年住在王导、谢安等豪门大族宅邸里的燕子，如今都飞进了普通老百姓的房屋里筑巢。今昔对比，感慨世事沧桑、豪门盛衰无常，意味深长。', '朱雀橋のほとりには雑草や野花が茂り、烏衣巷の入口には夕日が斜めに照るだけで寂しい。かつて王導や謝安といった名門貴族の屋敷に住んでいた燕たちが、今では普通の庶民の家々に飛び込んで巣を作っている。昔と今の対比により、世の移ろいと栄枯盛衰のはかなさを詠っている。', '「雀」读 què；「斜」统读 xié；「王谢」指东晋王导、谢安两大家族。小中见大，怀古伤今。', 46 WHERE NOT EXISTS (SELECT 1 FROM tang_poems WHERE title = '乌衣巷' AND author = '刘禹锡');
INSERT INTO tang_poems (num, title, author, dynasty, grade, content, pinyin, katakana, chars, note, ja_note, tip, sort) SELECT 47, '题都城南庄', '崔护', '唐', '课外拓展', '去年今日此门中
人面桃花相映红
人面不知何处去
桃花依旧笑春风', 'qù nián jīn rì cǐ mén zhōng
rén miàn táo huā xiāng yìng hóng
rén miàn bù zhī hé chù qù
táo huā yī jiù xiào chūn fēng', 'チュ ニエン ジン ル ツ メン ジョン
レン ミエン タオ フワー シヤン イン ホン
レン ミエン ブ ジ ヘー チウ チュ
タオ フワー イー ジウ シアオ チュン フェン', '[{"c":"去","p":"qù","k":"チュ","tone":4,"punct":false},{"c":"年","p":"nián","k":"ニエン","tone":2,"punct":false},{"c":"今","p":"jīn","k":"ジン","tone":1,"punct":false},{"c":"日","p":"rì","k":"ル","tone":4,"punct":false},{"c":"此","p":"cǐ","k":"ツ","tone":3,"punct":false},{"c":"门","p":"mén","k":"メン","tone":2,"punct":false},{"c":"中","p":"zhōng","k":"ジョン","tone":1,"punct":false},{"c":"人","p":"rén","k":"レン","tone":2,"punct":false},{"c":"面","p":"miàn","k":"ミエン","tone":4,"punct":false},{"c":"桃","p":"táo","k":"タオ","tone":2,"punct":false},{"c":"花","p":"huā","k":"フワー","tone":1,"punct":false},{"c":"相","p":"xiāng","k":"シヤン","tone":1,"punct":false},{"c":"映","p":"yìng","k":"イン","tone":4,"punct":false},{"c":"红","p":"hóng","k":"ホン","tone":2,"punct":false},{"c":"人","p":"rén","k":"レン","tone":2,"punct":false},{"c":"面","p":"miàn","k":"ミエン","tone":4,"punct":false},{"c":"不","p":"bù","k":"ブ","tone":4,"punct":false},{"c":"知","p":"zhī","k":"ジ","tone":1,"punct":false},{"c":"何","p":"hé","k":"ヘー","tone":2,"punct":false},{"c":"处","p":"chù","k":"チウ","tone":4,"punct":false},{"c":"去","p":"qù","k":"チュ","tone":4,"punct":false},{"c":"桃","p":"táo","k":"タオ","tone":2,"punct":false},{"c":"花","p":"huā","k":"フワー","tone":1,"punct":false},{"c":"依","p":"yī","k":"イー","tone":1,"punct":false},{"c":"旧","p":"jiù","k":"ジウ","tone":4,"punct":false},{"c":"笑","p":"xiào","k":"シアオ","tone":4,"punct":false},{"c":"春","p":"chūn","k":"チュン","tone":1,"punct":false},{"c":"风","p":"fēng","k":"フェン","tone":1,"punct":false}]', '去年的今天，就在这个院门之中，那位姑娘美丽的脸庞和盛开的桃花相互映衬，显得格外娇艳动人。如今再来寻访，姑娘不知已经去了哪里，只有满树盛开的桃花依然像去年一样，在春风中灿烂地绽放，徒留惆怅。', '去年の今日、この門の中で、美しい娘の顔と満開の桃花が互いに映え合い、一層愛らしく艶やかだった。今また尋ねてくると、娘はどこへ行ってしまったのか分からず、満開の桃花だけが去年と変わらず春風の中で爛漫と咲き誇り、訪れた人に名残惜しさと惆怅を残している。', '「相映红」指互相映衬得红艳；「依旧」的「一」读本调 yī；「笑春风」运用拟人，以乐景写哀情。', 47 WHERE NOT EXISTS (SELECT 1 FROM tang_poems WHERE title = '题都城南庄' AND author = '崔护');
INSERT INTO tang_poems (num, title, author, dynasty, grade, content, pinyin, katakana, chars, note, ja_note, tip, sort) SELECT 48, '乐游原', '李商隐', '唐', '课外拓展', '向晚意不适
驱车登古原
夕阳无限好
只是近黄昏', 'xiàng wǎn yì bú shì
qū chē dēng gǔ yuán
xī yáng wú xiàn hǎo
zhǐ shì jìn huáng hūn', 'シヤン ワン イ ブー シ
チュー チャー デン グ ユエン
シー ヤン ウー シエン ハオ
ジ シ ジン フアン フン', '[{"c":"向","p":"xiàng","k":"シヤン","tone":4,"punct":false},{"c":"晚","p":"wǎn","k":"ワン","tone":3,"punct":false},{"c":"意","p":"yì","k":"イ","tone":4,"punct":false},{"c":"不","p":"bú","k":"ブー","tone":2,"punct":false},{"c":"适","p":"shì","k":"シ","tone":4,"punct":false},{"c":"驱","p":"qū","k":"チュー","tone":1,"punct":false},{"c":"车","p":"chē","k":"チャー","tone":1,"punct":false},{"c":"登","p":"dēng","k":"デン","tone":1,"punct":false},{"c":"古","p":"gǔ","k":"グ","tone":3,"punct":false},{"c":"原","p":"yuán","k":"ユエン","tone":2,"punct":false},{"c":"夕","p":"xī","k":"シー","tone":1,"punct":false},{"c":"阳","p":"yáng","k":"ヤン","tone":2,"punct":false},{"c":"无","p":"wú","k":"ウー","tone":2,"punct":false},{"c":"限","p":"xiàn","k":"シエン","tone":4,"punct":false},{"c":"好","p":"hǎo","k":"ハオ","tone":3,"punct":false},{"c":"只","p":"zhǐ","k":"ジ","tone":3,"punct":false},{"c":"是","p":"shì","k":"シ","tone":4,"punct":false},{"c":"近","p":"jìn","k":"ジン","tone":4,"punct":false},{"c":"黄","p":"huáng","k":"フアン","tone":2,"punct":false},{"c":"昏","p":"hūn","k":"フン","tone":1,"punct":false}]', '傍晚时分，我的心情有些烦闷不舒畅，便驾着车登上古老的开阔高原，想眺望远方散散心。只见夕阳的光辉无限美好，绚烂辉煌，只可惜已经接近黄昏，美好的时光转瞬即逝，流露出对时光流逝的惋惜与无奈。', '夕方、心にわだかまりがあって晴れず、車を駆って古い高原に登り、遠くを眺めて気晴らしをしようとした。夕日の輝きは限りなく美しく、絢爛と輝いている。ただ残念なのは、もう黄昏時に近づいており、美しい時光があっという間に過ぎ去ることだ。時の流れへの惜しみとやるせなさが漂う。', '「向晚」指傍晚；「适」读 shì，舒适；「只是」是只可惜的意思；「近」读 jìn。借夕阳抒发迟暮之感。', 48 WHERE NOT EXISTS (SELECT 1 FROM tang_poems WHERE title = '乐游原' AND author = '李商隐');
INSERT INTO tang_poems (num, title, author, dynasty, grade, content, pinyin, katakana, chars, note, ja_note, tip, sort) SELECT 49, '贾生', '李商隐', '唐', '课外拓展', '宣室求贤访逐臣
贾生才调更无伦
可怜夜半虚前席
不问苍生问鬼神', 'xuān shì qiú xián fǎng zhú chén
jiǎ shēng cái diào gèng wú lún
kě lián yè bàn xū qián xí
bú wèn cāng shēng wèn guǐ shén', 'シュエン シ チウ シエン ファン ジウー チェン
ジヤ シェン ツァイ ディアオ ゲン ウー ルン
ケ リエン イエ バン シュー チエン シー
ブー ウェン ツァン シェン ウェン グイ シェン', '[{"c":"宣","p":"xuān","k":"シュエン","tone":1,"punct":false},{"c":"室","p":"shì","k":"シ","tone":4,"punct":false},{"c":"求","p":"qiú","k":"チウ","tone":2,"punct":false},{"c":"贤","p":"xián","k":"シエン","tone":2,"punct":false},{"c":"访","p":"fǎng","k":"ファン","tone":3,"punct":false},{"c":"逐","p":"zhú","k":"ジウー","tone":2,"punct":false},{"c":"臣","p":"chén","k":"チェン","tone":2,"punct":false},{"c":"贾","p":"jiǎ","k":"ジヤ","tone":3,"punct":false},{"c":"生","p":"shēng","k":"シェン","tone":1,"punct":false},{"c":"才","p":"cái","k":"ツァイ","tone":2,"punct":false},{"c":"调","p":"diào","k":"ディアオ","tone":4,"punct":false},{"c":"更","p":"gèng","k":"ゲン","tone":4,"punct":false},{"c":"无","p":"wú","k":"ウー","tone":2,"punct":false},{"c":"伦","p":"lún","k":"ルン","tone":2,"punct":false},{"c":"可","p":"kě","k":"ケ","tone":3,"punct":false},{"c":"怜","p":"lián","k":"リエン","tone":2,"punct":false},{"c":"夜","p":"yè","k":"イエ","tone":4,"punct":false},{"c":"半","p":"bàn","k":"バン","tone":4,"punct":false},{"c":"虚","p":"xū","k":"シュー","tone":1,"punct":false},{"c":"前","p":"qián","k":"チエン","tone":2,"punct":false},{"c":"席","p":"xí","k":"シー","tone":2,"punct":false},{"c":"不","p":"bú","k":"ブー","tone":2,"punct":false},{"c":"问","p":"wèn","k":"ウェン","tone":4,"punct":false},{"c":"苍","p":"cāng","k":"ツァン","tone":1,"punct":false},{"c":"生","p":"shēng","k":"シェン","tone":1,"punct":false},{"c":"问","p":"wèn","k":"ウェン","tone":4,"punct":false},{"c":"鬼","p":"guǐ","k":"グイ","tone":3,"punct":false},{"c":"神","p":"shén","k":"シェン","tone":2,"punct":false}]', '汉文帝在宣室求问贤才，召见了被贬谪的臣子贾谊。贾谊的才华与格调确实超群绝伦，无人能比。可惜谈到半夜，文帝虽然虚心地向前挪动坐席倾听，却不询问治理国家、关心百姓苍生的大事，只询问鬼神祭祀之类虚无缥缈的事情。', '漢の文帝は宣室で賢才を求め、左遷されていた賈誼を召し出した。賈生の才気と見識は確かに抜きんでていた。惜しむべきは夜半まで語り合い、文帝が身を乗り出して聞き入ったものの、国家の治世や蒼生の暮らしを尋ねず、鬼神や祭祀といった怪しげなことばかりを尋ねたことだ。', '「贾」读 jiǎ，指贾谊；「调」读 diào，才情；「虚前席」指移座向前倾听。托古讽今，讽刺统治者不顾民生。', 49 WHERE NOT EXISTS (SELECT 1 FROM tang_poems WHERE title = '贾生' AND author = '李商隐');
INSERT INTO tang_poems (num, title, author, dynasty, grade, content, pinyin, katakana, chars, note, ja_note, tip, sort) SELECT 50, '采莲曲', '王昌龄', '唐', '课外拓展', '荷叶罗裙一色裁
芙蓉向脸两边开
乱入池中看不见
闻歌始觉有人来', 'hé yè luó qún yí sè cái
fú róng xiàng liǎn liǎng biān kāi
luàn rù chí zhōng kàn bú jiàn
wén gē shǐ jué yǒu rén lái', 'ヘー イエ ルオー チュン イー ス ツァイ
フー ロン シヤン リエン リヤン ビエン カイ
ルアン ル チ ジョン カン ブー ジエン
ウェン ゲー シ ジュエ オウ レン ライ', '[{"c":"荷","p":"hé","k":"ヘー","tone":2,"punct":false},{"c":"叶","p":"yè","k":"イエ","tone":4,"punct":false},{"c":"罗","p":"luó","k":"ルオー","tone":2,"punct":false},{"c":"裙","p":"qún","k":"チュン","tone":2,"punct":false},{"c":"一","p":"yí","k":"イー","tone":2,"punct":false},{"c":"色","p":"sè","k":"ス","tone":4,"punct":false},{"c":"裁","p":"cái","k":"ツァイ","tone":2,"punct":false},{"c":"芙","p":"fú","k":"フー","tone":2,"punct":false},{"c":"蓉","p":"róng","k":"ロン","tone":2,"punct":false},{"c":"向","p":"xiàng","k":"シヤン","tone":4,"punct":false},{"c":"脸","p":"liǎn","k":"リエン","tone":3,"punct":false},{"c":"两","p":"liǎng","k":"リヤン","tone":3,"punct":false},{"c":"边","p":"biān","k":"ビエン","tone":1,"punct":false},{"c":"开","p":"kāi","k":"カイ","tone":1,"punct":false},{"c":"乱","p":"luàn","k":"ルアン","tone":4,"punct":false},{"c":"入","p":"rù","k":"ル","tone":4,"punct":false},{"c":"池","p":"chí","k":"チ","tone":2,"punct":false},{"c":"中","p":"zhōng","k":"ジョン","tone":1,"punct":false},{"c":"看","p":"kàn","k":"カン","tone":4,"punct":false},{"c":"不","p":"bú","k":"ブー","tone":2,"punct":false},{"c":"见","p":"jiàn","k":"ジエン","tone":4,"punct":false},{"c":"闻","p":"wén","k":"ウェン","tone":2,"punct":false},{"c":"歌","p":"gē","k":"ゲー","tone":1,"punct":false},{"c":"始","p":"shǐ","k":"シ","tone":3,"punct":false},{"c":"觉","p":"jué","k":"ジュエ","tone":2,"punct":false},{"c":"有","p":"yǒu","k":"オウ","tone":3,"punct":false},{"c":"人","p":"rén","k":"レン","tone":2,"punct":false},{"c":"来","p":"lái","k":"ライ","tone":2,"punct":false}]', '采莲女的绿色罗裙与田田的荷叶仿佛用同一种颜色裁剪而成，娇艳的脸庞与盛开的芙蓉花交相辉映，分不清哪是花哪是人。她们混入荷花池中便再也看不见身影，直到听到阵阵歌声传来，才惊觉采莲女们已经来了。', '蓮摘みの娘たちの緑の羅裙は、田々と茂る蓮の葉と同じ色で裁ち合わせたように見え、愛らしい顔立ちと満開の芙蓉の花が互いに照り映え、どちらが花でどちらが人か分からない。彼女たちが池の中に紛れ込むと姿が見えなくなり、さえずるような歌声が聞こえてきて、はじめて人が来たと気づく。人と花が一体となった美しい情景だ。', '「罗裙」指丝织的裙子；「一色」的「一」在四声「色」前读 yí；「见」读 jiàn；「觉」读 jué，察觉。人花相映，灵动鲜活。', 50 WHERE NOT EXISTS (SELECT 1 FROM tang_poems WHERE title = '采莲曲' AND author = '王昌龄');
