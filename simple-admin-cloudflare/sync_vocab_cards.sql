CREATE TABLE IF NOT EXISTS vocab_cards (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    num INTEGER NOT NULL UNIQUE,
    slug TEXT NOT NULL UNIQUE,
    en TEXT NOT NULL,
    ja TEXT NOT NULL,
    romaji TEXT DEFAULT '',
    zh TEXT NOT NULL,
    theme TEXT DEFAULT '',
    bg1 TEXT DEFAULT '',
    bg2 TEXT DEFAULT '',
    svg TEXT DEFAULT '',
    created_at TEXT DEFAULT CURRENT_TIMESTAMP,
    updated_at TEXT DEFAULT CURRENT_TIMESTAMP
  );
CREATE INDEX IF NOT EXISTS idx_vocab_cards_theme ON vocab_cards (theme);
INSERT OR IGNORE INTO menus (id, parent_id, title, name, path, component, icon, type, perm, sort) VALUES (104, 0, '三语词卡', 'Vocab', '/vocab', '', 'Postcard', 0, '', 16);
INSERT OR IGNORE INTO role_menus (menu_id, role_id) VALUES (104, 1);
INSERT OR IGNORE INTO menus (id, parent_id, title, name, path, component, icon, type, perm, sort) VALUES (105, 104, '词卡学习', 'VocabStudy', '/vocab/study', 'vocab/study/index', 'Reading', 1, '', 1);
INSERT OR IGNORE INTO role_menus (menu_id, role_id) VALUES (105, 1);
INSERT OR IGNORE INTO menus (id, parent_id, title, name, path, component, icon, type, perm, sort) VALUES (106, 104, '词卡编辑', 'VocabManage', '/vocab/manage', 'vocab/manage/index', 'EditPen', 1, 'vocab:list', 2);
INSERT OR IGNORE INTO role_menus (menu_id, role_id) VALUES (106, 1);
INSERT OR IGNORE INTO menus (id, parent_id, title, name, path, component, icon, type, perm, sort) VALUES (107, 106, '新增词卡', '', '', '', '', 2, 'vocab:create', 1);
INSERT OR IGNORE INTO role_menus (menu_id, role_id) VALUES (107, 1);
INSERT OR IGNORE INTO menus (id, parent_id, title, name, path, component, icon, type, perm, sort) VALUES (108, 106, '编辑词卡', '', '', '', '', 2, 'vocab:update', 2);
INSERT OR IGNORE INTO role_menus (menu_id, role_id) VALUES (108, 1);
INSERT OR IGNORE INTO menus (id, parent_id, title, name, path, component, icon, type, perm, sort) VALUES (109, 106, '删除词卡', '', '', '', '', 2, 'vocab:delete', 3);
INSERT OR IGNORE INTO role_menus (menu_id, role_id) VALUES (109, 1);
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 1, 'cat', 'cat', 'ねこ', 'neko', '猫', 'animal', '#fff7ed', '#ffedd5', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<path d="M242 224 C292 228 312 188 298 154" fill="none" stroke="#1e293b" stroke-width="24" stroke-linecap="round"/>
<path d="M242 224 C292 228 312 188 298 154" fill="none" stroke="#f97316" stroke-width="16" stroke-linecap="round"/>
<path d="M282 206 L296 212 M296 182 L306 186" stroke="#9a3412" stroke-width="5" stroke-linecap="round"/>
<ellipse cx="168" cy="212" rx="24" ry="28" fill="#f97316" stroke="#1e293b" stroke-width="4"/>
<ellipse cx="232" cy="212" rx="24" ry="28" fill="#f97316" stroke="#1e293b" stroke-width="4"/>
<path d="M166 236 C158 196 172 162 200 162 C228 162 242 196 234 236 Z" fill="#f97316" stroke="#1e293b" stroke-width="4"/>
<ellipse cx="200" cy="202" rx="18" ry="26" fill="#ffedd5"/>
<path d="M186 196 L186 234 M214 196 L214 234" stroke="#1e293b" stroke-width="3.5" stroke-linecap="round"/>
<ellipse cx="184" cy="238" rx="13" ry="8" fill="#f97316" stroke="#1e293b" stroke-width="3.5"/>
<ellipse cx="216" cy="238" rx="13" ry="8" fill="#f97316" stroke="#1e293b" stroke-width="3.5"/>
<polygon points="168,100 160,60 196,84" fill="#f97316" stroke="#1e293b" stroke-width="4" stroke-linejoin="round"/>
<polygon points="232,100 240,60 204,84" fill="#f97316" stroke="#1e293b" stroke-width="4" stroke-linejoin="round"/>
<polygon points="170,92 166,72 186,85" fill="#fda4af"/>
<polygon points="230,92 234,72 214,85" fill="#fda4af"/>
<circle cx="200" cy="124" r="42" fill="#f97316" stroke="#1e293b" stroke-width="4"/>
<path d="M190 85 L193 99 M210 85 L207 99 M200 83 L200 98 M160 118 L174 122 M240 118 L226 122" stroke="#9a3412" stroke-width="4.5" stroke-linecap="round"/>
<ellipse cx="184" cy="122" rx="6" ry="8" fill="#1e293b"/>
<ellipse cx="216" cy="122" rx="6" ry="8" fill="#1e293b"/>
<circle cx="186" cy="119" r="2" fill="#ffffff"/>
<circle cx="218" cy="119" r="2" fill="#ffffff"/>
<polygon points="194,136 206,136 200,143" fill="#ec4899" stroke="#1e293b" stroke-width="2.5"/>
<path d="M200 143 Q194 151 186 145 M200 143 Q206 151 214 145" fill="none" stroke="#1e293b" stroke-width="3" stroke-linecap="round"/>
<path d="M162 134 L132 128 M162 142 L134 144 M238 134 L268 128 M238 142 L266 144" stroke="#1e293b" stroke-width="2.5" stroke-linecap="round"/>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'cat');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 2, 'dog', 'dog', 'いぬ', 'inu', '狗', 'animal', '#fff7ed', '#ffedd5', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<path d="M246 218 C288 212 302 182 288 158" fill="none" stroke="#1e293b" stroke-width="22" stroke-linecap="round"/>
<path d="M246 218 C288 212 302 182 288 158" fill="none" stroke="#d97706" stroke-width="14" stroke-linecap="round"/>
<ellipse cx="160" cy="214" rx="24" ry="28" fill="#d97706" stroke="#1e293b" stroke-width="4"/>
<ellipse cx="240" cy="214" rx="24" ry="28" fill="#d97706" stroke="#1e293b" stroke-width="4"/>
<path d="M160 238 C152 196 170 164 200 164 C230 164 248 196 240 238 Z" fill="#d97706" stroke="#1e293b" stroke-width="4"/>
<ellipse cx="200" cy="204" rx="22" ry="28" fill="#fef3c7"/>
<path d="M184 198 L184 236 M216 198 L216 236" stroke="#1e293b" stroke-width="3.5" stroke-linecap="round"/>
<ellipse cx="182" cy="240" rx="14" ry="8" fill="#d97706" stroke="#1e293b" stroke-width="3.5"/>
<ellipse cx="218" cy="240" rx="14" ry="8" fill="#d97706" stroke="#1e293b" stroke-width="3.5"/>
<circle cx="200" cy="122" r="44" fill="#d97706" stroke="#1e293b" stroke-width="4"/>
<path d="M166 94 C142 86 132 122 142 152 C150 166 166 148 174 118 Z" fill="#92400e" stroke="#1e293b" stroke-width="4"/>
<path d="M234 94 C258 86 268 122 258 152 C250 166 234 148 226 118 Z" fill="#92400e" stroke="#1e293b" stroke-width="4"/>
<circle cx="220" cy="116" r="15" fill="#b45309" opacity=".55"/>
<circle cx="182" cy="116" r="5.5" fill="#1e293b"/>
<circle cx="218" cy="116" r="5.5" fill="#1e293b"/>
<circle cx="184" cy="114" r="2" fill="#ffffff"/>
<circle cx="220" cy="114" r="2" fill="#ffffff"/>
<ellipse cx="200" cy="140" rx="23" ry="17" fill="#fef3c7" stroke="#1e293b" stroke-width="3.5"/>
<path d="M193 150 Q200 172 207 150 Z" fill="#f472b6" stroke="#1e293b" stroke-width="3"/>
<line x1="200" y1="154" x2="200" y2="164" stroke="#be185d" stroke-width="2"/>
<ellipse cx="200" cy="132" rx="9" ry="6.5" fill="#1e293b"/>
<circle cx="197" cy="130" r="2" fill="#ffffff"/>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'dog');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 3, 'rabbit', 'rabbit', 'うさぎ', 'usagi', '兔子', 'animal', '#fff7ed', '#ffedd5', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<path d="M182 100 C166 62 164 32 178 28 C192 24 198 60 196 98 Z" fill="#f8fafc" stroke="#1e293b" stroke-width="4"/>
<path d="M183 88 C174 60 173 40 179 38 C186 36 190 60 190 88 Z" fill="#fda4af"/>
<path d="M204 98 C206 58 220 32 234 36 C248 40 236 72 220 102 Z" fill="#f8fafc" stroke="#1e293b" stroke-width="4"/>
<path d="M211 88 C214 60 223 44 229 46 C236 48 227 70 217 90 Z" fill="#fda4af"/>
<circle cx="248" cy="216" r="14" fill="#ffffff" stroke="#1e293b" stroke-width="3.5"/>
<path d="M156 234 C148 194 168 166 200 166 C232 166 252 194 244 234 Z" fill="#f8fafc" stroke="#1e293b" stroke-width="4"/>
<ellipse cx="174" cy="238" rx="20" ry="9" fill="#f8fafc" stroke="#1e293b" stroke-width="3.5"/>
<ellipse cx="226" cy="238" rx="20" ry="9" fill="#f8fafc" stroke="#1e293b" stroke-width="3.5"/>
<circle cx="200" cy="126" r="37" fill="#f8fafc" stroke="#1e293b" stroke-width="4"/>
<circle cx="186" cy="120" r="4.8" fill="#1e293b"/>
<circle cx="214" cy="120" r="4.8" fill="#1e293b"/>
<circle cx="187.5" cy="118.5" r="1.6" fill="#ffffff"/>
<circle cx="215.5" cy="118.5" r="1.6" fill="#ffffff"/>
<circle cx="176" cy="132" r="6" fill="#fda4af" opacity=".7"/>
<circle cx="224" cy="132" r="6" fill="#fda4af" opacity=".7"/>
<polygon points="195,130 205,130 200,136" fill="#ec4899"/>
<path d="M200 136 L200 141" stroke="#1e293b" stroke-width="2.5"/>
<rect x="192" y="141" width="16" height="9" rx="2" fill="#ffffff" stroke="#1e293b" stroke-width="2.5"/>
<line x1="200" y1="141" x2="200" y2="150" stroke="#1e293b" stroke-width="2"/>
<path d="M200 192 L190 176 M200 192 L200 172 M200 192 L210 176" stroke="#16a34a" stroke-width="6" stroke-linecap="round"/>
<polygon points="188,192 212,192 203,230" fill="#f97316" stroke="#1e293b" stroke-width="3.5" stroke-linejoin="round"/>
<path d="M192 202 L198 204 M205 210 L210 208" stroke="#c2410c" stroke-width="2.5"/>
<circle cx="186" cy="198" r="9" fill="#f8fafc" stroke="#1e293b" stroke-width="3"/>
<circle cx="214" cy="198" r="9" fill="#f8fafc" stroke="#1e293b" stroke-width="3"/>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'rabbit');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 4, 'bird', 'bird', 'とり', 'tori', '鸟', 'animal', '#fff7ed', '#ffedd5', '<ellipse cx="200" cy="252" rx="70" ry="8" fill="#0f172a" opacity=".06"/>
<path d="M96 230 Q200 218 304 230" fill="none" stroke="#78350f" stroke-width="10" stroke-linecap="round"/>
<path d="M268 227 Q282 206 298 208" fill="none" stroke="#78350f" stroke-width="5" stroke-linecap="round"/>
<ellipse cx="302" cy="204" rx="13" ry="7" transform="rotate(-30 302 204)" fill="#22c55e" stroke="#15803d" stroke-width="2.5"/>
<path d="M154 178 L112 204 L126 216 L168 190 Z" fill="#1d4ed8" stroke="#1e293b" stroke-width="3.5" stroke-linejoin="round"/>
<path d="M150 178 C138 128 168 88 212 92 C252 96 264 142 244 180 C226 212 168 212 150 178 Z" fill="#3b82f6" stroke="#1e293b" stroke-width="4"/>
<path d="M180 204 C158 196 156 164 178 150 C200 160 212 186 200 204 Z" fill="#bfdbfe"/>
<path d="M190 142 C224 134 238 158 220 182 C200 192 182 172 190 142 Z" fill="#1d4ed8" stroke="#1e293b" stroke-width="3.5"/>
<path d="M200 154 L218 168 M198 164 L210 176" stroke="#93c5fd" stroke-width="3" stroke-linecap="round"/>
<circle cx="224" cy="118" r="6.5" fill="#1e293b"/>
<circle cx="226.5" cy="115.5" r="2.2" fill="#ffffff"/>
<polygon points="252,122 278,130 250,140" fill="#f59e0b" stroke="#1e293b" stroke-width="3" stroke-linejoin="round"/>
<path d="M198 93 Q204 80 214 91" fill="none" stroke="#1e293b" stroke-width="3.5" stroke-linecap="round"/>
<path d="M186 202 L186 224 M180 224 L192 224 M216 202 L218 224 M212 224 L224 224" fill="none" stroke="#78350f" stroke-width="4" stroke-linecap="round"/>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'bird');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 5, 'fish', 'fish', 'さかな', 'sakana', '鱼', 'animal', '#fff7ed', '#ffedd5', '<ellipse cx="200" cy="252" rx="80" ry="8" fill="#0f172a" opacity=".06"/>
<circle cx="312" cy="104" r="8" fill="#e0f2fe" stroke="#38bdf8" stroke-width="3"/>
<circle cx="330" cy="80" r="5" fill="#e0f2fe" stroke="#38bdf8" stroke-width="2.5"/>
<circle cx="298" cy="76" r="4" fill="#e0f2fe" stroke="#38bdf8" stroke-width="2"/>
<path d="M126 150 L76 106 C84 136 84 164 76 194 Z" fill="#f97316" stroke="#1e293b" stroke-width="4" stroke-linejoin="round"/>
<path d="M152 118 C168 82 218 82 240 114 Z" fill="#f97316" stroke="#1e293b" stroke-width="4" stroke-linejoin="round"/>
<path d="M158 182 C176 212 216 212 234 180 Z" fill="#f97316" stroke="#1e293b" stroke-width="4" stroke-linejoin="round"/>
<path d="M114 150 C136 98 224 94 276 140 C286 148 286 152 276 160 C224 206 136 202 114 150 Z" fill="#fbbf24" stroke="#1e293b" stroke-width="4"/>
<path d="M168 112 Q158 150 172 190 M200 108 Q190 150 204 194" fill="none" stroke="#fb923c" stroke-width="10" stroke-linecap="round"/>
<path d="M204 152 C222 146 232 164 214 178 C200 178 196 162 204 152 Z" fill="#f97316" stroke="#1e293b" stroke-width="3"/>
<path d="M240 118 Q230 150 242 182" fill="none" stroke="#1e293b" stroke-width="3"/>
<circle cx="258" cy="138" r="9" fill="#ffffff" stroke="#1e293b" stroke-width="3"/>
<circle cx="260" cy="139" r="4.5" fill="#1e293b"/>
<circle cx="261.5" cy="137.5" r="1.5" fill="#ffffff"/>
<path d="M278 146 Q286 150 278 154" fill="none" stroke="#1e293b" stroke-width="3"/>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'fish');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 6, 'horse', 'horse', 'うま', 'uma', '马', 'animal', '#fff7ed', '#ffedd5', '<ellipse cx="200" cy="252" rx="95" ry="10" fill="#0f172a" opacity=".08"/>
<path d="M268 158 C306 164 318 202 298 234 C296 206 282 194 264 184 Z" fill="#451a03" stroke="#1e293b" stroke-width="3.5"/>
<path d="M242 188 L250 238 L263 238 L260 186 Z" fill="#b45309" stroke="#1e293b" stroke-width="3.5"/>
<path d="M156 188 L150 238 L163 238 L169 188 Z" fill="#b45309" stroke="#1e293b" stroke-width="3.5"/>
<ellipse cx="212" cy="170" rx="62" ry="36" fill="#d97706" stroke="#1e293b" stroke-width="4"/>
<path d="M236 192 L240 238 L255 238 L253 190 Z" fill="#d97706" stroke="#1e293b" stroke-width="4"/>
<path d="M168 192 L172 238 L187 238 L185 190 Z" fill="#d97706" stroke="#1e293b" stroke-width="4"/>
<rect x="239" y="230" width="17" height="9" rx="2" fill="#1e293b"/>
<rect x="171" y="230" width="17" height="9" rx="2" fill="#1e293b"/>
<rect x="149" y="230" width="15" height="9" rx="2" fill="#1e293b"/>
<path d="M160 166 C154 134 148 104 138 82 L178 72 C184 104 194 134 204 156 Z" fill="#d97706" stroke="#1e293b" stroke-width="4"/>
<path d="M176 72 C192 94 202 128 208 154 L194 150 C188 120 180 94 170 76 Z" fill="#451a03" stroke="#1e293b" stroke-width="3"/>
<path d="M140 80 C126 82 110 104 100 126 C96 136 104 144 116 140 C130 134 146 120 156 106 Z" fill="#d97706" stroke="#1e293b" stroke-width="4"/>
<polygon points="142,80 138,54 153,74" fill="#d97706" stroke="#1e293b" stroke-width="3.5"/>
<polygon points="156,76 160,52 170,74" fill="#d97706" stroke="#1e293b" stroke-width="3.5"/>
<path d="M136 80 C130 74 122 76 120 84 C128 82 134 84 138 88 Z" fill="#451a03"/>
<path d="M132 86 L114 124 L124 128 L142 90 Z" fill="#ffffff"/>
<circle cx="142" cy="94" r="4.2" fill="#1e293b"/>
<ellipse cx="108" cy="131" rx="3" ry="4" fill="#1e293b"/>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'horse');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 7, 'cow', 'cow', 'うし', 'ushi', '牛', 'animal', '#fff7ed', '#ffedd5', '<ellipse cx="200" cy="252" rx="95" ry="10" fill="#0f172a" opacity=".08"/>
<path d="M276 158 Q300 180 292 214" fill="none" stroke="#1e293b" stroke-width="11" stroke-linecap="round"/>
<path d="M276 158 Q300 180 292 214" fill="none" stroke="#f8fafc" stroke-width="5" stroke-linecap="round"/>
<ellipse cx="292" cy="220" rx="7" ry="11" fill="#1e293b"/>
<rect x="160" y="188" width="17" height="50" rx="4" fill="#f8fafc" stroke="#1e293b" stroke-width="3.5"/>
<rect x="250" y="188" width="17" height="50" rx="4" fill="#f8fafc" stroke="#1e293b" stroke-width="3.5"/>
<rect x="186" y="192" width="17" height="48" rx="4" fill="#e2e8f0" stroke="#1e293b" stroke-width="3.5"/>
<rect x="158" y="228" width="21" height="11" rx="2" fill="#1e293b"/>
<rect x="248" y="228" width="21" height="11" rx="2" fill="#1e293b"/>
<rect x="184" y="230" width="21" height="10" rx="2" fill="#1e293b"/>
<path d="M212 206 Q232 224 252 206 L248 222 Q232 232 216 222 Z" fill="#f9a8d4" stroke="#1e293b" stroke-width="3"/>
<ellipse cx="214" cy="166" rx="66" ry="44" fill="#f8fafc" stroke="#1e293b" stroke-width="4"/>
<path d="M182 134 C198 126 216 138 208 154 C200 166 180 160 176 148 Z" fill="#1e293b"/>
<path d="M244 148 C264 142 274 162 262 178 C248 188 234 174 238 160 Z" fill="#1e293b"/>
<path d="M158 174 C168 168 178 180 172 194 C162 200 152 188 158 174 Z" fill="#1e293b"/>
<path d="M100 118 Q84 104 88 90 Q98 100 108 110" fill="#fde68a" stroke="#1e293b" stroke-width="3.5"/>
<path d="M138 118 Q154 104 150 90 Q140 100 130 110" fill="#fde68a" stroke="#1e293b" stroke-width="3.5"/>
<ellipse cx="88" cy="128" rx="15" ry="8" transform="rotate(-20 88 128)" fill="#f8fafc" stroke="#1e293b" stroke-width="3.5"/>
<ellipse cx="150" cy="128" rx="15" ry="8" transform="rotate(20 150 128)" fill="#f8fafc" stroke="#1e293b" stroke-width="3.5"/>
<path d="M118 106 C94 110 86 146 94 170 C100 186 136 186 144 170 C152 146 144 110 118 106 Z" fill="#f8fafc" stroke="#1e293b" stroke-width="4"/>
<path d="M102 110 Q118 98 134 110 Q126 122 118 114 Q110 122 102 110 Z" fill="#1e293b"/>
<ellipse cx="118" cy="168" rx="26" ry="16" fill="#f9a8d4" stroke="#1e293b" stroke-width="3.5"/>
<ellipse cx="108" cy="168" rx="3.5" ry="5" fill="#1e293b"/>
<ellipse cx="128" cy="168" rx="3.5" ry="5" fill="#1e293b"/>
<circle cx="105" cy="138" r="4.2" fill="#1e293b"/>
<circle cx="131" cy="138" r="4.2" fill="#1e293b"/>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'cow');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 8, 'pig', 'pig', 'ぶた', 'buta', '猪', 'animal', '#fff7ed', '#ffedd5', '<ellipse cx="200" cy="252" rx="95" ry="10" fill="#0f172a" opacity=".08"/>
<path d="M272 164 C292 152 298 172 286 176 C276 180 274 166 286 166" fill="none" stroke="#1e293b" stroke-width="7" stroke-linecap="round"/>
<path d="M272 164 C292 152 298 172 286 176 C276 180 274 166 286 166" fill="none" stroke="#f472b6" stroke-width="3.5" stroke-linecap="round"/>
<rect x="164" y="194" width="17" height="42" rx="5" fill="#f472b6" stroke="#1e293b" stroke-width="3.5"/>
<rect x="246" y="194" width="17" height="42" rx="5" fill="#f472b6" stroke="#1e293b" stroke-width="3.5"/>
<rect x="196" y="198" width="17" height="40" rx="5" fill="#ec4899" stroke="#1e293b" stroke-width="3.5"/>
<rect x="163" y="228" width="19" height="9" rx="2" fill="#831843"/>
<rect x="245" y="228" width="19" height="9" rx="2" fill="#831843"/>
<rect x="195" y="230" width="19" height="9" rx="2" fill="#831843"/>
<ellipse cx="210" cy="166" rx="66" ry="46" fill="#f472b6" stroke="#1e293b" stroke-width="4"/>
<path d="M112 118 L102 84 L140 106 Z" fill="#f472b6" stroke="#1e293b" stroke-width="3.5" stroke-linejoin="round"/>
<path d="M150 108 L174 84 L174 122 Z" fill="#f472b6" stroke="#1e293b" stroke-width="3.5" stroke-linejoin="round"/>
<circle cx="138" cy="150" r="44" fill="#f472b6" stroke="#1e293b" stroke-width="4"/>
<polygon points="115,114 110,96 130,108" fill="#be185d"/>
<polygon points="154,108 168,96 166,114" fill="#be185d"/>
<ellipse cx="132" cy="160" rx="21" ry="15" fill="#f9a8d4" stroke="#1e293b" stroke-width="3.5"/>
<ellipse cx="125" cy="160" rx="3" ry="6" fill="#9d174d"/>
<ellipse cx="139" cy="160" rx="3" ry="6" fill="#9d174d"/>
<circle cx="116" cy="136" r="4.5" fill="#1e293b"/>
<circle cx="152" cy="136" r="4.5" fill="#1e293b"/>
<circle cx="117.5" cy="134.5" r="1.5" fill="#ffffff"/>
<circle cx="153.5" cy="134.5" r="1.5" fill="#ffffff"/>
<path d="M162 168 Q170 174 178 168" fill="none" stroke="#9d174d" stroke-width="3"/>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'pig');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 9, 'sheep', 'sheep', 'ひつじ', 'hitsuji', '绵羊', 'animal', '#fff7ed', '#ffedd5', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<rect x="164" y="192" width="15" height="46" rx="5" fill="#475569" stroke="#1e293b" stroke-width="3.5"/>
<rect x="236" y="192" width="15" height="46" rx="5" fill="#475569" stroke="#1e293b" stroke-width="3.5"/>
<rect x="192" y="196" width="15" height="44" rx="5" fill="#334155" stroke="#1e293b" stroke-width="3.5"/>
<rect x="262" y="188" width="15" height="48" rx="5" fill="#475569" stroke="#1e293b" stroke-width="3.5"/>
<circle cx="274" cy="150" r="13" fill="#f8fafc" stroke="#1e293b" stroke-width="3.5"/>
<path d="M152 196 C132 196 126 172 140 160 C124 140 142 116 164 122 C174 100 206 98 218 114 C238 100 264 114 260 136 C282 142 284 172 266 184 C272 204 244 214 228 206 C208 220 180 218 168 204 C160 204 154 202 152 196 Z" fill="#f8fafc" stroke="#1e293b" stroke-width="4"/>
<path d="M180 140 Q200 132 220 142 M190 168 Q212 160 236 170" fill="none" stroke="#cbd5e1" stroke-width="4" stroke-linecap="round"/>
<ellipse cx="104" cy="148" rx="13" ry="6" transform="rotate(-25 104 148)" fill="#475569" stroke="#1e293b" stroke-width="3"/>
<ellipse cx="158" cy="148" rx="13" ry="6" transform="rotate(25 158 148)" fill="#475569" stroke="#1e293b" stroke-width="3"/>
<ellipse cx="131" cy="158" rx="25" ry="32" fill="#475569" stroke="#1e293b" stroke-width="4"/>
<circle cx="131" cy="128" r="16" fill="#f8fafc" stroke="#1e293b" stroke-width="3.5"/>
<circle cx="121" cy="152" r="4.5" fill="#ffffff"/>
<circle cx="121" cy="152" r="2.2" fill="#1e293b"/>
<circle cx="141" cy="152" r="4.5" fill="#ffffff"/>
<circle cx="141" cy="152" r="2.2" fill="#1e293b"/>
<ellipse cx="131" cy="170" rx="5" ry="4" fill="#1e293b"/>
<path d="M124 180 Q131 185 138 180" fill="none" stroke="#cbd5e1" stroke-width="2.5"/>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'sheep');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 10, 'chicken', 'chicken', 'にわとり', 'niwatori', '鸡', 'animal', '#fff7ed', '#ffedd5', '<ellipse cx="200" cy="252" rx="85" ry="10" fill="#0f172a" opacity=".08"/>
<path d="M242 168 L280 144 L278 178 L250 192 Z" fill="#b45309" stroke="#1e293b" stroke-width="3.5" stroke-linejoin="round"/>
<ellipse cx="202" cy="172" rx="50" ry="40" fill="#f8fafc" stroke="#1e293b" stroke-width="4"/>
<path d="M150 138 C148 154 156 166 172 172 L194 138 Z" fill="#f8fafc"/>
<circle cx="172" cy="116" r="28" fill="#f8fafc" stroke="#1e293b" stroke-width="4"/>
<path d="M156 134 C158 146 168 152 182 150" fill="none" stroke="#1e293b" stroke-width="3.5"/>
<path d="M156 92 C152 78 164 76 168 88 C170 74 184 76 182 90 C190 80 200 88 190 96 Z" fill="#ef4444" stroke="#1e293b" stroke-width="3" stroke-linejoin="round"/>
<polygon points="146,114 124,122 146,130" fill="#f59e0b" stroke="#1e293b" stroke-width="3" stroke-linejoin="round"/>
<path d="M146 130 Q142 144 152 142 C160 140 158 130 154 128 Z" fill="#ef4444" stroke="#1e293b" stroke-width="2.5"/>
<circle cx="164" cy="112" r="4.2" fill="#1e293b"/>
<circle cx="165.5" cy="110.5" r="1.5" fill="#ffffff"/>
<path d="M190 160 C226 152 238 178 206 194 C184 192 180 174 190 160 Z" fill="#e2e8f0" stroke="#1e293b" stroke-width="3.5"/>
<path d="M200 170 L218 180 M198 180 L210 188" stroke="#94a3b8" stroke-width="3" stroke-linecap="round"/>
<path d="M188 208 L186 240 M212 208 L214 240" fill="none" stroke="#1e293b" stroke-width="8" stroke-linecap="round"/>
<path d="M188 208 L186 240 M212 208 L214 240" fill="none" stroke="#f59e0b" stroke-width="4.5" stroke-linecap="round"/>
<path d="M186 240 L174 245 M186 240 L186 247 M186 240 L198 245 M214 240 L202 245 M214 240 L214 247 M214 240 L226 245" fill="none" stroke="#f59e0b" stroke-width="4" stroke-linecap="round"/>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'chicken');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 11, 'duck', 'duck', 'あひる', 'ahiru', '鸭子', 'animal', '#fff7ed', '#ffedd5', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<ellipse cx="200" cy="234" rx="102" ry="14" fill="#bae6fd"/>
<path d="M112 234 Q130 228 148 234 T184 234 T220 234 T256 234 T288 234" fill="none" stroke="#38bdf8" stroke-width="3" stroke-linecap="round"/>
<path d="M146 202 L136 218 L162 218 L158 202 Z" fill="#f97316" stroke="#1e293b" stroke-width="3"/>
<polygon points="172,202 162,226 168,238 186,238 192,226 184,202" fill="#f97316" stroke="#1e293b" stroke-width="3" stroke-linejoin="round"/>
<polygon points="214,204 206,226 212,238 232,238 238,226 228,204" fill="#f97316" stroke="#1e293b" stroke-width="3" stroke-linejoin="round"/>
<path d="M142 168 C138 148 140 138 142 126 C140 104 158 92 176 96 C194 100 202 118 194 134 C188 146 188 158 204 166 C236 166 260 172 272 182 L286 164 L280 190 C264 218 172 226 146 202 C136 192 136 178 142 168 Z" fill="#facc15" stroke="#1e293b" stroke-width="4" stroke-linejoin="round"/>
<path d="M104 118 L144 116 L144 132 L104 130 C100 126 100 122 104 118 Z" fill="#f97316" stroke="#1e293b" stroke-width="3.5" stroke-linejoin="round"/>
<line x1="108" y1="124" x2="140" y2="124" stroke="#c2410c" stroke-width="2.5"/>
<circle cx="168" cy="114" r="4.8" fill="#1e293b"/>
<circle cx="169.5" cy="112.5" r="1.6" fill="#ffffff"/>
<path d="M186 178 C216 168 240 178 236 194 C218 206 192 202 186 178 Z" fill="#eab308" stroke="#1e293b" stroke-width="3.5"/>
<path d="M198 184 L222 190" stroke="#a16207" stroke-width="3" stroke-linecap="round"/>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'duck');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 12, 'mouse', 'mouse', 'ねずみ', 'nezumi', '老鼠', 'animal', '#fff7ed', '#ffedd5', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<path d="M248 214 C304 218 322 182 298 160 C284 148 274 162 286 170" fill="none" stroke="#1e293b" stroke-width="8" stroke-linecap="round"/>
<path d="M248 214 C304 218 322 182 298 160 C284 148 274 162 286 170" fill="none" stroke="#f9a8d4" stroke-width="4" stroke-linecap="round"/>
<path d="M150 230 C140 184 164 150 204 150 C244 150 268 186 258 230 Z" fill="#94a3b8" stroke="#1e293b" stroke-width="4"/>
<ellipse cx="204" cy="204" rx="28" ry="24" fill="#e2e8f0"/>
<ellipse cx="180" cy="236" rx="15" ry="7" fill="#f9a8d4" stroke="#1e293b" stroke-width="3"/>
<ellipse cx="228" cy="236" rx="15" ry="7" fill="#f9a8d4" stroke="#1e293b" stroke-width="3"/>
<circle cx="170" cy="100" r="25" fill="#94a3b8" stroke="#1e293b" stroke-width="4"/>
<circle cx="170" cy="100" r="14" fill="#f9a8d4"/>
<circle cx="238" cy="100" r="25" fill="#94a3b8" stroke="#1e293b" stroke-width="4"/>
<circle cx="238" cy="100" r="14" fill="#f9a8d4"/>
<circle cx="204" cy="136" r="35" fill="#94a3b8" stroke="#1e293b" stroke-width="4"/>
<circle cx="190" cy="132" r="4.5" fill="#1e293b"/>
<circle cx="218" cy="132" r="4.5" fill="#1e293b"/>
<circle cx="191.5" cy="130.5" r="1.5" fill="#ffffff"/>
<circle cx="219.5" cy="130.5" r="1.5" fill="#ffffff"/>
<polygon points="192,182 218,182 212,198 192,198" fill="#fde047" stroke="#1e293b" stroke-width="2.5"/>
<circle cx="190" cy="188" r="8" fill="#94a3b8" stroke="#1e293b" stroke-width="3"/>
<circle cx="218" cy="188" r="8" fill="#94a3b8" stroke="#1e293b" stroke-width="3"/>
<ellipse cx="204" cy="164" rx="6" ry="4.5" fill="#ec4899" stroke="#1e293b" stroke-width="2.5"/>
<path d="M180 156 L152 150 M180 162 L154 164 M228 156 L256 150 M228 162 L254 164" stroke="#1e293b" stroke-width="2.5" stroke-linecap="round"/>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'mouse');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 13, 'elephant', 'elephant', 'ぞう', 'zou', '大象', 'animal', '#fff7ed', '#ffedd5', '<ellipse cx="200" cy="252" rx="100" ry="10" fill="#0f172a" opacity=".08"/>
<path d="M292 166 Q310 196 300 220" fill="none" stroke="#1e293b" stroke-width="7" stroke-linecap="round"/>
<path d="M292 166 Q310 196 300 220" fill="none" stroke="#64748b" stroke-width="3.5" stroke-linecap="round"/>
<path d="M294 222 L306 222" stroke="#1e293b" stroke-width="6" stroke-linecap="round"/>
<rect x="230" y="184" width="26" height="56" rx="8" fill="#94a3b8" stroke="#1e293b" stroke-width="4"/>
<rect x="270" y="184" width="26" height="56" rx="8" fill="#94a3b8" stroke="#1e293b" stroke-width="4"/>
<ellipse cx="232" cy="166" rx="66" ry="50" fill="#94a3b8" stroke="#1e293b" stroke-width="4"/>
<path d="M230 236 L254 236 M270 236 L294 236" stroke="#e2e8f0" stroke-width="5" stroke-linecap="round"/>
<path d="M146 88 C106 78 90 122 106 162 C118 190 154 182 168 150 Z" fill="#64748b" stroke="#1e293b" stroke-width="4"/>
<path d="M140 100 C116 96 106 122 116 152 C124 170 144 164 154 144 Z" fill="#94a3b8"/>
<circle cx="156" cy="126" r="44" fill="#94a3b8" stroke="#1e293b" stroke-width="4"/>
<path d="M156 164 Q168 194 186 186 Q172 182 168 160 Z" fill="#ffffff" stroke="#1e293b" stroke-width="3"/>
<path d="M130 140 C118 174 120 210 136 228 C148 242 168 234 160 220 C150 206 150 178 164 150 Z" fill="#94a3b8" stroke="#1e293b" stroke-width="4"/>
<path d="M126 170 L148 174 M126 192 L146 196" stroke="#475569" stroke-width="3" stroke-linecap="round"/>
<circle cx="146" cy="116" r="5.2" fill="#1e293b"/>
<circle cx="148" cy="114" r="1.8" fill="#ffffff"/>
<path d="M150 84 Q156 76 162 84" fill="none" stroke="#1e293b" stroke-width="3" stroke-linecap="round"/>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'elephant');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 14, 'lion', 'lion', 'ライオン', 'raion', '狮子', 'animal', '#fff7ed', '#ffedd5', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<path d="M260 194 Q300 202 296 160" fill="none" stroke="#1e293b" stroke-width="12" stroke-linecap="round"/>
<path d="M260 194 Q300 202 296 160" fill="none" stroke="#d97706" stroke-width="6" stroke-linecap="round"/>
<path d="M288 160 C284 144 302 138 306 152 C310 166 296 170 288 160 Z" fill="#78350f" stroke="#1e293b" stroke-width="3"/>
<ellipse cx="214" cy="192" rx="54" ry="36" fill="#f59e0b" stroke="#1e293b" stroke-width="4"/>
<ellipse cx="192" cy="228" rx="17" ry="10" fill="#fbbf24" stroke="#1e293b" stroke-width="3.5"/>
<ellipse cx="232" cy="228" rx="17" ry="10" fill="#fbbf24" stroke="#1e293b" stroke-width="3.5"/>
<circle cx="138" cy="94" r="12" fill="#f59e0b" stroke="#1e293b" stroke-width="3.5"/>
<circle cx="214" cy="94" r="12" fill="#f59e0b" stroke="#1e293b" stroke-width="3.5"/>
<path d="M176 66 L190 80 L208 72 L212 90 L232 90 L228 108 L246 118 L234 132 L246 150 L228 158 L230 178 L210 178 L202 196 L184 186 L168 198 L158 182 L138 184 L138 164 L120 156 L130 140 L118 122 L136 114 L134 94 L154 96 L160 78 Z" fill="#b45309" stroke="#1e293b" stroke-width="4" stroke-linejoin="round"/>
<circle cx="176" cy="138" r="40" fill="#fbbf24" stroke="#1e293b" stroke-width="4"/>
<ellipse cx="176" cy="152" rx="22" ry="15" fill="#fef3c7"/>
<polygon points="169,146 183,146 176,153" fill="#78350f"/>
<path d="M176 153 L176 159 M164 159 Q176 167 188 159" fill="none" stroke="#1e293b" stroke-width="3" stroke-linecap="round"/>
<circle cx="160" cy="130" r="4.5" fill="#1e293b"/>
<circle cx="192" cy="130" r="4.5" fill="#1e293b"/>
<circle cx="161.5" cy="128.5" r="1.5" fill="#ffffff"/>
<circle cx="193.5" cy="128.5" r="1.5" fill="#ffffff"/>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'lion');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 15, 'tiger', 'tiger', 'トラ', 'tora', '老虎', 'animal', '#fff7ed', '#ffedd5', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<path d="M250 206 C296 204 308 178 296 154" fill="none" stroke="#1e293b" stroke-width="18" stroke-linecap="round"/>
<path d="M250 206 C296 204 308 178 296 154" fill="none" stroke="#f97316" stroke-width="11" stroke-linecap="round"/>
<path d="M278 201 L280 190 M296 186 L285 180 M300 168 L288 166" stroke="#1e293b" stroke-width="5" stroke-linecap="round"/>
<path d="M154 234 C144 190 164 160 200 160 C236 160 256 190 246 234 Z" fill="#f97316" stroke="#1e293b" stroke-width="4"/>
<ellipse cx="200" cy="204" rx="22" ry="28" fill="#ffffff"/>
<path d="M158 188 L174 194 M156 210 L172 212 M242 188 L226 194 M244 210 L228 212" stroke="#1e293b" stroke-width="6" stroke-linecap="round"/>
<ellipse cx="178" cy="238" rx="15" ry="9" fill="#ffffff" stroke="#1e293b" stroke-width="3.5"/>
<ellipse cx="222" cy="238" rx="15" ry="9" fill="#ffffff" stroke="#1e293b" stroke-width="3.5"/>
<circle cx="162" cy="88" r="13" fill="#f97316" stroke="#1e293b" stroke-width="3.5"/>
<circle cx="162" cy="88" r="6" fill="#1e293b"/>
<circle cx="238" cy="88" r="13" fill="#f97316" stroke="#1e293b" stroke-width="3.5"/>
<circle cx="238" cy="88" r="6" fill="#1e293b"/>
<circle cx="200" cy="126" r="44" fill="#f97316" stroke="#1e293b" stroke-width="4"/>
<ellipse cx="185" cy="144" rx="15" ry="12" fill="#ffffff"/>
<ellipse cx="215" cy="144" rx="15" ry="12" fill="#ffffff"/>
<path d="M172 110 L186 114 M228 110 L214 114" stroke="#ffffff" stroke-width="6" stroke-linecap="round"/>
<path d="M188 86 L212 86 M192 94 L208 94 M200 84 L200 104 M160 112 L174 116 M162 132 L174 134 M240 112 L226 116 M238 132 L226 134" stroke="#1e293b" stroke-width="5" stroke-linecap="round"/>
<circle cx="182" cy="122" r="4.5" fill="#1e293b"/>
<circle cx="218" cy="122" r="4.5" fill="#1e293b"/>
<polygon points="193,136 207,136 200,144" fill="#ec4899" stroke="#1e293b" stroke-width="2.5"/>
<path d="M200 144 L200 150 M186 150 Q200 160 214 150" fill="none" stroke="#1e293b" stroke-width="3" stroke-linecap="round"/>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'tiger');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 16, 'bear', 'bear', 'くま', 'kuma', '熊', 'animal', '#fff7ed', '#ffedd5', '<ellipse cx="200" cy="252" rx="95" ry="10" fill="#0f172a" opacity=".08"/>
<ellipse cx="140" cy="188" rx="16" ry="30" transform="rotate(22 140 188)" fill="#78350f" stroke="#1e293b" stroke-width="4"/>
<ellipse cx="260" cy="188" rx="16" ry="30" transform="rotate(-22 260 188)" fill="#78350f" stroke="#1e293b" stroke-width="4"/>
<ellipse cx="200" cy="182" rx="64" ry="56" fill="#78350f" stroke="#1e293b" stroke-width="4"/>
<ellipse cx="200" cy="194" rx="36" ry="38" fill="#b45309"/>
<ellipse cx="162" cy="232" rx="21" ry="15" fill="#78350f" stroke="#1e293b" stroke-width="4"/>
<ellipse cx="238" cy="232" rx="21" ry="15" fill="#78350f" stroke="#1e293b" stroke-width="4"/>
<ellipse cx="162" cy="234" rx="11" ry="8" fill="#d97706"/>
<ellipse cx="238" cy="234" rx="11" ry="8" fill="#d97706"/>
<circle cx="160" cy="80" r="16" fill="#78350f" stroke="#1e293b" stroke-width="4"/>
<circle cx="160" cy="80" r="7" fill="#b45309"/>
<circle cx="240" cy="80" r="16" fill="#78350f" stroke="#1e293b" stroke-width="4"/>
<circle cx="240" cy="80" r="7" fill="#b45309"/>
<circle cx="200" cy="118" r="45" fill="#78350f" stroke="#1e293b" stroke-width="4"/>
<ellipse cx="200" cy="134" rx="21" ry="15" fill="#d97706"/>
<ellipse cx="200" cy="127" rx="8.5" ry="5.5" fill="#1e293b"/>
<path d="M200 132 L200 139 M190 141 Q200 147 210 141" fill="none" stroke="#1e293b" stroke-width="3" stroke-linecap="round"/>
<circle cx="182" cy="110" r="4.5" fill="#1e293b"/>
<circle cx="218" cy="110" r="4.5" fill="#1e293b"/>
<circle cx="183.5" cy="108.5" r="1.5" fill="#ffffff"/>
<circle cx="219.5" cy="108.5" r="1.5" fill="#ffffff"/>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'bear');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 17, 'monkey', 'monkey', 'さる', 'saru', '猴子', 'animal', '#fff7ed', '#ffedd5', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<path d="M244 208 C306 214 324 162 298 140 C278 122 262 144 278 156" fill="none" stroke="#1e293b" stroke-width="14" stroke-linecap="round"/>
<path d="M244 208 C306 214 324 162 298 140 C278 122 262 144 278 156" fill="none" stroke="#92400e" stroke-width="7" stroke-linecap="round"/>
<ellipse cx="200" cy="194" rx="42" ry="38" fill="#92400e" stroke="#1e293b" stroke-width="4"/>
<ellipse cx="200" cy="198" rx="24" ry="24" fill="#fcd34d"/>
<path d="M164 180 Q148 204 172 222 M236 180 Q252 204 228 222" fill="none" stroke="#1e293b" stroke-width="14" stroke-linecap="round"/>
<path d="M164 180 Q148 204 172 222 M236 180 Q252 204 228 222" fill="none" stroke="#92400e" stroke-width="8" stroke-linecap="round"/>
<ellipse cx="172" cy="234" rx="17" ry="9" fill="#92400e" stroke="#1e293b" stroke-width="3.5"/>
<ellipse cx="228" cy="234" rx="17" ry="9" fill="#92400e" stroke="#1e293b" stroke-width="3.5"/>
<circle cx="148" cy="122" r="19" fill="#92400e" stroke="#1e293b" stroke-width="4"/>
<circle cx="148" cy="122" r="10" fill="#fcd34d"/>
<circle cx="252" cy="122" r="19" fill="#92400e" stroke="#1e293b" stroke-width="4"/>
<circle cx="252" cy="122" r="10" fill="#fcd34d"/>
<circle cx="200" cy="122" r="45" fill="#92400e" stroke="#1e293b" stroke-width="4"/>
<path d="M192 80 Q196 70 202 79 M204 79 Q210 70 214 82" fill="none" stroke="#1e293b" stroke-width="3.5" stroke-linecap="round"/>
<path d="M200 96 C182 82 162 98 170 122 C176 142 190 152 200 154 C210 152 224 142 230 122 C238 98 218 82 200 96 Z" fill="#fcd34d" stroke="#1e293b" stroke-width="3.5"/>
<circle cx="186" cy="116" r="5" fill="#1e293b"/>
<circle cx="214" cy="116" r="5" fill="#1e293b"/>
<circle cx="187.5" cy="114.5" r="1.6" fill="#ffffff"/>
<circle cx="215.5" cy="114.5" r="1.6" fill="#ffffff"/>
<ellipse cx="196" cy="132" rx="2.5" ry="3.5" fill="#78350f"/>
<ellipse cx="204" cy="132" rx="2.5" ry="3.5" fill="#78350f"/>
<path d="M184 140 Q200 152 216 140" fill="none" stroke="#78350f" stroke-width="3.5" stroke-linecap="round"/>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'monkey');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 18, 'panda', 'panda', 'パンダ', 'panda', '熊猫', 'animal', '#fff7ed', '#ffedd5', '<ellipse cx="200" cy="252" rx="95" ry="10" fill="#0f172a" opacity=".08"/>
<rect x="232" y="118" width="15" height="120" rx="3" fill="#22c55e" stroke="#14532d" stroke-width="3"/>
<line x1="232" y1="152" x2="247" y2="152" stroke="#14532d" stroke-width="3"/>
<line x1="232" y1="188" x2="247" y2="188" stroke="#14532d" stroke-width="3"/>
<path d="M247 138 Q274 122 284 130 Q270 148 247 146 Z" fill="#16a34a" stroke="#14532d" stroke-width="2.5"/>
<path d="M247 170 Q272 160 282 170 Q268 184 247 176 Z" fill="#16a34a" stroke="#14532d" stroke-width="2.5"/>
<ellipse cx="200" cy="192" rx="52" ry="44" fill="#f8fafc" stroke="#1e293b" stroke-width="4"/>
<ellipse cx="160" cy="228" rx="21" ry="15" fill="#1e293b"/>
<ellipse cx="240" cy="228" rx="21" ry="15" fill="#1e293b"/>
<ellipse cx="160" cy="230" rx="10" ry="7" fill="#475569"/>
<ellipse cx="240" cy="230" rx="10" ry="7" fill="#475569"/>
<ellipse cx="158" cy="188" rx="15" ry="26" transform="rotate(-20 158 188)" fill="#1e293b"/>
<ellipse cx="234" cy="186" rx="14" ry="25" transform="rotate(14 234 186)" fill="#1e293b"/>
<circle cx="162" cy="80" r="14" fill="#1e293b"/>
<circle cx="238" cy="80" r="14" fill="#1e293b"/>
<ellipse cx="200" cy="118" rx="46" ry="42" fill="#ffffff" stroke="#1e293b" stroke-width="4"/>
<ellipse cx="182" cy="116" rx="11" ry="15" transform="rotate(-25 182 116)" fill="#1e293b"/>
<ellipse cx="218" cy="116" rx="11" ry="15" transform="rotate(25 218 116)" fill="#1e293b"/>
<circle cx="184" cy="114" r="4" fill="#ffffff"/>
<circle cx="184" cy="114" r="2" fill="#1e293b"/>
<circle cx="216" cy="114" r="4" fill="#ffffff"/>
<circle cx="216" cy="114" r="2" fill="#1e293b"/>
<ellipse cx="200" cy="134" rx="7" ry="5" fill="#1e293b"/>
<path d="M200 139 L200 144 M190 146 Q200 152 210 146" fill="none" stroke="#1e293b" stroke-width="3" stroke-linecap="round"/>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'panda');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 19, 'giraffe', 'giraffe', 'キリン', 'kirin', '长颈鹿', 'animal', '#fff7ed', '#ffedd5', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<path d="M262 178 Q284 198 276 224" fill="none" stroke="#78350f" stroke-width="4" stroke-linecap="round"/>
<ellipse cx="276" cy="228" rx="5" ry="9" fill="#78350f"/>
<path d="M176 192 L172 240 L184 240 L188 194 Z" fill="#fbbf24" stroke="#1e293b" stroke-width="3.5"/>
<path d="M238 192 L242 240 L254 240 L250 190 Z" fill="#fbbf24" stroke="#1e293b" stroke-width="3.5"/>
<rect x="170" y="234" width="15" height="8" rx="2" fill="#78350f"/>
<rect x="241" y="234" width="15" height="8" rx="2" fill="#78350f"/>
<ellipse cx="216" cy="182" rx="50" ry="28" fill="#fbbf24" stroke="#1e293b" stroke-width="4"/>
<path d="M174 180 L148 74 L180 66 L206 176 Z" fill="#fbbf24" stroke="#1e293b" stroke-width="4"/>
<path d="M178 68 L206 174 L196 177 L170 70 Z" fill="#d97706"/>
<polygon points="176,148 190,144 196,158 182,164" fill="#b45309"/>
<polygon points="164,114 178,110 184,124 170,130" fill="#b45309"/>
<polygon points="156,84 168,80 173,92 160,97" fill="#b45309"/>
<polygon points="198,170 214,166 220,180 204,186" fill="#b45309"/>
<polygon points="232,172 246,168 250,182 236,188" fill="#b45309"/>
<path d="M156 70 C140 68 118 76 110 88 C106 96 116 102 130 98 L162 90 Z" fill="#fbbf24" stroke="#1e293b" stroke-width="4"/>
<ellipse cx="118" cy="90" rx="10" ry="8" fill="#fde68a"/>
<line x1="156" y1="70" x2="152" y2="50" stroke="#1e293b" stroke-width="8" stroke-linecap="round"/>
<line x1="156" y1="70" x2="152" y2="50" stroke="#fbbf24" stroke-width="4" stroke-linecap="round"/>
<circle cx="152" cy="47" r="5.5" fill="#78350f"/>
<line x1="172" y1="68" x2="172" y2="48" stroke="#1e293b" stroke-width="8" stroke-linecap="round"/>
<line x1="172" y1="68" x2="172" y2="48" stroke="#fbbf24" stroke-width="4" stroke-linecap="round"/>
<circle cx="172" cy="45" r="5.5" fill="#78350f"/>
<ellipse cx="146" cy="66" rx="10" ry="5" transform="rotate(-20 146 66)" fill="#fbbf24" stroke="#1e293b" stroke-width="3"/>
<ellipse cx="184" cy="66" rx="10" ry="5" transform="rotate(20 184 66)" fill="#fbbf24" stroke="#1e293b" stroke-width="3"/>
<circle cx="146" cy="80" r="4" fill="#1e293b"/>
<path d="M148 76 L152 72" stroke="#1e293b" stroke-width="2"/>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'giraffe');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 20, 'zebra', 'zebra', 'シマウマ', 'shimauma', '斑马', 'animal', '#fff7ed', '#ffedd5', '<ellipse cx="200" cy="252" rx="95" ry="10" fill="#0f172a" opacity=".08"/>
<path d="M268 164 Q294 188 284 220" fill="none" stroke="#1e293b" stroke-width="7" stroke-linecap="round"/>
<path d="M278 222 L290 222" stroke="#1e293b" stroke-width="8" stroke-linecap="round"/>
<path d="M178 190 L174 240 L186 240 L190 192 Z" fill="#ffffff" stroke="#1e293b" stroke-width="3.5"/>
<path d="M244 190 L248 240 L260 240 L256 188 Z" fill="#ffffff" stroke="#1e293b" stroke-width="3.5"/>
<path d="M175 206 L188 206 M175 220 L187 220 M246 206 L258 206 M247 220 L259 220" stroke="#1e293b" stroke-width="4"/>
<rect x="172" y="233" width="15" height="8" fill="#1e293b"/>
<rect x="247" y="233" width="15" height="8" fill="#1e293b"/>
<ellipse cx="214" cy="170" rx="58" ry="36" fill="#ffffff" stroke="#1e293b" stroke-width="4"/>
<path d="M184 146 Q178 170 186 194 M208 140 Q202 170 210 200 M232 142 Q226 170 234 198 M252 150 Q248 170 254 190" fill="none" stroke="#1e293b" stroke-width="9" stroke-linecap="round"/>
<path d="M168 162 L148 84 L180 76 L202 152 Z" fill="#ffffff" stroke="#1e293b" stroke-width="4"/>
<path d="M154 104 L180 97 M160 124 L186 117 M167 144 L194 137" stroke="#1e293b" stroke-width="7"/>
<polygon points="178,76 186,62 184,82 194,72 190,94 200,86 196,108 206,102 202,150 192,154 168,80" fill="#1e293b" stroke="#1e293b" stroke-width="2" stroke-linejoin="round"/>
<path d="M152 82 C138 82 120 100 110 122 C106 132 114 140 126 136 C140 130 154 118 164 104 Z" fill="#ffffff" stroke="#1e293b" stroke-width="4"/>
<path d="M138 90 L146 102 M126 102 L136 114" stroke="#1e293b" stroke-width="5" stroke-linecap="round"/>
<path d="M110 118 L128 132 L122 138 C112 140 106 132 110 118 Z" fill="#1e293b"/>
<polygon points="152,82 148,58 162,76" fill="#ffffff" stroke="#1e293b" stroke-width="3.5"/>
<polygon points="166,78 170,56 180,76" fill="#ffffff" stroke="#1e293b" stroke-width="3.5"/>
<circle cx="148" cy="94" r="4" fill="#1e293b"/>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'zebra');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 21, 'kangaroo', 'kangaroo', 'カンガルー', 'kangaruu', '袋鼠', 'animal', '#fff7ed', '#ffedd5', '<ellipse cx="200" cy="252" rx="95" ry="10" fill="#0f172a" opacity=".08"/>
<path d="M222 200 C262 204 296 220 318 238 L284 240 C256 232 234 226 214 224 Z" fill="#d97706" stroke="#1e293b" stroke-width="4"/>
<path d="M202 188 C224 198 230 220 214 232 L252 238 C258 244 246 248 228 246 L184 240 C172 224 178 200 190 188 Z" fill="#d97706" stroke="#1e293b" stroke-width="4"/>
<path d="M148 226 C144 180 162 132 186 122 C208 128 224 172 222 212 C200 226 170 230 148 226 Z" fill="#f59e0b" stroke="#1e293b" stroke-width="4"/>
<path d="M162 220 C158 186 170 150 186 138 C200 148 210 180 208 214 Z" fill="#fde68a"/>
<polygon points="178,184 176,170 185,180" fill="#d97706" stroke="#1e293b" stroke-width="2.5"/>
<polygon points="192,180 200,170 197,185" fill="#d97706" stroke="#1e293b" stroke-width="2.5"/>
<circle cx="186" cy="190" r="11" fill="#d97706" stroke="#1e293b" stroke-width="3"/>
<circle cx="182" cy="189" r="1.8" fill="#1e293b"/>
<circle cx="190" cy="189" r="1.8" fill="#1e293b"/>
<path d="M158 192 Q184 204 208 192 L206 214 Q184 226 162 214 Z" fill="#fbbf24" stroke="#1e293b" stroke-width="3.5"/>
<path d="M170 154 Q180 174 194 166 M186 148 Q196 164 206 156" fill="none" stroke="#1e293b" stroke-width="11" stroke-linecap="round"/>
<path d="M170 154 Q180 174 194 166 M186 148 Q196 164 206 156" fill="none" stroke="#f59e0b" stroke-width="6" stroke-linecap="round"/>
<path d="M170 82 C160 58 162 34 172 32 C182 30 184 58 182 82 Z" fill="#f59e0b" stroke="#1e293b" stroke-width="3.5"/>
<path d="M172 76 C166 58 167 42 171 40 C175 40 177 58 177 76 Z" fill="#fda4af"/>
<path d="M186 80 C184 54 192 34 202 36 C212 38 204 64 196 84 Z" fill="#f59e0b" stroke="#1e293b" stroke-width="3.5"/>
<ellipse cx="178" cy="104" rx="24" ry="26" fill="#f59e0b" stroke="#1e293b" stroke-width="4"/>
<ellipse cx="162" cy="112" rx="12" ry="9" fill="#fde68a"/>
<ellipse cx="154" cy="110" rx="4" ry="3" fill="#1e293b"/>
<circle cx="178" cy="100" r="4" fill="#1e293b"/>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'kangaroo');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 22, 'fox', 'fox', 'きつね', 'kitsune', '狐狸', 'animal', '#fff7ed', '#ffedd5', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<path d="M234 218 C292 226 322 186 304 146 C296 128 276 130 276 150 C280 178 260 194 230 194 Z" fill="#ea580c" stroke="#1e293b" stroke-width="4"/>
<path d="M304 146 C296 128 276 130 276 150 C286 144 298 146 308 156 Z" fill="#ffffff" stroke="#1e293b" stroke-width="3"/>
<path d="M160 236 C150 194 168 162 198 162 C228 162 246 194 236 236 Z" fill="#ea580c" stroke="#1e293b" stroke-width="4"/>
<path d="M182 168 L198 202 L214 168 Z" fill="#ffffff"/>
<path d="M160 236 C158 218 164 206 174 202 L178 236 Z" fill="#1e293b"/>
<path d="M236 236 C238 218 232 206 222 202 L218 236 Z" fill="#1e293b"/>
<ellipse cx="184" cy="238" rx="13" ry="7" fill="#1e293b"/>
<ellipse cx="212" cy="238" rx="13" ry="7" fill="#1e293b"/>
<polygon points="164,102 154,56 196,86" fill="#ea580c" stroke="#1e293b" stroke-width="4" stroke-linejoin="round"/>
<polygon points="236,102 246,56 204,86" fill="#ea580c" stroke="#1e293b" stroke-width="4" stroke-linejoin="round"/>
<polygon points="166,96 161,70 184,88" fill="#1e293b"/>
<polygon points="234,96 239,70 216,88" fill="#1e293b"/>
<path d="M158 112 C158 88 242 88 242 112 C242 134 220 160 200 166 C180 160 158 134 158 112 Z" fill="#ea580c" stroke="#1e293b" stroke-width="4"/>
<path d="M168 130 C180 126 190 134 200 150 C210 134 220 126 232 130 C224 148 210 160 200 164 C190 160 176 148 168 130 Z" fill="#ffffff"/>
<polygon points="194,150 206,150 200,157" fill="#1e293b"/>
<ellipse cx="182" cy="114" rx="5" ry="6" fill="#1e293b"/>
<ellipse cx="218" cy="114" rx="5" ry="6" fill="#1e293b"/>
<circle cx="183.5" cy="112" r="1.6" fill="#ffffff"/>
<circle cx="219.5" cy="112" r="1.6" fill="#ffffff"/>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'fox');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 23, 'wolf', 'wolf', 'おおかみ', 'ookami', '狼', 'animal', '#fff7ed', '#ffedd5', '<ellipse cx="200" cy="252" rx="95" ry="10" fill="#0f172a" opacity=".08"/>
<path d="M262 178 C292 190 304 218 288 236 C282 218 268 208 252 200 Z" fill="#64748b" stroke="#1e293b" stroke-width="4"/>
<path d="M288 236 C286 224 278 216 270 212 C280 214 290 220 294 226 Z" fill="#334155"/>
<path d="M172 190 L168 240 L180 240 L184 192 Z" fill="#64748b" stroke="#1e293b" stroke-width="3.5"/>
<path d="M238 190 L242 240 L254 240 L250 188 Z" fill="#64748b" stroke="#1e293b" stroke-width="3.5"/>
<rect x="166" y="233" width="15" height="8" rx="2" fill="#334155"/>
<rect x="241" y="233" width="15" height="8" rx="2" fill="#334155"/>
<ellipse cx="216" cy="172" rx="54" ry="34" fill="#64748b" stroke="#1e293b" stroke-width="4"/>
<path d="M168 154 Q216 130 266 154 Q240 144 216 148 Q190 144 168 154 Z" fill="#475569"/>
<path d="M152 142 L140 156 L150 160 L138 174 L154 176 L148 192 L168 186 L176 150 Z" fill="#94a3b8" stroke="#1e293b" stroke-width="3.5" stroke-linejoin="round"/>
<path d="M156 112 C152 92 120 92 114 108 L86 126 C80 132 86 140 98 140 L122 142 C128 158 148 162 158 148 Z" fill="#64748b" stroke="#1e293b" stroke-width="4"/>
<polygon points="114,102 108,68 134,94" fill="#64748b" stroke="#1e293b" stroke-width="3.5"/>
<polygon points="116,96 113,80 126,92" fill="#cbd5e1"/>
<polygon points="138,96 144,66 156,100" fill="#64748b" stroke="#1e293b" stroke-width="3.5"/>
<path d="M86 126 L122 114 L122 140 L96 140 C86 140 80 132 86 126 Z" fill="#cbd5e1"/>
<ellipse cx="88" cy="130" rx="6" ry="4.5" fill="#1e293b"/>
<polygon points="122,110 136,112 128,118" fill="#fbbf24" stroke="#1e293b" stroke-width="2.5"/>
<path d="M94 138 L114 136" stroke="#1e293b" stroke-width="2.5"/>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'wolf');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 24, 'deer', 'deer', 'しか', 'shika', '鹿', 'animal', '#fff7ed', '#ffedd5', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<path d="M182 196 L178 240 L186 240 L190 198 Z" fill="#d97706" stroke="#1e293b" stroke-width="3"/>
<path d="M240 196 L244 240 L252 240 L248 194 Z" fill="#d97706" stroke="#1e293b" stroke-width="3"/>
<rect x="176" y="234" width="11" height="8" fill="#1e293b"/>
<rect x="243" y="234" width="11" height="8" fill="#1e293b"/>
<ellipse cx="216" cy="176" rx="52" ry="32" fill="#d97706" stroke="#1e293b" stroke-width="4"/>
<path d="M256 160 Q272 176 256 192 Z" fill="#fef3c7"/>
<circle cx="198" cy="162" r="4" fill="#fef3c7"/>
<circle cx="216" cy="158" r="4" fill="#fef3c7"/>
<circle cx="234" cy="162" r="4" fill="#fef3c7"/>
<circle cx="208" cy="174" r="3.5" fill="#fef3c7"/>
<circle cx="226" cy="174" r="3.5" fill="#fef3c7"/>
<ellipse cx="266" cy="162" rx="6" ry="10" transform="rotate(-25 266 162)" fill="#ffffff" stroke="#1e293b" stroke-width="3"/>
<path d="M172 168 L152 96 L180 88 L198 160 Z" fill="#d97706" stroke="#1e293b" stroke-width="4"/>
<path d="M154 108 L168 158 L176 156 L160 104 Z" fill="#fef3c7"/>
<path d="M158 70 C148 52 134 48 128 32 M146 54 L130 54 M152 62 L138 68 M172 68 C174 48 186 40 188 24 M178 50 L194 46 M175 58 L190 62" fill="none" stroke="#78350f" stroke-width="6" stroke-linecap="round" stroke-linejoin="round"/>
<path d="M160 76 C144 76 126 88 118 100 C114 108 122 114 134 110 L168 96 Z" fill="#d97706" stroke="#1e293b" stroke-width="4"/>
<ellipse cx="126" cy="103" rx="9" ry="7" fill="#fef3c7"/>
<ellipse cx="119" cy="103" rx="3.5" ry="3" fill="#1e293b"/>
<circle cx="150" cy="88" r="4" fill="#1e293b"/>
<ellipse cx="146" cy="72" rx="14" ry="6" transform="rotate(-25 146 72)" fill="#d97706" stroke="#1e293b" stroke-width="3"/>
<ellipse cx="176" cy="74" rx="14" ry="6" transform="rotate(25 176 74)" fill="#d97706" stroke="#1e293b" stroke-width="3"/>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'deer');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 25, 'squirrel', 'squirrel', 'リス', 'risu', '松鼠', 'animal', '#fff7ed', '#ffedd5', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<path d="M180 226 C118 232 86 188 100 132 C112 84 162 76 182 106 C194 126 178 146 158 134 C146 126 150 112 162 114 C136 110 128 150 142 178 C154 200 176 204 192 200 Z" fill="#ea580c" stroke="#1e293b" stroke-width="4"/>
<path d="M164 214 C124 212 106 180 114 138 C120 108 148 98 164 112" fill="none" stroke="#fb923c" stroke-width="6" stroke-linecap="round"/>
<ellipse cx="208" cy="196" rx="36" ry="38" fill="#ea580c" stroke="#1e293b" stroke-width="4"/>
<ellipse cx="212" cy="200" rx="20" ry="26" fill="#ffedd5"/>
<ellipse cx="192" cy="236" rx="16" ry="8" fill="#ea580c" stroke="#1e293b" stroke-width="3.5"/>
<ellipse cx="226" cy="236" rx="16" ry="8" fill="#ea580c" stroke="#1e293b" stroke-width="3.5"/>
<path d="M190 96 L184 68 L208 90 Z" fill="#ea580c" stroke="#1e293b" stroke-width="3.5"/>
<path d="M228 90 L240 68 L246 98 Z" fill="#ea580c" stroke="#1e293b" stroke-width="3.5"/>
<circle cx="214" cy="122" r="34" fill="#ea580c" stroke="#1e293b" stroke-width="4"/>
<ellipse cx="198" cy="134" rx="14" ry="10" fill="#ffedd5"/>
<ellipse cx="186" cy="130" rx="4.5" ry="3.5" fill="#1e293b"/>
<circle cx="206" cy="114" r="5.5" fill="#1e293b"/>
<circle cx="208" cy="112" r="1.8" fill="#ffffff"/>
<circle cx="230" cy="116" r="4" fill="#1e293b"/>
<ellipse cx="204" cy="188" rx="12" ry="14" fill="#b45309" stroke="#1e293b" stroke-width="3"/>
<path d="M191 182 Q204 170 217 182 Z" fill="#78350f" stroke="#1e293b" stroke-width="3"/>
<line x1="204" y1="172" x2="208" y2="164" stroke="#78350f" stroke-width="3.5" stroke-linecap="round"/>
<circle cx="190" cy="190" r="7" fill="#ea580c" stroke="#1e293b" stroke-width="3"/>
<circle cx="218" cy="190" r="7" fill="#ea580c" stroke="#1e293b" stroke-width="3"/>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'squirrel');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 26, 'snake', 'snake', 'へび', 'hebi', '蛇', 'animal', '#fff7ed', '#ffedd5', '<g stroke-linecap="round" stroke-linejoin="round">
<ellipse cx="200" cy="252" rx="92" ry="10" fill="#0f172a" opacity=".08"/>
<path d="M112 226 C112 204 286 204 286 226 C286 248 112 248 112 226 Z" fill="#16a34a" stroke="#1e293b" stroke-width="4"/>
<path d="M146 222 C166 210 234 210 254 222" fill="none" stroke="#14532d" stroke-width="3"/>
<path d="M256 224 C302 196 292 160 236 142 C180 124 174 94 204 76" fill="none" stroke="#1e293b" stroke-width="34"/>
<path d="M256 224 C302 196 292 160 236 142 C180 124 174 94 204 76" fill="none" stroke="#22c55e" stroke-width="26"/>
<path d="M262 218 C290 192 280 168 232 150 C192 135 186 108 204 90" fill="none" stroke="#bbf7d0" stroke-width="11"/>
<path d="M252 210 L266 214 M250 196 L264 202 M240 180 L254 188 M222 166 L232 176 M204 150 L210 162 M196 130 L204 140 M198 108 L206 116" stroke="#15803d" stroke-width="2.5" fill="none"/>
<circle cx="282" cy="176" r="5" fill="#15803d"/>
<path d="M176 62 C176 40 234 40 234 62 C234 84 218 98 205 98 C192 98 176 84 176 62 Z" fill="#22c55e" stroke="#1e293b" stroke-width="4"/>
<circle cx="190" cy="64" r="7.5" fill="#ffffff" stroke="#1e293b" stroke-width="2.5"/>
<circle cx="220" cy="64" r="7.5" fill="#ffffff" stroke="#1e293b" stroke-width="2.5"/>
<circle cx="191" cy="65" r="3.8" fill="#1e293b"/>
<circle cx="219" cy="65" r="3.8" fill="#1e293b"/>
<circle cx="192.5" cy="63" r="1.4" fill="#ffffff"/>
<circle cx="220.5" cy="63" r="1.4" fill="#ffffff"/>
<circle cx="198" cy="80" r="1.6" fill="#14532d"/>
<circle cx="212" cy="80" r="1.6" fill="#14532d"/>
<path d="M205 88 L205 106 M205 106 L197 115 M205 106 L213 115" fill="none" stroke="#ef4444" stroke-width="3.5"/>
<path d="M128 222 L142 226 M156 232 L172 234 M196 236 L214 236 M240 232 L256 228" stroke="#bbf7d0" stroke-width="3" fill="none"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'snake');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 27, 'frog', 'frog', 'かえる', 'kaeru', '青蛙', 'animal', '#fff7ed', '#ffedd5', '<g stroke-linecap="round" stroke-linejoin="round">
<ellipse cx="200" cy="252" rx="100" ry="10" fill="#0f172a" opacity=".08"/>
<path d="M130 200 C104 198 84 214 82 234 L100 226 L98 242 L114 232 L124 244 L132 228 L152 230 Z" fill="#16a34a" stroke="#1e293b" stroke-width="3.5"/>
<path d="M270 200 C296 198 316 214 318 234 L300 226 L302 242 L286 232 L276 244 L268 228 L248 230 Z" fill="#16a34a" stroke="#1e293b" stroke-width="3.5"/>
<path d="M112 178 C112 122 288 122 288 178 C288 230 112 230 112 178 Z" fill="#22c55e" stroke="#1e293b" stroke-width="4"/>
<ellipse cx="200" cy="188" rx="56" ry="32" fill="#dcfce7"/>
<circle cx="148" cy="100" r="31" fill="#22c55e" stroke="#1e293b" stroke-width="4"/>
<circle cx="252" cy="100" r="31" fill="#22c55e" stroke="#1e293b" stroke-width="4"/>
<circle cx="148" cy="99" r="22" fill="#ffffff" stroke="#1e293b" stroke-width="3"/>
<circle cx="252" cy="99" r="22" fill="#ffffff" stroke="#1e293b" stroke-width="3"/>
<circle cx="148" cy="101" r="10" fill="#1e293b"/>
<circle cx="252" cy="101" r="10" fill="#1e293b"/>
<circle cx="151" cy="97" r="3.5" fill="#ffffff"/>
<circle cx="255" cy="97" r="3.5" fill="#ffffff"/>
<ellipse cx="140" cy="166" rx="12" ry="7" fill="#f9a8d4" opacity=".75"/>
<ellipse cx="260" cy="166" rx="12" ry="7" fill="#f9a8d4" opacity=".75"/>
<circle cx="192" cy="148" r="2.2" fill="#14532d"/>
<circle cx="208" cy="148" r="2.2" fill="#14532d"/>
<path d="M138 158 Q200 198 262 158" fill="none" stroke="#1e293b" stroke-width="4"/>
<path d="M162 186 C152 202 154 218 168 224 L176 220 L180 228 L186 218" fill="none" stroke="#1e293b" stroke-width="9"/>
<path d="M162 186 C152 202 154 218 168 224 L176 220 L180 228 L186 218" fill="none" stroke="#4ade80" stroke-width="5"/>
<path d="M238 186 C248 202 246 218 232 224 L224 220 L220 228 L214 218" fill="none" stroke="#1e293b" stroke-width="9"/>
<path d="M238 186 C248 202 246 218 232 224 L224 220 L220 228 L214 218" fill="none" stroke="#4ade80" stroke-width="5"/>
<circle cx="132" cy="138" r="4" fill="#16a34a"/>
<circle cx="268" cy="138" r="4" fill="#16a34a"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'frog');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 28, 'turtle', 'turtle', 'かめ', 'kame', '乌龟', 'animal', '#fff7ed', '#ffedd5', '<g stroke-linecap="round" stroke-linejoin="round">
<ellipse cx="200" cy="252" rx="96" ry="10" fill="#0f172a" opacity=".08"/>
<polygon points="106,196 82,206 106,214" fill="#86efac" stroke="#1e293b" stroke-width="3.5"/>
<ellipse cx="140" cy="222" rx="22" ry="18" fill="#86efac" stroke="#1e293b" stroke-width="4"/>
<ellipse cx="238" cy="222" rx="22" ry="18" fill="#86efac" stroke="#1e293b" stroke-width="4"/>
<path d="M132 232 L132 238 M140 234 L140 240 M230 232 L230 238 M238 234 L238 240" stroke="#15803d" stroke-width="2.5" fill="none"/>
<path d="M108 202 Q195 228 272 202 L268 218 Q195 244 112 218 Z" fill="#fef08a" stroke="#1e293b" stroke-width="3.5"/>
<path d="M100 204 C100 118 160 84 200 84 C250 84 280 132 280 204 Z" fill="#15803d" stroke="#1e293b" stroke-width="4"/>
<polygon points="172,136 198,122 224,136 218,166 178,166" fill="#a3e635" stroke="#14532d" stroke-width="3"/>
<polygon points="172,136 146,124 128,150 142,176 178,166" fill="#4ade80" stroke="#14532d" stroke-width="3"/>
<polygon points="224,136 248,126 268,154 254,180 218,166" fill="#4ade80" stroke="#14532d" stroke-width="3"/>
<polygon points="146,124 162,100 190,90 198,122 172,136" fill="#22c55e" stroke="#14532d" stroke-width="3"/>
<polygon points="198,122 206,92 234,102 248,126 224,136" fill="#22c55e" stroke="#14532d" stroke-width="3"/>
<path d="M142 176 L178 166 L182 202 L150 202 Z M218 166 L254 180 L250 202 L214 202 Z M182 202 L178 166 L218 166 L214 202 Z" fill="#65a30d" stroke="#14532d" stroke-width="3"/>
<path d="M118 136 C134 108 164 92 192 90" fill="none" stroke="#86efac" stroke-width="5" opacity=".7"/>
<path d="M246 198 C254 158 282 138 306 148 C330 158 326 192 302 198 Z" fill="#86efac" stroke="#1e293b" stroke-width="4"/>
<circle cx="300" cy="166" r="6.5" fill="#1e293b"/>
<circle cx="302" cy="163.5" r="2.2" fill="#ffffff"/>
<path d="M308 182 Q316 187 322 180" fill="none" stroke="#1e293b" stroke-width="3"/>
<circle cx="312" cy="174" r="5" fill="#fda4af" opacity=".7"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'turtle');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 29, 'whale', 'whale', 'くじら', 'kujira', '鲸鱼', 'animal', '#fff7ed', '#ffedd5', '<g stroke-linecap="round" stroke-linejoin="round">
<ellipse cx="200" cy="250" rx="96" ry="9" fill="#0f172a" opacity=".05"/>
<path d="M155 84 C148 62 128 54 120 34 M155 84 C155 60 155 44 155 26 M155 84 C164 62 184 54 192 34" fill="none" stroke="#38bdf8" stroke-width="7"/>
<circle cx="118" cy="28" r="5" fill="#7dd3fc"/>
<circle cx="155" cy="22" r="5.5" fill="#7dd3fc"/>
<circle cx="195" cy="28" r="5" fill="#7dd3fc"/>
<path d="M84 160 C84 106 130 82 180 88 C235 94 262 122 292 116 L326 92 C322 118 314 134 298 146 C314 160 320 178 324 202 L288 180 C262 172 240 206 178 214 C122 221 84 202 84 160 Z" fill="#3b82f6" stroke="#1e293b" stroke-width="4"/>
<path d="M86 166 C100 206 150 216 190 212 C232 208 254 190 270 176 C230 186 140 190 86 166 Z" fill="#dbeafe"/>
<path d="M112 182 Q124 194 122 206 M138 186 Q150 200 148 212 M166 188 Q178 202 176 214" fill="none" stroke="#93c5fd" stroke-width="2.5"/>
<path d="M298 146 Q310 146 320 146" stroke="#1e293b" stroke-width="3" fill="none"/>
<path d="M178 184 C190 208 214 216 226 206 C214 190 196 178 178 184 Z" fill="#2563eb" stroke="#1e293b" stroke-width="3"/>
<ellipse cx="142" cy="108" rx="30" ry="10" transform="rotate(-8 142 108)" fill="#60a5fa" opacity=".7"/>
<circle cx="122" cy="146" r="7" fill="#1e293b"/>
<circle cx="124.5" cy="143.5" r="2.4" fill="#ffffff"/>
<path d="M92 176 Q108 186 128 180" fill="none" stroke="#1e293b" stroke-width="3.5"/>
<circle cx="114" cy="164" r="7" fill="#93c5fd" opacity=".7"/>
<circle cx="72" cy="118" r="7" fill="#e0f2fe" stroke="#38bdf8" stroke-width="2.5"/>
<circle cx="58" cy="96" r="4.5" fill="#e0f2fe" stroke="#38bdf8" stroke-width="2"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'whale');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 30, 'dolphin', 'dolphin', 'イルカ', 'iruka', '海豚', 'animal', '#fff7ed', '#ffedd5', '<g stroke-linecap="round" stroke-linejoin="round">
<ellipse cx="200" cy="248" rx="92" ry="9" fill="#0f172a" opacity=".05"/>
<path d="M176 94 C172 70 186 58 202 66 C200 78 202 86 208 90 Z" fill="#0284c7" stroke="#1e293b" stroke-width="3.5"/>
<path d="M118 186 C98 170 76 174 60 162 C70 186 84 200 100 206 C82 214 68 230 66 246 C90 240 110 222 124 202 Z" fill="#38bdf8" stroke="#1e293b" stroke-width="4"/>
<path d="M110 184 C128 118 196 78 258 94 C282 100 298 112 306 124 L296 144 C270 184 214 206 164 198 Z" fill="#38bdf8" stroke="#1e293b" stroke-width="4"/>
<path d="M298 112 L344 118 C349 121 345 126 337 127 L296 132 Z" fill="#38bdf8" stroke="#1e293b" stroke-width="3.5"/>
<path d="M138 180 C180 202 248 182 292 142 C268 184 206 206 156 196 Z" fill="#f0f9ff"/>
<path d="M212 162 C218 190 238 200 250 192 C242 172 228 158 212 162 Z" fill="#0284c7" stroke="#1e293b" stroke-width="3.5"/>
<path d="M140 122 C166 98 204 90 236 96" fill="none" stroke="#bae6fd" stroke-width="6" opacity=".8"/>
<circle cx="278" cy="116" r="6.5" fill="#1e293b"/>
<circle cx="280" cy="113.5" r="2.2" fill="#ffffff"/>
<path d="M292 134 Q304 140 316 135" fill="none" stroke="#1e293b" stroke-width="3"/>
<path d="M108 236 C124 222 144 222 158 236 M190 242 C204 230 222 230 236 242" fill="none" stroke="#38bdf8" stroke-width="4"/>
<circle cx="130" cy="218" r="4.5" fill="#7dd3fc"/>
<circle cx="152" cy="226" r="3.5" fill="#7dd3fc"/>
<circle cx="212" cy="222" r="4" fill="#7dd3fc"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'dolphin');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 31, 'shark', 'shark', 'サメ', 'same', '鲨鱼', 'animal', '#fff7ed', '#ffedd5', '<g stroke-linecap="round" stroke-linejoin="round">
<ellipse cx="200" cy="248" rx="96" ry="8" fill="#0f172a" opacity=".05"/>
<path d="M62 152 C92 116 142 102 196 106 L214 60 C230 74 234 94 232 108 C268 116 292 130 310 140 L346 100 C342 126 334 144 322 152 C334 162 340 178 342 198 L306 166 C276 188 226 200 172 196 C118 192 82 176 62 152 Z" fill="#64748b" stroke="#1e293b" stroke-width="4"/>
<path d="M66 156 C100 180 160 190 214 184 C250 180 276 172 296 162 C260 190 190 202 132 190 C96 182 74 170 66 156 Z" fill="#f8fafc"/>
<path d="M182 176 L168 214 L212 186 Z" fill="#475569" stroke="#1e293b" stroke-width="3.5"/>
<path d="M63 152 L114 158 L92 178 C76 174 66 164 63 152 Z" fill="#991b1b" stroke="#1e293b" stroke-width="3"/>
<polygon points="69,153 74,162 80,154 86,163 92,155 98,164 105,157 112,158" fill="#ffffff" stroke="#1e293b" stroke-width="1.5"/>
<path d="M140 134 Q134 150 140 166 M154 132 Q148 150 154 168 M168 132 Q162 150 168 168" fill="none" stroke="#334155" stroke-width="3.5"/>
<path d="M240 114 Q272 124 298 140" fill="none" stroke="#94a3b8" stroke-width="4" opacity=".7"/>
<circle cx="108" cy="134" r="6.5" fill="#1e293b"/>
<circle cx="110" cy="131.5" r="2" fill="#ffffff"/>
<circle cx="82" cy="140" r="2" fill="#1e293b"/>
<circle cx="330" cy="66" r="6" fill="#e0f2fe" stroke="#38bdf8" stroke-width="2.5"/>
<circle cx="344" cy="48" r="4" fill="#e0f2fe" stroke="#38bdf8" stroke-width="2"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'shark');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 32, 'octopus', 'octopus', 'たこ', 'tako', '章鱼', 'animal', '#fff7ed', '#ffedd5', '<g stroke-linecap="round" stroke-linejoin="round">
<ellipse cx="200" cy="250" rx="92" ry="9" fill="#0f172a" opacity=".05"/>
<path d="M148 148 C110 170 82 198 66 184 C54 174 66 158 82 166" fill="none" stroke="#1e293b" stroke-width="19"/>
<path d="M148 148 C110 170 82 198 66 184 C54 174 66 158 82 166" fill="none" stroke="#fb7185" stroke-width="12"/>
<path d="M170 154 C148 186 128 214 108 224 C92 232 84 216 98 208" fill="none" stroke="#1e293b" stroke-width="19"/>
<path d="M170 154 C148 186 128 214 108 224 C92 232 84 216 98 208" fill="none" stroke="#fb7185" stroke-width="12"/>
<path d="M190 156 C182 192 168 222 150 236 C138 244 130 230 142 222" fill="none" stroke="#1e293b" stroke-width="19"/>
<path d="M190 156 C182 192 168 222 150 236 C138 244 130 230 142 222" fill="none" stroke="#fb7185" stroke-width="12"/>
<path d="M210 156 C218 192 232 222 250 236 C262 244 270 230 258 222" fill="none" stroke="#1e293b" stroke-width="19"/>
<path d="M210 156 C218 192 232 222 250 236 C262 244 270 230 258 222" fill="none" stroke="#fb7185" stroke-width="12"/>
<path d="M232 154 C254 186 274 214 294 224 C310 232 318 216 304 208" fill="none" stroke="#1e293b" stroke-width="19"/>
<path d="M232 154 C254 186 274 214 294 224 C310 232 318 216 304 208" fill="none" stroke="#fb7185" stroke-width="12"/>
<path d="M252 148 C290 170 318 198 334 184 C346 174 334 158 318 166" fill="none" stroke="#1e293b" stroke-width="19"/>
<path d="M252 148 C290 170 318 198 334 184 C346 174 334 158 318 166" fill="none" stroke="#fb7185" stroke-width="12"/>
<g fill="#ffe4e6">
<circle cx="122" cy="196" r="3.2"/><circle cx="102" cy="184" r="2.8"/>
<circle cx="154" cy="204" r="3.2"/><circle cx="138" cy="218" r="2.8"/>
<circle cx="180" cy="206" r="3.2"/><circle cx="170" cy="222" r="2.8"/>
<circle cx="222" cy="206" r="3.2"/><circle cx="232" cy="222" r="2.8"/>
<circle cx="248" cy="204" r="3.2"/><circle cx="264" cy="218" r="2.8"/>
<circle cx="280" cy="196" r="3.2"/><circle cx="300" cy="184" r="2.8"/>
</g>
<path d="M128 118 C128 62 164 38 200 38 C236 38 272 62 272 118 C272 144 254 158 200 158 C146 158 128 144 128 118 Z" fill="#fb7185" stroke="#1e293b" stroke-width="4"/>
<path d="M152 84 C164 62 186 52 206 52" fill="none" stroke="#fecdd3" stroke-width="7" opacity=".8"/>
<circle cx="176" cy="110" r="13" fill="#ffffff" stroke="#1e293b" stroke-width="3"/>
<circle cx="224" cy="110" r="13" fill="#ffffff" stroke="#1e293b" stroke-width="3"/>
<circle cx="177" cy="112" r="6.5" fill="#1e293b"/>
<circle cx="223" cy="112" r="6.5" fill="#1e293b"/>
<circle cx="179.5" cy="109" r="2.2" fill="#ffffff"/>
<circle cx="225.5" cy="109" r="2.2" fill="#ffffff"/>
<path d="M190 134 Q200 142 210 134" fill="none" stroke="#1e293b" stroke-width="3.5"/>
<circle cx="158" cy="130" r="7" fill="#fda4af" opacity=".8"/>
<circle cx="242" cy="130" r="7" fill="#fda4af" opacity=".8"/>
<circle cx="304" cy="72" r="7" fill="#e0f2fe" stroke="#38bdf8" stroke-width="2.5"/>
<circle cx="320" cy="52" r="4.5" fill="#e0f2fe" stroke="#38bdf8" stroke-width="2"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'octopus');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 33, 'crab', 'crab', 'かに', 'kani', '螃蟹', 'animal', '#fff7ed', '#ffedd5', '<g stroke-linecap="round" stroke-linejoin="round">
<ellipse cx="200" cy="250" rx="98" ry="10" fill="#0f172a" opacity=".08"/>
<path d="M128 182 L98 192 L84 214 M136 198 L110 214 L102 234 M154 210 L136 228 L132 242" fill="none" stroke="#1e293b" stroke-width="10"/>
<path d="M128 182 L98 192 L84 214 M136 198 L110 214 L102 234 M154 210 L136 228 L132 242" fill="none" stroke="#ef4444" stroke-width="5.5"/>
<path d="M272 182 L302 192 L316 214 M264 198 L290 214 L298 234 M246 210 L264 228 L268 242" fill="none" stroke="#1e293b" stroke-width="10"/>
<path d="M272 182 L302 192 L316 214 M264 198 L290 214 L298 234 M246 210 L264 228 L268 242" fill="none" stroke="#ef4444" stroke-width="5.5"/>
<path d="M134 152 C110 140 100 124 98 108" fill="none" stroke="#1e293b" stroke-width="16"/>
<path d="M134 152 C110 140 100 124 98 108" fill="none" stroke="#ef4444" stroke-width="10"/>
<path d="M266 152 C290 140 300 124 302 108" fill="none" stroke="#1e293b" stroke-width="16"/>
<path d="M266 152 C290 140 300 124 302 108" fill="none" stroke="#ef4444" stroke-width="10"/>
<path d="M96 110 C74 114 58 98 62 78 C65 62 80 54 92 62 L82 82 L102 78 C108 64 122 70 120 86 C118 100 108 108 96 110 Z" fill="#f97316" stroke="#1e293b" stroke-width="4"/>
<path d="M304 110 C326 114 342 98 338 78 C335 62 320 54 308 62 L318 82 L298 78 C292 64 278 70 280 86 C282 100 292 108 304 110 Z" fill="#f97316" stroke="#1e293b" stroke-width="4"/>
<path d="M182 128 L178 102 M218 128 L222 102" stroke="#1e293b" stroke-width="8" fill="none"/>
<circle cx="178" cy="96" r="9" fill="#1e293b"/>
<circle cx="222" cy="96" r="9" fill="#1e293b"/>
<circle cx="181" cy="93" r="3" fill="#ffffff"/>
<circle cx="225" cy="93" r="3" fill="#ffffff"/>
<path d="M124 172 C124 132 156 122 200 122 C244 122 276 132 276 172 C276 204 244 218 200 218 C156 218 124 204 124 172 Z" fill="#ef4444" stroke="#1e293b" stroke-width="4"/>
<path d="M146 146 C166 132 234 132 254 146" fill="none" stroke="#fca5a5" stroke-width="5" opacity=".7"/>
<circle cx="182" cy="156" r="3.5" fill="#991b1b"/>
<circle cx="200" cy="150" r="3.5" fill="#991b1b"/>
<circle cx="218" cy="156" r="3.5" fill="#991b1b"/>
<path d="M184 174 Q200 188 216 174" fill="none" stroke="#1e293b" stroke-width="3.5"/>
<circle cx="164" cy="178" r="8" fill="#fb923c" opacity=".7"/>
<circle cx="236" cy="178" r="8" fill="#fb923c" opacity=".7"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'crab');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 34, 'shrimp', 'shrimp', 'えび', 'ebi', '虾', 'animal', '#fff7ed', '#ffedd5', '<g stroke-linecap="round" stroke-linejoin="round">
<ellipse cx="200" cy="252" rx="90" ry="9" fill="#0f172a" opacity=".06"/>
<path d="M284 112 C250 68 190 54 130 68 M286 118 C262 82 214 74 168 84" fill="none" stroke="#ea580c" stroke-width="2.5"/>
<path d="M172 222 L124 240 L160 214 Z" fill="#fb923c" stroke="#1e293b" stroke-width="3.5"/>
<path d="M172 224 L154 246 L182 238 L198 248 L200 220 Z" fill="#f97316" stroke="#1e293b" stroke-width="3.5"/>
<path d="M262 108 C200 82 132 104 112 154 C94 200 128 232 176 232 L172 210 C144 210 126 192 136 162 C150 124 206 112 252 132 Z" fill="#fb923c" stroke="#1e293b" stroke-width="4"/>
<path d="M222 96 Q232 114 224 134 M188 98 Q200 116 194 140 M156 112 Q170 126 166 152 M132 136 Q148 146 148 168 M120 168 Q138 174 140 192 M132 202 Q146 200 158 212" fill="none" stroke="#c2410c" stroke-width="3"/>
<path d="M240 100 C206 90 166 98 140 118" fill="none" stroke="#fed7aa" stroke-width="5" opacity=".8"/>
<path d="M148 192 Q142 206 148 216 M162 200 Q158 212 166 222 M178 204 Q176 214 184 222" fill="none" stroke="#c2410c" stroke-width="3"/>
<path d="M236 100 C268 92 292 108 290 130 C288 152 260 156 238 140 Z" fill="#f97316" stroke="#1e293b" stroke-width="4"/>
<polygon points="284,114 324,104 290,128" fill="#f97316" stroke="#1e293b" stroke-width="3"/>
<circle cx="270" cy="114" r="6.5" fill="#1e293b"/>
<circle cx="272" cy="111.5" r="2.2" fill="#ffffff"/>
<path d="M282 134 Q274 140 264 136" fill="none" stroke="#7c2d12" stroke-width="2.5"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'shrimp');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 35, 'penguin', 'penguin', 'ペンギン', 'pengin', '企鹅', 'animal', '#fff7ed', '#ffedd5', '<g stroke-linecap="round" stroke-linejoin="round">
<ellipse cx="200" cy="252" rx="82" ry="10" fill="#0f172a" opacity=".08"/>
<path d="M146 236 C146 226 184 226 186 238 C184 246 148 246 146 236 Z" fill="#f97316" stroke="#1e293b" stroke-width="3.5"/>
<path d="M254 236 C254 226 216 226 214 238 C216 246 252 246 254 236 Z" fill="#f97316" stroke="#1e293b" stroke-width="3.5"/>
<path d="M166 232 L166 242 M200 230 L200 244 M234 232 L234 242" stroke="#c2410c" stroke-width="2.5" fill="none"/>
<path d="M130 136 C108 162 106 196 118 208 C132 198 140 170 142 148 Z" fill="#334155" stroke="#0f172a" stroke-width="3.5"/>
<path d="M270 136 C292 162 294 196 282 208 C268 198 260 170 258 148 Z" fill="#334155" stroke="#0f172a" stroke-width="3.5"/>
<path d="M200 48 C148 48 122 100 126 164 C130 222 154 238 200 238 C246 238 270 222 274 164 C278 100 252 48 200 48 Z" fill="#1e293b" stroke="#0f172a" stroke-width="4"/>
<path d="M200 102 C186 84 152 90 152 118 C152 138 164 148 176 152 C158 168 156 204 176 220 C190 230 210 230 224 220 C244 204 242 168 224 152 C236 148 248 138 248 118 C248 90 214 84 200 102 Z" fill="#f8fafc"/>
<path d="M232 68 C252 84 262 112 260 144" fill="none" stroke="#475569" stroke-width="5" opacity=".7"/>
<circle cx="180" cy="120" r="6.5" fill="#1e293b"/>
<circle cx="220" cy="120" r="6.5" fill="#1e293b"/>
<circle cx="182" cy="117.5" r="2.2" fill="#ffffff"/>
<circle cx="222" cy="117.5" r="2.2" fill="#ffffff"/>
<polygon points="186,132 214,132 200,148" fill="#f97316" stroke="#1e293b" stroke-width="3"/>
<circle cx="164" cy="136" r="7" fill="#fda4af" opacity=".6"/>
<circle cx="236" cy="136" r="7" fill="#fda4af" opacity=".6"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'penguin');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 36, 'owl', 'owl', 'ふくろう', 'fukurou', '猫头鹰', 'animal', '#fff7ed', '#ffedd5', '<g stroke-linecap="round" stroke-linejoin="round">
<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<path d="M104 232 L296 232" stroke="#78350f" stroke-width="11" fill="none"/>
<path d="M262 230 Q280 212 296 214" stroke="#78350f" stroke-width="5" fill="none"/>
<ellipse cx="298" cy="210" rx="13" ry="7" transform="rotate(-30 298 210)" fill="#22c55e" stroke="#15803d" stroke-width="2.5"/>
<polygon points="134,92 126,54 168,78" fill="#92400e" stroke="#1e293b" stroke-width="4"/>
<polygon points="266,92 274,54 232,78" fill="#92400e" stroke="#1e293b" stroke-width="4"/>
<path d="M122 136 C122 84 152 70 200 70 C248 70 278 84 278 136 L272 196 C268 228 132 228 128 196 Z" fill="#b45309" stroke="#1e293b" stroke-width="4"/>
<path d="M162 164 Q172 174 182 164 M190 164 Q200 174 210 164 M218 164 Q228 174 238 164 M176 184 Q186 194 196 184 M204 184 Q214 194 224 184 M186 202 Q200 212 214 202" fill="none" stroke="#fde68a" stroke-width="3.5"/>
<path d="M128 132 C112 164 118 198 138 208 C148 188 148 156 144 136 Z" fill="#78350f" stroke="#1e293b" stroke-width="3.5"/>
<path d="M272 132 C288 164 282 198 262 208 C252 188 252 156 256 136 Z" fill="#78350f" stroke="#1e293b" stroke-width="3.5"/>
<path d="M200 96 C186 76 140 78 136 112 C132 146 168 158 200 150 C232 158 268 146 264 112 C260 78 214 76 200 96 Z" fill="#fde68a" stroke="#78350f" stroke-width="3"/>
<circle cx="172" cy="114" r="23" fill="#ffffff" stroke="#1e293b" stroke-width="3.5"/>
<circle cx="228" cy="114" r="23" fill="#ffffff" stroke="#1e293b" stroke-width="3.5"/>
<circle cx="172" cy="114" r="14" fill="#f59e0b"/>
<circle cx="228" cy="114" r="14" fill="#f59e0b"/>
<circle cx="172" cy="114" r="7.5" fill="#1e293b"/>
<circle cx="228" cy="114" r="7.5" fill="#1e293b"/>
<circle cx="175" cy="110" r="2.8" fill="#ffffff"/>
<circle cx="231" cy="110" r="2.8" fill="#ffffff"/>
<path d="M191 132 L209 132 L200 148 Z" fill="#f97316" stroke="#1e293b" stroke-width="3"/>
<path d="M176 224 L174 234 M184 224 L184 234 M216 224 L216 234 M224 224 L226 234" stroke="#f97316" stroke-width="5" fill="none"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'owl');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 37, 'parrot', 'parrot', 'インコ', 'inko', '鹦鹉', 'animal', '#fff7ed', '#ffedd5', '<g stroke-linecap="round" stroke-linejoin="round">
<ellipse cx="200" cy="252" rx="86" ry="10" fill="#0f172a" opacity=".08"/>
<path d="M108 230 L292 230" stroke="#78350f" stroke-width="10" fill="none"/>
<path d="M158 168 L104 238 L126 246 L180 184 Z" fill="#ef4444" stroke="#1e293b" stroke-width="3.5"/>
<path d="M168 176 L126 242 L144 246 L186 186 Z" fill="#3b82f6" stroke="#1e293b" stroke-width="3"/>
<path d="M148 176 C130 128 152 82 200 78 C244 74 268 110 258 152 C250 192 178 212 148 176 Z" fill="#ef4444" stroke="#1e293b" stroke-width="4"/>
<path d="M162 130 C150 162 162 188 190 196 C216 186 234 164 236 138 Z" fill="#facc15" stroke="#1e293b" stroke-width="3.5"/>
<path d="M172 158 C180 178 206 184 230 168 L236 142 C212 150 190 148 172 138 Z" fill="#22c55e" stroke="#1e293b" stroke-width="3"/>
<path d="M178 168 C182 192 204 202 224 192 L232 162 C212 172 194 172 178 168 Z" fill="#3b82f6" stroke="#1e293b" stroke-width="3"/>
<circle cx="212" cy="92" r="36" fill="#ef4444" stroke="#1e293b" stroke-width="4"/>
<path d="M208 70 C232 66 248 82 246 100 C236 110 218 110 206 98 Z" fill="#f8fafc" stroke="#1e293b" stroke-width="2.5"/>
<path d="M214 82 L236 84 M212 90 L238 92 M214 98 L234 100" stroke="#cbd5e1" stroke-width="1.5" fill="none"/>
<circle cx="224" cy="86" r="6" fill="#1e293b"/>
<circle cx="226" cy="84" r="2" fill="#ffffff"/>
<path d="M242 82 C264 76 278 90 274 106 C270 122 254 130 244 122 C254 114 256 102 246 98 Z" fill="#f1f5f9" stroke="#1e293b" stroke-width="3.5"/>
<path d="M232 104 L252 106 C250 120 234 122 228 114 Z" fill="#334155" stroke="#1e293b" stroke-width="3"/>
<path d="M182 222 L182 232 M190 222 L192 232 M212 222 L212 232 M220 220 L222 232" stroke="#64748b" stroke-width="5" fill="none"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'parrot');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 38, 'eagle', 'eagle', 'わし', 'washi', '鹰', 'animal', '#fff7ed', '#ffedd5', '<g stroke-linecap="round" stroke-linejoin="round">
<ellipse cx="200" cy="250" rx="90" ry="9" fill="#0f172a" opacity=".06"/>
<path d="M192 148 C158 100 108 70 48 64 C68 82 74 94 62 98 C84 108 92 122 78 128 C106 136 130 156 156 176 Z" fill="#78350f" stroke="#1e293b" stroke-width="4"/>
<path d="M208 148 C242 100 292 70 352 64 C332 82 326 94 338 98 C316 108 308 122 322 128 C294 136 270 156 244 176 Z" fill="#78350f" stroke="#1e293b" stroke-width="4"/>
<path d="M164 122 L108 96 M172 136 L104 122 M180 150 L122 146 M236 122 L292 96 M228 136 L296 122 M220 150 L278 146" stroke="#451a03" stroke-width="3" fill="none"/>
<path d="M178 188 L164 226 L200 236 L236 226 L222 188 Z" fill="#f8fafc" stroke="#1e293b" stroke-width="3.5"/>
<path d="M184 194 L178 226 M200 196 L200 232 M216 194 L222 226" stroke="#cbd5e1" stroke-width="2.5" fill="none"/>
<path d="M174 132 C174 108 226 108 226 132 L222 192 L200 212 L178 192 Z" fill="#92400e" stroke="#1e293b" stroke-width="4"/>
<path d="M184 214 L176 226 L188 222 L192 230 L198 218 M216 214 L224 226 L212 222 L208 230 L202 218" fill="#facc15" stroke="#1e293b" stroke-width="3"/>
<path d="M170 106 C166 78 232 78 230 106 C230 120 224 130 214 134 L206 130 L198 136 L190 130 L182 134 C174 128 170 118 170 106 Z" fill="#f8fafc" stroke="#1e293b" stroke-width="4"/>
<path d="M178 98 L192 102 M206 102 L220 98" stroke="#1e293b" stroke-width="3" fill="none"/>
<circle cx="188" cy="106" r="4.5" fill="#1e293b"/>
<circle cx="212" cy="106" r="4.5" fill="#1e293b"/>
<path d="M218 98 C242 94 252 106 246 120 C242 128 232 132 226 124 C234 118 234 110 220 110 Z" fill="#facc15" stroke="#1e293b" stroke-width="3.5"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'eagle');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 39, 'bee', 'bee', 'はち', 'hachi', '蜜蜂', 'animal', '#fff7ed', '#ffedd5', '<g stroke-linecap="round" stroke-linejoin="round">
<ellipse cx="200" cy="248" rx="72" ry="8" fill="#0f172a" opacity=".05"/>
<ellipse cx="170" cy="102" rx="34" ry="20" transform="rotate(-38 170 102)" fill="#e0f2fe" stroke="#38bdf8" stroke-width="3" opacity=".92"/>
<ellipse cx="218" cy="96" rx="40" ry="22" transform="rotate(-18 218 96)" fill="#e0f2fe" stroke="#38bdf8" stroke-width="3" opacity=".92"/>
<path d="M156 114 L184 88 M198 112 L238 84" stroke="#7dd3fc" stroke-width="2" fill="none"/>
<g transform="rotate(-8 200 160)">
<ellipse cx="204" cy="162" rx="66" ry="48" fill="#facc15" stroke="#1e293b" stroke-width="4"/>
<path d="M196 116 C188 142 188 182 198 208 M224 120 C216 144 216 180 226 204 M250 132 C244 150 244 174 250 192" fill="none" stroke="#1e293b" stroke-width="13"/>
<polygon points="264,156 284,162 264,170" fill="#1e293b"/>
<path d="M156 138 C168 124 188 120 204 122" fill="none" stroke="#fef08a" stroke-width="5" opacity=".8"/>
</g>
<path d="M138 128 C128 108 114 100 102 104 M158 122 C156 100 146 88 134 84" fill="none" stroke="#1e293b" stroke-width="3.5"/>
<circle cx="100" cy="104" r="4" fill="#1e293b"/>
<circle cx="132" cy="83" r="4" fill="#1e293b"/>
<circle cx="144" cy="152" r="30" fill="#facc15" stroke="#1e293b" stroke-width="4"/>
<circle cx="134" cy="148" r="6" fill="#1e293b"/>
<circle cx="136" cy="146" r="2" fill="#ffffff"/>
<path d="M122 162 Q130 168 138 162" fill="none" stroke="#1e293b" stroke-width="3"/>
<circle cx="126" cy="158" r="5" fill="#fb923c" opacity=".7"/>
<path d="M180 206 L176 220 M210 210 L208 224 M238 202 L240 214" stroke="#1e293b" stroke-width="4" fill="none"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'bee');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 40, 'butterfly', 'butterfly', 'ちょうちょ', 'choucho', '蝴蝶', 'animal', '#fff7ed', '#ffedd5', '<g stroke-linecap="round" stroke-linejoin="round">
<ellipse cx="200" cy="248" rx="80" ry="8" fill="#0f172a" opacity=".05"/>
<path d="M194 152 C150 156 122 196 136 226 C148 252 186 232 198 196 Z" fill="#f97316" stroke="#1e293b" stroke-width="4"/>
<path d="M206 152 C250 156 278 196 264 226 C252 252 214 232 202 196 Z" fill="#f97316" stroke="#1e293b" stroke-width="4"/>
<circle cx="152" cy="212" r="8" fill="#fde047" stroke="#1e293b" stroke-width="2"/>
<circle cx="248" cy="212" r="8" fill="#fde047" stroke="#1e293b" stroke-width="2"/>
<path d="M194 144 C160 76 96 48 62 70 C34 90 58 150 106 172 C142 186 178 172 194 158 Z" fill="#fb923c" stroke="#1e293b" stroke-width="4.5"/>
<path d="M206 144 C240 76 304 48 338 70 C366 90 342 150 294 172 C258 186 222 172 206 158 Z" fill="#fb923c" stroke="#1e293b" stroke-width="4.5"/>
<path d="M192 146 L100 78 M192 150 L74 118 M192 154 L110 164" stroke="#1e293b" stroke-width="3" fill="none"/>
<path d="M208 146 L300 78 M208 150 L326 118 M208 154 L290 164" stroke="#1e293b" stroke-width="3" fill="none"/>
<path d="M186 138 C158 96 114 76 82 82 C68 98 86 134 118 150 C144 162 170 154 186 138 Z" fill="#fdba74" opacity=".65"/>
<path d="M214 138 C242 96 286 76 318 82 C332 98 314 134 282 150 C256 162 230 154 214 138 Z" fill="#fdba74" opacity=".65"/>
<g fill="#ffffff">
<circle cx="66" cy="80" r="4.5"/><circle cx="56" cy="100" r="4"/><circle cx="62" cy="122" r="4"/><circle cx="78" cy="142" r="4"/>
<circle cx="334" cy="80" r="4.5"/><circle cx="344" cy="100" r="4"/><circle cx="338" cy="122" r="4"/><circle cx="322" cy="142" r="4"/>
</g>
<path d="M196 98 C184 76 170 68 160 72 M204 98 C216 76 230 68 240 72" fill="none" stroke="#1e293b" stroke-width="3.5"/>
<circle cx="159" cy="72" r="3.5" fill="#1e293b"/>
<circle cx="241" cy="72" r="3.5" fill="#1e293b"/>
<ellipse cx="200" cy="156" rx="10" ry="42" fill="#1e293b"/>
<path d="M192 134 L208 134 M191 150 L209 150 M192 166 L208 166 M194 182 L206 182" stroke="#64748b" stroke-width="2.5" fill="none"/>
<circle cx="200" cy="108" r="11" fill="#1e293b"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'butterfly');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 41, 'ant', 'ant', 'あり', 'ari', '蚂蚁', 'animal', '#fff7ed', '#ffedd5', '<g stroke-linecap="round" stroke-linejoin="round">
<ellipse cx="200" cy="248" rx="96" ry="9" fill="#0f172a" opacity=".08"/>
<path d="M186 154 L164 184 L158 222 M196 158 L204 190 L216 226 M206 158 L238 182 L262 218" fill="none" stroke="#78350f" stroke-width="5"/>
<path d="M180 156 L154 186 L146 228 M192 160 L188 196 L178 236 M202 160 L228 192 L242 230" fill="none" stroke="#1e293b" stroke-width="9"/>
<path d="M180 156 L154 186 L146 228 M192 160 L188 196 L178 236 M202 160 L228 192 L242 230" fill="none" stroke="#b45309" stroke-width="5"/>
<ellipse cx="258" cy="178" rx="44" ry="34" transform="rotate(15 258 178)" fill="#92400e" stroke="#1e293b" stroke-width="4"/>
<path d="M244 148 Q234 176 244 204 M266 150 Q256 180 268 208" fill="none" stroke="#78350f" stroke-width="3.5"/>
<path d="M238 160 C250 150 268 150 282 158" fill="none" stroke="#d97706" stroke-width="4" opacity=".6"/>
<circle cx="226" cy="162" r="10" fill="#b45309" stroke="#1e293b" stroke-width="3.5"/>
<circle cx="202" cy="152" r="18" fill="#b45309" stroke="#1e293b" stroke-width="3.5"/>
<ellipse cx="180" cy="144" rx="20" ry="15" fill="#b45309" stroke="#1e293b" stroke-width="3.5"/>
<circle cx="136" cy="130" r="28" fill="#b45309" stroke="#1e293b" stroke-width="4"/>
<path d="M114 140 Q102 144 106 154 M118 146 Q110 154 116 160" fill="none" stroke="#1e293b" stroke-width="3.5"/>
<path d="M128 104 L112 76 L86 68 M144 106 L140 74 L118 56" fill="none" stroke="#1e293b" stroke-width="3.5"/>
<circle cx="128" cy="124" r="7" fill="#1e293b"/>
<circle cx="130" cy="121.5" r="2.4" fill="#ffffff"/>
<path d="M118 138 Q124 142 130 138" fill="none" stroke="#1e293b" stroke-width="2.5"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'ant');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 42, 'spider', 'spider', 'くも', 'kumo', '蜘蛛', 'animal', '#fff7ed', '#ffedd5', '<g stroke-linecap="round" stroke-linejoin="round">
<ellipse cx="200" cy="250" rx="80" ry="8" fill="#0f172a" opacity=".05"/>
<line x1="200" y1="20" x2="200" y2="102" stroke="#94a3b8" stroke-width="2"/>
<path d="M182 122 C150 92 112 82 88 96 L68 132 M178 132 C138 116 98 122 78 144 L60 180 M178 142 C138 144 102 162 88 190 L78 222 M184 150 C154 168 132 194 128 222 L134 242" fill="none" stroke="#1e293b" stroke-width="8"/>
<path d="M182 122 C150 92 112 82 88 96 L68 132 M178 132 C138 116 98 122 78 144 L60 180 M178 142 C138 144 102 162 88 190 L78 222 M184 150 C154 168 132 194 128 222 L134 242" fill="none" stroke="#64748b" stroke-width="4.5"/>
<path d="M218 122 C250 92 288 82 312 96 L332 132 M222 132 C262 116 302 122 322 144 L340 180 M222 142 C262 144 298 162 312 190 L322 222 M216 150 C246 168 268 194 272 222 L266 242" fill="none" stroke="#1e293b" stroke-width="8"/>
<path d="M218 122 C250 92 288 82 312 96 L332 132 M222 132 C262 116 302 122 322 144 L340 180 M222 142 C262 144 298 162 312 190 L322 222 M216 150 C246 168 268 194 272 222 L266 242" fill="none" stroke="#64748b" stroke-width="4.5"/>
<circle cx="200" cy="178" r="38" fill="#334155" stroke="#1e293b" stroke-width="4"/>
<path d="M188 164 L212 164 L200 178 Z M186 194 L214 194 L200 178 Z" fill="#a855f7" stroke="#1e293b" stroke-width="2"/>
<circle cx="184" cy="104" r="6" fill="#475569" stroke="#1e293b" stroke-width="3"/>
<circle cx="216" cy="104" r="6" fill="#475569" stroke="#1e293b" stroke-width="3"/>
<circle cx="200" cy="126" r="26" fill="#475569" stroke="#1e293b" stroke-width="4"/>
<circle cx="190" cy="122" r="8" fill="#ffffff" stroke="#1e293b" stroke-width="2.5"/>
<circle cx="210" cy="122" r="8" fill="#ffffff" stroke="#1e293b" stroke-width="2.5"/>
<circle cx="191" cy="123" r="4" fill="#1e293b"/>
<circle cx="209" cy="123" r="4" fill="#1e293b"/>
<circle cx="182" cy="110" r="3" fill="#1e293b"/>
<circle cx="218" cy="110" r="3" fill="#1e293b"/>
<path d="M194 138 Q200 143 206 138" fill="none" stroke="#1e293b" stroke-width="2.5"/>
<polygon points="191,141 196,141 193.5,147" fill="#ffffff"/>
<polygon points="204,141 209,141 206.5,147" fill="#ffffff"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'spider');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 43, 'dragonfly', 'dragonfly', 'とんぼ', 'tonbo', '蜻蜓', 'animal', '#fff7ed', '#ffedd5', '<g stroke-linecap="round" stroke-linejoin="round">
<ellipse cx="200" cy="248" rx="66" ry="7" fill="#0f172a" opacity=".05"/>
<path d="M194 116 C140 86 74 74 44 90 C66 116 132 130 194 124 Z" fill="#e0f2fe" opacity=".85" stroke="#38bdf8" stroke-width="3"/>
<path d="M206 116 C260 86 326 74 356 90 C334 116 268 130 206 124 Z" fill="#e0f2fe" opacity=".85" stroke="#38bdf8" stroke-width="3"/>
<path d="M194 132 C142 124 86 136 62 160 C94 174 150 160 194 142 Z" fill="#e0f2fe" opacity=".85" stroke="#38bdf8" stroke-width="3"/>
<path d="M206 132 C258 124 314 136 338 160 C306 174 250 160 206 142 Z" fill="#e0f2fe" opacity=".85" stroke="#38bdf8" stroke-width="3"/>
<path d="M190 120 L62 92 M190 122 L100 110 M210 120 L338 92 M210 122 L300 110 M190 138 L80 156 M210 138 L320 156" stroke="#7dd3fc" stroke-width="1.8" fill="none"/>
<path d="M194 122 L206 122 L203 236 Q200 244 197 236 Z" fill="#0ea5e9" stroke="#1e293b" stroke-width="3"/>
<path d="M194 140 L206 140 M194 158 L206 158 M195 176 L205 176 M196 194 L204 194 M197 212 L203 212 M197 228 L203 228" stroke="#0369a1" stroke-width="3" fill="none"/>
<path d="M197 240 L194 246 M203 240 L206 246" stroke="#1e293b" stroke-width="2.5" fill="none"/>
<ellipse cx="200" cy="122" rx="15" ry="20" fill="#14b8a6" stroke="#1e293b" stroke-width="3.5"/>
<path d="M190 134 L178 148 M210 134 L222 148" stroke="#1e293b" stroke-width="3" fill="none"/>
<circle cx="200" cy="98" r="12" fill="#14b8a6" stroke="#1e293b" stroke-width="3"/>
<circle cx="188" cy="86" r="14" fill="#6366f1" stroke="#1e293b" stroke-width="3"/>
<circle cx="212" cy="86" r="14" fill="#6366f1" stroke="#1e293b" stroke-width="3"/>
<path d="M178 86 L198 86 M188 76 L188 96 M202 86 L222 86 M212 76 L212 96" stroke="#4338ca" stroke-width="1.2" opacity=".6"/>
<circle cx="184" cy="81" r="3.5" fill="#ffffff"/>
<circle cx="208" cy="81" r="3.5" fill="#ffffff"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'dragonfly');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 44, 'ladybug', 'ladybug', 'てんとうむし', 'tentoumushi', '瓢虫', 'animal', '#fff7ed', '#ffedd5', '<g stroke-linecap="round" stroke-linejoin="round">
<ellipse cx="200" cy="250" rx="84" ry="10" fill="#0f172a" opacity=".08"/>
<path d="M132 140 L112 130 M126 172 L104 172 M134 204 L116 216 M268 140 L288 130 M274 172 L296 172 M266 204 L284 216" stroke="#1e293b" stroke-width="7" fill="none"/>
<path d="M176 78 C164 62 152 58 144 62 M224 78 C236 62 248 58 256 62" fill="none" stroke="#1e293b" stroke-width="3.5"/>
<circle cx="143" cy="62" r="3.5" fill="#1e293b"/>
<circle cx="257" cy="62" r="3.5" fill="#1e293b"/>
<path d="M164 102 C164 72 236 72 236 102 Z" fill="#1e293b" stroke="#1e293b" stroke-width="3.5"/>
<circle cx="182" cy="90" r="7" fill="#ffffff"/>
<circle cx="218" cy="90" r="7" fill="#ffffff"/>
<circle cx="183" cy="91" r="3.8" fill="#1e293b"/>
<circle cx="217" cy="91" r="3.8" fill="#1e293b"/>
<path d="M158 114 C158 90 242 90 242 114 L236 126 L164 126 Z" fill="#1e293b" stroke="#1e293b" stroke-width="3"/>
<path d="M168 106 L186 102 L180 118 Z M232 106 L214 102 L220 118 Z" fill="#f8fafc"/>
<path d="M124 172 C124 120 154 116 200 116 C246 116 276 120 276 172 C276 222 244 238 200 238 C156 238 124 222 124 172 Z" fill="#ef4444" stroke="#1e293b" stroke-width="4"/>
<line x1="200" y1="118" x2="200" y2="236" stroke="#1e293b" stroke-width="3.5"/>
<g fill="#1e293b">
<circle cx="200" cy="134" r="8"/>
<circle cx="162" cy="152" r="11"/>
<circle cx="238" cy="152" r="11"/>
<circle cx="150" cy="190" r="11"/>
<circle cx="250" cy="190" r="11"/>
<circle cx="176" cy="216" r="10"/>
<circle cx="224" cy="216" r="10"/>
</g>
<path d="M138 150 C132 168 134 188 140 202" fill="none" stroke="#fca5a5" stroke-width="5" opacity=".8"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'ladybug');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 45, 'snail', 'snail', 'かたつむり', 'katatsumuri', '蜗牛', 'animal', '#fff7ed', '#ffedd5', '<g stroke-linecap="round" stroke-linejoin="round">
<ellipse cx="200" cy="250" rx="98" ry="10" fill="#0f172a" opacity=".08"/>
<path d="M264 156 C258 128 250 108 238 94 M284 154 C288 126 298 106 310 94" fill="none" stroke="#1e293b" stroke-width="11"/>
<path d="M264 156 C258 128 250 108 238 94 M284 154 C288 126 298 106 310 94" fill="none" stroke="#a3e635" stroke-width="6.5"/>
<path d="M84 226 C96 210 130 206 164 208 C210 210 244 208 268 186 L296 196 C292 220 270 234 230 236 L104 236 C90 236 82 232 84 226 Z" fill="#a3e635" stroke="#1e293b" stroke-width="4"/>
<path d="M100 230 Q110 224 120 230 Q130 236 140 230 Q150 224 160 230 Q170 236 180 230 Q190 224 200 230" fill="none" stroke="#65a30d" stroke-width="2.5"/>
<circle cx="238" cy="90" r="9" fill="#1e293b"/>
<circle cx="311" cy="90" r="9" fill="#1e293b"/>
<circle cx="240.5" cy="87" r="3" fill="#ffffff"/>
<circle cx="313.5" cy="87" r="3" fill="#ffffff"/>
<circle cx="176" cy="142" r="64" fill="#f59e0b" stroke="#1e293b" stroke-width="4"/>
<path d="M176 142 C188 134 198 144 192 156 C182 174 152 170 144 148 C134 118 166 96 196 104 C228 112 240 148 224 176" fill="none" stroke="#b45309" stroke-width="6"/>
<path d="M132 108 C146 94 166 86 184 86" fill="none" stroke="#fde68a" stroke-width="6" opacity=".8"/>
<path d="M246 206 C244 172 256 152 278 152 C300 152 308 176 298 202 Z" fill="#a3e635" stroke="#1e293b" stroke-width="4"/>
<path d="M278 182 Q288 190 297 181" fill="none" stroke="#1e293b" stroke-width="3"/>
<circle cx="292" cy="174" r="6" fill="#fda4af" opacity=".7"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'snail');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 46, 'bat', 'bat', 'こうもり', 'koumori', '蝙蝠', 'animal', '#fff7ed', '#ffedd5', '<g stroke-linecap="round" stroke-linejoin="round">
<ellipse cx="200" cy="248" rx="76" ry="8" fill="#0f172a" opacity=".05"/>
<path d="M184 128 C150 84 104 66 48 72 C64 92 70 110 58 124 C78 128 90 144 84 164 C106 160 122 174 124 194 C146 180 166 176 186 180 Z" fill="#6d28d9" stroke="#1e293b" stroke-width="4"/>
<path d="M216 128 C250 84 296 66 352 72 C336 92 330 110 342 124 C322 128 310 144 316 164 C294 160 278 174 276 194 C254 180 234 176 214 180 Z" fill="#6d28d9" stroke="#1e293b" stroke-width="4"/>
<path d="M184 130 L102 80 M182 142 L80 126 M184 156 L108 162 M216 130 L298 80 M218 142 L320 126 M216 156 L292 162" stroke="#4c1d95" stroke-width="2.5" fill="none"/>
<polygon points="180,96 174,58 196,82" fill="#7c3aed" stroke="#1e293b" stroke-width="3.5"/>
<polygon points="220,96 226,58 204,82" fill="#7c3aed" stroke="#1e293b" stroke-width="3.5"/>
<polygon points="181,86 178,68 190,82" fill="#f9a8d4"/>
<polygon points="219,86 222,68 210,82" fill="#f9a8d4"/>
<ellipse cx="200" cy="156" rx="24" ry="32" fill="#5b21b6" stroke="#1e293b" stroke-width="4"/>
<path d="M190 186 L188 198 L182 200 M210 186 L212 198 L218 200" fill="none" stroke="#1e293b" stroke-width="4"/>
<circle cx="200" cy="116" r="28" fill="#7c3aed" stroke="#1e293b" stroke-width="4"/>
<circle cx="190" cy="112" r="7.5" fill="#ffffff" stroke="#1e293b" stroke-width="2.5"/>
<circle cx="210" cy="112" r="7.5" fill="#ffffff" stroke="#1e293b" stroke-width="2.5"/>
<circle cx="191" cy="113" r="4" fill="#1e293b"/>
<circle cx="209" cy="113" r="4" fill="#1e293b"/>
<path d="M192 128 Q200 134 208 128" fill="none" stroke="#1e293b" stroke-width="2.5"/>
<polygon points="193,131 197,131 195,137" fill="#ffffff"/>
<polygon points="203,131 207,131 205,137" fill="#ffffff"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'bat');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 47, 'hedgehog', 'hedgehog', 'ハリネズミ', 'harinezumi', '刺猬', 'animal', '#fff7ed', '#ffedd5', '<g stroke-linecap="round" stroke-linejoin="round">
<ellipse cx="200" cy="250" rx="96" ry="10" fill="#0f172a" opacity=".08"/>
<path d="M106 206 L92 186 L114 184 L98 158 L124 162 L114 134 L142 144 L140 114 L166 130 L176 102 L196 124 L214 100 L226 126 L250 110 L254 140 L282 130 L278 160 L306 160 L294 186 L314 196 L296 218 C280 238 130 240 106 206 Z" fill="#78350f" stroke="#1e293b" stroke-width="4"/>
<path d="M150 140 L162 156 M182 130 L188 150 M216 128 L214 150 M246 136 L236 154 M272 156 L254 168 M282 184 L260 190" stroke="#b45309" stroke-width="4" fill="none"/>
<circle cx="242" cy="102" r="16" fill="#ef4444" stroke="#1e293b" stroke-width="3"/>
<path d="M242 88 L246 78" stroke="#78350f" stroke-width="3.5" fill="none"/>
<ellipse cx="252" cy="80" rx="8" ry="4" transform="rotate(-25 252 80)" fill="#22c55e" stroke="#15803d" stroke-width="2"/>
<path d="M104 206 C96 190 108 168 132 156 C152 146 176 152 192 170 C208 188 218 214 206 228 C180 240 124 234 104 206 Z" fill="#fde68a" stroke="#1e293b" stroke-width="4"/>
<ellipse cx="158" cy="234" rx="14" ry="7" fill="#fde68a" stroke="#1e293b" stroke-width="3.5"/>
<ellipse cx="224" cy="234" rx="14" ry="7" fill="#fde68a" stroke="#1e293b" stroke-width="3.5"/>
<circle cx="172" cy="156" r="11" fill="#fbbf24" stroke="#1e293b" stroke-width="3"/>
<circle cx="140" cy="178" r="6.5" fill="#1e293b"/>
<circle cx="142" cy="175.5" r="2.2" fill="#ffffff"/>
<circle cx="98" cy="200" r="8" fill="#1e293b"/>
<circle cx="100.5" cy="197.5" r="2.4" fill="#ffffff"/>
<path d="M112 210 Q122 216 132 210" fill="none" stroke="#1e293b" stroke-width="3"/>
<circle cx="128" cy="196" r="7" fill="#fda4af" opacity=".7"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'hedgehog');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 48, 'koala', 'koala', 'コアラ', 'koara', '考拉', 'animal', '#fff7ed', '#ffedd5', '<g stroke-linecap="round" stroke-linejoin="round">
<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<path d="M234 28 L266 28 L258 250 L226 250 Z" fill="#a16207" stroke="#78350f" stroke-width="4"/>
<path d="M242 44 L240 110 M254 130 L252 220" stroke="#78350f" stroke-width="2.5" fill="none" opacity=".6"/>
<path d="M256 78 Q288 62 316 66" stroke="#78350f" stroke-width="7" fill="none"/>
<ellipse cx="290" cy="52" rx="20" ry="8" transform="rotate(-35 290 52)" fill="#22c55e" stroke="#15803d" stroke-width="2.5"/>
<ellipse cx="312" cy="70" rx="18" ry="7" transform="rotate(-15 312 70)" fill="#4ade80" stroke="#15803d" stroke-width="2.5"/>
<ellipse cx="280" cy="74" rx="16" ry="6.5" transform="rotate(20 280 74)" fill="#16a34a" stroke="#15803d" stroke-width="2.5"/>
<ellipse cx="192" cy="186" rx="52" ry="54" fill="#94a3b8" stroke="#1e293b" stroke-width="4"/>
<ellipse cx="188" cy="192" rx="32" ry="38" fill="#cbd5e1"/>
<path d="M214 148 C240 140 256 148 258 162 C246 170 226 168 208 162 Z" fill="#94a3b8" stroke="#1e293b" stroke-width="3.5"/>
<path d="M212 188 C238 182 254 190 256 204 C244 212 224 208 206 202 Z" fill="#94a3b8" stroke="#1e293b" stroke-width="3.5"/>
<ellipse cx="234" cy="228" rx="20" ry="12" fill="#94a3b8" stroke="#1e293b" stroke-width="3.5"/>
<ellipse cx="194" cy="236" rx="18" ry="9" fill="#94a3b8" stroke="#1e293b" stroke-width="3.5"/>
<circle cx="138" cy="90" r="28" fill="#94a3b8" stroke="#1e293b" stroke-width="4"/>
<circle cx="226" cy="84" r="28" fill="#94a3b8" stroke="#1e293b" stroke-width="4"/>
<circle cx="138" cy="90" r="16" fill="#f9a8d4"/>
<circle cx="226" cy="84" r="16" fill="#f9a8d4"/>
<path d="M118 76 L126 84 M120 102 L128 96 M244 70 L236 78 M246 96 L238 90" stroke="#f8fafc" stroke-width="3" fill="none"/>
<path d="M140 112 C136 80 162 70 182 74 C208 70 230 84 226 116 C238 130 226 154 204 158 L160 158 C140 152 130 128 140 112 Z" fill="#cbd5e1" stroke="#1e293b" stroke-width="4"/>
<circle cx="160" cy="106" r="6" fill="#1e293b"/>
<circle cx="204" cy="106" r="6" fill="#1e293b"/>
<circle cx="162" cy="104" r="2" fill="#ffffff"/>
<circle cx="206" cy="104" r="2" fill="#ffffff"/>
<ellipse cx="182" cy="124" rx="15" ry="20" fill="#1e293b"/>
<ellipse cx="178" cy="116" rx="5" ry="7" fill="#64748b" opacity=".7"/>
<path d="M176 146 Q182 152 188 146" fill="none" stroke="#1e293b" stroke-width="3"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'koala');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 49, 'camel', 'camel', 'らくだ', 'rakuda', '骆驼', 'animal', '#fff7ed', '#ffedd5', '<g stroke-linecap="round" stroke-linejoin="round">
<ellipse cx="200" cy="250" rx="100" ry="10" fill="#0f172a" opacity=".08"/>
<path d="M250 196 L254 236 L268 236 L266 194 Z M268 194 L276 234 L288 232 L280 190 Z M156 196 L150 236 L164 236 L170 196 Z M174 198 L174 238 L188 238 L188 198 Z" fill="#d97706" stroke="#1e293b" stroke-width="3.5"/>
<path d="M148 234 L166 234 L164 242 L146 242 Z M172 236 L190 236 L188 244 L170 244 Z M252 234 L270 234 L268 242 L250 242 Z M274 230 L290 230 L290 238 L274 238 Z" fill="#78350f"/>
<path d="M280 168 C296 184 298 206 290 220" fill="none" stroke="#1e293b" stroke-width="9"/>
<path d="M280 168 C296 184 298 206 290 220" fill="none" stroke="#f59e0b" stroke-width="5"/>
<path d="M286 216 L296 226 L284 226 Z" fill="#78350f" stroke="#1e293b" stroke-width="2.5"/>
<path d="M132 176 C138 152 148 142 156 140 C158 112 174 100 188 108 C198 114 202 124 204 132 C210 122 216 110 230 108 C246 104 258 118 262 140 C278 146 286 162 282 182 C278 202 254 208 208 208 C162 208 126 198 132 176 Z" fill="#f59e0b" stroke="#1e293b" stroke-width="4"/>
<path d="M164 126 L170 134 L176 124 M226 124 L232 132 L238 122" stroke="#d97706" stroke-width="3.5" fill="none"/>
<path d="M126 186 C118 150 112 120 104 94 L134 88 C140 118 152 148 166 174 Z" fill="#f59e0b" stroke="#1e293b" stroke-width="4"/>
<path d="M132 96 L142 108 L134 116 L146 128 L138 136 L152 150" fill="none" stroke="#d97706" stroke-width="4"/>
<path d="M112 58 C96 54 78 66 72 80 C68 92 80 98 96 96 L124 94 C134 88 132 66 112 58 Z" fill="#fbbf24" stroke="#1e293b" stroke-width="4"/>
<ellipse cx="126" cy="58" rx="11" ry="5.5" transform="rotate(-25 126 58)" fill="#f59e0b" stroke="#1e293b" stroke-width="3"/>
<circle cx="108" cy="74" r="5.5" fill="#1e293b"/>
<circle cx="109.8" cy="72" r="1.8" fill="#ffffff"/>
<circle cx="82" cy="80" r="2" fill="#78350f"/>
<path d="M76 90 L90 90" stroke="#78350f" stroke-width="2.5" fill="none"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'camel');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 50, 'rooster', 'rooster', 'おんどり', 'ondori', '公鸡', 'animal', '#fff7ed', '#ffedd5', '<g stroke-linecap="round" stroke-linejoin="round">
<ellipse cx="200" cy="252" rx="94" ry="10" fill="#0f172a" opacity=".08"/>
<path d="M224 150 C236 96 264 66 290 60 C274 84 260 118 254 158 Z" fill="#0f766e" stroke="#1e293b" stroke-width="3.5"/>
<path d="M226 162 C250 100 292 72 322 84 C296 100 278 130 266 170 Z" fill="#15803d" stroke="#1e293b" stroke-width="3.5"/>
<path d="M232 172 C272 122 310 112 330 128 C300 134 278 156 260 184 Z" fill="#1d4ed8" stroke="#1e293b" stroke-width="3.5"/>
<path d="M236 180 C268 152 298 152 314 168 C288 168 268 182 250 194 Z" fill="#7e22ce" stroke="#1e293b" stroke-width="3.5"/>
<path d="M182 210 L178 238 M210 212 L214 238" stroke="#1e293b" stroke-width="9" fill="none"/>
<path d="M182 210 L178 238 M210 212 L214 238" stroke="#f59e0b" stroke-width="5" fill="none"/>
<path d="M178 238 L162 244 M178 238 L178 246 M178 238 L192 244 M214 238 L200 244 M214 238 L216 246 M214 238 L230 244" stroke="#1e293b" stroke-width="4" fill="none"/>
<path d="M134 146 C134 110 186 106 224 134 C254 156 254 196 222 214 C186 232 140 206 134 170 Z" fill="#f59e0b" stroke="#1e293b" stroke-width="4"/>
<path d="M182 150 C214 146 230 168 216 192 C194 200 174 178 182 150 Z" fill="#ea580c" stroke="#1e293b" stroke-width="3.5"/>
<path d="M190 162 L214 174 M188 174 L208 186" stroke="#9a3412" stroke-width="3" fill="none"/>
<path d="M132 112 L146 122 L134 130 L148 140 L136 148" fill="#fbbf24" stroke="#1e293b" stroke-width="3"/>
<circle cx="138" cy="94" r="28" fill="#fbbf24" stroke="#1e293b" stroke-width="4"/>
<path d="M120 72 C110 58 116 44 128 48 C130 34 146 32 152 44 C162 34 176 42 172 56 C182 56 182 70 170 76 Z" fill="#ef4444" stroke="#1e293b" stroke-width="3.5"/>
<polygon points="114,94 88,102 114,110" fill="#facc15" stroke="#1e293b" stroke-width="3"/>
<path d="M116 110 C108 126 118 136 128 126 C134 134 144 124 136 110 Z" fill="#ef4444" stroke="#1e293b" stroke-width="3"/>
<circle cx="136" cy="90" r="6" fill="#1e293b"/>
<circle cx="138" cy="87.5" r="2" fill="#ffffff"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'rooster');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 51, 'apple', 'apple', 'りんご', 'ringo', '苹果', 'food', '#fef2f2', '#fee2e2', '<g stroke-linecap="round" stroke-linejoin="round"><ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/><path d="M200 96 C201 80 208 65 220 54" fill="none" stroke="#78350f" stroke-width="7"/><path d="M205 78 C212 58 236 52 252 60 C242 78 220 85 205 78 Z" fill="#22c55e" stroke="#15803d" stroke-width="3"/><path d="M200 96 C184 76 136 80 122 118 C108 158 128 218 166 231 C184 237 192 228 200 228 C208 228 216 237 234 231 C272 218 292 158 278 118 C264 80 216 76 200 96 Z" fill="#ef4444" stroke="#991b1b" stroke-width="3.5"/><path d="M140 122 C130 142 132 166 140 184" fill="none" stroke="#fca5a5" stroke-width="8" opacity=".8"/><path d="M165 228 C185 234 215 234 235 228" fill="none" stroke="#dc2626" stroke-width="4" opacity=".6"/></g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'apple');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 52, 'banana', 'banana', 'バナナ', 'banana', '香蕉', 'food', '#fef2f2', '#fee2e2', '<g stroke-linecap="round" stroke-linejoin="round"><ellipse cx="200" cy="252" rx="95" ry="10" fill="#0f172a" opacity=".08"/><path d="M112 84 C102 158 158 226 246 236 C278 239 302 226 308 206 C300 199 289 200 278 205 C202 216 138 154 130 82 C125 76 116 77 112 84 Z" fill="#facc15" stroke="#a16207" stroke-width="3.5"/><path d="M124 92 C122 152 172 212 276 210" fill="none" stroke="#eab308" stroke-width="4"/><path d="M136 110 C144 158 188 200 250 212" fill="none" stroke="#fef08a" stroke-width="5" opacity=".8"/><path d="M111 85 C108 76 112 66 120 62 L132 78 Z" fill="#78350f" stroke="#451a03" stroke-width="2.5"/><path d="M296 200 C306 198 312 204 310 212 L304 220 L294 210 Z" fill="#78350f"/></g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'banana');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 53, 'orange', 'orange', 'オレンジ', 'orenji', '橙子', 'food', '#fef2f2', '#fee2e2', '<g stroke-linecap="round" stroke-linejoin="round"><ellipse cx="200" cy="252" rx="95" ry="10" fill="#0f172a" opacity=".08"/><path d="M178 90 L180 72" stroke="#78350f" stroke-width="6" fill="none"/><path d="M180 76 C190 58 214 56 228 64 C216 80 194 84 180 76 Z" fill="#22c55e" stroke="#15803d" stroke-width="3"/><circle cx="178" cy="160" r="74" fill="#f97316" stroke="#c2410c" stroke-width="3.5"/><g fill="#ea580c" opacity=".45"><circle cx="150" cy="135" r="2.5"/><circle cx="172" cy="150" r="2"/><circle cx="195" cy="130" r="2.5"/><circle cx="155" cy="180" r="2"/><circle cx="140" cy="160" r="2"/><circle cx="185" cy="190" r="2.5"/><circle cx="165" cy="205" r="2"/><circle cx="205" cy="170" r="2"/></g><path d="M128 138 C134 118 152 104 170 100" fill="none" stroke="#fdba74" stroke-width="7" opacity=".8"/><path d="M203 175 A52 52 0 0 0 307 175 Z" fill="#f97316" stroke="#c2410c" stroke-width="3.5"/><path d="M210 175 A45 45 0 0 0 300 175 Z" fill="#fff7ed"/><path d="M216 175 A39 39 0 0 0 294 175 Z" fill="#fdba74"/><path d="M255 175 L228 206 M255 175 L255 214 M255 175 L282 206" stroke="#fff7ed" stroke-width="3" fill="none"/></g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'orange');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 54, 'grape', 'grape', 'ぶどう', 'budou', '葡萄', 'food', '#fef2f2', '#fee2e2', '<g stroke-linecap="round" stroke-linejoin="round"><ellipse cx="200" cy="252" rx="85" ry="10" fill="#0f172a" opacity=".08"/><path d="M200 92 C202 74 212 58 228 48" fill="none" stroke="#78350f" stroke-width="6"/><path d="M198 86 C180 88 162 80 152 64 C136 66 122 54 124 38 C142 32 156 38 164 46 C172 34 188 32 198 42 C204 56 202 72 198 86 Z" fill="#22c55e" stroke="#15803d" stroke-width="3"/><path d="M196 82 L140 48" stroke="#15803d" stroke-width="2.5" fill="none"/><g stroke="#6b21a8" stroke-width="2.5"><circle cx="172" cy="102" r="17.5" fill="#9333ea"/><circle cx="200" cy="102" r="17.5" fill="#a855f7"/><circle cx="228" cy="102" r="17.5" fill="#9333ea"/><circle cx="156" cy="130" r="17.5" fill="#a855f7"/><circle cx="186" cy="130" r="17.5" fill="#9333ea"/><circle cx="216" cy="130" r="17.5" fill="#a855f7"/><circle cx="246" cy="130" r="17.5" fill="#9333ea"/><circle cx="170" cy="158" r="17.5" fill="#9333ea"/><circle cx="200" cy="158" r="17.5" fill="#a855f7"/><circle cx="230" cy="158" r="17.5" fill="#9333ea"/><circle cx="186" cy="186" r="17.5" fill="#a855f7"/><circle cx="216" cy="186" r="17.5" fill="#9333ea"/><circle cx="200" cy="212" r="17.5" fill="#a855f7"/></g><g fill="#ffffff" opacity=".45"><ellipse cx="166" cy="96" rx="4.5" ry="3" transform="rotate(-30 166 96)"/><ellipse cx="194" cy="96" rx="4.5" ry="3" transform="rotate(-30 194 96)"/><ellipse cx="150" cy="124" rx="4.5" ry="3" transform="rotate(-30 150 124)"/><ellipse cx="180" cy="124" rx="4.5" ry="3" transform="rotate(-30 180 124)"/><ellipse cx="210" cy="124" rx="4.5" ry="3" transform="rotate(-30 210 124)"/><ellipse cx="164" cy="152" rx="4.5" ry="3" transform="rotate(-30 164 152)"/><ellipse cx="194" cy="152" rx="4.5" ry="3" transform="rotate(-30 194 152)"/><ellipse cx="180" cy="180" rx="4.5" ry="3" transform="rotate(-30 180 180)"/><ellipse cx="194" cy="206" rx="4.5" ry="3" transform="rotate(-30 194 206)"/></g></g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'grape');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 55, 'strawberry', 'strawberry', 'いちご', 'ichigo', '草莓', 'food', '#fef2f2', '#fee2e2', '<g stroke-linecap="round" stroke-linejoin="round"><ellipse cx="200" cy="252" rx="80" ry="10" fill="#0f172a" opacity=".08"/><path d="M200 86 C200 70 206 58 216 48" fill="none" stroke="#15803d" stroke-width="6"/><path d="M200 236 C172 236 114 178 114 122 C114 88 156 82 200 94 C244 82 286 88 286 122 C286 178 228 236 200 236 Z" fill="#ef4444" stroke="#991b1b" stroke-width="3.5"/><g fill="#fde047" stroke="#ca8a04" stroke-width="1"><ellipse cx="155" cy="130" rx="3" ry="5" transform="rotate(20 155 130)"/><ellipse cx="185" cy="132" rx="3" ry="5" transform="rotate(5 185 132)"/><ellipse cx="215" cy="132" rx="3" ry="5" transform="rotate(-5 215 132)"/><ellipse cx="245" cy="130" rx="3" ry="5" transform="rotate(-20 245 130)"/><ellipse cx="140" cy="155" rx="3" ry="5" transform="rotate(30 140 155)"/><ellipse cx="170" cy="158" rx="3" ry="5" transform="rotate(15 170 158)"/><ellipse cx="200" cy="160" rx="3" ry="5"/><ellipse cx="230" cy="158" rx="3" ry="5" transform="rotate(-15 230 158)"/><ellipse cx="260" cy="155" rx="3" ry="5" transform="rotate(-30 260 155)"/><ellipse cx="158" cy="185" rx="3" ry="5" transform="rotate(25 158 185)"/><ellipse cx="185" cy="190" rx="3" ry="5" transform="rotate(10 185 190)"/><ellipse cx="215" cy="190" rx="3" ry="5" transform="rotate(-10 215 190)"/><ellipse cx="242" cy="185" rx="3" ry="5" transform="rotate(-25 242 185)"/><ellipse cx="178" cy="210" rx="3" ry="5" transform="rotate(15 178 210)"/><ellipse cx="200" cy="214" rx="3" ry="5"/><ellipse cx="222" cy="210" rx="3" ry="5" transform="rotate(-15 222 210)"/></g><path d="M200 108 C185 104 165 108 142 118 C148 102 158 92 172 88 L150 78 C172 74 188 82 200 92 C212 82 228 74 250 78 L228 88 C242 92 252 102 258 118 C235 108 215 104 200 108 Z" fill="#22c55e" stroke="#15803d" stroke-width="3"/><path d="M132 124 C130 140 136 156 144 168" fill="none" stroke="#fca5a5" stroke-width="6" opacity=".8"/></g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'strawberry');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 56, 'watermelon', 'watermelon', 'すいか', 'suika', '西瓜', 'food', '#fef2f2', '#fee2e2', '<g stroke-linecap="round" stroke-linejoin="round"><ellipse cx="200" cy="252" rx="100" ry="10" fill="#0f172a" opacity=".08"/><path d="M200 52 L306 200 Q200 266 94 200 Z" fill="#16a34a" stroke="#14532d" stroke-width="3.5"/><path d="M200 70 L290 196 Q200 248 110 196 Z" fill="#f0fdf4"/><path d="M200 86 L276 193 Q200 234 124 193 Z" fill="#f43f5e"/><path d="M134 207 L138 214 M166 220 L167 228 M200 224 L200 232 M234 220 L233 228 M266 207 L262 214" stroke="#14532d" stroke-width="4" fill="none"/><g fill="#1e293b"><ellipse cx="185" cy="140" rx="3.5" ry="5.5" transform="rotate(-10 185 140)"/><ellipse cx="215" cy="140" rx="3.5" ry="5.5" transform="rotate(10 215 140)"/><ellipse cx="162" cy="172" rx="3.5" ry="5.5" transform="rotate(-25 162 172)"/><ellipse cx="200" cy="175" rx="3.5" ry="5.5"/><ellipse cx="238" cy="172" rx="3.5" ry="5.5" transform="rotate(25 238 172)"/><ellipse cx="182" cy="202" rx="3.5" ry="5.5" transform="rotate(-10 182 202)"/><ellipse cx="218" cy="202" rx="3.5" ry="5.5" transform="rotate(10 218 202)"/></g></g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'watermelon');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 57, 'peach', 'peach', 'もも', 'momo', '桃子', 'food', '#fef2f2', '#fee2e2', '<g stroke-linecap="round" stroke-linejoin="round"><ellipse cx="200" cy="252" rx="85" ry="10" fill="#0f172a" opacity=".08"/><path d="M200 92 C202 76 208 62 218 52" fill="none" stroke="#78350f" stroke-width="6"/><path d="M206 80 C218 58 246 56 262 66 C248 84 224 90 206 80 Z" fill="#22c55e" stroke="#15803d" stroke-width="3"/><path d="M200 92 C182 72 126 82 118 132 C110 180 154 228 200 234 C246 228 290 180 282 132 C274 82 218 72 200 92 Z" fill="#fdba74" stroke="#ea580c" stroke-width="3.5"/><ellipse cx="242" cy="162" rx="34" ry="42" fill="#fb7185" opacity=".55" transform="rotate(-15 242 162)"/><path d="M200 94 C186 132 190 186 200 232" fill="none" stroke="#ea580c" stroke-width="3"/><path d="M138 122 C130 142 134 164 144 180" fill="none" stroke="#ffedd5" stroke-width="7" opacity=".8"/></g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'peach');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 58, 'pear', 'pear', 'なし', 'nashi', '梨', 'food', '#fef2f2', '#fee2e2', '<g stroke-linecap="round" stroke-linejoin="round"><ellipse cx="200" cy="252" rx="85" ry="10" fill="#0f172a" opacity=".08"/><path d="M200 80 C200 64 206 52 214 42" fill="none" stroke="#78350f" stroke-width="7"/><path d="M204 72 C214 54 236 50 250 58 C240 74 220 80 204 72 Z" fill="#22c55e" stroke="#15803d" stroke-width="3"/><path d="M200 78 C182 78 178 106 164 124 C144 150 124 168 124 192 C124 222 158 236 200 236 C242 236 276 222 276 192 C276 168 256 150 236 124 C222 106 218 78 200 78 Z" fill="#a3e635" stroke="#4d7c0f" stroke-width="3.5"/><path d="M250 148 C266 168 272 190 264 208" fill="none" stroke="#84cc16" stroke-width="10" opacity=".6"/><g fill="#65a30d" opacity=".5"><circle cx="175" cy="170" r="2"/><circle cx="210" cy="160" r="2"/><circle cx="195" cy="195" r="2"/><circle cx="230" cy="185" r="2"/><circle cx="160" cy="200" r="2"/><circle cx="220" cy="212" r="2"/><circle cx="185" cy="218" r="2"/></g><path d="M148 176 C140 190 142 206 152 216" fill="none" stroke="#ecfccb" stroke-width="7" opacity=".9"/></g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'pear');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 59, 'lemon', 'lemon', 'レモン', 'remon', '柠檬', 'food', '#fef2f2', '#fee2e2', '<g stroke-linecap="round" stroke-linejoin="round"><ellipse cx="200" cy="252" rx="95" ry="10" fill="#0f172a" opacity=".08"/><path d="M92 178 C84 168 92 158 102 154 C112 114 156 80 206 72 C212 62 224 60 230 68 C234 74 230 82 226 86 C232 122 198 164 148 184 C136 190 118 194 108 192 C100 198 88 190 92 178 Z" fill="#facc15" stroke="#a16207" stroke-width="3.5"/><path d="M122 140 C138 112 168 92 196 86" fill="none" stroke="#fef08a" stroke-width="7" opacity=".9"/><g transform="rotate(-20 250 180)"><circle cx="250" cy="180" r="52" fill="#facc15" stroke="#a16207" stroke-width="3.5"/><circle cx="250" cy="180" r="44" fill="#fefce8"/><circle cx="250" cy="180" r="38" fill="#fef08a"/><path d="M250 180 L288 180 M250 180 L277 207 M250 180 L250 218 M250 180 L223 207 M250 180 L212 180 M250 180 L223 153 M250 180 L250 142 M250 180 L277 153" stroke="#fefce8" stroke-width="3.5" fill="none"/></g></g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'lemon');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 60, 'pineapple', 'pineapple', 'パイナップル', 'painappuru', '菠萝', 'food', '#fef2f2', '#fee2e2', '<g stroke-linecap="round" stroke-linejoin="round"><ellipse cx="200" cy="252" rx="80" ry="10" fill="#0f172a" opacity=".08"/><path d="M175 120 L140 58 L182 88 L200 34 L218 88 L260 58 L225 120 Z" fill="#15803d" stroke="#14532d" stroke-width="3"/><path d="M160 122 L150 76 L186 98 L200 52 L214 98 L250 76 L240 122 Z" fill="#22c55e" stroke="#15803d" stroke-width="3"/><rect x="126" y="112" width="148" height="124" rx="56" fill="#f59e0b" stroke="#92400e" stroke-width="3.5"/><path d="M140 136 L176 172 M162 122 L232 192 M194 116 L258 180 M136 164 L206 234 M136 192 L174 230 M234 122 L266 154 M260 136 L224 172 M238 122 L168 192 M206 116 L142 180 M264 164 L194 234 M264 192 L226 230 M166 122 L134 154" fill="none" stroke="#b45309" stroke-width="2.5" opacity=".8"/><path d="M144 148 C138 168 140 188 148 204" fill="none" stroke="#fcd34d" stroke-width="6" opacity=".8"/></g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'pineapple');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 61, 'cherry', 'cherry', 'さくらんぼ', 'sakuranbo', '樱桃', 'food', '#fef2f2', '#fee2e2', '<g stroke-linecap="round" stroke-linejoin="round"><ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/><path d="M160 168 C162 118 190 76 230 50" fill="none" stroke="#15803d" stroke-width="4.5"/><path d="M240 176 C244 126 240 82 230 50" fill="none" stroke="#15803d" stroke-width="4.5"/><path d="M228 54 C238 34 264 30 282 38 C268 58 244 64 228 54 Z" fill="#22c55e" stroke="#15803d" stroke-width="3"/><circle cx="240" cy="208" r="36" fill="#e11d48" stroke="#881337" stroke-width="3.5"/><circle cx="160" cy="200" r="36" fill="#e11d48" stroke="#881337" stroke-width="3.5"/><ellipse cx="228" cy="194" rx="9" ry="6" transform="rotate(-35 228 194)" fill="#fda4af" opacity=".9"/><ellipse cx="148" cy="188" rx="9" ry="6" transform="rotate(-35 148 188)" fill="#fda4af" opacity=".9"/></g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'cherry');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 62, 'mango', 'mango', 'マンゴー', 'mangoo', '芒果', 'food', '#fef2f2', '#fee2e2', '<g stroke-linecap="round" stroke-linejoin="round"><ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/><path d="M214 88 C218 74 226 62 238 54" fill="none" stroke="#78350f" stroke-width="5"/><path d="M220 76 C234 58 258 58 272 68 C258 82 236 86 220 76 Z" fill="#22c55e" stroke="#15803d" stroke-width="3"/><path d="M130 190 C112 148 144 98 204 88 C260 79 296 114 286 156 C276 198 216 236 170 234 C150 233 138 214 130 190 Z" fill="#fbbf24" stroke="#b45309" stroke-width="3.5"/><path d="M204 90 C256 82 292 112 286 150 C268 132 236 116 204 90 Z" fill="#f97316" opacity=".65"/><ellipse cx="248" cy="122" rx="30" ry="22" fill="#fb7185" opacity=".35" transform="rotate(-20 248 122)"/><path d="M146 146 C140 166 144 186 154 202" fill="none" stroke="#fef08a" stroke-width="7" opacity=".8"/></g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'mango');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 63, 'tomato', 'tomato', 'トマト', 'tomato', '番茄', 'food', '#fef2f2', '#fee2e2', '<g stroke-linecap="round" stroke-linejoin="round"><ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/><path d="M200 92 C140 82 104 118 106 166 C108 212 150 236 200 236 C250 236 292 212 294 166 C296 118 260 82 200 92 Z" fill="#ef4444" stroke="#991b1b" stroke-width="3.5"/><path d="M200 88 C200 72 204 58 212 46" fill="none" stroke="#15803d" stroke-width="7"/><path d="M200 98 L168 78 L174 100 L136 102 L166 114 L152 134 L188 116 L200 138 L212 116 L248 134 L234 114 L264 102 L226 100 L232 78 Z" fill="#22c55e" stroke="#15803d" stroke-width="3"/><path d="M130 146 C128 166 136 186 150 198" fill="none" stroke="#fca5a5" stroke-width="7" opacity=".8"/></g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'tomato');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 64, 'potato', 'potato', 'じゃがいも', 'jagaimo', '土豆', 'food', '#fef2f2', '#fee2e2', '<g stroke-linecap="round" stroke-linejoin="round"><ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/><path d="M110 168 C96 138 118 104 152 100 C182 96 202 118 198 148 C194 178 126 196 110 168 Z" fill="#c68b59" stroke="#78350f" stroke-width="3.5"/><path d="M168 148 C196 112 262 118 290 154 C318 190 296 228 252 236 C208 244 152 224 142 192 C136 174 148 160 168 148 Z" fill="#d6a06c" stroke="#78350f" stroke-width="3.5"/><g fill="#92400e"><ellipse cx="185" cy="172" rx="5" ry="3" transform="rotate(-20 185 172)"/><ellipse cx="238" cy="158" rx="4.5" ry="3" transform="rotate(15 238 158)"/><ellipse cx="268" cy="192" rx="5" ry="3" transform="rotate(-15 268 192)"/><ellipse cx="212" cy="208" rx="5" ry="3" transform="rotate(10 212 208)"/><ellipse cx="164" cy="196" rx="4" ry="2.5"/><ellipse cx="140" cy="132" rx="4" ry="2.5"/></g><path d="M182 148 C204 134 236 134 258 144" fill="none" stroke="#f3d2a7" stroke-width="6" opacity=".7"/></g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'potato');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 65, 'carrot', 'carrot', 'にんじん', 'ninjin', '胡萝卜', 'food', '#fef2f2', '#fee2e2', '<g stroke-linecap="round" stroke-linejoin="round"><ellipse cx="200" cy="252" rx="85" ry="10" fill="#0f172a" opacity=".08"/><path d="M148 110 C120 90 100 60 104 34 C124 44 142 68 152 96 Z" fill="#16a34a" stroke="#14532d" stroke-width="3"/><path d="M152 106 C146 74 156 44 176 28 C186 52 178 82 162 108 Z" fill="#22c55e" stroke="#15803d" stroke-width="3"/><path d="M158 110 C172 82 198 64 224 64 C216 88 190 106 164 116 Z" fill="#16a34a" stroke="#14532d" stroke-width="3"/><path d="M142 102 C126 104 120 118 128 134 C150 178 208 224 262 240 C270 242 274 236 270 228 C248 174 204 118 172 104 C162 100 150 100 142 102 Z" fill="#f97316" stroke="#c2410c" stroke-width="3.5"/><path d="M146 138 L162 132 M168 162 L186 154 M192 186 L210 176 M218 208 L234 198 M242 226 L254 218" stroke="#c2410c" stroke-width="3" fill="none"/><path d="M150 120 C168 146 196 176 224 198" fill="none" stroke="#fdba74" stroke-width="5" opacity=".8"/></g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'carrot');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 66, 'onion', 'onion', 'たまねぎ', 'tamanegi', '洋葱', 'food', '#fef2f2', '#fee2e2', '<g stroke-linecap="round" stroke-linejoin="round"><ellipse cx="200" cy="252" rx="85" ry="10" fill="#0f172a" opacity=".08"/><path d="M194 88 C192 70 186 54 176 42 L190 40 C198 52 202 68 204 86 Z" fill="#c084fc" stroke="#7e22ce" stroke-width="3"/><path d="M202 86 C206 68 214 54 226 44 L230 56 C218 64 212 76 210 90 Z" fill="#a855f7" stroke="#7e22ce" stroke-width="3"/><path d="M200 86 C182 110 120 124 120 174 C120 214 156 236 200 236 C244 236 280 214 280 174 C280 124 218 110 200 86 Z" fill="#faf5ff" stroke="#9333ea" stroke-width="3.5"/><path d="M200 92 C180 130 178 190 192 232 M200 92 C220 130 222 190 208 232 M188 98 C152 126 142 178 162 222 M212 98 C248 126 258 178 238 222 M172 108 C134 132 124 170 138 202 M228 108 C266 132 276 170 262 202" fill="none" stroke="#d8b4fe" stroke-width="3"/><path d="M186 234 L182 244 M194 236 L192 246 M202 236 L204 246 M210 234 L216 243" stroke="#a16207" stroke-width="2.5" fill="none"/></g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'onion');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 67, 'cucumber', 'cucumber', 'きゅうり', 'kyuuri', '黄瓜', 'food', '#fef2f2', '#fee2e2', '<g stroke-linecap="round" stroke-linejoin="round"><ellipse cx="200" cy="252" rx="95" ry="10" fill="#0f172a" opacity=".08"/><g transform="rotate(-32 185 140)"><rect x="105" y="112" width="165" height="56" rx="28" fill="#15803d" stroke="#14532d" stroke-width="3.5"/><path d="M130 122 L245 122 M122 140 L252 140 M130 158 L245 158" stroke="#22c55e" stroke-width="4" fill="none" opacity=".8"/><g fill="#4ade80"><circle cx="145" cy="130" r="2"/><circle cx="180" cy="150" r="2"/><circle cx="215" cy="130" r="2"/><circle cx="235" cy="150" r="2"/><circle cx="165" cy="138" r="1.8"/></g></g><circle cx="260" cy="194" r="44" fill="#15803d" stroke="#14532d" stroke-width="3.5"/><circle cx="260" cy="194" r="36" fill="#dcfce7"/><path d="M260 176 L265 189 L278 194 L265 199 L260 212 L255 199 L242 194 L255 189 Z" fill="#bbf7d0" stroke="#86efac" stroke-width="2"/></g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'cucumber');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 68, 'cabbage', 'cabbage', 'キャベツ', 'kyabetsu', '卷心菜', 'food', '#fef2f2', '#fee2e2', '<g stroke-linecap="round" stroke-linejoin="round"><ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/><path d="M200 76 C168 66 138 80 122 104 C98 114 88 146 100 172 C96 202 122 226 152 230 C174 242 226 242 248 230 C278 226 304 202 300 172 C312 146 302 114 278 104 C262 80 232 66 200 76 Z" fill="#4ade80" stroke="#166534" stroke-width="3.5"/><circle cx="200" cy="155" r="62" fill="#bbf7d0" stroke="#16a34a" stroke-width="3"/><path d="M200 95 C170 105 152 130 154 162 C156 192 176 210 200 214 C224 210 244 192 246 162 C248 130 230 105 200 95 Z" fill="#86efac" stroke="#16a34a" stroke-width="3"/><path d="M200 108 C182 118 174 138 176 160 C178 182 188 196 200 200 C212 196 222 182 224 160 C226 138 218 118 200 108 Z" fill="#dcfce7" stroke="#22c55e" stroke-width="2.5"/><path d="M200 112 L200 196 M200 140 L184 130 M200 160 L182 152 M200 180 L186 174 M200 140 L216 130 M200 160 L218 152 M200 180 L214 174" stroke="#4ade80" stroke-width="2.5" fill="none"/></g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'cabbage');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 69, 'pumpkin', 'pumpkin', 'かぼちゃ', 'kabocha', '南瓜', 'food', '#fef2f2', '#fee2e2', '<g stroke-linecap="round" stroke-linejoin="round"><ellipse cx="200" cy="252" rx="105" ry="10" fill="#0f172a" opacity=".08"/><path d="M192 96 C188 74 198 54 220 44 C230 40 236 48 228 56 C214 64 208 78 210 96 Z" fill="#15803d" stroke="#14532d" stroke-width="3.5"/><path d="M200 96 C150 76 94 104 92 162 C90 212 140 236 200 236 C260 236 310 212 308 162 C306 104 250 76 200 96 Z" fill="#f97316" stroke="#9a3412" stroke-width="3.5"/><ellipse cx="200" cy="166" rx="42" ry="69" fill="#fb923c" stroke="#c2410c" stroke-width="3"/><path d="M158 100 C128 130 128 200 158 232 M242 100 C272 130 272 200 242 232" fill="none" stroke="#c2410c" stroke-width="3"/><path d="M182 118 C172 140 172 180 182 204" fill="none" stroke="#fdba74" stroke-width="5" opacity=".7"/></g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'pumpkin');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 70, 'corn', 'corn', 'とうもろこし', 'toumorokoshi', '玉米', 'food', '#fef2f2', '#fee2e2', '<g stroke-linecap="round" stroke-linejoin="round"><ellipse cx="200" cy="252" rx="80" ry="10" fill="#0f172a" opacity=".08"/><path d="M200 120 C170 160 150 200 148 236 C170 226 188 210 200 190 C212 210 230 226 252 236 C250 200 230 160 200 120 Z" fill="#15803d" stroke="#14532d" stroke-width="3"/><g transform="rotate(-8 200 140)"><path d="M200 58 C168 58 156 88 156 130 L156 176 C156 204 244 204 244 176 L244 130 C244 88 232 58 200 58 Z" fill="#facc15" stroke="#a16207" stroke-width="3.5"/><path d="M178 64 L178 198 M200 60 L200 200 M222 64 L222 198" stroke="#eab308" stroke-width="2.5" fill="none"/><path d="M160 84 Q200 92 240 84 M157 106 Q200 114 243 106 M156 128 Q200 136 244 128 M156 150 Q200 158 244 150 M156 172 Q200 180 244 172 M160 192 Q200 198 240 192" stroke="#eab308" stroke-width="2.5" fill="none"/><path d="M170 84 L170 164" stroke="#fef08a" stroke-width="5" fill="none" opacity=".8"/></g><path d="M156 148 C150 186 160 218 184 238 C190 210 192 184 188 162 Z" fill="#22c55e" stroke="#15803d" stroke-width="3"/><path d="M244 148 C250 186 240 218 216 238 C210 210 208 184 212 162 Z" fill="#22c55e" stroke="#15803d" stroke-width="3"/></g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'corn');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 71, 'mushroom', 'mushroom', 'きのこ', 'kinoko', '蘑菇', 'food', '#fef2f2', '#fee2e2', '<g stroke-linecap="round" stroke-linejoin="round"><ellipse cx="200" cy="252" rx="85" ry="10" fill="#0f172a" opacity=".08"/><path d="M164 152 L158 214 C156 234 244 234 242 214 L236 152 Z" fill="#fef3c7" stroke="#b45309" stroke-width="3.5"/><path d="M160 158 L240 158 L236 172 L164 172 Z" fill="#fde68a" stroke="#b45309" stroke-width="2.5"/><path d="M94 144 C94 82 142 54 200 54 C258 54 306 82 306 144 C306 156 294 160 278 160 L122 160 C106 160 94 156 94 144 Z" fill="#ef4444" stroke="#991b1b" stroke-width="3.5"/><g fill="#fffbeb"><circle cx="150" cy="102" r="13"/><circle cx="212" cy="86" r="16"/><circle cx="262" cy="118" r="11"/><circle cx="126" cy="138" r="8"/><circle cx="188" cy="134" r="9"/><circle cx="236" cy="140" r="7"/></g></g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'mushroom');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 72, 'eggplant', 'eggplant', 'なす', 'nasu', '茄子', 'food', '#fef2f2', '#fee2e2', '<g stroke-linecap="round" stroke-linejoin="round"><ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/><path d="M184 94 C190 72 204 56 224 48" fill="none" stroke="#15803d" stroke-width="7"/><path d="M172 102 C150 122 112 152 114 190 C116 224 156 238 202 235 C252 232 286 206 276 170 C266 136 218 114 192 100 Z" fill="#7e22ce" stroke="#4c1d95" stroke-width="3.5"/><path d="M180 98 L148 88 L158 108 L130 118 L162 122 L158 144 L182 124 L200 140 L198 116 L218 108 L196 98 Z" fill="#22c55e" stroke="#15803d" stroke-width="3"/><path d="M144 168 C138 188 146 206 164 216" fill="none" stroke="#c084fc" stroke-width="7" opacity=".8"/></g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'eggplant');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 73, 'broccoli', 'broccoli', 'ブロッコリー', 'burokkorii', '西兰花', 'food', '#fef2f2', '#fee2e2', '<g stroke-linecap="round" stroke-linejoin="round"><ellipse cx="200" cy="252" rx="85" ry="10" fill="#0f172a" opacity=".08"/><path d="M176 236 L172 180 L134 146 L148 132 L182 158 L194 112 L208 114 L204 158 L248 134 L258 148 L210 182 L224 236 Z" fill="#86efac" stroke="#15803d" stroke-width="3.5"/><path d="M192 230 L190 176" stroke="#4ade80" stroke-width="4" fill="none"/><path d="M106 122 C92 108 100 88 118 86 C122 68 148 64 158 78 C176 74 188 92 180 108 C186 124 168 136 152 130 C138 142 116 138 106 122 Z" fill="#16a34a" stroke="#14532d" stroke-width="3.5"/><path d="M222 116 C212 98 226 80 244 82 C254 66 280 72 284 88 C302 92 306 114 292 126 C288 142 264 144 252 134 C236 140 220 132 222 116 Z" fill="#16a34a" stroke="#14532d" stroke-width="3.5"/><path d="M164 88 C152 70 168 52 186 56 C196 40 222 44 228 60 C246 64 248 86 234 96 C226 110 202 108 192 100 C178 106 166 100 164 88 Z" fill="#22c55e" stroke="#14532d" stroke-width="3.5"/><g fill="#4ade80"><circle cx="124" cy="100" r="4"/><circle cx="146" cy="90" r="4"/><circle cx="156" cy="112" r="4"/><circle cx="132" cy="120" r="4"/><circle cx="240" cy="102" r="4"/><circle cx="266" cy="96" r="4"/><circle cx="278" cy="118" r="4"/><circle cx="254" cy="124" r="4"/><circle cx="184" cy="72" r="4"/><circle cx="210" cy="64" r="4"/><circle cx="220" cy="86" r="4"/><circle cx="196" cy="90" r="4"/></g></g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'broccoli');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 74, 'pepper', 'pepper', 'ピーマン', 'piiman', '彩椒', 'food', '#fef2f2', '#fee2e2', '<g stroke-linecap="round" stroke-linejoin="round"><ellipse cx="200" cy="252" rx="85" ry="10" fill="#0f172a" opacity=".08"/><path d="M196 90 C194 72 202 56 218 48 C226 44 230 52 222 58 C212 64 208 76 210 90 Z" fill="#15803d" stroke="#14532d" stroke-width="3.5"/><path d="M200 96 C176 80 142 86 126 108 C110 130 114 176 122 202 C128 222 144 230 162 224 C176 234 224 234 238 224 C256 230 272 222 278 202 C286 176 290 130 274 108 C258 86 224 80 200 96 Z" fill="#facc15" stroke="#a16207" stroke-width="3.5"/><path d="M166 92 C148 126 150 192 162 222 M234 92 C252 126 250 192 238 222" fill="none" stroke="#ca8a04" stroke-width="3"/><path d="M182 96 Q200 106 218 96" fill="none" stroke="#ca8a04" stroke-width="3"/><path d="M136 124 C130 146 132 174 138 194" fill="none" stroke="#fef08a" stroke-width="7" opacity=".9"/></g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'pepper');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 75, 'rice', 'rice', 'ごはん', 'gohan', '米饭', 'food', '#fef2f2', '#fee2e2', '<g stroke-linecap="round" stroke-linejoin="round"><ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/><path d="M120 158 C122 108 156 80 200 80 C244 80 278 108 280 158 Z" fill="#ffffff" stroke="#94a3b8" stroke-width="3.5"/><path d="M158 118 Q164 114 170 118 M192 102 Q198 98 204 102 M226 118 Q232 114 238 118 M144 138 Q150 134 156 138 M180 132 Q186 128 192 132 M214 136 Q220 132 226 136 M244 142 Q250 138 256 142 M170 148 Q176 144 182 148 M204 152 Q210 148 216 152" fill="none" stroke="#cbd5e1" stroke-width="2.5"/><path d="M112 152 L288 152 C288 206 252 234 200 234 C148 234 112 206 112 152 Z" fill="#3b82f6" stroke="#1e40af" stroke-width="3.5"/><path d="M122 176 Q200 190 278 176 L274 190 Q200 204 126 190 Z" fill="#dbeafe" opacity=".9"/><path d="M172 234 L228 234 L224 242 L176 242 Z" fill="#1e40af"/></g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'rice');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 76, 'bread', 'bread', 'パン', 'pan', '面包', 'food', '#fef2f2', '#fee2e2', '<g stroke-linecap="round" stroke-linejoin="round"><ellipse cx="200" cy="252" rx="95" ry="10" fill="#0f172a" opacity=".08"/><path d="M108 148 C108 100 258 100 258 148 L258 218 L108 218 Z" fill="#d97706" stroke="#78350f" stroke-width="3.5"/><path d="M126 122 Q140 114 154 120 M164 114 Q178 108 192 114 M204 114 Q218 110 232 118" fill="none" stroke="#b45309" stroke-width="3"/><g transform="rotate(8 235 175)"><path d="M182 148 C182 108 292 108 292 148 L292 224 L182 224 Z" fill="#d97706" stroke="#78350f" stroke-width="3.5"/><path d="M192 152 C192 120 282 120 282 152 L282 214 L192 214 Z" fill="#fef3c7"/><g fill="#fde68a"><circle cx="212" cy="165" r="3"/><circle cx="245" cy="155" r="2.5"/><circle cx="262" cy="180" r="3"/><circle cx="225" cy="192" r="2.5"/><circle cx="255" cy="202" r="2"/></g></g></g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'bread');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 77, 'egg', 'egg', 'たまご', 'tamago', '鸡蛋', 'food', '#fef2f2', '#fee2e2', '<g stroke-linecap="round" stroke-linejoin="round"><ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/><path d="M152 80 C118 80 96 138 98 180 C100 218 126 236 152 236 C178 236 204 218 206 180 C208 138 186 80 152 80 Z" fill="#e9c49a" stroke="#92400e" stroke-width="3.5"/><path d="M122 140 C116 162 118 186 126 202" fill="none" stroke="#fde68a" stroke-width="7" opacity=".8"/><path d="M196 180 L212 168 L226 178 L242 164 L258 176 L274 164 L286 180 C292 212 272 236 242 236 C214 236 196 214 196 180 Z" fill="#fffbeb" stroke="#b45309" stroke-width="3.5"/><path d="M206 186 C214 178 270 178 278 188 C280 210 266 226 242 226 C220 226 206 210 206 186 Z" fill="#ffffff" opacity=".85"/><circle cx="242" cy="198" r="21" fill="#facc15" stroke="#ca8a04" stroke-width="2.5"/><ellipse cx="235" cy="191" rx="6" ry="4" transform="rotate(-30 235 191)" fill="#fef08a"/></g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'egg');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 78, 'milk', 'milk', 'ぎゅうにゅう', 'gyuunyuu', '牛奶', 'food', '#fef2f2', '#fee2e2', '<g stroke-linecap="round" stroke-linejoin="round"><ellipse cx="200" cy="252" rx="80" ry="10" fill="#0f172a" opacity=".08"/><rect x="132" y="108" width="98" height="126" fill="#ffffff" stroke="#334155" stroke-width="3.5"/><polygon points="230,108 264,88 264,214 230,234" fill="#dbeafe" stroke="#334155" stroke-width="3.5"/><polygon points="132,108 162,68 230,68 230,108" fill="#3b82f6" stroke="#334155" stroke-width="3.5"/><polygon points="230,68 264,52 264,88 230,108" fill="#2563eb" stroke="#334155" stroke-width="3.5"/><polygon points="162,68 196,50 264,50 230,68" fill="#60a5fa" stroke="#334155" stroke-width="3.5"/><rect x="134" y="168" width="94" height="64" fill="#3b82f6"/><path d="M181 180 C172 194 166 202 166 210 C166 220 174 226 181 226 C188 226 196 220 196 210 C196 202 190 194 181 180 Z" fill="#ffffff"/><path d="M148 122 C156 118 166 124 164 134 C162 142 148 142 144 134 Z M198 118 C208 116 216 124 212 134 L196 132 Z" fill="#1e293b"/></g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'milk');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 79, 'water', 'water', 'みず', 'mizu', '水', 'food', '#fef2f2', '#fee2e2', '<g stroke-linecap="round" stroke-linejoin="round"><ellipse cx="200" cy="252" rx="80" ry="10" fill="#0f172a" opacity=".08"/><path d="M141 118 L259 118 L250 226 Q250 232 200 232 Q150 232 150 226 Z" fill="#38bdf8" opacity=".8"/><ellipse cx="200" cy="118" rx="59" ry="9" fill="#7dd3fc"/><path d="M132 72 L268 72 L254 228 C254 238 146 238 146 228 Z" fill="#e0f2fe" opacity=".35" stroke="#0284c7" stroke-width="3.5"/><ellipse cx="200" cy="72" rx="68" ry="9" fill="#f0f9ff" opacity=".5" stroke="#0284c7" stroke-width="3.5"/><path d="M148 92 L156 206" stroke="#ffffff" stroke-width="7" fill="none" opacity=".8"/><path d="M292 140 C284 152 280 158 280 164 C280 172 286 176 292 176 C298 176 304 172 304 164 C304 158 300 152 292 140 Z" fill="#38bdf8" stroke="#0284c7" stroke-width="2.5"/><path d="M108 170 C102 179 99 184 99 189 C99 195 104 199 108 199 C113 199 118 195 118 189 C118 184 114 179 108 170 Z" fill="#38bdf8" stroke="#0284c7" stroke-width="2.5"/></g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'water');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 80, 'tea', 'tea', 'おちゃ', 'ocha', '茶', 'food', '#fef2f2', '#fee2e2', '<g stroke-linecap="round" stroke-linejoin="round"><ellipse cx="200" cy="252" rx="85" ry="10" fill="#0f172a" opacity=".08"/><path d="M176 82 C166 68 186 58 176 42 M212 84 C202 68 222 58 212 40" fill="none" stroke="#94a3b8" stroke-width="4" opacity=".7"/><path d="M132 106 L268 106 L258 222 C258 234 142 234 142 222 Z" fill="#f8fafc" stroke="#334155" stroke-width="3.5"/><ellipse cx="200" cy="106" rx="68" ry="11" fill="#84cc16" stroke="#334155" stroke-width="3.5"/><ellipse cx="200" cy="106" rx="56" ry="7" fill="#a3e635"/><path d="M138 160 L262 160 L260 184 L140 184 Z" fill="#14b8a6" opacity=".85"/><path d="M182 174 C190 162 210 162 218 174 C210 184 190 184 182 174 Z" fill="#ccfbf1"/><path d="M270 226 C282 212 304 214 314 224 C300 236 282 236 270 226 Z" fill="#22c55e" stroke="#15803d" stroke-width="3"/><path d="M268 232 C276 222 290 224 296 232 C286 240 276 240 268 232 Z" fill="#16a34a" stroke="#15803d" stroke-width="2.5"/></g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'tea');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 81, 'coffee', 'coffee', 'コーヒー', 'koohii', '咖啡', 'food', '#fef2f2', '#fee2e2', '<g stroke-linecap="round" stroke-linejoin="round"><ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/><path d="M176 80 C166 66 186 56 176 40 M214 80 C204 66 224 56 214 38" fill="none" stroke="#94a3b8" stroke-width="4" opacity=".7"/><path d="M262 122 C306 122 306 186 258 186" fill="none" stroke="#334155" stroke-width="16"/><path d="M262 122 C306 122 306 186 258 186" fill="none" stroke="#f97316" stroke-width="10"/><path d="M132 104 L268 104 L260 222 C260 234 140 234 140 222 Z" fill="#f97316" stroke="#334155" stroke-width="3.5"/><ellipse cx="200" cy="104" rx="68" ry="15" fill="#fff7ed" stroke="#334155" stroke-width="3.5"/><ellipse cx="200" cy="105" rx="58" ry="11" fill="#451a03"/><path d="M200 111 C192 106 184 102 188 98 C191 95 197 98 200 101 C203 98 209 95 212 98 C216 102 208 106 200 111 Z" fill="#fef3c7"/><path d="M188 105 Q200 110 212 105" fill="none" stroke="#fef3c7" stroke-width="2.5"/><ellipse cx="292" cy="224" rx="12" ry="8" transform="rotate(-25 292 224)" fill="#78350f" stroke="#451a03" stroke-width="2.5"/><path d="M282 228 Q292 224 302 220" stroke="#451a03" stroke-width="2" fill="none"/></g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'coffee');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 82, 'juice', 'juice', 'ジュース', 'juusu', '果汁', 'food', '#fef2f2', '#fee2e2', '<g stroke-linecap="round" stroke-linejoin="round"><ellipse cx="200" cy="252" rx="85" ry="10" fill="#0f172a" opacity=".08"/><path d="M214 168 L242 56 L262 62" fill="none" stroke="#ef4444" stroke-width="9"/><path d="M224 128 L230 130 M230 104 L236 106 M236 80 L242 82" stroke="#ffffff" stroke-width="9" fill="none"/><path d="M148 112 L252 112 L244 228 Q244 232 200 232 Q156 232 156 228 Z" fill="#fb923c"/><ellipse cx="200" cy="112" rx="52" ry="8" fill="#fdba74"/><path d="M140 78 L260 78 L248 228 C248 238 152 238 152 228 Z" fill="#fff7ed" opacity=".3" stroke="#334155" stroke-width="3.5"/><path d="M156 100 L164 208" stroke="#ffffff" stroke-width="6" fill="none" opacity=".7"/><circle cx="262" cy="92" r="28" fill="#f97316" stroke="#c2410c" stroke-width="3"/><circle cx="262" cy="92" r="22" fill="#ffedd5"/><circle cx="262" cy="92" r="18" fill="#fdba74"/><path d="M262 92 L280 92 M262 92 L271 108 M262 92 L253 108 M262 92 L244 92 M262 92 L253 76 M262 92 L271 76" stroke="#ffedd5" stroke-width="2.5" fill="none"/></g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'juice');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 83, 'meat', 'meat', 'にく', 'niku', '肉', 'food', '#fef2f2', '#fee2e2', '<g stroke-linecap="round" stroke-linejoin="round"><ellipse cx="200" cy="252" rx="95" ry="10" fill="#0f172a" opacity=".08"/><path d="M96 158 C96 112 152 84 218 88 C280 92 312 124 304 166 C296 208 240 230 178 224 C122 218 96 194 96 158 Z" fill="#fecaca" stroke="#7f1d1d" stroke-width="3.5"/><path d="M112 156 C112 122 158 100 214 103 C264 106 292 130 286 164 C280 196 234 214 182 209 C136 205 112 186 112 156 Z" fill="#dc2626" stroke="#991b1b" stroke-width="3"/><path d="M158 150 C166 126 212 120 240 136 C266 152 252 182 216 188 C180 194 150 176 158 150 Z" fill="#ef4444" stroke="#fca5a5" stroke-width="3"/><path d="M182 128 L226 134 L222 145 L210 143 L204 176 L191 174 L196 142 L180 140 Z" fill="#fff1f2" stroke="#fca5a5" stroke-width="2.5"/><path d="M124 146 C138 142 146 150 156 148 M238 132 C250 126 262 134 276 130 M176 202 C186 192 200 194 212 188" fill="none" stroke="#fecaca" stroke-width="4"/></g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'meat');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 84, 'sushi', 'sushi', 'すし', 'sushi', '寿司', 'food', '#fef2f2', '#fee2e2', '<g stroke-linecap="round" stroke-linejoin="round"><ellipse cx="200" cy="252" rx="95" ry="10" fill="#0f172a" opacity=".08"/><rect x="92" y="212" width="216" height="16" rx="4" fill="#d6a06c" stroke="#78350f" stroke-width="3"/><rect x="108" y="160" width="108" height="52" rx="24" fill="#ffffff" stroke="#94a3b8" stroke-width="3.5"/><path d="M124 188 Q130 184 136 188 M150 196 Q156 192 162 196 M180 188 Q186 184 192 188" fill="none" stroke="#cbd5e1" stroke-width="2.5"/><path d="M100 152 C100 128 128 116 162 116 C196 116 224 128 224 152 L218 172 C190 160 134 160 106 172 Z" fill="#fb923c" stroke="#c2410c" stroke-width="3.5"/><path d="M122 126 L134 164 M150 118 L160 162 M180 118 L188 162 M206 126 L212 164" stroke="#ffedd5" stroke-width="4" fill="none"/><path d="M232 148 L232 204 C232 220 304 220 304 204 L304 148 Z" fill="#1e293b" stroke="#0f172a" stroke-width="3.5"/><ellipse cx="268" cy="148" rx="36" ry="15" fill="#ffffff" stroke="#0f172a" stroke-width="3.5"/><ellipse cx="268" cy="148" rx="18" ry="8" fill="#1e293b"/><rect x="260" y="142" width="9" height="10" fill="#fb923c"/><rect x="269" y="144" width="8" height="8" fill="#22c55e"/></g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'sushi');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 85, 'ramen', 'ramen', 'ラーメン', 'raamen', '拉面', 'food', '#fef2f2', '#fee2e2', '<g stroke-linecap="round" stroke-linejoin="round"><ellipse cx="200" cy="252" rx="100" ry="10" fill="#0f172a" opacity=".08"/><path d="M182 138 L302 48 M194 146 L312 62" stroke="#78350f" stroke-width="5" fill="none"/><path d="M186 134 C176 148 196 156 184 172 M194 136 C186 150 204 158 194 174 M202 138 C196 150 212 160 204 174" fill="none" stroke="#facc15" stroke-width="4"/><rect x="108" y="108" width="34" height="38" rx="2" transform="rotate(-12 125 127)" fill="#1e293b" stroke="#0f172a" stroke-width="2.5"/><path d="M92 148 L308 148 C304 206 262 234 200 234 C138 234 96 206 92 148 Z" fill="#ef4444" stroke="#7f1d1d" stroke-width="3.5"/><path d="M96 166 L304 166 L300 180 L100 180 Z" fill="#ffffff"/><path d="M168 234 L232 234 L228 242 L172 242 Z" fill="#7f1d1d"/><ellipse cx="200" cy="148" rx="108" ry="18" fill="#f59e0b" stroke="#7f1d1d" stroke-width="3.5"/><ellipse cx="200" cy="148" rx="96" ry="13" fill="#fbbf24"/><path d="M132 146 Q150 136 168 146 T204 146 T240 146" fill="none" stroke="#fde047" stroke-width="4"/><ellipse cx="158" cy="144" rx="28" ry="13" fill="#f3c6a5" stroke="#9a3412" stroke-width="3"/><ellipse cx="158" cy="144" rx="14" ry="6" fill="none" stroke="#d97706" stroke-width="2.5"/><ellipse cx="232" cy="146" rx="24" ry="13" fill="#ffffff" stroke="#d6d3d1" stroke-width="2.5"/><ellipse cx="232" cy="147" rx="12" ry="7" fill="#f59e0b"/><g fill="#22c55e"><circle cx="196" cy="152" r="3"/><circle cx="206" cy="142" r="3"/><circle cx="252" cy="140" r="3"/><circle cx="142" cy="152" r="3"/></g></g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'ramen');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 86, 'dumpling', 'dumpling', 'ぎょうざ', 'gyouza', '饺子', 'food', '#fef2f2', '#fee2e2', '<g stroke-linecap="round" stroke-linejoin="round"><ellipse cx="200" cy="252" rx="95" ry="10" fill="#0f172a" opacity=".08"/><ellipse cx="200" cy="216" rx="112" ry="24" fill="#f8fafc" stroke="#94a3b8" stroke-width="3"/><path d="M178 196 C190 146 248 130 286 160 C298 170 302 186 298 198 Z" fill="#fde68a" stroke="#b45309" stroke-width="3.5"/><path d="M102 198 C112 132 176 104 228 122 C262 134 282 164 284 198 Z" fill="#fef3c7" stroke="#b45309" stroke-width="3.5"/><path d="M102 198 L284 198 C284 206 270 210 254 210 L132 210 C116 210 102 206 102 198 Z" fill="#f59e0b" stroke="#b45309" stroke-width="3"/><path d="M122 166 C134 172 146 172 156 162 C158 176 172 180 186 172 C188 186 204 188 218 178 C222 190 238 192 252 184" fill="none" stroke="#d97706" stroke-width="3"/><path d="M156 162 L150 140 M186 172 L184 146 M218 178 L222 152 M252 184 L262 166 M122 166 L116 150" fill="none" stroke="#d97706" stroke-width="2.5"/></g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'dumpling');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 87, 'curry', 'curry', 'カレー', 'karee', '咖喱', 'food', '#fef2f2', '#fee2e2', '<g stroke-linecap="round" stroke-linejoin="round"><ellipse cx="200" cy="252" rx="105" ry="10" fill="#0f172a" opacity=".08"/><ellipse cx="200" cy="182" rx="114" ry="54" fill="#ffffff" stroke="#94a3b8" stroke-width="3.5"/><ellipse cx="200" cy="182" rx="96" ry="40" fill="#f1f5f9"/><path d="M108 182 C110 134 142 112 176 116 C206 120 216 148 212 184 C190 200 130 202 108 182 Z" fill="#ffffff" stroke="#94a3b8" stroke-width="3"/><path d="M136 148 Q142 144 148 148 M162 134 Q168 130 174 134 M148 172 Q154 168 160 172" fill="none" stroke="#cbd5e1" stroke-width="2.5"/><path d="M196 172 C200 136 240 126 272 140 C302 154 302 190 276 206 C250 222 206 210 196 190 Z" fill="#78350f" stroke="#451a03" stroke-width="3"/><rect x="222" y="146" width="16" height="13" rx="3" fill="#fbbf24" transform="rotate(15 230 152)"/><rect x="254" y="162" width="14" height="12" rx="2" fill="#f97316" transform="rotate(-15 261 168)"/><rect x="224" y="182" width="15" height="12" rx="3" fill="#fbbf24" transform="rotate(-10 231 188)"/><rect x="256" y="188" width="14" height="11" rx="3" fill="#b45309"/><circle cx="246" cy="142" r="4" fill="#22c55e"/><circle cx="270" cy="178" r="4" fill="#22c55e"/></g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'curry');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 88, 'salad', 'salad', 'サラダ', 'sarada', '沙拉', 'food', '#fef2f2', '#fee2e2', '<g stroke-linecap="round" stroke-linejoin="round"><ellipse cx="200" cy="252" rx="95" ry="10" fill="#0f172a" opacity=".08"/><path d="M112 152 C96 132 108 108 130 106 C136 86 164 82 178 96 C192 80 220 84 228 100 C248 88 272 102 272 120 C292 126 296 150 280 162 Z" fill="#4ade80" stroke="#166534" stroke-width="3.5"/><path d="M142 148 C134 126 152 108 174 112 C186 96 212 100 218 116 C238 112 254 130 246 150 Z" fill="#86efac" stroke="#16a34a" stroke-width="3"/><circle cx="156" cy="136" r="20" fill="#ef4444" stroke="#991b1b" stroke-width="3"/><path d="M156 136 L156 118 A18 18 0 0 1 172 144 Z" fill="#fca5a5"/><circle cx="238" cy="132" r="17" fill="#15803d" stroke="#14532d" stroke-width="2.5"/><circle cx="238" cy="132" r="12" fill="#dcfce7"/><path d="M182 118 L196 136 M206 112 L214 132 M170 152 L186 146" stroke="#f97316" stroke-width="4" fill="none"/><ellipse cx="212" cy="144" rx="14" ry="9" fill="none" stroke="#c084fc" stroke-width="3"/><path d="M98 152 L302 152 C298 208 258 234 200 234 C142 234 102 208 98 152 Z" fill="#f8fafc" opacity=".9" stroke="#334155" stroke-width="3.5"/><ellipse cx="200" cy="152" rx="102" ry="10" fill="none" stroke="#334155" stroke-width="3.5"/><path d="M184 196 C192 184 210 184 218 196 C210 206 192 206 184 196 Z" fill="#99f6e4"/></g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'salad');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 89, 'sandwich', 'sandwich', 'サンドイッチ', 'sandoicchi', '三明治', 'food', '#fef2f2', '#fee2e2', '<g stroke-linecap="round" stroke-linejoin="round"><ellipse cx="200" cy="252" rx="95" ry="10" fill="#0f172a" opacity=".08"/><g transform="translate(42 -16) rotate(5 184 160)"><polygon points="96,218 272,218 263,204 105,204" fill="#d97706" stroke="#92400e" stroke-width="3.5"/><path d="M105 204 L263 204 L253 190 L115 190 Z" fill="#eab308" stroke="#ca8a04" stroke-width="2.5"/><path d="M115 190 L253 190 L244 176 L124 176 Z" fill="#f43f5e" stroke="#be123c" stroke-width="2.5"/><path d="M133 162 L235 162 L228 150 L218 154 L208 146 L196 152 L184 144 L172 152 L160 146 L150 154 L140 150 Z" fill="#16a34a" stroke="#15803d" stroke-width="2.5"/><polygon points="140,152 228,152 184,100" fill="#f59e0b" stroke="#92400e" stroke-width="3.5"/></g><polygon points="96,218 272,218 263,204 105,204" fill="#fbbf24" stroke="#92400e" stroke-width="3.5"/><path d="M105 204 L263 204 L253 190 L115 190 Z" fill="#facc15" stroke="#ca8a04" stroke-width="2.5"/><path d="M115 190 L253 190 L244 176 L124 176 Z" fill="#fb7185" stroke="#be123c" stroke-width="2.5"/><path d="M124 176 L244 176 L235 162 L133 162 Z" fill="#ef4444" stroke="#991b1b" stroke-width="2.5"/><path d="M133 162 L235 162 L228 150 L218 154 L208 146 L196 152 L184 144 L172 152 L160 146 L150 154 L140 150 Z" fill="#22c55e" stroke="#15803d" stroke-width="2.5"/><polygon points="140,152 228,152 184,100" fill="#fbbf24" stroke="#92400e" stroke-width="3.5"/><polygon points="152,144 216,144 184,110" fill="#fef3c7"/><path d="M184 102 L184 72" stroke="#78350f" stroke-width="3" fill="none"/><circle cx="184" cy="70" r="6" fill="#ef4444" stroke="#991b1b" stroke-width="2"/></g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'sandwich');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 90, 'hamburger', 'hamburger', 'ハンバーガー', 'hanbaagaa', '汉堡包', 'food', '#fef2f2', '#fee2e2', '<g stroke-linecap="round" stroke-linejoin="round"><ellipse cx="200" cy="252" rx="100" ry="10" fill="#0f172a" opacity=".08"/><path d="M112 200 L288 200 L284 218 C282 230 262 234 200 234 C138 234 118 230 116 218 Z" fill="#f59e0b" stroke="#92400e" stroke-width="3.5"/><rect x="102" y="174" width="196" height="28" rx="13" fill="#78350f" stroke="#451a03" stroke-width="3.5"/><path d="M108 168 L292 168 L276 184 L258 174 L236 186 L200 174 L162 186 L142 174 L124 184 Z" fill="#facc15" stroke="#ca8a04" stroke-width="2.5"/><rect x="110" y="152" width="180" height="18" rx="9" fill="#ef4444" stroke="#991b1b" stroke-width="3"/><path d="M100 152 C108 138 122 144 130 136 C142 126 156 140 168 132 C182 124 194 138 208 130 C222 122 236 138 250 132 C264 126 276 140 290 136 C300 140 304 148 298 154 C270 160 130 160 100 152 Z" fill="#22c55e" stroke="#15803d" stroke-width="3"/><path d="M108 134 C108 82 150 62 200 62 C250 62 292 82 292 134 C292 140 284 142 276 142 L124 142 C116 142 108 140 108 134 Z" fill="#fbbf24" stroke="#92400e" stroke-width="3.5"/><g fill="#fffbeb"><ellipse cx="155" cy="102" rx="4" ry="2.2" transform="rotate(-20 155 102)"/><ellipse cx="185" cy="90" rx="4" ry="2.2" transform="rotate(15 185 90)"/><ellipse cx="220" cy="92" rx="4" ry="2.2" transform="rotate(-15 220 92)"/><ellipse cx="248" cy="106" rx="4" ry="2.2" transform="rotate(25 248 106)"/><ellipse cx="172" cy="120" rx="4" ry="2.2" transform="rotate(10 172 120)"/><ellipse cx="205" cy="114" rx="4" ry="2.2" transform="rotate(-25 205 114)"/><ellipse cx="236" cy="124" rx="4" ry="2.2" transform="rotate(15 236 124)"/><ellipse cx="136" cy="118" rx="4" ry="2.2" transform="rotate(20 136 118)"/><ellipse cx="264" cy="122" rx="4" ry="2.2" transform="rotate(-10 264 122)"/></g></g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'hamburger');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 91, 'pizza', 'pizza', 'ピザ', 'piza', '披萨', 'food', '#fef2f2', '#fee2e2', '<g stroke-linecap="round" stroke-linejoin="round"><ellipse cx="200" cy="252" rx="95" ry="10" fill="#0f172a" opacity=".08"/><path d="M92 86 Q200 58 308 86 L296 108 Q200 82 104 108 Z" fill="#d97706" stroke="#78350f" stroke-width="3.5"/><path d="M104 106 Q200 80 296 106 L210 232 C206 238 196 238 192 232 Z" fill="#facc15" stroke="#ca8a04" stroke-width="3.5"/><path d="M110 110 Q200 86 290 110 L284 120 Q200 98 116 120 Z" fill="#ef4444"/><g fill="#dc2626" stroke="#991b1b" stroke-width="2.5"><circle cx="158" cy="122" r="16"/><circle cx="236" cy="120" r="16"/><circle cx="198" cy="166" r="16"/></g><g fill="#991b1b"><circle cx="153" cy="118" r="2"/><circle cx="163" cy="126" r="2"/><circle cx="231" cy="116" r="2"/><circle cx="241" cy="124" r="2"/><circle cx="193" cy="162" r="2"/><circle cx="203" cy="170" r="2"/></g><path d="M178 140 L192 146 L182 156 Z M216 190 L228 196 L218 206 Z" fill="#22c55e" stroke="#15803d" stroke-width="2"/></g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'pizza');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 92, 'hotdog', 'hotdog', 'ホットドッグ', 'hottodoggu', '热狗', 'food', '#fef2f2', '#fee2e2', '<g stroke-linecap="round" stroke-linejoin="round"><ellipse cx="200" cy="252" rx="100" ry="10" fill="#0f172a" opacity=".08"/><g transform="rotate(-12 200 150)"><rect x="88" y="108" width="224" height="56" rx="28" fill="#f59e0b" stroke="#92400e" stroke-width="3.5"/><rect x="102" y="122" width="196" height="42" rx="21" fill="#b45309" stroke="#78350f" stroke-width="3.5"/><path d="M124 134 L276 134" stroke="#d97706" stroke-width="4" fill="none"/><path d="M130 146 L150 136 L170 154 L190 136 L210 154 L230 136 L250 154 L270 136" fill="none" stroke="#ef4444" stroke-width="4"/><path d="M120 142 L140 130 L160 152 L180 130 L200 152 L220 130 L240 152 L260 130 L280 142" fill="none" stroke="#facc15" stroke-width="6"/><path d="M92 152 L308 152 L304 176 C300 192 280 198 200 198 C120 198 100 192 96 176 Z" fill="#fbbf24" stroke="#92400e" stroke-width="3.5"/></g></g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'hotdog');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 93, 'donut', 'donut', 'ドーナツ', 'doonatsu', '甜甜圈', 'food', '#fef2f2', '#fee2e2', '<g stroke-linecap="round" stroke-linejoin="round"><ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/><ellipse cx="200" cy="162" rx="86" ry="70" fill="#d97706" stroke="#92400e" stroke-width="3.5"/><ellipse cx="200" cy="150" rx="86" ry="68" fill="#f59e0b" stroke="#92400e" stroke-width="3.5"/><path d="M116 146 C116 104 154 84 200 84 C246 84 284 104 284 146 C284 162 276 172 264 168 C254 164 256 180 244 182 C230 184 228 168 216 170 C206 172 204 186 190 184 C176 182 178 168 164 170 C152 172 148 180 136 176 C122 172 116 162 116 146 Z" fill="#f472b6" stroke="#be185d" stroke-width="3.5"/><ellipse cx="200" cy="136" rx="26" ry="18" fill="#fef2f2" stroke="#92400e" stroke-width="3.5"/><path d="M176 136 A24 16 0 0 0 224 136" fill="none" stroke="#78350f" stroke-width="4"/><g stroke-width="4" fill="none"><path d="M150 120 L160 124 M230 112 L240 108 M256 148 L264 156" stroke="#3b82f6"/><path d="M172 104 L180 110 M212 102 L220 108 M146 150 L156 154" stroke="#fde047"/><path d="M246 132 L254 126 M182 162 L190 168 M128 138 L136 132" stroke="#22c55e"/><path d="M196 116 L204 120 M268 140 L274 148 M162 136 L170 130" stroke="#ffffff"/></g></g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'donut');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 94, 'cake', 'cake', 'ケーキ', 'keeki', '蛋糕', 'food', '#fef2f2', '#fee2e2', '<g stroke-linecap="round" stroke-linejoin="round"><ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/><polygon points="112,138 236,100 296,134 172,172" fill="#fffbeb" stroke="#b45309" stroke-width="3.5"/><polygon points="112,138 172,172 172,234 112,200" fill="#fde68a" stroke="#b45309" stroke-width="3.5"/><polygon points="172,172 296,134 296,196 172,234" fill="#fef3c7" stroke="#b45309" stroke-width="3.5"/><polygon points="172,188 296,150 296,162 172,200" fill="#ffffff"/><polygon points="172,200 296,162 296,172 172,210" fill="#f43f5e"/><polygon points="172,210 296,172 296,182 172,220" fill="#ffffff"/><polygon points="112,154 172,188 172,200 112,166" fill="#ffffff"/><polygon points="112,166 172,200 172,210 112,176" fill="#f43f5e"/><path d="M192 132 C186 120 202 114 206 104 C214 114 230 118 224 132 C220 142 196 142 192 132 Z" fill="#ffffff" stroke="#cbd5e1" stroke-width="2.5"/><path d="M238 124 C228 124 218 112 220 102 C222 94 234 92 242 96 C250 92 262 94 264 102 C266 112 252 124 242 124 Z" fill="#ef4444" stroke="#991b1b" stroke-width="2.5"/><path d="M242 96 L236 88 L246 92 L254 86 L252 96 Z" fill="#22c55e" stroke="#15803d" stroke-width="1.5"/></g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'cake');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 95, 'cookie', 'cookie', 'クッキー', 'kukkii', '饼干', 'food', '#fef2f2', '#fee2e2', '<g stroke-linecap="round" stroke-linejoin="round"><ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/><path d="M200 72 C224 72 246 82 262 96 C248 98 240 112 246 124 C230 126 222 140 228 154 C248 154 264 146 274 134 C282 168 268 204 238 222 C204 242 162 234 138 206 C112 176 112 132 136 102 C152 82 176 72 200 72 Z" fill="#d97706" stroke="#78350f" stroke-width="3.5"/><path d="M200 84 C168 84 142 102 132 130 C120 164 132 200 162 216 C192 232 228 224 250 200" fill="none" stroke="#b45309" stroke-width="3" opacity=".7"/><g fill="#451a03"><circle cx="176" cy="112" r="8"/><circle cx="216" cy="108" r="7"/><circle cx="152" cy="152" r="8"/><circle cx="192" cy="150" r="9"/><circle cx="232" cy="168" r="8"/><circle cx="170" cy="192" r="7"/><circle cx="208" cy="202" r="8"/></g><circle cx="282" cy="102" r="5" fill="#d97706" stroke="#78350f" stroke-width="2.5"/><circle cx="296" cy="122" r="3.5" fill="#d97706" stroke="#78350f" stroke-width="2"/></g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'cookie');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 96, 'candy', 'candy', 'キャンディ', 'kyandi', '糖果', 'food', '#fef2f2', '#fee2e2', '<g stroke-linecap="round" stroke-linejoin="round"><ellipse cx="200" cy="252" rx="95" ry="10" fill="#0f172a" opacity=".08"/><path d="M146 128 L92 102 L102 126 L82 140 L102 154 L92 178 L148 168 Z" fill="#f9a8d4" stroke="#be185d" stroke-width="3.5"/><path d="M136 136 L104 122 M136 158 L104 168" stroke="#ec4899" stroke-width="2.5" fill="none"/><path d="M254 128 L308 102 L298 126 L318 140 L298 154 L308 178 L252 168 Z" fill="#f9a8d4" stroke="#be185d" stroke-width="3.5"/><path d="M264 136 L296 122 M264 158 L296 168" stroke="#ec4899" stroke-width="2.5" fill="none"/><circle cx="200" cy="148" r="58" fill="#ec4899" stroke="#9d174d" stroke-width="3.5"/><path d="M152 122 C172 138 228 138 248 122 M146 148 C172 162 228 162 254 148 M154 176 C176 184 224 184 246 176" fill="none" stroke="#fbcfe8" stroke-width="7"/><ellipse cx="180" cy="112" rx="14" ry="7" transform="rotate(-25 180 112)" fill="#ffffff" opacity=".6"/></g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'candy');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 97, 'chocolate', 'chocolate', 'チョコレート', 'chokoreeto', '巧克力', 'food', '#fef2f2', '#fee2e2', '<g stroke-linecap="round" stroke-linejoin="round"><ellipse cx="200" cy="252" rx="95" ry="10" fill="#0f172a" opacity=".08"/><g transform="rotate(-10 200 152)"><rect x="116" y="76" width="168" height="152" rx="6" fill="#451a03" stroke="#2a0f02" stroke-width="3.5"/><g fill="#78350f" stroke="#2a0f02" stroke-width="2"><rect x="124" y="84" width="44" height="30" rx="3"/><rect x="176" y="84" width="44" height="30" rx="3"/><rect x="124" y="120" width="44" height="30" rx="3"/><rect x="176" y="120" width="44" height="30" rx="3"/><rect x="228" y="120" width="44" height="30" rx="3"/><rect x="124" y="156" width="44" height="30" rx="3"/><rect x="176" y="156" width="44" height="30" rx="3"/><rect x="228" y="156" width="44" height="30" rx="3"/><rect x="124" y="192" width="44" height="30" rx="3"/><rect x="176" y="192" width="44" height="30" rx="3"/><rect x="228" y="192" width="44" height="30" rx="3"/></g><g fill="#92400e"><rect x="130" y="90" width="32" height="18" rx="2"/><rect x="182" y="90" width="32" height="18" rx="2"/><rect x="130" y="126" width="32" height="18" rx="2"/><rect x="182" y="126" width="32" height="18" rx="2"/><rect x="234" y="126" width="32" height="18" rx="2"/><rect x="130" y="162" width="32" height="18" rx="2"/><rect x="182" y="162" width="32" height="18" rx="2"/><rect x="234" y="162" width="32" height="18" rx="2"/><rect x="130" y="198" width="32" height="18" rx="2"/><rect x="182" y="198" width="32" height="18" rx="2"/><rect x="234" y="198" width="32" height="18" rx="2"/></g><path d="M224 80 L224 112 L232 116 L232 80 Z" fill="#2a0f02"/><g transform="translate(58 -24) rotate(24 250 99)"><rect x="228" y="84" width="44" height="30" rx="3" fill="#78350f" stroke="#2a0f02" stroke-width="2"/><rect x="234" y="90" width="32" height="18" rx="2" fill="#92400e"/></g></g></g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'chocolate');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 98, 'icecream', 'icecream', 'アイスクリーム', 'aisukuriimu', '冰淇淋', 'food', '#fef2f2', '#fee2e2', '<g stroke-linecap="round" stroke-linejoin="round"><ellipse cx="200" cy="252" rx="75" ry="10" fill="#0f172a" opacity=".08"/><polygon points="146,152 254,152 200,246" fill="#f59e0b" stroke="#92400e" stroke-width="3.5"/><path d="M156 170 L244 170 M166 190 L234 190 M176 210 L224 210 M186 228 L214 228 M162 156 L206 232 M186 154 L204 190 M214 154 L190 210 M238 156 L194 232" stroke="#b45309" stroke-width="2.5" fill="none"/><circle cx="200" cy="142" r="42" fill="#92400e" stroke="#451a03" stroke-width="3.5"/><circle cx="200" cy="108" r="38" fill="#6ee7b7" stroke="#047857" stroke-width="3.5"/><circle cx="200" cy="74" r="34" fill="#f472b6" stroke="#be185d" stroke-width="3.5"/><g stroke-width="3.5" fill="none"><path d="M184 66 L192 70 M210 60 L218 56 M214 82 L222 86" stroke="#fde047"/><path d="M196 56 L204 60 M180 82 L188 78" stroke="#3b82f6"/><path d="M184 104 L192 108 M212 100 L220 104" stroke="#ec4899"/></g><path d="M200 42 C200 34 206 30 212 28" fill="none" stroke="#15803d" stroke-width="3"/><circle cx="200" cy="42" r="8" fill="#e11d48" stroke="#881337" stroke-width="2.5"/></g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'icecream');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 99, 'cheese', 'cheese', 'チーズ', 'chiizu', '奶酪', 'food', '#fef2f2', '#fee2e2', '<g stroke-linecap="round" stroke-linejoin="round"><ellipse cx="200" cy="252" rx="95" ry="10" fill="#0f172a" opacity=".08"/><polygon points="96,178 252,92 304,120 148,206" fill="#fde047" stroke="#a16207" stroke-width="3.5"/><polygon points="96,178 148,206 148,238 96,210" fill="#facc15" stroke="#a16207" stroke-width="3.5"/><polygon points="148,206 304,120 304,178 148,238" fill="#facc15" stroke="#a16207" stroke-width="3.5"/><g fill="#eab308" stroke="#ca8a04" stroke-width="2"><ellipse cx="182" cy="208" rx="10" ry="8"/><ellipse cx="232" cy="184" rx="13" ry="10"/><ellipse cx="278" cy="160" rx="9" ry="7"/><ellipse cx="256" cy="206" rx="8" ry="6"/></g><ellipse cx="212" cy="140" rx="11" ry="6" fill="#eab308"/><ellipse cx="258" cy="122" rx="8" ry="5" fill="#eab308"/></g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'cheese');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 100, 'soup', 'soup', 'スープ', 'suupu', '汤', 'food', '#fef2f2', '#fee2e2', '<g stroke-linecap="round" stroke-linejoin="round"><ellipse cx="200" cy="252" rx="95" ry="10" fill="#0f172a" opacity=".08"/><path d="M168 92 C158 78 178 68 168 52 M204 94 C194 80 214 70 204 54 M236 94 C228 82 244 74 238 60" fill="none" stroke="#94a3b8" stroke-width="4" opacity=".7"/><ellipse cx="282" cy="192" rx="16" ry="24" transform="rotate(-25 282 192)" fill="#cbd5e1" stroke="#475569" stroke-width="3"/><path d="M294 212 L322 244" stroke="#475569" stroke-width="8" fill="none"/><path d="M294 212 L322 244" stroke="#cbd5e1" stroke-width="4" fill="none"/><path d="M100 150 L300 150 C296 206 256 234 200 234 C144 234 104 206 100 150 Z" fill="#14b8a6" stroke="#115e59" stroke-width="3.5"/><path d="M172 234 L228 234 L224 242 L176 242 Z" fill="#115e59"/><ellipse cx="200" cy="150" rx="100" ry="18" fill="#fdba74" stroke="#115e59" stroke-width="3.5"/><ellipse cx="200" cy="150" rx="90" ry="14" fill="#fb923c"/><path d="M152 150 C168 138 232 138 248 150 C236 158 196 156 186 150 C194 144 216 144 222 148" fill="none" stroke="#fffbeb" stroke-width="4"/><circle cx="200" cy="150" r="5" fill="#22c55e" stroke="#15803d" stroke-width="1.5"/><rect x="166" y="144" width="8" height="6" rx="1" fill="#fde68a"/><rect x="228" y="152" width="8" height="6" rx="1" fill="#fde68a"/></g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'soup');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 101, 'house', 'house', 'いえ', 'ie', '房子', 'home', '#eff6ff', '#dbeafe', '<g stroke-linecap="round" stroke-linejoin="round">
  <ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
  <rect x="248" y="48" width="26" height="48" rx="3" fill="#b91c1c" stroke="#1e293b" stroke-width="3.5"/>
  <rect x="243" y="43" width="36" height="10" rx="3" fill="#991b1b" stroke="#1e293b" stroke-width="3.5"/>
  <rect x="112" y="122" width="176" height="124" fill="#fef3c7" stroke="#1e293b" stroke-width="4"/>
  <polygon points="96,126 200,52 304,126" fill="#ef4444" stroke="#1e293b" stroke-width="4"/>
  <line x1="98" y1="126" x2="302" y2="126" stroke="#991b1b" stroke-width="5"/>
  <rect x="214" y="156" width="48" height="46" rx="3" fill="#93c5fd" stroke="#f8fafc" stroke-width="6"/>
  <line x1="238" y1="156" x2="238" y2="202" stroke="#f8fafc" stroke-width="4"/>
  <line x1="214" y1="179" x2="262" y2="179" stroke="#f8fafc" stroke-width="4"/>
  <rect x="214" y="156" width="48" height="46" rx="3" fill="none" stroke="#1e293b" stroke-width="3.5"/>
  <rect x="138" y="172" width="40" height="74" rx="4" fill="#b45309" stroke="#1e293b" stroke-width="3.5"/>
  <rect x="146" y="180" width="24" height="22" rx="2" fill="#d97706" stroke="#78350f" stroke-width="2"/>
  <circle cx="168" cy="214" r="3.5" fill="#facc15" stroke="#1e293b" stroke-width="2"/>
  <rect x="130" y="244" width="56" height="7" rx="2" fill="#94a3b8" stroke="#1e293b" stroke-width="3"/>
  <circle cx="102" cy="230" r="17" fill="#22c55e" stroke="#1e293b" stroke-width="3.5"/>
  <circle cx="92" cy="240" r="9" fill="#16a34a" stroke="#1e293b" stroke-width="3"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'house');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 102, 'door', 'door', 'ドア', 'doa', '门', 'home', '#eff6ff', '#dbeafe', '<g stroke-linecap="round" stroke-linejoin="round">
  <ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
  <rect x="122" y="42" width="156" height="208" rx="4" fill="#78350f" stroke="#1e293b" stroke-width="4"/>
  <rect x="136" y="54" width="128" height="194" fill="#f59e0b" stroke="#1e293b" stroke-width="3.5"/>
  <rect x="152" y="72" width="96" height="78" rx="4" fill="#d97706" stroke="#92400e" stroke-width="3"/>
  <rect x="161" y="81" width="78" height="60" rx="3" fill="none" stroke="#fbbf24" stroke-width="2"/>
  <rect x="152" y="166" width="96" height="64" rx="4" fill="#d97706" stroke="#92400e" stroke-width="3"/>
  <rect x="161" y="175" width="78" height="46" rx="3" fill="none" stroke="#fbbf24" stroke-width="2"/>
  <rect x="240" y="144" width="12" height="30" rx="5" fill="#b45309" stroke="#1e293b" stroke-width="2.5"/>
  <circle cx="246" cy="154" r="7" fill="#facc15" stroke="#1e293b" stroke-width="3"/>
  <rect x="114" y="246" width="172" height="8" rx="3" fill="#92400e" stroke="#1e293b" stroke-width="3"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'door');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 103, 'window', 'window', 'まど', 'mado', '窗户', 'home', '#eff6ff', '#dbeafe', '<g stroke-linecap="round" stroke-linejoin="round">
  <ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
  <path d="M88 44 H124 L118 198 Q102 206 84 196 Z" fill="#f97316" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M312 44 H276 L282 198 Q298 206 316 196 Z" fill="#f97316" stroke="#1e293b" stroke-width="3.5"/>
  <line x1="101" y1="52" x2="98" y2="192" stroke="#c2410c" stroke-width="2.5"/>
  <line x1="113" y1="52" x2="110" y2="194" stroke="#c2410c" stroke-width="2.5"/>
  <line x1="299" y1="52" x2="302" y2="192" stroke="#c2410c" stroke-width="2.5"/>
  <line x1="287" y1="52" x2="290" y2="194" stroke="#c2410c" stroke-width="2.5"/>
  <rect x="112" y="52" width="176" height="154" rx="4" fill="#f8fafc" stroke="#1e293b" stroke-width="4"/>
  <rect x="126" y="66" width="148" height="126" fill="#93c5fd" stroke="#1e293b" stroke-width="3"/>
  <circle cx="158" cy="96" r="15" fill="#facc15" stroke="#eab308" stroke-width="2"/>
  <path d="M218 172 Q218 160 232 160 Q240 150 252 158 Q264 158 264 170 Q264 178 254 178 H226 Q218 178 218 172 Z" fill="#f8fafc"/>
  <line x1="200" y1="66" x2="200" y2="192" stroke="#f8fafc" stroke-width="8"/>
  <line x1="126" y1="129" x2="274" y2="129" stroke="#f8fafc" stroke-width="8"/>
  <rect x="102" y="204" width="196" height="12" rx="4" fill="#e2e8f0" stroke="#1e293b" stroke-width="3.5"/>
  <line x1="72" y1="42" x2="328" y2="42" stroke="#78350f" stroke-width="6"/>
  <circle cx="70" cy="42" r="6" fill="#f59e0b" stroke="#1e293b" stroke-width="3"/>
  <circle cx="330" cy="42" r="6" fill="#f59e0b" stroke="#1e293b" stroke-width="3"/>
  <rect x="86" y="126" width="34" height="12" rx="4" fill="#facc15" stroke="#1e293b" stroke-width="2.5"/>
  <rect x="280" y="126" width="34" height="12" rx="4" fill="#facc15" stroke="#1e293b" stroke-width="2.5"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'window');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 104, 'table', 'table', 'テーブル', 'teeburu', '桌子', 'home', '#eff6ff', '#dbeafe', '<g stroke-linecap="round" stroke-linejoin="round">
  <ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
  <rect x="126" y="142" width="12" height="84" fill="#b45309" stroke="#1e293b" stroke-width="3.5"/>
  <rect x="262" y="142" width="12" height="84" fill="#b45309" stroke="#1e293b" stroke-width="3.5"/>
  <rect x="102" y="136" width="196" height="16" fill="#b45309" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M96 148 H114 L110 246 H100 Z" fill="#d97706" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M286 148 H304 L300 246 H290 Z" fill="#d97706" stroke="#1e293b" stroke-width="3.5"/>
  <rect x="74" y="118" width="252" height="20" rx="5" fill="#f59e0b" stroke="#1e293b" stroke-width="4"/>
  <line x1="90" y1="128" x2="145" y2="128" stroke="#d97706" stroke-width="2.5"/>
  <line x1="255" y1="128" x2="310" y2="128" stroke="#d97706" stroke-width="2.5"/>
  <circle cx="182" cy="94" r="10" fill="#ef4444" stroke="#1e293b" stroke-width="2.5"/>
  <circle cx="218" cy="94" r="10" fill="#f97316" stroke="#1e293b" stroke-width="2.5"/>
  <circle cx="200" cy="90" r="11" fill="#22c55e" stroke="#1e293b" stroke-width="2.5"/>
  <line x1="200" y1="79" x2="203" y2="73" stroke="#78350f" stroke-width="2.5"/>
  <path d="M160 100 H240 C236 117 164 117 160 100 Z" fill="#3b82f6" stroke="#1e293b" stroke-width="3"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'table');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 105, 'chair', 'chair', 'いす', 'isu', '椅子', 'home', '#eff6ff', '#dbeafe', '<g stroke-linecap="round" stroke-linejoin="round">
  <ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
  <rect x="132" y="48" width="14" height="198" rx="4" fill="#d97706" stroke="#1e293b" stroke-width="3.5"/>
  <rect x="254" y="48" width="14" height="198" rx="4" fill="#d97706" stroke="#1e293b" stroke-width="3.5"/>
  <rect x="122" y="48" width="156" height="20" rx="8" fill="#f59e0b" stroke="#1e293b" stroke-width="3.5"/>
  <rect x="144" y="86" width="112" height="14" rx="4" fill="#f59e0b" stroke="#1e293b" stroke-width="3"/>
  <rect x="144" y="118" width="112" height="14" rx="4" fill="#f59e0b" stroke="#1e293b" stroke-width="3"/>
  <line x1="125" y1="212" x2="275" y2="212" stroke="#92400e" stroke-width="8"/>
  <rect x="118" y="168" width="14" height="78" fill="#d97706" stroke="#1e293b" stroke-width="3.5"/>
  <rect x="268" y="168" width="14" height="78" fill="#d97706" stroke="#1e293b" stroke-width="3.5"/>
  <rect x="110" y="150" width="180" height="20" rx="6" fill="#f59e0b" stroke="#1e293b" stroke-width="4"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'chair');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 106, 'bed', 'bed', 'ベッド', 'beddo', '床', 'home', '#eff6ff', '#dbeafe', '<g stroke-linecap="round" stroke-linejoin="round">
  <ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
  <rect x="66" y="58" width="18" height="188" rx="6" fill="#b45309" stroke="#1e293b" stroke-width="4"/>
  <circle cx="75" cy="56" r="9" fill="#d97706" stroke="#1e293b" stroke-width="3.5"/>
  <line x1="75" y1="76" x2="75" y2="132" stroke="#78350f" stroke-width="4"/>
  <rect x="90" y="214" width="14" height="32" fill="#78350f" stroke="#1e293b" stroke-width="3"/>
  <rect x="308" y="214" width="14" height="32" fill="#78350f" stroke="#1e293b" stroke-width="3"/>
  <rect x="82" y="158" width="246" height="58" rx="8" fill="#f8fafc" stroke="#1e293b" stroke-width="4"/>
  <rect x="94" y="128" width="66" height="34" rx="12" fill="#ffffff" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M104 138 Q127 146 150 138" fill="none" stroke="#cbd5e1" stroke-width="2.5"/>
  <path d="M168 132 H320 Q328 132 328 142 V206 Q328 216 318 216 H168 Z" fill="#3b82f6" stroke="#1e293b" stroke-width="4"/>
  <rect x="168" y="132" width="160" height="18" fill="#93c5fd" stroke="#1e293b" stroke-width="3"/>
  <path d="M168 196 H328 V206 Q328 216 318 216 H168 Z" fill="#2563eb"/>
  <line x1="168" y1="196" x2="328" y2="196" stroke="#1e293b" stroke-width="3"/>
  <polygon points="220,164 225,174 236,175 228,183 230,194 220,189 210,194 212,183 204,175 215,174" fill="#facc15"/>
  <rect x="322" y="122" width="16" height="124" rx="6" fill="#d97706" stroke="#1e293b" stroke-width="4"/>
  <circle cx="330" cy="120" r="8" fill="#f59e0b" stroke="#1e293b" stroke-width="3"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'bed');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 107, 'sofa', 'sofa', 'ソファ', 'sofa', '沙发', 'home', '#eff6ff', '#dbeafe', '<g stroke-linecap="round" stroke-linejoin="round">
  <ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
  <rect x="98" y="226" width="18" height="20" rx="3" fill="#78350f" stroke="#1e293b" stroke-width="3"/>
  <rect x="284" y="226" width="18" height="20" rx="3" fill="#78350f" stroke="#1e293b" stroke-width="3"/>
  <rect x="98" y="68" width="204" height="96" rx="22" fill="#3b82f6" stroke="#1e293b" stroke-width="4"/>
  <line x1="200" y1="76" x2="200" y2="140" stroke="#1d4ed8" stroke-width="3"/>
  <rect x="92" y="172" width="216" height="56" rx="12" fill="#2563eb" stroke="#1e293b" stroke-width="4"/>
  <rect x="114" y="142" width="86" height="36" rx="10" fill="#60a5fa" stroke="#1e293b" stroke-width="3.5"/>
  <rect x="200" y="142" width="86" height="36" rx="10" fill="#60a5fa" stroke="#1e293b" stroke-width="3.5"/>
  <rect x="118" y="108" width="42" height="42" rx="8" transform="rotate(-12 139 129)" fill="#facc15" stroke="#1e293b" stroke-width="3"/>
  <rect x="240" y="108" width="42" height="42" rx="8" transform="rotate(12 261 129)" fill="#f472b6" stroke="#1e293b" stroke-width="3"/>
  <rect x="72" y="112" width="48" height="116" rx="20" fill="#3b82f6" stroke="#1e293b" stroke-width="4"/>
  <rect x="280" y="112" width="48" height="116" rx="20" fill="#3b82f6" stroke="#1e293b" stroke-width="4"/>
  <path d="M86 138 Q96 128 106 138" fill="none" stroke="#1d4ed8" stroke-width="3"/>
  <path d="M294 138 Q304 128 314 138" fill="none" stroke="#1d4ed8" stroke-width="3"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'sofa');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 108, 'desk', 'desk', 'つくえ', 'tsukue', '书桌', 'home', '#eff6ff', '#dbeafe', '<g stroke-linecap="round" stroke-linejoin="round">
  <ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
  <rect x="86" y="148" width="30" height="98" fill="#d97706" stroke="#1e293b" stroke-width="3.5"/>
  <rect x="116" y="148" width="130" height="36" fill="#fbbf24" stroke="#1e293b" stroke-width="3.5"/>
  <rect x="246" y="148" width="72" height="98" fill="#cbd5e1" stroke="#1e293b" stroke-width="4"/>
  <rect x="254" y="156" width="56" height="24" rx="3" fill="#f8fafc" stroke="#64748b" stroke-width="2.5"/>
  <rect x="254" y="185" width="56" height="24" rx="3" fill="#f8fafc" stroke="#64748b" stroke-width="2.5"/>
  <rect x="254" y="214" width="56" height="24" rx="3" fill="#f8fafc" stroke="#64748b" stroke-width="2.5"/>
  <line x1="272" y1="168" x2="292" y2="168" stroke="#334155" stroke-width="3.5"/>
  <line x1="272" y1="197" x2="292" y2="197" stroke="#334155" stroke-width="3.5"/>
  <line x1="272" y1="226" x2="292" y2="226" stroke="#334155" stroke-width="3.5"/>
  <rect x="70" y="132" width="260" height="16" rx="4" fill="#f59e0b" stroke="#1e293b" stroke-width="4"/>
  <rect x="96" y="118" width="48" height="14" rx="2" fill="#ef4444" stroke="#1e293b" stroke-width="2.5"/>
  <rect x="102" y="104" width="42" height="14" rx="2" fill="#22c55e" stroke="#1e293b" stroke-width="2.5"/>
  <rect x="162" y="82" width="64" height="48" rx="4" fill="#334155" stroke="#1e293b" stroke-width="3"/>
  <rect x="169" y="89" width="50" height="34" fill="#60a5fa"/>
  <circle cx="194" cy="106" r="7" fill="#facc15"/>
  <polygon points="154,130 234,130 244,134 144,134" fill="#94a3b8" stroke="#1e293b" stroke-width="2.5"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'desk');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 109, 'lamp', 'lamp', 'ランプ', 'ranpu', '台灯', 'home', '#eff6ff', '#dbeafe', '<g stroke-linecap="round" stroke-linejoin="round">
  <ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
  <polygon points="136,124 264,124 292,214 108,214" fill="#fef08a" opacity=".3"/>
  <rect x="194" y="120" width="12" height="96" rx="4" fill="#64748b" stroke="#1e293b" stroke-width="3.5"/>
  <ellipse cx="200" cy="224" rx="58" ry="16" fill="#3b82f6" stroke="#1e293b" stroke-width="4"/>
  <path d="M168 220 Q200 212 232 220" fill="none" stroke="#93c5fd" stroke-width="3"/>
  <polygon points="152,52 248,52 272,122 128,122" fill="#f59e0b" stroke="#1e293b" stroke-width="4"/>
  <line x1="168" y1="60" x2="150" y2="114" stroke="#fcd34d" stroke-width="5"/>
  <ellipse cx="200" cy="122" rx="72" ry="8" fill="#fbbf24" stroke="#1e293b" stroke-width="3"/>
  <line x1="244" y1="126" x2="244" y2="156" stroke="#475569" stroke-width="2.5"/>
  <circle cx="244" cy="160" r="5" fill="#facc15" stroke="#1e293b" stroke-width="2.5"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'lamp');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 110, 'tv', 'tv', 'テレビ', 'terebi', '电视', 'home', '#eff6ff', '#dbeafe', '<g stroke-linecap="round" stroke-linejoin="round">
  <ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
  <rect x="188" y="210" width="24" height="22" fill="#334155" stroke="#1e293b" stroke-width="3"/>
  <rect x="136" y="230" width="128" height="10" rx="5" fill="#475569" stroke="#1e293b" stroke-width="3.5"/>
  <rect x="66" y="48" width="268" height="162" rx="12" fill="#1e293b" stroke="#0f172a" stroke-width="4"/>
  <rect x="80" y="62" width="240" height="134" rx="4" fill="#60a5fa"/>
  <circle cx="268" cy="96" r="16" fill="#facc15"/>
  <polygon points="80,196 142,112 196,196" fill="#22c55e"/>
  <polygon points="150,196 222,104 296,196" fill="#16a34a"/>
  <path d="M80 176 Q160 156 240 178 T320 172 V196 H80 Z" fill="#86efac"/>
  <line x1="104" y1="176" x2="136" y2="76" stroke="#ffffff" stroke-width="8" opacity=".25"/>
  <circle cx="200" cy="203" r="3" fill="#64748b"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'tv');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 111, 'fridge', 'fridge', 'れいぞうこ', 'reizouko', '冰箱', 'home', '#eff6ff', '#dbeafe', '<g stroke-linecap="round" stroke-linejoin="round">
  <ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
  <rect x="132" y="246" width="18" height="7" fill="#334155"/>
  <rect x="250" y="246" width="18" height="7" fill="#334155"/>
  <rect x="116" y="32" width="168" height="214" rx="14" fill="#e2e8f0" stroke="#1e293b" stroke-width="4"/>
  <path d="M258 36 H266 Q280 36 280 50 V228 Q280 242 266 242 H258 Z" fill="#cbd5e1"/>
  <line x1="134" y1="48" x2="134" y2="228" stroke="#f8fafc" stroke-width="6"/>
  <line x1="118" y1="104" x2="282" y2="104" stroke="#1e293b" stroke-width="4"/>
  <rect x="250" y="56" width="9" height="34" rx="4.5" fill="#64748b" stroke="#1e293b" stroke-width="2.5"/>
  <rect x="250" y="118" width="9" height="72" rx="4.5" fill="#64748b" stroke="#1e293b" stroke-width="2.5"/>
  <path d="M162 146 C156 138 144 142 148 152 L162 166 L176 152 C180 142 168 138 162 146 Z" fill="#ef4444" stroke="#991b1b" stroke-width="2"/>
  <circle cx="194" cy="178" r="8" fill="#facc15" stroke="#a16207" stroke-width="2"/>
  <rect x="150" y="186" width="26" height="22" rx="2" transform="rotate(-6 163 197)" fill="#ffffff" stroke="#94a3b8" stroke-width="2"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'fridge');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 112, 'washingmachine', 'washingmachine', 'せんたくき', 'sentakuki', '洗衣机', 'home', '#eff6ff', '#dbeafe', '<g stroke-linecap="round" stroke-linejoin="round">
  <ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
  <rect x="116" y="248" width="20" height="6" fill="#334155"/>
  <rect x="264" y="248" width="20" height="6" fill="#334155"/>
  <rect x="98" y="44" width="204" height="204" rx="12" fill="#f8fafc" stroke="#1e293b" stroke-width="4"/>
  <line x1="100" y1="90" x2="300" y2="90" stroke="#1e293b" stroke-width="3.5"/>
  <rect x="112" y="56" width="52" height="22" rx="3" fill="#e2e8f0" stroke="#64748b" stroke-width="2.5"/>
  <line x1="126" y1="67" x2="150" y2="67" stroke="#64748b" stroke-width="3"/>
  <circle cx="192" cy="67" r="12" fill="#cbd5e1" stroke="#1e293b" stroke-width="3"/>
  <line x1="192" y1="67" x2="192" y2="58" stroke="#1e293b" stroke-width="3"/>
  <rect x="222" y="56" width="64" height="22" rx="4" fill="#1e293b"/>
  <rect x="232" y="63" width="14" height="8" rx="1" fill="#2dd4bf"/>
  <rect x="252" y="63" width="24" height="8" rx="1" fill="#14b8a6"/>
  <circle cx="200" cy="166" r="62" fill="#cbd5e1" stroke="#1e293b" stroke-width="4"/>
  <circle cx="200" cy="166" r="49" fill="#334155" stroke="#1e293b" stroke-width="3"/>
  <circle cx="200" cy="166" r="40" fill="#93c5fd"/>
  <path d="M164 172 Q185 158 205 172 T236 170 A40 40 0 0 1 164 172 Z" fill="#3b82f6"/>
  <circle cx="184" cy="156" r="6" fill="#f8fafc" opacity=".9"/>
  <circle cx="212" cy="148" r="4" fill="#f8fafc" opacity=".9"/>
  <circle cx="218" cy="178" r="5" fill="#bfdbfe"/>
  <path d="M176 144 A32 32 0 0 1 214 138" fill="none" stroke="#ffffff" stroke-width="4" opacity=".7"/>
  <rect x="250" y="154" width="12" height="24" rx="5" fill="#94a3b8" stroke="#1e293b" stroke-width="2.5"/>
  <rect x="262" y="226" width="26" height="14" rx="2" fill="#e2e8f0" stroke="#64748b" stroke-width="2"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'washingmachine');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 113, 'microwave', 'microwave', 'レンジ', 'renji', '微波炉', 'home', '#eff6ff', '#dbeafe', '<g stroke-linecap="round" stroke-linejoin="round">
  <ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
  <rect x="84" y="230" width="24" height="8" rx="2" fill="#334155"/>
  <rect x="292" y="230" width="24" height="8" rx="2" fill="#334155"/>
  <rect x="62" y="80" width="276" height="150" rx="12" fill="#e2e8f0" stroke="#1e293b" stroke-width="4"/>
  <rect x="76" y="94" width="190" height="122" rx="6" fill="#1e293b" stroke="#0f172a" stroke-width="3"/>
  <rect x="90" y="108" width="162" height="94" rx="4" fill="#475569"/>
  <ellipse cx="171" cy="184" rx="48" ry="10" fill="#cbd5e1"/>
  <path d="M148 182 Q171 150 194 182 Z" fill="#f59e0b"/>
  <line x1="112" y1="190" x2="146" y2="120" stroke="#94a3b8" stroke-width="6" opacity=".5"/>
  <line x1="138" y1="194" x2="166" y2="132" stroke="#94a3b8" stroke-width="4" opacity=".4"/>
  <rect x="266" y="102" width="9" height="106" rx="4.5" fill="#94a3b8" stroke="#1e293b" stroke-width="3"/>
  <rect x="284" y="94" width="40" height="122" rx="4" fill="#f8fafc" stroke="#64748b" stroke-width="2.5"/>
  <rect x="289" y="102" width="30" height="16" rx="2" fill="#1e293b"/>
  <line x1="294" y1="110" x2="301" y2="110" stroke="#4ade80" stroke-width="3"/>
  <line x1="307" y1="110" x2="314" y2="110" stroke="#4ade80" stroke-width="3"/>
  <rect x="291" y="126" width="10" height="8" rx="1.5" fill="#cbd5e1" stroke="#64748b" stroke-width="1.5"/>
  <rect x="307" y="126" width="10" height="8" rx="1.5" fill="#cbd5e1" stroke="#64748b" stroke-width="1.5"/>
  <rect x="291" y="140" width="10" height="8" rx="1.5" fill="#cbd5e1" stroke="#64748b" stroke-width="1.5"/>
  <rect x="307" y="140" width="10" height="8" rx="1.5" fill="#cbd5e1" stroke="#64748b" stroke-width="1.5"/>
  <rect x="291" y="154" width="10" height="8" rx="1.5" fill="#cbd5e1" stroke="#64748b" stroke-width="1.5"/>
  <rect x="307" y="154" width="10" height="8" rx="1.5" fill="#cbd5e1" stroke="#64748b" stroke-width="1.5"/>
  <rect x="291" y="180" width="26" height="12" rx="3" fill="#22c55e" stroke="#15803d" stroke-width="2"/>
  <rect x="291" y="197" width="26" height="12" rx="3" fill="#ef4444" stroke="#991b1b" stroke-width="2"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'microwave');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 114, 'sink', 'sink', 'シンク', 'shinku', '水槽', 'home', '#eff6ff', '#dbeafe', '<g stroke-linecap="round" stroke-linejoin="round">
  <ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
  <rect x="88" y="152" width="224" height="94" rx="4" fill="#3b82f6" stroke="#1e293b" stroke-width="4"/>
  <rect x="98" y="162" width="96" height="74" rx="3" fill="#60a5fa" stroke="#1d4ed8" stroke-width="3"/>
  <rect x="206" y="162" width="96" height="74" rx="3" fill="#60a5fa" stroke="#1d4ed8" stroke-width="3"/>
  <circle cx="184" cy="198" r="4" fill="#facc15" stroke="#1e293b" stroke-width="2"/>
  <circle cx="216" cy="198" r="4" fill="#facc15" stroke="#1e293b" stroke-width="2"/>
  <path d="M182 134 V82 C182 58 226 58 226 82 V96" fill="none" stroke="#1e293b" stroke-width="12"/>
  <path d="M182 134 V82 C182 58 226 58 226 82 V96" fill="none" stroke="#94a3b8" stroke-width="7"/>
  <rect x="220" y="94" width="12" height="8" rx="2" fill="#475569" stroke="#1e293b" stroke-width="2"/>
  <rect x="74" y="134" width="252" height="18" rx="4" fill="#e2e8f0" stroke="#1e293b" stroke-width="4"/>
  <rect x="118" y="128" width="164" height="34" rx="10" fill="#f8fafc" stroke="#1e293b" stroke-width="3.5"/>
  <rect x="130" y="135" width="140" height="21" rx="7" fill="#94a3b8"/>
  <ellipse cx="200" cy="146" rx="58" ry="7" fill="#60a5fa"/>
  <circle cx="200" cy="146" r="5" fill="#334155"/>
  <line x1="226" y1="103" x2="226" y2="142" stroke="#38bdf8" stroke-width="5"/>
  <rect x="156" y="124" width="22" height="10" rx="5" fill="#cbd5e1" stroke="#1e293b" stroke-width="2.5"/>
  <rect x="232" y="124" width="22" height="10" rx="5" fill="#cbd5e1" stroke="#1e293b" stroke-width="2.5"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'sink');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 115, 'toilet', 'toilet', 'トイレ', 'toire', '马桶', 'home', '#eff6ff', '#dbeafe', '<g stroke-linecap="round" stroke-linejoin="round">
  <ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
  <rect x="88" y="56" width="52" height="96" rx="8" fill="#f8fafc" stroke="#1e293b" stroke-width="4"/>
  <rect x="82" y="48" width="64" height="14" rx="6" fill="#e2e8f0" stroke="#1e293b" stroke-width="3.5"/>
  <rect x="102" y="42" width="22" height="8" rx="3" fill="#94a3b8" stroke="#1e293b" stroke-width="2.5"/>
  <path d="M136 140 H254 Q282 140 282 164 Q282 192 236 208 L228 244 H148 L154 206 Q136 192 136 168 Z" fill="#f8fafc" stroke="#1e293b" stroke-width="4"/>
  <rect x="140" y="236" width="96" height="12" rx="5" fill="#e2e8f0" stroke="#1e293b" stroke-width="3.5"/>
  <rect x="132" y="134" width="152" height="20" rx="10" fill="#e2e8f0" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M142 134 Q142 108 204 108 H246 Q272 108 278 134 Z" fill="#ffffff" stroke="#1e293b" stroke-width="3.5"/>
  <rect x="136" y="126" width="16" height="12" rx="3" fill="#94a3b8" stroke="#1e293b" stroke-width="2.5"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'toilet');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 116, 'bath', 'bath', 'おふろ', 'ofuro', '浴缸', 'home', '#eff6ff', '#dbeafe', '<g stroke-linecap="round" stroke-linejoin="round">
  <ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
  <path d="M112 232 L106 246 H130 L134 232 Z" fill="#f59e0b" stroke="#1e293b" stroke-width="3"/>
  <path d="M266 232 L270 246 H294 L288 232 Z" fill="#f59e0b" stroke="#1e293b" stroke-width="3"/>
  <path d="M96 132 V96 Q96 84 110 84 H122" fill="none" stroke="#1e293b" stroke-width="10"/>
  <path d="M96 132 V96 Q96 84 110 84 H122" fill="none" stroke="#94a3b8" stroke-width="5"/>
  <path d="M74 146 H326 L314 204 Q308 232 278 234 H122 Q92 232 86 204 Z" fill="#f8fafc" stroke="#1e293b" stroke-width="4"/>
  <ellipse cx="200" cy="142" rx="118" ry="12" fill="#bae6fd" stroke="#1e293b" stroke-width="3"/>
  <rect x="64" y="134" width="272" height="20" rx="10" fill="#ffffff" stroke="#1e293b" stroke-width="4"/>
  <path d="M110 182 H290" stroke="#e2e8f0" stroke-width="5"/>
  <rect x="262" y="118" width="52" height="18" rx="5" fill="#14b8a6" stroke="#1e293b" stroke-width="3"/>
  <line x1="274" y1="120" x2="274" y2="134" stroke="#99f6e4" stroke-width="3"/>
  <circle cx="158" cy="112" r="10" fill="#e0f2fe" stroke="#38bdf8" stroke-width="2.5"/>
  <circle cx="182" cy="94" r="7" fill="#e0f2fe" stroke="#38bdf8" stroke-width="2.5"/>
  <circle cx="202" cy="114" r="12" fill="#e0f2fe" stroke="#38bdf8" stroke-width="2.5"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'bath');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 117, 'mirror', 'mirror', 'かがみ', 'kagami', '镜子', 'home', '#eff6ff', '#dbeafe', '<g stroke-linecap="round" stroke-linejoin="round">
  <ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
  <path d="M168 52 L200 28 L232 52" fill="none" stroke="#b45309" stroke-width="5"/>
  <circle cx="200" cy="28" r="5" fill="#78350f" stroke="#1e293b" stroke-width="2"/>
  <ellipse cx="200" cy="148" rx="90" ry="98" fill="#f59e0b" stroke="#1e293b" stroke-width="4"/>
  <ellipse cx="200" cy="148" rx="76" ry="84" fill="#b45309" stroke="#78350f" stroke-width="2.5"/>
  <ellipse cx="200" cy="148" rx="70" ry="78" fill="#bae6fd" stroke="#1e293b" stroke-width="3"/>
  <path d="M162 178 L206 92" stroke="#ffffff" stroke-width="10" opacity=".65"/>
  <path d="M184 190 L224 116" stroke="#ffffff" stroke-width="5" opacity=".5"/>
  <circle cx="112" cy="148" r="6" fill="#f59e0b" stroke="#1e293b" stroke-width="3"/>
  <circle cx="288" cy="148" r="6" fill="#f59e0b" stroke="#1e293b" stroke-width="3"/>
  <circle cx="200" cy="248" r="6" fill="#f59e0b" stroke="#1e293b" stroke-width="3"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'mirror');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 118, 'clock', 'clock', 'とけい', 'tokei', '时钟', 'home', '#eff6ff', '#dbeafe', '<g stroke-linecap="round" stroke-linejoin="round">
  <ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
  <circle cx="200" cy="146" r="102" fill="#14b8a6" stroke="#1e293b" stroke-width="4"/>
  <circle cx="200" cy="146" r="86" fill="#f8fafc" stroke="#0f766e" stroke-width="3"/>
  <line x1="200" y1="70" x2="200" y2="84" stroke="#1e293b" stroke-width="5"/>
  <line x1="262" y1="146" x2="276" y2="146" stroke="#1e293b" stroke-width="5"/>
  <line x1="200" y1="208" x2="200" y2="222" stroke="#1e293b" stroke-width="5"/>
  <line x1="124" y1="146" x2="138" y2="146" stroke="#1e293b" stroke-width="5"/>
  <circle cx="234" cy="87" r="3.5" fill="#64748b"/>
  <circle cx="259" cy="112" r="3.5" fill="#64748b"/>
  <circle cx="259" cy="180" r="3.5" fill="#64748b"/>
  <circle cx="234" cy="205" r="3.5" fill="#64748b"/>
  <circle cx="166" cy="205" r="3.5" fill="#64748b"/>
  <circle cx="141" cy="180" r="3.5" fill="#64748b"/>
  <circle cx="141" cy="112" r="3.5" fill="#64748b"/>
  <circle cx="166" cy="87" r="3.5" fill="#64748b"/>
  <line x1="200" y1="146" x2="176" y2="120" stroke="#1e293b" stroke-width="7"/>
  <line x1="200" y1="146" x2="236" y2="112" stroke="#1e293b" stroke-width="6"/>
  <line x1="192" y1="154" x2="222" y2="102" stroke="#ef4444" stroke-width="3"/>
  <circle cx="200" cy="146" r="7" fill="#ef4444" stroke="#1e293b" stroke-width="3"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'clock');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 119, 'key', 'key', 'かぎ', 'kagi', '钥匙', 'home', '#eff6ff', '#dbeafe', '<g stroke-linecap="round" stroke-linejoin="round">
  <ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
  <rect x="158" y="140" width="158" height="20" rx="6" fill="#f59e0b" stroke="#78350f" stroke-width="4"/>
  <path d="M264 158 V184 H282 V166 H294 V178 H308 V158 Z" fill="#f59e0b" stroke="#78350f" stroke-width="4"/>
  <line x1="185" y1="147" x2="250" y2="147" stroke="#fde68a" stroke-width="4"/>
  <rect x="162" y="134" width="16" height="32" rx="4" fill="#d97706" stroke="#78350f" stroke-width="3.5"/>
  <circle cx="122" cy="150" r="36" fill="none" stroke="#78350f" stroke-width="26"/>
  <circle cx="122" cy="150" r="36" fill="none" stroke="#f59e0b" stroke-width="18"/>
  <path d="M98 124 A34 34 0 0 1 140 120" fill="none" stroke="#fde68a" stroke-width="4"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'key');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 120, 'box', 'box', 'はこ', 'hako', '箱子', 'home', '#eff6ff', '#dbeafe', '<g stroke-linecap="round" stroke-linejoin="round">
  <ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
  <rect x="98" y="118" width="168" height="126" fill="#f59e0b" stroke="#78350f" stroke-width="4"/>
  <polygon points="266,118 318,82 318,206 266,244" fill="#d97706" stroke="#78350f" stroke-width="4"/>
  <polygon points="98,118 150,82 318,82 266,118" fill="#fbbf24" stroke="#78350f" stroke-width="4"/>
  <polygon points="168,118 220,118 272,82 220,82" fill="#fef3c7" opacity=".9"/>
  <rect x="168" y="118" width="52" height="34" fill="#fef3c7" opacity=".9"/>
  <polyline points="168,152 176,156 184,151 194,156 204,151 212,156 220,151" fill="none" stroke="#d97706" stroke-width="2"/>
  <rect x="112" y="168" width="66" height="52" rx="3" fill="#f8fafc" stroke="#78350f" stroke-width="2.5"/>
  <line x1="120" y1="178" x2="120" y2="198" stroke="#1e293b" stroke-width="3"/>
  <line x1="127" y1="178" x2="127" y2="198" stroke="#1e293b" stroke-width="1.8"/>
  <line x1="133" y1="178" x2="133" y2="198" stroke="#1e293b" stroke-width="3"/>
  <line x1="141" y1="178" x2="141" y2="198" stroke="#1e293b" stroke-width="2"/>
  <line x1="148" y1="178" x2="148" y2="198" stroke="#1e293b" stroke-width="3.5"/>
  <line x1="156" y1="178" x2="156" y2="198" stroke="#1e293b" stroke-width="2"/>
  <polyline points="162,210 168,203 174,210" fill="none" stroke="#ef4444" stroke-width="2.5"/>
  <line x1="284" y1="152" x2="302" y2="140" stroke="#78350f" stroke-width="3"/>
  <line x1="284" y1="172" x2="302" y2="160" stroke="#78350f" stroke-width="3"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'box');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 121, 'basket', 'basket', 'かご', 'kago', '篮子', 'home', '#eff6ff', '#dbeafe', '<g stroke-linecap="round" stroke-linejoin="round">
  <ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
  <path d="M112 136 C112 48 288 48 288 136" fill="none" stroke="#78350f" stroke-width="16"/>
  <path d="M112 136 C112 48 288 48 288 136" fill="none" stroke="#d97706" stroke-width="9"/>
  <polygon points="82,142 318,142 298,242 102,242" fill="#f59e0b" stroke="#78350f" stroke-width="4"/>
  <line x1="88" y1="170" x2="312" y2="170" stroke="#b45309" stroke-width="4"/>
  <line x1="94" y1="198" x2="306" y2="198" stroke="#b45309" stroke-width="4"/>
  <line x1="99" y1="224" x2="301" y2="224" stroke="#b45309" stroke-width="4"/>
  <line x1="130" y1="144" x2="138" y2="240" stroke="#d97706" stroke-width="5"/>
  <line x1="178" y1="144" x2="181" y2="240" stroke="#d97706" stroke-width="5"/>
  <line x1="222" y1="144" x2="219" y2="240" stroke="#d97706" stroke-width="5"/>
  <line x1="270" y1="144" x2="262" y2="240" stroke="#d97706" stroke-width="5"/>
  <rect x="74" y="130" width="252" height="18" rx="9" fill="#b45309" stroke="#78350f" stroke-width="4"/>
  <path d="M130 132 L140 168 Q160 176 180 166 L192 132 Z" fill="#f8fafc" stroke="#78350f" stroke-width="3"/>
  <line x1="150" y1="135" x2="158" y2="170" stroke="#ef4444" stroke-width="4"/>
  <line x1="172" y1="135" x2="176" y2="169" stroke="#ef4444" stroke-width="4"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'basket');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 122, 'broom', 'broom', 'ほうき', 'houki', '扫帚', 'home', '#eff6ff', '#dbeafe', '<g stroke-linecap="round" stroke-linejoin="round">
  <ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
  <g transform="rotate(35 200 160)">
    <rect x="194" y="18" width="12" height="140" rx="6" fill="#d97706" stroke="#78350f" stroke-width="3.5"/>
    <rect x="191" y="14" width="18" height="12" rx="5" fill="#ef4444" stroke="#78350f" stroke-width="3"/>
    <path d="M174 170 L156 244 Q200 256 244 244 L226 170 Z" fill="#facc15" stroke="#78350f" stroke-width="4"/>
    <line x1="186" y1="174" x2="178" y2="246" stroke="#d97706" stroke-width="2.5"/>
    <line x1="200" y1="174" x2="200" y2="250" stroke="#d97706" stroke-width="2.5"/>
    <line x1="214" y1="174" x2="222" y2="246" stroke="#d97706" stroke-width="2.5"/>
    <rect x="172" y="150" width="56" height="22" rx="5" fill="#ef4444" stroke="#78350f" stroke-width="3.5"/>
    <line x1="180" y1="161" x2="220" y2="161" stroke="#fca5a5" stroke-width="3"/>
  </g>
  <path d="M262 222 L266 214 L270 222 L278 226 L270 230 L266 238 L262 230 L254 226 Z" fill="#94a3b8"/>
  <circle cx="292" cy="206" r="4" fill="#94a3b8"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'broom');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 123, 'bucket', 'bucket', 'バケツ', 'baketsu', '水桶', 'home', '#eff6ff', '#dbeafe', '<g stroke-linecap="round" stroke-linejoin="round">
  <ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
  <path d="M122 118 C122 36 278 36 278 118" fill="none" stroke="#475569" stroke-width="6"/>
  <rect x="178" y="50" width="44" height="13" rx="6" fill="#f59e0b" stroke="#78350f" stroke-width="3"/>
  <path d="M120 116 L136 238 Q200 248 264 238 L280 116 Z" fill="#3b82f6" stroke="#1e293b" stroke-width="4"/>
  <path d="M133 222 Q200 232 267 222 L264 238 Q200 248 136 238 Z" fill="#1d4ed8" stroke="#1e293b" stroke-width="3"/>
  <ellipse cx="200" cy="116" rx="80" ry="17" fill="#60a5fa" stroke="#1e293b" stroke-width="4"/>
  <ellipse cx="200" cy="117" rx="68" ry="11" fill="#bae6fd"/>
  <path d="M160 116 Q180 111 200 116" fill="none" stroke="#ffffff" stroke-width="3"/>
  <path d="M146 140 L156 205" stroke="#93c5fd" stroke-width="7"/>
  <circle cx="124" cy="120" r="5" fill="#cbd5e1" stroke="#1e293b" stroke-width="2.5"/>
  <circle cx="276" cy="120" r="5" fill="#cbd5e1" stroke="#1e293b" stroke-width="2.5"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'bucket');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 124, 'cup', 'cup', 'コップ', 'koppu', '杯子', 'home', '#eff6ff', '#dbeafe', '<g stroke-linecap="round" stroke-linejoin="round">
  <ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
  <path d="M240 112 C302 102 302 188 240 180" fill="none" stroke="#1e293b" stroke-width="22"/>
  <path d="M240 112 C302 102 302 188 240 180" fill="none" stroke="#ef4444" stroke-width="13"/>
  <path d="M112 86 H248 V214 C248 240 112 240 112 214 Z" fill="#ef4444" stroke="#1e293b" stroke-width="4"/>
  <path d="M114 204 C150 218 210 218 246 204 V216 C246 238 114 238 114 216 Z" fill="#b91c1c"/>
  <path d="M112 138 H248 V158 H112 Z" fill="#f8fafc"/>
  <path d="M180 170 C174 162 162 166 166 176 L180 189 L194 176 C198 166 186 162 180 170 Z" fill="#facc15" stroke="#78350f" stroke-width="2.5"/>
  <ellipse cx="180" cy="86" rx="68" ry="17" fill="#fca5a5" stroke="#1e293b" stroke-width="4"/>
  <ellipse cx="180" cy="87" rx="58" ry="12" fill="#78350f"/>
  <path d="M156 86 Q180 80 202 87" fill="none" stroke="#b45309" stroke-width="3"/>
  <path d="M158 62 C148 50 168 42 158 28" fill="none" stroke="#94a3b8" stroke-width="4"/>
  <path d="M196 62 C186 50 206 42 196 28" fill="none" stroke="#94a3b8" stroke-width="4"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'cup');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 125, 'plate', 'plate', 'お皿', 'osara', '盘子', 'home', '#eff6ff', '#dbeafe', '<g stroke-linecap="round" stroke-linejoin="round">
  <ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
  <ellipse cx="200" cy="212" rx="62" ry="10" fill="#cbd5e1" stroke="#94a3b8" stroke-width="2"/>
  <ellipse cx="200" cy="150" rx="128" ry="64" fill="#f8fafc" stroke="#1e293b" stroke-width="4"/>
  <ellipse cx="200" cy="148" rx="108" ry="50" fill="#dbeafe" stroke="#93c5fd" stroke-width="3"/>
  <ellipse cx="200" cy="148" rx="86" ry="36" fill="#ffffff" stroke="#bfdbfe" stroke-width="2.5"/>
  <circle cx="200" cy="103" r="3.5" fill="#3b82f6"/>
  <circle cx="200" cy="193" r="3.5" fill="#3b82f6"/>
  <circle cx="96" cy="148" r="3.5" fill="#3b82f6"/>
  <circle cx="304" cy="148" r="3.5" fill="#3b82f6"/>
  <circle cx="126" cy="116" r="3.5" fill="#3b82f6"/>
  <circle cx="274" cy="116" r="3.5" fill="#3b82f6"/>
  <circle cx="126" cy="180" r="3.5" fill="#3b82f6"/>
  <circle cx="274" cy="180" r="3.5" fill="#3b82f6"/>
  <path d="M96 132 A108 50 0 0 1 156 106" fill="none" stroke="#ffffff" stroke-width="5"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'plate');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 126, 'bowl', 'bowl', 'おわん', 'owan', '碗', 'home', '#eff6ff', '#dbeafe', '<g stroke-linecap="round" stroke-linejoin="round">
  <ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
  <rect x="168" y="228" width="64" height="14" rx="5" fill="#1d4ed8" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M94 112 C94 202 132 232 200 232 C268 232 306 202 306 112 Z" fill="#3b82f6" stroke="#1e293b" stroke-width="4"/>
  <path d="M106 160 C150 180 250 180 294 160 L288 178 C248 196 152 196 112 178 Z" fill="#dbeafe"/>
  <path d="M106 160 C150 180 250 180 294 160 L288 178 C248 196 152 196 112 178 Z" fill="none" stroke="#1e293b" stroke-width="2.5"/>
  <circle cx="152" cy="176" r="4" fill="#ef4444"/>
  <circle cx="200" cy="181" r="4" fill="#ef4444"/>
  <circle cx="248" cy="176" r="4" fill="#ef4444"/>
  <ellipse cx="200" cy="112" rx="106" ry="28" fill="#f8fafc" stroke="#1e293b" stroke-width="4"/>
  <ellipse cx="200" cy="114" rx="92" ry="19" fill="#cbd5e1" stroke="#64748b" stroke-width="2.5"/>
  <path d="M120 116 Q200 136 280 116" fill="none" stroke="#94a3b8" stroke-width="3"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'bowl');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 127, 'fork', 'fork', 'フォーク', 'fooku', '叉子', 'home', '#eff6ff', '#dbeafe', '<g stroke-linecap="round" stroke-linejoin="round">
  <ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
  <path d="M168 58 Q168 51 172 51 Q176 51 176 58 V106 H186.7 V58 Q186.7 51 190.7 51 Q194.7 51 194.7 58 V106 H205.3 V58 Q205.3 51 209.3 51 Q213.3 51 213.3 58 V106 H224 V58 Q224 51 228 51 Q232 51 232 58 V106 Q232 132 211 140 L215 226 Q215 248 200 248 Q185 248 185 226 L189 140 Q168 132 168 106 Z" fill="#cbd5e1" stroke="#334155" stroke-width="3.5"/>
  <line x1="196" y1="150" x2="194" y2="222" stroke="#f8fafc" stroke-width="3"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'fork');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 128, 'spoon', 'spoon', 'スプーン', 'supuun', '勺子', 'home', '#eff6ff', '#dbeafe', '<g stroke-linecap="round" stroke-linejoin="round">
  <ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
  <path d="M189 152 L185 226 Q185 248 200 248 Q215 248 215 226 L211 152 Z" fill="#cbd5e1" stroke="#334155" stroke-width="3.5"/>
  <ellipse cx="200" cy="102" rx="46" ry="60" fill="#cbd5e1" stroke="#334155" stroke-width="3.5"/>
  <ellipse cx="200" cy="102" rx="33" ry="46" fill="#94a3b8" stroke="#64748b" stroke-width="2"/>
  <ellipse cx="197" cy="100" rx="25" ry="37" fill="#e2e8f0"/>
  <path d="M182 82 Q176 104 184 122" fill="none" stroke="#ffffff" stroke-width="4"/>
  <line x1="196" y1="164" x2="194" y2="224" stroke="#f8fafc" stroke-width="3"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'spoon');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 129, 'knife', 'knife', 'ナイフ', 'naifu', '刀', 'home', '#eff6ff', '#dbeafe', '<g stroke-linecap="round" stroke-linejoin="round">
  <ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
  <path d="M142 102 H256 Q292 118 310 166 H142 Z" fill="#cbd5e1" stroke="#1e293b" stroke-width="4"/>
  <path d="M146 156 H302 L310 166 H146 Z" fill="#f8fafc"/>
  <line x1="146" y1="156" x2="302" y2="156" stroke="#94a3b8" stroke-width="2"/>
  <polygon points="162,110 192,110 178,148 162,148" fill="#f8fafc" opacity=".65"/>
  <path d="M130 110 L78 114 Q64 116 66 134 L70 154 Q72 168 88 166 L130 160 Z" fill="#78350f" stroke="#1e293b" stroke-width="4"/>
  <rect x="130" y="104" width="16" height="64" rx="3" fill="#64748b" stroke="#1e293b" stroke-width="3.5"/>
  <circle cx="86" cy="140" r="4" fill="#e2e8f0" stroke="#1e293b" stroke-width="2"/>
  <circle cx="110" cy="138" r="4" fill="#e2e8f0" stroke="#1e293b" stroke-width="2"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'knife');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 130, 'chopsticks', 'chopsticks', 'おはし', 'ohashi', '筷子', 'home', '#eff6ff', '#dbeafe', '<g stroke-linecap="round" stroke-linejoin="round">
  <ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
  <ellipse cx="200" cy="196" rx="108" ry="44" fill="#f8fafc" stroke="#1e293b" stroke-width="4"/>
  <ellipse cx="200" cy="196" rx="86" ry="30" fill="#e0f2fe" stroke="#bae6fd" stroke-width="2.5"/>
  <rect x="182" y="160" width="46" height="16" rx="7" transform="rotate(26 205 168)" fill="#3b82f6" stroke="#1e293b" stroke-width="3"/>
  <line x1="110" y1="74" x2="244" y2="139" stroke="#78350f" stroke-width="9"/>
  <line x1="110" y1="74" x2="244" y2="139" stroke="#d97706" stroke-width="5"/>
  <line x1="244" y1="139" x2="316" y2="174" stroke="#78350f" stroke-width="6"/>
  <line x1="244" y1="139" x2="316" y2="174" stroke="#92400e" stroke-width="3"/>
  <line x1="128" y1="82" x2="138" y2="87" stroke="#facc15" stroke-width="8"/>
  <line x1="96" y1="92" x2="230" y2="157" stroke="#78350f" stroke-width="9"/>
  <line x1="96" y1="92" x2="230" y2="157" stroke="#d97706" stroke-width="5"/>
  <line x1="230" y1="157" x2="302" y2="192" stroke="#78350f" stroke-width="6"/>
  <line x1="230" y1="157" x2="302" y2="192" stroke="#92400e" stroke-width="3"/>
  <line x1="114" y1="100" x2="124" y2="105" stroke="#facc15" stroke-width="8"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'chopsticks');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 131, 'pot', 'pot', 'なべ', 'nabe', '锅', 'home', '#eff6ff', '#dbeafe', '<g stroke-linecap="round" stroke-linejoin="round">
  <ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
  <path d="M168 62 C158 50 178 42 168 28" fill="none" stroke="#94a3b8" stroke-width="4"/>
  <path d="M232 62 C222 50 242 42 232 28" fill="none" stroke="#94a3b8" stroke-width="4"/>
  <rect x="184" y="70" width="32" height="16" rx="8" fill="#334155" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M98 118 C108 76 292 76 302 118 Z" fill="#f8fafc" stroke="#1e293b" stroke-width="4"/>
  <path d="M136 98 Q200 82 264 98" fill="none" stroke="#cbd5e1" stroke-width="4"/>
  <rect x="58" y="132" width="44" height="24" rx="12" fill="#334155" stroke="#1e293b" stroke-width="4"/>
  <rect x="298" y="132" width="44" height="24" rx="12" fill="#334155" stroke="#1e293b" stroke-width="4"/>
  <path d="M94 122 H306 V192 C306 230 94 230 94 192 Z" fill="#ef4444" stroke="#1e293b" stroke-width="4"/>
  <path d="M96 196 C120 224 280 224 304 196 C300 228 100 228 96 196 Z" fill="#991b1b"/>
  <path d="M94 122 H306 V192 C306 230 94 230 94 192 Z" fill="none" stroke="#1e293b" stroke-width="4"/>
  <rect x="90" y="116" width="220" height="14" rx="6" fill="#b91c1c" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M112 146 V186 Q112 204 132 212" fill="none" stroke="#fca5a5" stroke-width="6"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'pot');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 132, 'shirt', 'shirt', 'シャツ', 'shatsu', '衬衫', 'home', '#eff6ff', '#dbeafe', '<g stroke-linecap="round" stroke-linejoin="round">
  <ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
  <path d="M164 58 L136 70 L96 114 L124 138 L140 122 V244 H260 V122 L276 138 L304 114 L264 70 L236 58 Z" fill="#3b82f6" stroke="#1e293b" stroke-width="4"/>
  <path d="M164 58 Q200 48 236 58 L200 82 Z" fill="#bfdbfe" stroke="#1e293b" stroke-width="3"/>
  <polygon points="164,58 200,86 178,104 156,68" fill="#dbeafe" stroke="#1e293b" stroke-width="3.5"/>
  <polygon points="236,58 200,86 222,104 244,68" fill="#dbeafe" stroke="#1e293b" stroke-width="3.5"/>
  <line x1="106" y1="122" x2="130" y2="142" stroke="#1e293b" stroke-width="3"/>
  <line x1="294" y1="122" x2="270" y2="142" stroke="#1e293b" stroke-width="3"/>
  <line x1="200" y1="86" x2="200" y2="244" stroke="#1d4ed8" stroke-width="4"/>
  <line x1="193" y1="90" x2="193" y2="244" stroke="#93c5fd" stroke-width="1.5"/>
  <path d="M218 116 H244 V138 L231 146 L218 138 Z" fill="#60a5fa" stroke="#1e293b" stroke-width="2.5"/>
  <line x1="218" y1="124" x2="244" y2="124" stroke="#1e293b" stroke-width="2"/>
  <circle cx="200" cy="114" r="4.5" fill="#f8fafc" stroke="#1e293b" stroke-width="2"/>
  <circle cx="200" cy="140" r="4.5" fill="#f8fafc" stroke="#1e293b" stroke-width="2"/>
  <circle cx="200" cy="166" r="4.5" fill="#f8fafc" stroke="#1e293b" stroke-width="2"/>
  <circle cx="200" cy="192" r="4.5" fill="#f8fafc" stroke="#1e293b" stroke-width="2"/>
  <circle cx="200" cy="218" r="4.5" fill="#f8fafc" stroke="#1e293b" stroke-width="2"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'shirt');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 133, 'pants', 'pants', 'ズボン', 'zubon', '裤子', 'home', '#eff6ff', '#dbeafe', '<g stroke-linecap="round" stroke-linejoin="round">
  <ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
  <path d="M126 66 L120 122 L110 244 H180 L200 128 L220 244 H290 L280 122 L274 66 Z" fill="#3b82f6" stroke="#1e293b" stroke-width="4"/>
  <rect x="126" y="42" width="148" height="24" rx="4" fill="#1e3a8a" stroke="#1e293b" stroke-width="4"/>
  <rect x="148" y="40" width="8" height="26" rx="2" fill="#3b82f6" stroke="#1e293b" stroke-width="2.5"/>
  <rect x="244" y="40" width="8" height="26" rx="2" fill="#3b82f6" stroke="#1e293b" stroke-width="2.5"/>
  <circle cx="200" cy="54" r="4" fill="#facc15" stroke="#1e293b" stroke-width="2"/>
  <path d="M200 66 V84 Q200 100 186 104" fill="none" stroke="#1e293b" stroke-width="2.5"/>
  <path d="M126 72 Q146 88 124 108" fill="none" stroke="#1e293b" stroke-width="2.5"/>
  <path d="M274 72 Q254 88 276 108" fill="none" stroke="#1e293b" stroke-width="2.5"/>
  <line x1="126" y1="116" x2="118" y2="228" stroke="#93c5fd" stroke-width="2"/>
  <line x1="274" y1="116" x2="282" y2="228" stroke="#93c5fd" stroke-width="2"/>
  <rect x="110" y="232" width="70" height="12" fill="#1d4ed8" stroke="#1e293b" stroke-width="3"/>
  <rect x="220" y="232" width="70" height="12" fill="#1d4ed8" stroke="#1e293b" stroke-width="3"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'pants');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 134, 'skirt', 'skirt', 'スカート', 'sukaato', '裙子', 'home', '#eff6ff', '#dbeafe', '<g stroke-linecap="round" stroke-linejoin="round">
  <ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
  <path d="M138 84 L102 202 Q200 224 298 202 L262 84 Z" fill="#a855f7" stroke="#1e293b" stroke-width="4"/>
  <polygon points="166,86 146,208 172,211 182,86" fill="#c084fc" opacity=".55"/>
  <polygon points="218,86 228,211 254,208 234,86" fill="#c084fc" opacity=".55"/>
  <line x1="166" y1="86" x2="146" y2="208" stroke="#7e22ce" stroke-width="3"/>
  <line x1="200" y1="86" x2="200" y2="214" stroke="#7e22ce" stroke-width="3"/>
  <line x1="234" y1="86" x2="254" y2="208" stroke="#7e22ce" stroke-width="3"/>
  <path d="M110 193 Q200 214 290 193" fill="none" stroke="#e9d5ff" stroke-width="2.5" stroke-dasharray="5 4"/>
  <rect x="138" y="62" width="124" height="22" rx="5" fill="#7e22ce" stroke="#1e293b" stroke-width="4"/>
  <circle cx="200" cy="73" r="4" fill="#facc15" stroke="#1e293b" stroke-width="2"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'skirt');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 135, 'dress', 'dress', 'ワンピース', 'wanpiisu', '连衣裙', 'home', '#eff6ff', '#dbeafe', '<g stroke-linecap="round" stroke-linejoin="round">
  <ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
  <circle cx="148" cy="72" r="18" fill="#f472b6" stroke="#1e293b" stroke-width="3.5"/>
  <circle cx="252" cy="72" r="18" fill="#f472b6" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M166 126 L102 238 Q200 258 298 238 L234 126 Z" fill="#ec4899" stroke="#1e293b" stroke-width="4"/>
  <path d="M108 228 Q200 247 292 228 L298 238 Q200 258 102 238 Z" fill="#be185d"/>
  <path d="M166 126 L102 238 Q200 258 298 238 L234 126 Z" fill="none" stroke="#1e293b" stroke-width="4"/>
  <circle cx="160" cy="170" r="5" fill="#fce7f3"/>
  <circle cx="205" cy="166" r="5" fill="#fce7f3"/>
  <circle cx="244" cy="176" r="5" fill="#fce7f3"/>
  <circle cx="138" cy="206" r="5" fill="#fce7f3"/>
  <circle cx="182" cy="202" r="5" fill="#fce7f3"/>
  <circle cx="226" cy="206" r="5" fill="#fce7f3"/>
  <circle cx="264" cy="208" r="5" fill="#fce7f3"/>
  <path d="M158 54 L178 50 Q200 76 222 50 L242 54 L234 128 H166 Z" fill="#ec4899" stroke="#1e293b" stroke-width="4"/>
  <path d="M178 50 Q200 76 222 50" fill="none" stroke="#fbcfe8" stroke-width="4"/>
  <path d="M164 122 H236 L240 140 H160 Z" fill="#facc15" stroke="#1e293b" stroke-width="3"/>
  <path d="M195 131 L182 122 L182 140 Z" fill="#facc15" stroke="#1e293b" stroke-width="2"/>
  <path d="M205 131 L218 122 L218 140 Z" fill="#facc15" stroke="#1e293b" stroke-width="2"/>
  <circle cx="200" cy="131" r="5" fill="#eab308" stroke="#1e293b" stroke-width="2"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'dress');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 136, 'coat', 'coat', 'コート', 'kooto', '外套', 'home', '#eff6ff', '#dbeafe', '<g stroke-linecap="round" stroke-linejoin="round">
  <ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
  <path d="M158 54 L132 66 L100 176 L128 186 L140 152 L134 246 H266 L260 152 L272 186 L300 176 L268 66 L242 54 Z" fill="#f59e0b" stroke="#1e293b" stroke-width="4"/>
  <line x1="200" y1="108" x2="200" y2="246" stroke="#92400e" stroke-width="4"/>
  <polygon points="166,52 200,116 172,132 148,72" fill="#d97706" stroke="#1e293b" stroke-width="3.5"/>
  <polygon points="234,52 200,116 228,132 252,72" fill="#d97706" stroke="#1e293b" stroke-width="3.5"/>
  <polyline points="166,52 176,78 156,74" fill="none" stroke="#1e293b" stroke-width="2.5"/>
  <polyline points="234,52 224,78 244,74" fill="none" stroke="#1e293b" stroke-width="2.5"/>
  <rect x="138" y="146" width="124" height="18" fill="#78350f" stroke="#1e293b" stroke-width="3"/>
  <rect x="186" y="143" width="28" height="24" rx="3" fill="#facc15" stroke="#1e293b" stroke-width="3"/>
  <rect x="194" y="150" width="12" height="10" fill="#78350f"/>
  <circle cx="182" cy="182" r="4.5" fill="#78350f" stroke="#1e293b" stroke-width="2"/>
  <circle cx="218" cy="182" r="4.5" fill="#78350f" stroke="#1e293b" stroke-width="2"/>
  <circle cx="182" cy="224" r="4.5" fill="#78350f" stroke="#1e293b" stroke-width="2"/>
  <circle cx="218" cy="224" r="4.5" fill="#78350f" stroke="#1e293b" stroke-width="2"/>
  <rect x="148" y="196" width="34" height="10" rx="2" fill="#d97706" stroke="#1e293b" stroke-width="2.5"/>
  <rect x="218" y="196" width="34" height="10" rx="2" fill="#d97706" stroke="#1e293b" stroke-width="2.5"/>
  <line x1="106" y1="168" x2="130" y2="178" stroke="#78350f" stroke-width="4"/>
  <line x1="294" y1="168" x2="270" y2="178" stroke="#78350f" stroke-width="4"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'coat');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 137, 'hat', 'hat', 'ぼうし', 'boushi', '帽子', 'home', '#eff6ff', '#dbeafe', '<g stroke-linecap="round" stroke-linejoin="round">
  <ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
  <ellipse cx="200" cy="188" rx="132" ry="32" fill="#92400e" stroke="#1e293b" stroke-width="4"/>
  <ellipse cx="200" cy="181" rx="132" ry="30" fill="#b45309" stroke="#1e293b" stroke-width="4"/>
  <ellipse cx="200" cy="181" rx="116" ry="23" fill="none" stroke="#78350f" stroke-width="2" stroke-dasharray="6 5"/>
  <path d="M132 180 L142 96 Q146 78 168 82 L200 90 L232 82 Q254 78 258 96 L268 180 Z" fill="#d97706" stroke="#1e293b" stroke-width="4"/>
  <path d="M135 152 Q200 166 265 152 L268 178 Q200 192 132 178 Z" fill="#1e293b" stroke="#1e293b" stroke-width="3"/>
  <path d="M145 158 Q200 170 255 158" fill="none" stroke="#475569" stroke-width="3"/>
  <polygon points="138,156 122,134 128,166" fill="#ef4444" stroke="#1e293b" stroke-width="2.5"/>
  <path d="M156 98 L150 138" stroke="#fbbf24" stroke-width="5"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'hat');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 138, 'shoes', 'shoes', 'くつ', 'kutsu', '鞋子', 'home', '#eff6ff', '#dbeafe', '<g stroke-linecap="round" stroke-linejoin="round">
  <ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
  <g transform="translate(-28 -18)">
    <path d="M96 204 H262 Q278 204 278 218 Q278 230 262 230 H104 Q92 230 92 218 Z" fill="#e2e8f0" stroke="#1e293b" stroke-width="3.5"/>
    <path d="M98 204 L102 156 Q104 146 116 148 L142 156 L188 180 L246 190 Q268 192 270 204 Z" fill="#dc2626" stroke="#1e293b" stroke-width="3.5"/>
    <path d="M232 189 Q266 190 270 204 H226 Z" fill="#f8fafc" stroke="#1e293b" stroke-width="2.5"/>
    <path d="M102 156 L98 144 L112 146 L116 152 Z" fill="#facc15" stroke="#1e293b" stroke-width="2.5"/>
    <line x1="146" y1="164" x2="164" y2="158" stroke="#f8fafc" stroke-width="4"/>
    <line x1="158" y1="172" x2="176" y2="166" stroke="#f8fafc" stroke-width="4"/>
    <line x1="170" y1="180" x2="188" y2="174" stroke="#f8fafc" stroke-width="4"/>
  </g>
  <path d="M130 218 H296 Q312 218 312 232 Q312 244 296 244 H138 Q126 244 126 232 Z" fill="#ffffff" stroke="#1e293b" stroke-width="4"/>
  <line x1="132" y1="232" x2="306" y2="232" stroke="#cbd5e1" stroke-width="3"/>
  <path d="M132 218 L136 170 Q138 160 150 162 L176 170 L222 194 L280 204 Q300 206 300 218 Z" fill="#ef4444" stroke="#1e293b" stroke-width="4"/>
  <path d="M266 203 Q300 204 300 218 H260 Z" fill="#f8fafc" stroke="#1e293b" stroke-width="2.5"/>
  <path d="M136 170 L132 158 L146 160 L150 166 Z" fill="#facc15" stroke="#1e293b" stroke-width="2.5"/>
  <path d="M168 204 Q196 188 224 204" fill="none" stroke="#ffffff" stroke-width="4"/>
  <line x1="180" y1="178" x2="198" y2="172" stroke="#f8fafc" stroke-width="4"/>
  <line x1="192" y1="186" x2="210" y2="180" stroke="#f8fafc" stroke-width="4"/>
  <line x1="204" y1="194" x2="222" y2="188" stroke="#f8fafc" stroke-width="4"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'shoes');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 139, 'socks', 'socks', 'くつした', 'kutsushita', '袜子', 'home', '#eff6ff', '#dbeafe', '<g stroke-linecap="round" stroke-linejoin="round">
  <ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
  <g transform="translate(-26 -14)">
    <path d="M130 66 H182 V142 Q182 154 194 160 L238 184 Q252 192 244 206 Q236 220 218 214 L156 184 Q130 172 130 146 Z" fill="#14b8a6" stroke="#1e293b" stroke-width="3.5"/>
    <path d="M130 140 Q156 140 166 174 L156 184 Q130 172 130 146 Z" fill="#0f766e"/>
    <path d="M218 170 L238 184 Q252 192 244 206 Q236 220 218 214 L206 208 Z" fill="#f8fafc" stroke="#1e293b" stroke-width="2.5"/>
    <rect x="130" y="66" width="52" height="22" fill="#f8fafc" stroke="#1e293b" stroke-width="3"/>
    <rect x="131" y="92" width="50" height="10" fill="#facc15"/>
  </g>
  <path d="M178 82 H230 V158 Q230 170 242 176 L286 200 Q300 208 292 222 Q284 236 266 230 L204 200 Q178 188 178 162 Z" fill="#14b8a6" stroke="#1e293b" stroke-width="4"/>
  <path d="M178 156 Q204 156 214 190 L204 200 Q178 188 178 162 Z" fill="#0f766e"/>
  <path d="M266 186 L286 200 Q300 208 292 222 Q284 236 266 230 L254 224 Z" fill="#f8fafc" stroke="#1e293b" stroke-width="2.5"/>
  <rect x="178" y="82" width="52" height="22" fill="#f8fafc" stroke="#1e293b" stroke-width="3"/>
  <rect x="179" y="108" width="50" height="10" fill="#facc15"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'socks');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 140, 'gloves', 'gloves', 'てぶくろ', 'tebukuro', '手套', 'home', '#eff6ff', '#dbeafe', '<g stroke-linecap="round" stroke-linejoin="round">
  <ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
  <g>
    <path d="M108 194 L106 146 L84 130 Q76 124 80 116 Q84 108 94 114 L110 126 L108 92 Q108 82 114 82 Q120 82 120 92 V122 H126 V82 Q126 72 132 72 Q138 72 138 82 V122 H144 V86 Q144 76 150 76 Q156 76 156 86 V126 H162 V102 Q162 92 168 92 Q174 92 174 102 V156 Q174 180 168 194 Z" fill="#ef4444" stroke="#1e293b" stroke-width="3.5"/>
    <path d="M140 146 C135 139 125 143 128 151 L140 162 L152 151 C155 143 145 139 140 146 Z" fill="#facc15" stroke="#991b1b" stroke-width="2"/>
    <rect x="102" y="190" width="72" height="34" rx="8" fill="#f8fafc" stroke="#1e293b" stroke-width="3.5"/>
    <line x1="116" y1="195" x2="116" y2="219" stroke="#cbd5e1" stroke-width="2.5"/>
    <line x1="130" y1="195" x2="130" y2="219" stroke="#cbd5e1" stroke-width="2.5"/>
    <line x1="144" y1="195" x2="144" y2="219" stroke="#cbd5e1" stroke-width="2.5"/>
    <line x1="158" y1="195" x2="158" y2="219" stroke="#cbd5e1" stroke-width="2.5"/>
  </g>
  <g transform="translate(400 0) scale(-1 1)">
    <path d="M108 194 L106 146 L84 130 Q76 124 80 116 Q84 108 94 114 L110 126 L108 92 Q108 82 114 82 Q120 82 120 92 V122 H126 V82 Q126 72 132 72 Q138 72 138 82 V122 H144 V86 Q144 76 150 76 Q156 76 156 86 V126 H162 V102 Q162 92 168 92 Q174 92 174 102 V156 Q174 180 168 194 Z" fill="#ef4444" stroke="#1e293b" stroke-width="3.5"/>
    <path d="M140 146 C135 139 125 143 128 151 L140 162 L152 151 C155 143 145 139 140 146 Z" fill="#facc15" stroke="#991b1b" stroke-width="2"/>
    <rect x="102" y="190" width="72" height="34" rx="8" fill="#f8fafc" stroke="#1e293b" stroke-width="3.5"/>
    <line x1="116" y1="195" x2="116" y2="219" stroke="#cbd5e1" stroke-width="2.5"/>
    <line x1="130" y1="195" x2="130" y2="219" stroke="#cbd5e1" stroke-width="2.5"/>
    <line x1="144" y1="195" x2="144" y2="219" stroke="#cbd5e1" stroke-width="2.5"/>
    <line x1="158" y1="195" x2="158" y2="219" stroke="#cbd5e1" stroke-width="2.5"/>
  </g>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'gloves');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 141, 'scarf', 'scarf', 'マフラー', 'mafuraa', '围巾', 'home', '#eff6ff', '#dbeafe', '<g stroke-linecap="round" stroke-linejoin="round">
  <ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
  <line x1="144" y1="226" x2="142" y2="246" stroke="#1e293b" stroke-width="5"/>
  <line x1="156" y1="228" x2="155" y2="248" stroke="#1e293b" stroke-width="5"/>
  <line x1="168" y1="229" x2="168" y2="248" stroke="#1e293b" stroke-width="5"/>
  <line x1="180" y1="230" x2="181" y2="246" stroke="#1e293b" stroke-width="5"/>
  <line x1="144" y1="226" x2="142" y2="245" stroke="#ef4444" stroke-width="2.5"/>
  <line x1="156" y1="228" x2="155" y2="247" stroke="#ef4444" stroke-width="2.5"/>
  <line x1="168" y1="229" x2="168" y2="247" stroke="#ef4444" stroke-width="2.5"/>
  <line x1="180" y1="230" x2="181" y2="245" stroke="#ef4444" stroke-width="2.5"/>
  <line x1="220" y1="204" x2="221" y2="222" stroke="#1e293b" stroke-width="5"/>
  <line x1="232" y1="202" x2="234" y2="220" stroke="#1e293b" stroke-width="5"/>
  <line x1="244" y1="200" x2="247" y2="218" stroke="#1e293b" stroke-width="5"/>
  <line x1="255" y1="198" x2="259" y2="216" stroke="#1e293b" stroke-width="5"/>
  <line x1="220" y1="204" x2="221" y2="221" stroke="#dc2626" stroke-width="2.5"/>
  <line x1="232" y1="202" x2="234" y2="219" stroke="#dc2626" stroke-width="2.5"/>
  <line x1="244" y1="200" x2="247" y2="217" stroke="#dc2626" stroke-width="2.5"/>
  <line x1="255" y1="198" x2="259" y2="215" stroke="#dc2626" stroke-width="2.5"/>
  <path d="M148 106 L138 226 L188 232 L196 102 Z" fill="#ef4444" stroke="#1e293b" stroke-width="4"/>
  <path d="M146 138 L192 143 L190 158 L144 153 Z" fill="#facc15"/>
  <path d="M143 176 L190 181 L189 194 L142 189 Z" fill="#facc15"/>
  <path d="M206 100 L214 208 L262 200 L252 96 Z" fill="#dc2626" stroke="#1e293b" stroke-width="4"/>
  <path d="M210 128 L255 122 L257 136 L211 142 Z" fill="#facc15"/>
  <path d="M212 162 L258 156 L260 168 L213 174 Z" fill="#f8fafc"/>
  <path d="M116 78 Q200 40 284 78 L274 118 Q200 88 126 118 Z" fill="#ef4444" stroke="#1e293b" stroke-width="4"/>
  <path d="M138 92 Q200 70 262 92" fill="none" stroke="#b91c1c" stroke-width="4"/>
  <path d="M150 76 L156 82 L162 76" fill="none" stroke="#fca5a5" stroke-width="2.5"/>
  <path d="M194 66 L200 72 L206 66" fill="none" stroke="#fca5a5" stroke-width="2.5"/>
  <path d="M238 76 L244 82 L250 76" fill="none" stroke="#fca5a5" stroke-width="2.5"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'scarf');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 142, 'tie', 'tie', 'ネクタイ', 'nekutai', '领带', 'home', '#eff6ff', '#dbeafe', '<g stroke-linecap="round" stroke-linejoin="round">
  <ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
  <path d="M172 62 Q200 38 228 62" fill="none" stroke="#991b1b" stroke-width="8"/>
  <path d="M156 42 L182 68 L172 82 L142 52 Z" fill="#dbeafe" stroke="#1e293b" stroke-width="3"/>
  <path d="M244 42 L218 68 L228 82 L258 52 Z" fill="#dbeafe" stroke="#1e293b" stroke-width="3"/>
  <path d="M184 94 L160 206 L200 248 L240 206 L216 94 Z" fill="#e11d48"/>
  <path d="M176 138 L224 122 L228 140 L172 158 Z" fill="#facc15"/>
  <path d="M168 176 L234 154 L238 172 L164 194 Z" fill="#facc15"/>
  <path d="M162 208 L200 194 L214 218 L200 236 L178 220 Z" fill="#facc15"/>
  <path d="M184 94 L160 206 L200 248 L240 206 L216 94 Z" fill="none" stroke="#1e293b" stroke-width="4"/>
  <polygon points="178,54 222,54 230,82 200,102 170,82" fill="#be123c" stroke="#1e293b" stroke-width="4"/>
  <line x1="188" y1="62" x2="184" y2="80" stroke="#fb7185" stroke-width="3"/>
  <path d="M192 100 L200 114 L208 100" fill="#e11d48" stroke="#1e293b" stroke-width="2.5"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'tie');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 143, 'glasses', 'glasses', 'めがね', 'megane', '眼镜', 'home', '#eff6ff', '#dbeafe', '<g stroke-linecap="round" stroke-linejoin="round">
  <ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
  <path d="M86 142 L56 110 Q50 104 46 112 L42 122" fill="none" stroke="#78350f" stroke-width="7"/>
  <path d="M314 142 L344 110 Q350 104 354 112 L358 122" fill="none" stroke="#78350f" stroke-width="7"/>
  <circle cx="132" cy="156" r="54" fill="#bae6fd" fill-opacity=".65" stroke="#1e293b" stroke-width="7"/>
  <circle cx="268" cy="156" r="54" fill="#bae6fd" fill-opacity=".65" stroke="#1e293b" stroke-width="7"/>
  <path d="M186 148 Q200 134 214 148" fill="none" stroke="#1e293b" stroke-width="7"/>
  <ellipse cx="186" cy="168" rx="4" ry="8" transform="rotate(20 186 168)" fill="#f8fafc" stroke="#64748b" stroke-width="2"/>
  <ellipse cx="214" cy="168" rx="4" ry="8" transform="rotate(-20 214 168)" fill="#f8fafc" stroke="#64748b" stroke-width="2"/>
  <path d="M106 176 L138 128" stroke="#ffffff" stroke-width="8" opacity=".8"/>
  <path d="M124 186 L150 146" stroke="#ffffff" stroke-width="4" opacity=".7"/>
  <path d="M242 176 L274 128" stroke="#ffffff" stroke-width="8" opacity=".8"/>
  <path d="M260 186 L286 146" stroke="#ffffff" stroke-width="4" opacity=".7"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'glasses');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 144, 'watch', 'watch', 'うでどけい', 'udedokei', '手表', 'home', '#eff6ff', '#dbeafe', '<g stroke-linecap="round" stroke-linejoin="round">
  <ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
  <path d="M168 88 L164 38 Q164 28 176 28 H224 Q236 28 236 38 L232 88 Z" fill="#78350f" stroke="#1e293b" stroke-width="4"/>
  <path d="M168 212 L166 244 Q166 250 176 250 H224 Q234 250 234 244 L232 212 Z" fill="#78350f" stroke="#1e293b" stroke-width="4"/>
  <line x1="174" y1="80" x2="171" y2="40" stroke="#d97706" stroke-width="2" stroke-dasharray="4 3"/>
  <line x1="226" y1="80" x2="229" y2="40" stroke="#d97706" stroke-width="2" stroke-dasharray="4 3"/>
  <circle cx="200" cy="222" r="3" fill="#1e293b"/>
  <circle cx="200" cy="233" r="3" fill="#1e293b"/>
  <rect x="162" y="238" width="76" height="14" rx="4" fill="none" stroke="#f59e0b" stroke-width="4"/>
  <rect x="156" y="82" width="88" height="18" rx="6" fill="#94a3b8" stroke="#1e293b" stroke-width="3"/>
  <rect x="156" y="200" width="88" height="18" rx="6" fill="#94a3b8" stroke="#1e293b" stroke-width="3"/>
  <rect x="258" y="140" width="14" height="20" rx="4" fill="#f59e0b" stroke="#1e293b" stroke-width="3"/>
  <circle cx="200" cy="150" r="64" fill="#3b82f6" stroke="#1e293b" stroke-width="4"/>
  <circle cx="200" cy="150" r="50" fill="#f8fafc" stroke="#1d4ed8" stroke-width="3"/>
  <line x1="200" y1="106" x2="200" y2="116" stroke="#1e293b" stroke-width="4"/>
  <line x1="200" y1="184" x2="200" y2="194" stroke="#1e293b" stroke-width="4"/>
  <line x1="156" y1="150" x2="166" y2="150" stroke="#1e293b" stroke-width="4"/>
  <line x1="234" y1="150" x2="244" y2="150" stroke="#1e293b" stroke-width="4"/>
  <circle cx="231" cy="119" r="2.5" fill="#64748b"/>
  <circle cx="169" cy="119" r="2.5" fill="#64748b"/>
  <circle cx="231" cy="181" r="2.5" fill="#64748b"/>
  <circle cx="169" cy="181" r="2.5" fill="#64748b"/>
  <line x1="200" y1="150" x2="200" y2="122" stroke="#1e293b" stroke-width="5"/>
  <line x1="200" y1="150" x2="222" y2="162" stroke="#1e293b" stroke-width="4"/>
  <line x1="200" y1="150" x2="188" y2="116" stroke="#ef4444" stroke-width="2.5"/>
  <circle cx="200" cy="150" r="5" fill="#3b82f6" stroke="#1e293b" stroke-width="2.5"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'watch');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 145, 'bag', 'bag', 'かばん', 'kaban', '包', 'home', '#eff6ff', '#dbeafe', '<g stroke-linecap="round" stroke-linejoin="round">
  <ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
  <path d="M142 118 C142 46 258 46 258 118" fill="none" stroke="#1e293b" stroke-width="16"/>
  <path d="M142 118 C142 46 258 46 258 118" fill="none" stroke="#be185d" stroke-width="9"/>
  <path d="M100 112 H300 L314 238 Q316 246 306 246 H94 Q84 246 86 238 Z" fill="#ec4899" stroke="#1e293b" stroke-width="4"/>
  <path d="M104 132 L96 228" stroke="#fbcfe8" stroke-width="2.5" stroke-dasharray="5 4"/>
  <path d="M296 132 L304 228" stroke="#fbcfe8" stroke-width="2.5" stroke-dasharray="5 4"/>
  <rect x="142" y="152" width="116" height="68" rx="12" fill="#f472b6" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M142 164 Q200 184 258 164 V152 H142 Z" fill="#fbcfe8" stroke="#1e293b" stroke-width="3"/>
  <circle cx="200" cy="172" r="6" fill="#facc15" stroke="#1e293b" stroke-width="2.5"/>
  <rect x="96" y="108" width="208" height="14" rx="6" fill="#be185d" stroke="#1e293b" stroke-width="3.5"/>
  <circle cx="142" cy="124" r="6" fill="#facc15" stroke="#1e293b" stroke-width="2.5"/>
  <circle cx="258" cy="124" r="6" fill="#facc15" stroke="#1e293b" stroke-width="2.5"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'bag');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 146, 'umbrella', 'umbrella', 'かさ', 'kasa', '雨伞', 'home', '#eff6ff', '#dbeafe', '<g stroke-linecap="round" stroke-linejoin="round">
  <ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
  <path d="M58 144 C58 52 342 52 342 144 Q314 124 285 144 Q257 124 228 144 Q200 124 172 144 Q143 124 115 144 Q86 124 58 144 Z" fill="#ef4444"/>
  <path d="M200 50 C160 66 128 100 115 144 Q143 124 172 144 C176 110 186 78 200 50 Z" fill="#facc15"/>
  <path d="M200 50 C214 78 224 110 228 144 Q257 124 285 144 C272 100 240 66 200 50 Z" fill="#facc15"/>
  <path d="M200 50 C140 54 82 88 58 144 Q86 124 115 144 Q143 124 172 144 Q200 124 228 144 Q257 124 285 144 Q314 124 342 144 C318 88 260 54 200 50 Z" fill="none" stroke="#1e293b" stroke-width="4"/>
  <path d="M200 50 C160 66 128 100 115 144" fill="none" stroke="#1e293b" stroke-width="2.5"/>
  <path d="M200 50 C186 78 176 110 172 144" fill="none" stroke="#1e293b" stroke-width="2.5"/>
  <path d="M200 50 C214 78 224 110 228 144" fill="none" stroke="#1e293b" stroke-width="2.5"/>
  <path d="M200 50 C240 66 272 100 285 144" fill="none" stroke="#1e293b" stroke-width="2.5"/>
  <line x1="200" y1="28" x2="200" y2="50" stroke="#1e293b" stroke-width="5"/>
  <circle cx="200" cy="28" r="5" fill="#f59e0b" stroke="#1e293b" stroke-width="3"/>
  <line x1="200" y1="136" x2="200" y2="238" stroke="#1e293b" stroke-width="7"/>
  <line x1="200" y1="136" x2="200" y2="238" stroke="#94a3b8" stroke-width="3.5"/>
  <path d="M200 236 V242 C200 254 174 254 174 242" fill="none" stroke="#1e293b" stroke-width="11"/>
  <path d="M200 236 V242 C200 254 174 254 174 242" fill="none" stroke="#b45309" stroke-width="6"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'umbrella');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 147, 'pillow', 'pillow', 'まくら', 'makura', '枕头', 'home', '#eff6ff', '#dbeafe', '<g stroke-linecap="round" stroke-linejoin="round">
  <ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
  <path d="M84 96 Q72 84 84 76 Q140 66 200 72 Q260 66 316 76 Q328 84 316 96 Q324 148 316 200 Q328 212 316 220 Q260 230 200 224 Q140 230 84 220 Q72 212 84 200 Q76 148 84 96 Z" fill="#f8fafc"/>
  <path d="M92 184 Q150 202 200 198 Q250 202 308 184 L304 200 Q310 204 302 208 Q252 216 200 211 Q148 216 98 208 Q90 204 96 196 Z" fill="#e2e8f0" opacity=".85"/>
  <path d="M84 96 Q72 84 84 76 Q140 66 200 72 Q260 66 316 76 Q328 84 316 96 Q324 148 316 200 Q328 212 316 220 Q260 230 200 224 Q140 230 84 220 Q72 212 84 200 Q76 148 84 96 Z" fill="none" stroke="#1e293b" stroke-width="4"/>
  <path d="M96 100 Q90 92 98 88 Q148 80 200 85 Q252 80 302 88 Q310 92 304 100 Q310 148 304 196 Q310 204 302 208 Q252 216 200 211 Q148 216 98 208 Q90 204 96 196 Q90 148 96 100 Z" fill="none" stroke="#cbd5e1" stroke-width="2.5" stroke-dasharray="6 5"/>
  <path d="M168 142 Q200 160 232 142" fill="none" stroke="#cbd5e1" stroke-width="3.5"/>
  <path d="M168 142 L158 136" stroke="#cbd5e1" stroke-width="2.5"/>
  <path d="M232 142 L242 136" stroke="#cbd5e1" stroke-width="2.5"/>
  <path d="M88 82 L102 94" stroke="#cbd5e1" stroke-width="2.5"/>
  <path d="M312 82 L298 94" stroke="#cbd5e1" stroke-width="2.5"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'pillow');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 148, 'blanket', 'blanket', 'ブランケット', 'buranketto', '毯子', 'home', '#eff6ff', '#dbeafe', '<g stroke-linecap="round" stroke-linejoin="round">
  <ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
  <line x1="116" y1="240" x2="116" y2="254" stroke="#1e293b" stroke-width="5"/>
  <line x1="136" y1="240" x2="136" y2="254" stroke="#1e293b" stroke-width="5"/>
  <line x1="156" y1="240" x2="156" y2="254" stroke="#1e293b" stroke-width="5"/>
  <line x1="176" y1="240" x2="176" y2="254" stroke="#1e293b" stroke-width="5"/>
  <line x1="196" y1="240" x2="196" y2="254" stroke="#1e293b" stroke-width="5"/>
  <line x1="216" y1="240" x2="216" y2="254" stroke="#1e293b" stroke-width="5"/>
  <line x1="236" y1="240" x2="236" y2="254" stroke="#1e293b" stroke-width="5"/>
  <line x1="256" y1="240" x2="256" y2="254" stroke="#1e293b" stroke-width="5"/>
  <line x1="276" y1="240" x2="276" y2="254" stroke="#1e293b" stroke-width="5"/>
  <line x1="116" y1="240" x2="116" y2="253" stroke="#f97316" stroke-width="2.5"/>
  <line x1="136" y1="240" x2="136" y2="253" stroke="#f97316" stroke-width="2.5"/>
  <line x1="156" y1="240" x2="156" y2="253" stroke="#f97316" stroke-width="2.5"/>
  <line x1="176" y1="240" x2="176" y2="253" stroke="#f97316" stroke-width="2.5"/>
  <line x1="196" y1="240" x2="196" y2="253" stroke="#f97316" stroke-width="2.5"/>
  <line x1="216" y1="240" x2="216" y2="253" stroke="#f97316" stroke-width="2.5"/>
  <line x1="236" y1="240" x2="236" y2="253" stroke="#f97316" stroke-width="2.5"/>
  <line x1="256" y1="240" x2="256" y2="253" stroke="#f97316" stroke-width="2.5"/>
  <line x1="276" y1="240" x2="276" y2="253" stroke="#f97316" stroke-width="2.5"/>
  <rect x="98" y="158" width="204" height="84" rx="14" fill="#ea580c"/>
  <path d="M98 158 V130 Q98 108 122 108 H278 Q302 108 302 130 V166 Q200 184 98 166 Z" fill="#f97316"/>
  <rect x="142" y="110" width="18" height="130" fill="#fdba74" opacity=".65"/>
  <rect x="212" y="110" width="18" height="130" fill="#fdba74" opacity=".65"/>
  <rect x="100" y="126" width="200" height="14" fill="#ef4444" opacity=".55"/>
  <rect x="100" y="192" width="200" height="14" fill="#ef4444" opacity=".55"/>
  <rect x="100" y="220" width="200" height="10" fill="#fed7aa" opacity=".7"/>
  <rect x="98" y="158" width="204" height="84" rx="14" fill="none" stroke="#1e293b" stroke-width="4"/>
  <path d="M98 158 V130 Q98 108 122 108 H278 Q302 108 302 130 V166 Q200 184 98 166 Z" fill="none" stroke="#1e293b" stroke-width="4"/>
  <path d="M100 130 Q122 146 122 166" fill="none" stroke="#9a3412" stroke-width="3"/>
  <path d="M102 178 Q118 184 118 202" fill="none" stroke="#7c2d12" stroke-width="3"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'blanket');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 149, 'towel', 'towel', 'タオル', 'taoru', '毛巾', 'home', '#eff6ff', '#dbeafe', '<g stroke-linecap="round" stroke-linejoin="round">
  <ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
  <circle cx="88" cy="72" r="10" fill="#64748b" stroke="#1e293b" stroke-width="3.5"/>
  <circle cx="312" cy="72" r="10" fill="#64748b" stroke="#1e293b" stroke-width="3.5"/>
  <rect x="82" y="67" width="236" height="10" rx="5" fill="#cbd5e1" stroke="#1e293b" stroke-width="3"/>
  <path d="M136 74 H276 V196 Q206 208 136 196 Z" fill="#0f766e" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M118 74 H258 V232 Q188 244 118 232 Z" fill="#14b8a6"/>
  <path d="M164 88 V192" stroke="#0d9488" stroke-width="5" opacity=".6"/>
  <path d="M214 88 V192" stroke="#5eead4" stroke-width="4" opacity=".6"/>
  <line x1="138" y1="112" x2="238" y2="112" stroke="#5eead4" stroke-width="3" stroke-dasharray="4 6"/>
  <line x1="138" y1="142" x2="238" y2="142" stroke="#5eead4" stroke-width="3" stroke-dasharray="4 6"/>
  <line x1="138" y1="170" x2="238" y2="170" stroke="#5eead4" stroke-width="3" stroke-dasharray="4 6"/>
  <path d="M120 196 H256 V210 H120 Z" fill="#f8fafc"/>
  <path d="M120 216 H256 V224 H120 Z" fill="#99f6e4"/>
  <path d="M118 74 H258 V232 Q188 244 118 232 Z" fill="none" stroke="#1e293b" stroke-width="4"/>
  <path d="M118 74 Q188 64 258 74 L258 88 Q188 78 118 88 Z" fill="#2dd4bf" stroke="#1e293b" stroke-width="3"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'towel');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 150, 'toothbrush', 'toothbrush', '歯ブラシ', 'haburashi', '牙刷', 'home', '#eff6ff', '#dbeafe', '<g stroke-linecap="round" stroke-linejoin="round">
  <ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
  <g transform="rotate(-38 200 150)">
    <path d="M186 246 Q180 246 182 228 L190 150 Q192 132 196 118 H204 Q208 132 210 150 L218 228 Q220 246 214 246 Z" fill="#14b8a6" stroke="#1e293b" stroke-width="4"/>
    <path d="M186 220 L192 162 H208 L214 220 Q200 226 186 220 Z" fill="#0f766e"/>
    <line x1="190" y1="176" x2="210" y2="176" stroke="#5eead4" stroke-width="3"/>
    <line x1="189" y1="190" x2="211" y2="190" stroke="#5eead4" stroke-width="3"/>
    <line x1="188" y1="204" x2="212" y2="204" stroke="#5eead4" stroke-width="3"/>
    <rect x="194" y="96" width="12" height="28" rx="5" fill="#14b8a6" stroke="#1e293b" stroke-width="3.5"/>
    <rect x="166" y="50" width="22" height="48" rx="5" fill="#f8fafc" stroke="#1e293b" stroke-width="3"/>
    <line x1="172" y1="54" x2="172" y2="94" stroke="#93c5fd" stroke-width="3"/>
    <line x1="180" y1="54" x2="180" y2="94" stroke="#cbd5e1" stroke-width="2"/>
    <rect x="186" y="46" width="28" height="56" rx="12" fill="#2dd4bf" stroke="#1e293b" stroke-width="3.5"/>
    <path d="M162 56 Q148 62 156 72 Q164 80 152 92 Q168 96 172 84 Q176 72 168 64 Z" fill="#f472b6" stroke="#1e293b" stroke-width="2.5"/>
    <path d="M160 64 Q168 72 160 86" fill="none" stroke="#ffffff" stroke-width="3"/>
  </g>
  <path d="M272 62 L277 74 L289 79 L277 84 L272 96 L267 84 L255 79 L267 74 Z" fill="#facc15" stroke="#eab308" stroke-width="2"/>
  <circle cx="294" cy="106" r="5" fill="#bae6fd" stroke="#38bdf8" stroke-width="2"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'toothbrush');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 151, 'sun', 'sun', 'たいよう', 'taiyou', '太阳', 'nature', '#f0fdf4', '#dcfce7', '<g stroke-linecap="round" stroke-linejoin="round">
<ellipse cx="92" cy="218" rx="34" ry="16" fill="#ffffff" stroke="#cbd5e1" stroke-width="3"/>
<ellipse cx="304" cy="214" rx="30" ry="14" fill="#ffffff" stroke="#cbd5e1" stroke-width="3"/>
<g stroke="#f59e0b" stroke-width="7">
<line x1="200" y1="36" x2="200" y2="56"/>
<line x1="200" y1="224" x2="200" y2="244"/>
<line x1="96" y1="140" x2="116" y2="140"/>
<line x1="284" y1="140" x2="304" y2="140"/>
<line x1="127" y1="67" x2="141" y2="81"/>
<line x1="259" y1="199" x2="273" y2="213"/>
<line x1="273" y1="67" x2="259" y2="81"/>
<line x1="141" y1="199" x2="127" y2="213"/>
<line x1="104" y1="104" x2="120" y2="111"/>
<line x1="280" y1="169" x2="296" y2="176"/>
<line x1="296" y1="104" x2="280" y2="111"/>
<line x1="120" y1="169" x2="104" y2="176"/>
</g>
<circle cx="200" cy="140" r="58" fill="#facc15" stroke="#d97706" stroke-width="5"/>
<path d="M 158 112 A 48 48 0 0 1 198 92" fill="none" stroke="#fde047" stroke-width="6"/>
<circle cx="181" cy="132" r="5.5" fill="#1e293b"/>
<circle cx="219" cy="132" r="5.5" fill="#1e293b"/>
<circle cx="183" cy="130" r="1.8" fill="#ffffff"/>
<circle cx="221" cy="130" r="1.8" fill="#ffffff"/>
<path d="M 184 150 Q 200 165 216 150" fill="none" stroke="#1e293b" stroke-width="4"/>
<ellipse cx="168" cy="146" rx="8" ry="4.5" fill="#fb923c" opacity=".8"/>
<ellipse cx="232" cy="146" rx="8" ry="4.5" fill="#fb923c" opacity=".8"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'sun');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 152, 'moon', 'moon', 'つき', 'tsuki', '月亮', 'nature', '#f0fdf4', '#dcfce7', '<g stroke-linecap="round" stroke-linejoin="round">
<path d="M 218.2 63.8 A 92 92 0 1 0 218.2 226.2 A 81.25 81.25 0 0 1 218.2 63.8 Z" fill="#fde047" stroke="#ca8a04" stroke-width="4.5"/>
<circle cx="112" cy="112" r="9" fill="#facc15" stroke="#eab308" stroke-width="2.5"/>
<circle cx="106" cy="156" r="12" fill="#facc15" stroke="#eab308" stroke-width="2.5"/>
<circle cx="130" cy="194" r="6.5" fill="#facc15" stroke="#eab308" stroke-width="2.5"/>
<path d="M 112 133 Q 118 138 124 133" fill="none" stroke="#854d0e" stroke-width="3"/>
<path d="M 114 148 Q 121 153 128 147" fill="none" stroke="#854d0e" stroke-width="3"/>
<ellipse cx="100" cy="143" rx="5.5" ry="3.5" fill="#fb923c" opacity=".7"/>
<path d="M 272 72 Q 275 90 293 93 Q 275 96 272 114 Q 269 96 251 93 Q 269 90 272 72 Z" fill="#facc15" stroke="#d97706" stroke-width="2.5"/>
<path d="M 312 134 Q 314 147 327 149 Q 314 151 312 164 Q 310 151 297 149 Q 310 147 312 134 Z" fill="#fde047" stroke="#d97706" stroke-width="2.5"/>
<path d="M 258 180 Q 260 191 271 193 Q 260 195 258 206 Q 256 195 245 193 Q 256 191 258 180 Z" fill="#fbbf24" stroke="#d97706" stroke-width="2.5"/>
<circle cx="296" cy="66" r="3.5" fill="#38bdf8"/>
<circle cx="238" cy="98" r="3" fill="#38bdf8"/>
<ellipse cx="262" cy="230" rx="38" ry="13" fill="#ffffff" stroke="#cbd5e1" stroke-width="3"/>
<ellipse cx="290" cy="236" rx="24" ry="9" fill="#ffffff" stroke="#cbd5e1" stroke-width="3"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'moon');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 153, 'star', 'star', 'ほし', 'hoshi', '星星', 'nature', '#f0fdf4', '#dcfce7', '<g stroke-linecap="round" stroke-linejoin="round">
<polygon points="200,54 223.5,113.6 287.5,117.6 235.6,158.4 254.1,220.4 200,186 145.9,220.4 164.4,158.4 112.5,117.6 176.5,113.6" fill="#facc15" stroke="#d97706" stroke-width="7"/>
<path d="M 182 72 L 200 62 L 214 96" fill="none" stroke="#fde047" stroke-width="5"/>
<circle cx="185" cy="138" r="5" fill="#1e293b"/>
<circle cx="215" cy="138" r="5" fill="#1e293b"/>
<path d="M 190 151 Q 200 160 210 151" fill="none" stroke="#1e293b" stroke-width="3.5"/>
<ellipse cx="175" cy="148" rx="6.5" ry="3.5" fill="#fb923c" opacity=".8"/>
<ellipse cx="225" cy="148" rx="6.5" ry="3.5" fill="#fb923c" opacity=".8"/>
<path d="M 94 70 Q 97 85 112 88 Q 97 91 94 106 Q 91 91 76 88 Q 91 85 94 70 Z" fill="#fde047" stroke="#f59e0b" stroke-width="2.5"/>
<path d="M 312 78 Q 314 90 326 92 Q 314 94 312 106 Q 310 94 298 92 Q 310 90 312 78 Z" fill="#facc15" stroke="#f59e0b" stroke-width="2.5"/>
<path d="M 308 180 Q 310 192 322 194 Q 310 196 308 208 Q 306 196 294 194 Q 306 192 308 180 Z" fill="#fde047" stroke="#f59e0b" stroke-width="2.5"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'star');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 154, 'cloud', 'cloud', 'くも', 'kumo', '云', 'nature', '#f0fdf4', '#dcfce7', '<g stroke-linecap="round" stroke-linejoin="round">
<path d="M 254 82 A 17 15 0 0 1 286 66 A 15 13 0 0 1 316 82 Z" fill="#f1f5f9" stroke="#cbd5e1" stroke-width="3"/>
<path d="M 70 92 Q 78 85 86 92 Q 94 85 102 92" fill="none" stroke="#64748b" stroke-width="3"/>
<path d="M 112 192 C 88 192 78 170 90 152 C 98 140 112 138 122 140 C 120 114 142 98 164 102 C 174 78 208 72 228 90 C 246 82 270 94 274 116 C 296 116 312 134 308 156 C 326 168 320 192 296 192 Z" fill="#ffffff" stroke="#94a3b8" stroke-width="4.5"/>
<path d="M 102 176 Q 200 190 306 176 Q 308 192 294 192 L 114 192 Q 100 192 102 176 Z" fill="#e2e8f0"/>
<path d="M 146 112 A 26 26 0 0 1 168 104" fill="none" stroke="#f8fafc" stroke-width="5"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'cloud');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 155, 'rain', 'rain', 'あめ', 'ame', '雨', 'nature', '#f0fdf4', '#dcfce7', '<g stroke-linecap="round" stroke-linejoin="round">
<path d="M 118 142 C 94 142 86 120 98 104 C 106 94 120 92 130 94 C 130 72 150 58 172 62 C 184 44 214 42 230 58 C 248 52 268 64 270 84 C 290 84 304 100 300 118 C 314 128 308 142 292 142 Z" fill="#64748b" stroke="#334155" stroke-width="4.5"/>
<path d="M 96 128 Q 200 140 302 126 Q 304 142 290 142 L 118 142 Q 100 142 96 128 Z" fill="#475569"/>
<g stroke="#7dd3fc" stroke-width="3.5">
<line x1="102" y1="158" x2="95" y2="176"/>
<line x1="152" y1="154" x2="145" y2="172"/>
<line x1="204" y1="156" x2="197" y2="174"/>
<line x1="254" y1="154" x2="247" y2="172"/>
<line x1="302" y1="160" x2="295" y2="178"/>
</g>
<g fill="#38bdf8" stroke="#0369a1" stroke-width="2.5">
<path d="M 125 170 C 118 182 115 188 115 193 A 10 10 0 0 0 135 193 C 135 188 132 182 125 170 Z"/>
<path d="M 178 164 C 171 176 168 182 168 187 A 10 10 0 0 0 188 187 C 188 182 185 176 178 164 Z"/>
<path d="M 230 168 C 223 180 220 186 220 191 A 10 10 0 0 0 240 191 C 240 186 237 180 230 168 Z"/>
<path d="M 280 174 C 273 186 270 192 270 197 A 10 10 0 0 0 290 197 C 290 192 287 186 280 174 Z"/>
<path d="M 152 204 C 145 216 142 222 142 227 A 10 10 0 0 0 162 227 C 162 222 159 216 152 204 Z"/>
<path d="M 254 206 C 247 218 244 224 244 229 A 10 10 0 0 0 264 229 C 264 224 261 218 254 206 Z"/>
</g>
<g fill="none" stroke="#38bdf8" stroke-width="2.5">
<ellipse cx="122" cy="244" rx="16" ry="4"/>
<ellipse cx="204" cy="246" rx="18" ry="4"/>
<ellipse cx="284" cy="244" rx="16" ry="4"/>
</g>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'rain');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 156, 'snow', 'snow', 'ゆき', 'yuki', '雪', 'nature', '#f0fdf4', '#dcfce7', '<g stroke-linecap="round" stroke-linejoin="round">
<path d="M 62 248 Q 120 216 195 232 T 338 244 L 338 254 L 62 254 Z" fill="#ffffff" stroke="#cbd5e1" stroke-width="3.5"/>
<g stroke="#38bdf8" stroke-width="6" fill="none">
<path d="M 117 132 H 253 M 232 120 L 244 132 L 232 144 M 138 120 L 126 132 L 138 144 M 212 123 L 220 132 L 212 141 M 158 123 L 150 132 L 158 141"/>
<path d="M 151 73.1 L 219 190.9 M 219.3 165.3 L 208 171.8 L 196.7 178.3 M 173.3 85.7 L 162 92.2 L 150.7 98.7 M 204.9 150.5 L 198 154.5 L 191.1 158.5 M 178.9 105.5 L 172 109.5 L 165.1 113.5"/>
<path d="M 219 73.1 L 151 190.9 M 150.7 165.3 L 162 171.8 L 173.3 178.3 M 196.7 98.7 L 208 92.2 L 219.3 85.7 M 165.1 158.5 L 172 154.5 L 178.9 150.5 M 191.1 113.5 L 198 109.5 L 204.9 105.5"/>
</g>
<polygon points="199,132 192,144.1 178,144.1 171,132 178,119.9 192,119.9" fill="#ffffff" stroke="#0284c7" stroke-width="3"/>
<g stroke="#60a5fa" stroke-width="4" fill="none">
<path d="M 270 84 H 314 M 281 65.9 L 303 102.1 M 303 65.9 L 281 102.1"/>
<path d="M 282 172 H 318 M 291 156.4 L 309 187.6 M 309 156.4 L 291 187.6"/>
</g>
<circle cx="292" cy="84" r="5" fill="#ffffff" stroke="#60a5fa" stroke-width="2.5"/>
<circle cx="300" cy="172" r="4" fill="#ffffff" stroke="#60a5fa" stroke-width="2.5"/>
<g fill="#93c5fd">
<circle cx="96" cy="118" r="4"/>
<circle cx="118" cy="182" r="3.5"/>
<circle cx="252" cy="136" r="4"/>
<circle cx="262" cy="206" r="3.5"/>
<circle cx="332" cy="132" r="3.5"/>
<circle cx="82" cy="204" r="3"/>
</g>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'snow');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 157, 'wind', 'wind', 'かぜ', 'kaze', '风', 'nature', '#f0fdf4', '#dcfce7', '<g stroke-linecap="round" stroke-linejoin="round">
<path d="M 72 98 C 130 82 210 88 258 96 C 292 102 304 82 288 72 C 276 65 264 74 270 84" fill="none" stroke="#38bdf8" stroke-width="7"/>
<path d="M 62 150 C 130 132 230 138 292 148 C 326 154 338 174 322 186 C 308 196 292 186 298 174" fill="none" stroke="#0ea5e9" stroke-width="9"/>
<path d="M 84 202 C 140 190 200 196 246 204 C 272 209 282 224 268 232 C 256 238 246 230 252 222" fill="none" stroke="#7dd3fc" stroke-width="7"/>
<path d="M 84 124 H 132 M 96 176 H 140" fill="none" stroke="#bae6fd" stroke-width="5"/>
<g transform="translate(140,118) rotate(25)">
<path d="M 0 0 Q 14 -16 30 -4 Q 18 12 0 0 Z" fill="#22c55e" stroke="#15803d" stroke-width="3"/>
<path d="M 2 -1 L 26 -4" stroke="#15803d" stroke-width="2"/>
</g>
<g transform="translate(245,118) rotate(-35)">
<path d="M 0 0 Q 14 -16 30 -4 Q 18 12 0 0 Z" fill="#f97316" stroke="#9a3412" stroke-width="3"/>
<path d="M 2 -1 L 26 -4" stroke="#9a3412" stroke-width="2"/>
</g>
<g transform="translate(185,178) rotate(65) scale(.85)">
<path d="M 0 0 Q 14 -16 30 -4 Q 18 12 0 0 Z" fill="#facc15" stroke="#a16207" stroke-width="3"/>
<path d="M 2 -1 L 26 -4" stroke="#a16207" stroke-width="2"/>
</g>
<g transform="translate(292,205) rotate(140) scale(.75)">
<path d="M 0 0 Q 14 -16 30 -4 Q 18 12 0 0 Z" fill="#4ade80" stroke="#15803d" stroke-width="3"/>
<path d="M 2 -1 L 26 -4" stroke="#15803d" stroke-width="2"/>
</g>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'wind');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 158, 'thunder', 'thunder', 'かみなり', 'kaminari', '雷', 'nature', '#f0fdf4', '#dcfce7', '<g stroke-linecap="round" stroke-linejoin="round">
<path d="M 116 140 C 92 140 84 118 96 102 C 104 92 118 90 128 92 C 128 70 148 56 170 60 C 182 42 212 40 228 56 C 246 50 266 62 268 82 C 288 82 302 98 298 116 C 312 126 306 140 290 140 Z" fill="#475569" stroke="#1e293b" stroke-width="4.5"/>
<path d="M 94 126 Q 200 138 300 124 Q 302 140 288 140 L 116 140 Q 98 140 94 126 Z" fill="#334155"/>
<polygon points="262,136 244,168 258,167 250,196 278,160 264,161 274,136" fill="#fde047" stroke="#d97706" stroke-width="3"/>
<polygon points="206,128 168,190 196,188 182,246 238,176 208,178 228,128" fill="#facc15" stroke="#d97706" stroke-width="4"/>
<g fill="#38bdf8" stroke="#0369a1" stroke-width="2.5">
<path d="M 118 164 C 111 176 108 182 108 187 A 10 10 0 0 0 128 187 C 128 182 125 176 118 164 Z"/>
<path d="M 100 198 C 93 210 90 216 90 221 A 10 10 0 0 0 110 221 C 110 216 107 210 100 198 Z"/>
</g>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'thunder');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 159, 'rainbow', 'rainbow', 'にじ', 'niji', '彩虹', 'nature', '#f0fdf4', '#dcfce7', '<g stroke-linecap="round" stroke-linejoin="round">
<path d="M 84 215 A 116 116 0 0 1 316 215" fill="none" stroke="#ef4444" stroke-width="11"/>
<path d="M 95 215 A 105 105 0 0 1 305 215" fill="none" stroke="#f97316" stroke-width="11"/>
<path d="M 106 215 A 94 94 0 0 1 294 215" fill="none" stroke="#facc15" stroke-width="11"/>
<path d="M 117 215 A 83 83 0 0 1 283 215" fill="none" stroke="#22c55e" stroke-width="11"/>
<path d="M 128 215 A 72 72 0 0 1 272 215" fill="none" stroke="#06b6d4" stroke-width="11"/>
<path d="M 139 215 A 61 61 0 0 1 261 215" fill="none" stroke="#3b82f6" stroke-width="11"/>
<path d="M 150 215 A 50 50 0 0 1 250 215" fill="none" stroke="#a855f7" stroke-width="11"/>
<path d="M 200 58 Q 202 68 212 70 Q 202 72 200 82 Q 198 72 188 70 Q 198 68 200 58 Z" fill="#facc15"/>
<g fill="#ffffff" stroke="#cbd5e1" stroke-width="3.5">
<rect x="60" y="212" width="76" height="26" rx="13"/>
<circle cx="74" cy="216" r="17"/>
<circle cx="97" cy="204" r="24"/>
<circle cx="120" cy="216" r="18"/>
<rect x="264" y="212" width="76" height="26" rx="13"/>
<circle cx="280" cy="216" r="18"/>
<circle cx="303" cy="204" r="24"/>
<circle cx="326" cy="216" r="17"/>
</g>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'rainbow');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 160, 'mountain', 'mountain', 'やま', 'yama', '山', 'nature', '#f0fdf4', '#dcfce7', '<g stroke-linecap="round" stroke-linejoin="round">
<ellipse cx="292" cy="70" rx="28" ry="13" fill="#ffffff" stroke="#cbd5e1" stroke-width="3"/>
<polygon points="76,226 150,92 226,226" fill="#94a3b8" stroke="#475569" stroke-width="4"/>
<polygon points="150,92 128,134 140,130 150,142 162,130 174,134" fill="#ffffff" stroke="#475569" stroke-width="3"/>
<polygon points="115,230 215,58 324,230" fill="#64748b" stroke="#334155" stroke-width="4.5"/>
<polygon points="215,58 324,230 215,230" fill="#475569" opacity=".55"/>
<path d="M 215 58 L 184 108 L 198 104 L 208 118 L 220 104 L 232 114 L 246 106 Z" fill="#ffffff" stroke="#334155" stroke-width="3.5"/>
<path d="M 62 244 Q 110 198 175 226 Q 240 196 338 244 Z" fill="#22c55e" stroke="#15803d" stroke-width="4"/>
<g fill="#15803d" stroke="#14532d" stroke-width="3">
<rect x="101" y="222" width="7" height="16" fill="#78350f"/>
<polygon points="86,226 123,226 104.5,200"/>
<polygon points="90,210 119,210 104.5,188"/>
<rect x="281" y="224" width="7" height="16" fill="#78350f"/>
<polygon points="267,228 302,228 284.5,204"/>
<polygon points="271,214 298,214 284.5,192"/>
</g>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'mountain');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 161, 'river', 'river', 'かわ', 'kawa', '河', 'nature', '#f0fdf4', '#dcfce7', '<g stroke-linecap="round" stroke-linejoin="round">
<path d="M 70 248 V 144 Q 70 118 98 108 Q 126 86 160 98 Q 202 76 244 94 Q 284 86 308 108 Q 330 118 330 144 V 248 Z" fill="#bbf7d0"/>
<path d="M 64 248 V 160 Q 64 134 92 126 Q 118 106 158 118 Q 202 100 246 114 Q 288 106 314 128 Q 336 138 336 162 V 248 Z" fill="#86efac" stroke="#16a34a" stroke-width="3.5"/>
<path d="M 198 116 C 185 140 248 150 222 176 C 196 204 122 212 102 250 L 292 250 C 296 214 242 200 254 172 C 266 146 222 136 214 116 Z" fill="#38bdf8" stroke="#0369a1" stroke-width="3.5"/>
<path d="M 206 124 Q 212 138 232 148 M 236 178 Q 220 198 168 212 M 148 230 Q 190 224 238 232" fill="none" stroke="#bae6fd" stroke-width="3.5"/>
<g stroke="#14532d" stroke-width="3">
<rect x="110" y="160" width="8" height="22" fill="#78350f"/>
<circle cx="114" cy="146" r="22" fill="#16a34a"/>
<circle cx="106" cy="140" r="8" fill="#4ade80" stroke="none"/>
<rect x="286" y="148" width="7" height="18" fill="#78350f"/>
<circle cx="289" cy="136" r="18" fill="#22c55e"/>
</g>
<polygon points="272,214 284,198 304,202 312,216" fill="#94a3b8" stroke="#475569" stroke-width="3"/>
<path d="M 76 236 Q 82 224 88 236 M 318 238 Q 324 226 330 238" fill="none" stroke="#15803d" stroke-width="3"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'river');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 162, 'sea', 'sea', 'うみ', 'umi', '大海', 'nature', '#f0fdf4', '#dcfce7', '<g stroke-linecap="round" stroke-linejoin="round">
<circle cx="292" cy="62" r="21" fill="#facc15" stroke="#f59e0b" stroke-width="3.5"/>
<path d="M 120 66 Q 128 59 136 66 Q 144 59 152 66 M 168 82 Q 174 77 180 82 Q 186 77 192 82" fill="none" stroke="#475569" stroke-width="3"/>
<path d="M 62 118 H 338 V 248 H 62 Z" fill="#0284c7"/>
<path d="M 62 162 Q 92 152 122 162 T 182 162 T 242 162 T 302 162 T 338 162 L 338 248 L 62 248 Z" fill="#0ea5e9"/>
<path d="M 62 208 Q 92 196 122 208 T 182 208 T 242 208 T 302 208 T 338 208 L 338 248 L 62 248 Z" fill="#38bdf8"/>
<path d="M 74 158 Q 92 152 110 158 M 254 158 Q 272 152 290 158 M 134 204 Q 154 197 174 204 M 264 204 Q 284 197 304 204" fill="none" stroke="#ffffff" stroke-width="3.5"/>
<line x1="62" y1="118" x2="338" y2="118" stroke="#0369a1" stroke-width="3"/>
<g stroke-linejoin="round">
<path d="M 142 156 L 188 156 L 180 166 L 150 166 Z" fill="#ef4444" stroke="#7f1d1d" stroke-width="2.5"/>
<line x1="165" y1="120" x2="165" y2="156" stroke="#78350f" stroke-width="2.5"/>
<polygon points="168,122 168,152 190,152" fill="#ffffff" stroke="#64748b" stroke-width="2"/>
<polygon points="162,126 162,152 144,152" fill="#f8fafc" stroke="#64748b" stroke-width="2"/>
</g>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'sea');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 163, 'lake', 'lake', 'みずうみ', 'mizuumi', '湖', 'nature', '#f0fdf4', '#dcfce7', '<g stroke-linecap="round" stroke-linejoin="round">
<ellipse cx="200" cy="178" rx="136" ry="68" fill="#86efac" stroke="#16a34a" stroke-width="4"/>
<g stroke="#14532d" stroke-width="3.5">
<rect x="101" y="132" width="8" height="22" fill="#78350f"/>
<circle cx="105" cy="114" r="22" fill="#16a34a"/>
<rect x="141" y="112" width="8" height="22" fill="#78350f"/>
<circle cx="145" cy="94" r="20" fill="#22c55e"/>
<rect x="264" y="126" width="8" height="22" fill="#78350f"/>
<circle cx="268" cy="108" r="22" fill="#16a34a"/>
</g>
<ellipse cx="200" cy="182" rx="98" ry="43" fill="#38bdf8" stroke="#0369a1" stroke-width="3.5"/>
<path d="M 136 178 Q 156 172 176 178 M 208 194 Q 230 188 252 194" fill="none" stroke="#bae6fd" stroke-width="3"/>
<path d="M 172 190 L 181 185 A 10 10 0 1 0 181 195 Z" fill="#22c55e" stroke="#15803d" stroke-width="2.5"/>
<path d="M 226 170 L 233 166 A 8 8 0 1 0 233 174 Z" fill="#22c55e" stroke="#15803d" stroke-width="2.5"/>
<circle cx="171" cy="184" r="4" fill="#f472b6" stroke="#be185d" stroke-width="1.5"/>
<polygon points="246,204 298,216 288,229 236,215" fill="#b45309" stroke="#78350f" stroke-width="3"/>
<path d="M 256 207 L 246 218 M 270 210 L 260 222 M 284 214 L 274 225" stroke="#78350f" stroke-width="2"/>
<path d="M 84 196 Q 82 178 86 166 M 92 198 Q 96 180 94 168" fill="none" stroke="#15803d" stroke-width="3.5"/>
<rect x="83" y="158" width="6" height="14" rx="3" fill="#78350f"/>
<rect x="91" y="160" width="6" height="14" rx="3" fill="#78350f"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'lake');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 164, 'forest', 'forest', 'もり', 'mori', '森林', 'nature', '#f0fdf4', '#dcfce7', '<g stroke-linecap="round" stroke-linejoin="round">
<path d="M 60 244 Q 200 226 340 244 L 340 252 L 60 252 Z" fill="#22c55e" stroke="#15803d" stroke-width="3.5"/>
<g stroke="#15803d" stroke-width="3">
<rect x="109" y="152" width="12" height="24" fill="#78350f"/>
<polygon points="77,154 153,154 115,98"/>
<polygon points="84,120 146,120 115,72"/>
<polygon points="92,90 138,90 115,48"/>
<rect x="194" y="140" width="12" height="24" fill="#78350f"/>
<polygon points="162,142 238,142 200,86"/>
<polygon points="169,108 231,108 200,60"/>
<polygon points="177,78 223,78 200,36"/>
<rect x="279" y="154" width="12" height="24" fill="#78350f"/>
<polygon points="247,156 323,156 285,100"/>
<polygon points="254,122 316,122 285,74"/>
<polygon points="262,92 308,92 285,50"/>
</g>
<g stroke="#14532d" stroke-width="3.5" fill="#16a34a">
<rect x="144" y="182" width="12" height="26" fill="#78350f"/>
<polygon points="112,184 188,184 150,122"/>
<polygon points="119,148 181,148 150,94"/>
<polygon points="127,116 173,116 150,72"/>
<rect x="244" y="180" width="12" height="26" fill="#78350f"/>
<polygon points="212,182 288,182 250,120"/>
<polygon points="219,146 281,146 250,92"/>
<polygon points="227,114 273,114 250,70"/>
</g>
<g stroke="#14532d" stroke-width="4" fill="#15803d">
<rect x="99" y="222" width="13" height="24" fill="#78350f"/>
<polygon points="65,224 146,224 105.5,158"/>
<polygon points="73,184 138,184 105.5,124"/>
<polygon points="82,146 129,146 105.5,100"/>
<rect x="288" y="224" width="13" height="24" fill="#78350f"/>
<polygon points="254,226 335,226 294.5,160"/>
<polygon points="262,186 327,186 294.5,126"/>
<polygon points="271,148 318,148 294.5,102"/>
<rect x="193" y="216" width="14" height="28" fill="#78350f"/>
<polygon points="156,218 244,218 200,146"/>
<polygon points="165,174 235,174 200,112"/>
<polygon points="175,134 225,134 200,84"/>
</g>
<circle cx="168" cy="240" r="12" fill="#4ade80" stroke="#15803d" stroke-width="3"/>
<circle cx="238" cy="242" r="10" fill="#4ade80" stroke="#15803d" stroke-width="3"/>
<rect x="186" y="238" width="7" height="10" rx="2" fill="#fef3c7" stroke="#78350f" stroke-width="2"/>
<path d="M 180 239 A 10 9 0 0 1 200 239 Z" fill="#ef4444" stroke="#991b1b" stroke-width="2"/>
<circle cx="186" cy="235" r="1.5" fill="#ffffff"/>
<circle cx="193" cy="234" r="1.5" fill="#ffffff"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'forest');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 165, 'tree', 'tree', 'き', 'ki', '树', 'nature', '#f0fdf4', '#dcfce7', '<g stroke-linecap="round" stroke-linejoin="round">
<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<path d="M 182 238 L 186 178 Q 170 164 158 150 L 166 144 Q 180 156 190 164 L 192 138 L 208 138 L 210 164 Q 222 152 234 142 L 242 150 Q 228 166 214 178 L 218 238 Z" fill="#92400e" stroke="#78350f" stroke-width="4"/>
<path d="M 144 160 C 118 160 108 132 124 114 C 132 104 144 102 152 104 C 150 76 172 58 196 64 C 212 46 244 52 252 74 C 276 76 290 98 282 120 C 298 136 290 160 266 162 C 254 176 230 178 216 170 C 196 182 168 178 158 166 C 152 164 148 162 144 160 Z" fill="#22c55e" stroke="#15803d" stroke-width="4.5"/>
<path d="M 130 148 Q 200 168 282 146 Q 276 164 254 168 Q 200 182 150 166 Z" fill="#16a34a" opacity=".75"/>
<circle cx="168" cy="90" r="10" fill="#4ade80"/>
<circle cx="222" cy="76" r="8" fill="#4ade80"/>
<circle cx="256" cy="106" r="9" fill="#4ade80"/>
<path d="M 168 240 Q 172 228 178 240 M 222 240 Q 228 228 234 240 M 192 241 Q 200 230 208 241" fill="none" stroke="#16a34a" stroke-width="4"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'tree');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 166, 'flower', 'flower', 'はな', 'hana', '花', 'nature', '#f0fdf4', '#dcfce7', '<g stroke-linecap="round" stroke-linejoin="round">
<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<ellipse cx="200" cy="236" rx="48" ry="12" fill="#92400e" stroke="#78350f" stroke-width="3.5"/>
<path d="M 200 236 C 196 205 204 180 200 150" fill="none" stroke="#16a34a" stroke-width="8"/>
<path d="M 198 202 Q 164 182 152 206 Q 174 222 198 202 Z" fill="#22c55e" stroke="#15803d" stroke-width="3.5"/>
<path d="M 158 204 L 194 202" stroke="#15803d" stroke-width="2.5"/>
<path d="M 202 182 Q 236 162 248 186 Q 226 202 202 182 Z" fill="#22c55e" stroke="#15803d" stroke-width="3.5"/>
<path d="M 206 182 L 242 184" stroke="#15803d" stroke-width="2.5"/>
<g fill="#f472b6" stroke="#be185d" stroke-width="3.5">
<ellipse cx="200" cy="76" rx="21" ry="34"/>
<ellipse cx="200" cy="76" rx="21" ry="34" transform="rotate(45 200 118)"/>
<ellipse cx="200" cy="76" rx="21" ry="34" transform="rotate(90 200 118)"/>
<ellipse cx="200" cy="76" rx="21" ry="34" transform="rotate(135 200 118)"/>
<ellipse cx="200" cy="76" rx="21" ry="34" transform="rotate(180 200 118)"/>
<ellipse cx="200" cy="76" rx="21" ry="34" transform="rotate(225 200 118)"/>
<ellipse cx="200" cy="76" rx="21" ry="34" transform="rotate(270 200 118)"/>
<ellipse cx="200" cy="76" rx="21" ry="34" transform="rotate(315 200 118)"/>
</g>
<circle cx="200" cy="118" r="28" fill="#facc15" stroke="#b45309" stroke-width="4"/>
<g fill="#d97706">
<circle cx="200" cy="104" r="2.6"/>
<circle cx="212" cy="111" r="2.6"/>
<circle cx="212" cy="125" r="2.6"/>
<circle cx="200" cy="132" r="2.6"/>
<circle cx="188" cy="125" r="2.6"/>
<circle cx="188" cy="111" r="2.6"/>
<circle cx="200" cy="118" r="2.6"/>
</g>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'flower');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 167, 'grass', 'grass', 'くさ', 'kusa', '草', 'nature', '#f0fdf4', '#dcfce7', '<g stroke-linecap="round" stroke-linejoin="round">
<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<ellipse cx="200" cy="236" rx="106" ry="15" fill="#86efac" stroke="#16a34a" stroke-width="3.5"/>
<g stroke="#14532d" stroke-width="3.5" fill="#16a34a">
<path d="M 185 238 C 165 195 158 155 168 118 C 182 155 190 195 198 238 Z"/>
<path d="M 202 238 C 205 190 222 148 244 122 C 236 162 222 200 214 238 Z"/>
<path d="M 160 238 C 130 205 112 172 110 138 C 132 168 152 200 172 238 Z"/>
<path d="M 232 238 C 258 208 278 178 284 148 C 264 176 246 206 222 238 Z"/>
</g>
<g stroke="#15803d" stroke-width="3.5" fill="#22c55e">
<path d="M 192 238 C 182 200 184 168 198 142 C 206 172 206 205 204 238 Z"/>
<path d="M 142 238 C 122 216 108 196 100 174 C 122 192 140 214 154 238 Z"/>
<path d="M 244 238 C 264 218 282 202 298 188 C 282 212 266 228 256 238 Z"/>
</g>
<path d="M 176 238 C 168 214 164 192 166 172 C 178 194 184 216 186 238 Z" fill="#4ade80" stroke="#15803d" stroke-width="3"/>
<g transform="translate(150,166)">
<circle cx="0" cy="-7" r="5.5" fill="#ffffff" stroke="#94a3b8" stroke-width="2"/>
<circle cx="7" cy="-2" r="5.5" fill="#ffffff" stroke="#94a3b8" stroke-width="2"/>
<circle cx="4" cy="6" r="5.5" fill="#ffffff" stroke="#94a3b8" stroke-width="2"/>
<circle cx="-4" cy="6" r="5.5" fill="#ffffff" stroke="#94a3b8" stroke-width="2"/>
<circle cx="-7" cy="-2" r="5.5" fill="#ffffff" stroke="#94a3b8" stroke-width="2"/>
<circle cx="0" cy="0" r="4.5" fill="#facc15" stroke="#d97706" stroke-width="2"/>
</g>
<g transform="translate(196,206) rotate(-12)">
<path d="M -8 0 A 8 8 0 0 1 8 0 Z" fill="#ef4444" stroke="#1e293b" stroke-width="2.5"/>
<line x1="0" y1="-8" x2="0" y2="0" stroke="#1e293b" stroke-width="2"/>
<circle cx="-3.5" cy="-4" r="1.4" fill="#1e293b"/>
<circle cx="3.5" cy="-4" r="1.4" fill="#1e293b"/>
</g>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'grass');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 168, 'leaf', 'leaf', 'はっぱ', 'happa', '叶子', 'nature', '#f0fdf4', '#dcfce7', '<g stroke-linecap="round" stroke-linejoin="round">
<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<path d="M 106 234 Q 120 224 134 210" fill="none" stroke="#78350f" stroke-width="6"/>
<path d="M 132 212 C 110 130 180 68 286 66 C 280 172 210 236 132 212 Z" fill="#22c55e" stroke="#14532d" stroke-width="4.5"/>
<path d="M 132 212 C 110 130 180 68 286 66 Q 180 95 132 212 Z" fill="#4ade80" opacity=".55"/>
<path d="M 132 212 Q 205 145 282 70" fill="none" stroke="#15803d" stroke-width="4"/>
<g fill="none" stroke="#15803d" stroke-width="3">
<path d="M 162 186 Q 148 164 138 138 M 162 186 Q 190 192 214 190"/>
<path d="M 192 160 Q 178 130 172 104 M 192 160 Q 222 166 248 158"/>
<path d="M 224 130 Q 214 108 212 90 M 224 130 Q 248 132 268 122"/>
</g>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'leaf');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 169, 'rock', 'rock', 'いし', 'ishi', '石头', 'nature', '#f0fdf4', '#dcfce7', '<g stroke-linecap="round" stroke-linejoin="round">
<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<polygon points="112,232 102,188 136,138 192,122 246,152 262,206 246,232" fill="#94a3b8" stroke="#334155" stroke-width="4.5"/>
<polygon points="102,188 136,138 192,122 176,176 126,198" fill="#cbd5e1"/>
<polygon points="192,122 246,152 262,206 246,232 196,232 176,176" fill="#64748b" opacity=".8"/>
<path d="M 176 176 L 126 198 M 176 176 L 196 232 M 176 176 L 192 122" fill="none" stroke="#475569" stroke-width="2.5"/>
<polygon points="248,232 254,202 282,188 312,206 318,232" fill="#94a3b8" stroke="#334155" stroke-width="4"/>
<polygon points="254,202 282,188 312,206 284,214" fill="#cbd5e1"/>
<ellipse cx="88" cy="234" rx="14" ry="9" fill="#cbd5e1" stroke="#475569" stroke-width="3"/>
<ellipse cx="206" cy="238" rx="11" ry="6" fill="#cbd5e1" stroke="#475569" stroke-width="3"/>
<path d="M 92 226 Q 96 212 102 226 M 314 230 Q 320 214 326 230" fill="none" stroke="#16a34a" stroke-width="4"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'rock');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 170, 'fire', 'fire', 'ひ', 'hi', '火', 'nature', '#f0fdf4', '#dcfce7', '<g stroke-linecap="round" stroke-linejoin="round">
<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<rect x="122" y="212" width="156" height="22" rx="10" transform="rotate(16 200 223)" fill="#92400e" stroke="#78350f" stroke-width="4"/>
<rect x="122" y="212" width="156" height="22" rx="10" transform="rotate(-16 200 223)" fill="#b45309" stroke="#78350f" stroke-width="4"/>
<path d="M 200 48 C 214 84 254 108 254 152 C 254 192 230 214 200 214 C 170 214 146 192 146 152 C 146 122 166 102 178 84 C 180 104 186 112 192 114 C 188 90 192 68 200 48 Z" fill="#f97316" stroke="#c2410c" stroke-width="4.5"/>
<path d="M 200 96 C 212 120 236 136 236 166 C 236 192 220 208 200 208 C 180 208 164 192 164 166 C 164 144 180 126 186 112 C 188 126 192 130 196 132 C 194 118 196 106 200 96 Z" fill="#f59e0b"/>
<path d="M 200 142 C 210 158 222 168 222 186 C 222 202 212 210 200 210 C 188 210 178 202 178 186 C 178 170 192 158 200 142 Z" fill="#fde047"/>
<circle cx="148" cy="92" r="4.5" fill="#fbbf24"/>
<circle cx="254" cy="80" r="5" fill="#fbbf24"/>
<circle cx="270" cy="120" r="3.5" fill="#fbbf24"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'fire');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 171, 'school', 'school', 'がっこう', 'gakkou', '学校', 'city', '#f8fafc', '#e2e8f0', '<g stroke-linecap="round" stroke-linejoin="round">
<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<line x1="200" y1="34" x2="200" y2="72" stroke="#64748b" stroke-width="4"/>
<path d="M 202 35 L 242 43 L 202 55 Z" fill="#ef4444" stroke="#991b1b" stroke-width="2.5"/>
<rect x="95" y="135" width="60" height="100" fill="#fbbf24" stroke="#92400e" stroke-width="4"/>
<rect x="245" y="135" width="60" height="100" fill="#fbbf24" stroke="#92400e" stroke-width="4"/>
<path d="M 88 138 L 157 138 L 147 122 L 98 122 Z" fill="#ef4444" stroke="#991b1b" stroke-width="4"/>
<path d="M 243 138 L 312 138 L 302 122 L 253 122 Z" fill="#ef4444" stroke="#991b1b" stroke-width="4"/>
<rect x="150" y="110" width="100" height="125" fill="#fde68a" stroke="#92400e" stroke-width="4"/>
<path d="M 142 112 L 200 68 L 258 112 Z" fill="#ef4444" stroke="#991b1b" stroke-width="4"/>
<circle cx="200" cy="104" r="16" fill="#ffffff" stroke="#1e293b" stroke-width="3.5"/>
<path d="M 200 104 L 200 94 M 200 104 L 208 108" stroke="#1e293b" stroke-width="3"/>
<circle cx="200" cy="104" r="2.2" fill="#1e293b"/>
<g fill="#bae6fd" stroke="#92400e" stroke-width="3">
<rect x="107" y="150" width="18" height="24" rx="2"/>
<rect x="125" y="150" width="18" height="24" rx="2"/>
<rect x="107" y="188" width="18" height="24" rx="2"/>
<rect x="125" y="188" width="18" height="24" rx="2"/>
<rect x="257" y="150" width="18" height="24" rx="2"/>
<rect x="275" y="150" width="18" height="24" rx="2"/>
<rect x="257" y="188" width="18" height="24" rx="2"/>
<rect x="275" y="188" width="18" height="24" rx="2"/>
<rect x="180" y="148" width="40" height="22" rx="4"/>
</g>
<rect x="178" y="178" width="44" height="57" fill="#92400e" stroke="#78350f" stroke-width="3.5"/>
<line x1="200" y1="178" x2="200" y2="235" stroke="#78350f" stroke-width="3"/>
<circle cx="193" cy="208" r="2.5" fill="#fde047"/>
<circle cx="207" cy="208" r="2.5" fill="#fde047"/>
<rect x="166" y="235" width="68" height="8" fill="#d6d3d1" stroke="#78716c" stroke-width="3"/>
<circle cx="104" cy="235" r="12" fill="#22c55e" stroke="#15803d" stroke-width="3"/>
<circle cx="296" cy="235" r="12" fill="#22c55e" stroke="#15803d" stroke-width="3"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'school');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 172, 'hospital', 'hospital', 'びょういん', 'byouin', '医院', 'city', '#f8fafc', '#e2e8f0', '<g stroke-linecap="round" stroke-linejoin="round">
<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<rect x="95" y="125" width="45" height="115" fill="#f1f5f9" stroke="#64748b" stroke-width="4"/>
<rect x="260" y="125" width="45" height="115" fill="#f1f5f9" stroke="#64748b" stroke-width="4"/>
<rect x="140" y="65" width="120" height="175" fill="#ffffff" stroke="#64748b" stroke-width="4"/>
<rect x="132" y="58" width="136" height="12" rx="4" fill="#e2e8f0" stroke="#64748b" stroke-width="3.5"/>
<circle cx="200" cy="100" r="26" fill="#fef2f2" stroke="#fca5a5" stroke-width="3"/>
<path d="M 193 82 H 207 V 93 H 218 V 107 H 207 V 118 H 193 V 107 H 182 V 93 H 193 Z" fill="#ef4444"/>
<g fill="#bae6fd" stroke="#64748b" stroke-width="2.5">
<rect x="156" y="138" width="18" height="20" rx="2"/>
<rect x="226" y="138" width="18" height="20" rx="2"/>
<rect x="156" y="168" width="18" height="20" rx="2"/>
<rect x="226" y="168" width="18" height="20" rx="2"/>
<rect x="103" y="138" width="13" height="18" rx="2"/>
<rect x="119" y="138" width="13" height="18" rx="2"/>
<rect x="103" y="168" width="13" height="18" rx="2"/>
<rect x="119" y="168" width="13" height="18" rx="2"/>
<rect x="268" y="138" width="13" height="18" rx="2"/>
<rect x="284" y="138" width="13" height="18" rx="2"/>
<rect x="268" y="168" width="13" height="18" rx="2"/>
<rect x="284" y="168" width="13" height="18" rx="2"/>
</g>
<rect x="172" y="190" width="56" height="8" rx="3" fill="#ef4444" stroke="#b91c1c" stroke-width="2.5"/>
<rect x="180" y="198" width="40" height="42" fill="#93c5fd" stroke="#475569" stroke-width="3"/>
<line x1="200" y1="198" x2="200" y2="240" stroke="#475569" stroke-width="2.5"/>
<rect x="168" y="240" width="64" height="6" fill="#cbd5e1" stroke="#64748b" stroke-width="2.5"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'hospital');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 173, 'station', 'station', 'えき', 'eki', '车站', 'city', '#f8fafc', '#e2e8f0', '<g stroke-linecap="round" stroke-linejoin="round">
<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<rect x="95" y="115" width="145" height="118" fill="#fbbf24" stroke="#78350f" stroke-width="4"/>
<path d="M 85 118 Q 167 64 250 118 Z" fill="#475569" stroke="#1e293b" stroke-width="4"/>
<circle cx="167" cy="112" r="14" fill="#ffffff" stroke="#1e293b" stroke-width="3"/>
<path d="M 167 112 L 167 103 M 167 112 L 174 115" stroke="#1e293b" stroke-width="2.5"/>
<path d="M 142 233 V 165 A 25 25 0 0 1 192 165 V 233 Z" fill="#bae6fd" stroke="#78350f" stroke-width="3.5"/>
<path d="M 167 142 V 233 M 142 178 H 192" stroke="#78350f" stroke-width="2.5"/>
<rect x="105" y="158" width="24" height="32" rx="2" fill="#bae6fd" stroke="#78350f" stroke-width="3"/>
<rect x="205" y="158" width="24" height="32" rx="2" fill="#bae6fd" stroke="#78350f" stroke-width="3"/>
<rect x="232" y="138" width="94" height="10" rx="3" fill="#ef4444" stroke="#991b1b" stroke-width="3.5"/>
<line x1="316" y1="148" x2="316" y2="224" stroke="#475569" stroke-width="5"/>
<rect x="242" y="154" width="76" height="70" rx="16" fill="#f8fafc" stroke="#334155" stroke-width="3.5"/>
<rect x="252" y="164" width="56" height="22" rx="6" fill="#1e293b"/>
<path d="M 243 196 H 317 V 206 H 243 Z" fill="#3b82f6"/>
<circle cx="258" cy="213" r="4" fill="#fde047" stroke="#78350f" stroke-width="1.5"/>
<circle cx="302" cy="213" r="4" fill="#fde047" stroke="#78350f" stroke-width="1.5"/>
<path d="M 80 234 H 330 M 80 242 H 330" stroke="#64748b" stroke-width="4"/>
<path d="M 88 230 V 246 M 110 230 V 246 M 132 230 V 246 M 154 230 V 246 M 176 230 V 246 M 198 230 V 246 M 220 230 V 246 M 242 230 V 246 M 264 230 V 246 M 286 230 V 246 M 308 230 V 246" stroke="#78350f" stroke-width="5"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'station');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 174, 'airport', 'airport', 'くうこう', 'kuukou', '机场', 'city', '#f8fafc', '#e2e8f0', '<g stroke-linecap="round" stroke-linejoin="round">
<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g transform="translate(122,76) rotate(-14) scale(.62)">
<path d="M -52 -2 L -64 -24 L -52 -24 L -36 -6 Z" fill="#3b82f6" stroke="#1e3a8a" stroke-width="4"/>
<path d="M -60 0 Q -50 -10 -30 -10 L 42 -10 Q 64 -8 72 0 Q 64 8 42 8 L -36 8 Q -54 8 -60 0 Z" fill="#f8fafc" stroke="#334155" stroke-width="4"/>
<path d="M 6 2 L -18 26 L 4 26 L 32 2 Z" fill="#3b82f6" stroke="#1e3a8a" stroke-width="4"/>
<path d="M 40 -8 L 54 -6 L 62 -1 L 44 -1 Z" fill="#1e293b"/>
</g>
<path d="M 272 235 L 278 120 L 292 120 L 298 235 Z" fill="#e2e8f0" stroke="#475569" stroke-width="3.5"/>
<path d="M 260 120 L 266 92 L 304 92 L 310 120 Z" fill="#38bdf8" stroke="#1e293b" stroke-width="3.5"/>
<path d="M 278 92 L 276 120 M 292 92 L 294 120" stroke="#1e293b" stroke-width="2.5"/>
<path d="M 256 92 L 285 78 L 314 92 Z" fill="#475569" stroke="#1e293b" stroke-width="3.5"/>
<line x1="285" y1="78" x2="285" y2="62" stroke="#1e293b" stroke-width="3.5"/>
<circle cx="285" cy="60" r="3.5" fill="#ef4444"/>
<rect x="75" y="150" width="190" height="85" fill="#f1f5f9" stroke="#475569" stroke-width="4"/>
<path d="M 68 152 Q 120 118 170 140 T 270 145 L 270 156 L 68 156 Z" fill="#3b82f6" stroke="#1e3a8a" stroke-width="4"/>
<rect x="88" y="166" width="164" height="42" fill="#bae6fd" stroke="#64748b" stroke-width="3"/>
<path d="M 110 166 V 208 M 132 166 V 208 M 154 166 V 208 M 176 166 V 208 M 198 166 V 208 M 220 166 V 208 M 242 166 V 208" stroke="#64748b" stroke-width="2.5"/>
<rect x="150" y="210" width="50" height="25" fill="#64748b" stroke="#334155" stroke-width="3"/>
<rect x="68" y="235" width="248" height="8" fill="#94a3b8" stroke="#475569" stroke-width="3"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'airport');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 175, 'shop', 'shop', 'みせ', 'mise', '商店', 'city', '#f8fafc', '#e2e8f0', '<g stroke-linecap="round" stroke-linejoin="round">
<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<rect x="105" y="95" width="190" height="145" fill="#fef3c7" stroke="#78350f" stroke-width="4"/>
<rect x="96" y="88" width="208" height="14" rx="4" fill="#b45309" stroke="#78350f" stroke-width="4"/>
<path d="M 98 125 L 132 125 L 125.3 158 A 18.67 18.67 0 0 1 88 158 Z" fill="#ef4444" stroke="#991b1b" stroke-width="3"/>
<path d="M 132 125 L 166 125 L 162.7 158 A 18.67 18.67 0 0 1 125.3 158 Z" fill="#ffffff" stroke="#991b1b" stroke-width="3"/>
<path d="M 166 125 L 200 125 L 200 158 A 18.67 18.67 0 0 1 162.7 158 Z" fill="#ef4444" stroke="#991b1b" stroke-width="3"/>
<path d="M 200 125 L 234 125 L 237.3 158 A 18.67 18.67 0 0 1 200 158 Z" fill="#ffffff" stroke="#991b1b" stroke-width="3"/>
<path d="M 234 125 L 268 125 L 274.7 158 A 18.67 18.67 0 0 1 237.3 158 Z" fill="#ef4444" stroke="#991b1b" stroke-width="3"/>
<path d="M 268 125 L 302 125 L 312 158 A 18.67 18.67 0 0 1 274.7 158 Z" fill="#ffffff" stroke="#991b1b" stroke-width="3"/>
<rect x="122" y="184" width="104" height="56" rx="4" fill="#bae6fd" stroke="#78350f" stroke-width="3.5"/>
<rect x="134" y="212" width="22" height="28" fill="#f59e0b" stroke="#92400e" stroke-width="2.5"/>
<rect x="162" y="202" width="24" height="38" fill="#22c55e" stroke="#15803d" stroke-width="2.5"/>
<rect x="192" y="214" width="22" height="26" fill="#ec4899" stroke="#9d174d" stroke-width="2.5"/>
<line x1="116" y1="240" x2="232" y2="240" stroke="#78350f" stroke-width="5"/>
<rect x="242" y="180" width="38" height="60" fill="#f59e0b" stroke="#78350f" stroke-width="3.5"/>
<rect x="248" y="186" width="26" height="26" rx="2" fill="#bae6fd" stroke="#78350f" stroke-width="2.5"/>
<circle cx="272" cy="220" r="2.8" fill="#78350f"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'shop');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 176, 'restaurant', 'restaurant', 'レストラン', 'resutoran', '餐厅', 'city', '#f8fafc', '#e2e8f0', '<g stroke-linecap="round" stroke-linejoin="round">
<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<rect x="100" y="90" width="200" height="150" fill="#ffedd5" stroke="#7c2d12" stroke-width="4"/>
<path d="M 92 92 H 308 L 296 76 H 104 Z" fill="#9a3412" stroke="#450a0a" stroke-width="4"/>
<circle cx="200" cy="112" r="27" fill="#ffffff" stroke="#7f1d1d" stroke-width="4"/>
<circle cx="200" cy="112" r="10" fill="#f8fafc" stroke="#64748b" stroke-width="2.2"/>
<circle cx="200" cy="112" r="5.5" fill="none" stroke="#cbd5e1" stroke-width="1.5"/>
<g stroke="#1e293b" stroke-width="2.8" fill="none">
<path d="M 185 123 V 106 M 181 99 V 105 Q 181 108 185 108 Q 189 108 189 105 V 99 M 185 99 V 106"/>
<path d="M 215 123 V 108 M 215 108 Q 221 102 215 98 Z" fill="#1e293b"/>
</g>
<rect x="118" y="152" width="46" height="88" fill="#9a3412" stroke="#7c2d12" stroke-width="3.5"/>
<rect x="125" y="160" width="32" height="38" rx="2" fill="#fde68a" stroke="#7c2d12" stroke-width="2.5"/>
<circle cx="156" cy="208" r="3" fill="#fde047"/>
<rect x="178" y="152" width="104" height="64" rx="6" fill="#bae6fd" stroke="#7c2d12" stroke-width="3.5"/>
<path d="M 178 166 H 282 M 192 152 V 166 M 216 152 V 166 M 240 152 V 166 M 264 152 V 166" stroke="#7c2d12" stroke-width="2.5"/>
<rect x="180" y="153" width="12" height="13" fill="#ef4444"/>
<rect x="204" y="153" width="12" height="13" fill="#ef4444"/>
<rect x="228" y="153" width="12" height="13" fill="#ef4444"/>
<rect x="252" y="153" width="12" height="13" fill="#ef4444"/>
<rect x="276" y="153" width="6" height="13" fill="#ef4444"/>
<path d="M 198 196 H 262 M 206 196 V 214 M 254 196 V 214" stroke="#7c2d12" stroke-width="3.5"/>
<path d="M 218 196 A 12 8 0 0 1 242 196 Z" fill="#f8fafc" stroke="#475569" stroke-width="2.5"/>
<circle cx="230" cy="186" r="2.2" fill="#475569"/>
<rect x="92" y="238" width="216" height="8" rx="2" fill="#d6d3d1" stroke="#78716c" stroke-width="3"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'restaurant');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 177, 'park', 'park', 'こうえん', 'kouen', '公园', 'city', '#f8fafc', '#e2e8f0', '<g stroke-linecap="round" stroke-linejoin="round">
<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<path d="M 62 246 Q 200 224 338 246 Z" fill="#86efac" stroke="#16a34a" stroke-width="3.5"/>
<path d="M 172 248 C 160 216 244 206 214 178 L 238 172 C 274 204 202 220 212 248 Z" fill="#fde68a" stroke="#d97706" stroke-width="2.5"/>
<path d="M 112 236 L 116 168 L 126 168 L 130 236 Z" fill="#92400e" stroke="#78350f" stroke-width="3.5"/>
<path d="M 118 196 L 98 180 M 122 188 L 142 174" stroke="#78350f" stroke-width="4"/>
<circle cx="120" cy="122" r="42" fill="#22c55e" stroke="#15803d" stroke-width="4"/>
<circle cx="94" cy="140" r="26" fill="#22c55e" stroke="#15803d" stroke-width="4"/>
<circle cx="146" cy="140" r="26" fill="#22c55e" stroke="#15803d" stroke-width="4"/>
<circle cx="108" cy="106" r="9" fill="#4ade80"/>
<g stroke="#334155" stroke-width="4">
<line x1="186" y1="172" x2="186" y2="236"/>
<line x1="264" y1="172" x2="264" y2="236"/>
<line x1="192" y1="212" x2="188" y2="236"/>
<line x1="258" y1="212" x2="262" y2="236"/>
</g>
<g fill="#b45309" stroke="#78350f" stroke-width="3">
<rect x="180" y="172" width="90" height="9" rx="3"/>
<rect x="180" y="186" width="90" height="9" rx="3"/>
<rect x="176" y="204" width="98" height="9" rx="3"/>
</g>
<path d="M 296 236 H 314 M 305 236 V 136" stroke="#1e293b" stroke-width="5"/>
<polygon points="295,134 315,134 312,110 298,110" fill="#fef08a" stroke="#1e293b" stroke-width="3.5"/>
<path d="M 291 110 L 305 98 L 319 110 Z" fill="#1e293b"/>
<circle cx="305" cy="96" r="3.5" fill="#1e293b"/>
<circle cx="82" cy="232" r="10" fill="#22c55e" stroke="#15803d" stroke-width="3"/>
<circle cx="282" cy="234" r="9" fill="#22c55e" stroke="#15803d" stroke-width="3"/>
<circle cx="146" cy="236" r="3.5" fill="#ec4899"/>
<circle cx="156" cy="240" r="3" fill="#facc15"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'park');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 178, 'zoo', 'zoo', 'どうぶつえん', 'doubutsuen', '动物园', 'city', '#f8fafc', '#e2e8f0', '<g stroke-linecap="round" stroke-linejoin="round">
<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<circle cx="128" cy="126" r="24" fill="#22c55e" stroke="#15803d" stroke-width="3.5"/>
<circle cx="272" cy="130" r="22" fill="#22c55e" stroke="#15803d" stroke-width="3.5"/>
<circle cx="236" cy="204" r="20" fill="#4ade80" stroke="#15803d" stroke-width="3"/>
<g stroke="#92400e" stroke-width="3">
<path d="M 152 218 L 154 122 L 170 122 L 172 218 Z" fill="#fbbf24"/>
<ellipse cx="174" cy="116" rx="17" ry="10" fill="#fbbf24"/>
<path d="M 184 112 L 194 114 L 184 121 Z" fill="#fbbf24"/>
<line x1="164" y1="108" x2="162" y2="96" stroke-width="4"/>
<line x1="176" y1="107" x2="178" y2="95" stroke-width="4"/>
<circle cx="162" cy="95" r="3.5" fill="#92400e"/>
<circle cx="178" cy="94" r="3.5" fill="#92400e"/>
<circle cx="178" cy="114" r="2.2" fill="#1e293b" stroke="none"/>
<circle cx="161" cy="138" r="4.5" fill="#d97706" stroke="none"/>
<circle cx="163" cy="158" r="4" fill="#d97706" stroke="none"/>
<circle cx="161" cy="178" r="4.5" fill="#d97706" stroke="none"/>
<circle cx="163" cy="198" r="4" fill="#d97706" stroke="none"/>
</g>
<path d="M 112 118 Q 200 54 288 118" fill="none" stroke="#78350f" stroke-width="16"/>
<path d="M 112 118 Q 200 54 288 118" fill="none" stroke="#b45309" stroke-width="10"/>
<rect x="95" y="116" width="34" height="124" fill="#d6d3d1" stroke="#57534e" stroke-width="4"/>
<rect x="271" y="116" width="34" height="124" fill="#d6d3d1" stroke="#57534e" stroke-width="4"/>
<rect x="88" y="104" width="48" height="14" rx="3" fill="#a8a29e" stroke="#57534e" stroke-width="3.5"/>
<rect x="264" y="104" width="48" height="14" rx="3" fill="#a8a29e" stroke="#57534e" stroke-width="3.5"/>
<g stroke="#44403c" stroke-width="4">
<line x1="136" y1="148" x2="264" y2="148"/>
<line x1="136" y1="218" x2="264" y2="218"/>
<line x1="144" y1="140" x2="144" y2="238"/>
<line x1="163" y1="140" x2="163" y2="238"/>
<line x1="182" y1="140" x2="182" y2="238"/>
<line x1="200" y1="140" x2="200" y2="238"/>
<line x1="218" y1="140" x2="218" y2="238"/>
<line x1="237" y1="140" x2="237" y2="238"/>
<line x1="256" y1="140" x2="256" y2="238"/>
</g>
<rect x="146" y="66" width="108" height="40" rx="12" fill="#fef3c7" stroke="#78350f" stroke-width="3.5"/>
<g fill="#78350f">
<ellipse cx="200" cy="93" rx="13" ry="9"/>
<circle cx="184" cy="81" r="5"/>
<circle cx="195" cy="77" r="5"/>
<circle cx="205" cy="77" r="5"/>
<circle cx="216" cy="81" r="5"/>
</g>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'zoo');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 179, 'library', 'library', 'としょかん', 'toshokan', '图书馆', 'city', '#f8fafc', '#e2e8f0', '<g stroke-linecap="round" stroke-linejoin="round">
<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<rect x="115" y="128" width="170" height="96" fill="#f1f5f9" stroke="#64748b" stroke-width="3.5"/>
<rect x="182" y="166" width="36" height="58" fill="#92400e" stroke="#78350f" stroke-width="3"/>
<rect x="186" y="172" width="28" height="22" fill="#bae6fd" stroke="#78350f" stroke-width="2"/>
<g fill="#ffffff" stroke="#64748b" stroke-width="3">
<rect x="122" y="130" width="16" height="90"/>
<rect x="118" y="126" width="24" height="8" rx="2"/>
<rect x="118" y="216" width="24" height="8" rx="2"/>
<rect x="168" y="130" width="16" height="90"/>
<rect x="164" y="126" width="24" height="8" rx="2"/>
<rect x="164" y="216" width="24" height="8" rx="2"/>
<rect x="216" y="130" width="16" height="90"/>
<rect x="212" y="126" width="24" height="8" rx="2"/>
<rect x="212" y="216" width="24" height="8" rx="2"/>
<rect x="262" y="130" width="16" height="90"/>
<rect x="258" y="126" width="24" height="8" rx="2"/>
<rect x="258" y="216" width="24" height="8" rx="2"/>
</g>
<rect x="105" y="110" width="190" height="18" fill="#f8fafc" stroke="#64748b" stroke-width="3.5"/>
<path d="M 98 110 L 200 58 L 302 110 Z" fill="#e2e8f0" stroke="#64748b" stroke-width="4"/>
<path d="M 172 84 Q 186 78 200 86 Q 214 78 228 84 L 228 100 Q 214 94 200 102 Q 186 94 172 100 Z" fill="#3b82f6" stroke="#1e3a8a" stroke-width="3"/>
<line x1="200" y1="86" x2="200" y2="102" stroke="#1e3a8a" stroke-width="2.5"/>
<rect x="92" y="222" width="216" height="10" fill="#e2e8f0" stroke="#64748b" stroke-width="3"/>
<rect x="86" y="232" width="228" height="10" fill="#cbd5e1" stroke="#64748b" stroke-width="3"/>
<rect x="80" y="242" width="240" height="8" fill="#e2e8f0" stroke="#64748b" stroke-width="3"/>
<g stroke-width="2.5">
<rect x="56" y="230" width="34" height="8" rx="2" fill="#ef4444" stroke="#991b1b"/>
<rect x="58" y="220" width="30" height="10" rx="2" fill="#3b82f6" stroke="#1e3a8a"/>
<rect x="312" y="230" width="34" height="8" rx="2" fill="#22c55e" stroke="#15803d"/>
<rect x="314" y="220" width="30" height="10" rx="2" fill="#f59e0b" stroke="#92400e"/>
</g>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'library');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 180, 'bridge', 'bridge', 'はし', 'hashi', '桥', 'city', '#f8fafc', '#e2e8f0', '<g stroke-linecap="round" stroke-linejoin="round">
<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<path d="M 62 236 Q 92 226 122 236 T 182 236 T 242 236 T 302 236 T 338 236 L 338 250 L 62 250 Z" fill="#38bdf8" stroke="#0369a1" stroke-width="3"/>
<path d="M 70 234 V 155 H 330 V 234 H 268 A 68 54 0 0 0 132 234 Z" fill="#fbbf24" stroke="#78350f" stroke-width="4.5"/>
<path d="M 84 176 H 148 M 252 176 H 316 M 90 198 H 128 M 272 198 H 310 M 82 218 H 132 M 268 218 H 318" stroke="#d97706" stroke-width="2.5"/>
<path d="M 191 184 L 209 184 L 206 198 L 194 198 Z" fill="#f97316" stroke="#78350f" stroke-width="2.5"/>
<rect x="64" y="144" width="272" height="13" rx="3" fill="#d97706" stroke="#78350f" stroke-width="3.5"/>
<g fill="#fbbf24" stroke="#78350f" stroke-width="3">
<rect x="78" y="122" width="9" height="23"/>
<rect x="119" y="122" width="9" height="23"/>
<rect x="160" y="122" width="9" height="23"/>
<rect x="195.5" y="122" width="9" height="23"/>
<rect x="231" y="122" width="9" height="23"/>
<rect x="272" y="122" width="9" height="23"/>
<rect x="313" y="122" width="9" height="23"/>
</g>
<rect x="68" y="115" width="264" height="9" rx="3" fill="#f59e0b" stroke="#78350f" stroke-width="3"/>
<circle cx="56" cy="136" r="16" fill="#22c55e" stroke="#15803d" stroke-width="3"/>
<circle cx="344" cy="136" r="16" fill="#22c55e" stroke="#15803d" stroke-width="3"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'bridge');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 181, 'road', 'road', 'みち', 'michi', '道路', 'city', '#f8fafc', '#e2e8f0', '<g stroke-linecap="round" stroke-linejoin="round">
<path d="M 60 248 L 340 248 L 252 92 L 148 92 Z" fill="#86efac"/>
<path d="M 62 98 Q 110 78 160 92 H 240 Q 290 78 338 98 L 338 118 L 62 118 Z" fill="#bbf7d0"/>
<polygon points="105,250 295,250 228,92 172,92" fill="#475569" stroke="#1e293b" stroke-width="4"/>
<path d="M 119 248 L 178 94 M 281 248 L 222 94" stroke="#f8fafc" stroke-width="4"/>
<g fill="#facc15">
<polygon points="194,250 206,250 204,218 196,218"/>
<polygon points="196.5,202 203.5,202 202,178 198,178"/>
<polygon points="198,166 202,166 201,148 199,148"/>
<polygon points="199,138 201,138 200.5,124 199.5,124"/>
</g>
<g stroke="#14532d" stroke-width="3">
<rect x="86" y="150" width="8" height="22" fill="#78350f"/>
<circle cx="90" cy="134" r="20" fill="#22c55e"/>
<rect x="112" y="206" width="10" height="28" fill="#78350f"/>
<circle cx="117" cy="186" r="26" fill="#16a34a"/>
<rect x="314" y="122" width="6" height="16" fill="#78350f"/>
<circle cx="317" cy="110" r="15" fill="#22c55e"/>
</g>
<line x1="298" y1="176" x2="298" y2="232" stroke="#64748b" stroke-width="5"/>
<polygon points="298,136 322,178 274,178" fill="#ffffff" stroke="#ef4444" stroke-width="5"/>
<rect x="196" y="98" width="8" height="8" rx="2" fill="#ef4444" stroke="#7f1d1d" stroke-width="1.5"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'road');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 182, 'building', 'building', 'ビル', 'biru', '大楼', 'city', '#f8fafc', '#e2e8f0', '<g stroke-linecap="round" stroke-linejoin="round">
<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<ellipse cx="94" cy="76" rx="30" ry="14" fill="#ffffff" stroke="#cbd5e1" stroke-width="3"/>
<rect x="88" y="132" width="57" height="108" fill="#38bdf8" stroke="#1e3a8a" stroke-width="4"/>
<path d="M 98 150 H 135 M 98 168 H 135 M 98 186 H 135 M 98 204 H 135 M 116 132 V 212" stroke="#0369a1" stroke-width="2.5"/>
<rect x="145" y="55" width="110" height="185" fill="#3b82f6" stroke="#1e3a8a" stroke-width="4"/>
<polygon points="255,55 278,70 278,240 255,240" fill="#1d4ed8" stroke="#1e3a8a" stroke-width="4"/>
<rect x="165" y="40" width="70" height="15" fill="#1e40af" stroke="#1e3a8a" stroke-width="3.5"/>
<line x1="200" y1="40" x2="200" y2="26" stroke="#1e293b" stroke-width="3.5"/>
<circle cx="200" cy="25" r="3" fill="#ef4444"/>
<polygon points="152,72 172,72 152,108" fill="#bfdbfe" opacity=".7"/>
<polygon points="204,114 228,114 204,156" fill="#bfdbfe" opacity=".7"/>
<polygon points="152,166 172,166 152,202" fill="#bfdbfe" opacity=".7"/>
<path d="M 172 56 V 238 M 200 56 V 238 M 228 56 V 238 M 146 84 H 254 M 146 112 H 254 M 146 140 H 254 M 146 168 H 254 M 146 196 H 254 M 146 224 H 254" stroke="#1e40af" stroke-width="2.5"/>
<rect x="178" y="212" width="44" height="28" fill="#bfdbfe" stroke="#1e3a8a" stroke-width="3"/>
<rect x="170" y="206" width="60" height="7" rx="2" fill="#1e3a8a"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'building');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 183, 'tower', 'tower', 'タワー', 'tawaa', '高塔', 'city', '#f8fafc', '#e2e8f0', '<g stroke-linecap="round" stroke-linejoin="round">
<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke="#ef4444" fill="none">
<path d="M 108 240 L 145 160 L 178 112 L 190 72" stroke-width="9"/>
<path d="M 292 240 L 255 160 L 222 112 L 210 72" stroke-width="9"/>
<path d="M 150 240 L 168 175 L 192 125" stroke-width="6"/>
<path d="M 250 240 L 232 175 L 208 125" stroke-width="6"/>
<path d="M 150 240 Q 200 174 250 240" stroke-width="6"/>
<path d="M 118 222 L 142 222 M 122 204 L 137 204 M 132 186 L 162 186 M 282 222 L 258 222 M 278 204 L 263 204 M 268 186 L 238 186" stroke-width="4"/>
<path d="M 126 222 L 136 204 L 146 222 L 156 204 M 274 222 L 264 204 L 254 222 L 244 204" stroke-width="3"/>
<path d="M 142 160 H 258 M 155 142 H 245 M 170 162 L 185 144 M 230 162 L 215 144" stroke-width="4"/>
<path d="M 185 104 H 215 M 188 90 H 212 M 186 104 L 190 90 M 214 104 L 210 90" stroke-width="3.5"/>
</g>
<path d="M 162 142 L 238 142 L 232 120 L 168 120 Z" fill="#f8fafc" stroke="#991b1b" stroke-width="3.5"/>
<path d="M 166 128 H 234 V 135 H 166 Z" fill="#38bdf8" stroke="#991b1b" stroke-width="2"/>
<path d="M 182 88 L 218 88 L 214 72 L 186 72 Z" fill="#f8fafc" stroke="#991b1b" stroke-width="3.5"/>
<path d="M 185 78 H 215 V 83 H 185 Z" fill="#38bdf8"/>
<line x1="200" y1="72" x2="200" y2="28" stroke="#ef4444" stroke-width="7"/>
<line x1="200" y1="56" x2="200" y2="44" stroke="#f8fafc" stroke-width="7"/>
<line x1="200" y1="72" x2="200" y2="28" stroke="#991b1b" stroke-width="1.5"/>
<circle cx="200" cy="28" r="4" fill="#ef4444" stroke="#991b1b" stroke-width="2"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'tower');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 184, 'farm', 'farm', 'のうじょう', 'noujou', '农场', 'city', '#f8fafc', '#e2e8f0', '<g stroke-linecap="round" stroke-linejoin="round">
<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<circle cx="82" cy="58" r="18" fill="#facc15" stroke="#f59e0b" stroke-width="3"/>
<ellipse cx="292" cy="64" rx="30" ry="13" fill="#ffffff" stroke="#cbd5e1" stroke-width="3"/>
<rect x="232" y="92" width="42" height="143" fill="#e2e8f0" stroke="#64748b" stroke-width="3.5"/>
<path d="M 232 92 A 21 18 0 0 1 274 92 Z" fill="#94a3b8" stroke="#475569" stroke-width="3.5"/>
<path d="M 232 120 H 274 M 232 150 H 274 M 232 180 H 274" stroke="#94a3b8" stroke-width="2.5"/>
<rect x="95" y="135" width="130" height="100" fill="#ef4444" stroke="#7f1d1d" stroke-width="4"/>
<path d="M 85 138 L 112 96 L 145 80 L 165 80 L 198 96 L 225 138 Z" fill="#991b1b" stroke="#450a0a" stroke-width="4"/>
<rect x="140" y="98" width="30" height="26" fill="#7f1d1d" stroke="#ffffff" stroke-width="3"/>
<path d="M 140 98 L 170 124 M 170 98 L 140 124" stroke="#ffffff" stroke-width="2.5"/>
<rect x="120" y="166" width="70" height="69" fill="#b91c1c" stroke="#ffffff" stroke-width="4"/>
<path d="M 120 166 L 190 235 M 190 166 L 120 235 M 155 166 V 235" stroke="#ffffff" stroke-width="3"/>
<path d="M 68 214 H 340 V 248 H 68 Z" fill="#92400e"/>
<path d="M 82 248 L 158 214 M 140 248 L 188 214 M 200 248 L 214 214 M 260 248 L 240 214 M 318 248 L 266 214" stroke="#78350f" stroke-width="4"/>
<g fill="none" stroke="#22c55e" stroke-width="3.5">
<path d="M 102 234 Q 106 224 112 232 M 152 234 Q 156 224 162 232 M 202 234 Q 206 224 212 232 M 252 234 Q 256 224 262 232 M 298 234 Q 302 224 308 232"/>
<path d="M 134 222 Q 138 215 143 221 M 184 222 Q 188 215 193 221 M 234 222 Q 238 215 243 221 M 280 222 Q 284 215 289 221"/>
</g>
<path d="M 74 188 V 236 M 102 188 V 236 M 66 198 H 110 M 66 214 H 110" stroke="#b45309" stroke-width="4"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'farm');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 185, 'beach', 'beach', 'ビーチ', 'biichi', '海滩', 'city', '#f8fafc', '#e2e8f0', '<g stroke-linecap="round" stroke-linejoin="round">
<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<path d="M 60 130 Q 200 114 340 130 L 340 196 Q 200 210 60 196 Z" fill="#0ea5e9"/>
<path d="M 68 156 Q 90 148 112 156 T 156 156 M 234 150 Q 256 142 278 150 T 322 150" fill="none" stroke="#ffffff" stroke-width="3.5"/>
<path d="M 60 188 Q 200 170 340 188 L 340 248 L 60 248 Z" fill="#fde68a" stroke="#d97706" stroke-width="3"/>
<path d="M 64 190 Q 90 180 116 188 T 168 188 M 250 184 Q 276 176 302 184 T 336 184" fill="none" stroke="#ffffff" stroke-width="3"/>
<line x1="175" y1="116" x2="188" y2="232" stroke="#92400e" stroke-width="4.5"/>
<path d="M 105 128 Q 132 74 175 62 Q 148 92 140 130 Q 122 122 105 128 Z" fill="#ef4444" stroke="#991b1b" stroke-width="3"/>
<path d="M 140 130 Q 148 92 175 62 Q 168 96 175 130 Q 157 122 140 130 Z" fill="#ffffff" stroke="#991b1b" stroke-width="3"/>
<path d="M 175 130 Q 168 96 175 62 Q 202 92 210 130 Q 193 122 175 130 Z" fill="#ef4444" stroke="#991b1b" stroke-width="3"/>
<path d="M 210 130 Q 202 92 175 62 Q 218 74 245 128 Q 228 122 210 130 Z" fill="#ffffff" stroke="#991b1b" stroke-width="3"/>
<circle cx="175" cy="60" r="4.5" fill="#facc15" stroke="#991b1b" stroke-width="2.5"/>
<g stroke="#78350f" stroke-width="5" fill="none">
<path d="M 230 232 L 252 196 L 294 164"/>
<path d="M 266 232 L 252 196 L 218 232"/>
<line x1="228" y1="232" x2="276" y2="232"/>
</g>
<polygon points="250,192 292,162 288,178 256,204" fill="#f8fafc" stroke="#334155" stroke-width="3"/>
<polygon points="218,222 250,192 256,204 236,228" fill="#fb7185" stroke="#334155" stroke-width="3"/>
<line x1="244" y1="212" x2="262" y2="216" stroke="#78350f" stroke-width="4"/>
<polygon points="112,224 116,216 120,224 128,222 122,230 124,238 116,234 108,238 110,230 104,222" fill="#f97316" stroke="#c2410c" stroke-width="2.5"/>
<path d="M 306 224 A 10 8 0 0 1 322 226 L 314 230 Z" fill="#f472b6" stroke="#9d174d" stroke-width="2.5"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'beach');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 186, 'car', 'car', 'くるま', 'kuruma', '汽车', 'city', '#f8fafc', '#e2e8f0', '<g stroke-linecap="round" stroke-linejoin="round">
<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<path d="M 92 205 L 98 178 Q 102 168 122 164 L 142 136 Q 148 128 162 128 L 238 128 Q 252 128 260 138 L 280 164 Q 300 168 305 182 L 308 205 Q 308 214 298 214 L 90 214 Q 85 214 92 205 Z" fill="#ef4444" stroke="#7f1d1d" stroke-width="4"/>
<path d="M 92 204 H 308 V 214 H 92 Z" fill="#b91c1c"/>
<path d="M 158 136 L 194 136 L 194 160 L 138 160 Z" fill="#bae6fd" stroke="#7f1d1d" stroke-width="3"/>
<path d="M 204 136 L 236 136 Q 246 136 252 144 L 268 160 L 204 160 Z" fill="#bae6fd" stroke="#7f1d1d" stroke-width="3"/>
<path d="M 212 140 L 226 140 L 216 156 L 208 156 Z" fill="#e0f2fe"/>
<line x1="199" y1="164" x2="199" y2="206" stroke="#7f1d1d" stroke-width="2.5"/>
<rect x="180" y="169" width="13" height="4" rx="2" fill="#7f1d1d"/>
<rect x="208" y="169" width="13" height="4" rx="2" fill="#7f1d1d"/>
<path d="M 290 173 L 303 178 L 305 188 L 290 186 Z" fill="#fef08a" stroke="#78350f" stroke-width="2"/>
<rect x="89" y="176" width="8" height="14" rx="2" fill="#f97316" stroke="#7f1d1d" stroke-width="2"/>
<circle cx="138" cy="212" r="24" fill="#1e293b" stroke="#0f172a" stroke-width="3"/>
<circle cx="264" cy="212" r="24" fill="#1e293b" stroke="#0f172a" stroke-width="3"/>
<circle cx="138" cy="212" r="11" fill="#e2e8f0" stroke="#64748b" stroke-width="3"/>
<circle cx="264" cy="212" r="11" fill="#e2e8f0" stroke="#64748b" stroke-width="3"/>
<circle cx="138" cy="212" r="3" fill="#64748b"/>
<circle cx="264" cy="212" r="3" fill="#64748b"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'car');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 187, 'bus', 'bus', 'バス', 'basu', '公交车', 'city', '#f8fafc', '#e2e8f0', '<g stroke-linecap="round" stroke-linejoin="round">
<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<rect x="82" y="102" width="236" height="122" rx="16" fill="#f59e0b" stroke="#78350f" stroke-width="4"/>
<rect x="96" y="94" width="190" height="12" rx="6" fill="#fbbf24" stroke="#78350f" stroke-width="3.5"/>
<rect x="258" y="111" width="48" height="16" rx="3" fill="#1e293b" stroke="#78350f" stroke-width="2.5"/>
<path d="M 266 119 H 298" stroke="#fb923c" stroke-width="3" stroke-dasharray="4 3"/>
<g fill="#bae6fd" stroke="#78350f" stroke-width="3.5">
<rect x="94" y="134" width="28" height="36" rx="4"/>
<rect x="128" y="134" width="28" height="36" rx="4"/>
<rect x="162" y="134" width="28" height="36" rx="4"/>
<rect x="196" y="134" width="28" height="36" rx="4"/>
<rect x="268" y="134" width="38" height="36" rx="6"/>
</g>
<rect x="230" y="132" width="30" height="92" rx="3" fill="#fde68a" stroke="#78350f" stroke-width="3"/>
<rect x="234" y="136" width="22" height="34" fill="#bae6fd" stroke="#78350f" stroke-width="2.5"/>
<line x1="245" y1="132" x2="245" y2="224" stroke="#78350f" stroke-width="2.5"/>
<path d="M 84 178 H 230 M 260 178 H 316 V 190 H 84 Z" fill="#d97706" opacity=".65"/>
<circle cx="306" cy="198" r="5" fill="#fef08a" stroke="#78350f" stroke-width="2"/>
<rect x="296" y="212" width="22" height="10" rx="3" fill="#78350f"/>
<circle cx="132" cy="224" r="22" fill="#1e293b" stroke="#0f172a" stroke-width="3"/>
<circle cx="276" cy="224" r="22" fill="#1e293b" stroke="#0f172a" stroke-width="3"/>
<circle cx="132" cy="224" r="10" fill="#e2e8f0" stroke="#64748b" stroke-width="3"/>
<circle cx="276" cy="224" r="10" fill="#e2e8f0" stroke="#64748b" stroke-width="3"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'bus');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 188, 'train', 'train', 'でんしゃ', 'densha', '火车', 'city', '#f8fafc', '#e2e8f0', '<g stroke-linecap="round" stroke-linejoin="round">
<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g fill="#e2e8f0" stroke="#94a3b8" stroke-width="2.5">
<circle cx="292" cy="122" r="10"/>
<circle cx="306" cy="108" r="13"/>
<circle cx="322" cy="92" r="15"/>
</g>
<path d="M 74 238 H 328 M 74 245 H 328" stroke="#64748b" stroke-width="4"/>
<path d="M 82 234 V 248 M 104 234 V 248 M 126 234 V 248 M 148 234 V 248 M 170 234 V 248 M 192 234 V 248 M 214 234 V 248 M 236 234 V 248 M 258 234 V 248 M 280 234 V 248 M 302 234 V 248" stroke="#78350f" stroke-width="5"/>
<rect x="78" y="140" width="115" height="76" rx="6" fill="#3b82f6" stroke="#1e3a8a" stroke-width="4"/>
<rect x="74" y="132" width="122" height="10" rx="5" fill="#1e3a8a"/>
<g fill="#bae6fd" stroke="#1e3a8a" stroke-width="3">
<rect x="88" y="152" width="24" height="24" rx="2"/>
<rect x="122" y="152" width="24" height="24" rx="2"/>
<rect x="156" y="152" width="24" height="24" rx="2"/>
</g>
<circle cx="102" cy="222" r="13" fill="#1e293b" stroke="#0f172a" stroke-width="3"/>
<circle cx="168" cy="222" r="13" fill="#1e293b" stroke="#0f172a" stroke-width="3"/>
<rect x="190" y="196" width="18" height="8" fill="#1e293b"/>
<rect x="206" y="128" width="58" height="92" fill="#ef4444" stroke="#7f1d1d" stroke-width="4"/>
<rect x="200" y="120" width="70" height="12" rx="4" fill="#7f1d1d"/>
<rect x="216" y="140" width="34" height="28" rx="3" fill="#bae6fd" stroke="#7f1d1d" stroke-width="3"/>
<rect x="264" y="162" width="50" height="58" rx="8" fill="#1e293b" stroke="#0f172a" stroke-width="4"/>
<path d="M 282 162 L 280 140 L 296 140 L 294 162 Z" fill="#1e293b" stroke="#0f172a" stroke-width="3"/>
<rect x="306" y="168" width="12" height="48" rx="4" fill="#ef4444" stroke="#7f1d1d" stroke-width="3"/>
<circle cx="314" cy="156" r="8" fill="#fde047" stroke="#78350f" stroke-width="3"/>
<polygon points="306,206 326,226 304,226" fill="#ef4444" stroke="#7f1d1d" stroke-width="3"/>
<circle cx="230" cy="218" r="20" fill="#1e293b" stroke="#0f172a" stroke-width="3"/>
<circle cx="282" cy="218" r="20" fill="#1e293b" stroke="#0f172a" stroke-width="3"/>
<circle cx="230" cy="218" r="13" fill="#ef4444"/>
<circle cx="282" cy="218" r="13" fill="#ef4444"/>
<line x1="230" y1="221" x2="282" y2="221" stroke="#cbd5e1" stroke-width="4"/>
<circle cx="230" cy="221" r="4.5" fill="#e2e8f0" stroke="#334155" stroke-width="2"/>
<circle cx="282" cy="221" r="4.5" fill="#e2e8f0" stroke="#334155" stroke-width="2"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'train');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 189, 'subway', 'subway', 'ちかてつ', 'chikatetsu', '地铁', 'city', '#f8fafc', '#e2e8f0', '<g stroke-linecap="round" stroke-linejoin="round">
<path d="M 85 246 V 145 A 115 105 0 0 1 315 145 V 246 Z" fill="#64748b" stroke="#334155" stroke-width="4"/>
<path d="M 85 168 H 108 M 292 168 H 315 M 85 198 H 108 M 292 198 H 315 M 85 226 H 108 M 292 226 H 315" stroke="#475569" stroke-width="3"/>
<path d="M 108 246 V 148 A 92 82 0 0 1 292 148 V 246 Z" fill="#1e293b"/>
<path d="M 134 248 L 182 208 M 266 248 L 218 208" stroke="#94a3b8" stroke-width="4"/>
<path d="M 142 240 H 258 M 150 228 H 250 M 160 218 H 240" stroke="#78350f" stroke-width="5"/>
<path d="M 142 234 L 142 142 Q 142 108 200 108 Q 258 108 258 142 L 258 234 Z" fill="#e2e8f0" stroke="#0f172a" stroke-width="4"/>
<path d="M 142 202 H 258 V 230 Q 200 240 142 230 Z" fill="#3b82f6" stroke="#1e3a8a" stroke-width="3"/>
<path d="M 156 150 Q 156 126 200 126 Q 244 126 244 150 L 244 172 L 156 172 Z" fill="#0f172a" stroke="#334155" stroke-width="3.5"/>
<path d="M 168 132 L 160 166 M 182 130 L 174 168" stroke="#475569" stroke-width="4"/>
<rect x="188" y="112" width="24" height="8" rx="3" fill="#f97316"/>
<circle cx="165" cy="190" r="9" fill="#fef08a" stroke="#78350f" stroke-width="2.5"/>
<circle cx="235" cy="190" r="9" fill="#fef08a" stroke="#78350f" stroke-width="2.5"/>
<circle cx="165" cy="190" r="3.5" fill="#ffffff"/>
<circle cx="235" cy="190" r="3.5" fill="#ffffff"/>
<rect x="188" y="230" width="24" height="12" rx="2" fill="#334155" stroke="#0f172a" stroke-width="3"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'subway');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 190, 'bicycle', 'bicycle', 'じてんしゃ', 'jitensha', '自行车', 'city', '#f8fafc', '#e2e8f0', '<g stroke-linecap="round" stroke-linejoin="round">
<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g fill="none">
<circle cx="128" cy="192" r="44" stroke="#1e293b" stroke-width="7"/>
<circle cx="272" cy="192" r="44" stroke="#1e293b" stroke-width="7"/>
<circle cx="128" cy="192" r="37" stroke="#94a3b8" stroke-width="3"/>
<circle cx="272" cy="192" r="37" stroke="#94a3b8" stroke-width="3"/>
</g>
<g stroke="#cbd5e1" stroke-width="2">
<path d="M 128 155 V 229 M 91 192 H 165 M 102 166 L 154 218 M 154 166 L 102 218"/>
<path d="M 272 155 V 229 M 235 192 H 309 M 246 166 L 298 218 M 298 166 L 246 218"/>
</g>
<circle cx="128" cy="192" r="6" fill="#475569"/>
<circle cx="272" cy="192" r="6" fill="#475569"/>
<g fill="none" stroke="#ef4444" stroke-width="6">
<path d="M 128 192 L 192 196 L 172 126 Z"/>
<path d="M 172 126 L 244 122 L 256 154 L 192 196"/>
<path d="M 256 154 L 272 192" stroke-width="5"/>
</g>
<path d="M 192 184 L 128 187 M 192 208 L 128 197" stroke="#64748b" stroke-width="2.5"/>
<circle cx="192" cy="196" r="13" fill="#f8fafc" stroke="#334155" stroke-width="3"/>
<line x1="192" y1="196" x2="204" y2="210" stroke="#334155" stroke-width="4"/>
<rect x="198" y="208" width="14" height="5" rx="2" fill="#1e293b"/>
<line x1="172" y1="126" x2="168" y2="112" stroke="#64748b" stroke-width="4"/>
<path d="M 150 112 Q 168 106 188 112 L 184 118 L 154 118 Z" fill="#1e293b"/>
<path d="M 240 114 L 234 100" stroke="#64748b" stroke-width="4"/>
<path d="M 222 102 Q 242 94 252 104 Q 256 110 248 114" fill="none" stroke="#1e293b" stroke-width="4.5"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'bicycle');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 191, 'motorbike', 'motorbike', 'バイク', 'baiku', '摩托车', 'city', '#f8fafc', '#e2e8f0', '<g stroke-linecap="round" stroke-linejoin="round">
<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<circle cx="122" cy="196" r="38" fill="none" stroke="#1e293b" stroke-width="11"/>
<circle cx="278" cy="196" r="38" fill="none" stroke="#1e293b" stroke-width="11"/>
<circle cx="122" cy="196" r="25" fill="#e2e8f0" stroke="#94a3b8" stroke-width="4"/>
<circle cx="278" cy="196" r="25" fill="#e2e8f0" stroke="#94a3b8" stroke-width="4"/>
<circle cx="122" cy="196" r="7" fill="#334155"/>
<circle cx="278" cy="196" r="7" fill="#334155"/>
<path d="M 88 182 A 40 40 0 0 1 152 174" fill="none" stroke="#ef4444" stroke-width="6"/>
<path d="M 246 176 A 40 40 0 0 1 310 182" fill="none" stroke="#ef4444" stroke-width="6"/>
<line x1="122" y1="196" x2="180" y2="192" stroke="#475569" stroke-width="7"/>
<path d="M 175 200 Q 140 224 96 214" fill="none" stroke="#94a3b8" stroke-width="8"/>
<rect x="160" y="162" width="58" height="44" rx="8" fill="#64748b" stroke="#1e293b" stroke-width="3.5"/>
<path d="M 168 172 H 204 M 168 180 H 204" stroke="#334155" stroke-width="2.5"/>
<circle cx="188" cy="188" r="11" fill="#cbd5e1" stroke="#334155" stroke-width="3"/>
<path d="M 246 130 L 278 196" stroke="#64748b" stroke-width="6"/>
<path d="M 108 152 L 142 148 L 138 166 L 104 166 Z" fill="#ef4444" stroke="#7f1d1d" stroke-width="3"/>
<path d="M 118 156 Q 145 146 176 152 L 172 162 L 122 164 Z" fill="#1e293b"/>
<path d="M 172 150 Q 185 128 218 134 Q 234 138 230 154 L 205 166 L 178 164 Z" fill="#ef4444" stroke="#7f1d1d" stroke-width="3.5"/>
<path d="M 186 140 Q 200 134 216 138" fill="none" stroke="#fca5a5" stroke-width="3"/>
<path d="M 236 112 L 252 128" stroke="#1e293b" stroke-width="5"/>
<circle cx="256" cy="138" r="13" fill="#fef08a" stroke="#334155" stroke-width="3.5"/>
<line x1="238" y1="110" x2="230" y2="94" stroke="#1e293b" stroke-width="3"/>
<ellipse cx="227" cy="90" rx="9" ry="5.5" fill="#1e293b"/>
<path d="M 142 172 L 152 162 M 146 176 L 156 166" stroke="#f59e0b" stroke-width="4"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'motorbike');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 192, 'airplane', 'airplane', 'ひこうき', 'hikouki', '飞机', 'city', '#f8fafc', '#e2e8f0', '<g stroke-linecap="round" stroke-linejoin="round">
<ellipse cx="96" cy="208" rx="32" ry="14" fill="#ffffff" stroke="#cbd5e1" stroke-width="3"/>
<ellipse cx="296" cy="66" rx="28" ry="12" fill="#ffffff" stroke="#cbd5e1" stroke-width="3"/>
<path d="M 215 114 L 250 92 L 268 92 L 244 114 Z" fill="#93c5fd" stroke="#334155" stroke-width="3"/>
<path d="M 104 120 L 82 72 Q 80 66 90 68 L 132 82 L 148 118 Z" fill="#3b82f6" stroke="#1e3a8a" stroke-width="4"/>
<path d="M 112 146 L 76 164 L 118 160 Z" fill="#3b82f6" stroke="#1e3a8a" stroke-width="3.5"/>
<path d="M 96 124 Q 108 114 136 114 L 272 114 Q 306 114 324 131 Q 332 139 322 147 Q 300 162 266 162 L 128 162 Q 106 160 98 148 Z" fill="#f8fafc" stroke="#334155" stroke-width="4"/>
<path d="M 102 144 H 316 Q 298 160 266 162 L 128 162 Q 110 160 100 152 Z" fill="#3b82f6"/>
<path d="M 284 121 L 304 123 L 316 132 L 290 132 Z" fill="#1e293b"/>
<g fill="#3b82f6">
<rect x="136" y="122" width="8" height="10" rx="4"/>
<rect x="152" y="122" width="8" height="10" rx="4"/>
<rect x="168" y="122" width="8" height="10" rx="4"/>
<rect x="184" y="122" width="8" height="10" rx="4"/>
<rect x="200" y="122" width="8" height="10" rx="4"/>
<rect x="216" y="122" width="8" height="10" rx="4"/>
<rect x="232" y="122" width="8" height="10" rx="4"/>
<rect x="248" y="122" width="8" height="10" rx="4"/>
</g>
<path d="M 205 150 L 142 212 Q 138 218 150 218 L 186 218 L 258 152 Z" fill="#3b82f6" stroke="#1e3a8a" stroke-width="4"/>
<rect x="178" y="172" width="42" height="20" rx="9" fill="#cbd5e1" stroke="#334155" stroke-width="3"/>
<ellipse cx="216" cy="182" rx="5" ry="8" fill="#1e293b"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'airplane');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 193, 'ship', 'ship', 'ふね', 'fune', '轮船', 'city', '#f8fafc', '#e2e8f0', '<g stroke-linecap="round" stroke-linejoin="round">
<path d="M 152 122 L 156 94 L 178 94 L 182 122 Z" fill="#ef4444" stroke="#7f1d1d" stroke-width="3.5"/>
<rect x="154" y="90" width="26" height="9" rx="2" fill="#1e293b"/>
<path d="M 202 122 L 206 94 L 228 94 L 232 122 Z" fill="#ef4444" stroke="#7f1d1d" stroke-width="3.5"/>
<rect x="204" y="90" width="26" height="9" rx="2" fill="#1e293b"/>
<rect x="108" y="148" width="190" height="28" rx="3" fill="#f8fafc" stroke="#334155" stroke-width="3.5"/>
<rect x="130" y="122" width="150" height="26" rx="3" fill="#f8fafc" stroke="#334155" stroke-width="3.5"/>
<path d="M 238 122 L 284 122 L 296 148 L 238 148 Z" fill="#f8fafc" stroke="#334155" stroke-width="3.5"/>
<path d="M 246 128 H 282 L 288 138 H 246 Z" fill="#1e293b"/>
<g fill="#38bdf8" stroke="#334155" stroke-width="2">
<rect x="118" y="156" width="14" height="12" rx="2"/>
<rect x="140" y="156" width="14" height="12" rx="2"/>
<rect x="162" y="156" width="14" height="12" rx="2"/>
<rect x="184" y="156" width="14" height="12" rx="2"/>
<rect x="206" y="156" width="14" height="12" rx="2"/>
<rect x="228" y="156" width="14" height="12" rx="2"/>
<rect x="250" y="156" width="14" height="12" rx="2"/>
<rect x="138" y="129" width="13" height="11" rx="2"/>
<rect x="160" y="129" width="13" height="11" rx="2"/>
<rect x="182" y="129" width="13" height="11" rx="2"/>
<rect x="204" y="129" width="13" height="11" rx="2"/>
</g>
<line x1="300" y1="176" x2="300" y2="134" stroke="#334155" stroke-width="3.5"/>
<path d="M 302 136 L 320 141 L 302 147 Z" fill="#ef4444"/>
<path d="M 80 176 L 320 176 L 306 214 Q 298 232 272 232 L 122 232 Q 98 232 92 214 Z" fill="#1e3a8a" stroke="#0f172a" stroke-width="4"/>
<path d="M 97 219 L 303 219 Q 295 232 272 232 L 122 232 Q 103 232 97 219 Z" fill="#ef4444"/>
<g fill="#fde047" stroke="#0f172a" stroke-width="2">
<circle cx="112" cy="194" r="4.5"/>
<circle cx="136" cy="194" r="4.5"/>
<circle cx="160" cy="194" r="4.5"/>
<circle cx="184" cy="194" r="4.5"/>
<circle cx="208" cy="194" r="4.5"/>
<circle cx="232" cy="194" r="4.5"/>
<circle cx="256" cy="194" r="4.5"/>
<circle cx="280" cy="194" r="4.5"/>
</g>
<path d="M 62 236 Q 92 226 122 236 T 182 236 T 242 236 T 302 236 T 338 236 L 338 250 L 62 250 Z" fill="#38bdf8" stroke="#0369a1" stroke-width="3"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'ship');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 194, 'boat', 'boat', 'ボート', 'booto', '小船', 'city', '#f8fafc', '#e2e8f0', '<g stroke-linecap="round" stroke-linejoin="round">
<path d="M 196 66 L 226 72 L 196 82 Z" fill="#ef4444" stroke="#991b1b" stroke-width="2.5"/>
<line x1="196" y1="66" x2="196" y2="188" stroke="#78350f" stroke-width="5"/>
<path d="M 206 76 L 206 176 L 282 176 Z" fill="#ffffff" stroke="#64748b" stroke-width="3.5"/>
<path d="M 186 92 L 186 176 L 126 176 Z" fill="#f97316" stroke="#9a3412" stroke-width="3.5"/>
<line x1="192" y1="178" x2="286" y2="178" stroke="#78350f" stroke-width="4"/>
<path d="M 108 190 L 292 190 L 268 224 Q 262 234 246 234 L 154 234 Q 138 234 132 224 Z" fill="#b45309" stroke="#78350f" stroke-width="4"/>
<path d="M 128 208 H 276 M 140 221 H 264" stroke="#78350f" stroke-width="2.5"/>
<rect x="100" y="184" width="200" height="10" rx="4" fill="#92400e" stroke="#78350f" stroke-width="3.5"/>
<path d="M 68 238 Q 92 226 116 238 T 164 238 M 236 240 Q 262 228 288 240 T 336 238" fill="none" stroke="#0ea5e9" stroke-width="5"/>
<path d="M 92 248 Q 116 238 140 248 T 188 248 M 212 248 Q 236 238 260 248 T 308 248" fill="none" stroke="#38bdf8" stroke-width="5"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'boat');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 195, 'taxi', 'taxi', 'タクシー', 'takushii', '出租车', 'city', '#f8fafc', '#e2e8f0', '<g stroke-linecap="round" stroke-linejoin="round">
<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<rect x="178" y="108" width="44" height="18" rx="4" fill="#f8fafc" stroke="#1e293b" stroke-width="3.5"/>
<path d="M 188 117 H 212" stroke="#facc15" stroke-width="4"/>
<path d="M 92 205 L 98 178 Q 102 168 122 164 L 144 132 Q 150 126 164 126 L 236 126 Q 250 126 258 134 L 280 164 Q 300 168 305 182 L 308 205 Q 308 214 298 214 L 90 214 Q 85 214 92 205 Z" fill="#facc15" stroke="#78350f" stroke-width="4"/>
<path d="M 92 204 H 308 V 214 H 92 Z" fill="#eab308"/>
<path d="M 160 134 L 194 134 L 194 160 L 138 160 Z" fill="#bae6fd" stroke="#78350f" stroke-width="3"/>
<path d="M 204 134 L 236 134 Q 246 134 252 142 L 268 160 L 204 160 Z" fill="#bae6fd" stroke="#78350f" stroke-width="3"/>
<rect x="104" y="170" width="192" height="13" fill="#f8fafc" stroke="#78350f" stroke-width="2"/>
<g fill="#1e293b">
<rect x="108" y="171" width="12" height="5.5"/>
<rect x="132" y="171" width="12" height="5.5"/>
<rect x="156" y="171" width="12" height="5.5"/>
<rect x="180" y="171" width="12" height="5.5"/>
<rect x="204" y="171" width="12" height="5.5"/>
<rect x="228" y="171" width="12" height="5.5"/>
<rect x="252" y="171" width="12" height="5.5"/>
<rect x="276" y="171" width="12" height="5.5"/>
<rect x="120" y="176.5" width="12" height="5.5"/>
<rect x="144" y="176.5" width="12" height="5.5"/>
<rect x="168" y="176.5" width="12" height="5.5"/>
<rect x="192" y="176.5" width="12" height="5.5"/>
<rect x="216" y="176.5" width="12" height="5.5"/>
<rect x="240" y="176.5" width="12" height="5.5"/>
<rect x="264" y="176.5" width="12" height="5.5"/>
<rect x="288" y="176.5" width="8" height="5.5"/>
</g>
<line x1="199" y1="162" x2="199" y2="206" stroke="#78350f" stroke-width="2.5"/>
<rect x="180" y="188" width="13" height="4" rx="2" fill="#78350f"/>
<rect x="208" y="188" width="13" height="4" rx="2" fill="#78350f"/>
<path d="M 290 190 L 304 194 L 305 201 L 290 200 Z" fill="#fef08a" stroke="#78350f" stroke-width="2"/>
<circle cx="138" cy="212" r="24" fill="#1e293b" stroke="#0f172a" stroke-width="3"/>
<circle cx="264" cy="212" r="24" fill="#1e293b" stroke="#0f172a" stroke-width="3"/>
<circle cx="138" cy="212" r="11" fill="#e2e8f0" stroke="#64748b" stroke-width="3"/>
<circle cx="264" cy="212" r="11" fill="#e2e8f0" stroke="#64748b" stroke-width="3"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'taxi');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 196, 'truck', 'truck', 'トラック', 'torakku', '卡车', 'city', '#f8fafc', '#e2e8f0', '<g stroke-linecap="round" stroke-linejoin="round">
<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<rect x="72" y="92" width="152" height="122" rx="4" fill="#f8fafc" stroke="#334155" stroke-width="4"/>
<path d="M 92 96 V 194 M 112 96 V 194 M 132 96 V 194 M 152 96 V 194 M 172 96 V 194 M 192 96 V 194 M 212 96 V 194" stroke="#cbd5e1" stroke-width="3"/>
<rect x="72" y="196" width="152" height="18" fill="#94a3b8" stroke="#334155" stroke-width="3"/>
<path d="M 224 214 L 224 128 Q 224 118 236 118 L 282 118 Q 292 118 298 128 L 316 164 L 322 168 L 322 214 Z" fill="#3b82f6" stroke="#1e3a8a" stroke-width="4"/>
<path d="M 236 130 L 278 130 Q 285 130 289 137 L 302 162 L 236 162 Z" fill="#bae6fd" stroke="#1e3a8a" stroke-width="3.5"/>
<line x1="232" y1="166" x2="232" y2="212" stroke="#1e3a8a" stroke-width="2.5"/>
<rect x="238" y="170" width="14" height="4" rx="2" fill="#1e3a8a"/>
<rect x="310" y="178" width="11" height="15" rx="2" fill="#fef08a" stroke="#78350f" stroke-width="2"/>
<rect x="302" y="204" width="22" height="10" rx="2" fill="#94a3b8" stroke="#334155" stroke-width="3"/>
<rect x="226" y="214" width="46" height="9" fill="#64748b" stroke="#1e293b" stroke-width="3"/>
<circle cx="112" cy="220" r="22" fill="#1e293b" stroke="#0f172a" stroke-width="3"/>
<circle cx="182" cy="220" r="22" fill="#1e293b" stroke="#0f172a" stroke-width="3"/>
<circle cx="282" cy="220" r="22" fill="#1e293b" stroke="#0f172a" stroke-width="3"/>
<circle cx="112" cy="220" r="10" fill="#e2e8f0" stroke="#64748b" stroke-width="3"/>
<circle cx="182" cy="220" r="10" fill="#e2e8f0" stroke="#64748b" stroke-width="3"/>
<circle cx="282" cy="220" r="10" fill="#e2e8f0" stroke="#64748b" stroke-width="3"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'truck');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 197, 'helicopter', 'helicopter', 'ヘリコプター', 'herikoputaa', '直升机', 'city', '#f8fafc', '#e2e8f0', '<g stroke-linecap="round" stroke-linejoin="round">
<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke="#334155" stroke-width="5">
<line x1="48" y1="108" x2="92" y2="108"/>
<line x1="70" y1="108" x2="81" y2="89"/>
<line x1="70" y1="108" x2="81" y2="127"/>
<line x1="70" y1="108" x2="59" y2="127"/>
<line x1="70" y1="108" x2="59" y2="89"/>
</g>
<circle cx="70" cy="108" r="5.5" fill="#1e293b"/>
<path d="M 84 128 L 66 92 L 82 90 L 104 130 Z" fill="#ef4444" stroke="#7f1d1d" stroke-width="3.5"/>
<path d="M 168 142 L 74 122 L 72 142 L 168 166 Z" fill="#ef4444" stroke="#7f1d1d" stroke-width="3.5"/>
<path d="M 140 156 Q 140 118 192 106 L 238 106 Q 282 110 296 142 Q 304 162 288 178 Q 268 194 210 194 L 168 188 Q 140 180 140 156 Z" fill="#ef4444" stroke="#7f1d1d" stroke-width="4"/>
<path d="M 144 168 Q 200 182 292 162 Q 284 182 252 190 L 170 188 Q 148 182 144 168 Z" fill="#f8fafc" opacity=".9"/>
<path d="M 236 114 Q 272 118 286 142 Q 294 158 282 168 L 236 168 Z" fill="#7dd3fc" stroke="#7f1d1d" stroke-width="3.5"/>
<path d="M 248 120 Q 268 124 278 138" fill="none" stroke="#ffffff" stroke-width="3.5"/>
<rect x="184" y="124" width="36" height="26" rx="5" fill="#bae6fd" stroke="#7f1d1d" stroke-width="3"/>
<rect x="192" y="84" width="14" height="22" fill="#475569" stroke="#1e293b" stroke-width="3"/>
<rect x="62" y="74" width="276" height="9" rx="4.5" fill="#1e293b"/>
<circle cx="200" cy="78" r="9" fill="#64748b" stroke="#1e293b" stroke-width="3"/>
<path d="M 178 190 L 172 218 M 258 190 L 264 218" stroke="#334155" stroke-width="4"/>
<path d="M 150 222 Q 200 228 282 222 Q 292 220 296 212" fill="none" stroke="#1e293b" stroke-width="6"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'helicopter');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 198, 'rocket', 'rocket', 'ロケット', 'roketto', '火箭', 'city', '#f8fafc', '#e2e8f0', '<g stroke-linecap="round" stroke-linejoin="round">
<g fill="#f1f5f9" stroke="#cbd5e1" stroke-width="2.5">
<circle cx="164" cy="234" r="14"/>
<circle cx="236" cy="234" r="14"/>
<circle cx="184" cy="244" r="12"/>
<circle cx="216" cy="244" r="12"/>
</g>
<path d="M 182 196 Q 168 222 200 248 Q 232 222 218 196 Z" fill="#f97316" stroke="#c2410c" stroke-width="3"/>
<path d="M 190 196 Q 184 214 200 234 Q 216 214 210 196 Z" fill="#fde047"/>
<path d="M 168 140 Q 138 164 134 202 L 170 190 Z" fill="#ef4444" stroke="#991b1b" stroke-width="4"/>
<path d="M 232 140 Q 262 164 266 202 L 230 190 Z" fill="#ef4444" stroke="#991b1b" stroke-width="4"/>
<path d="M 200 34 Q 232 66 234 116 L 232 182 Q 232 196 218 196 L 182 196 Q 168 196 168 182 L 166 116 Q 168 66 200 34 Z" fill="#f8fafc" stroke="#334155" stroke-width="4"/>
<path d="M 218 90 L 231 90 L 232 182 Q 232 196 218 196 L 208 196 Q 218 150 218 90 Z" fill="#e2e8f0"/>
<path d="M 200 34 Q 224 58 231 88 L 169 88 Q 176 58 200 34 Z" fill="#ef4444" stroke="#991b1b" stroke-width="4"/>
<circle cx="200" cy="126" r="20" fill="#38bdf8" stroke="#334155" stroke-width="5"/>
<path d="M 190 118 A 12 12 0 0 1 206 116" fill="none" stroke="#ffffff" stroke-width="3.5"/>
<rect x="180" y="192" width="40" height="12" rx="3" fill="#64748b" stroke="#1e293b" stroke-width="3.5"/>
<path d="M 108 74 Q 110 84 120 86 Q 110 88 108 98 Q 106 88 96 86 Q 106 84 108 74 Z" fill="#facc15"/>
<path d="M 298 100 Q 300 110 310 112 Q 300 114 298 124 Q 296 114 286 112 Q 296 110 298 100 Z" fill="#facc15"/>
<circle cx="292" cy="176" r="4" fill="#93c5fd"/>
<circle cx="112" cy="156" r="4" fill="#93c5fd"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'rocket');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 199, 'ambulance', 'ambulance', 'きゅうきゅうしゃ', 'kyuukyuusha', '救护车', 'city', '#f8fafc', '#e2e8f0', '<g stroke-linecap="round" stroke-linejoin="round">
<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<rect x="226" y="104" width="58" height="10" rx="2" fill="#334155"/>
<rect x="230" y="92" width="22" height="14" rx="4" fill="#ef4444" stroke="#991b1b" stroke-width="2.5"/>
<rect x="258" y="92" width="22" height="14" rx="4" fill="#3b82f6" stroke="#1e3a8a" stroke-width="2.5"/>
<path d="M 224 98 L 214 94 M 286 98 L 296 94" stroke="#fbbf24" stroke-width="3"/>
<rect x="82" y="102" width="140" height="114" rx="6" fill="#ffffff" stroke="#475569" stroke-width="4"/>
<path d="M 222 216 L 222 126 Q 222 116 234 116 L 270 116 Q 280 116 286 126 L 304 160 L 314 166 L 314 216 Z" fill="#ffffff" stroke="#475569" stroke-width="4"/>
<path d="M 82 182 H 222 V 196 H 82 Z" fill="#ef4444"/>
<path d="M 222 182 H 314 V 196 H 222 Z" fill="#ef4444"/>
<path d="M 236 128 L 266 128 Q 272 128 276 135 L 288 158 L 236 158 Z" fill="#bae6fd" stroke="#475569" stroke-width="3.5"/>
<rect x="182" y="122" width="26" height="26" rx="3" fill="#bae6fd" stroke="#475569" stroke-width="3"/>
<path d="M 140 120 H 156 V 134 H 170 V 150 H 156 V 164 H 140 V 150 H 126 V 134 H 140 Z" fill="#ef4444"/>
<line x1="232" y1="162" x2="232" y2="214" stroke="#475569" stroke-width="2.5"/>
<rect x="238" y="166" width="13" height="4" rx="2" fill="#475569"/>
<rect x="304" y="174" width="9" height="13" rx="2" fill="#fef08a" stroke="#78350f" stroke-width="2"/>
<rect x="296" y="206" width="20" height="9" rx="2" fill="#94a3b8" stroke="#334155" stroke-width="3"/>
<circle cx="128" cy="216" r="22" fill="#1e293b" stroke="#0f172a" stroke-width="3"/>
<circle cx="272" cy="216" r="22" fill="#1e293b" stroke="#0f172a" stroke-width="3"/>
<circle cx="128" cy="216" r="10" fill="#e2e8f0" stroke="#64748b" stroke-width="3"/>
<circle cx="272" cy="216" r="10" fill="#e2e8f0" stroke="#64748b" stroke-width="3"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'ambulance');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 200, 'balloon', 'balloon', 'ききゅう', 'kikyuu', '热气球', 'city', '#f8fafc', '#e2e8f0', '<g stroke-linecap="round" stroke-linejoin="round">
<ellipse cx="94" cy="122" rx="28" ry="13" fill="#ffffff" stroke="#cbd5e1" stroke-width="3"/>
<ellipse cx="308" cy="92" rx="26" ry="12" fill="#ffffff" stroke="#cbd5e1" stroke-width="3"/>
<path d="M 200 32 C 145 32 118 68 122 108 C 125 142 152 164 176 184 L 224 184 C 248 164 275 142 278 108 C 282 68 255 32 200 32 Z" fill="#ef4444"/>
<path d="M 168 36 C 146 72 146 140 176 184 L 192 184 C 176 140 178 60 196 33 Z" fill="#22c55e"/>
<path d="M 232 36 C 254 72 254 140 224 184 L 208 184 C 224 140 222 60 204 33 Z" fill="#3b82f6"/>
<path d="M 156 42 C 130 60 120 88 124 112 C 128 140 146 162 176 184 C 148 140 146 72 168 36 Z" fill="#f97316"/>
<path d="M 244 42 C 270 60 280 88 276 112 C 272 140 254 162 224 184 C 252 140 254 72 232 36 Z" fill="#a855f7"/>
<path d="M 200 32 C 184 60 182 140 192 184 L 208 184 C 218 140 216 60 200 32 Z" fill="#facc15"/>
<path d="M 200 32 C 145 32 118 68 122 108 C 125 142 152 164 176 184 L 224 184 C 248 164 275 142 278 108 C 282 68 255 32 200 32 Z" fill="none" stroke="#7f1d1d" stroke-width="4"/>
<rect x="178" y="180" width="44" height="10" rx="3" fill="#78350f"/>
<path d="M 182 190 L 180 212 M 192 190 L 192 212 M 208 190 L 208 212 M 218 190 L 220 212" stroke="#78350f" stroke-width="2.5"/>
<path d="M 176 214 L 224 214 L 220 244 L 180 244 Z" fill="#b45309" stroke="#78350f" stroke-width="3.5"/>
<path d="M 178 224 H 222 M 179 234 H 221 M 190 214 L 190 244 M 200 214 V 244 M 210 214 L 210 244" stroke="#78350f" stroke-width="2"/>
<rect x="174" y="210" width="52" height="8" rx="3" fill="#92400e" stroke="#78350f" stroke-width="3"/>
<path d="M 168 222 Q 174 218 180 222 L 178 236 L 170 236 Z" fill="#fde68a" stroke="#92400e" stroke-width="2.5"/>
<path d="M 220 222 Q 226 218 232 222 L 230 236 L 222 236 Z" fill="#fde68a" stroke="#92400e" stroke-width="2.5"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'balloon');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 201, 'book', 'book', 'ほん', 'hon', '书', 'study', '#f5f3ff', '#ede9fe', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<path d="M 85 200 L 200 216 L 315 200 L 315 214 L 200 231 L 85 214 Z" fill="#4f46e5" stroke="#1e293b" stroke-width="3.5" stroke-linejoin="round"/>
<path d="M 90 192 L 198 208 L 198 222 L 90 206 Z" fill="#e2e8f0" stroke="#1e293b" stroke-width="3" stroke-linejoin="round"/>
<path d="M 202 208 L 310 192 L 310 206 L 202 222 Z" fill="#cbd5e1" stroke="#1e293b" stroke-width="3" stroke-linejoin="round"/>
<path d="M 95 92 Q 150 82 200 105 L 200 208 Q 150 188 95 196 Z" fill="#ffffff" stroke="#1e293b" stroke-width="3.5" stroke-linejoin="round"/>
<path d="M 200 105 Q 250 82 305 92 L 305 196 Q 250 188 200 208 Z" fill="#f8fafc" stroke="#1e293b" stroke-width="3.5" stroke-linejoin="round"/>
<line x1="200" y1="105" x2="200" y2="208" stroke="#94a3b8" stroke-width="2.5"/>
<path d="M 114 116 Q 150 110 182 122 M 114 136 Q 150 130 182 142 M 114 156 Q 150 150 182 162 M 114 176 Q 145 170 168 178" fill="none" stroke="#94a3b8" stroke-width="3" stroke-linecap="round"/>
<path d="M 218 122 Q 250 112 286 118 M 218 142 Q 250 132 286 138" fill="none" stroke="#94a3b8" stroke-width="3" stroke-linecap="round"/>
<rect x="220" y="156" width="62" height="28" rx="4" fill="#bfdbfe" stroke="#3b82f6" stroke-width="2.5"/>
<path d="M 256 89 L 256 146 L 265 138 L 274 146 L 274 88 Z" fill="#ef4444" stroke="#1e293b" stroke-width="2.5" stroke-linejoin="round"/>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'book');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 202, 'notebook', 'notebook', 'ノート', 'nooto', '笔记本', 'study', '#f5f3ff', '#ede9fe', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g transform="rotate(-4 200 150)" stroke-linecap="round" stroke-linejoin="round">
  <rect x="118" y="62" width="180" height="176" rx="8" fill="#f1f5f9" stroke="#1e293b" stroke-width="3.5"/>
  <line x1="126" y1="72" x2="126" y2="228" stroke="#cbd5e1" stroke-width="2"/>
  <rect x="106" y="54" width="180" height="178" rx="8" fill="#60a5fa" stroke="#1e293b" stroke-width="3.5"/>
  <rect x="106" y="54" width="26" height="178" rx="8" fill="#3b82f6" stroke="#1e293b" stroke-width="3"/>
  <rect x="142" y="92" width="122" height="72" rx="6" fill="#ffffff" stroke="#1e293b" stroke-width="3"/>
  <line x1="156" y1="118" x2="250" y2="118" stroke="#94a3b8" stroke-width="3.5"/>
  <line x1="156" y1="138" x2="224" y2="138" stroke="#94a3b8" stroke-width="3.5"/>
  <path d="M 158 182 L 248 182 M 158 200 L 230 200" stroke="#bfdbfe" stroke-width="4"/>
  <circle cx="119" cy="76" r="4" fill="#1e293b"/><circle cx="119" cy="97" r="4" fill="#1e293b"/><circle cx="119" cy="118" r="4" fill="#1e293b"/><circle cx="119" cy="139" r="4" fill="#1e293b"/><circle cx="119" cy="160" r="4" fill="#1e293b"/><circle cx="119" cy="181" r="4" fill="#1e293b"/><circle cx="119" cy="202" r="4" fill="#1e293b"/><circle cx="119" cy="221" r="4" fill="#1e293b"/>
  <path d="M 94 80 C 94 68 116 68 116 80 M 94 101 C 94 89 116 89 116 101 M 94 122 C 94 110 116 110 116 122 M 94 143 C 94 131 116 131 116 143 M 94 164 C 94 152 116 152 116 164 M 94 185 C 94 173 116 173 116 185 M 94 206 C 94 194 116 194 116 206 M 94 225 C 94 213 116 213 116 225" fill="none" stroke="#334155" stroke-width="4.5"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'notebook');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 203, 'pencil', 'pencil', 'えんぴつ', 'enpitsu', '铅笔', 'study', '#f5f3ff', '#ede9fe', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<path d="M 92 234 Q 112 244 134 232" fill="none" stroke="#64748b" stroke-width="3.5" stroke-linecap="round"/>
<g transform="translate(200,142) rotate(45)" stroke-linecap="round" stroke-linejoin="round">
  <rect x="-17" y="-114" width="34" height="26" rx="7" fill="#f472b6" stroke="#1e293b" stroke-width="3.5"/>
  <rect x="-18" y="-90" width="36" height="18" fill="#cbd5e1" stroke="#1e293b" stroke-width="3.5"/>
  <line x1="-8" y1="-88" x2="-8" y2="-74" stroke="#94a3b8" stroke-width="2.5"/>
  <line x1="8" y1="-88" x2="8" y2="-74" stroke="#94a3b8" stroke-width="2.5"/>
  <rect x="-18" y="-72" width="36" height="130" fill="#facc15" stroke="#1e293b" stroke-width="3.5"/>
  <line x1="-6" y1="-70" x2="-6" y2="56" stroke="#eab308" stroke-width="3"/>
  <line x1="6" y1="-70" x2="6" y2="56" stroke="#ca8a04" stroke-width="3"/>
  <polygon points="-18,58 18,58 0,102" fill="#fed7aa" stroke="#1e293b" stroke-width="3.5"/>
  <polygon points="-5.5,86 5.5,86 0,102" fill="#1e293b"/>
</g>
<path d="M 268 206 q 16 4 12 18 q -14 4 -16 -6" fill="#fdba74" stroke="#1e293b" stroke-width="2.5" stroke-linejoin="round"/>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'pencil');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 204, 'pen', 'pen', 'ペン', 'pen', '钢笔', 'study', '#f5f3ff', '#ede9fe', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g transform="translate(172,142) rotate(35)" stroke-linecap="round" stroke-linejoin="round">
  <path d="M -19 4 L -21 -86 Q 0 -96 21 -86 L 19 4 Z" fill="#3b82f6" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M -11 -74 L -12 -14" stroke="#93c5fd" stroke-width="4.5"/>
  <rect x="-19" y="2" width="38" height="15" rx="3" fill="#fbbf24" stroke="#1e293b" stroke-width="3"/>
  <path d="M -14 17 L -16 44 L 16 44 L 14 17 Z" fill="#1e293b" stroke="#1e293b" stroke-width="3"/>
  <path d="M 0 108 C -14 88 -16 64 -13 44 L 13 44 C 16 64 14 88 0 108 Z" fill="#fbbf24" stroke="#1e293b" stroke-width="3.5"/>
  <line x1="0" y1="101" x2="0" y2="65" stroke="#1e293b" stroke-width="2.5"/>
  <circle cx="0" cy="62" r="3.5" fill="#1e293b"/>
</g>
<g transform="translate(278,138) rotate(35)" stroke-linecap="round" stroke-linejoin="round">
  <rect x="-18" y="-82" width="36" height="106" rx="12" fill="#2563eb" stroke="#1e293b" stroke-width="3.5"/>
  <rect x="-19" y="8" width="38" height="13" rx="2" fill="#fbbf24" stroke="#1e293b" stroke-width="3"/>
  <path d="M -18 -66 L -26 -66 L -26 -12 Q -26 -5 -19 -5" fill="none" stroke="#fbbf24" stroke-width="5"/>
</g>
<path d="M 108 218 C 115 229 117 234 108 238 C 99 234 101 229 108 218 Z" fill="#3b82f6" stroke="#1e293b" stroke-width="2.5"/>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'pen');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 205, 'eraser', 'eraser', 'けしごむ', 'keshigomu', '橡皮', 'study', '#f5f3ff', '#ede9fe', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g transform="rotate(-12 200 150)" stroke-linecap="round" stroke-linejoin="round">
  <polygon points="95,112 125,80 175,80 160,112" fill="#60a5fa" stroke="#1e293b" stroke-width="3"/>
  <polygon points="160,112 175,80 265,80 250,112" fill="#ffffff" stroke="#1e293b" stroke-width="3"/>
  <polygon points="250,112 265,80 310,80 295,112" fill="#3b82f6" stroke="#1e293b" stroke-width="3"/>
  <path d="M 105 112 L 160 112 L 160 196 L 105 196 Q 95 196 95 186 L 95 122 Q 95 112 105 112 Z" fill="#3b82f6"/>
  <rect x="160" y="112" width="90" height="84" fill="#f8fafc"/>
  <path d="M 250 112 L 285 112 Q 295 112 295 122 L 295 186 Q 295 196 285 196 L 250 196 Z" fill="#2563eb"/>
  <path d="M 105 112 L 285 112 Q 295 112 295 122 L 295 186 Q 295 196 285 196 L 105 196 Q 95 196 95 186 L 95 122 Q 95 112 105 112 Z" fill="none" stroke="#1e293b" stroke-width="3.5"/>
  <rect x="174" y="130" width="62" height="48" rx="4" fill="none" stroke="#94a3b8" stroke-width="2.5"/>
  <line x1="184" y1="146" x2="226" y2="146" stroke="#94a3b8" stroke-width="3"/>
  <line x1="184" y1="160" x2="214" y2="160" stroke="#94a3b8" stroke-width="3"/>
</g>
<path d="M 285 228 q 12 -6 16 4 q -8 8 -16 -4 M 315 238 q 8 -6 12 2 q -6 6 -12 -2" fill="#f8fafc" stroke="#64748b" stroke-width="2.5" stroke-linejoin="round"/>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'eraser');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 206, 'ruler', 'ruler', 'じょうぎ', 'jougi', '尺子', 'study', '#f5f3ff', '#ede9fe', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g transform="rotate(-18 200 150)" stroke-linecap="round" stroke-linejoin="round">
  <rect x="60" y="114" width="280" height="62" rx="7" fill="#fbbf24" stroke="#1e293b" stroke-width="3.5"/>
  <rect x="68" y="122" width="264" height="46" rx="3" fill="#fde68a" opacity=".65"/>
  <path d="M 80 114 L 80 135 M 112 114 L 112 135 M 144 114 L 144 135 M 176 114 L 176 135 M 208 114 L 208 135 M 240 114 L 240 135 M 272 114 L 272 135 M 304 114 L 304 135" stroke="#78350f" stroke-width="3"/>
  <path d="M 96 114 L 96 126 M 128 114 L 128 126 M 160 114 L 160 126 M 192 114 L 192 126 M 224 114 L 224 126 M 256 114 L 256 126 M 288 114 L 288 126 M 320 114 L 320 126" stroke="#78350f" stroke-width="2.5"/>
  <path d="M 80 168 L 80 160 M 112 168 L 112 160 M 144 168 L 144 160 M 176 168 L 176 160 M 208 168 L 208 160 M 240 168 L 240 160 M 272 168 L 272 160 M 304 168 L 304 160" stroke="#b45309" stroke-width="2"/>
  <circle cx="324" cy="152" r="5.5" fill="#ffffff" stroke="#78350f" stroke-width="2.5"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'ruler');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 207, 'scissors', 'scissors', 'はさみ', 'hasami', '剪刀', 'study', '#f5f3ff', '#ede9fe', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <path d="M 190 156 L 278 52 Q 286 44 282 58 L 212 168 Z" fill="#cbd5e1" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M 210 156 L 128 58 Q 120 48 126 64 L 190 168 Z" fill="#e2e8f0" stroke="#1e293b" stroke-width="3.5"/>
  <line x1="214" y1="140" x2="264" y2="78" stroke="#ffffff" stroke-width="3"/>
  <line x1="186" y1="140" x2="140" y2="82" stroke="#ffffff" stroke-width="3"/>
  <path d="M 152 190 L 192 152 L 205 165 L 168 202 Z" fill="#ef4444" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M 230 196 L 195 152 L 208 140 L 244 182 Z" fill="#dc2626" stroke="#1e293b" stroke-width="3.5"/>
  <circle cx="132" cy="206" r="28" fill="#ef4444" stroke="#1e293b" stroke-width="3.5"/>
  <circle cx="132" cy="206" r="14" fill="#f5f3ff" stroke="#1e293b" stroke-width="3"/>
  <circle cx="248" cy="212" r="24" fill="#ef4444" stroke="#1e293b" stroke-width="3.5"/>
  <circle cx="248" cy="212" r="11" fill="#f5f3ff" stroke="#1e293b" stroke-width="3"/>
  <circle cx="200" cy="153" r="9.5" fill="#fbbf24" stroke="#1e293b" stroke-width="3"/>
  <line x1="195" y1="153" x2="205" y2="153" stroke="#1e293b" stroke-width="2.5"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'scissors');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 208, 'crayon', 'crayon', 'クレヨン', 'kureyon', '蜡笔', 'study', '#f5f3ff', '#ede9fe', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <g transform="translate(128,148) rotate(-8)">
    <polygon points="0,-108 -13,-80 13,-80" fill="#ef4444" stroke="#1e293b" stroke-width="3"/>
    <rect x="-14" y="-80" width="28" height="164" rx="3" fill="#ef4444" stroke="#1e293b" stroke-width="3.5"/>
    <rect x="-14" y="-50" width="28" height="98" fill="#fca5a5" stroke="#1e293b" stroke-width="3"/>
    <ellipse cx="0" cy="-1" rx="9" ry="17" fill="#fef2f2" stroke="#991b1b" stroke-width="2.5"/>
    <path d="M -14 -40 L 14 -40 M -14 38 L 14 38" stroke="#991b1b" stroke-width="2"/>
  </g>
  <g transform="translate(200,140)">
    <polygon points="0,-110 -13,-82 13,-82" fill="#3b82f6" stroke="#1e293b" stroke-width="3"/>
    <rect x="-14" y="-82" width="28" height="170" rx="3" fill="#3b82f6" stroke="#1e293b" stroke-width="3.5"/>
    <rect x="-14" y="-52" width="28" height="102" fill="#93c5fd" stroke="#1e293b" stroke-width="3"/>
    <ellipse cx="0" cy="-1" rx="9" ry="18" fill="#eff6ff" stroke="#1e40af" stroke-width="2.5"/>
    <path d="M -14 -42 L 14 -42 M -14 40 L 14 40" stroke="#1e40af" stroke-width="2"/>
  </g>
  <g transform="translate(272,148) rotate(8)">
    <polygon points="0,-108 -13,-80 13,-80" fill="#22c55e" stroke="#1e293b" stroke-width="3"/>
    <rect x="-14" y="-80" width="28" height="164" rx="3" fill="#22c55e" stroke="#1e293b" stroke-width="3.5"/>
    <rect x="-14" y="-50" width="28" height="98" fill="#86efac" stroke="#1e293b" stroke-width="3"/>
    <ellipse cx="0" cy="-1" rx="9" ry="17" fill="#f0fdf4" stroke="#166534" stroke-width="2.5"/>
    <path d="M -14 -40 L 14 -40 M -14 38 L 14 38" stroke="#166534" stroke-width="2"/>
  </g>
  <path d="M 96 238 q 16 -8 32 0 M 182 240 q 18 -8 36 0 M 256 238 q 16 -8 32 0" fill="none" stroke="#94a3b8" stroke-width="3"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'crayon');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 209, 'blackboard', 'blackboard', 'こくばん', 'kokuban', '黑板', 'study', '#f5f3ff', '#ede9fe', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <line x1="96" y1="222" x2="86" y2="248" stroke="#78350f" stroke-width="9"/>
  <line x1="304" y1="222" x2="314" y2="248" stroke="#78350f" stroke-width="9"/>
  <rect x="65" y="52" width="270" height="162" rx="8" fill="#b45309" stroke="#1e293b" stroke-width="3.5"/>
  <rect x="77" y="64" width="246" height="138" rx="3" fill="#15803d" stroke="#1e293b" stroke-width="3"/>
  <circle cx="112" cy="94" r="12" fill="none" stroke="#f8fafc" stroke-width="3" opacity=".9"/>
  <path d="M 112 74 L 112 78 M 112 110 L 112 114 M 92 94 L 96 94 M 128 94 L 132 94 M 98 80 L 101 83 M 123 105 L 126 108 M 126 80 L 123 83 M 101 105 L 98 108" stroke="#f8fafc" stroke-width="2.5" opacity=".9"/>
  <path d="M 148 92 Q 162 80 176 92 T 204 92 T 232 92 M 100 132 Q 130 124 160 132 T 224 132 M 100 156 Q 122 150 144 156 T 188 156" fill="none" stroke="#f8fafc" stroke-width="3" opacity=".9"/>
  <polygon points="280,82 285,94 298,95 288,104 291,117 280,110 269,117 272,104 262,95 275,94" fill="none" stroke="#fde047" stroke-width="2.5" opacity=".95"/>
  <rect x="65" y="212" width="270" height="12" rx="3" fill="#d97706" stroke="#1e293b" stroke-width="3"/>
  <rect x="232" y="195" width="54" height="18" rx="3" fill="#78350f" stroke="#1e293b" stroke-width="3"/>
  <line x1="233" y1="209" x2="285" y2="209" stroke="#1e293b" stroke-width="3"/>
  <rect x="112" y="203" width="30" height="9" rx="4.5" fill="#ffffff" stroke="#1e293b" stroke-width="2.5"/>
  <rect x="150" y="203" width="24" height="9" rx="4.5" fill="#f9a8d4" stroke="#1e293b" stroke-width="2.5"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'blackboard');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 210, 'computer', 'computer', 'パソコン', 'pasokon', '电脑', 'study', '#f5f3ff', '#ede9fe', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <rect x="80" y="40" width="240" height="138" rx="10" fill="#1e293b" stroke="#0f172a" stroke-width="3.5"/>
  <rect x="92" y="52" width="216" height="106" rx="4" fill="#3b82f6"/>
  <rect x="112" y="66" width="176" height="78" rx="6" fill="#eff6ff" stroke="#1e293b" stroke-width="2.5"/>
  <path d="M 118 66 L 282 66 Q 288 66 288 72 L 288 84 L 112 84 L 112 72 Q 112 66 118 66 Z" fill="#93c5fd" stroke="#1e293b" stroke-width="2.5"/>
  <circle cx="123" cy="75" r="3.2" fill="#ef4444"/><circle cx="134" cy="75" r="3.2" fill="#facc15"/><circle cx="145" cy="75" r="3.2" fill="#22c55e"/>
  <rect x="123" y="94" width="58" height="40" rx="4" fill="#bfdbfe" stroke="#60a5fa" stroke-width="2"/>
  <path d="M 194 100 L 274 100 M 194 114 L 258 114 M 194 128 L 266 128" stroke="#64748b" stroke-width="3.5"/>
  <circle cx="200" cy="169" r="4" fill="#64748b"/>
  <path d="M 182 178 L 178 202 L 222 202 L 218 178 Z" fill="#64748b" stroke="#1e293b" stroke-width="3.5"/>
  <rect x="150" y="200" width="100" height="12" rx="6" fill="#94a3b8" stroke="#1e293b" stroke-width="3.5"/>
  <polygon points="100,218 280,218 302,244 78,244" fill="#e2e8f0" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M 108 224 L 274 224 M 100 231 L 282 231" stroke="#94a3b8" stroke-width="5" stroke-dasharray="12,5"/>
  <rect x="152" y="236" width="96" height="5" rx="2" fill="#ffffff" stroke="#64748b" stroke-width="1.5"/>
  <path d="M 330 212 Q 332 198 312 196" fill="none" stroke="#1e293b" stroke-width="2.5"/>
  <ellipse cx="330" cy="231" rx="13" ry="18" fill="#f8fafc" stroke="#1e293b" stroke-width="3"/>
  <line x1="330" y1="213" x2="330" y2="225" stroke="#64748b" stroke-width="2"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'computer');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 211, 'phone', 'phone', 'けいたい', 'keitai', '手机', 'study', '#f5f3ff', '#ede9fe', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <rect x="124" y="86" width="5" height="24" rx="2" fill="#475569" stroke="#0f172a" stroke-width="2"/>
  <rect x="271" y="92" width="5" height="34" rx="2" fill="#475569" stroke="#0f172a" stroke-width="2"/>
  <rect x="128" y="42" width="144" height="204" rx="22" fill="#1e293b" stroke="#0f172a" stroke-width="3.5"/>
  <rect x="138" y="62" width="124" height="162" rx="10" fill="#f0f9ff" stroke="#334155" stroke-width="2"/>
  <rect x="176" y="50" width="48" height="5" rx="2.5" fill="#64748b"/>
  <g stroke="#1e293b" stroke-width="2.5">
    <rect x="149" y="75" width="23" height="23" rx="6" fill="#22c55e"/>
    <rect x="178" y="75" width="23" height="23" rx="6" fill="#3b82f6"/>
    <rect x="207" y="75" width="23" height="23" rx="6" fill="#f97316"/>
    <rect x="236" y="75" width="23" height="23" rx="6" fill="#ef4444"/>
    <rect x="149" y="107" width="23" height="23" rx="6" fill="#a855f7"/>
    <rect x="178" y="107" width="23" height="23" rx="6" fill="#facc15"/>
    <rect x="207" y="107" width="23" height="23" rx="6" fill="#14b8a6"/>
    <rect x="236" y="107" width="23" height="23" rx="6" fill="#f472b6"/>
    <rect x="149" y="139" width="23" height="23" rx="6" fill="#0ea5e9"/>
    <rect x="178" y="139" width="23" height="23" rx="6" fill="#6366f1"/>
    <rect x="207" y="139" width="23" height="23" rx="6" fill="#f59e0b"/>
    <rect x="236" y="139" width="23" height="23" rx="6" fill="#10b981"/>
  </g>
  <circle cx="160.5" cy="86.5" r="5" fill="#ffffff"/>
  <path d="M 183 81 L 196 81 M 183 87 L 196 87 M 183 93 L 192 93" stroke="#ffffff" stroke-width="2.5"/>
  <circle cx="218.5" cy="86.5" r="5.5" fill="none" stroke="#ffffff" stroke-width="2.5"/>
  <polygon points="243,81 253,86.5 243,92" fill="#ffffff"/>
  <path d="M 155 121 L 160 112 L 165 121 Z" fill="#ffffff"/>
  <circle cx="189.5" cy="118.5" r="5.5" fill="#ffffff"/>
  <rect x="212" y="113" width="13" height="11" rx="2" fill="#ffffff"/>
  <path d="M 242 117 Q 247.5 110 253 117 Q 247.5 125 242 117 Z" fill="#ffffff"/>
  <circle cx="160.5" cy="150.5" r="5.5" fill="#ffffff"/>
  <rect x="183" y="145" width="13" height="11" rx="2" fill="#ffffff"/>
  <polygon points="218.5,144 224,155 213,155" fill="#ffffff"/>
  <path d="M 242 151 L 247 156 L 253 145" fill="none" stroke="#ffffff" stroke-width="2.5"/>
  <rect x="146" y="176" width="108" height="36" rx="10" fill="#e0f2fe"/>
  <rect x="154" y="183" width="22" height="22" rx="6" fill="#38bdf8"/>
  <rect x="186" y="183" width="22" height="22" rx="6" fill="#818cf8"/>
  <rect x="218" y="183" width="22" height="22" rx="6" fill="#fb7185"/>
  <rect x="176" y="231" width="48" height="5" rx="2.5" fill="#94a3b8"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'phone');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 212, 'camera', 'camera', 'カメラ', 'kamera', '相机', 'study', '#f5f3ff', '#ede9fe', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <path d="M 72 108 Q 72 98 82 98 L 148 98 L 162 76 L 238 76 L 252 98 L 318 98 Q 328 98 328 108 L 328 212 Q 328 222 318 222 L 82 222 Q 72 222 72 212 Z" fill="#334155" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M 284 98 L 318 98 Q 328 98 328 108 L 328 212 Q 328 222 318 222 L 284 222 Z" fill="#1e293b" stroke="#0f172a" stroke-width="3"/>
  <path d="M 296 116 L 316 116 M 296 128 L 316 128 M 296 140 L 316 140" stroke="#334155" stroke-width="3"/>
  <polygon points="168,82 232,82 240,96 160,96" fill="#475569"/>
  <rect x="186" y="81" width="28" height="12" rx="2" fill="#94a3b8" stroke="#1e293b" stroke-width="2"/>
  <rect x="288" y="86" width="25" height="10" rx="4" fill="#ef4444" stroke="#1e293b" stroke-width="2.5"/>
  <rect x="88" y="112" width="44" height="14" rx="3" fill="#94a3b8" stroke="#1e293b" stroke-width="2"/>
  <circle cx="104" cy="202" r="5" fill="#94a3b8"/>
  <circle cx="200" cy="160" r="59" fill="#1e293b" stroke="#0f172a" stroke-width="3.5"/>
  <circle cx="200" cy="160" r="48" fill="#475569" stroke="#1e293b" stroke-width="3"/>
  <circle cx="200" cy="160" r="38" fill="#0f172a" stroke="#64748b" stroke-width="2.5"/>
  <circle cx="200" cy="160" r="29" fill="#3b82f6" stroke="#1e293b" stroke-width="2.5"/>
  <circle cx="200" cy="160" r="17" fill="#1d4ed8"/>
  <path d="M 184 150 A 20 20 0 0 1 204 143" stroke="#bfdbfe" stroke-width="5" fill="none"/>
  <circle cx="212" cy="172" r="5" fill="#60a5fa" opacity=".85"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'camera');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 213, 'map', 'map', 'ちず', 'chizu', '地图', 'study', '#f5f3ff', '#ede9fe', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <polygon points="75,92 145,76 145,216 75,232" fill="#fef08a" stroke="#1e293b" stroke-width="3.5"/>
  <polygon points="145,76 210,92 210,232 145,216" fill="#bbf7d0" stroke="#1e293b" stroke-width="3.5"/>
  <polygon points="210,92 275,76 275,216 210,232" fill="#fef08a" stroke="#1e293b" stroke-width="3.5"/>
  <polygon points="275,76 335,92 335,232 275,216" fill="#bfdbfe" stroke="#1e293b" stroke-width="3.5"/>
  <ellipse cx="105" cy="188" rx="17" ry="11" fill="#93c5fd" stroke="#3b82f6" stroke-width="2"/>
  <path d="M 232 88 Q 222 126 246 156 T 236 226" fill="none" stroke="#60a5fa" stroke-width="6"/>
  <path d="M 80 156 L 140 140 L 205 166 L 270 136 L 330 160" fill="none" stroke="#ffffff" stroke-width="8"/>
  <path d="M 80 156 L 140 140 L 205 166 L 270 136 L 330 160" fill="none" stroke="#94a3b8" stroke-width="2" stroke-dasharray="5,4"/>
  <circle cx="102" cy="116" r="6" fill="#22c55e" stroke="#15803d" stroke-width="2"/>
  <circle cx="302" cy="192" r="6" fill="#22c55e" stroke="#15803d" stroke-width="2"/>
  <path d="M 208 52 C 181 52 168 73 168 94 C 168 120 208 150 208 150 C 208 150 248 120 248 94 C 248 73 235 52 208 52 Z" fill="#ef4444" stroke="#1e293b" stroke-width="3.5"/>
  <circle cx="208" cy="92" r="15" fill="#ffffff" stroke="#1e293b" stroke-width="3"/>
  <path d="M 181 82 Q 187 65 204 62" fill="none" stroke="#fca5a5" stroke-width="4"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'map');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 214, 'globe', 'globe', 'ちきゅうぎ', 'chikyuugi', '地球仪', 'study', '#f5f3ff', '#ede9fe', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <ellipse cx="200" cy="238" rx="62" ry="12" fill="#b45309" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M 191 228 L 191 206 L 209 206 L 209 228 Z" fill="#d97706" stroke="#1e293b" stroke-width="3"/>
  <path d="M 138 74 A 84 84 0 0 0 252 206" fill="none" stroke="#1e293b" stroke-width="9"/>
  <path d="M 138 74 A 84 84 0 0 0 252 206" fill="none" stroke="#f59e0b" stroke-width="5"/>
  <line x1="150" y1="58" x2="250" y2="222" stroke="#1e293b" stroke-width="6"/>
  <circle cx="200" cy="140" r="68" fill="#3b82f6" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M 155 92 Q 175 82 190 95 L 182 115 L 195 128 L 185 148 L 172 180 L 158 172 L 150 140 L 140 120 Z" fill="#22c55e" stroke="#15803d" stroke-width="2.5"/>
  <path d="M 210 88 Q 242 84 254 110 L 244 125 L 254 142 L 236 152 L 228 182 L 214 175 L 208 145 L 196 130 L 205 110 Z" fill="#22c55e" stroke="#15803d" stroke-width="2.5"/>
  <ellipse cx="200" cy="140" rx="66" ry="22" fill="none" stroke="#bfdbfe" stroke-width="2" opacity=".6"/>
  <ellipse cx="200" cy="140" rx="26" ry="66" fill="none" stroke="#bfdbfe" stroke-width="2" opacity=".6"/>
  <line x1="150" y1="58" x2="250" y2="222" stroke="#fbbf24" stroke-width="3"/>
  <circle cx="150" cy="58" r="5" fill="#fbbf24" stroke="#1e293b" stroke-width="2.5"/>
  <circle cx="250" cy="222" r="5" fill="#fbbf24" stroke="#1e293b" stroke-width="2.5"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'globe');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 215, 'calculator', 'calculator', 'けいさんき', 'keisanki', '计算器', 'study', '#f5f3ff', '#ede9fe', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <rect x="118" y="42" width="164" height="204" rx="14" fill="#475569" stroke="#1e293b" stroke-width="3.5"/>
  <rect x="132" y="56" width="136" height="44" rx="6" fill="#d9f99d" stroke="#1e293b" stroke-width="3"/>
  <path d="M 154 70 L 161 65 L 161 91 M 184 69 Q 193 61 200 69 L 184 91 L 202 91 M 218 67 Q 230 63 230 72 Q 230 78 222 78 Q 232 78 231 86 Q 229 94 217 89" fill="none" stroke="#1e293b" stroke-width="3.5"/>
  <rect x="132" y="106" width="52" height="12" rx="2" fill="#1e293b"/>
  <path d="M 145 106 L 145 118 M 158 106 L 158 118 M 171 106 L 171 118" stroke="#475569" stroke-width="2"/>
  <g stroke="#1e293b" stroke-width="2.5">
    <rect x="134" y="126" width="26" height="23" rx="6" fill="#ef4444"/>
    <rect x="169" y="126" width="26" height="23" rx="6" fill="#f8fafc"/>
    <rect x="204" y="126" width="26" height="23" rx="6" fill="#f8fafc"/>
    <rect x="239" y="126" width="26" height="23" rx="6" fill="#fbbf24"/>
    <rect x="134" y="155" width="26" height="23" rx="6" fill="#f8fafc"/>
    <rect x="169" y="155" width="26" height="23" rx="6" fill="#f8fafc"/>
    <rect x="204" y="155" width="26" height="23" rx="6" fill="#f8fafc"/>
    <rect x="239" y="155" width="26" height="23" rx="6" fill="#fbbf24"/>
    <rect x="134" y="184" width="26" height="23" rx="6" fill="#f8fafc"/>
    <rect x="169" y="184" width="26" height="23" rx="6" fill="#f8fafc"/>
    <rect x="204" y="184" width="26" height="23" rx="6" fill="#f8fafc"/>
    <rect x="239" y="184" width="26" height="23" rx="6" fill="#fbbf24"/>
    <rect x="134" y="213" width="26" height="23" rx="6" fill="#f8fafc"/>
    <rect x="169" y="213" width="26" height="23" rx="6" fill="#f8fafc"/>
    <rect x="204" y="213" width="26" height="23" rx="6" fill="#f8fafc"/>
    <rect x="239" y="213" width="26" height="23" rx="6" fill="#22c55e"/>
  </g>
  <path d="M 143 137 L 151 137 M 176 137 L 188 137 M 210 137 L 222 137 M 246 137 L 258 137 M 252 132 L 252 142" stroke="#334155" stroke-width="2.5"/>
  <path d="M 143 166 L 151 166 M 176 166 L 188 166 M 210 166 L 222 166 M 247 161 L 257 171 M 257 161 L 247 171" stroke="#334155" stroke-width="2.5"/>
  <path d="M 143 195 L 151 195 M 176 195 L 188 195 M 210 195 L 222 195 M 247 195 L 257 195" stroke="#334155" stroke-width="2.5"/>
  <path d="M 143 224 L 151 224 M 176 224 L 188 224 M 210 224 L 222 224 M 246 224 L 258 224 M 246 219 L 258 219" stroke="#1e293b" stroke-width="2.5"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'calculator');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 216, 'soccer', 'soccer', 'サッカー', 'sakkaa', '足球', 'study', '#f5f3ff', '#ede9fe', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <polygon points="62,50 180,50 180,148 62,148" fill="#f8fafc" opacity=".85"/>
  <path d="M 82 50 L 82 148 M 102 50 L 102 148 M 122 50 L 122 148 M 142 50 L 142 148 M 162 50 L 162 148 M 62 70 L 180 70 M 62 90 L 180 90 M 62 110 L 180 110 M 62 130 L 180 130" stroke="#94a3b8" stroke-width="1.5"/>
  <path d="M 60 162 L 60 48 L 192 48" fill="none" stroke="#1e293b" stroke-width="9"/>
  <path d="M 60 162 L 60 48 L 192 48" fill="none" stroke="#ffffff" stroke-width="5"/>
  <circle cx="215" cy="155" r="78" fill="#ffffff"/>
  <path d="M 215.0 110.0 L 186.8 102.0 L 194.3 80.3 A 77.5 77.5 0 0 1 235.7 80.3 L 243.2 102.0 Z M 257.8 141.1 L 256.7 111.8 L 279.6 112.2 A 77.5 77.5 0 0 1 292.4 151.6 L 274.1 165.4 Z M 241.5 191.4 L 268.9 181.3 L 275.7 203.2 A 77.5 77.5 0 0 1 242.1 227.6 L 223.4 214.4 Z M 188.5 191.4 L 206.6 214.4 L 187.9 227.6 A 77.5 77.5 0 0 1 154.3 203.2 L 161.1 181.3 Z M 172.2 141.1 L 155.9 165.4 L 137.6 151.6 A 77.5 77.5 0 0 1 150.4 112.2 L 173.3 111.8 Z" fill="#1e293b" stroke="#1e293b" stroke-width="1.5" stroke-linejoin="round"/>
  <polygon points="215.0,128.0 240.7,146.7 230.9,176.8 199.1,176.8 189.3,146.7" fill="#1e293b" stroke="#1e293b" stroke-width="2"/>
  <path d="M 215.0 128.0 L 215.0 110.0 M 240.7 146.7 L 257.8 141.1 M 230.9 176.8 L 241.5 191.4 M 199.1 176.8 L 188.5 191.4 M 189.3 146.7 L 172.2 141.1" stroke="#1e293b" stroke-width="2.5"/>
  <circle cx="215" cy="155" r="78" fill="none" stroke="#1e293b" stroke-width="3.5"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'soccer');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 217, 'baseball', 'baseball', 'やきゅう', 'yakyuu', '棒球', 'study', '#f5f3ff', '#ede9fe', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g transform="translate(192,142) rotate(45)" stroke-linecap="round" stroke-linejoin="round">
  <rect x="-13" y="118" width="26" height="15" rx="5" fill="#b45309" stroke="#1e293b" stroke-width="3"/>
  <path d="M -6 118 L -8 30 L 8 30 L 6 118 Z" fill="#d97706" stroke="#1e293b" stroke-width="3"/>
  <path d="M -8 30 C -24 8 -29 -60 -29 -102 Q -29 -118 0 -118 Q 29 -118 29 -102 C 29 -60 24 8 8 30 Z" fill="#f59e0b" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M -17 -95 L -18 -20" stroke="#fde68a" stroke-width="4.5"/>
</g>
<g stroke-linecap="round" stroke-linejoin="round">
  <circle cx="222" cy="172" r="55" fill="#ffffff" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M 189 128 C 212 153 212 191 189 216" fill="none" stroke="#ef4444" stroke-width="3"/>
  <path d="M 255 128 C 232 153 232 191 255 216" fill="none" stroke="#ef4444" stroke-width="3"/>
  <path d="M 193 137 L 201 134 M 199 151 L 207 149 M 201 167 L 209 167 M 199 183 L 207 185 M 193 199 L 201 203" stroke="#ef4444" stroke-width="2.5"/>
  <path d="M 251 137 L 243 134 M 245 151 L 237 149 M 243 167 L 235 167 M 245 183 L 237 185 M 251 199 L 243 203" stroke="#ef4444" stroke-width="2.5"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'baseball');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 218, 'basketball', 'basketball', 'バスケットボール', 'basukettobooru', '篮球', 'study', '#f5f3ff', '#ede9fe', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <rect x="212" y="42" width="138" height="88" rx="6" fill="#ffffff" stroke="#1e293b" stroke-width="3.5"/>
  <rect x="246" y="76" width="60" height="44" fill="none" stroke="#ef4444" stroke-width="3.5"/>
  <path d="M 238 124 L 254 170 L 296 170 L 312 124 M 256 128 L 266 170 M 275 130 L 275 170 M 294 128 L 284 170 M 244 143 L 306 143 M 249 157 L 301 157" fill="none" stroke="#1e293b" stroke-width="4.5"/>
  <path d="M 238 124 L 254 170 L 296 170 L 312 124 M 256 128 L 266 170 M 275 130 L 275 170 M 294 128 L 284 170 M 244 143 L 306 143 M 249 157 L 301 157" fill="none" stroke="#f8fafc" stroke-width="2"/>
  <ellipse cx="275" cy="122" rx="42" ry="10" fill="none" stroke="#1e293b" stroke-width="8"/>
  <ellipse cx="275" cy="122" rx="42" ry="10" fill="none" stroke="#f97316" stroke-width="4.5"/>
  <circle cx="162" cy="168" r="72" fill="#f97316" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M 112 138 A 58 58 0 0 1 152 108" stroke="#fdba74" stroke-width="6" fill="none"/>
  <path d="M 162 96 C 142 133 142 203 162 240" fill="none" stroke="#1e293b" stroke-width="3"/>
  <path d="M 90 168 C 127 153 197 153 234 168" fill="none" stroke="#1e293b" stroke-width="3"/>
  <path d="M 109 115 C 147 148 147 188 109 221" fill="none" stroke="#1e293b" stroke-width="3"/>
  <path d="M 215 115 C 177 148 177 188 215 221" fill="none" stroke="#1e293b" stroke-width="3"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'basketball');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 219, 'tennis', 'tennis', 'テニス', 'tenisu', '网球', 'study', '#f5f3ff', '#ede9fe', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g transform="translate(212,136) rotate(-35)" stroke-linecap="round" stroke-linejoin="round">
  <path d="M -42,-79.5 L -42,3.5 M -28,-96.8 L -28,20.8 M -14,-105.6 L -14,29.6 M 0,-108 L 0,32 M 14,-105.6 L 14,29.6 M 28,-96.8 L 28,20.8 M 42,-79.5 L 42,3.5 M -25.1,-98 L 25.1,-98 M -38.6,-83 L 38.6,-83 M -46.8,-68 L 46.8,-68 M -51.2,-53 L 51.2,-53 M -52,-38 L 52,-38 M -51.2,-23 L 51.2,-23 M -46.8,-8 L 46.8,-8 M -38.6,7 L 38.6,7 M -25.1,22 L 25.1,22" stroke="#94a3b8" stroke-width="1.5"/>
  <ellipse cx="0" cy="-38" rx="58" ry="76" fill="none" stroke="#1e293b" stroke-width="9"/>
  <ellipse cx="0" cy="-38" rx="58" ry="76" fill="none" stroke="#22c55e" stroke-width="4.5"/>
  <path d="M -8 72 L -26 34 M 8 72 L 26 34" stroke="#1e293b" stroke-width="7"/>
  <path d="M -8 72 L -26 34 M 8 72 L 26 34" stroke="#f97316" stroke-width="3.5"/>
  <rect x="-10" y="70" width="20" height="76" rx="4" fill="#1e293b" stroke="#0f172a" stroke-width="3"/>
  <path d="M -10 84 L 10 84 M -10 98 L 10 98 M -10 112 L 10 112 M -10 126 L 10 126" stroke="#475569" stroke-width="2.5"/>
</g>
<g stroke-linecap="round" stroke-linejoin="round">
  <circle cx="132" cy="200" r="39" fill="#a3e635" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M 101 177 C 124 189 124 211 101 223" fill="none" stroke="#ffffff" stroke-width="5.5"/>
  <path d="M 163 177 C 140 189 140 211 163 223" fill="none" stroke="#ffffff" stroke-width="5.5"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'tennis');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 220, 'swimming', 'swimming', 'すいえい', 'suiei', '游泳', 'study', '#f5f3ff', '#ede9fe', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <path d="M 50 138 Q 75 125 100 138 T 150 138 T 200 138 T 250 138 T 300 138 T 350 138 L 350 232 Q 200 246 50 232 Z" fill="#38bdf8" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M 68 176 Q 88 166 108 176 T 148 176 M 254 196 Q 274 186 294 196 T 334 196" fill="none" stroke="#bae6fd" stroke-width="3.5"/>
  <line x1="62" y1="128" x2="338" y2="108" stroke="#e0f2fe" stroke-width="3"/>
  <g stroke="#1e293b" stroke-width="2.5">
    <ellipse cx="80" cy="126.7" rx="10" ry="6" fill="#ef4444" transform="rotate(-4 80 126.7)"/>
    <ellipse cx="114" cy="124.3" rx="10" ry="6" fill="#ffffff" transform="rotate(-4 114 124.3)"/>
    <ellipse cx="148" cy="121.9" rx="10" ry="6" fill="#ef4444" transform="rotate(-4 148 121.9)"/>
    <ellipse cx="182" cy="119.4" rx="10" ry="6" fill="#ffffff" transform="rotate(-4 182 119.4)"/>
    <ellipse cx="216" cy="117" rx="10" ry="6" fill="#ef4444" transform="rotate(-4 216 117)"/>
    <ellipse cx="250" cy="114.6" rx="10" ry="6" fill="#ffffff" transform="rotate(-4 250 114.6)"/>
    <ellipse cx="284" cy="112.1" rx="10" ry="6" fill="#ef4444" transform="rotate(-4 284 112.1)"/>
    <ellipse cx="318" cy="109.7" rx="10" ry="6" fill="#ffffff" transform="rotate(-4 318 109.7)"/>
  </g>
  <path d="M 218 134 Q 256 94 288 128" fill="none" stroke="#1e293b" stroke-width="15"/>
  <path d="M 218 134 Q 256 94 288 128" fill="none" stroke="#fcd34d" stroke-width="9.5"/>
  <circle cx="192" cy="114" r="26" fill="#fcd34d" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M 166 110 A 26 26 0 0 1 218 110 Z" fill="#ef4444" stroke="#1e293b" stroke-width="3"/>
  <line x1="167" y1="116" x2="217" y2="116" stroke="#1e293b" stroke-width="3"/>
  <circle cx="182" cy="116" r="8" fill="#bae6fd" stroke="#1e293b" stroke-width="3"/>
  <circle cx="202" cy="116" r="8" fill="#bae6fd" stroke="#1e293b" stroke-width="3"/>
  <line x1="190" y1="116" x2="194" y2="116" stroke="#1e293b" stroke-width="3"/>
  <path d="M 185 130 Q 192 135 199 130" fill="none" stroke="#1e293b" stroke-width="2.5"/>
  <path d="M 282 142 q 6 -10 12 0 q -6 6 -12 0 M 150 146 q 5 -9 10 0 q -5 5 -10 0" fill="#e0f2fe" stroke="#0284c7" stroke-width="2"/>
  <line x1="58" y1="222" x2="342" y2="168" stroke="#e0f2fe" stroke-width="3"/>
  <g stroke="#1e293b" stroke-width="2.5">
    <ellipse cx="76" cy="218.8" rx="11" ry="6.5" fill="#ef4444" transform="rotate(-10.6 76 218.8)"/>
    <ellipse cx="111" cy="212.3" rx="11" ry="6.5" fill="#ffffff" transform="rotate(-10.6 111 212.3)"/>
    <ellipse cx="146" cy="205.7" rx="11" ry="6.5" fill="#ef4444" transform="rotate(-10.6 146 205.7)"/>
    <ellipse cx="181" cy="199.2" rx="11" ry="6.5" fill="#ffffff" transform="rotate(-10.6 181 199.2)"/>
    <ellipse cx="216" cy="192.6" rx="11" ry="6.5" fill="#ef4444" transform="rotate(-10.6 216 192.6)"/>
    <ellipse cx="251" cy="186.1" rx="11" ry="6.5" fill="#ffffff" transform="rotate(-10.6 251 186.1)"/>
    <ellipse cx="286" cy="179.5" rx="11" ry="6.5" fill="#ef4444" transform="rotate(-10.6 286 179.5)"/>
    <ellipse cx="321" cy="173" rx="11" ry="6.5" fill="#ffffff" transform="rotate(-10.6 321 173)"/>
  </g>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'swimming');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 221, 'guitar', 'guitar', 'ギター', 'gitaa', '吉他', 'study', '#f5f3ff', '#ede9fe', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g transform="translate(200,146) rotate(24)" stroke-linecap="round" stroke-linejoin="round">
  <rect x="-11" y="-102" width="22" height="88" fill="#78350f" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M -15 -134 L 15 -134 L 13 -102 L -13 -102 Z" fill="#78350f" stroke="#1e293b" stroke-width="3.5"/>
  <g fill="#cbd5e1" stroke="#1e293b" stroke-width="2">
    <circle cx="-19" cy="-125" r="4"/><circle cx="-19" cy="-116" r="4"/><circle cx="-19" cy="-107" r="4"/>
    <circle cx="19" cy="-125" r="4"/><circle cx="19" cy="-116" r="4"/><circle cx="19" cy="-107" r="4"/>
  </g>
  <path d="M 0 -20 C -35 -20 -52 -2 -46 22 C -42 36 -68 44 -68 78 C -68 118 -36 134 0 134 C 36 134 68 118 68 78 C 68 44 42 36 46 22 C 52 -2 35 -20 0 -20 Z" fill="#f59e0b" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M 4 -16 C 30 -16 44 0 40 22 C 36 38 62 46 62 78 C 62 110 38 126 4 130 Z" fill="#d97706" opacity=".55"/>
  <path d="M -50 74 C -50 106 -30 120 -10 124" fill="none" stroke="#fde68a" stroke-width="4"/>
  <path d="M -11 -86 L 11 -86 M -11 -70 L 11 -70 M -11 -54 L 11 -54 M -11 -38 L 11 -38 M -11 -24 L 11 -24" stroke="#cbd5e1" stroke-width="2"/>
  <circle cx="0" cy="42" r="25" fill="none" stroke="#fef3c7" stroke-width="2.5"/>
  <circle cx="0" cy="42" r="20" fill="#451a03" stroke="#1e293b" stroke-width="3"/>
  <path d="M 24 52 Q 42 68 30 88 Q 18 82 16 64 Z" fill="#78350f" opacity=".8"/>
  <rect x="-20" y="88" width="40" height="11" rx="3" fill="#451a03" stroke="#1e293b" stroke-width="2.5"/>
  <line x1="-14" y1="91" x2="14" y2="91" stroke="#ffffff" stroke-width="2"/>
  <path d="M -6 92 L -6 -128 M -3.6 92 L -3.6 -128 M -1.2 92 L -1.2 -128 M 1.2 92 L 1.2 -128 M 3.6 92 L 3.6 -128 M 6 92 L 6 -128" stroke="#e2e8f0" stroke-width="1"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'guitar');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 222, 'piano', 'piano', 'ピアノ', 'piano', '钢琴', 'study', '#f5f3ff', '#ede9fe', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <path d="M 75 136 L 240 136 C 300 136 330 156 330 180 C 330 202 295 212 240 212 L 75 212 Z" fill="#1e293b" stroke="#0f172a" stroke-width="3.5"/>
  <path d="M 84 146 L 240 146 C 290 146 318 161 318 178 C 318 194 290 202 240 202 L 84 202 Z" fill="none" stroke="#f59e0b" stroke-width="2" opacity=".75"/>
  <polygon points="95,72 235,72 315,148 235,132" fill="#334155" stroke="#0f172a" stroke-width="3.5"/>
  <line x1="285" y1="145" x2="268" y2="96" stroke="#fbbf24" stroke-width="4"/>
  <polygon points="120,140 176,140 168,114 127,114" fill="#334155" stroke="#0f172a" stroke-width="3"/>
  <rect x="132" y="98" width="32" height="30" rx="2" fill="#ffffff" stroke="#1e293b" stroke-width="2.5" transform="rotate(-4 148 113)"/>
  <path d="M 138 106 L 158 106 M 138 113 L 154 113 M 138 120 L 156 120" stroke="#94a3b8" stroke-width="2"/>
  <path d="M 78 212 L 74 242 L 88 242 L 92 212 Z" fill="#1e293b" stroke="#0f172a" stroke-width="3"/>
  <path d="M 225 212 L 222 242 L 236 242 L 239 212 Z" fill="#1e293b" stroke="#0f172a" stroke-width="3"/>
  <path d="M 305 202 L 308 236 L 320 236 L 316 200 Z" fill="#1e293b" stroke="#0f172a" stroke-width="3"/>
  <circle cx="81" cy="244" r="5" fill="#fbbf24" stroke="#1e293b" stroke-width="2"/>
  <circle cx="229" cy="244" r="5" fill="#fbbf24" stroke="#1e293b" stroke-width="2"/>
  <circle cx="314" cy="238" r="5" fill="#fbbf24" stroke="#1e293b" stroke-width="2"/>
  <rect x="196" y="232" width="22" height="8" rx="3" fill="#fbbf24" stroke="#1e293b" stroke-width="2"/>
  <rect x="58" y="142" width="124" height="13" fill="#1e293b" stroke="#0f172a" stroke-width="2.5"/>
  <rect x="60" y="155" width="120" height="24" fill="#ffffff" stroke="#1e293b" stroke-width="3"/>
  <path d="M 72 155 L 72 179 M 84 155 L 84 179 M 96 155 L 96 179 M 108 155 L 108 179 M 120 155 L 120 179 M 132 155 L 132 179 M 144 155 L 144 179 M 156 155 L 156 179 M 168 155 L 168 179" stroke="#94a3b8" stroke-width="1.5"/>
  <path d="M 69 155 L 75 155 L 75 169 L 69 169 Z M 81 155 L 87 155 L 87 169 L 81 169 Z M 105 155 L 111 155 L 111 169 L 105 169 Z M 117 155 L 123 155 L 123 169 L 117 169 Z M 129 155 L 135 155 L 135 169 L 129 169 Z M 153 155 L 159 155 L 159 169 L 153 169 Z M 165 155 L 171 155 L 171 169 L 165 169 Z" fill="#0f172a"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'piano');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 223, 'violin', 'violin', 'バイオリン', 'baiorin', '小提琴', 'study', '#f5f3ff', '#ede9fe', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g transform="translate(188,152) rotate(30)" stroke-linecap="round" stroke-linejoin="round">
  <rect x="-7" y="-112" width="14" height="52" fill="#78350f" stroke="#1e293b" stroke-width="3"/>
  <path d="M 0 -65 C -28 -65 -38 -50 -30 -34 C -26 -26 -14 -24 -14 -14 C -14 -4 -26 -2 -30 8 C -38 28 -28 48 0 48 C 28 48 38 28 30 8 C 26 -2 14 -4 14 -14 C 14 -24 26 -26 30 -34 C 38 -50 28 -65 0 -65 Z" fill="#d97706" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M -21 -52 C -30 -44 -24 -33 -16 -28 M -22 16 C -28 28 -20 40 -8 43" fill="none" stroke="#fcd34d" stroke-width="2.5"/>
  <path d="M -8 -112 L 8 -112 L 11 -22 L -11 -22 Z" fill="#1e293b" stroke="#0f172a" stroke-width="2.5"/>
  <circle cx="0" cy="-118" r="9" fill="#b45309" stroke="#1e293b" stroke-width="3"/>
  <line x1="-15" y1="-106" x2="15" y2="-106" stroke="#1e293b" stroke-width="5"/>
  <path d="M -18 -12 Q -24 -2 -18 8 M 18 -12 Q 24 -2 18 8" fill="none" stroke="#451a03" stroke-width="3.5"/>
  <rect x="-12" y="-4" width="24" height="8" rx="2" fill="#fef3c7" stroke="#1e293b" stroke-width="2"/>
  <ellipse cx="-18" cy="38" rx="14" ry="8" fill="#1e293b" stroke="#0f172a" stroke-width="2"/>
  <polygon points="-8,14 8,14 5,36 -5,36" fill="#1e293b"/>
  <path d="M -3 30 L -3 -106 M -1 30 L -1 -106 M 1 30 L 1 -106 M 3 30 L 3 -106" stroke="#e2e8f0" stroke-width="1"/>
</g>
<g transform="translate(202,146) rotate(-55)" stroke-linecap="round" stroke-linejoin="round">
  <line x1="0" y1="-130" x2="0" y2="130" stroke="#78350f" stroke-width="4.5"/>
  <line x1="5" y1="-126" x2="5" y2="122" stroke="#f8fafc" stroke-width="2.5"/>
  <rect x="-3" y="102" width="11" height="20" rx="2" fill="#1e293b" stroke="#0f172a" stroke-width="2"/>
  <path d="M -2 -130 L 6 -126 L 5 -118 L -2 -118 Z" fill="#fef3c7" stroke="#1e293b" stroke-width="2"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'violin');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 224, 'drum', 'drum', 'ドラム', 'doramu', '鼓', 'study', '#f5f3ff', '#ede9fe', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <line x1="105" y1="82" x2="105" y2="158" stroke="#64748b" stroke-width="3.5"/>
  <line x1="295" y1="96" x2="295" y2="158" stroke="#64748b" stroke-width="3.5"/>
  <path d="M 65 82 Q 105 66 145 82 Q 105 92 65 82 Z" fill="#fbbf24" stroke="#1e293b" stroke-width="3"/>
  <path d="M 96 77 Q 105 70 114 77" fill="#f59e0b" stroke="#1e293b" stroke-width="2"/>
  <path d="M 252 96 Q 295 80 338 96 Q 295 106 252 96 Z" fill="#fbbf24" stroke="#1e293b" stroke-width="3"/>
  <path d="M 286 91 Q 295 84 304 91" fill="#f59e0b" stroke="#1e293b" stroke-width="2"/>
  <path d="M 113 190 L 95 244 M 113 190 L 131 244 M 113 190 L 113 244" stroke="#475569" stroke-width="3.5"/>
  <path d="M 270 200 L 266 242 M 316 200 L 320 242" stroke="#475569" stroke-width="3.5"/>
  <rect x="264" y="160" width="58" height="44" fill="#dc2626" stroke="#1e293b" stroke-width="3"/>
  <ellipse cx="293" cy="160" rx="29" ry="7" fill="#f8fafc" stroke="#1e293b" stroke-width="3"/>
  <path d="M 145 102 L 190 102 L 186 134 L 149 134 Z" fill="#ef4444" stroke="#1e293b" stroke-width="3"/>
  <ellipse cx="167.5" cy="102" rx="22.5" ry="6" fill="#f8fafc" stroke="#1e293b" stroke-width="3"/>
  <path d="M 210 102 L 255 102 L 251 134 L 214 134 Z" fill="#ef4444" stroke="#1e293b" stroke-width="3"/>
  <ellipse cx="232.5" cy="102" rx="22.5" ry="6" fill="#f8fafc" stroke="#1e293b" stroke-width="3"/>
  <line x1="162" y1="214" x2="150" y2="246" stroke="#475569" stroke-width="4"/>
  <line x1="238" y1="214" x2="250" y2="246" stroke="#475569" stroke-width="4"/>
  <circle cx="200" cy="178" r="54" fill="#ef4444" stroke="#1e293b" stroke-width="3.5"/>
  <circle cx="200" cy="178" r="43" fill="#f8fafc" stroke="#1e293b" stroke-width="3.5"/>
  <circle cx="200" cy="178" r="34" fill="none" stroke="#cbd5e1" stroke-width="2"/>
  <polygon points="200,160 205,172 218,173 208,182 211,195 200,188 189,195 192,182 182,173 195,172" fill="#fbbf24" stroke="#1e293b" stroke-width="2"/>
  <rect x="82" y="166" width="62" height="24" fill="#e2e8f0" stroke="#1e293b" stroke-width="3"/>
  <ellipse cx="113" cy="166" rx="31" ry="7" fill="#ffffff" stroke="#1e293b" stroke-width="3"/>
  <line x1="92" y1="157" x2="136" y2="171" stroke="#d97706" stroke-width="3.5"/>
  <line x1="98" y1="171" x2="130" y2="157" stroke="#d97706" stroke-width="3.5"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'drum');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 225, 'trophy', 'trophy', 'トロフィー', 'torofii', '奖杯', 'study', '#f5f3ff', '#ede9fe', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <path d="M 126 76 C 88 72 82 108 106 128 C 116 136 130 138 142 134" fill="none" stroke="#1e293b" stroke-width="11"/>
  <path d="M 126 76 C 88 72 82 108 106 128 C 116 136 130 138 142 134" fill="none" stroke="#f59e0b" stroke-width="6"/>
  <path d="M 274 76 C 312 72 318 108 294 128 C 284 136 270 138 258 134" fill="none" stroke="#1e293b" stroke-width="11"/>
  <path d="M 274 76 C 312 72 318 108 294 128 C 284 136 270 138 258 134" fill="none" stroke="#f59e0b" stroke-width="6"/>
  <path d="M 125 62 L 275 62 C 275 122 248 156 200 156 C 152 156 125 122 125 62 Z" fill="#fbbf24" stroke="#1e293b" stroke-width="3.5"/>
  <ellipse cx="200" cy="62" rx="75" ry="12" fill="#fde68a" stroke="#1e293b" stroke-width="3.5"/>
  <ellipse cx="200" cy="62" rx="60" ry="7" fill="#d97706" opacity=".55"/>
  <polygon points="200,88 208,106 228,108 213,122 217,142 200,132 183,142 187,122 172,108 192,106" fill="#fffbeb" stroke="#b45309" stroke-width="2.5"/>
  <path d="M 142 82 C 146 108 156 126 172 138" fill="none" stroke="#fef3c7" stroke-width="5"/>
  <path d="M 186 154 L 182 196 L 218 196 L 214 154 Z" fill="#f59e0b" stroke="#1e293b" stroke-width="3.5"/>
  <ellipse cx="200" cy="162" rx="24" ry="6" fill="#fde68a" stroke="#1e293b" stroke-width="2.5"/>
  <ellipse cx="200" cy="194" rx="28" ry="7" fill="#fde68a" stroke="#1e293b" stroke-width="2.5"/>
  <path d="M 152 200 L 248 200 L 258 236 L 142 236 Z" fill="#78350f" stroke="#1e293b" stroke-width="3.5"/>
  <rect x="172" y="210" width="56" height="16" rx="3" fill="#fde68a" stroke="#1e293b" stroke-width="2"/>
  <path d="M 182 218 L 218 218" stroke="#b45309" stroke-width="2.5"/>
  <path d="M 100 58 L 104 70 L 116 74 L 104 78 L 100 90 L 96 78 L 84 74 L 96 70 Z" fill="#fbbf24" stroke="#d97706" stroke-width="2"/>
  <path d="M 306 48 L 309 57 L 318 60 L 309 63 L 306 72 L 303 63 L 294 60 L 303 57 Z" fill="#fbbf24" stroke="#d97706" stroke-width="2"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'trophy');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 226, 'red', 'red', 'あか', 'aka', '红色', 'color', '#fdf2f8', '#fce7f3', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <path d="M 105 108 L 112 226 Q 175 240 238 226 L 245 108 Z" fill="#ef4444" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M 204 111 L 210 233 Q 224 231 236 227 L 243 111 Z" fill="#0f172a" opacity=".14"/>
  <path d="M 122 120 L 127 216" stroke="#ffffff" stroke-width="5" opacity=".45"/>
  <ellipse cx="175" cy="108" rx="70" ry="16" fill="#e2e8f0" stroke="#1e293b" stroke-width="3.5"/>
  <ellipse cx="175" cy="108" rx="58" ry="11" fill="#ef4444" stroke="#b91c1c" stroke-width="2.5"/>
  <path d="M 144 107 Q 175 101 206 107" fill="none" stroke="#ffffff" stroke-width="2.5" opacity=".55"/>
  <path d="M 118 113 Q 118 140 126 142 Q 133 140 131 114" fill="#ef4444" stroke="#1e293b" stroke-width="2.5"/>
  <rect x="142" y="150" width="66" height="50" rx="8" fill="#ffffff" opacity=".94" stroke="#1e293b" stroke-width="2.5"/>
  <path d="M 175 158 C 185 172 189 178 175 184 C 161 178 165 172 175 158 Z" fill="#ef4444" stroke="#b91c1c" stroke-width="2"/>
  <path d="M 105 132 C 72 150 72 196 110 210" fill="none" stroke="#1e293b" stroke-width="5"/>
  <path d="M 105 132 C 72 150 72 196 110 210" fill="none" stroke="#94a3b8" stroke-width="2.5"/>
  <circle cx="105" cy="132" r="5" fill="#cbd5e1" stroke="#1e293b" stroke-width="2.5"/>
  <ellipse cx="278" cy="232" rx="38" ry="10" fill="#cbd5e1" stroke="#1e293b" stroke-width="3"/>
  <ellipse cx="278" cy="230" rx="24" ry="5.5" fill="#ef4444"/>
  <g transform="translate(272,80) rotate(35)">
    <path d="M -7 -58 Q -9 -20 -5 4 L 5 4 Q 9 -20 7 -58 Q 0 -66 -7 -58 Z" fill="#f59e0b" stroke="#1e293b" stroke-width="3"/>
    <rect x="-7" y="4" width="14" height="22" rx="2" fill="#cbd5e1" stroke="#1e293b" stroke-width="2.5"/>
    <path d="M -7 26 L 7 26 L 4 46 Q 0 52 -4 46 Z" fill="#ef4444" stroke="#1e293b" stroke-width="2.5"/>
  </g>
  <path d="M 246 140 C 252 150 254 155 246 159 C 238 155 240 150 246 140 Z" fill="#ef4444" stroke="#1e293b" stroke-width="2.5"/>
  <circle cx="245" cy="174" r="3.5" fill="#ef4444" stroke="#b91c1c" stroke-width="1.5"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'red');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 227, 'blue', 'blue', 'あお', 'ao', '蓝色', 'color', '#fdf2f8', '#fce7f3', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <path d="M 105 108 L 112 226 Q 175 240 238 226 L 245 108 Z" fill="#3b82f6" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M 204 111 L 210 233 Q 224 231 236 227 L 243 111 Z" fill="#0f172a" opacity=".14"/>
  <path d="M 122 120 L 127 216" stroke="#ffffff" stroke-width="5" opacity=".45"/>
  <ellipse cx="175" cy="108" rx="70" ry="16" fill="#e2e8f0" stroke="#1e293b" stroke-width="3.5"/>
  <ellipse cx="175" cy="108" rx="58" ry="11" fill="#3b82f6" stroke="#1d4ed8" stroke-width="2.5"/>
  <path d="M 144 107 Q 175 101 206 107" fill="none" stroke="#ffffff" stroke-width="2.5" opacity=".55"/>
  <path d="M 118 113 Q 118 140 126 142 Q 133 140 131 114" fill="#3b82f6" stroke="#1e293b" stroke-width="2.5"/>
  <rect x="142" y="150" width="66" height="50" rx="8" fill="#ffffff" opacity=".94" stroke="#1e293b" stroke-width="2.5"/>
  <path d="M 175 158 C 185 172 189 178 175 184 C 161 178 165 172 175 158 Z" fill="#3b82f6" stroke="#1d4ed8" stroke-width="2"/>
  <path d="M 105 132 C 72 150 72 196 110 210" fill="none" stroke="#1e293b" stroke-width="5"/>
  <path d="M 105 132 C 72 150 72 196 110 210" fill="none" stroke="#94a3b8" stroke-width="2.5"/>
  <circle cx="105" cy="132" r="5" fill="#cbd5e1" stroke="#1e293b" stroke-width="2.5"/>
  <ellipse cx="278" cy="232" rx="38" ry="10" fill="#cbd5e1" stroke="#1e293b" stroke-width="3"/>
  <ellipse cx="278" cy="230" rx="24" ry="5.5" fill="#3b82f6"/>
  <g transform="translate(272,80) rotate(35)">
    <path d="M -7 -58 Q -9 -20 -5 4 L 5 4 Q 9 -20 7 -58 Q 0 -66 -7 -58 Z" fill="#f59e0b" stroke="#1e293b" stroke-width="3"/>
    <rect x="-7" y="4" width="14" height="22" rx="2" fill="#cbd5e1" stroke="#1e293b" stroke-width="2.5"/>
    <path d="M -7 26 L 7 26 L 4 46 Q 0 52 -4 46 Z" fill="#3b82f6" stroke="#1e293b" stroke-width="2.5"/>
  </g>
  <path d="M 246 140 C 252 150 254 155 246 159 C 238 155 240 150 246 140 Z" fill="#3b82f6" stroke="#1e293b" stroke-width="2.5"/>
  <circle cx="245" cy="174" r="3.5" fill="#3b82f6" stroke="#1d4ed8" stroke-width="1.5"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'blue');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 228, 'yellow', 'yellow', 'きいろ', 'kiiro', '黄色', 'color', '#fdf2f8', '#fce7f3', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <path d="M 105 108 L 112 226 Q 175 240 238 226 L 245 108 Z" fill="#facc15" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M 204 111 L 210 233 Q 224 231 236 227 L 243 111 Z" fill="#0f172a" opacity=".14"/>
  <path d="M 122 120 L 127 216" stroke="#ffffff" stroke-width="5" opacity=".45"/>
  <ellipse cx="175" cy="108" rx="70" ry="16" fill="#e2e8f0" stroke="#1e293b" stroke-width="3.5"/>
  <ellipse cx="175" cy="108" rx="58" ry="11" fill="#facc15" stroke="#ca8a04" stroke-width="2.5"/>
  <path d="M 144 107 Q 175 101 206 107" fill="none" stroke="#ffffff" stroke-width="2.5" opacity=".55"/>
  <path d="M 118 113 Q 118 140 126 142 Q 133 140 131 114" fill="#facc15" stroke="#1e293b" stroke-width="2.5"/>
  <rect x="142" y="150" width="66" height="50" rx="8" fill="#ffffff" opacity=".94" stroke="#1e293b" stroke-width="2.5"/>
  <path d="M 175 158 C 185 172 189 178 175 184 C 161 178 165 172 175 158 Z" fill="#facc15" stroke="#ca8a04" stroke-width="2"/>
  <path d="M 105 132 C 72 150 72 196 110 210" fill="none" stroke="#1e293b" stroke-width="5"/>
  <path d="M 105 132 C 72 150 72 196 110 210" fill="none" stroke="#94a3b8" stroke-width="2.5"/>
  <circle cx="105" cy="132" r="5" fill="#cbd5e1" stroke="#1e293b" stroke-width="2.5"/>
  <ellipse cx="278" cy="232" rx="38" ry="10" fill="#cbd5e1" stroke="#1e293b" stroke-width="3"/>
  <ellipse cx="278" cy="230" rx="24" ry="5.5" fill="#facc15"/>
  <g transform="translate(272,80) rotate(35)">
    <path d="M -7 -58 Q -9 -20 -5 4 L 5 4 Q 9 -20 7 -58 Q 0 -66 -7 -58 Z" fill="#f59e0b" stroke="#1e293b" stroke-width="3"/>
    <rect x="-7" y="4" width="14" height="22" rx="2" fill="#cbd5e1" stroke="#1e293b" stroke-width="2.5"/>
    <path d="M -7 26 L 7 26 L 4 46 Q 0 52 -4 46 Z" fill="#facc15" stroke="#1e293b" stroke-width="2.5"/>
  </g>
  <path d="M 246 140 C 252 150 254 155 246 159 C 238 155 240 150 246 140 Z" fill="#facc15" stroke="#1e293b" stroke-width="2.5"/>
  <circle cx="245" cy="174" r="3.5" fill="#facc15" stroke="#ca8a04" stroke-width="1.5"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'yellow');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 229, 'green', 'green', 'みどり', 'midori', '绿色', 'color', '#fdf2f8', '#fce7f3', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <path d="M 105 108 L 112 226 Q 175 240 238 226 L 245 108 Z" fill="#22c55e" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M 204 111 L 210 233 Q 224 231 236 227 L 243 111 Z" fill="#0f172a" opacity=".14"/>
  <path d="M 122 120 L 127 216" stroke="#ffffff" stroke-width="5" opacity=".45"/>
  <ellipse cx="175" cy="108" rx="70" ry="16" fill="#e2e8f0" stroke="#1e293b" stroke-width="3.5"/>
  <ellipse cx="175" cy="108" rx="58" ry="11" fill="#22c55e" stroke="#15803d" stroke-width="2.5"/>
  <path d="M 144 107 Q 175 101 206 107" fill="none" stroke="#ffffff" stroke-width="2.5" opacity=".55"/>
  <path d="M 118 113 Q 118 140 126 142 Q 133 140 131 114" fill="#22c55e" stroke="#1e293b" stroke-width="2.5"/>
  <rect x="142" y="150" width="66" height="50" rx="8" fill="#ffffff" opacity=".94" stroke="#1e293b" stroke-width="2.5"/>
  <path d="M 175 158 C 185 172 189 178 175 184 C 161 178 165 172 175 158 Z" fill="#22c55e" stroke="#15803d" stroke-width="2"/>
  <path d="M 105 132 C 72 150 72 196 110 210" fill="none" stroke="#1e293b" stroke-width="5"/>
  <path d="M 105 132 C 72 150 72 196 110 210" fill="none" stroke="#94a3b8" stroke-width="2.5"/>
  <circle cx="105" cy="132" r="5" fill="#cbd5e1" stroke="#1e293b" stroke-width="2.5"/>
  <ellipse cx="278" cy="232" rx="38" ry="10" fill="#cbd5e1" stroke="#1e293b" stroke-width="3"/>
  <ellipse cx="278" cy="230" rx="24" ry="5.5" fill="#22c55e"/>
  <g transform="translate(272,80) rotate(35)">
    <path d="M -7 -58 Q -9 -20 -5 4 L 5 4 Q 9 -20 7 -58 Q 0 -66 -7 -58 Z" fill="#f59e0b" stroke="#1e293b" stroke-width="3"/>
    <rect x="-7" y="4" width="14" height="22" rx="2" fill="#cbd5e1" stroke="#1e293b" stroke-width="2.5"/>
    <path d="M -7 26 L 7 26 L 4 46 Q 0 52 -4 46 Z" fill="#22c55e" stroke="#1e293b" stroke-width="2.5"/>
  </g>
  <path d="M 246 140 C 252 150 254 155 246 159 C 238 155 240 150 246 140 Z" fill="#22c55e" stroke="#1e293b" stroke-width="2.5"/>
  <circle cx="245" cy="174" r="3.5" fill="#22c55e" stroke="#15803d" stroke-width="1.5"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'green');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 230, 'pink', 'pink', 'ピンク', 'pinku', '粉色', 'color', '#fdf2f8', '#fce7f3', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <path d="M 105 108 L 112 226 Q 175 240 238 226 L 245 108 Z" fill="#f472b6" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M 204 111 L 210 233 Q 224 231 236 227 L 243 111 Z" fill="#0f172a" opacity=".14"/>
  <path d="M 122 120 L 127 216" stroke="#ffffff" stroke-width="5" opacity=".45"/>
  <ellipse cx="175" cy="108" rx="70" ry="16" fill="#e2e8f0" stroke="#1e293b" stroke-width="3.5"/>
  <ellipse cx="175" cy="108" rx="58" ry="11" fill="#f472b6" stroke="#db2777" stroke-width="2.5"/>
  <path d="M 144 107 Q 175 101 206 107" fill="none" stroke="#ffffff" stroke-width="2.5" opacity=".55"/>
  <path d="M 118 113 Q 118 140 126 142 Q 133 140 131 114" fill="#f472b6" stroke="#1e293b" stroke-width="2.5"/>
  <rect x="142" y="150" width="66" height="50" rx="8" fill="#ffffff" opacity=".94" stroke="#1e293b" stroke-width="2.5"/>
  <path d="M 175 158 C 185 172 189 178 175 184 C 161 178 165 172 175 158 Z" fill="#f472b6" stroke="#db2777" stroke-width="2"/>
  <path d="M 105 132 C 72 150 72 196 110 210" fill="none" stroke="#1e293b" stroke-width="5"/>
  <path d="M 105 132 C 72 150 72 196 110 210" fill="none" stroke="#94a3b8" stroke-width="2.5"/>
  <circle cx="105" cy="132" r="5" fill="#cbd5e1" stroke="#1e293b" stroke-width="2.5"/>
  <ellipse cx="278" cy="232" rx="38" ry="10" fill="#cbd5e1" stroke="#1e293b" stroke-width="3"/>
  <ellipse cx="278" cy="230" rx="24" ry="5.5" fill="#f472b6"/>
  <g transform="translate(272,80) rotate(35)">
    <path d="M -7 -58 Q -9 -20 -5 4 L 5 4 Q 9 -20 7 -58 Q 0 -66 -7 -58 Z" fill="#f59e0b" stroke="#1e293b" stroke-width="3"/>
    <rect x="-7" y="4" width="14" height="22" rx="2" fill="#cbd5e1" stroke="#1e293b" stroke-width="2.5"/>
    <path d="M -7 26 L 7 26 L 4 46 Q 0 52 -4 46 Z" fill="#f472b6" stroke="#1e293b" stroke-width="2.5"/>
  </g>
  <path d="M 246 140 C 252 150 254 155 246 159 C 238 155 240 150 246 140 Z" fill="#f472b6" stroke="#1e293b" stroke-width="2.5"/>
  <circle cx="245" cy="174" r="3.5" fill="#f472b6" stroke="#db2777" stroke-width="1.5"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'pink');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 231, 'purple', 'purple', 'むらさき', 'murasaki', '紫色', 'color', '#fdf2f8', '#fce7f3', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <path d="M 105 108 L 112 226 Q 175 240 238 226 L 245 108 Z" fill="#a855f7" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M 204 111 L 210 233 Q 224 231 236 227 L 243 111 Z" fill="#0f172a" opacity=".14"/>
  <path d="M 122 120 L 127 216" stroke="#ffffff" stroke-width="5" opacity=".45"/>
  <ellipse cx="175" cy="108" rx="70" ry="16" fill="#e2e8f0" stroke="#1e293b" stroke-width="3.5"/>
  <ellipse cx="175" cy="108" rx="58" ry="11" fill="#a855f7" stroke="#7e22ce" stroke-width="2.5"/>
  <path d="M 144 107 Q 175 101 206 107" fill="none" stroke="#ffffff" stroke-width="2.5" opacity=".55"/>
  <path d="M 118 113 Q 118 140 126 142 Q 133 140 131 114" fill="#a855f7" stroke="#1e293b" stroke-width="2.5"/>
  <rect x="142" y="150" width="66" height="50" rx="8" fill="#ffffff" opacity=".94" stroke="#1e293b" stroke-width="2.5"/>
  <path d="M 175 158 C 185 172 189 178 175 184 C 161 178 165 172 175 158 Z" fill="#a855f7" stroke="#7e22ce" stroke-width="2"/>
  <path d="M 105 132 C 72 150 72 196 110 210" fill="none" stroke="#1e293b" stroke-width="5"/>
  <path d="M 105 132 C 72 150 72 196 110 210" fill="none" stroke="#94a3b8" stroke-width="2.5"/>
  <circle cx="105" cy="132" r="5" fill="#cbd5e1" stroke="#1e293b" stroke-width="2.5"/>
  <ellipse cx="278" cy="232" rx="38" ry="10" fill="#cbd5e1" stroke="#1e293b" stroke-width="3"/>
  <ellipse cx="278" cy="230" rx="24" ry="5.5" fill="#a855f7"/>
  <g transform="translate(272,80) rotate(35)">
    <path d="M -7 -58 Q -9 -20 -5 4 L 5 4 Q 9 -20 7 -58 Q 0 -66 -7 -58 Z" fill="#f59e0b" stroke="#1e293b" stroke-width="3"/>
    <rect x="-7" y="4" width="14" height="22" rx="2" fill="#cbd5e1" stroke="#1e293b" stroke-width="2.5"/>
    <path d="M -7 26 L 7 26 L 4 46 Q 0 52 -4 46 Z" fill="#a855f7" stroke="#1e293b" stroke-width="2.5"/>
  </g>
  <path d="M 246 140 C 252 150 254 155 246 159 C 238 155 240 150 246 140 Z" fill="#a855f7" stroke="#1e293b" stroke-width="2.5"/>
  <circle cx="245" cy="174" r="3.5" fill="#a855f7" stroke="#7e22ce" stroke-width="1.5"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'purple');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 232, 'circle', 'circle', 'まる', 'maru', '圆形', 'color', '#fdf2f8', '#fce7f3', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <g transform="rotate(-4 200 150)">
    <rect x="118" y="70" width="172" height="172" rx="24" fill="#3b82f6" stroke="#1e293b" stroke-width="3.5"/>
    <rect x="108" y="60" width="172" height="172" rx="24" fill="#dbeafe" stroke="#1e293b" stroke-width="3.5"/>
  </g>
  <circle cx="194" cy="146" r="58" fill="#ef4444" stroke="#1e293b" stroke-width="4"/>
  <path d="M 162 120 A 42 42 0 0 1 196 104" stroke="#fca5a5" stroke-width="6" fill="none"/>
  <polygon points="306,58 326,92 286,92" fill="#facc15" stroke="#1e293b" stroke-width="3"/>
  <rect x="68" y="200" width="28" height="28" rx="5" fill="#3b82f6" stroke="#1e293b" stroke-width="3" transform="rotate(12 82 214)"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'circle');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 233, 'square', 'square', 'しかく', 'shikaku', '正方形', 'color', '#fdf2f8', '#fce7f3', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <g transform="rotate(3 200 150)">
    <rect x="114" y="68" width="172" height="172" rx="22" fill="#f59e0b" stroke="#1e293b" stroke-width="3.5"/>
    <rect x="106" y="60" width="172" height="172" rx="22" fill="#fef3c7" stroke="#1e293b" stroke-width="3.5"/>
  </g>
  <rect x="138" y="88" width="112" height="112" rx="10" fill="#3b82f6" stroke="#1e293b" stroke-width="4"/>
  <rect x="151" y="101" width="86" height="86" rx="6" fill="none" stroke="#93c5fd" stroke-width="4"/>
  <circle cx="308" cy="78" r="16" fill="#ef4444" stroke="#1e293b" stroke-width="3"/>
  <polygon points="82,196 100,228 64,228" fill="#22c55e" stroke="#1e293b" stroke-width="3"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'square');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 234, 'triangle', 'triangle', 'さんかく', 'sankaku', '三角形', 'color', '#fdf2f8', '#fce7f3', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <g transform="rotate(-3 200 150)">
    <rect x="118" y="70" width="172" height="172" rx="24" fill="#a855f7" stroke="#1e293b" stroke-width="3.5"/>
    <rect x="108" y="60" width="172" height="172" rx="24" fill="#f3e8ff" stroke="#1e293b" stroke-width="3.5"/>
  </g>
  <polygon points="194,80 266,200 122,200" fill="#22c55e" stroke="#1e293b" stroke-width="4"/>
  <polygon points="194,110 240,188 148,188" fill="none" stroke="#86efac" stroke-width="4"/>
  <rect x="294" y="64" width="28" height="28" rx="5" fill="#f97316" stroke="#1e293b" stroke-width="3" transform="rotate(-10 308 78)"/>
  <circle cx="82" cy="214" r="15" fill="#f472b6" stroke="#1e293b" stroke-width="3"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'triangle');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 235, 'heart', 'heart', 'ハート', 'haato', '爱心', 'color', '#fdf2f8', '#fce7f3', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <g transform="rotate(3 200 150)">
    <rect x="114" y="68" width="172" height="172" rx="24" fill="#f472b6" stroke="#1e293b" stroke-width="3.5"/>
    <rect x="106" y="60" width="172" height="172" rx="24" fill="#fce7f3" stroke="#1e293b" stroke-width="3.5"/>
  </g>
  <path d="M 194 202 C 156 172 124 144 124 112 C 124 86 158 80 194 108 C 230 80 264 86 264 112 C 264 144 232 172 194 202 Z" fill="#ec4899" stroke="#1e293b" stroke-width="4"/>
  <path d="M 144 106 Q 152 92 170 96" stroke="#fbcfe8" stroke-width="6" fill="none"/>
  <circle cx="308" cy="78" r="15" fill="#38bdf8" stroke="#1e293b" stroke-width="3"/>
  <rect x="68" y="200" width="28" height="28" rx="5" fill="#facc15" stroke="#1e293b" stroke-width="3" transform="rotate(-12 82 214)"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'heart');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 236, 'eat', 'eat', 'たべる', 'taberu', '吃', 'action', '#ecfeff', '#cffafe', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <rect x="116" y="128" width="14" height="80" rx="6" fill="#b45309" stroke="#1e293b" stroke-width="3"/>
  <line x1="95" y1="200" x2="90" y2="246" stroke="#1e293b" stroke-width="10"/>
  <line x1="95" y1="200" x2="90" y2="246" stroke="#78350f" stroke-width="6"/>
  <line x1="305" y1="200" x2="310" y2="246" stroke="#1e293b" stroke-width="10"/>
  <line x1="305" y1="200" x2="310" y2="246" stroke="#78350f" stroke-width="6"/>
  <path d="M 158 126 Q 185 118 212 126 L 216 190 L 154 190 Z" fill="#3b82f6" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M 210 134 L 232 166 L 244 186" fill="none" stroke="#1e293b" stroke-width="13" stroke-linecap="round" stroke-linejoin="round"/><path d="M 210 134 L 232 166 L 244 186" fill="none" stroke="#fcd34d" stroke-width="8" stroke-linecap="round" stroke-linejoin="round"/>
  <path d="M 160 134 L 140 162 L 166 120" fill="none" stroke="#1e293b" stroke-width="13" stroke-linecap="round" stroke-linejoin="round"/><path d="M 160 134 L 140 162 L 166 120" fill="none" stroke="#fcd34d" stroke-width="8" stroke-linecap="round" stroke-linejoin="round"/>
  <circle cx="185" cy="96" r="23" fill="#fcd34d" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M 162 95 A 23 23 0 0 1 208 95 L 208 92 Q 195.3 95 185 88 Q 173.5 94 162 95 Z" fill="#78350f" stroke="#1e293b" stroke-width="2.5" stroke-linejoin="round"/>
  <path d="M 174 98 Q 178 94 182 98 M 190 98 Q 194 94 198 98" fill="none" stroke="#1e293b" stroke-width="2.5"/>
  <path d="M 178 108 Q 185 115 192 108 Z" fill="#ef4444" stroke="#1e293b" stroke-width="2"/>
  <circle cx="170" cy="104" r="3.5" fill="#f472b6" opacity=".65"/><circle cx="200" cy="104" r="3.5" fill="#f472b6" opacity=".65"/>
  <line x1="164" y1="124" x2="180" y2="109" stroke="#64748b" stroke-width="3.5"/>
  <ellipse cx="182" cy="107" rx="5" ry="6.5" fill="#cbd5e1" stroke="#1e293b" stroke-width="2" transform="rotate(35 182 107)"/>
  <circle cx="184" cy="103" r="4.5" fill="#22c55e" stroke="#15803d" stroke-width="1.5"/>
  <rect x="70" y="188" width="260" height="14" rx="6" fill="#d97706" stroke="#1e293b" stroke-width="3.5"/>
  <ellipse cx="195" cy="187" rx="36" ry="8" fill="#f8fafc" stroke="#1e293b" stroke-width="3"/>
  <path d="M 178 185 Q 195 164 212 185 Z" fill="#fbbf24" stroke="#1e293b" stroke-width="2.5"/>
  <circle cx="190" cy="180" r="2.5" fill="#22c55e"/><circle cx="200" cy="182" r="2.5" fill="#ef4444"/>
  <path d="M 248 185 L 272 185 M 268 181 L 268 189" stroke="#64748b" stroke-width="3"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'eat');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 237, 'drink', 'drink', 'のむ', 'nomu', '喝', 'action', '#ecfeff', '#cffafe', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <path d="M 184 182 L 178 238" fill="none" stroke="#1e293b" stroke-width="14" stroke-linecap="round" stroke-linejoin="round"/><path d="M 184 182 L 178 238" fill="none" stroke="#3b82f6" stroke-width="9" stroke-linecap="round" stroke-linejoin="round"/>
  <path d="M 208 182 L 216 238" fill="none" stroke="#1e293b" stroke-width="14" stroke-linecap="round" stroke-linejoin="round"/><path d="M 208 182 L 216 238" fill="none" stroke="#3b82f6" stroke-width="9" stroke-linecap="round" stroke-linejoin="round"/>
  <ellipse cx="174" cy="242" rx="13" ry="6" fill="#1e293b"/>
  <ellipse cx="220" cy="242" rx="13" ry="6" fill="#1e293b"/>
  <path d="M 168 116 Q 195 108 222 116 L 226 184 L 164 184 Z" fill="#22c55e" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M 171 124 L 150 150 L 198 98" fill="none" stroke="#1e293b" stroke-width="13" stroke-linecap="round" stroke-linejoin="round"/><path d="M 171 124 L 150 150 L 198 98" fill="none" stroke="#fcd34d" stroke-width="8" stroke-linecap="round" stroke-linejoin="round"/>
  <path d="M 219 124 L 244 146 L 224 100" fill="none" stroke="#1e293b" stroke-width="13" stroke-linecap="round" stroke-linejoin="round"/><path d="M 219 124 L 244 146 L 224 100" fill="none" stroke="#fcd34d" stroke-width="8" stroke-linecap="round" stroke-linejoin="round"/>
  <circle cx="195" cy="82" r="24" fill="#fcd34d" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M 171 81 A 24 24 0 0 1 219 81 L 219 78 Q 205.8 81 195 74 Q 183.0 80 171 81 Z" fill="#1e293b" stroke="#1e293b" stroke-width="2.5" stroke-linejoin="round"/>
  <path d="M 182 85 Q 186 81 190 85 M 200 85 Q 204 81 208 85" fill="none" stroke="#1e293b" stroke-width="2.5"/>
  <circle cx="179" cy="90" r="3.5" fill="#f472b6" opacity=".65"/>
  <g transform="translate(212,94) rotate(-28)">
    <path d="M -14 -20 L 14 -20 L 11 18 L -11 18 Z" fill="#f8fafc" stroke="#1e293b" stroke-width="3"/>
    <path d="M -12 -8 L 12 -8 L 10 14 L -10 14 Z" fill="#38bdf8"/>
    <ellipse cx="0" cy="-20" rx="14" ry="4" fill="#bae6fd" stroke="#1e293b" stroke-width="2.5"/>
  </g>
  <path d="M 238 72 C 243 80 244 84 238 87 C 232 84 233 80 238 72 Z" fill="#38bdf8" stroke="#0284c7" stroke-width="2"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'drink');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 238, 'sleep', 'sleep', 'ねる', 'neru', '睡觉', 'action', '#ecfeff', '#cffafe', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <rect x="58" y="118" width="16" height="98" rx="6" fill="#d97706" stroke="#1e293b" stroke-width="3.5"/>
  <rect x="326" y="160" width="14" height="56" rx="6" fill="#d97706" stroke="#1e293b" stroke-width="3.5"/>
  <rect x="62" y="190" width="276" height="26" rx="6" fill="#b45309" stroke="#1e293b" stroke-width="3.5"/>
  <line x1="74" y1="216" x2="74" y2="246" stroke="#78350f" stroke-width="8"/>
  <line x1="326" y1="216" x2="326" y2="246" stroke="#78350f" stroke-width="8"/>
  <rect x="74" y="178" width="254" height="16" rx="6" fill="#f8fafc" stroke="#1e293b" stroke-width="3"/>
  <rect x="80" y="158" width="66" height="24" rx="10" fill="#ffffff" stroke="#1e293b" stroke-width="3" transform="rotate(-6 113 170)"/>
  <circle cx="114" cy="150" r="21" fill="#fcd34d" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M 93 149 A 21 21 0 0 1 135 149 L 135 146 Q 123.5 149 114 142 Q 103.5 148 93 149 Z" fill="#78350f" stroke="#1e293b" stroke-width="2.5" stroke-linejoin="round"/>
  <path d="M 103 153 Q 107 157 111 153 M 118 153 Q 122 157 126 153" fill="none" stroke="#1e293b" stroke-width="2.5"/>
  <circle cx="115" cy="162" r="2.5" fill="#1e293b"/>
  <path d="M 130 152 Q 185 138 240 154 T 326 158 L 326 190 L 130 190 Z" fill="#3b82f6" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M 156 168 L 308 168" stroke="#93c5fd" stroke-width="3"/>
  <circle cx="190" cy="178" r="3" fill="#bfdbfe"/><circle cx="230" cy="178" r="3" fill="#bfdbfe"/><circle cx="270" cy="178" r="3" fill="#bfdbfe"/>
  <circle cx="150" cy="155" r="7" fill="#fcd34d" stroke="#1e293b" stroke-width="2.5"/>
  <path d="M 142 122 L 158 122 L 142 138 L 158 138 M 166 98 L 186 98 L 166 118 L 186 118 M 196 66 L 224 66 L 196 94 L 224 94" fill="none" stroke="#6366f1" stroke-width="4"/>
  <path d="M 296 48 A 18 18 0 1 0 308 74 A 14 14 0 1 1 296 48 Z" fill="#fbbf24" stroke="#1e293b" stroke-width="2.5"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'sleep');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 239, 'run', 'run', 'はしる', 'hashiru', '跑步', 'action', '#ecfeff', '#cffafe', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <path d="M 60 104 L 118 104 M 48 140 L 108 140 M 64 174 L 120 174" stroke="#38bdf8" stroke-width="5"/>
  <path d="M 192 158 L 152 190 L 128 162" fill="none" stroke="#1e293b" stroke-width="14" stroke-linecap="round" stroke-linejoin="round"/><path d="M 192 158 L 152 190 L 128 162" fill="none" stroke="#334155" stroke-width="9" stroke-linecap="round" stroke-linejoin="round"/>
  <path d="M 214 162 L 252 180 L 276 218" fill="none" stroke="#1e293b" stroke-width="14" stroke-linecap="round" stroke-linejoin="round"/><path d="M 214 162 L 252 180 L 276 218" fill="none" stroke="#334155" stroke-width="9" stroke-linecap="round" stroke-linejoin="round"/>
  <ellipse cx="120" cy="156" rx="14" ry="7" fill="#ef4444" stroke="#1e293b" stroke-width="3" transform="rotate(-35 120 156)"/>
  <ellipse cx="282" cy="226" rx="14" ry="7" fill="#ef4444" stroke="#1e293b" stroke-width="3" transform="rotate(35 282 226)"/>
  <path d="M 198 106 Q 224 100 242 114 L 224 168 L 182 152 Z" fill="#ef4444" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M 200 116 L 172 136 L 154 110" fill="none" stroke="#1e293b" stroke-width="13" stroke-linecap="round" stroke-linejoin="round"/><path d="M 200 116 L 172 136 L 154 110" fill="none" stroke="#fcd34d" stroke-width="8" stroke-linecap="round" stroke-linejoin="round"/>
  <path d="M 232 118 L 254 142 L 278 116" fill="none" stroke="#1e293b" stroke-width="13" stroke-linecap="round" stroke-linejoin="round"/><path d="M 232 118 L 254 142 L 278 116" fill="none" stroke="#fcd34d" stroke-width="8" stroke-linecap="round" stroke-linejoin="round"/>
  <circle cx="232" cy="78" r="22" fill="#fcd34d" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M 210 76 A 22 22 0 0 1 254 74 L 244 66 Q 228 58 216 68 Z" fill="#1e293b" stroke="#1e293b" stroke-width="2.5"/>
  <path d="M 210 68 Q 196 60 188 70 Q 200 70 208 78 Z" fill="#1e293b"/>
  <circle cx="241" cy="78" r="2.8" fill="#1e293b"/>
  <path d="M 244 90 Q 249 92 252 88" fill="none" stroke="#1e293b" stroke-width="2.5"/>
  <circle cx="102" cy="228" r="10" fill="#e2e8f0"/><circle cx="118" cy="234" r="8" fill="#e2e8f0"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'run');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 240, 'walk', 'walk', 'あるく', 'aruku', '走路', 'action', '#ecfeff', '#cffafe', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <path d="M 192 168 L 172 204 L 148 232" fill="none" stroke="#1e293b" stroke-width="14" stroke-linecap="round" stroke-linejoin="round"/><path d="M 192 168 L 172 204 L 148 232" fill="none" stroke="#475569" stroke-width="9" stroke-linecap="round" stroke-linejoin="round"/>
  <path d="M 214 168 L 236 200 L 256 236" fill="none" stroke="#1e293b" stroke-width="14" stroke-linecap="round" stroke-linejoin="round"/><path d="M 214 168 L 236 200 L 256 236" fill="none" stroke="#475569" stroke-width="9" stroke-linecap="round" stroke-linejoin="round"/>
  <ellipse cx="141" cy="237" rx="14" ry="7" fill="#1e293b" transform="rotate(-25 141 237)"/>
  <ellipse cx="264" cy="241" rx="14" ry="7" fill="#1e293b"/>
  <path d="M 180 104 Q 204 98 228 104 L 230 168 L 178 168 Z" fill="#f97316" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M 184 116 L 172 144 L 158 164" fill="none" stroke="#1e293b" stroke-width="13" stroke-linecap="round" stroke-linejoin="round"/><path d="M 184 116 L 172 144 L 158 164" fill="none" stroke="#fcd34d" stroke-width="8" stroke-linecap="round" stroke-linejoin="round"/>
  <path d="M 222 116 L 234 144 L 248 166" fill="none" stroke="#1e293b" stroke-width="13" stroke-linecap="round" stroke-linejoin="round"/><path d="M 222 116 L 234 144 L 248 166" fill="none" stroke="#fcd34d" stroke-width="8" stroke-linecap="round" stroke-linejoin="round"/>
  <circle cx="204" cy="76" r="22" fill="#fcd34d" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M 182 75 A 22 22 0 0 1 226 75 L 226 72 Q 213.9 75 204 68 Q 193.0 74 182 75 Z" fill="#78350f" stroke="#1e293b" stroke-width="2.5" stroke-linejoin="round"/>
  <circle cx="213" cy="79" r="2.6" fill="#1e293b"/>
  <path d="M 212 87 Q 217 90 221 86" fill="none" stroke="#1e293b" stroke-width="2.5"/>
  <circle cx="198" cy="84" r="3.5" fill="#f472b6" opacity=".6"/>
  <path d="M 282 232 Q 292 238 282 244" fill="none" stroke="#94a3b8" stroke-width="3"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'walk');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 241, 'jump', 'jump', 'とぶ', 'tobu', '跳跃', 'action', '#ecfeff', '#cffafe', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <path d="M 176 132 L 152 106 L 138 70" fill="none" stroke="#1e293b" stroke-width="13" stroke-linecap="round" stroke-linejoin="round"/><path d="M 176 132 L 152 106 L 138 70" fill="none" stroke="#fcd34d" stroke-width="8" stroke-linecap="round" stroke-linejoin="round"/>
  <path d="M 224 132 L 248 106 L 262 70" fill="none" stroke="#1e293b" stroke-width="13" stroke-linecap="round" stroke-linejoin="round"/><path d="M 224 132 L 248 106 L 262 70" fill="none" stroke="#fcd34d" stroke-width="8" stroke-linecap="round" stroke-linejoin="round"/>
  <path d="M 184 178 L 158 198 L 168 220" fill="none" stroke="#1e293b" stroke-width="14" stroke-linecap="round" stroke-linejoin="round"/><path d="M 184 178 L 158 198 L 168 220" fill="none" stroke="#3b82f6" stroke-width="9" stroke-linecap="round" stroke-linejoin="round"/>
  <path d="M 216 178 L 242 198 L 232 220" fill="none" stroke="#1e293b" stroke-width="14" stroke-linecap="round" stroke-linejoin="round"/><path d="M 216 178 L 242 198 L 232 220" fill="none" stroke="#3b82f6" stroke-width="9" stroke-linecap="round" stroke-linejoin="round"/>
  <ellipse cx="166" cy="226" rx="12" ry="7" fill="#1e293b"/>
  <ellipse cx="234" cy="226" rx="12" ry="7" fill="#1e293b"/>
  <path d="M 172 126 Q 200 118 228 126 L 230 180 L 170 180 Z" fill="#a855f7" stroke="#1e293b" stroke-width="3.5"/>
  <circle cx="200" cy="96" r="23" fill="#fcd34d" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M 177 95 A 23 23 0 0 1 223 95 L 223 92 Q 210.3 95 200 88 Q 188.5 94 177 95 Z" fill="#1e293b" stroke="#1e293b" stroke-width="2.5" stroke-linejoin="round"/>
  <path d="M 186 99 Q 190 95 194 99 M 206 99 Q 210 95 214 99" fill="none" stroke="#1e293b" stroke-width="2.5"/>
  <path d="M 192 106 Q 200 115 208 106 Z" fill="#ef4444" stroke="#1e293b" stroke-width="2"/>
  <path d="M 110 120 Q 100 150 112 180 M 290 120 Q 300 150 288 180" fill="none" stroke="#fbbf24" stroke-width="3.5"/>
  <circle cx="118" cy="82" r="5" fill="#22c55e"/><circle cx="286" cy="92" r="5" fill="#ef4444"/><circle cx="98" cy="200" r="4" fill="#3b82f6"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'jump');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 242, 'read', 'read', 'よむ', 'yomu', '阅读', 'action', '#ecfeff', '#cffafe', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <path d="M 200 196 C 160 188 140 210 158 226 C 176 238 224 238 242 226 C 260 210 240 188 200 196 Z" fill="#334155" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M 174 122 Q 200 114 226 122 L 232 196 L 168 196 Z" fill="#14b8a6" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M 176 130 L 150 152 L 146 176" fill="none" stroke="#1e293b" stroke-width="13" stroke-linecap="round" stroke-linejoin="round"/><path d="M 176 130 L 150 152 L 146 176" fill="none" stroke="#fcd34d" stroke-width="8" stroke-linecap="round" stroke-linejoin="round"/>
  <path d="M 224 130 L 250 152 L 254 176" fill="none" stroke="#1e293b" stroke-width="13" stroke-linecap="round" stroke-linejoin="round"/><path d="M 224 130 L 250 152 L 254 176" fill="none" stroke="#fcd34d" stroke-width="8" stroke-linecap="round" stroke-linejoin="round"/>
  <circle cx="200" cy="90" r="23" fill="#fcd34d" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M 177 89 A 23 23 0 0 1 223 89 L 223 86 Q 210.3 89 200 82 Q 188.5 88 177 89 Z" fill="#78350f" stroke="#1e293b" stroke-width="2.5" stroke-linejoin="round"/>
  <circle cx="192" cy="94" r="2.6" fill="#1e293b"/><circle cx="208" cy="94" r="2.6" fill="#1e293b"/>
  <path d="M 195 104 Q 200 107 205 104" fill="none" stroke="#1e293b" stroke-width="2.5"/>
  <path d="M 142 140 Q 172 134 200 148 L 200 192 Q 172 178 142 182 Z" fill="#ffffff" stroke="#1e293b" stroke-width="3"/>
  <path d="M 200 148 Q 228 134 258 140 L 258 182 Q 228 178 200 192 Z" fill="#f8fafc" stroke="#1e293b" stroke-width="3"/>
  <path d="M 154 152 L 188 158 M 154 162 L 188 168 M 212 158 L 246 152 M 212 168 L 246 162" stroke="#94a3b8" stroke-width="2.5"/>
  <circle cx="146" cy="176" r="7" fill="#fcd34d" stroke="#1e293b" stroke-width="2.5"/>
  <circle cx="254" cy="176" r="7" fill="#fcd34d" stroke="#1e293b" stroke-width="2.5"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'read');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 243, 'write', 'write', 'かく', 'kaku', '写字', 'action', '#ecfeff', '#cffafe', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <line x1="125" y1="196" x2="122" y2="246" stroke="#78350f" stroke-width="8"/>
  <line x1="305" y1="196" x2="308" y2="246" stroke="#78350f" stroke-width="8"/>
  <path d="M 164 122 Q 190 114 218 122 L 222 186 L 160 186 Z" fill="#3b82f6" stroke="#1e293b" stroke-width="3.5"/>
  <circle cx="190" cy="94" r="23" fill="#fcd34d" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M 167 93 A 23 23 0 0 1 213 93 L 213 90 Q 200.3 93 190 86 Q 178.5 92 167 93 Z" fill="#78350f" stroke="#1e293b" stroke-width="2.5" stroke-linejoin="round"/>
  <circle cx="183" cy="98" r="2.6" fill="#1e293b"/><circle cx="198" cy="98" r="2.6" fill="#1e293b"/>
  <path d="M 184 107 Q 189 110 194 107" fill="none" stroke="#1e293b" stroke-width="2.5"/>
  <rect x="105" y="186" width="220" height="12" rx="5" fill="#f59e0b" stroke="#1e293b" stroke-width="3.5"/>
  <polygon points="168,183 246,183 256,195 158,195" fill="#ffffff" stroke="#1e293b" stroke-width="2.5"/>
  <path d="M 178 187 L 236 187 M 174 191 L 224 191" stroke="#64748b" stroke-width="2"/>
  <path d="M 166 130 L 142 160 L 172 188" fill="none" stroke="#1e293b" stroke-width="13" stroke-linecap="round" stroke-linejoin="round"/><path d="M 166 130 L 142 160 L 172 188" fill="none" stroke="#fcd34d" stroke-width="8" stroke-linecap="round" stroke-linejoin="round"/>
  <path d="M 214 130 L 238 158 L 224 180" fill="none" stroke="#1e293b" stroke-width="13" stroke-linecap="round" stroke-linejoin="round"/><path d="M 214 130 L 238 158 L 224 180" fill="none" stroke="#fcd34d" stroke-width="8" stroke-linecap="round" stroke-linejoin="round"/>
  <line x1="236" y1="160" x2="215" y2="188" stroke="#facc15" stroke-width="6.5"/>
  <line x1="239" y1="156" x2="235" y2="162" stroke="#f472b6" stroke-width="6.5"/>
  <polygon points="218,184 213,192 210,186" fill="#1e293b"/>
  <rect x="274" y="180" width="24" height="10" rx="3" fill="#f472b6" stroke="#1e293b" stroke-width="2.5"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'write');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 244, 'draw', 'draw', 'えをかく', 'eokaku', '画画', 'action', '#ecfeff', '#cffafe', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <line x1="250" y1="92" x2="222" y2="246" stroke="#1e293b" stroke-width="8"/>
  <line x1="250" y1="92" x2="222" y2="246" stroke="#b45309" stroke-width="4.5"/>
  <line x1="262" y1="92" x2="296" y2="246" stroke="#1e293b" stroke-width="8"/>
  <line x1="262" y1="92" x2="296" y2="246" stroke="#b45309" stroke-width="4.5"/>
  <line x1="256" y1="110" x2="266" y2="242" stroke="#78350f" stroke-width="5"/>
  <rect x="208" y="180" width="100" height="10" rx="4" fill="#d97706" stroke="#1e293b" stroke-width="3"/>
  <rect x="212" y="72" width="90" height="108" rx="4" fill="#ffffff" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M 216 176 Q 250 138 298 176 Z" fill="#86efac"/>
  <circle cx="238" cy="98" r="12" fill="#fbbf24" stroke="#d97706" stroke-width="2"/>
  <line x1="272" y1="152" x2="272" y2="172" stroke="#22c55e" stroke-width="3"/>
  <circle cx="272" cy="144" r="8" fill="#ef4444" stroke="#b91c1c" stroke-width="2"/>
  <rect x="246" y="64" width="20" height="12" rx="3" fill="#b45309" stroke="#1e293b" stroke-width="2.5"/>
  <path d="M 126 182 L 122 238" fill="none" stroke="#1e293b" stroke-width="14" stroke-linecap="round" stroke-linejoin="round"/><path d="M 126 182 L 122 238" fill="none" stroke="#334155" stroke-width="9" stroke-linecap="round" stroke-linejoin="round"/>
  <path d="M 150 182 L 154 238" fill="none" stroke="#1e293b" stroke-width="14" stroke-linecap="round" stroke-linejoin="round"/><path d="M 150 182 L 154 238" fill="none" stroke="#334155" stroke-width="9" stroke-linecap="round" stroke-linejoin="round"/>
  <ellipse cx="118" cy="242" rx="12" ry="6" fill="#1e293b"/><ellipse cx="158" cy="242" rx="12" ry="6" fill="#1e293b"/>
  <path d="M 116 128 Q 138 122 160 128 L 164 182 L 112 182 Z" fill="#ec4899" stroke="#1e293b" stroke-width="3.5"/>
  <circle cx="138" cy="102" r="21" fill="#fcd34d" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M 117 101 A 21 21 0 0 1 159 101 L 159 98 Q 147.4 101 138 94 Q 127.5 100 117 101 Z" fill="#1e293b" stroke="#1e293b" stroke-width="2.5" stroke-linejoin="round"/>
  <circle cx="147" cy="105" r="2.6" fill="#1e293b"/>
  <path d="M 146 112 Q 151 115 155 111" fill="none" stroke="#1e293b" stroke-width="2.5"/>
  <path d="M 156 136 L 182 146 L 202 138" fill="none" stroke="#1e293b" stroke-width="13" stroke-linecap="round" stroke-linejoin="round"/><path d="M 156 136 L 182 146 L 202 138" fill="none" stroke="#fcd34d" stroke-width="8" stroke-linecap="round" stroke-linejoin="round"/>
  <line x1="198" y1="142" x2="220" y2="129" stroke="#78350f" stroke-width="3.5"/>
  <circle cx="223" cy="127" r="3.5" fill="#ef4444" stroke="#1e293b" stroke-width="1.5"/>
  <path d="M 118 136 L 102 162 L 118 176" fill="none" stroke="#1e293b" stroke-width="13" stroke-linecap="round" stroke-linejoin="round"/><path d="M 118 136 L 102 162 L 118 176" fill="none" stroke="#fcd34d" stroke-width="8" stroke-linecap="round" stroke-linejoin="round"/>
  <path d="M 92 176 C 92 158 140 156 146 174 C 150 188 108 196 92 176 Z" fill="#fcd34d" stroke="#1e293b" stroke-width="3"/>
  <circle cx="132" cy="172" r="4" fill="#ffffff" stroke="#1e293b" stroke-width="1.5"/>
  <circle cx="104" cy="172" r="4" fill="#ef4444"/><circle cx="116" cy="166" r="4" fill="#3b82f6"/><circle cx="110" cy="182" r="4" fill="#22c55e"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'draw');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 245, 'sing', 'sing', 'うたう', 'utau', '唱歌', 'action', '#ecfeff', '#cffafe', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <path d="M 176 182 L 170 238" fill="none" stroke="#1e293b" stroke-width="14" stroke-linecap="round" stroke-linejoin="round"/><path d="M 176 182 L 170 238" fill="none" stroke="#334155" stroke-width="9" stroke-linecap="round" stroke-linejoin="round"/>
  <path d="M 208 182 L 216 238" fill="none" stroke="#1e293b" stroke-width="14" stroke-linecap="round" stroke-linejoin="round"/><path d="M 208 182 L 216 238" fill="none" stroke="#334155" stroke-width="9" stroke-linecap="round" stroke-linejoin="round"/>
  <ellipse cx="166" cy="242" rx="13" ry="6" fill="#1e293b"/><ellipse cx="220" cy="242" rx="13" ry="6" fill="#1e293b"/>
  <path d="M 166 116 Q 192 108 218 116 L 224 182 L 160 182 Z" fill="#f97316" stroke="#1e293b" stroke-width="3.5"/>
  <polygon points="192,134 196,143 206,144 198,151 200,161 192,155 184,161 186,151 178,144 188,143" fill="#fde047"/>
  <path d="M 168 124 L 142 140 L 126 114" fill="none" stroke="#1e293b" stroke-width="13" stroke-linecap="round" stroke-linejoin="round"/><path d="M 168 124 L 142 140 L 126 114" fill="none" stroke="#fcd34d" stroke-width="8" stroke-linecap="round" stroke-linejoin="round"/>
  <path d="M 214 124 L 238 148 L 214 114" fill="none" stroke="#1e293b" stroke-width="13" stroke-linecap="round" stroke-linejoin="round"/><path d="M 214 124 L 238 148 L 214 114" fill="none" stroke="#fcd34d" stroke-width="8" stroke-linecap="round" stroke-linejoin="round"/>
  <circle cx="192" cy="86" r="23" fill="#fcd34d" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M 169 85 A 23 23 0 0 1 215 85 L 215 82 Q 202.3 85 192 78 Q 180.5 84 169 85 Z" fill="#78350f" stroke="#1e293b" stroke-width="2.5" stroke-linejoin="round"/>
  <path d="M 180 89 Q 184 85 188 89 M 196 89 Q 200 85 204 89" fill="none" stroke="#1e293b" stroke-width="2.5"/>
  <ellipse cx="194" cy="99" rx="7" ry="8.5" fill="#7f1d1d" stroke="#1e293b" stroke-width="2.5"/>
  <ellipse cx="194" cy="103" rx="4" ry="3" fill="#f472b6"/>
  <line x1="214" y1="118" x2="201" y2="103" stroke="#334155" stroke-width="6"/>
  <circle cx="198" cy="100" r="9" fill="#94a3b8" stroke="#1e293b" stroke-width="3"/>
  <path d="M 191 97 L 205 103 M 195 93 L 203 107" stroke="#475569" stroke-width="1.5"/>
  
<g transform="translate(258,84) scale(1.1)" stroke-linecap="round" stroke-linejoin="round">
  <ellipse cx="-5" cy="18" rx="7" ry="5" fill="#a855f7" stroke="#1e293b" stroke-width="2.5" transform="rotate(-20 -5 18)"/>
  <line x1="1" y1="16" x2="1" y2="-16" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M 1 -16 Q 17 -12 15 2 Q 11 -8 1 -6 Z" fill="#a855f7" stroke="#1e293b" stroke-width="2.5"/>
</g>
  
<g transform="translate(114,60) scale(0.85)" stroke-linecap="round" stroke-linejoin="round">
  <ellipse cx="-5" cy="18" rx="7" ry="5" fill="#ec4899" stroke="#1e293b" stroke-width="2.5" transform="rotate(-20 -5 18)"/>
  <line x1="1" y1="16" x2="1" y2="-16" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M 1 -16 Q 17 -12 15 2 Q 11 -8 1 -6 Z" fill="#ec4899" stroke="#1e293b" stroke-width="2.5"/>
</g>
  
<g transform="translate(294,132) scale(0.9)" stroke-linecap="round" stroke-linejoin="round">
  <ellipse cx="-5" cy="18" rx="7" ry="5" fill="#3b82f6" stroke="#1e293b" stroke-width="2.5" transform="rotate(-20 -5 18)"/>
  <line x1="1" y1="16" x2="1" y2="-16" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M 1 -16 Q 17 -12 15 2 Q 11 -8 1 -6 Z" fill="#3b82f6" stroke="#1e293b" stroke-width="2.5"/>
</g>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'sing');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 246, 'dance', 'dance', 'おどる', 'odoru', '跳舞', 'action', '#ecfeff', '#cffafe', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <path d="M 188 180 L 182 210 L 178 238" fill="none" stroke="#1e293b" stroke-width="13" stroke-linecap="round" stroke-linejoin="round"/><path d="M 188 180 L 182 210 L 178 238" fill="none" stroke="#fcd34d" stroke-width="8" stroke-linecap="round" stroke-linejoin="round"/>
  <path d="M 212 180 L 244 196 L 266 174" fill="none" stroke="#1e293b" stroke-width="13" stroke-linecap="round" stroke-linejoin="round"/><path d="M 212 180 L 244 196 L 266 174" fill="none" stroke="#fcd34d" stroke-width="8" stroke-linecap="round" stroke-linejoin="round"/>
  <ellipse cx="176" cy="243" rx="13" ry="6" fill="#ec4899" stroke="#1e293b" stroke-width="2.5"/>
  <ellipse cx="272" cy="170" rx="13" ry="6" fill="#ec4899" stroke="#1e293b" stroke-width="2.5" transform="rotate(-30 272 170)"/>
  <path d="M 180 114 L 152 88 L 176 56" fill="none" stroke="#1e293b" stroke-width="13" stroke-linecap="round" stroke-linejoin="round"/><path d="M 180 114 L 152 88 L 176 56" fill="none" stroke="#fcd34d" stroke-width="8" stroke-linecap="round" stroke-linejoin="round"/>
  <path d="M 220 114 L 250 102 L 274 116" fill="none" stroke="#1e293b" stroke-width="13" stroke-linecap="round" stroke-linejoin="round"/><path d="M 220 114 L 250 102 L 274 116" fill="none" stroke="#fcd34d" stroke-width="8" stroke-linecap="round" stroke-linejoin="round"/>
  <path d="M 178 106 Q 200 100 222 106 L 226 148 L 174 148 Z" fill="#ec4899" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M 174 146 L 226 146 L 240 178 Q 200 190 160 178 Z" fill="#f472b6" stroke="#1e293b" stroke-width="3.5"/>
  <circle cx="200" cy="80" r="22" fill="#fcd34d" stroke="#1e293b" stroke-width="3.5"/>
  <circle cx="178" cy="64" r="8" fill="#1e293b" stroke="#1e293b" stroke-width="2"/>
  <circle cx="222" cy="64" r="8" fill="#1e293b" stroke="#1e293b" stroke-width="2"/>
  <path d="M 178 76 A 22 22 0 0 1 222 76 L 214 68 Q 200 60 186 70 Z" fill="#1e293b"/>
  <path d="M 188 80 Q 192 76 196 80 M 204 80 Q 208 76 212 80" fill="none" stroke="#1e293b" stroke-width="2.5"/>
  <path d="M 193 89 Q 200 97 207 89 Z" fill="#ef4444" stroke="#1e293b" stroke-width="2"/>
  <path d="M 140 210 Q 200 230 262 206" fill="none" stroke="#fbbf24" stroke-width="3" stroke-dasharray="6,5"/>
  
<g transform="translate(108,96) scale(0.9)" stroke-linecap="round" stroke-linejoin="round">
  <ellipse cx="-5" cy="18" rx="7" ry="5" fill="#a855f7" stroke="#1e293b" stroke-width="2.5" transform="rotate(-20 -5 18)"/>
  <line x1="1" y1="16" x2="1" y2="-16" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M 1 -16 Q 17 -12 15 2 Q 11 -8 1 -6 Z" fill="#a855f7" stroke="#1e293b" stroke-width="2.5"/>
</g>
  
<g transform="translate(296,72) scale(1.0)" stroke-linecap="round" stroke-linejoin="round">
  <ellipse cx="-5" cy="18" rx="7" ry="5" fill="#3b82f6" stroke="#1e293b" stroke-width="2.5" transform="rotate(-20 -5 18)"/>
  <line x1="1" y1="16" x2="1" y2="-16" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M 1 -16 Q 17 -12 15 2 Q 11 -8 1 -6 Z" fill="#3b82f6" stroke="#1e293b" stroke-width="2.5"/>
</g>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'dance');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 247, 'cook', 'cook', 'りょうり', 'ryouri', '做饭', 'action', '#ecfeff', '#cffafe', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <rect x="220" y="200" width="106" height="46" fill="#94a3b8" stroke="#1e293b" stroke-width="3"/>
  <circle cx="244" cy="214" r="4" fill="#1e293b"/><circle cx="262" cy="214" r="4" fill="#1e293b"/>
  <rect x="212" y="188" width="122" height="14" rx="4" fill="#64748b" stroke="#1e293b" stroke-width="3.5"/>
  <rect x="236" y="180" width="64" height="8" rx="3" fill="#334155" stroke="#1e293b" stroke-width="2.5"/>
  <path d="M 248 180 Q 244 168 250 162 Q 256 168 252 180 Z M 268 180 Q 262 164 270 156 Q 278 164 272 180 Z M 288 180 Q 284 168 290 162 Q 296 168 292 180 Z" fill="#38bdf8" stroke="#0284c7" stroke-width="1.5"/>
  <path d="M 146 184 L 142 238" fill="none" stroke="#1e293b" stroke-width="14" stroke-linecap="round" stroke-linejoin="round"/><path d="M 146 184 L 142 238" fill="none" stroke="#334155" stroke-width="9" stroke-linecap="round" stroke-linejoin="round"/>
  <path d="M 174 184 L 178 238" fill="none" stroke="#1e293b" stroke-width="14" stroke-linecap="round" stroke-linejoin="round"/><path d="M 174 184 L 178 238" fill="none" stroke="#334155" stroke-width="9" stroke-linecap="round" stroke-linejoin="round"/>
  <ellipse cx="138" cy="242" rx="12" ry="6" fill="#1e293b"/><ellipse cx="182" cy="242" rx="12" ry="6" fill="#1e293b"/>
  <path d="M 134 128 Q 160 120 186 128 L 190 186 L 130 186 Z" fill="#ef4444" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M 144 132 L 176 132 L 184 186 L 136 186 Z" fill="#ffffff" stroke="#1e293b" stroke-width="2.5"/>
  <path d="M 136 136 L 116 160 L 124 176" fill="none" stroke="#1e293b" stroke-width="13" stroke-linecap="round" stroke-linejoin="round"/><path d="M 136 136 L 116 160 L 124 176" fill="none" stroke="#fcd34d" stroke-width="8" stroke-linecap="round" stroke-linejoin="round"/>
  <path d="M 182 136 L 198 156 L 198 168" fill="none" stroke="#1e293b" stroke-width="13" stroke-linecap="round" stroke-linejoin="round"/><path d="M 182 136 L 198 156 L 198 168" fill="none" stroke="#fcd34d" stroke-width="8" stroke-linecap="round" stroke-linejoin="round"/>
  <circle cx="160" cy="102" r="22" fill="#fcd34d" stroke="#1e293b" stroke-width="3.5"/>
  <circle cx="152" cy="102" r="2.6" fill="#1e293b"/><circle cx="168" cy="102" r="2.6" fill="#1e293b"/>
  <path d="M 154 112 Q 160 116 166 112" fill="none" stroke="#1e293b" stroke-width="2.5"/>
  <path d="M 138 68 C 120 60 124 40 142 42 C 146 26 174 26 178 42 C 196 40 200 60 182 68 L 182 76 L 138 76 Z" fill="#ffffff" stroke="#1e293b" stroke-width="3.5"/>
  <rect x="138" y="70" width="44" height="12" rx="3" fill="#f1f5f9" stroke="#1e293b" stroke-width="3"/>
  <line x1="226" y1="164" x2="198" y2="169" stroke="#1e293b" stroke-width="8"/>
  <path d="M 224 156 L 298 144 L 290 168 L 236 176 Z" fill="#334155" stroke="#1e293b" stroke-width="3.5"/>
  <ellipse cx="261" cy="150" rx="38" ry="8" fill="#475569" stroke="#1e293b" stroke-width="3" transform="rotate(-9 261 150)"/>
  <circle cx="250" cy="122" r="6" fill="#22c55e" stroke="#15803d" stroke-width="2"/>
  <rect x="268" y="110" width="12" height="10" rx="3" fill="#f97316" stroke="#c2410c" stroke-width="2" transform="rotate(25 274 115)"/>
  <circle cx="288" cy="128" r="7" fill="#ef4444" stroke="#b91c1c" stroke-width="2"/>
  <ellipse cx="242" cy="136" rx="7" ry="4" fill="#22c55e" stroke="#15803d" stroke-width="2" transform="rotate(-30 242 136)"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'cook');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 248, 'wash', 'wash', 'あらう', 'arau', '洗', 'action', '#ecfeff', '#cffafe', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <rect x="116" y="202" width="168" height="44" fill="#94a3b8" stroke="#1e293b" stroke-width="3"/>
  <path d="M 144 122 Q 172 114 200 122 L 206 192 L 138 192 Z" fill="#3b82f6" stroke="#1e293b" stroke-width="3.5"/>
  <circle cx="172" cy="94" r="23" fill="#fcd34d" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M 149 93 A 23 23 0 0 1 195 93 L 195 90 Q 182.3 93 172 86 Q 160.5 92 149 93 Z" fill="#1e293b" stroke="#1e293b" stroke-width="2.5" stroke-linejoin="round"/>
  <path d="M 160 97 Q 164 93 168 97 M 176 97 Q 180 93 184 97" fill="none" stroke="#1e293b" stroke-width="2.5"/>
  <path d="M 166 104 Q 172 109 178 104" fill="none" stroke="#1e293b" stroke-width="2.5"/>
  <path d="M 268 190 L 268 132 Q 268 112 246 112 L 222 112 L 222 126" fill="none" stroke="#1e293b" stroke-width="12"/>
  <path d="M 268 190 L 268 132 Q 268 112 246 112 L 222 112 L 222 126" fill="none" stroke="#94a3b8" stroke-width="7"/>
  <line x1="268" y1="142" x2="286" y2="142" stroke="#1e293b" stroke-width="6"/>
  <line x1="268" y1="142" x2="286" y2="142" stroke="#ef4444" stroke-width="3"/>
  <line x1="222" y1="127" x2="217" y2="152" stroke="#38bdf8" stroke-width="5"/>
  <line x1="222" y1="129" x2="218" y2="148" stroke="#e0f2fe" stroke-width="2"/>
  <path d="M 148 130 L 132 162 L 204 158" fill="none" stroke="#1e293b" stroke-width="13" stroke-linecap="round" stroke-linejoin="round"/><path d="M 148 130 L 132 162 L 204 158" fill="none" stroke="#fcd34d" stroke-width="8" stroke-linecap="round" stroke-linejoin="round"/>
  <path d="M 196 130 L 216 144 L 222 160" fill="none" stroke="#1e293b" stroke-width="13" stroke-linecap="round" stroke-linejoin="round"/><path d="M 196 130 L 216 144 L 222 160" fill="none" stroke="#fcd34d" stroke-width="8" stroke-linecap="round" stroke-linejoin="round"/>
  <ellipse cx="214" cy="158" rx="16" ry="11" fill="#fcd34d" stroke="#1e293b" stroke-width="3" transform="rotate(15 214 158)"/>
  <rect x="105" y="192" width="190" height="12" rx="4" fill="#cbd5e1" stroke="#1e293b" stroke-width="3.5"/>
  <ellipse cx="205" cy="192" rx="56" ry="8" fill="#f8fafc" stroke="#1e293b" stroke-width="3"/>
  <rect x="126" y="164" width="20" height="28" rx="4" fill="#f472b6" stroke="#1e293b" stroke-width="3"/>
  <path d="M 136 164 L 136 156 M 132 156 L 144 156" stroke="#1e293b" stroke-width="3"/>
  <g fill="#ffffff" stroke="#38bdf8" stroke-width="2">
    <circle cx="198" cy="146" r="7"/><circle cx="228" cy="146" r="6"/><circle cx="208" cy="138" r="5"/><circle cx="232" cy="166" r="5"/>
    <circle cx="150" cy="106" r="6"/><circle cx="246" cy="88" r="8"/><circle cx="266" cy="66" r="5"/>
  </g>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'wash');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 249, 'open', 'open', 'あける', 'akeru', '打开', 'action', '#ecfeff', '#cffafe', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <polygon points="194,64 294,64 322,244 158,244" fill="#fde047" opacity=".25"/>
  <rect x="182" y="52" width="124" height="192" rx="4" fill="#78350f" stroke="#1e293b" stroke-width="3.5"/>
  <rect x="194" y="64" width="100" height="180" fill="#fef9c3" stroke="#1e293b" stroke-width="2.5"/>
  <polygon points="294,64 236,82 236,226 294,244" fill="#3b82f6" stroke="#1e293b" stroke-width="3.5"/>
  <polygon points="284,84 248,96 248,142 284,136" fill="#60a5fa" stroke="#1e293b" stroke-width="2.5"/>
  <polygon points="284,156 248,158 248,214 284,224" fill="#60a5fa" stroke="#1e293b" stroke-width="2.5"/>
  <circle cx="243" cy="150" r="5" fill="#fbbf24" stroke="#1e293b" stroke-width="2"/>
  <path d="M 134 184 L 120 238" fill="none" stroke="#1e293b" stroke-width="14" stroke-linecap="round" stroke-linejoin="round"/><path d="M 134 184 L 120 238" fill="none" stroke="#334155" stroke-width="9" stroke-linecap="round" stroke-linejoin="round"/>
  <path d="M 160 184 L 170 238" fill="none" stroke="#1e293b" stroke-width="14" stroke-linecap="round" stroke-linejoin="round"/><path d="M 160 184 L 170 238" fill="none" stroke="#334155" stroke-width="9" stroke-linecap="round" stroke-linejoin="round"/>
  <ellipse cx="116" cy="242" rx="13" ry="6" fill="#1e293b"/><ellipse cx="174" cy="242" rx="13" ry="6" fill="#1e293b"/>
  <path d="M 118 126 Q 142 120 166 128 L 174 184 L 122 184 Z" fill="#22c55e" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M 158 134 L 196 128 L 230 124" fill="none" stroke="#1e293b" stroke-width="13" stroke-linecap="round" stroke-linejoin="round"/><path d="M 158 134 L 196 128 L 230 124" fill="none" stroke="#fcd34d" stroke-width="8" stroke-linecap="round" stroke-linejoin="round"/>
  <path d="M 162 150 L 198 150 L 230 150" fill="none" stroke="#1e293b" stroke-width="13" stroke-linecap="round" stroke-linejoin="round"/><path d="M 162 150 L 198 150 L 230 150" fill="none" stroke="#fcd34d" stroke-width="8" stroke-linecap="round" stroke-linejoin="round"/>
  <circle cx="142" cy="100" r="21" fill="#fcd34d" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M 121 99 A 21 21 0 0 1 163 99 L 163 96 Q 151.4 99 142 92 Q 131.5 98 121 99 Z" fill="#1e293b" stroke="#1e293b" stroke-width="2.5" stroke-linejoin="round"/>
  <circle cx="151" cy="103" r="2.6" fill="#1e293b"/>
  <path d="M 150 110 Q 155 113 159 109" fill="none" stroke="#1e293b" stroke-width="2.5"/>
  <circle cx="232" cy="124" r="6.5" fill="#fcd34d" stroke="#1e293b" stroke-width="2.5"/>
  <circle cx="232" cy="150" r="6.5" fill="#fcd34d" stroke="#1e293b" stroke-width="2.5"/>
  <path d="M 250 108 L 266 102 M 250 164 L 266 168" stroke="#f59e0b" stroke-width="3"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'open');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 250, 'close', 'close', 'しめる', 'shimeru', '关闭', 'action', '#ecfeff', '#cffafe', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <rect x="140" y="52" width="140" height="192" rx="4" fill="#78350f" stroke="#1e293b" stroke-width="3.5"/>
  <rect x="152" y="64" width="116" height="180" fill="#1e293b"/>
  <rect x="148" y="62" width="112" height="182" rx="3" fill="#f97316" stroke="#1e293b" stroke-width="3.5"/>
  <rect x="162" y="78" width="84" height="64" rx="4" fill="#fb923c" stroke="#1e293b" stroke-width="2.5"/>
  <rect x="162" y="158" width="84" height="68" rx="4" fill="#fb923c" stroke="#1e293b" stroke-width="2.5"/>
  <circle cx="246" cy="150" r="7" fill="#fbbf24" stroke="#1e293b" stroke-width="2.5"/>
  <circle cx="246" cy="172" r="3" fill="#1e293b"/>
  <polygon points="244,173 248,173 250,182 242,182" fill="#1e293b"/>
  <path d="M 184 182 L 180 238" fill="none" stroke="#1e293b" stroke-width="14" stroke-linecap="round" stroke-linejoin="round"/><path d="M 184 182 L 180 238" fill="none" stroke="#334155" stroke-width="9" stroke-linecap="round" stroke-linejoin="round"/>
  <path d="M 216 182 L 220 238" fill="none" stroke="#1e293b" stroke-width="14" stroke-linecap="round" stroke-linejoin="round"/><path d="M 216 182 L 220 238" fill="none" stroke="#334155" stroke-width="9" stroke-linecap="round" stroke-linejoin="round"/>
  <ellipse cx="176" cy="242" rx="13" ry="6" fill="#1e293b"/><ellipse cx="224" cy="242" rx="13" ry="6" fill="#1e293b"/>
  <path d="M 174 124 Q 200 116 226 124 L 230 182 L 170 182 Z" fill="#a855f7" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M 178 132 L 158 142 L 168 118" fill="none" stroke="#1e293b" stroke-width="13" stroke-linecap="round" stroke-linejoin="round"/><path d="M 178 132 L 158 142 L 168 118" fill="none" stroke="#fcd34d" stroke-width="8" stroke-linecap="round" stroke-linejoin="round"/>
  <path d="M 222 132 L 242 142 L 232 118" fill="none" stroke="#1e293b" stroke-width="13" stroke-linecap="round" stroke-linejoin="round"/><path d="M 222 132 L 242 142 L 232 118" fill="none" stroke="#fcd34d" stroke-width="8" stroke-linecap="round" stroke-linejoin="round"/>
  <ellipse cx="200" cy="98" rx="22" ry="22" fill="#fcd34d" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M 178 102 A 22 22 0 0 1 222 102 L 222 110 Q 200 102 178 110 Z" fill="#78350f" stroke="#1e293b" stroke-width="2.5"/>
  <ellipse cx="168" cy="114" rx="7" ry="9" fill="#fcd34d" stroke="#1e293b" stroke-width="2.5"/>
  <ellipse cx="232" cy="114" rx="7" ry="9" fill="#fcd34d" stroke="#1e293b" stroke-width="2.5"/>
  <path d="M 134 72 L 122 64 M 134 92 L 120 90 M 268 72 L 280 64" stroke="#64748b" stroke-width="3"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'close');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 276, 'alpaca', 'alpaca', 'アルパカ', 'arupaka', '羊驼', 'animal', '#fff7ed', '#ffedd5', '<g stroke-linecap="round" stroke-linejoin="round">
<ellipse cx="200" cy="250" rx="92" ry="10" fill="#0f172a" opacity=".08"/>
<path d="M154 194 L150 236 L166 236 L170 194 Z M180 198 L180 238 L196 238 L196 198 Z M222 198 L226 238 L242 238 L238 196 Z M246 192 L254 234 L270 234 L262 190 Z" fill="#e2e8f0" stroke="#1e293b" stroke-width="3.5"/>
<path d="M148 232 L168 232 L166 242 L146 242 Z M178 234 L198 234 L196 244 L176 244 Z M224 234 L244 234 L244 244 L224 244 Z M252 230 L272 230 L272 240 L252 240 Z" fill="#94a3b8" stroke="#1e293b" stroke-width="2.5"/>
<circle cx="268" cy="158" r="15" fill="#f8fafc" stroke="#1e293b" stroke-width="3.5"/>
<path d="M140 190 C124 186 122 166 136 158 C130 140 148 128 164 134 C172 118 194 118 204 130 C218 116 240 124 242 140 C260 138 272 156 264 172 C276 186 264 204 246 204 L154 206 C144 206 138 200 140 190 Z" fill="#f1f5f9" stroke="#1e293b" stroke-width="4"/>
<path d="M150 164 C142 142 144 118 146 98 C138 82 144 58 162 52 C182 44 200 60 196 80 C200 102 198 134 204 162 Z" fill="#f8fafc" stroke="#1e293b" stroke-width="4"/>
<path d="M150 36 C140 24 142 12 148 12 C156 12 160 26 160 38 Z" fill="#f8fafc" stroke="#1e293b" stroke-width="3.5"/>
<path d="M184 36 C192 22 202 14 208 18 C212 24 202 36 194 44 Z" fill="#f8fafc" stroke="#1e293b" stroke-width="3.5"/>
<path d="M150 32 L150 20 M192 34 L200 24" stroke="#fda4af" stroke-width="3" fill="none"/>
<circle cx="156" cy="50" r="13" fill="#ffffff" stroke="#1e293b" stroke-width="3"/>
<circle cx="174" cy="46" r="14" fill="#ffffff" stroke="#1e293b" stroke-width="3"/>
<circle cx="190" cy="54" r="12" fill="#ffffff" stroke="#1e293b" stroke-width="3"/>
<circle cx="160" cy="80" r="5.5" fill="#1e293b"/>
<circle cx="184" cy="80" r="5.5" fill="#1e293b"/>
<circle cx="161.8" cy="78" r="1.8" fill="#ffffff"/>
<circle cx="185.8" cy="78" r="1.8" fill="#ffffff"/>
<ellipse cx="172" cy="96" rx="16" ry="11" fill="#e2e8f0"/>
<path d="M168 92 L176 92 L172 96 Z" fill="#1e293b"/>
<path d="M172 96 L172 100 M164 101 Q172 107 180 101" fill="none" stroke="#1e293b" stroke-width="2.5"/>
<circle cx="152" cy="94" r="5" fill="#fda4af" opacity=".7"/>
<circle cx="192" cy="94" r="5" fill="#fda4af" opacity=".7"/>
<path d="M156 146 Q164 154 172 146 M186 172 Q194 180 202 172 M222 150 Q230 158 238 150" fill="none" stroke="#cbd5e1" stroke-width="3"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'alpaca');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 277, 'ostrich', 'ostrich', 'ダチョウ', 'dachou', '鸵鸟', 'animal', '#fff7ed', '#ffedd5', '<g stroke-linecap="round" stroke-linejoin="round">
<ellipse cx="200" cy="250" rx="92" ry="10" fill="#0f172a" opacity=".08"/>
<path d="M190 186 L182 216 L178 240 M220 188 L228 216 L232 240" fill="none" stroke="#1e293b" stroke-width="9"/>
<path d="M190 186 L182 216 L178 240 M220 188 L228 216 L232 240" fill="none" stroke="#fda4af" stroke-width="5"/>
<path d="M178 240 L156 245 M178 240 L188 247 M232 240 L212 246 M232 240 L244 246" stroke="#1e293b" stroke-width="5" fill="none"/>
<path d="M262 130 C288 106 318 110 328 130 C308 128 296 140 282 156 Z" fill="#f8fafc" stroke="#1e293b" stroke-width="3.5"/>
<path d="M268 146 C296 134 318 144 322 162 C304 156 290 164 276 174 Z" fill="#f1f5f9" stroke="#1e293b" stroke-width="3.5"/>
<ellipse cx="216" cy="152" rx="62" ry="46" fill="#1e293b" stroke="#0f172a" stroke-width="4"/>
<path d="M196 134 C228 122 256 138 258 164 C236 180 206 170 196 134 Z" fill="#f8fafc" stroke="#1e293b" stroke-width="3.5"/>
<path d="M216 168 L232 178 M228 164 L246 172 M238 156 L256 162" stroke="#1e293b" stroke-width="3" fill="none"/>
<path d="M172 142 C150 116 148 88 140 68 L122 74 C126 100 134 128 150 152 Z" fill="#fdba74" stroke="#1e293b" stroke-width="4"/>
<circle cx="164" cy="142" r="15" fill="#f8fafc" stroke="#1e293b" stroke-width="3.5"/>
<path d="M126 48 L122 36 M134 46 L138 34" stroke="#1e293b" stroke-width="3" fill="none"/>
<ellipse cx="130" cy="60" rx="18" ry="15" fill="#fdba74" stroke="#1e293b" stroke-width="3.5"/>
<path d="M116 56 L88 61 C83 64 88 71 96 72 L118 68 Z" fill="#f9a8d4" stroke="#1e293b" stroke-width="3"/>
<path d="M94 66 L116 64" stroke="#be185d" stroke-width="2" fill="none"/>
<circle cx="132" cy="56" r="6" fill="#1e293b"/>
<circle cx="134" cy="53.5" r="2.2" fill="#ffffff"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'ostrich');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 278, 'flamingo', 'flamingo', 'フラミンゴ', 'furamingo', '火烈鸟', 'animal', '#fff7ed', '#ffedd5', '<g stroke-linecap="round" stroke-linejoin="round">
<ellipse cx="204" cy="244" rx="72" ry="8" fill="#38bdf8" opacity=".18"/>
<path d="M164 244 Q204 236 244 244 M176 250 Q204 245 232 250" fill="none" stroke="#38bdf8" stroke-width="3"/>
<path d="M206 168 L206 238 M190 168 L182 196 L206 204" fill="none" stroke="#1e293b" stroke-width="6.5"/>
<path d="M206 168 L206 238 M190 168 L182 196 L206 204" fill="none" stroke="#ec4899" stroke-width="3.5"/>
<path d="M192 240 L220 240" stroke="#1e293b" stroke-width="5" fill="none"/>
<path d="M164 136 C132 126 122 102 140 82 C156 64 162 58 154 50" fill="none" stroke="#1e293b" stroke-width="17"/>
<path d="M164 136 C132 126 122 102 140 82 C156 64 162 58 154 50" fill="none" stroke="#f472b6" stroke-width="11"/>
<ellipse cx="206" cy="140" rx="58" ry="35" fill="#f472b6" stroke="#1e293b" stroke-width="4"/>
<path d="M186 126 C224 118 250 134 248 154 C224 168 194 158 186 126 Z" fill="#ec4899" stroke="#1e293b" stroke-width="3.5"/>
<path d="M234 140 L262 156 L230 158 Z" fill="#1e293b"/>
<path d="M194 134 Q214 130 232 138" fill="none" stroke="#fbcfe8" stroke-width="4"/>
<ellipse cx="156" cy="50" rx="16" ry="13" fill="#f472b6" stroke="#1e293b" stroke-width="3.5"/>
<path d="M168 46 C186 46 196 56 192 68 L182 74 C184 64 176 58 166 58 Z" fill="#fce7f3" stroke="#1e293b" stroke-width="3"/>
<path d="M182 60 C190 62 194 66 192 70 L182 76 C180 70 180 64 182 60 Z" fill="#1e293b"/>
<circle cx="158" cy="48" r="4.5" fill="#fef08a"/>
<circle cx="158" cy="48" r="2.5" fill="#1e293b"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'flamingo');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 279, 'peacock', 'peacock', 'クジャク', 'kujaku', '孔雀', 'animal', '#fff7ed', '#ffedd5', '<g stroke-linecap="round" stroke-linejoin="round">
<ellipse cx="200" cy="250" rx="72" ry="9" fill="#0f172a" opacity=".08"/>
<path d="M200 214 L52 152 Q40 132 62 122 Q50 100 74 96 Q70 72 96 74 Q102 50 126 60 Q140 38 162 52 Q180 32 200 50 Q220 32 238 52 Q260 38 274 60 Q298 50 304 74 Q330 72 326 96 Q350 100 338 122 Q360 132 348 152 Z" fill="#0d9488" stroke="#1e293b" stroke-width="4"/>
<path d="M200 214 L58 146 M200 214 L72 104 M200 214 L108 76 M200 214 L156 56 M200 214 L200 50 M200 214 L244 56 M200 214 L292 76 M200 214 L328 104 M200 214 L342 146" stroke="#115e59" stroke-width="2.5" fill="none"/>
<g stroke="#1e293b" stroke-width="2">
<g transform="translate(200,78)"><ellipse rx="12" ry="15" fill="#facc15"/><ellipse rx="8" ry="10.5" fill="#2563eb"/><ellipse rx="4" ry="6" fill="#1e3a8a"/></g>
<g transform="translate(148,86) rotate(-18)"><ellipse rx="11" ry="14" fill="#facc15"/><ellipse rx="7.5" ry="10" fill="#2563eb"/><ellipse rx="3.8" ry="5.5" fill="#1e3a8a"/></g>
<g transform="translate(252,86) rotate(18)"><ellipse rx="11" ry="14" fill="#facc15"/><ellipse rx="7.5" ry="10" fill="#2563eb"/><ellipse rx="3.8" ry="5.5" fill="#1e3a8a"/></g>
<g transform="translate(106,110) rotate(-32)"><ellipse rx="11" ry="14" fill="#facc15"/><ellipse rx="7.5" ry="10" fill="#2563eb"/><ellipse rx="3.8" ry="5.5" fill="#1e3a8a"/></g>
<g transform="translate(294,110) rotate(32)"><ellipse rx="11" ry="14" fill="#facc15"/><ellipse rx="7.5" ry="10" fill="#2563eb"/><ellipse rx="3.8" ry="5.5" fill="#1e3a8a"/></g>
<g transform="translate(80,144) rotate(-48)"><ellipse rx="10.5" ry="13.5" fill="#facc15"/><ellipse rx="7" ry="9.5" fill="#2563eb"/><ellipse rx="3.5" ry="5" fill="#1e3a8a"/></g>
<g transform="translate(320,144) rotate(48)"><ellipse rx="10.5" ry="13.5" fill="#facc15"/><ellipse rx="7" ry="9.5" fill="#2563eb"/><ellipse rx="3.5" ry="5" fill="#1e3a8a"/></g>
<g transform="translate(160,126) rotate(-10)"><ellipse rx="10" ry="13" fill="#facc15"/><ellipse rx="6.5" ry="9" fill="#2563eb"/><ellipse rx="3.2" ry="5" fill="#1e3a8a"/></g>
<g transform="translate(240,126) rotate(10)"><ellipse rx="10" ry="13" fill="#facc15"/><ellipse rx="6.5" ry="9" fill="#2563eb"/><ellipse rx="3.2" ry="5" fill="#1e3a8a"/></g>
</g>
<path d="M192 230 L190 246 L180 248 M190 246 L198 248 M208 230 L210 246 L202 248 M210 246 L220 248" stroke="#1e293b" stroke-width="5" fill="none"/>
<path d="M186 232 C182 196 186 160 190 130 L210 130 C214 160 218 196 214 232 Z" fill="#2563eb" stroke="#1e293b" stroke-width="3.5"/>
<path d="M190 92 L186 80 M200 90 L200 76 M210 92 L214 80" stroke="#1e293b" stroke-width="2.5" fill="none"/>
<circle cx="186" cy="79" r="3.5" fill="#2563eb" stroke="#1e293b" stroke-width="1.5"/>
<circle cx="200" cy="75" r="3.5" fill="#2563eb" stroke="#1e293b" stroke-width="1.5"/>
<circle cx="214" cy="79" r="3.5" fill="#2563eb" stroke="#1e293b" stroke-width="1.5"/>
<circle cx="200" cy="110" r="16" fill="#2563eb" stroke="#1e293b" stroke-width="3.5"/>
<polygon points="214,108 232,113 214,119" fill="#cbd5e1" stroke="#1e293b" stroke-width="2.5"/>
<circle cx="194" cy="106" r="3.2" fill="#1e293b"/>
<circle cx="206" cy="106" r="3.2" fill="#1e293b"/>
<circle cx="195" cy="105" r="1.1" fill="#ffffff"/>
<circle cx="207" cy="105" r="1.1" fill="#ffffff"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'peacock');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 280, 'swan', 'swan', '白鳥', 'hakuchou', '天鹅', 'animal', '#fff7ed', '#ffedd5', '<g stroke-linecap="round" stroke-linejoin="round">
<path d="M104 218 Q200 206 300 218 M124 228 Q200 220 280 228 M152 236 Q200 231 248 236" fill="none" stroke="#38bdf8" stroke-width="3.5" opacity=".75"/>
<path d="M144 184 C118 160 116 134 138 114 C158 96 160 82 146 72" fill="none" stroke="#1e293b" stroke-width="21"/>
<path d="M144 184 C118 160 116 134 138 114 C158 96 160 82 146 72" fill="none" stroke="#ffffff" stroke-width="15"/>
<path d="M122 176 C160 158 204 158 236 164 C252 140 282 134 300 148 C286 152 280 160 288 166 C300 176 296 192 280 202 C244 220 160 216 122 176 Z" fill="#f8fafc" stroke="#1e293b" stroke-width="4"/>
<path d="M176 172 C208 154 248 158 268 176 C244 194 200 196 176 172 Z" fill="#e2e8f0" stroke="#94a3b8" stroke-width="2.5"/>
<path d="M210 176 L196 188 M228 174 L216 190 M246 174 L236 188" stroke="#94a3b8" stroke-width="2.5" fill="none"/>
<ellipse cx="142" cy="72" rx="17" ry="13" fill="#ffffff" stroke="#1e293b" stroke-width="3.5"/>
<path d="M128 66 L102 72 C98 76 104 81 112 80 L130 77 Z" fill="#f97316" stroke="#1e293b" stroke-width="3"/>
<circle cx="129" cy="68" r="5" fill="#1e293b"/>
<path d="M102 72 L110 79" stroke="#1e293b" stroke-width="3" fill="none"/>
<circle cx="142" cy="68" r="3.8" fill="#1e293b"/>
<circle cx="143.2" cy="66.8" r="1.2" fill="#ffffff"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'swan');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 281, 'sparrow', 'sparrow', 'すずめ', 'suzume', '麻雀', 'animal', '#fff7ed', '#ffedd5', '<g stroke-linecap="round" stroke-linejoin="round">
<ellipse cx="200" cy="250" rx="82" ry="9" fill="#0f172a" opacity=".07"/>
<path d="M108 226 L292 226" stroke="#78350f" stroke-width="9" fill="none"/>
<path d="M256 225 Q276 206 292 208" stroke="#78350f" stroke-width="4.5" fill="none"/>
<ellipse cx="294" cy="204" rx="12" ry="6" transform="rotate(-30 294 204)" fill="#22c55e" stroke="#15803d" stroke-width="2.5"/>
<path d="M154 172 L108 204 L122 216 L168 186 Z" fill="#92400e" stroke="#1e293b" stroke-width="3.5"/>
<path d="M146 168 C136 124 168 92 212 94 C254 96 274 132 262 168 C250 202 168 206 146 168 Z" fill="#b45309" stroke="#1e293b" stroke-width="4"/>
<path d="M176 176 C206 194 246 184 260 162 C246 196 196 204 176 176 Z" fill="#fef3c7"/>
<ellipse cx="232" cy="150" rx="24" ry="22" fill="#fde68a" opacity=".75"/>
<path d="M158 138 C148 164 162 184 190 190 C210 178 220 158 218 140 Z" fill="#78350f" stroke="#1e293b" stroke-width="3.5"/>
<path d="M166 148 L206 156 M164 160 L200 168" stroke="#fef3c7" stroke-width="3.5" fill="none"/>
<circle cx="224" cy="102" r="32" fill="#b45309" stroke="#1e293b" stroke-width="4"/>
<path d="M193 98 C196 72 250 70 255 98 C236 90 212 90 193 98 Z" fill="#92400e"/>
<circle cx="228" cy="110" r="13" fill="#fef3c7"/>
<path d="M242 114 Q234 122 224 118" fill="#78350f"/>
<circle cx="236" cy="94" r="5.5" fill="#1e293b"/>
<circle cx="237.8" cy="92" r="1.8" fill="#ffffff"/>
<polygon points="252,102 276,110 252,118" fill="#475569" stroke="#1e293b" stroke-width="2.5"/>
<path d="M196 198 L196 226 M188 226 L204 226 M222 198 L222 226 M214 226 L230 226" stroke="#1e293b" stroke-width="5.5" fill="none"/>
<path d="M196 198 L196 226 M222 198 L222 226" stroke="#d97706" stroke-width="3" fill="none"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'sparrow');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 282, 'crow', 'crow', 'カラス', 'karasu', '乌鸦', 'animal', '#fff7ed', '#ffedd5', '<g stroke-linecap="round" stroke-linejoin="round">
<ellipse cx="200" cy="250" rx="86" ry="9" fill="#0f172a" opacity=".08"/>
<path d="M104 230 L296 230" stroke="#475569" stroke-width="9" fill="none"/>
<path d="M156 172 L102 218 L136 226 L176 188 Z" fill="#0f172a" stroke="#1e293b" stroke-width="3.5"/>
<path d="M126 212 L152 196 M140 218 L164 200" stroke="#334155" stroke-width="2.5" fill="none"/>
<path d="M148 168 C138 118 172 84 218 88 C258 92 276 128 264 166 C252 200 168 206 148 168 Z" fill="#1e293b" stroke="#0f172a" stroke-width="4"/>
<path d="M162 134 C150 166 168 190 200 194 L234 146 C210 132 184 128 162 134 Z" fill="#334155" stroke="#0f172a" stroke-width="3.5"/>
<path d="M172 150 L214 156 M170 164 L204 172 M178 178 L196 184" stroke="#475569" stroke-width="2.5" fill="none"/>
<circle cx="224" cy="90" r="32" fill="#1e293b" stroke="#0f172a" stroke-width="4"/>
<path d="M200 112 L206 122 L212 116 L218 126 L224 118" fill="#1e293b" stroke="#0f172a" stroke-width="2.5"/>
<path d="M248 84 L292 96 L250 108 Z" fill="#0f172a" stroke="#0f172a" stroke-width="3"/>
<path d="M250 90 L282 96" stroke="#475569" stroke-width="2" fill="none"/>
<circle cx="234" cy="86" r="6" fill="#475569"/>
<circle cx="234" cy="86" r="4" fill="#0f172a"/>
<circle cx="235.5" cy="84.5" r="1.6" fill="#ffffff"/>
<path d="M198 198 L198 230 M190 230 L206 230 M224 198 L224 230 M216 230 L232 230" stroke="#1e293b" stroke-width="5.5" fill="none"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'crow');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 283, 'hippo', 'hippo', 'カバ', 'kaba', '河马', 'animal', '#fff7ed', '#ffedd5', '<g stroke-linecap="round" stroke-linejoin="round">
<ellipse cx="200" cy="250" rx="98" ry="10" fill="#0f172a" opacity=".08"/>
<ellipse cx="146" cy="228" rx="26" ry="18" fill="#a78bfa" stroke="#1e293b" stroke-width="4"/>
<ellipse cx="254" cy="228" rx="26" ry="18" fill="#a78bfa" stroke="#1e293b" stroke-width="4"/>
<path d="M134 238 L136 244 M146 240 L146 246 M158 238 L156 244 M242 238 L244 244 M254 240 L254 246 M266 238 L264 244" stroke="#f5f3ff" stroke-width="4" fill="none"/>
<ellipse cx="200" cy="178" rx="82" ry="58" fill="#a78bfa" stroke="#1e293b" stroke-width="4"/>
<ellipse cx="200" cy="192" rx="54" ry="38" fill="#ddd6fe"/>
<circle cx="142" cy="76" r="14" fill="#a78bfa" stroke="#1e293b" stroke-width="3.5"/>
<circle cx="258" cy="76" r="14" fill="#a78bfa" stroke="#1e293b" stroke-width="3.5"/>
<circle cx="142" cy="76" r="7" fill="#f9a8d4"/>
<circle cx="258" cy="76" r="7" fill="#f9a8d4"/>
<path d="M126 114 C126 76 274 76 274 114 L268 150 C260 178 140 178 132 150 Z" fill="#a78bfa" stroke="#1e293b" stroke-width="4"/>
<circle cx="168" cy="94" r="6.5" fill="#1e293b"/>
<circle cx="232" cy="94" r="6.5" fill="#1e293b"/>
<circle cx="170" cy="91.5" r="2.2" fill="#ffffff"/>
<circle cx="234" cy="91.5" r="2.2" fill="#ffffff"/>
<path d="M132 122 C132 104 268 104 268 122 L264 144 C254 168 146 168 136 144 Z" fill="#c4b5fd" stroke="#1e293b" stroke-width="3.5"/>
<ellipse cx="168" cy="120" rx="8" ry="5" fill="#5b21b6"/>
<ellipse cx="232" cy="120" rx="8" ry="5" fill="#5b21b6"/>
<path d="M146 138 Q200 130 254 138 Q248 166 200 168 Q152 166 146 138 Z" fill="#7e22ce" stroke="#1e293b" stroke-width="3"/>
<path d="M172 158 Q200 150 228 158 Q218 166 200 166 Q182 166 172 158 Z" fill="#f472b6"/>
<rect x="158" y="146" width="12" height="16" rx="3" fill="#ffffff" stroke="#1e293b" stroke-width="2.5"/>
<rect x="230" y="146" width="12" height="16" rx="3" fill="#ffffff" stroke="#1e293b" stroke-width="2.5"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'hippo');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 284, 'rhino', 'rhino', 'サイ', 'sai', '犀牛', 'animal', '#fff7ed', '#ffedd5', '<g stroke-linecap="round" stroke-linejoin="round">
<ellipse cx="200" cy="250" rx="100" ry="10" fill="#0f172a" opacity=".08"/>
<path d="M296 154 C310 168 314 188 308 204" fill="none" stroke="#1e293b" stroke-width="7"/>
<path d="M296 154 C310 168 314 188 308 204" fill="none" stroke="#64748b" stroke-width="4"/>
<path d="M304 200 L314 210 L302 210 Z" fill="#334155"/>
<path d="M148 194 L146 236 L168 236 L170 194 Z M182 198 L182 238 L204 238 L204 198 Z M240 198 L242 236 L264 236 L262 194 Z M268 190 L272 234 L290 232 L286 188 Z" fill="#64748b" stroke="#1e293b" stroke-width="3.5"/>
<path d="M148 232 L150 240 M157 233 L157 241 M166 232 L164 240 M242 232 L244 240 M253 233 L253 241 M262 232 L260 240" stroke="#e2e8f0" stroke-width="3.5" fill="none"/>
<path d="M118 158 C124 116 166 96 220 98 C272 100 300 128 298 164 C296 196 268 208 208 208 C148 208 110 194 118 158 Z" fill="#94a3b8" stroke="#1e293b" stroke-width="4"/>
<path d="M136 124 C164 104 212 100 248 108" fill="none" stroke="#cbd5e1" stroke-width="6" opacity=".7"/>
<path d="M178 112 Q168 152 178 198 M258 114 Q268 154 258 200" fill="none" stroke="#475569" stroke-width="3.5"/>
<path d="M128 142 C110 128 92 138 86 158 L72 184 C68 198 82 206 100 200 L146 184 Z" fill="#94a3b8" stroke="#1e293b" stroke-width="4"/>
<path d="M96 164 C90 148 92 134 98 126 C106 138 112 150 114 158 Z" fill="#cbd5e1" stroke="#1e293b" stroke-width="3"/>
<path d="M74 182 C60 162 54 140 58 122 C72 134 86 152 94 170 Z" fill="#f1f5f9" stroke="#1e293b" stroke-width="3.5"/>
<path d="M122 132 L116 106 L140 122 Z" fill="#94a3b8" stroke="#1e293b" stroke-width="3.5"/>
<path d="M124 124 L121 114 L132 121 Z" fill="#f9a8d4"/>
<path d="M140 142 Q132 166 142 188" fill="none" stroke="#475569" stroke-width="3.5"/>
<path d="M106 150 L122 146" stroke="#334155" stroke-width="3" fill="none"/>
<circle cx="114" cy="158" r="5.5" fill="#1e293b"/>
<circle cx="115.8" cy="156" r="1.8" fill="#ffffff"/>
<circle cx="82" cy="190" r="2.2" fill="#334155"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'rhino');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 285, 'crocodile', 'crocodile', 'ワニ', 'wani', '鳄鱼', 'animal', '#fff7ed', '#ffedd5', '<g stroke-linecap="round" stroke-linejoin="round">
<ellipse cx="200" cy="250" rx="104" ry="10" fill="#0f172a" opacity=".08"/>
<path d="M146 202 L128 226 L118 230 M172 206 L162 232 L150 234 M240 204 L228 228 L216 230 M268 200 L262 228 L250 232" fill="none" stroke="#1e293b" stroke-width="12"/>
<path d="M146 202 L128 226 L118 230 M172 206 L162 232 L150 234 M240 204 L228 228 L216 230 M268 200 L262 228 L250 232" fill="none" stroke="#16a34a" stroke-width="7"/>
<path d="M118 230 L110 234 M120 232 L116 238 M152 234 L144 238 M216 230 L208 234 M250 232 L242 236" stroke="#f8fafc" stroke-width="3" fill="none"/>
<path d="M268 178 C306 174 332 188 346 208 C322 204 300 206 278 206 Z" fill="#16a34a" stroke="#1e293b" stroke-width="4"/>
<path d="M108 178 C140 148 210 144 268 162 L282 198 C220 214 150 212 108 196 Z" fill="#22c55e" stroke="#1e293b" stroke-width="4"/>
<path d="M108 188 Q195 204 278 190 L282 198 Q195 216 108 198 Z" fill="#fef08a"/>
<path d="M136 162 L142 150 L152 158 L162 148 L174 154 L186 145 L198 152 L212 145 L224 154 L238 150 L248 160" fill="#15803d" stroke="#1e293b" stroke-width="3"/>
<path d="M140 192 L142 204 M168 196 L170 208 M196 197 L198 209 M224 196 L226 206 M252 193 L254 202" stroke="#ca8a04" stroke-width="2.5" fill="none"/>
<path d="M48 196 L130 190 L126 202 C96 206 66 204 48 196 Z" fill="#86efac" stroke="#1e293b" stroke-width="3.5"/>
<path d="M44 182 C70 170 102 168 130 174 L132 188 L48 192 C40 190 40 186 44 182 Z" fill="#22c55e" stroke="#1e293b" stroke-width="3.5"/>
<polygon points="58,192 62,198 67,191 75,191 79,197 84,191 94,190 98,196 103,190 113,190 117,195 122,189" fill="#ffffff" stroke="#1e293b" stroke-width="1.2"/>
<circle cx="118" cy="168" r="10" fill="#22c55e" stroke="#1e293b" stroke-width="3"/>
<circle cx="118" cy="167" r="5.5" fill="#facc15"/>
<ellipse cx="118" cy="167" rx="1.8" ry="4.5" fill="#1e293b"/>
<circle cx="52" cy="181" r="2.2" fill="#14532d"/>
<path d="M140 176 Q180 168 220 174" fill="none" stroke="#86efac" stroke-width="4" opacity=".7"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'crocodile');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 286, 'lizard', 'lizard', 'トカゲ', 'tokage', '蜥蜴', 'animal', '#fff7ed', '#ffedd5', '<g stroke-linecap="round" stroke-linejoin="round">
<ellipse cx="200" cy="250" rx="96" ry="10" fill="#0f172a" opacity=".08"/>
<path d="M104 240 L130 214 L270 214 L296 240 Z" fill="#cbd5e1" stroke="#64748b" stroke-width="3.5"/>
<path d="M236 158 C290 150 322 174 312 200 C304 220 276 218 280 200 C282 190 294 194 292 202" fill="none" stroke="#1e293b" stroke-width="16"/>
<path d="M236 158 C290 150 322 174 312 200 C304 220 276 218 280 200 C282 190 294 194 292 202" fill="none" stroke="#22c55e" stroke-width="10"/>
<path d="M158 148 L130 132 L114 120 M130 132 L110 134 M124 128 L118 112" fill="none" stroke="#1e293b" stroke-width="11"/>
<path d="M158 148 L130 132 L114 120 M130 132 L110 134 M124 128 L118 112" fill="none" stroke="#4ade80" stroke-width="6"/>
<path d="M176 168 L158 196 L144 210 M158 196 L140 200 M162 192 L160 214" fill="none" stroke="#1e293b" stroke-width="11"/>
<path d="M176 168 L158 196 L144 210 M158 196 L140 200 M162 192 L160 214" fill="none" stroke="#4ade80" stroke-width="6"/>
<path d="M222 144 L246 120 L262 108 M246 120 L266 122 M250 116 L254 100" fill="none" stroke="#1e293b" stroke-width="11"/>
<path d="M222 144 L246 120 L262 108 M246 120 L266 122 M250 116 L254 100" fill="none" stroke="#4ade80" stroke-width="6"/>
<path d="M228 170 L254 192 L270 206 M254 192 L274 190 M258 196 L260 216" fill="none" stroke="#1e293b" stroke-width="11"/>
<path d="M228 170 L254 192 L270 206 M254 192 L274 190 M258 196 L260 216" fill="none" stroke="#4ade80" stroke-width="6"/>
<ellipse cx="194" cy="156" rx="48" ry="24" transform="rotate(-10 194 156)" fill="#22c55e" stroke="#1e293b" stroke-width="4"/>
<path d="M158 162 Q196 178 232 156" fill="none" stroke="#bbf7d0" stroke-width="6" opacity=".8"/>
<circle cx="182" cy="144" r="5" fill="#15803d"/>
<circle cx="204" cy="150" r="5" fill="#15803d"/>
<circle cx="220" cy="142" r="4.5" fill="#15803d"/>
<path d="M162 120 C146 102 112 108 104 128 C98 146 122 158 146 150 Z" fill="#4ade80" stroke="#1e293b" stroke-width="4"/>
<circle cx="122" cy="120" r="8.5" fill="#facc15" stroke="#1e293b" stroke-width="2.5"/>
<circle cx="122" cy="121" r="4" fill="#1e293b"/>
<circle cx="124" cy="118" r="1.5" fill="#ffffff"/>
<circle cx="146" cy="128" r="7.5" fill="#facc15" stroke="#1e293b" stroke-width="2.5"/>
<circle cx="146" cy="129" r="3.6" fill="#1e293b"/>
<circle cx="148" cy="126" r="1.4" fill="#ffffff"/>
<path d="M106 140 Q118 146 130 142" fill="none" stroke="#14532d" stroke-width="2.5"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'lizard');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 287, 'seahorse', 'seahorse', 'タツノオトシゴ', 'tatsunootoshigo', '海马', 'animal', '#fff7ed', '#ffedd5', '<g stroke-linecap="round" stroke-linejoin="round">
<ellipse cx="200" cy="248" rx="62" ry="8" fill="#0f172a" opacity=".05"/>
<circle cx="266" cy="76" r="6.5" fill="#e0f2fe" stroke="#38bdf8" stroke-width="2.5"/>
<circle cx="280" cy="56" r="4.5" fill="#e0f2fe" stroke="#38bdf8" stroke-width="2"/>
<circle cx="134" cy="140" r="5.5" fill="#e0f2fe" stroke="#38bdf8" stroke-width="2"/>
<path d="M204 190 C210 226 192 244 168 238 C146 232 146 206 164 202 C178 198 184 214 172 218" fill="none" stroke="#1e293b" stroke-width="18"/>
<path d="M204 190 C210 226 192 244 168 238 C146 232 146 206 164 202 C178 198 184 214 172 218" fill="none" stroke="#f59e0b" stroke-width="12"/>
<path d="M228 116 C254 108 266 126 254 146 C246 156 234 152 226 144 Z" fill="#fb923c" stroke="#1e293b" stroke-width="3"/>
<path d="M232 124 L254 122 M232 134 L254 138" stroke="#c2410c" stroke-width="2" fill="none"/>
<path d="M192 82 C170 106 168 148 184 182 C194 202 222 200 230 176 C240 144 230 104 214 82 Z" fill="#f59e0b" stroke="#1e293b" stroke-width="4"/>
<ellipse cx="198" cy="146" rx="18" ry="38" fill="#fbbf24" opacity=".7"/>
<path d="M178 112 L228 108 M176 130 L232 126 M178 148 L232 144 M182 166 L228 162 M188 184 L222 180" stroke="#d97706" stroke-width="3" fill="none"/>
<path d="M192 88 C176 82 174 60 186 48 C198 36 222 40 228 54 L232 70 L214 88 Z" fill="#f59e0b" stroke="#1e293b" stroke-width="4"/>
<polygon points="188,48 182,30 196,38 204,26 210,42" fill="#fbbf24" stroke="#1e293b" stroke-width="3"/>
<path d="M182 58 L136 64 C130 68 134 74 142 74 L184 74 Z" fill="#fbbf24" stroke="#1e293b" stroke-width="3.5"/>
<line x1="146" y1="64" x2="146" y2="74" stroke="#b45309" stroke-width="2.5"/>
<path d="M220 82 C232 80 238 90 230 98 L218 94 Z" fill="#fb923c" stroke="#1e293b" stroke-width="2.5"/>
<circle cx="204" cy="58" r="7.5" fill="#ffffff" stroke="#1e293b" stroke-width="2.5"/>
<circle cx="204" cy="59" r="4" fill="#1e293b"/>
<circle cx="206" cy="56.5" r="1.5" fill="#ffffff"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'seahorse');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 288, 'jellyfish', 'jellyfish', 'クラゲ', 'kurage', '水母', 'animal', '#fff7ed', '#ffedd5', '<g stroke-linecap="round" stroke-linejoin="round">
<path d="M130 132 C118 164 138 194 124 236 M150 134 C142 170 158 200 146 242 M250 134 C258 170 242 200 254 242 M270 132 C282 164 262 194 276 236" fill="none" stroke="#c084fc" stroke-width="4.5"/>
<path d="M176 134 C166 164 186 190 174 222 C170 232 176 240 182 236 M192 136 C186 170 202 196 194 230 M208 136 C214 170 198 196 206 230 M224 134 C234 164 214 190 226 222 C230 232 224 240 218 236" fill="none" stroke="#f0abfc" stroke-width="9"/>
<path d="M108 122 C108 56 292 56 292 122 C292 134 278 138 268 130 C258 140 242 140 232 130 C220 140 204 140 192 130 C180 140 164 140 152 130 C140 140 124 140 114 130 C108 134 108 128 108 122 Z" fill="#e879f9" opacity=".88" stroke="#a21caf" stroke-width="3.5"/>
<path d="M132 112 C140 78 174 68 200 68 C164 78 148 94 144 114 Z" fill="#fae8ff" opacity=".85"/>
<path d="M168 92 C168 80 186 80 186 92 M214 92 C214 80 232 80 232 92" fill="none" stroke="#f5d0fe" stroke-width="5" opacity=".8"/>
<circle cx="176" cy="104" r="5.5" fill="#1e293b"/>
<circle cx="224" cy="104" r="5.5" fill="#1e293b"/>
<circle cx="178" cy="102" r="1.8" fill="#ffffff"/>
<circle cx="226" cy="102" r="1.8" fill="#ffffff"/>
<path d="M192 114 Q200 121 208 114" fill="none" stroke="#1e293b" stroke-width="3"/>
<circle cx="160" cy="114" r="7" fill="#f472b6" opacity=".65"/>
<circle cx="240" cy="114" r="7" fill="#f472b6" opacity=".65"/>
<circle cx="316" cy="140" r="7" fill="#e0f2fe" stroke="#38bdf8" stroke-width="2.5"/>
<circle cx="330" cy="118" r="4.5" fill="#e0f2fe" stroke="#38bdf8" stroke-width="2"/>
<circle cx="82" cy="108" r="5.5" fill="#e0f2fe" stroke="#38bdf8" stroke-width="2"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'jellyfish');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 289, 'squid', 'squid', 'イカ', 'ika', '鱿鱼', 'animal', '#fff7ed', '#ffedd5', '<g stroke-linecap="round" stroke-linejoin="round">
<ellipse cx="200" cy="248" rx="76" ry="8" fill="#0f172a" opacity=".05"/>
<path d="M186 158 C176 192 162 218 148 234 M214 158 C224 192 238 218 252 234" fill="none" stroke="#1e293b" stroke-width="10"/>
<path d="M186 158 C176 192 162 218 148 234 M214 158 C224 192 238 218 252 234" fill="none" stroke="#fce7f3" stroke-width="6"/>
<ellipse cx="144" cy="238" rx="11" ry="6.5" transform="rotate(-35 144 238)" fill="#f9a8d4" stroke="#1e293b" stroke-width="3"/>
<ellipse cx="256" cy="238" rx="11" ry="6.5" transform="rotate(35 256 238)" fill="#f9a8d4" stroke="#1e293b" stroke-width="3"/>
<path d="M176 156 C168 178 158 194 148 204 M188 158 C184 182 178 200 172 212 M212 158 C216 182 222 200 228 212 M224 156 C232 178 242 194 252 204" fill="none" stroke="#1e293b" stroke-width="12"/>
<path d="M176 156 C168 178 158 194 148 204 M188 158 C184 182 178 200 172 212 M212 158 C216 182 222 200 228 212 M224 156 C232 178 242 194 252 204" fill="none" stroke="#f8fafc" stroke-width="7.5"/>
<path d="M170 74 L134 60 C136 84 148 102 166 110 Z" fill="#f9a8d4" stroke="#1e293b" stroke-width="3.5"/>
<path d="M230 74 L266 60 C264 84 252 102 234 110 Z" fill="#f9a8d4" stroke="#1e293b" stroke-width="3.5"/>
<path d="M200 30 C224 62 240 96 238 122 C236 140 164 140 162 122 C160 96 176 62 200 30 Z" fill="#f8fafc" stroke="#1e293b" stroke-width="4"/>
<path d="M200 36 C216 64 228 94 226 118 C222 128 212 132 200 132 Z" fill="#fce7f3" opacity=".8"/>
<path d="M164 124 C164 162 236 162 236 124 Z" fill="#fce7f3" stroke="#1e293b" stroke-width="3.5"/>
<circle cx="166" cy="140" r="13" fill="#ffffff" stroke="#1e293b" stroke-width="3"/>
<circle cx="234" cy="140" r="13" fill="#ffffff" stroke="#1e293b" stroke-width="3"/>
<circle cx="167" cy="142" r="6.5" fill="#1e293b"/>
<circle cx="233" cy="142" r="6.5" fill="#1e293b"/>
<circle cx="169.5" cy="139" r="2.2" fill="#ffffff"/>
<circle cx="235.5" cy="139" r="2.2" fill="#ffffff"/>
<path d="M192 154 Q200 159 208 154" fill="none" stroke="#1e293b" stroke-width="2.5"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'squid');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 290, 'seal', 'seal', 'アザラシ', 'azarashi', '海豹', 'animal', '#fff7ed', '#ffedd5', '<g stroke-linecap="round" stroke-linejoin="round">
<ellipse cx="200" cy="248" rx="100" ry="10" fill="#0f172a" opacity=".08"/>
<path d="M292 210 L326 196 L322 218 L334 230 L296 230 Z" fill="#64748b" stroke="#1e293b" stroke-width="3.5"/>
<path d="M118 108 C108 152 130 206 184 226 C226 240 276 238 308 228 L294 204 C254 204 230 184 206 148 C186 118 158 98 118 108 Z" fill="#94a3b8" stroke="#1e293b" stroke-width="4"/>
<path d="M132 138 C140 182 172 214 220 224 C184 224 146 202 132 138 Z" fill="#e2e8f0"/>
<path d="M174 204 C158 222 160 236 182 238 L210 236 Z" fill="#64748b" stroke="#1e293b" stroke-width="3.5"/>
<path d="M176 230 L174 237 M186 231 L186 238 M196 231 L198 237" stroke="#1e293b" stroke-width="2.5" fill="none"/>
<circle cx="138" cy="108" r="30" fill="#94a3b8" stroke="#1e293b" stroke-width="4"/>
<ellipse cx="122" cy="116" rx="16" ry="12" fill="#cbd5e1"/>
<circle cx="160" cy="108" r="2.5" fill="#334155"/>
<circle cx="132" cy="98" r="7" fill="#1e293b"/>
<circle cx="134.5" cy="95.5" r="2.4" fill="#ffffff"/>
<circle cx="112" cy="102" r="5.5" fill="#1e293b"/>
<path d="M112 114 L90 110 M114 120 L92 124 M134 114 L152 110 M134 120 L152 124" stroke="#1e293b" stroke-width="2" fill="none"/>
<path d="M118 122 Q124 126 130 122" fill="none" stroke="#1e293b" stroke-width="2.5"/>
<circle cx="126" cy="72" r="22" fill="#ef4444" stroke="#1e293b" stroke-width="3.5"/>
<path d="M112 62 A 17 17 0 0 1 128 56" fill="none" stroke="#fca5a5" stroke-width="4.5"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'seal');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 291, 'clownfish', 'clownfish', 'カクレクマノミ', 'kakurekumanomi', '小丑鱼', 'animal', '#fff7ed', '#ffedd5', '<g stroke-linecap="round" stroke-linejoin="round">
<ellipse cx="200" cy="248" rx="86" ry="8" fill="#0f172a" opacity=".05"/>
<circle cx="316" cy="102" r="7" fill="#e0f2fe" stroke="#38bdf8" stroke-width="2.5"/>
<circle cx="332" cy="80" r="4.5" fill="#e0f2fe" stroke="#38bdf8" stroke-width="2"/>
<circle cx="92" cy="106" r="5.5" fill="#e0f2fe" stroke="#38bdf8" stroke-width="2"/>
<path d="M140 116 C158 82 224 82 246 112 Z" fill="#f97316" stroke="#1e293b" stroke-width="4"/>
<path d="M156 100 Q198 86 232 100" fill="none" stroke="#1e293b" stroke-width="4"/>
<path d="M152 184 C174 214 226 212 242 184 Z" fill="#f97316" stroke="#1e293b" stroke-width="4"/>
<path d="M172 200 Q200 208 226 198" fill="none" stroke="#1e293b" stroke-width="4"/>
<path d="M122 148 C96 122 74 124 66 130 C76 148 76 162 66 182 C78 188 100 182 122 160 Z" fill="#f97316" stroke="#1e293b" stroke-width="4"/>
<path d="M76 130 Q86 152 76 180" fill="none" stroke="#ffffff" stroke-width="7"/>
<path d="M72 128 Q82 152 72 182" fill="none" stroke="#1e293b" stroke-width="2.5"/>
<path d="M112 150 C130 100 232 96 284 142 C292 148 292 154 284 160 C232 204 130 200 112 150 Z" fill="#f97316" stroke="#1e293b" stroke-width="4"/>
<path d="M128 120 Q120 150 130 180 L146 184 Q136 150 146 116 Z" fill="#ffffff" stroke="#1e293b" stroke-width="3"/>
<path d="M188 102 Q178 150 190 198 L216 196 Q204 150 214 100 Z" fill="#ffffff" stroke="#1e293b" stroke-width="3"/>
<path d="M246 108 Q238 150 248 190 L262 182 Q254 150 262 118 Z" fill="#ffffff" stroke="#1e293b" stroke-width="3"/>
<path d="M200 152 C218 146 228 164 212 178 C198 178 194 162 200 152 Z" fill="#fb923c" stroke="#1e293b" stroke-width="3"/>
<circle cx="268" cy="140" r="8.5" fill="#ffffff" stroke="#1e293b" stroke-width="2.5"/>
<circle cx="269" cy="141" r="4.5" fill="#1e293b"/>
<circle cx="271" cy="138.5" r="1.6" fill="#ffffff"/>
<path d="M284 150 Q290 153 284 156" fill="none" stroke="#1e293b" stroke-width="2.5"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'clownfish');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 292, 'grasshopper', 'grasshopper', 'バッタ', 'batta', '蚱蜢', 'animal', '#fff7ed', '#ffedd5', '<g stroke-linecap="round" stroke-linejoin="round">
<ellipse cx="200" cy="244" rx="96" ry="9" fill="#0f172a" opacity=".08"/>
<path d="M190 150 L250 106 L272 214" fill="none" stroke="#14532d" stroke-width="7"/>
<path d="M112 118 C88 92 66 82 44 84 M120 114 C102 86 84 72 64 68" fill="none" stroke="#1e293b" stroke-width="2.5"/>
<path d="M136 138 C180 122 236 132 272 162 C276 168 270 174 262 172 C218 158 172 156 138 152 Z" fill="#65a30d" stroke="#1e293b" stroke-width="3.5"/>
<path d="M150 132 C196 118 244 134 268 162 L176 148 Z" fill="#a3e635" stroke="#1e293b" stroke-width="3"/>
<path d="M178 134 L244 152" stroke="#65a30d" stroke-width="2" fill="none"/>
<path d="M148 122 L176 118 L180 146 L148 148 Z" fill="#22c55e" stroke="#1e293b" stroke-width="3.5"/>
<path d="M152 126 L174 123" stroke="#86efac" stroke-width="2.5" fill="none"/>
<path d="M150 124 C132 108 108 114 100 136 C96 150 112 160 132 156 L152 146 Z" fill="#22c55e" stroke="#1e293b" stroke-width="4"/>
<ellipse cx="122" cy="132" rx="8" ry="9.5" fill="#facc15" stroke="#1e293b" stroke-width="2.5"/>
<circle cx="121" cy="133" r="4" fill="#1e293b"/>
<circle cx="123" cy="129.5" r="1.5" fill="#ffffff"/>
<path d="M102 148 L114 150" stroke="#14532d" stroke-width="2.5" fill="none"/>
<path d="M152 152 L136 184 L122 208 M176 156 L184 190 L172 216" fill="none" stroke="#1e293b" stroke-width="7"/>
<path d="M152 152 L136 184 L122 208 M176 156 L184 190 L172 216" fill="none" stroke="#4ade80" stroke-width="4"/>
<path d="M192 146 L256 94 C266 90 274 100 268 108 L208 162 Z" fill="#22c55e" stroke="#1e293b" stroke-width="4"/>
<path d="M204 144 L256 104" stroke="#86efac" stroke-width="3.5" fill="none"/>
<path d="M264 104 L286 216" stroke="#1e293b" stroke-width="8" fill="none"/>
<path d="M264 104 L286 216" stroke="#84cc16" stroke-width="4.5" fill="none"/>
<path d="M286 216 L306 222 L300 226" fill="none" stroke="#1e293b" stroke-width="4"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'grasshopper');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 293, 'beetle', 'beetle', 'カブトムシ', 'kabutomushi', '甲虫', 'animal', '#fff7ed', '#ffedd5', '<g stroke-linecap="round" stroke-linejoin="round">
<ellipse cx="200" cy="250" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<path d="M152 136 L118 122 L100 132 M146 170 L108 168 L94 182 M150 202 L120 214 L112 234 M248 136 L282 122 L300 132 M254 170 L292 168 L306 182 M250 202 L280 214 L288 234" fill="none" stroke="#1e293b" stroke-width="8"/>
<path d="M152 136 L118 122 L100 132 M146 170 L108 168 L94 182 M150 202 L120 214 L112 234 M248 136 L282 122 L300 132 M254 170 L292 168 L306 182 M250 202 L280 214 L288 234" fill="none" stroke="#78350f" stroke-width="4.5"/>
<path d="M200 126 C158 122 140 156 144 194 C148 228 176 240 200 238 Z" fill="#78350f" stroke="#1e293b" stroke-width="4"/>
<path d="M200 126 C242 122 260 156 256 194 C252 228 224 240 200 238 Z" fill="#78350f" stroke="#1e293b" stroke-width="4"/>
<line x1="200" y1="128" x2="200" y2="238" stroke="#1e293b" stroke-width="3"/>
<path d="M164 148 C154 172 158 200 172 218 M236 148 C246 172 242 200 228 218" fill="none" stroke="#b45309" stroke-width="5" opacity=".75"/>
<path d="M152 122 C152 92 248 92 248 122 C248 138 152 138 152 122 Z" fill="#451a03" stroke="#1e293b" stroke-width="4"/>
<path d="M166 108 Q200 98 234 108" fill="none" stroke="#92400e" stroke-width="4" opacity=".7"/>
<path d="M192 100 L200 80 L208 100 Z" fill="#451a03" stroke="#1e293b" stroke-width="3"/>
<path d="M176 86 C164 76 154 74 148 78 M224 86 C236 76 246 74 252 78" fill="none" stroke="#1e293b" stroke-width="3"/>
<circle cx="147" cy="78" r="4" fill="#78350f" stroke="#1e293b" stroke-width="2"/>
<circle cx="253" cy="78" r="4" fill="#78350f" stroke="#1e293b" stroke-width="2"/>
<ellipse cx="200" cy="94" rx="28" ry="18" fill="#451a03" stroke="#1e293b" stroke-width="3.5"/>
<circle cx="174" cy="94" r="4.5" fill="#facc15" stroke="#1e293b" stroke-width="2"/>
<circle cx="226" cy="94" r="4.5" fill="#facc15" stroke="#1e293b" stroke-width="2"/>
<path d="M192 86 C190 64 182 48 168 32 L176 26 C186 34 194 44 200 54 C206 44 214 34 224 26 L232 32 C218 48 210 64 208 86 Z" fill="#78350f" stroke="#1e293b" stroke-width="3.5"/>
<path d="M198 74 C196 58 190 46 180 34" fill="none" stroke="#b45309" stroke-width="3" opacity=".8"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'beetle');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 294, 'caterpillar', 'caterpillar', 'いもむし', 'imomushi', '毛毛虫', 'animal', '#fff7ed', '#ffedd5', '<g stroke-linecap="round" stroke-linejoin="round">
<ellipse cx="200" cy="248" rx="96" ry="10" fill="#0f172a" opacity=".08"/>
<path d="M152 218 L150 232 M180 216 L180 232 M208 214 L208 232 M236 214 L238 230 M262 216 L266 230 M284 216 L290 226" stroke="#1e293b" stroke-width="9" fill="none"/>
<path d="M152 218 L150 232 M180 216 L180 232 M208 214 L208 232 M236 214 L238 230 M262 216 L266 230 M284 216 L290 226" stroke="#f97316" stroke-width="5" fill="none"/>
<circle cx="288" cy="202" r="18" fill="#22c55e" stroke="#1e293b" stroke-width="3.5"/>
<circle cx="262" cy="196" r="23" fill="#84cc16" stroke="#1e293b" stroke-width="3.5"/>
<circle cx="234" cy="190" r="25" fill="#22c55e" stroke="#1e293b" stroke-width="3.5"/>
<circle cx="206" cy="188" r="26" fill="#84cc16" stroke="#1e293b" stroke-width="3.5"/>
<circle cx="178" cy="192" r="26" fill="#22c55e" stroke="#1e293b" stroke-width="3.5"/>
<circle cx="150" cy="196" r="27" fill="#84cc16" stroke="#1e293b" stroke-width="3.5"/>
<g fill="#fef08a">
<circle cx="266" cy="190" r="4.5"/><circle cx="238" cy="184" r="4.5"/><circle cx="210" cy="182" r="4.5"/><circle cx="182" cy="186" r="4.5"/><circle cx="154" cy="190" r="4.5"/>
</g>
<path d="M104 146 C96 130 88 122 78 120 M126 144 C128 128 136 118 146 114" fill="none" stroke="#1e293b" stroke-width="3.5"/>
<circle cx="77" cy="119" r="5" fill="#facc15" stroke="#1e293b" stroke-width="2.5"/>
<circle cx="147" cy="113" r="5" fill="#facc15" stroke="#1e293b" stroke-width="2.5"/>
<circle cx="114" cy="176" r="35" fill="#4ade80" stroke="#1e293b" stroke-width="4"/>
<circle cx="102" cy="170" r="6.5" fill="#1e293b"/>
<circle cx="126" cy="168" r="6.5" fill="#1e293b"/>
<circle cx="104" cy="167.5" r="2.2" fill="#ffffff"/>
<circle cx="128" cy="165.5" r="2.2" fill="#ffffff"/>
<path d="M100 188 Q114 198 128 186" fill="none" stroke="#1e293b" stroke-width="3.5"/>
<circle cx="92" cy="184" r="6" fill="#fda4af" opacity=".8"/>
<circle cx="136" cy="180" r="6" fill="#fda4af" opacity=".8"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'caterpillar');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 295, 'scorpion', 'scorpion', 'サソリ', 'sasori', '蝎子', 'animal', '#fff7ed', '#ffedd5', '<g stroke-linecap="round" stroke-linejoin="round">
<ellipse cx="190" cy="248" rx="98" ry="10" fill="#0f172a" opacity=".08"/>
<path d="M172 168 L146 196 L136 228 M192 172 L174 200 L168 232 M214 174 L202 202 L200 234 M236 176 L232 202 L238 232" fill="none" stroke="#78350f" stroke-width="5"/>
<path d="M166 164 L136 188 L118 222 M186 168 L162 194 L150 228 M208 172 L192 198 L186 232 M230 174 L222 200 L224 232" fill="none" stroke="#1e293b" stroke-width="9"/>
<path d="M166 164 L136 188 L118 222 M186 168 L162 194 L150 228 M208 172 L192 198 L186 232 M230 174 L222 200 L224 232" fill="none" stroke="#d97706" stroke-width="5"/>
<path d="M250 172 C262 160 266 142 268 124" fill="none" stroke="#1e293b" stroke-width="22"/>
<path d="M250 172 C262 160 266 142 268 124" fill="none" stroke="#b45309" stroke-width="15"/>
<circle cx="268" cy="138" r="12" fill="#d97706" stroke="#1e293b" stroke-width="3.5"/>
<circle cx="282" cy="114" r="12" fill="#d97706" stroke="#1e293b" stroke-width="3.5"/>
<circle cx="286" cy="88" r="11.5" fill="#d97706" stroke="#1e293b" stroke-width="3.5"/>
<circle cx="276" cy="64" r="11" fill="#d97706" stroke="#1e293b" stroke-width="3.5"/>
<circle cx="256" cy="50" r="10.5" fill="#d97706" stroke="#1e293b" stroke-width="3.5"/>
<ellipse cx="232" cy="46" rx="15" ry="11" transform="rotate(-8 232 46)" fill="#d97706" stroke="#1e293b" stroke-width="3.5"/>
<path d="M220 48 C204 50 190 60 184 76 C196 70 208 64 222 56 Z" fill="#78350f" stroke="#1e293b" stroke-width="3"/>
<path d="M164 144 L126 124 L106 118" fill="none" stroke="#1e293b" stroke-width="14"/>
<path d="M164 144 L126 124 L106 118" fill="none" stroke="#b45309" stroke-width="8"/>
<path d="M100 128 C78 134 60 120 62 100 C64 84 80 78 92 86 L82 104 L102 100 C110 88 122 96 118 110 C116 120 108 126 100 128 Z" fill="#b45309" stroke="#1e293b" stroke-width="3.5"/>
<path d="M168 158 L132 150 L110 150" fill="none" stroke="#1e293b" stroke-width="15"/>
<path d="M168 158 L132 150 L110 150" fill="none" stroke="#d97706" stroke-width="9"/>
<path d="M108 164 C84 174 60 162 58 140 C56 122 74 112 88 120 L76 140 L100 138 C108 124 124 132 120 148 C118 158 114 162 108 164 Z" fill="#d97706" stroke="#1e293b" stroke-width="3.5"/>
<ellipse cx="248" cy="172" rx="16" ry="13" transform="rotate(18 248 172)" fill="#b45309" stroke="#1e293b" stroke-width="3"/>
<ellipse cx="226" cy="166" rx="17" ry="14" transform="rotate(12 226 166)" fill="#d97706" stroke="#1e293b" stroke-width="3"/>
<ellipse cx="202" cy="160" rx="18" ry="15" transform="rotate(6 202 160)" fill="#b45309" stroke="#1e293b" stroke-width="3"/>
<ellipse cx="174" cy="152" rx="26" ry="19" fill="#d97706" stroke="#1e293b" stroke-width="3.5"/>
<path d="M158 142 Q174 136 190 142" fill="none" stroke="#fbbf24" stroke-width="3.5" opacity=".7"/>
<circle cx="164" cy="138" r="3.5" fill="#1e293b"/>
<circle cx="178" cy="136" r="3.5" fill="#1e293b"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'scorpion');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 296, 'avocado', 'avocado', 'アボカド', 'abokado', '牛油果', 'food', '#fef2f2', '#fee2e2', '<g stroke-linecap="round" stroke-linejoin="round">
<ellipse cx="200" cy="250" rx="94" ry="10" fill="#0f172a" opacity=".08"/>
<path d="M146 64 L150 46" stroke="#78350f" stroke-width="7" fill="none"/>
<path d="M146 62 C132 62 126 82 116 102 C100 134 88 162 88 190 C88 224 116 238 146 238 C176 238 204 224 204 190 C204 162 192 134 176 102 C166 82 160 62 146 62 Z" fill="#166534" stroke="#14532d" stroke-width="3.5"/>
<path d="M114 130 C102 156 98 186 106 208" fill="none" stroke="#22c55e" stroke-width="5" opacity=".65"/>
<g fill="#14532d" opacity=".55">
<circle cx="138" cy="102" r="2"/><circle cx="154" cy="126" r="2"/><circle cx="128" cy="150" r="2"/><circle cx="168" cy="168" r="2"/><circle cx="120" cy="192" r="2"/><circle cx="146" cy="212" r="2"/>
</g>
<g transform="rotate(10 246 166)">
<path d="M246 82 C232 82 226 102 216 122 C200 154 188 180 188 204 C188 232 216 242 246 242 C276 242 304 232 304 204 C304 180 292 154 276 122 C266 102 260 82 246 82 Z" fill="#15803d" stroke="#14532d" stroke-width="3.5"/>
<path d="M246 94 C235 94 230 110 222 127 C208 155 198 180 198 202 C198 226 222 233 246 233 C270 233 294 226 294 202 C294 180 284 155 270 127 C262 110 257 94 246 94 Z" fill="#d9f99d"/>
<ellipse cx="246" cy="192" rx="34" ry="36" fill="#bef264"/>
<circle cx="246" cy="192" r="25" fill="#a16207" stroke="#78350f" stroke-width="3"/>
<ellipse cx="238" cy="183" rx="8" ry="5" transform="rotate(-30 238 183)" fill="#d97706" opacity=".8"/>
</g>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'avocado');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 297, 'blueberry', 'blueberry', 'ブルーベリー', 'buruuberii', '蓝莓', 'food', '#fef2f2', '#fee2e2', '<g stroke-linecap="round" stroke-linejoin="round">
<ellipse cx="200" cy="250" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<path d="M208 96 C218 72 238 56 262 50" fill="none" stroke="#15803d" stroke-width="5"/>
<ellipse cx="268" cy="66" rx="28" ry="13" transform="rotate(-28 268 66)" fill="#22c55e" stroke="#15803d" stroke-width="3"/>
<ellipse cx="228" cy="62" rx="22" ry="11" transform="rotate(18 228 62)" fill="#4ade80" stroke="#15803d" stroke-width="3"/>
<circle cx="152" cy="142" r="48" fill="#3b82f6" stroke="#1e3a8a" stroke-width="3.5"/>
<ellipse cx="136" cy="124" rx="14" ry="8" transform="rotate(-35 136 124)" fill="#bfdbfe" opacity=".75"/>
<polygon points="158,110 165,124 181,124 169,135 174,151 158,142 142,151 147,135 135,124 151,124" fill="#1e3a8a"/>
<polygon points="158,120 162,128 170,129 164,135 166,143 158,139 150,143 152,135 146,129 154,128" fill="#64748b"/>
<circle cx="248" cy="164" r="50" fill="#4f46e5" stroke="#312e81" stroke-width="3.5"/>
<ellipse cx="232" cy="144" rx="14" ry="8" transform="rotate(-35 232 144)" fill="#c7d2fe" opacity=".75"/>
<polygon points="252,136 260,152 278,152 264,164 270,182 252,172 234,182 240,164 226,152 244,152" fill="#312e81"/>
<polygon points="252,147 256,155 265,156 259,163 261,172 252,167 243,172 245,163 239,156 248,155" fill="#818cf8"/>
<circle cx="178" cy="198" r="44" fill="#2563eb" stroke="#1e3a8a" stroke-width="3.5"/>
<ellipse cx="164" cy="182" rx="12" ry="7" transform="rotate(-35 164 182)" fill="#bfdbfe" opacity=".75"/>
<polygon points="182,164 189,178 205,178 193,189 198,205 182,196 166,205 171,189 159,178 175,178" fill="#1e3a8a"/>
<polygon points="182,174 186,182 194,183 188,189 190,197 182,193 174,197 176,189 170,183 178,182" fill="#60a5fa"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'blueberry');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 298, 'kiwi', 'kiwi', 'キウイ', 'kiui', '猕猴桃', 'food', '#fef2f2', '#fee2e2', '<g stroke-linecap="round" stroke-linejoin="round">
<ellipse cx="200" cy="250" rx="96" ry="10" fill="#0f172a" opacity=".08"/>
<g transform="rotate(-24 138 140)">
<ellipse cx="138" cy="140" rx="48" ry="64" fill="#a16207" stroke="#78350f" stroke-width="3.5"/>
<path d="M108 102 L102 96 M122 92 L118 84 M158 94 L162 86 M172 114 L178 110 M104 150 L96 152 M172 164 L180 166 M120 188 L116 196 M152 190 L154 198" stroke="#78350f" stroke-width="2.5" fill="none"/>
<path d="M116 108 C106 128 106 154 114 172" fill="none" stroke="#d97706" stroke-width="5" opacity=".7"/>
</g>
<ellipse cx="232" cy="164" rx="64" ry="76" fill="#92400e" stroke="#78350f" stroke-width="3.5"/>
<ellipse cx="232" cy="164" rx="55" ry="67" fill="#84cc16" stroke="#65a30d" stroke-width="2"/>
<path d="M232 142 L232 104 M232 186 L232 224 M214 148 L192 120 M250 148 L272 120 M210 164 L182 164 M254 164 L282 164 M214 180 L192 208 M250 180 L272 208" stroke="#a3e635" stroke-width="3" fill="none"/>
<ellipse cx="232" cy="164" rx="14" ry="24" fill="#f7fee7"/>
<g fill="#1e293b">
<ellipse cx="232" cy="130" rx="2.5" ry="4.5"/>
<ellipse cx="252" cy="138" rx="2.5" ry="4.5" transform="rotate(30 252 138)"/>
<ellipse cx="262" cy="164" rx="2.5" ry="4.5" transform="rotate(90 262 164)"/>
<ellipse cx="252" cy="190" rx="2.5" ry="4.5" transform="rotate(150 252 190)"/>
<ellipse cx="232" cy="198" rx="2.5" ry="4.5"/>
<ellipse cx="212" cy="190" rx="2.5" ry="4.5" transform="rotate(-150 212 190)"/>
<ellipse cx="202" cy="164" rx="2.5" ry="4.5" transform="rotate(90 202 164)"/>
<ellipse cx="212" cy="138" rx="2.5" ry="4.5" transform="rotate(-30 212 138)"/>
</g>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'kiwi');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 299, 'coconut', 'coconut', 'ココナッツ', 'kokonattsu', '椰子', 'food', '#fef2f2', '#fee2e2', '<g stroke-linecap="round" stroke-linejoin="round">
<ellipse cx="200" cy="250" rx="98" ry="10" fill="#0f172a" opacity=".08"/>
<ellipse cx="144" cy="152" rx="58" ry="70" fill="#92400e" stroke="#451a03" stroke-width="3.5"/>
<path d="M108 100 Q134 140 118 200 M134 86 Q152 140 140 218 M164 92 Q170 140 166 206 M184 116 Q184 150 178 186" fill="none" stroke="#451a03" stroke-width="2.5" opacity=".75"/>
<path d="M104 126 Q120 112 132 96" fill="none" stroke="#d97706" stroke-width="4" opacity=".6"/>
<circle cx="128" cy="102" r="5.5" fill="#1c0a00"/>
<circle cx="148" cy="98" r="5.5" fill="#1c0a00"/>
<circle cx="139" cy="116" r="5.5" fill="#1c0a00"/>
<g transform="rotate(8 248 184)">
<ellipse cx="248" cy="184" rx="64" ry="54" fill="#78350f" stroke="#451a03" stroke-width="3.5"/>
<ellipse cx="248" cy="182" rx="54" ry="44" fill="#ffffff" stroke="#e2e8f0" stroke-width="3"/>
<ellipse cx="248" cy="182" rx="37" ry="28" fill="#f1f5f9" stroke="#cbd5e1" stroke-width="2"/>
<path d="M204 164 Q220 144 244 140" fill="none" stroke="#ffffff" stroke-width="5"/>
</g>
<path d="M268 234 L298 214 L312 232 Q290 244 268 234 Z" fill="#ffffff" stroke="#94a3b8" stroke-width="3"/>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'coconut');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 300, 'fig', 'fig', 'いちじく', 'ichijiku', '无花果', 'food', '#fef2f2', '#fee2e2', '<g stroke-linecap="round" stroke-linejoin="round">
<ellipse cx="200" cy="250" rx="94" ry="10" fill="#0f172a" opacity=".08"/>
<path d="M138 70 L144 48" stroke="#78350f" stroke-width="6" fill="none"/>
<path d="M138 68 C130 90 108 110 96 138 C80 176 98 228 138 234 C178 228 196 176 180 138 C168 110 146 90 138 68 Z" fill="#7e22ce" stroke="#4c1d95" stroke-width="3.5"/>
<path d="M138 74 C124 112 122 180 138 228 M116 94 C100 130 100 186 118 222 M160 94 C176 130 176 186 158 222" fill="none" stroke="#a855f7" stroke-width="2.5" opacity=".65"/>
<path d="M106 130 C98 154 98 182 106 202" fill="none" stroke="#c084fc" stroke-width="5" opacity=".7"/>
<circle cx="138" cy="228" r="4" fill="#4c1d95"/>
<path d="M248 74 L254 52" stroke="#78350f" stroke-width="6" fill="none"/>
<path d="M248 72 C240 94 218 114 206 142 C190 180 208 232 248 238 C288 232 306 180 290 142 C278 114 256 94 248 72 Z" fill="#6b21a8" stroke="#4c1d95" stroke-width="3.5"/>
<path d="M248 84 C241 102 224 120 214 146 C201 180 216 222 248 227 C280 222 295 180 282 146 C272 120 255 102 248 84 Z" fill="#fce7f3"/>
<path d="M248 98 C242 114 230 128 222 150 C212 178 224 212 248 216 C272 212 284 178 274 150 C266 128 254 114 248 98 Z" fill="#f43f5e"/>
<path d="M248 118 L248 204 M232 140 L264 184 M264 140 L232 184" stroke="#fb7185" stroke-width="4" fill="none"/>
<g fill="#fff1f2">
<ellipse cx="248" cy="130" rx="2" ry="3.5"/><ellipse cx="236" cy="144" rx="2" ry="3.5" transform="rotate(-20 236 144)"/><ellipse cx="260" cy="144" rx="2" ry="3.5" transform="rotate(20 260 144)"/>
<ellipse cx="230" cy="162" rx="2" ry="3.5" transform="rotate(-30 230 162)"/><ellipse cx="266" cy="162" rx="2" ry="3.5" transform="rotate(30 266 162)"/>
<ellipse cx="238" cy="178" rx="2" ry="3.5" transform="rotate(-15 238 178)"/><ellipse cx="258" cy="178" rx="2" ry="3.5" transform="rotate(15 258 178)"/>
<ellipse cx="248" cy="194" rx="2" ry="3.5"/><ellipse cx="232" cy="198" rx="2" ry="3.5"/><ellipse cx="264" cy="198" rx="2" ry="3.5"/>
</g>
</g>' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'fig');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 301, 'plum', 'plum', 'すもも', 'sumomo', '李子', 'food', '#fef2f2', '#fee2e2', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <path d="M 164 102 C 166 84 176 68 190 56" fill="none" stroke="#78350f" stroke-width="6"/>
  <path d="M 176 82 C 186 60 214 54 232 62 C 220 82 196 90 176 82 Z" fill="#22c55e" stroke="#15803d" stroke-width="3"/>
  <ellipse cx="158" cy="168" rx="56" ry="64" transform="rotate(-8 158 168)" fill="#a21caf" stroke="#581c87" stroke-width="3.5"/>
  <path d="M 160 106 C 148 142 150 192 164 230" fill="none" stroke="#86198f" stroke-width="3"/>
  <path d="M 126 132 C 114 152 116 180 126 198" fill="none" stroke="#e879f9" stroke-width="8" opacity=".75"/>
  <g transform="rotate(12 266 182)">
    <ellipse cx="266" cy="182" rx="48" ry="56" fill="#86198f" stroke="#581c87" stroke-width="3.5"/>
    <ellipse cx="266" cy="182" rx="41" ry="49" fill="#fcd34d" stroke="#f59e0b" stroke-width="2.5"/>
    <ellipse cx="266" cy="186" rx="16" ry="23" fill="#b45309" stroke="#78350f" stroke-width="3"/>
    <path d="M 258 174 C 262 168 270 168 274 174" fill="none" stroke="#fde68a" stroke-width="3"/>
    <path d="M 242 156 C 236 170 238 192 244 204" fill="none" stroke="#fef08a" stroke-width="5" opacity=".8"/>
  </g>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'plum');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 302, 'grapefruit', 'grapefruit', 'グレープフルーツ', 'gureepufuruutsu', '西柚', 'food', '#fef2f2', '#fee2e2', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <path d="M 148 86 L 152 70" stroke="#78350f" stroke-width="5" fill="none"/>
  <path d="M 152 74 C 162 56 186 54 200 62 C 188 78 168 82 152 74 Z" fill="#22c55e" stroke="#15803d" stroke-width="3"/>
  <circle cx="154" cy="150" r="62" fill="#fbbf24" stroke="#b45309" stroke-width="3.5"/>
  <path d="M 120 132 C 128 110 146 98 166 94" fill="none" stroke="#fef08a" stroke-width="7" opacity=".8"/>
  <circle cx="246" cy="176" r="60" fill="#fbbf24" stroke="#b45309" stroke-width="3.5"/>
  <circle cx="246" cy="176" r="52" fill="#fff7ed" stroke="#fed7aa" stroke-width="2"/>
  <circle cx="246" cy="176" r="45" fill="#fb7185"/>
  <path d="M 246 176 L 246 131 M 246 176 L 285 153 M 246 176 L 285 199 M 246 176 L 246 221 M 246 176 L 207 199 M 246 176 L 207 153" stroke="#fff1f2" stroke-width="4"/>
  <circle cx="246" cy="176" r="5" fill="#fff1f2"/>
  <path d="M 222 150 L 232 160 M 268 158 L 276 148 M 262 198 L 272 206 M 220 190 L 212 200" stroke="#fda4af" stroke-width="3"/>
  <path d="M 132 220 A 54 54 0 0 1 214 232 L 174 176 Z" fill="#fb7185" stroke="#b45309" stroke-width="3.5"/>
  <path d="M 132 220 A 54 54 0 0 1 214 232" fill="none" stroke="#fff7ed" stroke-width="7"/>
  <path d="M 174 176 L 152 216 M 174 176 L 178 226 M 174 176 L 202 220" stroke="#fff1f2" stroke-width="3"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'grapefruit');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 303, 'garlic', 'garlic', 'にんにく', 'ninniku', '大蒜', 'food', '#fef2f2', '#fee2e2', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <path d="M 162 96 C 158 76 154 58 158 42 L 172 38 C 178 56 180 76 178 96 Z" fill="#e9d5ff" stroke="#7e22ce" stroke-width="3.5"/>
  <path d="M 166 90 L 164 48" stroke="#c084fc" stroke-width="3"/>
  <path d="M 170 92 C 150 112 108 132 104 176 C 100 214 130 232 170 232 C 210 232 240 214 236 176 C 232 132 190 112 170 92 Z" fill="#faf5ff" stroke="#7e22ce" stroke-width="3.5"/>
  <path d="M 170 98 C 156 136 156 192 166 228 M 170 98 C 184 136 184 192 174 228" fill="none" stroke="#d8b4fe" stroke-width="3.5"/>
  <path d="M 152 106 C 126 132 120 186 136 224 M 188 106 C 214 132 220 186 204 224" fill="none" stroke="#e9d5ff" stroke-width="3.5"/>
  <path d="M 170 100 C 164 140 164 190 170 228 M 170 100 C 176 140 176 190 170 228" fill="none" stroke="#c084fc" stroke-width="2.5" opacity=".7"/>
  <path d="M 156 231 L 152 240 M 164 232 L 162 242 M 172 232 L 173 242 M 180 231 L 184 240 M 148 229 L 143 236 M 188 229 L 193 236" stroke="#92400e" stroke-width="2.5"/>
  <path d="M 236 192 C 252 170 278 172 290 190 C 302 208 292 230 268 234 C 246 238 224 220 236 192 Z" fill="#f8fafc" stroke="#7e22ce" stroke-width="3.5"/>
  <path d="M 240 192 C 254 204 274 204 288 192" fill="none" stroke="#d8b4fe" stroke-width="3"/>
  <path d="M 254 228 C 266 210 292 212 302 228 C 310 240 296 244 276 244 C 258 244 246 240 254 228 Z" fill="#faf5ff" stroke="#7e22ce" stroke-width="3"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'garlic');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 304, 'ginger', 'ginger', 'しょうが', 'shouga', '生姜', 'food', '#fef2f2', '#fee2e2', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <path d="M 96 172 C 84 160 88 140 104 134 C 100 112 112 88 132 84 C 148 80 158 96 154 118 L 176 132 C 186 108 206 78 228 76 C 248 74 256 94 246 112 L 232 136 C 254 128 284 136 296 156 C 308 176 296 196 274 198 L 246 198 C 250 216 238 234 218 236 C 198 238 184 222 186 204 L 140 202 C 120 204 106 192 108 178 Z" fill="#fcd34d" stroke="#92400e" stroke-width="3.5"/>
  <path d="M 108 136 C 122 148 138 150 154 144 M 154 118 C 168 130 184 136 202 134 M 232 136 C 238 152 254 162 274 162 M 186 204 C 200 198 224 198 244 202 M 112 176 C 128 182 152 182 172 176" fill="none" stroke="#d97706" stroke-width="3"/>
  <ellipse cx="126" cy="108" rx="6" ry="4" transform="rotate(-25 126 108)" fill="#f59e0b" stroke="#b45309" stroke-width="2"/>
  <ellipse cx="226" cy="98" rx="6" ry="4" transform="rotate(20 226 98)" fill="#f59e0b" stroke="#b45309" stroke-width="2"/>
  <ellipse cx="268" cy="162" rx="6" ry="4" transform="rotate(15 268 162)" fill="#f59e0b" stroke="#b45309" stroke-width="2"/>
  <ellipse cx="160" cy="182" rx="5" ry="3.5" transform="rotate(-10 160 182)" fill="#f59e0b" stroke="#b45309" stroke-width="2"/>
  <ellipse cx="216" cy="218" rx="5" ry="3.5" fill="#f59e0b" stroke="#b45309" stroke-width="2"/>
  <path d="M 106 150 C 118 156 132 156 144 152 M 192 108 C 204 100 218 96 232 96" fill="none" stroke="#fef08a" stroke-width="5" opacity=".8"/>
  <ellipse cx="302" cy="216" rx="26" ry="22" transform="rotate(-15 302 216)" fill="#d97706" stroke="#92400e" stroke-width="3"/>
  <ellipse cx="302" cy="214" rx="21" ry="17" transform="rotate(-15 302 214)" fill="#fef08a" stroke="#f59e0b" stroke-width="2"/>
  <circle cx="302" cy="214" r="4" fill="#fde047"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'ginger');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 305, 'spinach', 'spinach', 'ほうれん草', 'hourensou', '菠菜', 'food', '#fef2f2', '#fee2e2', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <path d="M 194 196 C 156 180 118 142 114 92 C 112 66 134 52 154 64 C 178 78 192 124 198 176 Z" fill="#15803d" stroke="#14532d" stroke-width="3.5"/>
  <path d="M 206 196 C 244 180 282 142 286 92 C 288 66 266 52 246 64 C 222 78 208 124 202 176 Z" fill="#166534" stroke="#14532d" stroke-width="3.5"/>
  <path d="M 200 198 C 168 164 152 112 164 66 C 172 40 196 32 212 44 C 232 58 236 104 222 150 C 216 170 208 186 200 198 Z" fill="#16a34a" stroke="#14532d" stroke-width="3.5"/>
  <path d="M 190 200 C 164 198 136 180 126 152 C 118 130 132 116 150 122 C 170 128 186 158 194 188 Z" fill="#22c55e" stroke="#14532d" stroke-width="3"/>
  <path d="M 210 200 C 236 198 264 180 274 152 C 282 130 268 116 250 122 C 230 128 214 158 206 188 Z" fill="#15803d" stroke="#14532d" stroke-width="3"/>
  <path d="M 198 184 C 194 134 190 92 186 54 M 196 156 L 174 132 M 195 128 L 214 104 M 193 102 L 176 82 M 194 178 L 166 158" fill="none" stroke="#86efac" stroke-width="3"/>
  <path d="M 196 188 C 172 156 150 118 132 80 M 218 186 C 240 156 258 120 270 84" fill="none" stroke="#4ade80" stroke-width="2.5"/>
  <path d="M 198 192 L 188 232 M 204 192 L 212 232 M 192 190 L 178 228 M 208 190 L 222 228 M 200 194 L 200 234" stroke="#bbf7d0" stroke-width="6"/>
  <path d="M 198 192 L 188 232 M 204 192 L 212 232 M 192 190 L 178 228 M 208 190 L 222 228 M 200 194 L 200 234" stroke="#4ade80" stroke-width="2"/>
  <path d="M 176 210 Q 200 218 224 210 L 222 222 Q 200 230 178 222 Z" fill="#ef4444" stroke="#991b1b" stroke-width="2.5"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'spinach');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 306, 'lettuce', 'lettuce', 'レタス', 'retasu', '生菜', 'food', '#fef2f2', '#fee2e2', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <path d="M 200 76 C 184 60 160 66 156 82 C 138 70 118 82 122 100 C 100 100 90 122 104 138 C 88 152 96 176 114 180 C 110 202 132 218 152 210 L 248 210 C 268 218 290 202 286 180 C 304 176 312 152 296 138 C 310 122 300 100 278 100 C 282 82 262 70 244 82 C 240 66 216 60 200 76 Z" fill="#4ade80" stroke="#166534" stroke-width="3.5"/>
  <path d="M 200 92 C 186 80 168 88 166 102 C 150 96 136 108 142 122 C 124 128 122 148 136 156 C 128 172 142 190 160 186 C 168 202 232 202 240 186 C 258 190 272 172 264 156 C 278 148 276 128 258 122 C 264 108 250 96 234 102 C 232 88 214 80 200 92 Z" fill="#86efac" stroke="#16a34a" stroke-width="3"/>
  <path d="M 200 112 C 190 102 176 110 178 122 C 164 124 160 140 170 148 C 162 162 176 178 190 172 C 196 184 204 184 210 172 C 224 178 238 162 230 148 C 240 140 236 124 222 122 C 224 110 210 102 200 112 Z" fill="#dcfce7" stroke="#22c55e" stroke-width="3"/>
  <path d="M 200 122 L 200 176 M 200 142 L 184 132 M 200 156 L 184 150 M 200 142 L 216 132 M 200 156 L 216 150" stroke="#86efac" stroke-width="2.5" fill="none"/>
  <path d="M 152 126 Q 164 140 158 158 M 248 126 Q 236 140 242 158 M 136 164 Q 152 172 158 186 M 264 164 Q 248 172 242 186" fill="none" stroke="#22c55e" stroke-width="2.5"/>
  <path d="M 124 118 Q 136 122 140 136 M 276 118 Q 264 122 260 136" fill="none" stroke="#bbf7d0" stroke-width="3"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'lettuce');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 307, 'celery', 'celery', 'セロリ', 'serori', '芹菜', 'food', '#fef2f2', '#fee2e2', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <path d="M 152 100 C 136 88 130 68 140 56 C 150 44 164 54 166 68 C 172 52 190 52 194 66 C 198 80 184 94 170 104 Z" fill="#22c55e" stroke="#15803d" stroke-width="3"/>
  <path d="M 212 100 C 202 82 204 62 218 54 C 230 46 240 58 236 72 C 248 60 264 68 262 82 C 260 96 240 104 224 108 Z" fill="#16a34a" stroke="#14532d" stroke-width="3"/>
  <path d="M 184 96 C 176 78 182 58 196 52 C 208 46 216 58 210 72 C 222 64 234 74 228 86 C 222 98 204 102 192 104 Z" fill="#4ade80" stroke="#15803d" stroke-width="3"/>
  <path d="M 142 92 L 160 98 L 142 222 C 140 236 114 232 116 218 Z" fill="#86efac" stroke="#15803d" stroke-width="3.5"/>
  <path d="M 164 88 L 182 90 L 182 226 C 182 240 154 240 154 226 Z" fill="#bbf7d0" stroke="#15803d" stroke-width="3.5"/>
  <path d="M 190 88 L 208 86 L 226 220 C 228 234 202 240 198 226 Z" fill="#86efac" stroke="#15803d" stroke-width="3.5"/>
  <path d="M 212 94 L 228 100 L 254 214 C 258 228 234 236 228 222 Z" fill="#a7f3d0" stroke="#15803d" stroke-width="3.5"/>
  <path d="M 150 104 L 130 216 M 173 100 L 168 226 M 199 98 L 212 222 M 221 106 L 241 214" stroke="#4ade80" stroke-width="3"/>
  <path d="M 166 102 L 162 216 M 192 102 L 202 216" stroke="#f0fdf4" stroke-width="3"/>
  <g transform="rotate(-18 286 202)">
    <rect x="262" y="150" width="44" height="96" rx="10" fill="#bbf7d0" stroke="#15803d" stroke-width="3.5"/>
    <path d="M 272 160 L 272 236 M 296 160 L 296 236" stroke="#86efac" stroke-width="3"/>
    <path d="M 262 158 Q 284 138 306 158 Q 284 172 262 158 Z" fill="#f0fdf4" stroke="#15803d" stroke-width="3"/>
  </g>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'celery');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 308, 'radish', 'radish', '大根', 'daikon', '白萝卜', 'food', '#fef2f2', '#fee2e2', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <path d="M 132 102 C 108 92 90 68 94 44 C 112 42 128 52 136 68 C 134 50 148 34 164 36 C 172 54 164 76 148 94 Z" fill="#22c55e" stroke="#15803d" stroke-width="3.5"/>
  <path d="M 142 98 C 138 72 148 44 168 32 C 180 48 176 74 158 98 Z" fill="#16a34a" stroke="#14532d" stroke-width="3"/>
  <path d="M 136 102 L 106 58 M 146 96 L 164 48" stroke="#bbf7d0" stroke-width="2.5"/>
  <path d="M 118 96 C 108 108 110 126 122 140 C 162 184 222 220 282 232 C 292 234 298 226 292 216 C 260 162 204 112 154 94 C 140 88 126 88 118 96 Z" fill="#ffffff" stroke="#64748b" stroke-width="3.5"/>
  <path d="M 142 118 C 182 158 232 194 276 214" fill="none" stroke="#f1f5f9" stroke-width="9"/>
  <path d="M 142 134 L 158 128 M 168 158 L 184 150 M 196 180 L 212 172 M 226 200 L 240 192 M 254 216 L 266 208" stroke="#cbd5e1" stroke-width="3"/>
  <path d="M 124 108 C 140 116 156 116 170 108" fill="none" stroke="#22c55e" stroke-width="3"/>
  <circle cx="282" cy="186" r="38" fill="#e2e8f0" stroke="#64748b" stroke-width="3.5"/>
  <circle cx="282" cy="182" r="38" fill="#ffffff" stroke="#64748b" stroke-width="3.5"/>
  <circle cx="282" cy="182" r="29" fill="#f8fafc" stroke="#cbd5e1" stroke-width="2.5"/>
  <circle cx="282" cy="182" r="8" fill="none" stroke="#e2e8f0" stroke-width="2.5"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'radish');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 309, 'sweetpotato', 'sweetpotato', 'さつまいも', 'satsumaimo', '红薯', 'food', '#fef2f2', '#fee2e2', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <path d="M 92 178 C 82 158 102 138 134 130 C 176 120 222 102 254 76 C 268 64 282 70 280 86 C 274 128 224 180 164 202 C 128 215 100 202 92 178 Z" fill="#9333ea" stroke="#4c1d95" stroke-width="3.5"/>
  <path d="M 114 168 C 146 158 190 138 228 110" fill="none" stroke="#c084fc" stroke-width="7" opacity=".8"/>
  <path d="M 132 186 C 152 188 176 180 196 170 M 176 152 C 196 150 216 140 232 130 M 246 96 C 256 90 264 84 270 78" fill="none" stroke="#6b21a8" stroke-width="3"/>
  <g transform="rotate(14 238 184)">
    <path d="M 176 184 C 176 156 210 140 252 140 C 294 140 320 158 318 186 C 316 214 282 230 240 228 C 198 226 176 210 176 184 Z" fill="#7e22ce" stroke="#4c1d95" stroke-width="3.5"/>
    <path d="M 186 184 C 186 162 214 150 250 150 C 286 150 308 164 307 186 C 306 208 278 219 242 218 C 206 217 186 205 186 184 Z" fill="#fbbf24" stroke="#d97706" stroke-width="2.5"/>
    <path d="M 206 178 C 226 164 266 164 288 178" fill="none" stroke="#fef08a" stroke-width="6" opacity=".8"/>
    <path d="M 212 198 C 236 206 266 204 286 194" fill="none" stroke="#f59e0b" stroke-width="4"/>
  </g>
  <path d="M 250 120 C 242 108 258 98 250 84 M 278 116 C 270 104 286 94 278 80" fill="none" stroke="#94a3b8" stroke-width="3.5" opacity=".7"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'sweetpotato');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 310, 'tofu', 'tofu', '豆腐', 'toufu', '豆腐', 'food', '#fef2f2', '#fee2e2', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <ellipse cx="200" cy="204" rx="114" ry="34" fill="#bae6fd" stroke="#0369a1" stroke-width="3.5"/>
  <ellipse cx="200" cy="200" rx="96" ry="25" fill="#f0f9ff" stroke="#7dd3fc" stroke-width="2.5"/>
  <polygon points="112,146 208,112 286,144 190,182" fill="#ffffff" stroke="#64748b" stroke-width="3.5"/>
  <polygon points="112,146 190,182 190,226 112,190" fill="#f1f5f9" stroke="#64748b" stroke-width="3.5"/>
  <polygon points="190,182 286,144 286,188 190,226" fill="#e2e8f0" stroke="#64748b" stroke-width="3.5"/>
  <path d="M 128 144 L 206 118 L 266 142" fill="none" stroke="#f8fafc" stroke-width="4"/>
  <path d="M 126 160 L 176 184 M 204 186 L 270 158" stroke="#cbd5e1" stroke-width="2.5" opacity=".7"/>
  <polygon points="238,192 268,180 292,190 262,204" fill="#ffffff" stroke="#64748b" stroke-width="2.5"/>
  <polygon points="238,192 262,204 262,220 238,208" fill="#f1f5f9" stroke="#64748b" stroke-width="2.5"/>
  <polygon points="262,204 292,190 292,206 262,220" fill="#e2e8f0" stroke="#64748b" stroke-width="2.5"/>
  <circle cx="196" cy="134" r="6" fill="#22c55e" stroke="#15803d" stroke-width="2"/>
  <circle cx="212" cy="140" r="5" fill="#4ade80" stroke="#15803d" stroke-width="2"/>
  <circle cx="184" cy="142" r="4.5" fill="#86efac" stroke="#15803d" stroke-width="2"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'tofu');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 311, 'noodles', 'noodles', '麺', 'men', '面条', 'food', '#fef2f2', '#fee2e2', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <path d="M 210 122 L 322 46 M 220 130 L 332 58" stroke="#92400e" stroke-width="5"/>
  <path d="M 206 118 C 196 136 218 146 204 166 M 214 122 C 206 140 226 150 214 170 M 222 126 C 216 144 234 154 224 172" fill="none" stroke="#facc15" stroke-width="4.5"/>
  <path d="M 207 118 C 197 136 219 146 205 166 M 215 122 C 207 140 227 150 215 170 M 223 126 C 217 144 235 154 225 172" fill="none" stroke="#ca8a04" stroke-width="1.5"/>
  <rect x="116" y="108" width="30" height="34" rx="2" transform="rotate(10 131 125)" fill="#1e293b" stroke="#0f172a" stroke-width="2.5"/>
  <path d="M 88 152 L 312 152 C 308 208 264 236 200 236 C 136 236 92 208 88 152 Z" fill="#f97316" stroke="#9a3412" stroke-width="3.5"/>
  <path d="M 96 180 Q 200 196 304 180 L 300 194 Q 200 210 100 194 Z" fill="#ffedd5" opacity=".9"/>
  <path d="M 168 236 L 232 236 L 228 244 L 172 244 Z" fill="#9a3412"/>
  <ellipse cx="200" cy="152" rx="112" ry="18" fill="#b45309" stroke="#9a3412" stroke-width="3.5"/>
  <path d="M 108 152 C 128 130 162 134 178 142 C 198 124 238 128 250 140 C 272 132 290 140 292 152 C 272 168 128 168 108 152 Z" fill="#fbbf24" stroke="#b45309" stroke-width="3"/>
  <path d="M 124 150 Q 142 140 160 150 T 196 150 T 232 150 T 268 150 M 140 156 Q 158 148 176 156 T 212 156 T 248 156" fill="none" stroke="#fde047" stroke-width="4"/>
  <path d="M 148 136 L 160 128 M 232 134 L 244 128" stroke="#fef3c7" stroke-width="4"/>
  <g fill="#22c55e" stroke="#15803d" stroke-width="1.5">
    <circle cx="172" cy="142" r="4"/><circle cx="206" cy="138" r="4"/><circle cx="252" cy="148" r="4"/><circle cx="136" cy="152" r="3.5"/><circle cx="222" cy="154" r="3.5"/>
  </g>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'noodles');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 312, 'udon', 'udon', 'うどん', 'udon', '乌冬面', 'food', '#fef2f2', '#fee2e2', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <path d="M 204 116 L 316 44 M 214 124 L 326 56" stroke="#b45309" stroke-width="5"/>
  <path d="M 202 114 C 196 132 210 146 202 166 M 210 118 C 204 136 218 150 210 170 M 218 122 C 212 140 226 154 218 172" fill="none" stroke="#94a3b8" stroke-width="8"/>
  <path d="M 202 114 C 196 132 210 146 202 166 M 210 118 C 204 136 218 150 210 170 M 218 122 C 212 140 226 154 218 172" fill="none" stroke="#ffffff" stroke-width="5.5"/>
  <path d="M 88 150 L 312 150 C 308 208 264 236 200 236 C 136 236 92 208 88 150 Z" fill="#334155" stroke="#0f172a" stroke-width="3.5"/>
  <path d="M 98 178 Q 200 192 302 178" fill="none" stroke="#64748b" stroke-width="5"/>
  <path d="M 168 236 L 232 236 L 228 244 L 172 244 Z" fill="#0f172a"/>
  <ellipse cx="200" cy="150" rx="112" ry="18" fill="#d97706" stroke="#0f172a" stroke-width="3.5"/>
  <ellipse cx="200" cy="150" rx="102" ry="13" fill="#f59e0b"/>
  <path d="M 112 150 Q 136 138 160 150 T 208 150 T 256 150 T 288 150 M 130 155 Q 154 146 178 155 T 226 155 T 270 155" fill="none" stroke="#94a3b8" stroke-width="8"/>
  <path d="M 112 150 Q 136 138 160 150 T 208 150 T 256 150 T 288 150 M 130 155 Q 154 146 178 155 T 226 155 T 270 155" fill="none" stroke="#ffffff" stroke-width="5.5"/>
  <path d="M 232 132 A 22 22 0 0 1 274 146 L 232 146 Z" fill="#ffffff" stroke="#e11d48" stroke-width="3.5"/>
  <path d="M 240 134 A 14 14 0 0 1 266 143 L 240 143 Z" fill="#fda4af"/>
  <g fill="#22c55e" stroke="#15803d" stroke-width="1.5">
    <circle cx="152" cy="146" r="4.5"/><circle cx="172" cy="152" r="4"/><circle cx="192" cy="142" r="4"/><circle cx="128" cy="154" r="3.5"/>
  </g>
  <g fill="#fde047">
    <circle cx="204" cy="154" r="3"/><circle cx="214" cy="148" r="2.5"/><circle cx="220" cy="156" r="3"/>
  </g>
  <path d="M 156 106 C 148 94 164 84 156 70 M 190 104 C 182 92 198 82 190 68" fill="none" stroke="#94a3b8" stroke-width="3.5" opacity=".7"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'udon');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 313, 'soba', 'soba', 'そば', 'soba', '荞麦面', 'food', '#fef2f2', '#fee2e2', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <polygon points="66,168 226,134 296,196 136,234" fill="#78350f" stroke="#451a03" stroke-width="3.5"/>
  <polygon points="78,168 226,138 284,194 136,226" fill="#fcd34d" stroke="#b45309" stroke-width="2.5"/>
  <path d="M 98 164 L 156 218 M 122 158 L 180 212 M 146 152 L 204 206 M 170 148 L 228 200 M 194 142 L 252 194 M 218 138 L 276 190 M 92 176 L 238 146 M 106 188 L 254 158 M 120 200 L 268 170 M 134 214 L 280 184" stroke="#d97706" stroke-width="2"/>
  <g transform="rotate(-8 180 172)">
    <ellipse cx="180" cy="172" rx="66" ry="28" fill="#78716c" stroke="#44403c" stroke-width="3"/>
    <path d="M 124 164 Q 180 150 236 164 M 118 172 Q 180 158 242 172 M 122 180 Q 180 166 238 180 M 132 188 Q 180 176 228 188" fill="none" stroke="#a8a29e" stroke-width="3.5"/>
    <path d="M 130 168 Q 180 156 230 168 M 128 176 Q 180 164 232 176" fill="none" stroke="#57534e" stroke-width="2.5"/>
    <rect x="152" y="150" width="12" height="36" rx="1" fill="#1e293b" transform="rotate(-15 158 168)"/>
    <rect x="176" y="146" width="12" height="38" rx="1" fill="#0f172a" transform="rotate(-8 182 165)"/>
    <rect x="200" y="150" width="12" height="36" rx="1" fill="#1e293b" transform="rotate(5 206 168)"/>
  </g>
  <path d="M 256 178 L 328 178 L 324 212 C 322 224 262 224 260 212 Z" fill="#334155" stroke="#0f172a" stroke-width="3.5"/>
  <ellipse cx="292" cy="178" rx="36" ry="12" fill="#1e293b" stroke="#0f172a" stroke-width="3.5"/>
  <ellipse cx="292" cy="178" rx="28" ry="8" fill="#451a03"/>
  <path d="M 232 218 C 236 206 254 204 260 216 C 262 224 234 226 232 218 Z" fill="#84cc16" stroke="#4d7c0f" stroke-width="2.5"/>
  <g fill="#22c55e" stroke="#15803d" stroke-width="1.5">
    <circle cx="268" cy="232" r="4"/><circle cx="280" cy="236" r="3.5"/>
  </g>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'soba');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 314, 'onigiri', 'onigiri', 'おにぎり', 'onigiri', '饭团', 'food', '#fef2f2', '#fee2e2', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <g transform="rotate(12 254 156)">
    <path d="M 254 82 C 266 82 310 160 312 178 C 314 194 298 202 282 202 L 226 202 C 210 202 194 194 196 178 C 198 160 242 82 254 82 Z" fill="#f8fafc" stroke="#64748b" stroke-width="3.5"/>
    <path d="M 218 154 L 290 154 L 290 200 L 218 200 Z" fill="#1e293b" stroke="#0f172a" stroke-width="3"/>
    <path d="M 244 116 Q 250 112 256 116 M 258 134 Q 264 130 270 134" fill="none" stroke="#cbd5e1" stroke-width="2.5"/>
  </g>
  <path d="M 162 72 C 178 72 236 168 238 194 C 240 218 218 230 196 230 L 128 230 C 106 230 84 218 86 194 C 88 168 146 72 162 72 Z" fill="#ffffff" stroke="#64748b" stroke-width="3.5"/>
  <path d="M 98 166 L 226 166 L 226 226 C 216 230 206 230 196 230 L 128 230 C 118 230 108 230 98 226 Z" fill="#1e293b" stroke="#0f172a" stroke-width="3.5"/>
  <path d="M 112 184 L 112 216 M 212 184 L 212 216" stroke="#334155" stroke-width="3"/>
  <path d="M 152 108 Q 158 104 164 108 M 134 130 Q 140 126 146 130 M 170 134 Q 176 130 182 134 M 122 150 Q 128 146 134 150 M 184 152 Q 190 148 196 152 M 156 146 Q 162 142 168 146" fill="none" stroke="#cbd5e1" stroke-width="2.5"/>
  <circle cx="162" cy="122" r="12" fill="#ef4444" stroke="#991b1b" stroke-width="2.5"/>
  <ellipse cx="158" cy="118" rx="4" ry="2.5" transform="rotate(-30 158 118)" fill="#fca5a5"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'onigiri');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 315, 'bento', 'bento', '弁当', 'bentou', '便当', 'food', '#fef2f2', '#fee2e2', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <polygon points="74,112 246,76 330,132 158,172" fill="#991b1b" stroke="#450a0a" stroke-width="3.5"/>
  <polygon points="74,112 158,172 158,224 74,164" fill="#7f1d1d" stroke="#450a0a" stroke-width="3.5"/>
  <polygon points="158,172 330,132 330,184 158,224" fill="#b91c1c" stroke="#450a0a" stroke-width="3.5"/>
  <polygon points="86,112 148,98 194,122 132,138" fill="#ffffff" stroke="#e2e8f0" stroke-width="2"/>
  <polygon points="156,96 236,80 276,104 202,120" fill="#fef3c7" stroke="#e2e8f0" stroke-width="2"/>
  <polygon points="144,144 204,128 246,150 186,166" fill="#dcfce7" stroke="#e2e8f0" stroke-width="2"/>
  <polygon points="214,124 284,108 318,130 254,146" fill="#ffedd5" stroke="#e2e8f0" stroke-width="2"/>
  <circle cx="140" cy="116" r="10" fill="#ef4444" stroke="#991b1b" stroke-width="2"/>
  <path d="M 104 114 Q 110 110 116 114 M 158 106 Q 164 102 170 106 M 156 124 Q 162 120 168 124" stroke="#cbd5e1" stroke-width="2" fill="none"/>
  <g stroke="#b45309" stroke-width="2.5">
    <rect x="172" y="94" width="34" height="16" rx="4" transform="rotate(-14 189 102)" fill="#fbbf24"/>
    <rect x="206" y="86" width="34" height="16" rx="4" transform="rotate(-14 223 94)" fill="#fcd34d"/>
    <rect x="238" y="92" width="28" height="15" rx="4" transform="rotate(18 252 99)" fill="#fbbf24"/>
  </g>
  <circle cx="168" cy="146" r="11" fill="#16a34a" stroke="#14532d" stroke-width="2.5"/>
  <circle cx="190" cy="140" r="10" fill="#22c55e" stroke="#14532d" stroke-width="2.5"/>
  <ellipse cx="216" cy="150" rx="13" ry="7" transform="rotate(-15 216 150)" fill="#4ade80" stroke="#15803d" stroke-width="2.5"/>
  <circle cx="236" cy="138" r="7" fill="#15803d"/>
  <path d="M 262 122 L 286 116 L 298 128 L 274 134 Z" fill="#fb7185" stroke="#be123c" stroke-width="2.5"/>
  <path d="M 274 134 L 270 140 M 282 132 L 282 139 M 290 130 L 296 135" stroke="#be123c" stroke-width="2.5"/>
  <circle cx="296" cy="122" r="10" fill="#ef4444" stroke="#991b1b" stroke-width="2"/>
  <path d="M 292 113 L 296 116 L 300 112" stroke="#22c55e" stroke-width="2"/>
  <path d="M 108 204 L 284 164 M 112 210 L 288 170" stroke="#451a03" stroke-width="4"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'bento');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 316, 'tempura', 'tempura', '天ぷら', 'tenpura', '天妇罗', 'food', '#fef2f2', '#fee2e2', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <rect x="72" y="176" width="256" height="48" rx="10" fill="#e0f2fe" stroke="#0369a1" stroke-width="3.5"/>
  <rect x="82" y="184" width="236" height="30" rx="6" fill="#f0f9ff"/>
  <g transform="rotate(-14 170 150)">
    <path d="M 108 154 C 106 120 136 94 174 96 C 212 98 238 124 240 150 L 218 162 C 214 138 196 120 170 120 C 144 120 128 138 130 158 Z" fill="#fbbf24" stroke="#b45309" stroke-width="3.5"/>
    <circle cx="114" cy="136" r="9" fill="#f59e0b" stroke="#b45309" stroke-width="2.5"/>
    <circle cx="128" cy="116" r="9" fill="#fcd34d" stroke="#b45309" stroke-width="2.5"/>
    <circle cx="152" cy="104" r="10" fill="#f59e0b" stroke="#b45309" stroke-width="2.5"/>
    <circle cx="180" cy="104" r="10" fill="#fbbf24" stroke="#b45309" stroke-width="2.5"/>
    <circle cx="206" cy="114" r="9" fill="#f59e0b" stroke="#b45309" stroke-width="2.5"/>
    <circle cx="224" cy="132" r="9" fill="#fcd34d" stroke="#b45309" stroke-width="2.5"/>
    <path d="M 136 132 L 142 142 M 160 122 L 166 134 M 188 124 L 190 136 M 212 138 L 208 148" stroke="#d97706" stroke-width="3"/>
    <path d="M 226 146 L 252 132 L 248 152 L 260 164 L 234 164 Z" fill="#ea580c" stroke="#9a3412" stroke-width="3"/>
  </g>
  <g transform="translate(28 34) rotate(12 170 140)">
    <path d="M 108 154 C 106 120 136 94 174 96 C 212 98 238 124 240 150 L 218 162 C 214 138 196 120 170 120 C 144 120 128 138 130 158 Z" fill="#fcd34d" stroke="#b45309" stroke-width="3.5"/>
    <circle cx="114" cy="136" r="8" fill="#fbbf24" stroke="#b45309" stroke-width="2.5"/>
    <circle cx="130" cy="116" r="9" fill="#f59e0b" stroke="#b45309" stroke-width="2.5"/>
    <circle cx="154" cy="105" r="9" fill="#fbbf24" stroke="#b45309" stroke-width="2.5"/>
    <circle cx="182" cy="106" r="9" fill="#f59e0b" stroke="#b45309" stroke-width="2.5"/>
    <circle cx="208" cy="116" r="8" fill="#fbbf24" stroke="#b45309" stroke-width="2.5"/>
    <path d="M 226 146 L 252 132 L 248 152 L 260 164 L 234 164 Z" fill="#f97316" stroke="#9a3412" stroke-width="3"/>
  </g>
  <circle cx="282" cy="168" r="18" fill="#f8fafc" stroke="#94a3b8" stroke-width="2.5"/>
  <circle cx="276" cy="162" r="3" fill="#e2e8f0"/><circle cx="286" cy="170" r="3" fill="#e2e8f0"/><circle cx="280" cy="176" r="2.5" fill="#e2e8f0"/>
  <path d="M 278 152 C 282 144 290 142 296 144 C 294 152 286 156 278 152 Z" fill="#ef4444"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'tempura');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 317, 'takoyaki', 'takoyaki', 'たこ焼き', 'takoyaki', '章鱼小丸子', 'food', '#fef2f2', '#fee2e2', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <polygon points="80,136 300,122 326,210 62,226" fill="#f8fafc" stroke="#64748b" stroke-width="3.5"/>
  <polygon points="92,146 292,134 312,200 76,214" fill="#fef3c7" stroke="#cbd5e1" stroke-width="2"/>
  <path d="M 88 162 L 306 150 M 82 182 L 310 170 M 78 202 L 314 190" stroke="#f59e0b" stroke-width="3" stroke-dasharray="10,8" opacity=".6"/>
  <g stroke="#78350f" stroke-width="3.5">
    <circle cx="130" cy="162" r="27" fill="#d97706"/>
    <circle cx="196" cy="158" r="27" fill="#f59e0b"/>
    <circle cx="262" cy="154" r="27" fill="#d97706"/>
    <circle cx="136" cy="196" r="27" fill="#f59e0b"/>
    <circle cx="202" cy="192" r="27" fill="#d97706"/>
    <circle cx="268" cy="188" r="27" fill="#f59e0b"/>
  </g>
  <g fill="#fbbf24" opacity=".8">
    <ellipse cx="120" cy="150" rx="9" ry="5" transform="rotate(-25 120 150)"/>
    <ellipse cx="186" cy="146" rx="9" ry="5" transform="rotate(-25 186 146)"/>
    <ellipse cx="252" cy="142" rx="9" ry="5" transform="rotate(-25 252 142)"/>
    <ellipse cx="126" cy="184" rx="9" ry="5" transform="rotate(-25 126 184)"/>
    <ellipse cx="192" cy="180" rx="9" ry="5" transform="rotate(-25 192 180)"/>
    <ellipse cx="258" cy="176" rx="9" ry="5" transform="rotate(-25 258 176)"/>
  </g>
  <path d="M 110 158 Q 130 148 150 162 M 176 154 Q 196 144 216 158 M 242 150 Q 262 140 282 154 M 116 192 Q 136 182 156 196 M 182 188 Q 202 178 222 192 M 248 184 Q 268 174 288 188" fill="none" stroke="#451a03" stroke-width="4"/>
  <path d="M 114 166 Q 132 158 148 168 M 180 162 Q 198 154 214 164 M 246 158 Q 264 150 280 160 M 120 200 Q 138 192 154 202 M 186 196 Q 204 188 220 198 M 252 192 Q 270 184 286 194" fill="none" stroke="#fef3c7" stroke-width="3"/>
  <g fill="#15803d">
    <rect x="124" y="154" width="5" height="4" transform="rotate(20 126 156)"/>
    <rect x="190" y="150" width="5" height="4" transform="rotate(-15 192 152)"/>
    <rect x="262" y="146" width="5" height="4"/>
    <rect x="140" y="190" width="5" height="4"/>
    <rect x="204" y="184" width="5" height="4" transform="rotate(30 206 186)"/>
    <rect x="266" y="180" width="5" height="4"/>
  </g>
  <path d="M 116 138 q 12 -12 22 -2 q -12 4 -22 2 M 156 136 q 10 -14 22 -6 q -10 8 -22 6 M 188 134 q 14 -10 22 0 q -12 4 -22 0 M 226 130 q 10 -12 22 -4 q -10 8 -22 4 M 258 132 q 14 -8 20 2 q -12 2 -20 -2 M 146 174 q 12 -10 20 0 q -12 4 -20 0 M 214 170 q 12 -10 20 0 q -12 4 -20 0" fill="#fde68a" stroke="#d97706" stroke-width="1.5"/>
  <path d="M 272 152 L 316 96 M 280 156 L 324 100" stroke="#b45309" stroke-width="4"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'takoyaki');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 318, 'mochi', 'mochi', 'もち', 'mochi', '麻薯', 'food', '#fef2f2', '#fee2e2', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <ellipse cx="200" cy="202" rx="112" ry="32" fill="#e7c39b" stroke="#78350f" stroke-width="3.5"/>
  <ellipse cx="200" cy="198" rx="100" ry="25" fill="#f3d2a7" stroke="#d6a06c" stroke-width="2"/>
  <path d="M 118 184 C 118 152 140 132 168 132 C 196 132 218 152 218 184 C 218 200 198 206 168 206 C 138 206 118 200 118 184 Z" fill="#86efac" stroke="#15803d" stroke-width="3.5"/>
  <path d="M 134 160 C 142 146 158 140 174 142" fill="none" stroke="#dcfce7" stroke-width="6" opacity=".85"/>
  <path d="M 198 174 C 198 140 222 118 252 118 C 282 118 306 140 306 174 C 306 192 284 200 252 200 C 220 200 198 192 198 174 Z" fill="#f9a8d4" stroke="#be185d" stroke-width="3.5"/>
  <path d="M 216 148 C 226 132 244 126 262 128" fill="none" stroke="#fce7f3" stroke-width="6" opacity=".85"/>
  <path d="M 246 124 L 252 116 L 258 124 L 266 120 L 262 130 Z" fill="#ef4444" stroke="#991b1b" stroke-width="2"/>
  <path d="M 152 204 C 152 180 172 166 196 166 C 220 166 240 180 240 204 C 240 220 222 226 196 226 C 170 226 152 220 152 204 Z" fill="#ffffff" stroke="#64748b" stroke-width="3.5"/>
  <path d="M 170 202 C 170 186 182 178 196 178 C 210 178 222 186 222 202 C 222 214 210 218 196 218 C 182 218 170 214 170 202 Z" fill="#fff1f2" stroke="#fda4af" stroke-width="2"/>
  <path d="M 196 214 C 184 204 176 194 178 186 C 180 178 190 178 196 182 C 202 178 212 178 214 186 C 216 194 208 204 196 214 Z" fill="#ef4444" stroke="#991b1b" stroke-width="2.5"/>
  <path d="M 188 190 L 190 192 M 200 188 L 202 190 M 194 198 L 196 200 M 204 196 L 206 198" stroke="#fef08a" stroke-width="2"/>
  <g fill="#ffffff" opacity=".8">
    <circle cx="146" cy="176" r="2"/><circle cx="182" cy="168" r="2"/><circle cx="230" cy="158" r="2"/><circle cx="276" cy="152" r="2"/>
  </g>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'mochi');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 319, 'pancake', 'pancake', 'パンケーキ', 'pankeeki', '松饼', 'food', '#fef2f2', '#fee2e2', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <ellipse cx="200" cy="216" rx="112" ry="24" fill="#e0f2fe" stroke="#0369a1" stroke-width="3.5"/>
  <ellipse cx="200" cy="212" rx="96" ry="17" fill="#f0f9ff"/>
  <g stroke="#92400e" stroke-width="3.5">
    <path d="M 108 186 C 108 174 292 174 292 186 L 292 202 C 292 216 108 216 108 202 Z" fill="#f59e0b"/>
    <path d="M 110 160 C 110 148 290 148 290 160 L 290 176 C 290 190 110 190 110 176 Z" fill="#fbbf24"/>
    <path d="M 108 134 C 108 122 292 122 292 134 L 292 150 C 292 164 108 164 108 150 Z" fill="#f59e0b"/>
    <path d="M 106 108 C 106 94 294 94 294 108 L 294 124 C 294 138 106 138 106 124 Z" fill="#fbbf24"/>
  </g>
  <ellipse cx="200" cy="108" rx="94" ry="17" fill="#fcd34d" stroke="#92400e" stroke-width="3"/>
  <path d="M 112 108 C 140 124 260 124 288 108 C 288 120 280 126 276 136 C 272 146 262 144 260 134 L 256 120 C 240 126 226 126 224 140 C 222 156 210 156 208 140 L 204 126 C 186 128 172 126 170 136 C 168 148 156 148 154 134 L 150 122 C 136 120 122 116 112 108 Z" fill="#b45309" opacity=".9" stroke="#78350f" stroke-width="2.5"/>
  <path d="M 160 126 L 162 138 M 262 126 L 264 134" stroke="#f59e0b" stroke-width="2.5"/>
  <polygon points="176,90 214,84 234,94 196,102" fill="#fef08a" stroke="#ca8a04" stroke-width="3"/>
  <polygon points="176,90 196,102 196,112 176,100" fill="#fde047" stroke="#ca8a04" stroke-width="3"/>
  <polygon points="196,102 234,94 234,104 196,112" fill="#facc15" stroke="#ca8a04" stroke-width="3"/>
  <circle cx="152" cy="102" r="10" fill="#3b82f6" stroke="#1e40af" stroke-width="2.5"/>
  <circle cx="248" cy="104" r="9" fill="#ef4444" stroke="#991b1b" stroke-width="2.5"/>
  <path d="M 138 154 L 140 168 M 252 152 L 254 166 M 182 180 L 184 196" stroke="#b45309" stroke-width="6"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'pancake');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 320, 'waffle', 'waffle', 'ワッフル', 'waffuru', '华夫饼', 'food', '#fef2f2', '#fee2e2', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <ellipse cx="200" cy="202" rx="114" ry="34" fill="#f1f5f9" stroke="#64748b" stroke-width="3.5"/>
  <ellipse cx="200" cy="198" rx="98" ry="26" fill="#ffffff" stroke="#cbd5e1" stroke-width="2.5"/>
  <g transform="rotate(-8 200 156)">
    <rect x="112" y="104" width="176" height="104" rx="14" fill="#d97706" stroke="#78350f" stroke-width="3.5" transform="translate(0 10)"/>
    <rect x="112" y="100" width="176" height="104" rx="14" fill="#fbbf24" stroke="#78350f" stroke-width="3.5"/>
    <g fill="#b45309" stroke="#92400e" stroke-width="2.5">
      <rect x="126" y="114" width="30" height="22" rx="4"/>
      <rect x="166" y="114" width="30" height="22" rx="4"/>
      <rect x="206" y="114" width="30" height="22" rx="4"/>
      <rect x="246" y="114" width="30" height="22" rx="4"/>
      <rect x="126" y="146" width="30" height="22" rx="4"/>
      <rect x="166" y="146" width="30" height="22" rx="4"/>
      <rect x="206" y="146" width="30" height="22" rx="4"/>
      <rect x="246" y="146" width="30" height="22" rx="4"/>
      <rect x="126" y="176" width="30" height="16" rx="4"/>
      <rect x="166" y="176" width="30" height="16" rx="4"/>
      <rect x="206" y="176" width="30" height="16" rx="4"/>
      <rect x="246" y="176" width="30" height="16" rx="4"/>
    </g>
    <path d="M 120 108 L 276 108 M 118 196 L 278 196" stroke="#fde68a" stroke-width="3"/>
  </g>
  <path d="M 160 132 C 186 122 226 126 250 140 C 262 148 254 162 236 164 C 210 168 172 160 158 150 C 150 144 152 136 160 132 Z" fill="#b45309" opacity=".85"/>
  <polygon points="184,128 216,124 230,134 198,140" fill="#fef08a" stroke="#ca8a04" stroke-width="2.5"/>
  <polygon points="198,140 230,134 230,146 198,152" fill="#facc15" stroke="#ca8a04" stroke-width="2.5"/>
  <polygon points="184,128 198,140 198,152 184,140" fill="#fde047" stroke="#ca8a04" stroke-width="2.5"/>
  <path d="M 262 178 C 252 178 242 168 244 158 C 246 150 256 150 262 154 C 268 150 278 150 280 158 C 282 168 272 178 262 178 Z" fill="#ef4444" stroke="#991b1b" stroke-width="2.5" transform="rotate(25 262 164)"/>
  <path d="M 276 146 C 284 134 300 134 306 142 C 296 152 284 154 276 146 Z" fill="#22c55e" stroke="#15803d" stroke-width="2.5"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'waffle');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 321, 'croissant', 'croissant', 'クロワッサン', 'kurowassan', '牛角包', 'food', '#fef2f2', '#fee2e2', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <ellipse cx="200" cy="196" rx="110" ry="30" fill="#f8fafc" stroke="#94a3b8" stroke-width="3"/>
  <path d="M 74 176 C 66 162 76 146 94 142 C 112 106 152 84 200 84 C 248 84 288 106 306 142 C 324 146 334 162 326 176 C 318 190 296 188 280 174 C 260 190 232 198 200 198 C 168 198 140 190 120 174 C 104 188 82 190 74 176 Z" fill="#f59e0b" stroke="#78350f" stroke-width="3.5"/>
  <path d="M 158 96 C 172 88 228 88 242 96 C 254 118 254 160 240 186 C 220 194 180 194 160 186 C 146 160 146 118 158 96 Z" fill="#fbbf24" stroke="#92400e" stroke-width="3"/>
  <path d="M 158 98 C 140 108 122 128 114 152 C 110 166 114 174 122 176 M 242 98 C 260 108 278 128 286 152 C 290 166 286 174 278 176" fill="#fbbf24" stroke="#92400e" stroke-width="3"/>
  <path d="M 114 152 C 100 146 86 148 78 158 M 286 152 C 300 146 314 148 322 158" fill="none" stroke="#92400e" stroke-width="3"/>
  <path d="M 164 108 Q 200 100 236 108 M 158 132 Q 200 124 242 132 M 158 158 Q 200 150 242 158" fill="none" stroke="#d97706" stroke-width="4"/>
  <path d="M 174 104 Q 200 98 226 104 M 168 126 Q 200 120 232 126" fill="none" stroke="#fef08a" stroke-width="4" opacity=".85"/>
  <path d="M 126 128 Q 138 132 146 142 M 274 128 Q 262 132 254 142" fill="none" stroke="#d97706" stroke-width="3"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'croissant');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 322, 'bagel', 'bagel', 'ベーグル', 'beeguru', '贝果', 'food', '#fef2f2', '#fee2e2', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <ellipse cx="200" cy="204" rx="108" ry="28" fill="#f8fafc" stroke="#94a3b8" stroke-width="3"/>
  <path d="M 96 152 C 96 184 134 202 180 200 C 226 198 258 176 256 146 C 254 116 216 96 170 98 C 124 100 96 120 96 152 Z" fill="#b45309" stroke="#78350f" stroke-width="3.5"/>
  <path d="M 94 140 C 92 106 128 82 176 82 C 224 82 258 104 256 136 C 254 168 218 186 172 186 C 126 186 96 168 94 140 Z" fill="#d97706" stroke="#78350f" stroke-width="3.5"/>
  <ellipse cx="176" cy="132" rx="28" ry="16" fill="#78350f" stroke="#451a03" stroke-width="3"/>
  <path d="M 152 130 A 26 14 0 0 0 200 130" fill="#fef3c7"/>
  <path d="M 112 122 C 126 100 156 92 186 92" fill="none" stroke="#fbbf24" stroke-width="7" opacity=".85"/>
  <g fill="#fef3c7" stroke="#b45309" stroke-width="1">
    <ellipse cx="132" cy="108" rx="4" ry="2" transform="rotate(-25 132 108)"/>
    <ellipse cx="160" cy="98" rx="4" ry="2" transform="rotate(15 160 98)"/>
    <ellipse cx="206" cy="98" rx="4" ry="2" transform="rotate(-15 206 98)"/>
    <ellipse cx="234" cy="116" rx="4" ry="2" transform="rotate(25 234 116)"/>
    <ellipse cx="116" cy="142" rx="4" ry="2" transform="rotate(15 116 142)"/>
    <ellipse cx="224" cy="152" rx="4" ry="2" transform="rotate(-20 224 152)"/>
    <ellipse cx="142" cy="164" rx="4" ry="2" transform="rotate(20 142 164)"/>
    <ellipse cx="188" cy="168" rx="4" ry="2" transform="rotate(-10 188 168)"/>
  </g>
  <g transform="rotate(12 268 184)">
    <ellipse cx="268" cy="190" rx="50" ry="34" fill="#b45309" stroke="#78350f" stroke-width="3.5"/>
    <ellipse cx="268" cy="184" rx="50" ry="34" fill="#fef3c7" stroke="#92400e" stroke-width="3.5"/>
    <ellipse cx="268" cy="184" rx="44" ry="28" fill="#ffffff" stroke="#e2e8f0" stroke-width="2.5"/>
    <ellipse cx="268" cy="182" rx="12" ry="7" fill="#fef3c7" stroke="#92400e" stroke-width="2.5"/>
    <path d="M 236 174 Q 248 164 260 168 M 280 194 Q 294 192 300 182" fill="none" stroke="#e2e8f0" stroke-width="3"/>
  </g>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'bagel');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 323, 'macaron', 'macaron', 'マカロン', 'makaron', '马卡龙', 'food', '#fef2f2', '#fee2e2', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <ellipse cx="200" cy="206" rx="104" ry="28" fill="#f8fafc" stroke="#94a3b8" stroke-width="3"/>
  <g transform="rotate(-12 140 164)">
    <ellipse cx="140" cy="182" rx="46" ry="20" fill="#059669" stroke="#064e3b" stroke-width="3"/>
    <rect x="98" y="164" width="84" height="16" rx="7" fill="#ecfdf5" stroke="#065f46" stroke-width="2.5"/>
    <path d="M 100 166 L 100 178 M 108 165 L 108 179 M 118 165 L 118 179 M 128 165 L 128 179 M 138 165 L 138 179 M 148 165 L 148 179 M 158 165 L 158 179 M 168 165 L 168 179 M 178 166 L 178 178" stroke="#6ee7b7" stroke-width="3"/>
    <path d="M 94 164 C 94 138 186 138 186 164 C 186 170 94 170 94 164 Z" fill="#34d399" stroke="#065f46" stroke-width="3.5"/>
    <path d="M 110 152 Q 128 144 150 146" fill="none" stroke="#a7f3d0" stroke-width="5"/>
  </g>
  <g transform="rotate(10 264 160)">
    <ellipse cx="264" cy="178" rx="44" ry="19" fill="#7e22ce" stroke="#4c1d95" stroke-width="3"/>
    <rect x="224" y="160" width="80" height="15" rx="7" fill="#faf5ff" stroke="#6b21a8" stroke-width="2.5"/>
    <path d="M 226 162 L 226 173 M 234 161 L 234 174 M 244 161 L 244 174 M 254 161 L 254 174 M 264 161 L 264 174 M 274 161 L 274 174 M 284 161 L 284 174 M 294 162 L 294 173" stroke="#d8b4fe" stroke-width="3"/>
    <path d="M 220 160 C 220 136 308 136 308 160 C 308 166 220 166 220 160 Z" fill="#c084fc" stroke="#6b21a8" stroke-width="3.5"/>
    <path d="M 236 150 Q 252 142 274 144" fill="none" stroke="#e9d5ff" stroke-width="5"/>
  </g>
  <g transform="translate(0 -4)">
    <path d="M 156 176 C 156 138 244 138 244 176 C 244 182 156 182 156 176 Z" fill="#f472b6" stroke="#9d174d" stroke-width="3.5"/>
    <path d="M 172 160 Q 190 150 212 152" fill="none" stroke="#fbcfe8" stroke-width="6"/>
    <rect x="156" y="174" width="88" height="16" rx="6" fill="#ec4899" stroke="#9d174d" stroke-width="2.5"/>
    <path d="M 164 176 L 164 188 M 174 176 L 174 188 M 186 176 L 186 188 M 198 176 L 198 188 M 210 176 L 210 188 M 222 176 L 222 188 M 234 176 L 234 188" stroke="#f9a8d4" stroke-width="3"/>
    <rect x="160" y="189" width="80" height="16" rx="5" fill="#fdf2f8" stroke="#9d174d" stroke-width="2.5"/>
    <rect x="156" y="204" width="88" height="16" rx="6" fill="#ec4899" stroke="#9d174d" stroke-width="2.5"/>
    <path d="M 164 206 L 164 218 M 174 206 L 174 218 M 186 206 L 186 218 M 198 206 L 198 218 M 210 206 L 210 218 M 222 206 L 222 218 M 234 206 L 234 218" stroke="#f9a8d4" stroke-width="3"/>
    <path d="M 156 218 C 156 238 244 238 244 218 C 244 212 156 212 156 218 Z" fill="#db2777" stroke="#9d174d" stroke-width="3.5"/>
  </g>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'macaron');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 324, 'pudding', 'pudding', 'プリン', 'purin', '布丁', 'food', '#fef2f2', '#fee2e2', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <ellipse cx="200" cy="210" rx="110" ry="28" fill="#e0f2fe" stroke="#0284c7" stroke-width="3.5" opacity=".9"/>
  <ellipse cx="200" cy="206" rx="94" ry="21" fill="#f0f9ff" stroke="#7dd3fc" stroke-width="2.5"/>
  <ellipse cx="200" cy="204" rx="78" ry="16" fill="#b45309" opacity=".85"/>
  <path d="M 134 122 L 118 192 C 116 212 284 212 282 192 L 266 122 Z" fill="#fcd34d" stroke="#92400e" stroke-width="3.5"/>
  <path d="M 146 138 L 134 188" stroke="#fef08a" stroke-width="8" opacity=".85"/>
  <path d="M 254 138 L 264 188" stroke="#f59e0b" stroke-width="6" opacity=".6"/>
  <ellipse cx="200" cy="122" rx="66" ry="17" fill="#92400e" stroke="#451a03" stroke-width="3.5"/>
  <path d="M 136 124 C 140 140 152 144 156 134 C 160 124 168 132 172 144 C 176 156 188 154 190 140 C 192 130 204 132 208 142 C 212 152 224 150 226 136 C 228 126 238 132 244 140 C 252 148 262 140 264 124 C 240 136 160 136 136 124 Z" fill="#92400e" stroke="#451a03" stroke-width="2.5"/>
  <path d="M 162 116 Q 184 108 210 110" fill="none" stroke="#d97706" stroke-width="5"/>
  <path d="M 202 104 C 204 88 222 82 234 88 C 226 102 212 108 202 104 Z" fill="#22c55e" stroke="#15803d" stroke-width="2.5"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'pudding');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 325, 'hotpot', 'hotpot', '鍋', 'nabe', '火锅', 'food', '#fef2f2', '#fee2e2', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <path d="M 156 100 C 146 84 166 74 156 56 M 200 96 C 190 80 210 70 200 50 M 244 100 C 234 84 254 74 244 56" fill="none" stroke="#94a3b8" stroke-width="4" opacity=".7"/>
  <path d="M 78 160 C 82 142 96 142 100 156 M 322 160 C 318 142 304 142 300 156" fill="none" stroke="#0f172a" stroke-width="8"/>
  <path d="M 88 156 L 312 156 L 298 216 C 294 234 106 234 102 216 Z" fill="#334155" stroke="#0f172a" stroke-width="3.5"/>
  <path d="M 96 180 Q 200 194 304 180 L 300 194 Q 200 208 100 194 Z" fill="#475569"/>
  <path d="M 160 232 L 240 232 L 236 242 L 164 242 Z" fill="#0f172a"/>
  <ellipse cx="200" cy="156" rx="112" ry="24" fill="#f59e0b" stroke="#0f172a" stroke-width="3.5"/>
  <ellipse cx="200" cy="156" rx="102" ry="18" fill="#fb923c"/>
  <path d="M 104 152 C 110 132 136 130 146 146 C 152 158 134 168 114 164 Z" fill="#f0fdf4" stroke="#15803d" stroke-width="2.5"/>
  <path d="M 112 156 L 138 144 M 120 150 L 118 142 M 128 148 L 132 140" stroke="#4ade80" stroke-width="2.5"/>
  <path d="M 254 160 C 262 142 288 142 296 158 C 298 168 276 174 260 170 Z" fill="#dcfce7" stroke="#15803d" stroke-width="2.5"/>
  <g stroke="#9f1239" stroke-width="2.5">
    <ellipse cx="164" cy="148" rx="20" ry="11" transform="rotate(-15 164 148)" fill="#fda4af"/>
    <ellipse cx="164" cy="148" rx="11" ry="5" transform="rotate(-15 164 148)" fill="none" stroke="#fff1f2"/>
    <ellipse cx="224" cy="162" rx="20" ry="11" transform="rotate(12 224 162)" fill="#fb7185"/>
    <ellipse cx="224" cy="162" rx="11" ry="5" transform="rotate(12 224 162)" fill="none" stroke="#fff1f2"/>
  </g>
  <rect x="188" y="138" width="20" height="14" rx="2" transform="rotate(10 198 145)" fill="#ffffff" stroke="#94a3b8" stroke-width="2"/>
  <circle cx="248" cy="144" r="13" fill="#92400e" stroke="#451a03" stroke-width="2.5"/>
  <path d="M 242 140 L 254 148 M 254 140 L 242 148" stroke="#fef3c7" stroke-width="2.5"/>
  <ellipse cx="138" cy="164" rx="13" ry="8" fill="#f97316" stroke="#9a3412" stroke-width="2"/>
  <g fill="#22c55e" stroke="#14532d" stroke-width="1.5">
    <rect x="180" y="158" width="12" height="8" rx="2" transform="rotate(20 186 162)"/>
    <rect x="204" y="146" width="12" height="8" rx="2" transform="rotate(-15 210 150)"/>
    <rect x="146" y="136" width="11" height="8" rx="2"/>
  </g>
  <path d="M 290 138 L 336 88" stroke="#64748b" stroke-width="6"/>
  <ellipse cx="286" cy="144" rx="16" ry="10" transform="rotate(-20 286 144)" fill="#cbd5e1" stroke="#334155" stroke-width="2.5"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'hotpot');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 326, 'head', 'head', '頭', 'atama', '头', 'body', '#fff1f2', '#ffe4e6', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <circle cx="112" cy="152" r="18" fill="#fed7aa" stroke="#78350f" stroke-width="3.5"/>
  <circle cx="288" cy="152" r="18" fill="#fed7aa" stroke="#78350f" stroke-width="3.5"/>
  <path d="M 108 148 Q 116 148 114 158 M 292 148 Q 284 148 286 158" fill="none" stroke="#ea580c" stroke-width="2.5"/>
  <path d="M 200 56 C 142 56 116 96 118 148 C 120 202 154 236 200 236 C 246 236 280 202 282 148 C 284 96 258 56 200 56 Z" fill="#fed7aa" stroke="#78350f" stroke-width="3.5"/>
  <path d="M 118 132 C 112 76 148 48 200 48 C 252 48 288 76 282 132 C 272 108 262 98 248 92 C 236 108 214 112 196 108 C 178 104 166 96 158 90 C 144 98 128 112 118 132 Z" fill="#78350f" stroke="#451a03" stroke-width="3.5"/>
  <path d="M 144 134 Q 160 126 176 134 M 224 134 Q 240 126 256 134" fill="none" stroke="#78350f" stroke-width="4"/>
  <ellipse cx="162" cy="152" rx="8" ry="11" fill="#1e293b"/>
  <ellipse cx="238" cy="152" rx="8" ry="11" fill="#1e293b"/>
  <circle cx="159" cy="148" r="3" fill="#ffffff"/>
  <circle cx="235" cy="148" r="3" fill="#ffffff"/>
  <path d="M 200 158 Q 194 172 202 174" fill="none" stroke="#c2410c" stroke-width="3"/>
  <ellipse cx="140" cy="180" rx="14" ry="7" fill="#fb7185" opacity=".55"/>
  <ellipse cx="260" cy="180" rx="14" ry="7" fill="#fb7185" opacity=".55"/>
  <path d="M 178 194 Q 200 212 222 194" fill="none" stroke="#78350f" stroke-width="4"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'head');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 327, 'hair', 'hair', '髪', 'kami', '头发', 'body', '#fff1f2', '#ffe4e6', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <path d="M 200 48 C 140 48 108 88 110 146 C 112 186 98 214 88 236 C 110 242 132 234 144 224 C 158 240 242 240 256 224 C 268 234 290 242 312 236 C 302 214 288 186 290 146 C 292 88 260 48 200 48 Z" fill="#5c2e0e" stroke="#3b1d08" stroke-width="3.5"/>
  <path d="M 200 76 C 158 76 138 106 140 144 C 142 184 168 214 200 214 C 232 214 258 184 260 144 C 262 106 242 76 200 76 Z" fill="#ffedd5" stroke="#d6a06c" stroke-width="3"/>
  <path d="M 184 232 L 184 244 L 216 244 L 216 232" fill="#e7c39b" stroke="#92400e" stroke-width="3"/>
  <path d="M 138 138 C 126 82 156 52 200 52 C 244 52 274 82 262 138 C 254 114 248 102 238 92 C 234 106 224 114 212 114 C 214 102 210 94 204 88 C 196 104 180 114 164 112 C 168 102 168 96 166 90 C 154 102 146 118 138 138 Z" fill="#78350f" stroke="#451a03" stroke-width="3.5"/>
  <path d="M 138 128 C 130 162 132 196 122 222 C 134 224 146 214 150 198 C 154 176 150 150 152 134 Z" fill="#78350f" stroke="#451a03" stroke-width="3"/>
  <path d="M 262 128 C 270 162 268 196 278 222 C 266 224 254 214 250 198 C 246 176 250 150 248 134 Z" fill="#78350f" stroke="#451a03" stroke-width="3"/>
  <path d="M 150 82 Q 174 64 204 64 M 158 94 Q 178 78 202 76" fill="none" stroke="#b45309" stroke-width="6"/>
  <g transform="rotate(-20 302 196)">
    <rect x="284" y="162" width="34" height="20" rx="5" fill="#f472b6" stroke="#9d174d" stroke-width="3"/>
    <path d="M 288 182 L 288 212 M 295 182 L 295 214 M 302 182 L 302 214 M 309 182 L 309 212 M 315 182 L 315 208" stroke="#9d174d" stroke-width="3.5"/>
  </g>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'hair');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 328, 'eye', 'eye', '目', 'me', '眼睛', 'body', '#fff1f2', '#ffe4e6', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <path d="M 78 158 C 100 96 150 72 200 72 C 250 72 300 96 322 158 C 302 212 254 232 200 232 C 146 232 98 212 78 158 Z" fill="#fed7aa" opacity=".65"/>
  <path d="M 102 94 C 140 66 204 62 250 78 C 268 84 282 94 290 104 C 262 92 232 86 198 88 C 162 90 130 98 106 110 Z" fill="#78350f" stroke="#451a03" stroke-width="3"/>
  <path d="M 82 154 C 118 108 162 96 200 96 C 238 96 282 108 318 154 C 282 196 238 210 200 210 C 162 210 118 196 82 154 Z" fill="#ffffff" stroke="#78350f" stroke-width="4"/>
  <circle cx="200" cy="152" r="46" fill="#3b82f6" stroke="#1e3a8a" stroke-width="3.5"/>
  <circle cx="200" cy="152" r="32" fill="#1d4ed8"/>
  <circle cx="200" cy="152" r="19" fill="#0f172a"/>
  <path d="M 200 112 L 200 122 M 172 124 L 180 132 M 228 124 L 220 132 M 162 152 L 174 152 M 238 152 L 226 152 M 174 180 L 182 172 M 226 180 L 218 172 M 200 192 L 200 182" stroke="#60a5fa" stroke-width="3"/>
  <circle cx="186" cy="138" r="10" fill="#ffffff"/>
  <circle cx="216" cy="166" r="5" fill="#ffffff" opacity=".9"/>
  <path d="M 82 154 C 118 108 162 96 200 96 C 238 96 282 108 318 154" fill="none" stroke="#451a03" stroke-width="6"/>
  <path d="M 100 124 C 134 90 166 82 200 82 C 234 82 266 90 300 124" fill="none" stroke="#c2410c" stroke-width="3"/>
  <path d="M 88 160 C 122 198 162 210 200 210 C 238 210 278 198 312 160" fill="none" stroke="#ea580c" stroke-width="3"/>
  <path d="M 94 140 L 80 130 M 110 124 L 98 110 M 290 124 L 302 110 M 306 140 L 320 130" stroke="#451a03" stroke-width="4"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'eye');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 329, 'ear', 'ear', '耳', 'mimi', '耳朵', 'body', '#fff1f2', '#ffe4e6', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <path d="M 130 60 C 130 44 250 48 266 78 C 282 108 284 196 262 222 C 244 244 140 246 130 228 Z" fill="#ffedd5" opacity=".6"/>
  <path d="M 158 88 C 158 54 206 48 236 72 C 266 96 274 132 262 166 C 254 190 234 204 226 224 C 218 244 182 244 166 224 C 150 204 148 174 152 144 C 154 124 158 106 158 88 Z" fill="#fed7aa" stroke="#78350f" stroke-width="4"/>
  <path d="M 174 92 C 176 72 204 68 224 84 C 246 102 252 128 244 152 C 238 170 220 180 214 198 C 210 210 194 214 184 204 C 174 194 174 174 178 156 C 182 136 186 118 184 104 C 182 96 178 92 174 92 Z" fill="#fdba74" stroke="#ea580c" stroke-width="3"/>
  <path d="M 194 104 C 196 92 212 90 222 102 C 232 114 232 130 224 140 C 214 152 200 148 196 136" fill="none" stroke="#c2410c" stroke-width="4"/>
  <path d="M 186 168 C 196 160 210 164 212 176 C 214 188 202 198 190 194 C 180 190 178 176 186 168 Z" fill="#ea580c" opacity=".55"/>
  <path d="M 158 148 C 168 142 176 150 172 162" fill="none" stroke="#c2410c" stroke-width="3.5"/>
  <path d="M 168 78 C 180 66 200 64 216 70" fill="none" stroke="#ffedd5" stroke-width="5"/>
  <path d="M 296 128 Q 312 150 296 172 M 316 112 Q 340 150 316 188" fill="none" stroke="#3b82f6" stroke-width="5"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'ear');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 330, 'nose', 'nose', '鼻', 'hana', '鼻子', 'body', '#fff1f2', '#ffe4e6', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <path d="M 96 60 C 96 44 304 44 304 60 L 304 236 C 304 252 96 252 96 236 Z" fill="#ffedd5" opacity=".55"/>
  <path d="M 184 62 C 184 96 172 122 152 146 C 134 168 140 192 164 198 C 176 201 188 198 200 198 C 212 198 224 201 236 198 C 260 192 266 168 248 146 C 228 122 216 96 216 62" fill="#fed7aa" stroke="#78350f" stroke-width="4"/>
  <ellipse cx="200" cy="166" rx="24" ry="16" fill="#fdba74" opacity=".8"/>
  <ellipse cx="194" cy="146" rx="14" ry="8" transform="rotate(-15 194 146)" fill="#ffedd5"/>
  <path d="M 158 180 C 162 170 178 170 184 180 C 178 186 164 186 158 180 Z" fill="#7c2d12"/>
  <path d="M 216 180 C 222 170 238 170 242 180 C 236 186 222 186 216 180 Z" fill="#7c2d12"/>
  <path d="M 172 200 Q 200 210 228 200" fill="none" stroke="#c2410c" stroke-width="3"/>
  <path d="M 192 218 L 192 236 M 208 218 L 208 236" stroke="#fdba74" stroke-width="3"/>
  <path d="M 156 156 C 150 168 152 180 160 186 M 244 156 C 250 168 248 180 240 186" fill="none" stroke="#ea580c" stroke-width="3"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'nose');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 331, 'mouth', 'mouth', '口', 'kuchi', '嘴', 'body', '#fff1f2', '#ffe4e6', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <path d="M 88 80 C 88 62 312 62 312 80 L 312 222 C 312 240 88 240 88 222 Z" fill="#fed7aa" opacity=".6"/>
  <path d="M 92 150 C 124 118 162 114 186 126 C 194 130 206 130 214 126 C 238 114 276 118 308 150 C 290 198 250 222 200 222 C 150 222 110 198 92 150 Z" fill="#f472b6" stroke="#9d174d" stroke-width="4"/>
  <path d="M 92 150 C 126 140 162 140 186 142 C 194 143 206 143 214 142 C 238 140 274 140 308 150" fill="none" stroke="#be185d" stroke-width="3"/>
  <path d="M 108 154 C 138 146 172 146 200 146 C 228 146 262 146 292 154 C 276 188 242 204 200 204 C 158 204 124 188 108 154 Z" fill="#7f1d1d" stroke="#831843" stroke-width="3"/>
  <path d="M 116 156 C 144 150 172 150 200 150 C 228 150 256 150 284 156 C 278 168 268 174 252 174 L 148 174 C 132 174 122 168 116 156 Z" fill="#ffffff" stroke="#cbd5e1" stroke-width="2.5"/>
  <path d="M 168 151 L 168 173 M 200 150 L 200 174 M 232 151 L 232 173" stroke="#e2e8f0" stroke-width="2"/>
  <path d="M 148 198 C 154 178 178 172 200 180 C 222 172 246 178 252 198 C 236 204 218 206 200 206 C 182 206 164 204 148 198 Z" fill="#fb7185" stroke="#be123c" stroke-width="2.5"/>
  <path d="M 200 180 L 200 192" stroke="#e11d48" stroke-width="2.5"/>
  <path d="M 152 212 Q 200 224 248 212" fill="none" stroke="#fbcfe8" stroke-width="4"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'mouth');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 332, 'tooth', 'tooth', '歯', 'ha', '牙齿', 'body', '#fff1f2', '#ffe4e6', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <path d="M 142 92 C 122 106 118 136 128 162 C 134 178 136 204 144 222 C 150 236 164 234 168 220 C 174 200 176 184 190 184 C 204 184 206 200 212 220 C 216 234 230 236 236 222 C 244 204 246 178 252 162 C 262 136 258 106 238 92 C 222 80 208 90 190 90 C 172 90 158 80 142 92 Z" fill="#ffffff" stroke="#334155" stroke-width="4"/>
  <path d="M 232 102 C 248 116 248 140 240 160 C 234 176 232 196 228 214" fill="none" stroke="#e2e8f0" stroke-width="8"/>
  <path d="M 140 112 C 134 128 136 144 142 158" fill="none" stroke="#f8fafc" stroke-width="6"/>
  <path d="M 128 146 Q 190 160 252 146" fill="none" stroke="#cbd5e1" stroke-width="3" stroke-dasharray="6,5"/>
  <path d="M 268 68 L 274 86 L 292 92 L 274 98 L 268 116 L 262 98 L 244 92 L 262 86 Z" fill="#38bdf8" stroke="#0284c7" stroke-width="2.5"/>
  <path d="M 110 84 L 114 96 L 126 100 L 114 104 L 110 116 L 106 104 L 94 100 L 106 96 Z" fill="#facc15" stroke="#ca8a04" stroke-width="2"/>
  <g transform="rotate(28 288 184)">
    <rect x="282" y="146" width="12" height="92" rx="6" fill="#3b82f6" stroke="#1e40af" stroke-width="3"/>
    <rect x="272" y="114" width="32" height="42" rx="6" fill="#60a5fa" stroke="#1e40af" stroke-width="3"/>
    <path d="M 276 118 L 276 148 M 283 118 L 283 150 M 290 118 L 290 150 M 297 118 L 297 148" stroke="#ffffff" stroke-width="4"/>
  </g>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'tooth');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 333, 'hand', 'hand', '手', 'te', '手', 'body', '#fff1f2', '#ffe4e6', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <path d="M 162 206 L 158 244 L 234 244 L 230 206 Z" fill="#fed7aa" stroke="#78350f" stroke-width="3.5"/>
  <rect x="152" y="234" width="88" height="14" rx="6" fill="#3b82f6" stroke="#1e40af" stroke-width="3"/>
  <path d="M 160 210 C 140 198 128 176 122 158 C 118 144 130 136 142 146 L 158 162 L 134 108 C 128 94 142 86 152 98 L 172 136 L 160 80 C 157 64 174 60 180 74 L 190 128 L 194 68 C 195 52 212 52 214 68 L 216 128 L 232 82 C 236 66 252 70 250 86 L 238 148 C 238 172 236 194 228 210 Z" fill="#fed7aa" stroke="#78350f" stroke-width="3.5"/>
  <path d="M 172 136 L 180 150 M 190 128 L 192 146 M 216 128 L 214 146 M 238 138 L 230 154" stroke="#ea580c" stroke-width="2.5"/>
  <path d="M 156 168 Q 180 162 200 170 M 152 186 Q 184 182 218 190 M 206 164 Q 210 184 204 200" fill="none" stroke="#d97706" stroke-width="2.5"/>
  <path d="M 166 206 Q 196 214 226 206" fill="none" stroke="#fdba74" stroke-width="4"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'hand');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 334, 'foot', 'foot', '足', 'ashi', '脚', 'body', '#fff1f2', '#ffe4e6', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <path d="M 148 44 L 218 44 L 214 108 C 238 122 258 146 262 172 C 266 198 248 218 222 226 L 168 232 C 138 234 122 216 126 190 C 130 160 146 136 148 44 Z" fill="#fed7aa" stroke="#78350f" stroke-width="3.5"/>
  <path d="M 152 60 Q 182 70 214 60" fill="none" stroke="#fdba74" stroke-width="4"/>
  <path d="M 140 140 C 152 150 158 170 152 192" fill="none" stroke="#ea580c" stroke-width="3"/>
  <path d="M 162 176 C 182 162 218 160 246 172" fill="none" stroke="#fdba74" stroke-width="5"/>
  <g fill="#fed7aa" stroke="#78350f" stroke-width="3">
    <circle cx="244" cy="204" r="18"/>
    <circle cx="214" cy="220" r="14"/>
    <circle cx="188" cy="224" r="12"/>
    <circle cx="164" cy="222" r="10.5"/>
    <circle cx="144" cy="214" r="9"/>
  </g>
  <ellipse cx="248" cy="212" rx="9" ry="6.5" transform="rotate(20 248 212)" fill="#ffedd5" stroke="#c2410c" stroke-width="2"/>
  <ellipse cx="216" cy="228" rx="6" ry="4.5" transform="rotate(10 216 228)" fill="#ffedd5" stroke="#c2410c" stroke-width="1.8"/>
  <ellipse cx="190" cy="232" rx="5" ry="4" fill="#ffedd5" stroke="#c2410c" stroke-width="1.8"/>
  <ellipse cx="166" cy="230" rx="4.5" ry="3.5" fill="#ffedd5" stroke="#c2410c" stroke-width="1.5"/>
  <ellipse cx="146" cy="222" rx="3.5" ry="3" fill="#ffedd5" stroke="#c2410c" stroke-width="1.5"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'foot');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 335, 'leg', 'leg', '脚', 'ashi', '腿', 'body', '#fff1f2', '#ffe4e6', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <path d="M 128 40 L 262 40 L 254 92 L 138 92 Z" fill="#3b82f6" stroke="#1e3a8a" stroke-width="3.5"/>
  <path d="M 136 82 L 254 82 L 254 96 L 136 96 Z" fill="#2563eb" stroke="#1e3a8a" stroke-width="3"/>
  <path d="M 150 96 L 242 96 C 240 126 234 148 228 164 C 236 186 238 204 234 218 L 176 218 C 172 202 176 184 182 164 C 172 146 158 124 150 96 Z" fill="#fed7aa" stroke="#78350f" stroke-width="3.5"/>
  <path d="M 184 156 Q 206 164 226 156" fill="none" stroke="#ea580c" stroke-width="3"/>
  <path d="M 190 110 C 194 126 194 140 190 152 M 216 176 C 220 190 220 202 216 212" fill="none" stroke="#ffedd5" stroke-width="5" opacity=".8"/>
  <path d="M 174 214 L 236 214 L 238 228 L 172 228 Z" fill="#ffffff" stroke="#64748b" stroke-width="3"/>
  <path d="M 174 222 L 236 222" stroke="#ef4444" stroke-width="3.5"/>
  <path d="M 172 228 L 238 228 L 244 238 Q 258 240 258 246 L 166 246 Q 164 236 172 228 Z" fill="#f8fafc" stroke="#334155" stroke-width="3.5"/>
  <path d="M 188 230 L 212 230 M 184 236 L 218 236" stroke="#3b82f6" stroke-width="2.5"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'leg');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 336, 'arm', 'arm', '腕', 'ude', '手臂', 'body', '#fff1f2', '#ffe4e6', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <path d="M 130 40 L 238 40 L 226 92 L 140 92 Z" fill="#f97316" stroke="#7c2d12" stroke-width="3.5"/>
  <path d="M 136 82 L 228 82 L 226 96 L 138 96 Z" fill="#ea580c" stroke="#7c2d12" stroke-width="3"/>
  <path d="M 148 96 L 218 96 C 214 126 206 148 198 164 C 206 184 220 202 236 214 C 248 224 242 240 226 238 L 196 230 C 176 218 160 192 154 164 C 150 142 148 120 148 96 Z" fill="#fed7aa" stroke="#78350f" stroke-width="3.5"/>
  <path d="M 236 214 L 252 224 C 262 231 256 244 244 242 L 226 238" fill="#fed7aa" stroke="#78350f" stroke-width="3.5"/>
  <path d="M 224 218 L 238 228 M 214 224 L 228 234" stroke="#ea580c" stroke-width="2.5"/>
  <path d="M 164 154 Q 180 160 196 154" fill="none" stroke="#ea580c" stroke-width="3"/>
  <path d="M 166 106 C 168 122 170 136 172 146" fill="none" stroke="#ffedd5" stroke-width="5" opacity=".8"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'arm');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 337, 'finger', 'finger', '指', 'yubi', '手指', 'body', '#fff1f2', '#ffe4e6', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <path d="M 176 142 L 176 66 C 176 44 206 44 206 66 L 206 142 Z" fill="#fed7aa" stroke="#78350f" stroke-width="3.5"/>
  <rect x="183" y="58" width="16" height="24" rx="8" fill="#ffedd5" stroke="#c2410c" stroke-width="2.5"/>
  <path d="M 156 138 C 138 140 130 158 134 180 C 138 204 158 218 190 218 C 222 218 244 204 248 180 C 252 158 242 140 224 138 Z" fill="#fed7aa" stroke="#78350f" stroke-width="3.5"/>
  <path d="M 148 158 C 162 146 196 146 218 156 C 230 162 226 178 212 176 L 168 170 C 156 168 144 168 148 158 Z" fill="#fed7aa" stroke="#78350f" stroke-width="3"/>
  <path d="M 158 184 L 158 206 M 180 182 L 180 214 M 202 182 L 202 214 M 224 184 L 224 206" stroke="#ea580c" stroke-width="3"/>
  <path d="M 176 102 L 206 102 M 176 122 L 206 122" stroke="#fdba74" stroke-width="2.5"/>
  <path d="M 240 66 L 244 80 L 258 84 L 244 88 L 240 102 L 236 88 L 222 84 L 236 80 Z" fill="#facc15" stroke="#ca8a04" stroke-width="2"/>
  <path d="M 136 64 L 126 52 M 152 48 L 148 34" stroke="#3b82f6" stroke-width="4"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'finger');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 338, 'knee', 'knee', '膝', 'hiza', '膝盖', 'body', '#fff1f2', '#ffe4e6', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <path d="M 84 76 L 164 44 C 204 52 240 84 258 124 C 272 156 282 192 288 224 L 228 236 C 220 206 208 178 192 160 C 164 146 122 132 84 124 Z" fill="#fed7aa" stroke="#78350f" stroke-width="3.5"/>
  <ellipse cx="240" cy="124" rx="26" ry="30" transform="rotate(-25 240 124)" fill="#fdba74" stroke="#c2410c" stroke-width="3"/>
  <ellipse cx="234" cy="116" rx="12" ry="16" transform="rotate(-25 234 116)" fill="#ffedd5" opacity=".8"/>
  <path d="M 84 76 L 164 44 L 172 66 L 92 98 Z" fill="#3b82f6" stroke="#1e3a8a" stroke-width="3.5"/>
  <path d="M 226 218 L 288 206 L 294 232 L 232 244 Z" fill="#ffffff" stroke="#64748b" stroke-width="3"/>
  <path d="M 230 228 L 290 216" stroke="#ef4444" stroke-width="4"/>
  <path d="M 274 82 Q 292 104 294 130" fill="none" stroke="#3b82f6" stroke-width="3.5" stroke-dasharray="6,5"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'knee');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 339, 'neck', 'neck', '首', 'kubi', '脖子', 'body', '#fff1f2', '#ffe4e6', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <path d="M 80 244 C 88 204 124 186 160 180 L 240 180 C 276 186 312 204 320 244 Z" fill="#3b82f6" stroke="#1e3a8a" stroke-width="3.5"/>
  <path d="M 166 130 L 162 184 C 162 204 238 204 238 184 L 234 130 Z" fill="#fed7aa" stroke="#78350f" stroke-width="3.5"/>
  <path d="M 166 148 Q 200 168 234 148 L 234 136 L 166 136 Z" fill="#fdba74" opacity=".85"/>
  <path d="M 128 56 L 272 56 L 268 102 C 264 138 236 156 200 156 C 164 156 136 138 132 102 Z" fill="#fed7aa" stroke="#78350f" stroke-width="3.5"/>
  <circle cx="128" cy="88" r="14" fill="#fed7aa" stroke="#78350f" stroke-width="3"/>
  <circle cx="272" cy="88" r="14" fill="#fed7aa" stroke="#78350f" stroke-width="3"/>
  <path d="M 128 72 C 130 42 158 32 200 32 C 242 32 270 42 272 72 Z" fill="#78350f" stroke="#451a03" stroke-width="3.5"/>
  <path d="M 184 112 Q 200 122 216 112" fill="none" stroke="#c2410c" stroke-width="3"/>
  <path d="M 158 182 C 158 214 242 214 242 182 L 254 186 C 254 226 146 226 146 186 Z" fill="#2563eb" stroke="#1e3a8a" stroke-width="3.5"/>
  <path d="M 178 172 Q 182 184 190 192 M 222 172 Q 218 184 210 192" fill="none" stroke="#ea580c" stroke-width="2.5"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'neck');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 340, 'shoulder', 'shoulder', '肩', 'kata', '肩膀', 'body', '#fff1f2', '#ffe4e6', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <path d="M 84 244 C 88 196 104 168 142 154 L 166 146 L 234 146 L 258 154 C 296 168 312 196 316 244 Z" fill="#14b8a6" stroke="#115e59" stroke-width="3.5"/>
  <path d="M 172 108 L 170 150 C 170 164 230 164 230 150 L 228 108 Z" fill="#fed7aa" stroke="#78350f" stroke-width="3.5"/>
  <circle cx="200" cy="90" r="52" fill="#78350f" stroke="#451a03" stroke-width="3.5"/>
  <path d="M 172 134 Q 200 146 228 134 L 228 148 Q 200 160 172 148 Z" fill="#fed7aa" stroke="#78350f" stroke-width="3"/>
  <path d="M 164 150 Q 200 170 236 150" fill="none" stroke="#0f766e" stroke-width="5"/>
  <path d="M 142 158 Q 122 180 118 208 M 258 158 Q 278 180 282 208" fill="none" stroke="#0f766e" stroke-width="3.5"/>
  <path d="M 154 162 Q 200 178 246 162" fill="none" stroke="#2dd4bf" stroke-width="4"/>
  <g transform="rotate(-18 278 172)">
    <path d="M 262 96 L 290 96 L 292 148 L 260 148 Z" fill="#fed7aa" stroke="#78350f" stroke-width="3"/>
    <path d="M 254 142 C 248 154 250 176 256 190 C 260 200 274 200 278 190 L 282 174 L 286 192 C 290 202 304 200 306 190 C 310 172 306 152 296 142 Z" fill="#fed7aa" stroke="#78350f" stroke-width="3.5"/>
    <rect x="256" y="88" width="40" height="14" rx="5" fill="#ef4444" stroke="#991b1b" stroke-width="3"/>
    <path d="M 264 162 L 278 162 M 264 174 L 276 174" stroke="#ea580c" stroke-width="2.5"/>
  </g>
  <circle cx="272" cy="182" r="34" fill="none" stroke="#facc15" stroke-width="3" stroke-dasharray="6,5"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'shoulder');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 341, 'marker', 'marker', 'マーカー', 'maakaa', '马克笔', 'study', '#f5f3ff', '#ede9fe', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <path d="M 84 226 L 224 226" stroke="#3b82f6" stroke-width="14"/>
  <path d="M 84 222 L 224 222" stroke="#93c5fd" stroke-width="4" opacity=".7"/>
  <g transform="translate(196 138) rotate(38)">
    <path d="M -10 76 L -7 104 L 10 100 L 12 76 Z" fill="#1e40af" stroke="#0f172a" stroke-width="3"/>
    <polygon points="-7,104 10,100 8,112 -5,114" fill="#1e293b"/>
    <rect x="-19" y="44" width="38" height="34" rx="4" fill="#1e293b" stroke="#0f172a" stroke-width="3"/>
    <path d="M -14 54 L 14 54 M -14 64 L 14 64" stroke="#475569" stroke-width="2.5"/>
    <rect x="-21" y="-106" width="42" height="152" rx="6" fill="#3b82f6" stroke="#0f172a" stroke-width="3.5"/>
    <rect x="-21" y="-50" width="42" height="66" fill="#ffffff" stroke="#0f172a" stroke-width="3"/>
    <rect x="-14" y="-38" width="28" height="10" rx="2" fill="#3b82f6"/>
    <rect x="-14" y="-20" width="28" height="8" rx="2" fill="#93c5fd"/>
    <rect x="-14" y="-4" width="20" height="6" rx="2" fill="#cbd5e1"/>
    <path d="M -12 -96 L -12 -60" stroke="#93c5fd" stroke-width="5"/>
    <rect x="-21" y="-112" width="42" height="12" rx="3" fill="#1e40af" stroke="#0f172a" stroke-width="3"/>
  </g>
  <g transform="translate(292 180) rotate(38)">
    <rect x="-22" y="-54" width="44" height="108" rx="8" fill="#2563eb" stroke="#0f172a" stroke-width="3.5"/>
    <rect x="-22" y="36" width="44" height="18" rx="4" fill="#1e40af" stroke="#0f172a" stroke-width="3"/>
    <path d="M 20 -38 L 30 -38 L 30 22 L 22 22" fill="none" stroke="#1e293b" stroke-width="5"/>
    <path d="M -12 -42 L -12 24" stroke="#60a5fa" stroke-width="5"/>
  </g>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'marker');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 342, 'highlighter', 'highlighter', '蛍光ペン', 'keikoupen', '荧光笔', 'study', '#f5f3ff', '#ede9fe', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <rect x="68" y="74" width="200" height="160" rx="8" fill="#ffffff" stroke="#94a3b8" stroke-width="3.5"/>
  <rect x="84" y="90" width="70" height="10" rx="3" fill="#cbd5e1"/>
  <path d="M 86 124 L 244 124 M 86 152 L 244 152 M 86 180 L 214 180 M 86 208 L 230 208" stroke="#94a3b8" stroke-width="5"/>
  <rect x="82" y="140" width="154" height="24" rx="2" fill="#fef08a" opacity=".85"/>
  <rect x="82" y="140" width="154" height="6" fill="#fde047" opacity=".6"/>
  <g transform="translate(234 128) rotate(32)">
    <polygon points="-13,70 -9,98 9,98 13,70" fill="#eab308" stroke="#713f12" stroke-width="3"/>
    <polygon points="-9,98 9,98 8,108 -7,108" fill="#facc15" stroke="#713f12" stroke-width="2.5"/>
    <rect x="-18" y="52" width="36" height="20" rx="3" fill="#facc15" stroke="#713f12" stroke-width="3"/>
    <rect x="-24" y="-104" width="48" height="158" rx="10" fill="#fde047" stroke="#713f12" stroke-width="3.5"/>
    <rect x="-24" y="-104" width="48" height="28" rx="10" fill="#facc15" stroke="#713f12" stroke-width="3"/>
    <rect x="-24" y="-20" width="48" height="38" fill="#ffffff" stroke="#ca8a04" stroke-width="2.5"/>
    <circle cx="0" cy="-1" r="9" fill="#facc15" stroke="#a16207" stroke-width="2"/>
    <path d="M -14 -62 L -14 24" stroke="#fef9c3" stroke-width="5"/>
  </g>
  <g transform="translate(306 168) rotate(32)">
    <rect x="-18" y="-68" width="36" height="136" rx="8" fill="#f472b6" stroke="#831843" stroke-width="3.5"/>
    <rect x="-18" y="-68" width="36" height="22" rx="8" fill="#ec4899" stroke="#831843" stroke-width="3"/>
    <path d="M -9 -40 L -9 50" stroke="#fbcfe8" stroke-width="4"/>
  </g>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'highlighter');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 343, 'stapler', 'stapler', 'ホッチキス', 'hocchikisu', '订书机', 'study', '#f5f3ff', '#ede9fe', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <polygon points="64,218 160,206 176,232 80,244" fill="#ffffff" stroke="#94a3b8" stroke-width="2.5"/>
  <line x1="92" y1="224" x2="144" y2="218" stroke="#cbd5e1" stroke-width="3"/>
  <rect x="76" y="202" width="248" height="24" rx="8" fill="#334155" stroke="#0f172a" stroke-width="3.5"/>
  <rect x="88" y="222" width="30" height="8" rx="3" fill="#0f172a"/>
  <rect x="282" y="222" width="30" height="8" rx="3" fill="#0f172a"/>
  <rect x="92" y="194" width="204" height="12" rx="3" fill="#cbd5e1" stroke="#475569" stroke-width="2.5"/>
  <path d="M 108 190 L 302 190 L 296 200 L 104 200 Z" fill="#94a3b8" stroke="#334155" stroke-width="2.5"/>
  <path d="M 100 178 L 110 118 C 114 98 132 90 154 92 L 296 104 C 314 106 322 118 316 134 L 306 162 C 302 172 290 176 274 176 L 118 184 C 106 184 98 184 100 178 Z" fill="#ef4444" stroke="#7f1d1d" stroke-width="3.5"/>
  <path d="M 126 112 C 134 104 150 102 168 104 L 290 114" fill="none" stroke="#fca5a5" stroke-width="6"/>
  <path d="M 100 176 L 136 176 L 132 194 L 104 194 Z" fill="#e2e8f0" stroke="#334155" stroke-width="3"/>
  <circle cx="296" cy="162" r="12" fill="#cbd5e1" stroke="#334155" stroke-width="3"/>
  <circle cx="296" cy="162" r="4" fill="#64748b"/>
  <path d="M 288 236 L 288 228 L 306 228 L 306 236 M 316 238 L 316 230 L 332 230 L 332 238" fill="none" stroke="#64748b" stroke-width="3"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'stapler');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 344, 'tape', 'tape', 'テープ', 'teepu', '胶带', 'study', '#f5f3ff', '#ede9fe', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <path d="M 72 224 L 72 202 C 72 190 84 186 100 186 L 264 186 L 308 142 C 318 132 330 140 330 154 L 330 224 Z" fill="#3b82f6" stroke="#1e3a8a" stroke-width="3.5"/>
  <rect x="84" y="208" width="234" height="16" rx="6" fill="#2563eb"/>
  <circle cx="168" cy="140" r="64" fill="#fcd34d" stroke="#92400e" stroke-width="3.5"/>
  <circle cx="168" cy="140" r="52" fill="#fde68a" stroke="#d97706" stroke-width="2.5"/>
  <circle cx="168" cy="140" r="28" fill="#ffffff" stroke="#92400e" stroke-width="3.5"/>
  <circle cx="168" cy="140" r="14" fill="#e2e8f0" stroke="#64748b" stroke-width="2.5"/>
  <path d="M 168 76 A 64 64 0 0 1 232 140" fill="none" stroke="#fef08a" stroke-width="6" opacity=".8"/>
  <path d="M 168 140 L 226 196" stroke="#1e40af" stroke-width="8"/>
  <path d="M 218 100 L 302 140 L 312 134 L 230 90 Z" fill="#fef3c7" opacity=".85" stroke="#d97706" stroke-width="2.5"/>
  <path d="M 302 140 L 312 134 L 316 160 L 308 162 Z" fill="#fef3c7" opacity=".85" stroke="#d97706" stroke-width="2"/>
  <polygon points="294,148 326,136 330,148 298,160" fill="#cbd5e1" stroke="#334155" stroke-width="2.5"/>
  <path d="M 298 148 L 302 154 L 306 146 L 310 152 L 314 144 L 318 150 L 322 142 L 326 148" fill="none" stroke="#334155" stroke-width="2"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'tape');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 345, 'compass', 'compass', 'コンパス', 'konpasu', '圆规', 'study', '#f5f3ff', '#ede9fe', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <rect x="68" y="156" width="264" height="88" rx="6" fill="#ffffff" stroke="#cbd5e1" stroke-width="2.5"/>
  <circle cx="196" cy="196" r="56" fill="none" stroke="#3b82f6" stroke-width="3" stroke-dasharray="6,4"/>
  <circle cx="164" cy="196" r="4" fill="#1e293b"/>
  <path d="M 192 74 L 156 188 L 168 192 L 206 82 Z" fill="#cbd5e1" stroke="#1e293b" stroke-width="3.5"/>
  <polygon points="156,188 168,192 162,206" fill="#1e293b"/>
  <path d="M 204 76 L 244 176 L 232 182 L 192 82 Z" fill="#e2e8f0" stroke="#1e293b" stroke-width="3.5"/>
  <g transform="rotate(-22 238 186)">
    <rect x="230" y="168" width="14" height="26" fill="#facc15" stroke="#1e293b" stroke-width="2.5"/>
    <polygon points="230,194 244,194 237,210" fill="#fed7aa" stroke="#1e293b" stroke-width="2.5"/>
    <polygon points="234,204 240,204 237,210" fill="#1e293b"/>
  </g>
  <path d="M 172 130 L 224 138" stroke="#64748b" stroke-width="4"/>
  <circle cx="198" cy="134" r="5" fill="#fbbf24" stroke="#1e293b" stroke-width="2"/>
  <rect x="186" y="56" width="28" height="24" rx="6" fill="#94a3b8" stroke="#1e293b" stroke-width="3.5"/>
  <rect x="193" y="32" width="14" height="26" rx="5" fill="#cbd5e1" stroke="#1e293b" stroke-width="3"/>
  <circle cx="200" cy="70" r="6" fill="#fbbf24" stroke="#1e293b" stroke-width="2.5"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'compass');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 346, 'schoolbag', 'schoolbag', 'ランドセル', 'randoseru', '书包', 'study', '#f5f3ff', '#ede9fe', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <rect x="96" y="142" width="28" height="66" rx="8" fill="#b91c1c" stroke="#450a0a" stroke-width="3.5"/>
  <rect x="276" y="142" width="28" height="66" rx="8" fill="#b91c1c" stroke="#450a0a" stroke-width="3.5"/>
  <path d="M 172 68 L 172 54 C 172 42 228 42 228 54 L 228 68" fill="none" stroke="#7f1d1d" stroke-width="10"/>
  <path d="M 172 68 L 172 54 C 172 42 228 42 228 54 L 228 68" fill="none" stroke="#ef4444" stroke-width="5"/>
  <rect x="112" y="68" width="176" height="166" rx="16" fill="#dc2626" stroke="#450a0a" stroke-width="3.5"/>
  <path d="M 112 88 C 112 74 126 68 140 68 L 260 68 C 274 68 288 74 288 88 L 288 136 C 288 148 276 154 262 154 L 138 154 C 124 154 112 148 112 136 Z" fill="#ef4444" stroke="#450a0a" stroke-width="3.5"/>
  <path d="M 126 84 Q 200 72 274 84" fill="none" stroke="#fca5a5" stroke-width="5"/>
  <rect x="138" y="148" width="20" height="44" fill="#991b1b" stroke="#450a0a" stroke-width="2.5"/>
  <rect x="242" y="148" width="20" height="44" fill="#991b1b" stroke="#450a0a" stroke-width="2.5"/>
  <rect x="134" y="170" width="28" height="20" rx="3" fill="#fbbf24" stroke="#78350f" stroke-width="3"/>
  <rect x="238" y="170" width="28" height="20" rx="3" fill="#fbbf24" stroke="#78350f" stroke-width="3"/>
  <rect x="152" y="188" width="96" height="34" rx="8" fill="#ef4444" stroke="#450a0a" stroke-width="3"/>
  <rect x="204" y="92" width="28" height="42" rx="6" fill="#facc15" stroke="#78350f" stroke-width="3"/>
  <path d="M 212 104 L 224 104 M 212 114 L 224 114" stroke="#ca8a04" stroke-width="3"/>
  <circle cx="282" cy="114" r="7" fill="#facc15" stroke="#78350f" stroke-width="2.5"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'schoolbag');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 347, 'pencilcase', 'pencilcase', '筆箱', 'fudebako', '铅笔盒', 'study', '#f5f3ff', '#ede9fe', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <g transform="rotate(-10 156 110)">
    <rect x="148" y="42" width="16" height="110" fill="#facc15" stroke="#78350f" stroke-width="3"/>
    <polygon points="148,42 164,42 156,24" fill="#fed7aa" stroke="#78350f" stroke-width="3"/>
    <polygon points="153,30 159,30 156,24" fill="#1e293b"/>
  </g>
  <g transform="rotate(4 204 104)">
    <rect x="196" y="34" width="16" height="110" fill="#ef4444" stroke="#7f1d1d" stroke-width="3"/>
    <rect x="196" y="30" width="16" height="12" rx="3" fill="#f472b6" stroke="#7f1d1d" stroke-width="2.5"/>
  </g>
  <g transform="rotate(14 248 112)">
    <rect x="238" y="46" width="22" height="104" rx="2" fill="#93c5fd" stroke="#1e40af" stroke-width="3" opacity=".9"/>
    <path d="M 238 60 L 248 60 M 238 72 L 252 72 M 238 84 L 248 84 M 238 96 L 252 96 M 238 108 L 248 108" stroke="#1e40af" stroke-width="2.5"/>
  </g>
  <rect x="82" y="126" width="236" height="102" rx="18" fill="#a855f7" stroke="#4c1d95" stroke-width="3.5"/>
  <path d="M 84 146 Q 200 158 316 146" fill="none" stroke="#4c1d95" stroke-width="3.5"/>
  <path d="M 92 144 L 308 144" stroke="#e9d5ff" stroke-width="3" stroke-dasharray="4,4"/>
  <rect x="292" y="136" width="26" height="14" rx="4" fill="#fbbf24" stroke="#78350f" stroke-width="2.5"/>
  <path d="M 314 146 L 330 162" stroke="#78350f" stroke-width="3"/>
  <rect x="324" y="158" width="12" height="20" rx="3" transform="rotate(-35 330 168)" fill="#fbbf24" stroke="#78350f" stroke-width="2.5"/>
  <rect x="104" y="164" width="140" height="48" rx="10" fill="#c084fc" stroke="#6b21a8" stroke-width="3"/>
  <path d="M 116 182 L 180 182 M 116 196 L 160 196" stroke="#e9d5ff" stroke-width="4"/>
  <polygon points="276,172 282,186 297,187 285,197 289,212 276,204 263,212 267,197 255,187 270,186" fill="#facc15" stroke="#78350f" stroke-width="2.5"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'pencilcase');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 348, 'whiteboard', 'whiteboard', 'ホワイトボード', 'howaitoboodo', '白板', 'study', '#f5f3ff', '#ede9fe', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <line x1="112" y1="208" x2="100" y2="240" stroke="#64748b" stroke-width="7"/>
  <line x1="288" y1="208" x2="300" y2="240" stroke="#64748b" stroke-width="7"/>
  <line x1="92" y1="238" x2="118" y2="238" stroke="#475569" stroke-width="6"/>
  <line x1="282" y1="238" x2="308" y2="238" stroke="#475569" stroke-width="6"/>
  <circle cx="98" cy="246" r="6" fill="#1e293b"/>
  <circle cx="302" cy="246" r="6" fill="#1e293b"/>
  <rect x="64" y="44" width="272" height="170" rx="8" fill="#cbd5e1" stroke="#334155" stroke-width="3.5"/>
  <rect x="76" y="56" width="248" height="138" rx="3" fill="#ffffff" stroke="#94a3b8" stroke-width="2.5"/>
  <path d="M 86 64 L 200 64 L 130 186 L 86 186 Z" fill="#f8fafc" opacity=".7"/>
  <circle cx="124" cy="104" r="20" fill="none" stroke="#ef4444" stroke-width="4"/>
  <path d="M 148 104 L 184 104" stroke="#3b82f6" stroke-width="4"/>
  <polygon points="184,98 196,104 184,110" fill="#3b82f6"/>
  <rect x="198" y="88" width="44" height="32" rx="5" fill="none" stroke="#3b82f6" stroke-width="4"/>
  <path d="M 104 146 L 150 146 M 104 162 L 136 162" stroke="#1e293b" stroke-width="4"/>
  <path d="M 212 152 Q 226 132 240 152 T 268 152" fill="none" stroke="#22c55e" stroke-width="4"/>
  <path d="M 258 90 L 282 114 M 282 90 L 258 114" stroke="#f59e0b" stroke-width="4"/>
  <rect x="64" y="212" width="272" height="12" rx="3" fill="#94a3b8" stroke="#334155" stroke-width="3"/>
  <rect x="104" y="198" width="48" height="14" rx="3" fill="#64748b" stroke="#1e293b" stroke-width="2.5"/>
  <rect x="104" y="208" width="48" height="4" fill="#e2e8f0"/>
  <rect x="210" y="201" width="54" height="10" rx="5" fill="#3b82f6" stroke="#1e3a8a" stroke-width="2.5"/>
  <rect x="256" y="201" width="10" height="10" rx="2" fill="#1e293b"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'whiteboard');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 349, 'projector', 'projector', 'プロジェクター', 'purojekutaa', '投影仪', 'study', '#f5f3ff', '#ede9fe', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <polygon points="252,140 362,74 362,214 252,176" fill="#bae6fd" opacity=".45"/>
  <polygon points="252,146 348,100 348,188 252,170" fill="#e0f2fe" opacity=".5"/>
  <rect x="106" y="214" width="26" height="12" rx="3" fill="#334155" stroke="#0f172a" stroke-width="2.5"/>
  <rect x="266" y="214" width="26" height="12" rx="3" fill="#334155" stroke="#0f172a" stroke-width="2.5"/>
  <path d="M 78 122 C 78 108 92 100 110 100 L 272 100 C 296 100 312 112 316 130 L 324 198 C 326 214 312 222 294 222 L 98 222 C 82 222 72 212 74 198 Z" fill="#f1f5f9" stroke="#334155" stroke-width="3.5"/>
  <path d="M 84 126 Q 200 138 314 126" fill="none" stroke="#cbd5e1" stroke-width="3"/>
  <rect x="118" y="106" width="52" height="10" rx="4" fill="#cbd5e1" stroke="#64748b" stroke-width="2"/>
  <circle cx="128" cy="111" r="3" fill="#22c55e"/>
  <path d="M 92 152 L 128 152 M 92 166 L 128 166 M 92 180 L 128 180 M 92 194 L 128 194" stroke="#64748b" stroke-width="5"/>
  <circle cx="238" cy="164" r="44" fill="#475569" stroke="#1e293b" stroke-width="3.5"/>
  <circle cx="238" cy="164" r="33" fill="#1e293b" stroke="#0f172a" stroke-width="3"/>
  <circle cx="238" cy="164" r="23" fill="#3b82f6" stroke="#1d4ed8" stroke-width="2.5"/>
  <circle cx="238" cy="164" r="12" fill="#bfdbfe"/>
  <ellipse cx="228" cy="154" rx="7" ry="4" transform="rotate(-35 228 154)" fill="#ffffff"/>
  <rect x="146" y="188" width="36" height="12" rx="3" fill="#64748b"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'projector');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 350, 'printer', 'printer', 'プリンター', 'purintaa', '打印机', 'study', '#f5f3ff', '#ede9fe', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <polygon points="134,34 252,34 268,108 118,108" fill="#ffffff" stroke="#64748b" stroke-width="3"/>
  <path d="M 148 52 L 238 52 M 146 66 L 242 66 M 144 80 L 222 80" stroke="#cbd5e1" stroke-width="4"/>
  <path d="M 108 100 L 284 100 L 300 132 L 92 132 Z" fill="#94a3b8" stroke="#334155" stroke-width="3.5"/>
  <path d="M 76 134 C 76 122 88 118 102 118 L 298 118 C 312 118 324 122 324 134 L 332 202 C 334 216 322 224 306 224 L 94 224 C 78 224 66 216 68 202 Z" fill="#f1f5f9" stroke="#334155" stroke-width="3.5"/>
  <path d="M 76 146 L 324 146" stroke="#cbd5e1" stroke-width="3"/>
  <rect x="236" y="126" width="76" height="16" rx="4" fill="#475569" stroke="#1e293b" stroke-width="2.5"/>
  <rect x="242" y="130" width="28" height="8" rx="2" fill="#86efac"/>
  <circle cx="282" cy="134" r="3.5" fill="#f8fafc"/>
  <circle cx="296" cy="134" r="3.5" fill="#22c55e"/>
  <rect x="104" y="162" width="192" height="20" rx="4" fill="#1e293b" stroke="#0f172a" stroke-width="3"/>
  <polygon points="118,172 282,172 292,236 108,236" fill="#ffffff" stroke="#64748b" stroke-width="3"/>
  <rect x="132" y="182" width="42" height="30" rx="3" fill="#93c5fd" stroke="#3b82f6" stroke-width="2"/>
  <circle cx="146" cy="192" r="5" fill="#fbbf24"/>
  <path d="M 136 208 L 152 196 L 166 208" fill="none" stroke="#22c55e" stroke-width="3"/>
  <path d="M 186 186 L 268 186 M 186 198 L 268 198 M 132 220 L 268 220" stroke="#94a3b8" stroke-width="4"/>
  <path d="M 96 236 L 304 236 L 312 246 L 88 246 Z" fill="#cbd5e1" stroke="#334155" stroke-width="3"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'printer');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 351, 'keyboard', 'keyboard', 'キーボード', 'kiiboodo', '键盘', 'study', '#f5f3ff', '#ede9fe', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <path d="M 268 92 C 268 72 296 78 296 58 C 296 46 310 46 316 52" fill="none" stroke="#1e293b" stroke-width="4"/>
  <rect x="64" y="92" width="272" height="132" rx="12" fill="#cbd5e1" stroke="#1e293b" stroke-width="4"/>
  <rect x="72" y="100" width="256" height="116" rx="8" fill="#e2e8f0"/>
  <g fill="#f8fafc" stroke="#475569" stroke-width="2">
    <rect x="80" y="108" width="18" height="18" rx="3" fill="#ef4444" stroke="#991b1b"/>
    <rect x="103" y="108" width="18" height="18" rx="3"/><rect x="126" y="108" width="18" height="18" rx="3"/><rect x="149" y="108" width="18" height="18" rx="3"/><rect x="172" y="108" width="18" height="18" rx="3"/><rect x="195" y="108" width="18" height="18" rx="3"/><rect x="218" y="108" width="18" height="18" rx="3"/><rect x="241" y="108" width="18" height="18" rx="3"/><rect x="264" y="108" width="18" height="18" rx="3"/><rect x="287" y="108" width="30" height="18" rx="3" fill="#94a3b8"/>
    <rect x="80" y="132" width="24" height="20" rx="3"/><rect x="109" y="132" width="18" height="20" rx="3"/><rect x="132" y="132" width="18" height="20" rx="3"/><rect x="155" y="132" width="18" height="20" rx="3"/><rect x="178" y="132" width="18" height="20" rx="3"/><rect x="201" y="132" width="18" height="20" rx="3"/><rect x="224" y="132" width="18" height="20" rx="3"/><rect x="247" y="132" width="18" height="20" rx="3"/><rect x="270" y="132" width="18" height="20" rx="3"/><rect x="293" y="132" width="24" height="20" rx="3"/>
    <rect x="80" y="158" width="28" height="20" rx="3"/><rect x="113" y="158" width="18" height="20" rx="3"/><rect x="136" y="158" width="18" height="20" rx="3"/><rect x="159" y="158" width="18" height="20" rx="3"/><rect x="182" y="158" width="18" height="20" rx="3"/><rect x="205" y="158" width="18" height="20" rx="3"/><rect x="228" y="158" width="18" height="20" rx="3"/><rect x="251" y="158" width="18" height="20" rx="3"/><rect x="274" y="158" width="43" height="20" rx="3" fill="#3b82f6" stroke="#1e40af"/>
    <rect x="80" y="184" width="34" height="22" rx="3" fill="#94a3b8"/><rect x="119" y="184" width="22" height="22" rx="3"/><rect x="146" y="184" width="112" height="22" rx="4"/><rect x="263" y="184" width="22" height="22" rx="3"/><rect x="290" y="184" width="27" height="22" rx="3" fill="#94a3b8"/>
  </g>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'keyboard');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 352, 'pcmouse', 'pcmouse', 'マウス', 'mausu', '鼠标', 'study', '#f5f3ff', '#ede9fe', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g transform="rotate(-14 200 150)" stroke-linecap="round" stroke-linejoin="round">
  <path d="M 200 72 C 200 48 232 56 244 38" fill="none" stroke="#1e293b" stroke-width="4.5"/>
  <path d="M 200 70 C 145 70 126 118 130 168 C 134 218 162 238 200 238 C 238 238 266 218 270 168 C 274 118 255 70 200 70 Z" fill="#f8fafc" stroke="#1e293b" stroke-width="4"/>
  <path d="M 200 70 C 238 70 266 108 269 152 C 250 140 224 134 200 134 Z" fill="#e2e8f0"/>
  <path d="M 200 134 C 224 134 250 140 269 152" fill="none" stroke="#1e293b" stroke-width="3"/>
  <line x1="200" y1="71" x2="200" y2="134" stroke="#1e293b" stroke-width="3"/>
  <rect x="190" y="86" width="20" height="34" rx="10" fill="#64748b" stroke="#1e293b" stroke-width="3"/>
  <line x1="194" y1="96" x2="206" y2="96" stroke="#cbd5e1" stroke-width="2"/>
  <line x1="194" y1="103" x2="206" y2="103" stroke="#cbd5e1" stroke-width="2"/>
  <line x1="194" y1="110" x2="206" y2="110" stroke="#cbd5e1" stroke-width="2"/>
  <path d="M 168 212 Q 200 224 232 212" fill="none" stroke="#3b82f6" stroke-width="4"/>
  <path d="M 152 108 C 144 126 142 146 144 162" fill="none" stroke="#ffffff" stroke-width="5"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'pcmouse');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 353, 'headphones', 'headphones', 'ヘッドホン', 'heddohon', '耳机', 'study', '#f5f3ff', '#ede9fe', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <path d="M 104 168 C 104 50 296 50 296 168" fill="none" stroke="#1e293b" stroke-width="24"/>
  <path d="M 104 168 C 104 50 296 50 296 168" fill="none" stroke="#3b82f6" stroke-width="16"/>
  <path d="M 126 128 C 146 78 254 78 274 128" fill="none" stroke="#1e293b" stroke-width="14"/>
  <path d="M 126 128 C 146 78 254 78 274 128" fill="none" stroke="#64748b" stroke-width="8"/>
  <rect x="94" y="136" width="20" height="34" rx="6" fill="#94a3b8" stroke="#1e293b" stroke-width="3.5"/>
  <rect x="286" y="136" width="20" height="34" rx="6" fill="#94a3b8" stroke="#1e293b" stroke-width="3.5"/>
  <rect x="72" y="152" width="64" height="88" rx="28" fill="#2563eb" stroke="#1e293b" stroke-width="4"/>
  <rect x="84" y="162" width="40" height="68" rx="18" fill="#1e293b" stroke="#1e293b" stroke-width="3"/>
  <rect x="92" y="172" width="24" height="48" rx="12" fill="#475569"/>
  <rect x="264" y="152" width="64" height="88" rx="28" fill="#2563eb" stroke="#1e293b" stroke-width="4"/>
  <rect x="276" y="162" width="40" height="68" rx="18" fill="#1e293b" stroke="#1e293b" stroke-width="3"/>
  <rect x="284" y="172" width="24" height="48" rx="12" fill="#475569"/>
  <path d="M 330 96 L 330 66 L 348 60 L 348 88" fill="none" stroke="#f59e0b" stroke-width="4"/>
  <ellipse cx="325" cy="98" rx="7" ry="5.5" transform="rotate(-20 325 98)" fill="#f59e0b"/>
  <ellipse cx="343" cy="90" rx="7" ry="5.5" transform="rotate(-20 343 90)" fill="#f59e0b"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'headphones');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 354, 'microphone', 'microphone', 'マイク', 'maiku', '麦克风', 'study', '#f5f3ff', '#ede9fe', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <ellipse cx="196" cy="238" rx="72" ry="12" fill="#334155" stroke="#1e293b" stroke-width="4"/>
  <ellipse cx="196" cy="234" rx="52" ry="6" fill="#475569"/>
  <rect x="190" y="140" width="12" height="96" rx="4" fill="#64748b" stroke="#1e293b" stroke-width="3.5"/>
  <circle cx="196" cy="178" r="10" fill="#94a3b8" stroke="#1e293b" stroke-width="3.5"/>
  <line x1="196" y1="178" x2="206" y2="178" stroke="#1e293b" stroke-width="3"/>
  <path d="M 236 134 C 268 160 240 210 262 232" fill="none" stroke="#1e293b" stroke-width="3.5"/>
  <g transform="translate(196,124) rotate(-24)">
    <path d="M -13 18 L 16 18 L 14 44 L -11 44 Z" fill="#475569" stroke="#1e293b" stroke-width="3.5"/>
    <rect x="-21" y="-22" width="42" height="44" rx="9" fill="#64748b" stroke="#1e293b" stroke-width="3.5"/>
    <rect x="-22" y="10" width="44" height="12" rx="3" fill="#94a3b8" stroke="#1e293b" stroke-width="3"/>
    <circle cx="0" cy="-50" r="31" fill="#cbd5e1" stroke="#1e293b" stroke-width="4"/>
    <path d="M -29 -62 L 29 -62 M -30 -50 L 30 -50 M -27 -38 L 27 -38 M -14 -78 L -14 -22 M 0 -81 L 0 -19 M 14 -78 L 14 -22" stroke="#64748b" stroke-width="2.2"/>
    <path d="M -18 -72 A 24 24 0 0 1 8 -79" fill="none" stroke="#f8fafc" stroke-width="4"/>
  </g>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'microphone');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 355, 'speaker', 'speaker', 'スピーカー', 'supiikaa', '音箱', 'study', '#f5f3ff', '#ede9fe', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <path d="M 68 112 Q 56 148 68 184 M 332 112 Q 344 148 332 184" fill="none" stroke="#3b82f6" stroke-width="5"/>
  <rect x="140" y="232" width="18" height="12" rx="3" fill="#1e293b"/>
  <rect x="242" y="232" width="18" height="12" rx="3" fill="#1e293b"/>
  <rect x="122" y="48" width="156" height="186" rx="10" fill="#78350f" stroke="#1e293b" stroke-width="4"/>
  <rect x="130" y="56" width="140" height="170" rx="7" fill="#334155" stroke="#1e293b" stroke-width="3"/>
  <circle cx="200" cy="102" r="24" fill="#1e293b" stroke="#64748b" stroke-width="3"/>
  <circle cx="200" cy="102" r="13" fill="#cbd5e1" stroke="#1e293b" stroke-width="2.5"/>
  <path d="M 194 96 A 9 9 0 0 1 204 95" fill="none" stroke="#ffffff" stroke-width="2.5"/>
  <circle cx="200" cy="178" r="48" fill="#0f172a" stroke="#64748b" stroke-width="3.5"/>
  <circle cx="200" cy="178" r="37" fill="#475569" stroke="#1e293b" stroke-width="2.5"/>
  <circle cx="200" cy="178" r="16" fill="#94a3b8" stroke="#1e293b" stroke-width="3"/>
  <path d="M 182 154 A 30 30 0 0 1 212 151" fill="none" stroke="#94a3b8" stroke-width="3"/>
  <rect x="182" y="212" width="36" height="7" rx="3.5" fill="#0f172a"/>
  <circle cx="258" cy="68" r="3.5" fill="#22c55e"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'speaker');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 356, 'flute', 'flute', 'フルート', 'furuuto', '长笛', 'study', '#f5f3ff', '#ede9fe', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g transform="rotate(-16 200 150)" stroke-linecap="round" stroke-linejoin="round">
  <rect x="66" y="138" width="268" height="24" rx="11" fill="#e2e8f0" stroke="#1e293b" stroke-width="3.5"/>
  <rect x="58" y="136" width="14" height="28" rx="5" fill="#cbd5e1" stroke="#1e293b" stroke-width="3.5"/>
  <line x1="76" y1="138" x2="76" y2="162" stroke="#64748b" stroke-width="3"/>
  <ellipse cx="102" cy="136" rx="17" ry="7" fill="#f8fafc" stroke="#1e293b" stroke-width="3"/>
  <ellipse cx="102" cy="135" rx="6" ry="3" fill="#475569"/>
  <line x1="142" y1="138" x2="142" y2="162" stroke="#64748b" stroke-width="3"/>
  <line x1="256" y1="138" x2="256" y2="162" stroke="#64748b" stroke-width="3"/>
  <g fill="#f8fafc" stroke="#475569" stroke-width="2.2">
    <line x1="156" y1="132" x2="244" y2="132" stroke="#64748b" stroke-width="3"/>
    <circle cx="158" cy="130" r="6.5"/><circle cx="174" cy="130" r="6.5"/><circle cx="190" cy="130" r="6.5"/><circle cx="206" cy="130" r="6.5"/><circle cx="222" cy="130" r="6.5"/><circle cx="238" cy="130" r="6.5"/>
    <circle cx="268" cy="132" r="5.5"/><circle cx="284" cy="132" r="5.5"/><circle cx="300" cy="132" r="5.5"/>
  </g>
  <line x1="80" y1="145" x2="326" y2="145" stroke="#ffffff" stroke-width="3"/>
  <path d="M 318 128 L 322 118 L 326 128 L 336 132 L 326 136 L 322 146 L 318 136 L 308 132 Z" fill="#fbbf24"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'flute');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 357, 'trumpet', 'trumpet', 'トランペット', 'toranpetto', '小号', 'study', '#f5f3ff', '#ede9fe', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <path d="M 118 152 L 118 196 Q 118 210 132 210 L 196 210 Q 210 210 210 196 L 210 160" fill="none" stroke="#1e293b" stroke-width="15"/>
  <path d="M 118 152 L 118 196 Q 118 210 132 210 L 196 210 Q 210 210 210 196 L 210 160" fill="none" stroke="#f59e0b" stroke-width="9"/>
  <path d="M 206 142 L 248 136 C 276 130 292 104 314 92 L 314 190 C 292 178 276 152 248 148 L 206 146 Z" fill="#fbbf24" stroke="#1e293b" stroke-width="3.5"/>
  <ellipse cx="314" cy="141" rx="11" ry="50" fill="#f59e0b" stroke="#1e293b" stroke-width="4"/>
  <ellipse cx="316" cy="141" rx="5" ry="41" fill="#b45309"/>
  <rect x="72" y="137" width="22" height="10" rx="3" fill="#cbd5e1" stroke="#1e293b" stroke-width="3"/>
  <path d="M 92 134 L 104 137 L 104 147 L 92 150 Z" fill="#e2e8f0" stroke="#1e293b" stroke-width="2.5"/>
  <path d="M 104 142 L 232 142" fill="none" stroke="#1e293b" stroke-width="14"/>
  <path d="M 104 142 L 232 142" fill="none" stroke="#fbbf24" stroke-width="8"/>
  <path d="M 104 158 L 146 158 L 146 142 M 220 142 L 236 164 L 236 184 L 118 184" fill="none" stroke="#1e293b" stroke-width="11"/>
  <path d="M 104 158 L 146 158 L 146 142 M 220 142 L 236 164 L 236 184 L 118 184" fill="none" stroke="#f59e0b" stroke-width="6"/>
  <g fill="#fbbf24" stroke="#1e293b" stroke-width="3">
    <rect x="148" y="118" width="18" height="58" rx="4"/>
    <rect x="172" y="118" width="18" height="58" rx="4"/>
    <rect x="196" y="118" width="18" height="58" rx="4"/>
  </g>
  <g stroke="#1e293b" stroke-width="3">
    <line x1="157" y1="118" x2="157" y2="100"/><line x1="181" y1="118" x2="181" y2="100"/><line x1="205" y1="118" x2="205" y2="100"/>
  </g>
  <g fill="#f8fafc" stroke="#1e293b" stroke-width="2.5">
    <rect x="147" y="94" width="20" height="7" rx="3"/><rect x="171" y="94" width="20" height="7" rx="3"/><rect x="195" y="94" width="20" height="7" rx="3"/>
  </g>
  <line x1="134" y1="142" x2="146" y2="142" stroke="#fbbf24" stroke-width="5"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'trumpet');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 358, 'saxophone', 'saxophone', 'サックス', 'sakkusu', '萨克斯', 'study', '#f5f3ff', '#ede9fe', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <path d="M 116 64 L 146 62 L 154 75 L 126 79 Z" fill="#1e293b" stroke="#1e293b" stroke-width="3"/>
  <path d="M 150 71 C 192 58 200 76 186 108" fill="none" stroke="#1e293b" stroke-width="17"/>
  <path d="M 150 71 C 192 58 200 76 186 108" fill="none" stroke="#fbbf24" stroke-width="11"/>
  <path d="M 175 102 C 170 145 174 190 180 214 C 186 244 236 244 246 208 L 260 144" fill="none" stroke="#1e293b" stroke-width="31"/>
  <path d="M 175 102 C 170 145 174 190 180 214 C 186 244 236 244 246 208 L 260 144" fill="none" stroke="#f59e0b" stroke-width="24"/>
  <path d="M 178 108 C 175 150 180 190 186 212" fill="none" stroke="#fde047" stroke-width="6"/>
  <path d="M 236 152 C 242 124 258 102 282 90 L 298 128 C 276 132 264 146 258 166 Z" fill="#fbbf24"/>
  <path d="M 236 152 C 242 124 258 102 282 90 M 298 128 C 276 132 264 146 258 166" fill="none" stroke="#1e293b" stroke-width="3.5"/>
  <ellipse cx="290" cy="109" rx="30" ry="15" transform="rotate(-24 290 109)" fill="#b45309" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M 200 112 L 192 198" stroke="#b45309" stroke-width="4"/>
  <g fill="#f8fafc" stroke="#1e293b" stroke-width="2.5">
    <circle cx="166" cy="122" r="6"/><circle cx="164" cy="140" r="6"/><circle cx="165" cy="158" r="6"/><circle cx="168" cy="176" r="6"/>
  </g>
  <path d="M 226 188 Q 252 188 250 166" fill="none" stroke="#b45309" stroke-width="5"/>
  <path d="M 226 188 Q 252 188 250 166" fill="none" stroke="#fde047" stroke-width="2.5"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'saxophone');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 359, 'xylophone', 'xylophone', '木琴', 'mokkin', '木琴', 'study', '#f5f3ff', '#ede9fe', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <g fill="#94a3b8" stroke="#1e293b" stroke-width="2.5">
    <rect x="90" y="198" width="14" height="36" rx="6"/><rect x="118" y="198" width="14" height="32" rx="6"/><rect x="146" y="198" width="14" height="28" rx="6"/><rect x="174" y="198" width="14" height="25" rx="6"/><rect x="202" y="198" width="14" height="22" rx="6"/><rect x="230" y="198" width="14" height="19" rx="6"/><rect x="258" y="198" width="14" height="16" rx="6"/><rect x="286" y="198" width="14" height="14" rx="6"/>
  </g>
  <polygon points="76,102 304,102 324,206 58,206" fill="#78350f" stroke="#1e293b" stroke-width="3.5"/>
  <polygon points="72,198 312,198 324,212 58,212" fill="#92400e" stroke="#1e293b" stroke-width="3"/>
  <g fill="#f59e0b" stroke="#1e293b" stroke-width="3">
    <rect x="80" y="108" width="22" height="92" rx="4"/>
    <rect x="108" y="112" width="22" height="84" rx="4"/>
    <rect x="136" y="116" width="22" height="76" rx="4"/>
    <rect x="164" y="120" width="22" height="68" rx="4"/>
    <rect x="192" y="124" width="22" height="60" rx="4"/>
    <rect x="220" y="128" width="22" height="52" rx="4"/>
    <rect x="248" y="132" width="22" height="44" rx="4"/>
    <rect x="276" y="136" width="22" height="36" rx="4"/>
  </g>
  <g fill="#78350f">
    <circle cx="91" cy="116" r="2.5"/><circle cx="91" cy="192" r="2.5"/><circle cx="119" cy="120" r="2.5"/><circle cx="119" cy="188" r="2.5"/><circle cx="147" cy="124" r="2.5"/><circle cx="147" cy="184" r="2.5"/><circle cx="175" cy="128" r="2.5"/><circle cx="175" cy="180" r="2.5"/><circle cx="203" cy="132" r="2.5"/><circle cx="203" cy="176" r="2.5"/><circle cx="231" cy="136" r="2.5"/><circle cx="231" cy="172" r="2.5"/><circle cx="259" cy="140" r="2.5"/><circle cx="259" cy="168" r="2.5"/><circle cx="287" cy="144" r="2.5"/><circle cx="287" cy="164" r="2.5"/>
  </g>
  <g stroke="#1e293b" stroke-width="5">
    <line x1="102" y1="118" x2="212" y2="158"/><line x1="294" y1="124" x2="186" y2="164"/>
  </g>
  <g stroke="#b45309" stroke-width="2.5">
    <line x1="102" y1="118" x2="212" y2="158"/><line x1="294" y1="124" x2="186" y2="164"/>
  </g>
  <circle cx="224" cy="163" r="12" fill="#ef4444" stroke="#1e293b" stroke-width="3.5"/>
  <circle cx="174" cy="168" r="12" fill="#3b82f6" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M 326 82 L 326 58 L 340 54 L 340 76" fill="none" stroke="#8b5cf6" stroke-width="3.5"/>
  <ellipse cx="322" cy="83" rx="5.5" ry="4.5" fill="#8b5cf6"/><ellipse cx="336" cy="77" rx="5.5" ry="4.5" fill="#8b5cf6"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'xylophone');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 360, 'recorder', 'recorder', 'リコーダー', 'rikoodaa', '竖笛', 'study', '#f5f3ff', '#ede9fe', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g transform="rotate(14 200 150)" stroke-linecap="round" stroke-linejoin="round">
  <path d="M 190 48 L 210 48 L 213 100 L 187 100 Z" fill="#fef3c7" stroke="#78350f" stroke-width="3.5"/>
  <rect x="192" y="72" width="16" height="20" rx="2" fill="#78350f"/>
  <path d="M 190 90 L 210 90 L 210 98 L 190 98 Z" fill="#fde68a"/>
  <rect x="184" y="100" width="32" height="8" rx="2" fill="#92400e" stroke="#78350f" stroke-width="2.5"/>
  <path d="M 187 108 L 213 108 L 216 188 L 184 188 Z" fill="#fde68a" stroke="#78350f" stroke-width="3.5"/>
  <rect x="182" y="188" width="36" height="8" rx="2" fill="#92400e" stroke="#78350f" stroke-width="2.5"/>
  <path d="M 184 196 L 216 196 L 222 226 Q 200 234 178 226 Z" fill="#fef3c7" stroke="#78350f" stroke-width="3.5"/>
  <ellipse cx="200" cy="228" rx="14" ry="4" fill="#78350f"/>
  <g fill="#451a03">
    <circle cx="200" cy="122" r="3.8"/><circle cx="200" cy="136" r="3.8"/><circle cx="200" cy="150" r="3.8"/><circle cx="200" cy="164" r="3.8"/><circle cx="200" cy="178" r="3.8"/>
    <circle cx="195" cy="206" r="3.2"/><circle cx="205" cy="208" r="3.2"/>
  </g>
  <path d="M 193 110 L 191 184 M 195 54 L 196 68" stroke="#ffffff" stroke-width="2.5"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'recorder');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 361, 'volleyball', 'volleyball', 'バレーボール', 'bareebooru', '排球', 'sport', '#f0f9ff', '#e0f2fe', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g transform="rotate(-20 200 148)" stroke-linecap="round" stroke-linejoin="round">
  <circle cx="200" cy="148" r="88" fill="#ffffff"/>
  <path d="M 117.3 117.9 A 88 88 0 0 1 282.7 117.9 Q 200 138 117.3 117.9 Z" fill="#3b82f6"/>
  <path d="M 117.3 178.1 A 88 88 0 0 0 282.7 178.1 Q 200 158 117.3 178.1 Z" fill="#facc15"/>
  <path d="M 117.3 117.9 A 88 88 0 0 0 117.3 178.1 Q 172 148 117.3 117.9 Z" fill="#facc15"/>
  <path d="M 282.7 117.9 A 88 88 0 0 1 282.7 178.1 Q 228 148 282.7 117.9 Z" fill="#3b82f6"/>
  <g fill="none" stroke="#1e293b" stroke-width="2.5">
    <path d="M 117.3 117.9 Q 200 138 282.7 117.9"/>
    <path d="M 117.3 178.1 Q 200 158 282.7 178.1"/>
    <path d="M 117.3 117.9 Q 172 148 117.3 178.1"/>
    <path d="M 282.7 117.9 Q 228 148 282.7 178.1"/>
    <line x1="200" y1="128" x2="200" y2="168"/>
  </g>
  <circle cx="200" cy="148" r="88" fill="none" stroke="#1e293b" stroke-width="4"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'volleyball');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 362, 'badminton', 'badminton', 'バドミントン', 'badominton', '羽毛球', 'sport', '#f0f9ff', '#e0f2fe', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <g transform="translate(160,102) rotate(-35)">
    <ellipse cx="0" cy="0" rx="58" ry="72" fill="#f8fafc" stroke="#1e293b" stroke-width="10"/>
    <g stroke="#94a3b8" stroke-width="1.8">
      <line x1="-36" y1="-48" x2="36" y2="-48"/><line x1="-45" y1="-32" x2="45" y2="-32"/><line x1="-50" y1="-16" x2="50" y2="-16"/><line x1="-52" y1="0" x2="52" y2="0"/><line x1="-50" y1="16" x2="50" y2="16"/><line x1="-45" y1="32" x2="45" y2="32"/><line x1="-36" y1="48" x2="36" y2="48"/>
      <line x1="-35" y1="-49" x2="-35" y2="49"/><line x1="-17" y1="-63" x2="-17" y2="63"/><line x1="0" y1="-66" x2="0" y2="66"/><line x1="17" y1="-63" x2="17" y2="63"/><line x1="35" y1="-49" x2="35" y2="49"/>
    </g>
    <ellipse cx="0" cy="0" rx="58" ry="72" fill="none" stroke="#ef4444" stroke-width="6"/>
    <path d="M -16 68 L 0 96 L 16 68" fill="none" stroke="#1e293b" stroke-width="5"/>
    <line x1="0" y1="94" x2="0" y2="148" stroke="#64748b" stroke-width="6"/>
    <rect x="-9" y="142" width="18" height="44" rx="5" fill="#1e293b" stroke="#1e293b" stroke-width="2"/>
    <path d="M -8 150 L 8 156 M -8 160 L 8 166 M -8 170 L 8 176" stroke="#f8fafc" stroke-width="2"/>
  </g>
  <g transform="translate(272,88) rotate(28)">
    <path d="M -10 6 L -26 -48 Q -14 -56 -4 -44 L 0 4 Z" fill="#ffffff" stroke="#1e293b" stroke-width="3"/>
    <path d="M 10 6 L 26 -48 Q 14 -56 4 -44 L 0 4 Z" fill="#f1f5f9" stroke="#1e293b" stroke-width="3"/>
    <path d="M -4 4 L -8 -52 Q 0 -60 8 -52 L 4 4 Z" fill="#ffffff" stroke="#1e293b" stroke-width="3"/>
    <path d="M -14 2 L 14 2 L 18 12 L -18 12 Z" fill="#e2e8f0" stroke="#1e293b" stroke-width="3"/>
    <path d="M -18 12 A 18 14 0 0 0 18 12 Z" fill="#fef3c7" stroke="#1e293b" stroke-width="3.5"/>
  </g>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'badminton');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 363, 'pingpong', 'pingpong', '卓球', 'takkyuu', '乒乓球', 'sport', '#f0f9ff', '#e0f2fe', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <path d="M 272 190 Q 292 154 278 118" fill="none" stroke="#94a3b8" stroke-width="3" stroke-dasharray="6 6"/>
  <g transform="translate(176,152) rotate(-28)">
    <rect x="-13" y="48" width="26" height="86" rx="10" fill="#fbbf24" stroke="#1e293b" stroke-width="3.5"/>
    <line x1="-6" y1="60" x2="-6" y2="120" stroke="#d97706" stroke-width="3"/>
    <line x1="6" y1="60" x2="6" y2="120" stroke="#d97706" stroke-width="3"/>
    <ellipse cx="0" cy="0" rx="68" ry="76" fill="#1e293b" stroke="#1e293b" stroke-width="4"/>
    <ellipse cx="0" cy="-4" rx="63" ry="70" fill="#ef4444" stroke="#991b1b" stroke-width="2.5"/>
    <path d="M -40 -44 A 50 54 0 0 1 10 -62" fill="none" stroke="#fca5a5" stroke-width="5"/>
  </g>
  <circle cx="282" cy="106" r="19" fill="#ffffff" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M 268 94 A 18 18 0 0 1 290 92" fill="none" stroke="#e2e8f0" stroke-width="3"/>
  <circle cx="276" cy="99" r="4" fill="#ffffff"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'pingpong');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 364, 'golf', 'golf', 'ゴルフ', 'gorufu', '高尔夫', 'sport', '#f0f9ff', '#e0f2fe', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <ellipse cx="200" cy="218" rx="140" ry="26" fill="#22c55e" stroke="#15803d" stroke-width="3"/>
  <ellipse cx="242" cy="218" rx="17" ry="6" fill="#14532d"/>
  <line x1="242" y1="218" x2="242" y2="62" stroke="#1e293b" stroke-width="5"/>
  <line x1="242" y1="218" x2="242" y2="62" stroke="#f8fafc" stroke-width="2.5"/>
  <polygon points="242,62 304,78 242,96" fill="#ef4444" stroke="#1e293b" stroke-width="3.5"/>
  <line x1="148" y1="206" x2="108" y2="64" stroke="#64748b" stroke-width="5"/>
  <line x1="113" y1="82" x2="104" y2="52" stroke="#1e293b" stroke-width="10"/>
  <path d="M 146 200 L 134 200 C 118 200 110 210 112 223 L 156 223 C 162 214 158 204 146 200 Z" fill="#3b82f6" stroke="#1e293b" stroke-width="3.5"/>
  <line x1="150" y1="204" x2="154" y2="219" stroke="#bfdbfe" stroke-width="3"/>
  <line x1="172" y1="228" x2="172" y2="214" stroke="#fbbf24" stroke-width="4"/>
  <circle cx="172" cy="202" r="13" fill="#ffffff" stroke="#1e293b" stroke-width="3"/>
  <g fill="#cbd5e1"><circle cx="168" cy="198" r="1.4"/><circle cx="175" cy="197" r="1.4"/><circle cx="171" cy="204" r="1.4"/><circle cx="178" cy="203" r="1.4"/></g>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'golf');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 365, 'bowling', 'bowling', 'ボウリング', 'bouringu', '保龄球', 'sport', '#f0f9ff', '#e0f2fe', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <g transform="translate(248,132)">
    <path d="M -13 0 C -13 22 -24 34 -24 66 C -24 92 -14 104 0 104 C 14 104 24 92 24 66 C 24 34 13 22 13 0 C 13 -12 8 -20 0 -20 C -8 -20 -13 -12 -13 0 Z" fill="#ffffff" stroke="#1e293b" stroke-width="3.5"/>
    <path d="M -12 16 L 12 16 L 13 24 L -13 24 Z M -14 30 L 14 30 L 15 37 L -15 37 Z" fill="#ef4444"/>
  </g>
  <g transform="translate(296,144) rotate(10)">
    <path d="M -11 0 C -11 18 -21 30 -21 56 C -21 78 -12 90 0 90 C 12 90 21 78 21 56 C 21 30 11 18 11 0 C 11 -11 7 -18 0 -18 C -7 -18 -11 -11 -11 0 Z" fill="#f8fafc" stroke="#1e293b" stroke-width="3.5"/>
    <path d="M -10 14 L 10 14 L 11 21 L -11 21 Z M -12 26 L 12 26 L 13 33 L -13 33 Z" fill="#ef4444"/>
  </g>
  <g transform="translate(204,150) rotate(-8)">
    <path d="M -11 0 C -11 18 -21 30 -21 56 C -21 78 -12 90 0 90 C 12 90 21 78 21 56 C 21 30 11 18 11 0 C 11 -11 7 -18 0 -18 C -7 -18 -11 -11 -11 0 Z" fill="#ffffff" stroke="#1e293b" stroke-width="3.5"/>
    <path d="M -10 14 L 10 14 L 11 21 L -11 21 Z M -12 26 L 12 26 L 13 33 L -13 33 Z" fill="#ef4444"/>
  </g>
  <circle cx="150" cy="186" r="58" fill="#6d28d9" stroke="#1e293b" stroke-width="4"/>
  <path d="M 114 150 A 44 44 0 0 1 152 132" fill="none" stroke="#a78bfa" stroke-width="6"/>
  <circle cx="168" cy="164" r="6.5" fill="#1e293b"/><circle cx="184" cy="172" r="6.5" fill="#1e293b"/><circle cx="163" cy="182" r="7.5" fill="#1e293b"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'bowling');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 366, 'rugby', 'rugby', 'ラグビー', 'ragubii', '橄榄球', 'sport', '#f0f9ff', '#e0f2fe', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g transform="rotate(-26 200 150)" stroke-linecap="round" stroke-linejoin="round">
  <path d="M 66 150 C 110 72 290 72 334 150 C 290 228 110 228 66 150 Z" fill="#92400e" stroke="#1e293b" stroke-width="4"/>
  <path d="M 84 122 C 120 82 168 80 200 84 L 200 216 C 168 220 120 218 84 178 C 104 162 104 138 84 122 Z" fill="#78350f" opacity=".45"/>
  <path d="M 100 112 C 114 106 126 104 138 103 L 138 197 C 126 196 114 194 100 188 C 114 166 114 134 100 112 Z" fill="#ffffff" stroke="#1e293b" stroke-width="2.5"/>
  <path d="M 300 112 C 286 106 274 104 262 103 L 262 197 C 274 196 286 194 300 188 C 286 166 286 134 300 112 Z" fill="#ffffff" stroke="#1e293b" stroke-width="2.5"/>
  <path d="M 148 150 L 252 150" stroke="#fef3c7" stroke-width="4"/>
  <g stroke="#ffffff" stroke-width="4.5">
    <line x1="162" y1="140" x2="162" y2="160"/><line x1="177" y1="138" x2="177" y2="162"/><line x1="192" y1="137" x2="192" y2="163"/><line x1="207" y1="137" x2="207" y2="163"/><line x1="222" y1="138" x2="222" y2="162"/><line x1="237" y1="140" x2="237" y2="160"/>
  </g>
  <path d="M 138 104 Q 200 88 262 104" fill="none" stroke="#b45309" stroke-width="2.5"/>
  <path d="M 138 196 Q 200 212 262 196" fill="none" stroke="#b45309" stroke-width="2.5"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'rugby');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 367, 'skiing', 'skiing', 'スキー', 'sukii', '滑雪', 'sport', '#f0f9ff', '#e0f2fe', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <ellipse cx="200" cy="238" rx="125" ry="14" fill="#e0f2fe"/>
  <g transform="rotate(-18 200 150)">
    <path d="M 164 228 L 164 76 Q 164 48 180 48 Q 192 48 190 74 L 184 228 Z" fill="#ef4444" stroke="#1e293b" stroke-width="3.5"/>
    <path d="M 204 228 L 204 76 Q 204 48 220 48 Q 232 48 230 74 L 224 228 Z" fill="#3b82f6" stroke="#1e293b" stroke-width="3.5"/>
    <rect x="158" y="138" width="32" height="22" rx="4" fill="#1e293b"/>
    <rect x="198" y="138" width="32" height="22" rx="4" fill="#1e293b"/>
    <line x1="172" y1="84" x2="172" y2="126" stroke="#fca5a5" stroke-width="4"/>
    <line x1="212" y1="84" x2="212" y2="126" stroke="#93c5fd" stroke-width="4"/>
    <line x1="136" y1="70" x2="136" y2="232" stroke="#64748b" stroke-width="4.5"/>
    <line x1="254" y1="70" x2="254" y2="232" stroke="#64748b" stroke-width="4.5"/>
    <rect x="128" y="58" width="16" height="24" rx="6" fill="#f59e0b" stroke="#1e293b" stroke-width="3"/>
    <rect x="246" y="58" width="16" height="24" rx="6" fill="#f59e0b" stroke="#1e293b" stroke-width="3"/>
    <ellipse cx="136" cy="208" rx="11" ry="4" fill="#f8fafc" stroke="#1e293b" stroke-width="2.5"/>
    <ellipse cx="254" cy="208" rx="11" ry="4" fill="#f8fafc" stroke="#1e293b" stroke-width="2.5"/>
  </g>
  <path d="M 86 66 L 92 66 M 89 63 L 89 69" stroke="#38bdf8" stroke-width="3"/>
  <circle cx="312" cy="102" r="4" fill="#bae6fd"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'skiing');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 368, 'skating', 'skating', 'スケート', 'sukeeto', '滑冰', 'sport', '#f0f9ff', '#e0f2fe', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <path d="M 138 208 L 138 222 M 254 208 L 254 222" stroke="#64748b" stroke-width="8"/>
  <path d="M 112 232 C 120 222 132 222 144 222 L 254 222 C 282 222 298 214 304 202 C 308 216 296 232 268 232 L 122 232 Z" fill="#e2e8f0" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M 296 206 L 306 212 M 292 212 L 302 218" stroke="#1e293b" stroke-width="3"/>
  <path d="M 112 204 L 112 118 C 112 92 122 74 146 72 C 170 70 186 88 192 114 L 206 148 C 230 152 262 156 282 168 C 296 176 302 188 298 204 Z" fill="#ffffff" stroke="#1e293b" stroke-width="4"/>
  <path d="M 112 186 L 298 186 L 298 204 L 112 204 Z" fill="#e2e8f0"/>
  <path d="M 112 118 L 192 114 L 184 134 L 112 138 Z" fill="#f1f5f9" stroke="#1e293b" stroke-width="3"/>
  <path d="M 130 146 L 176 138 M 130 158 L 182 150 M 132 170 L 188 162" stroke="#94a3b8" stroke-width="3.5"/>
  <path d="M 146 142 L 164 168 M 164 142 L 146 168 M 152 158 L 172 182" stroke="#3b82f6" stroke-width="2.8"/>
  <path d="M 206 148 C 196 168 194 184 196 204" fill="none" stroke="#cbd5e1" stroke-width="3"/>
  <path d="M 122 84 C 134 78 152 78 162 84" fill="none" stroke="#ffffff" stroke-width="4"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'skating');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 369, 'skateboard', 'skateboard', 'スケボー', 'sukeboo', '滑板', 'sport', '#f0f9ff', '#e0f2fe', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g transform="rotate(-8 200 150)" stroke-linecap="round" stroke-linejoin="round">
  <path d="M 74 128 C 88 128 94 136 110 138 L 290 138 C 306 136 312 128 326 128 C 334 128 336 138 326 146 C 316 154 304 154 290 154 L 110 154 C 96 154 84 154 74 146 C 64 138 66 128 74 128 Z" fill="#f59e0b" stroke="#1e293b" stroke-width="4"/>
  <path d="M 80 132 C 92 132 98 142 114 142 L 286 142 C 302 142 308 132 320 132" fill="none" stroke="#ef4444" stroke-width="7"/>
  <rect x="108" y="154" width="26" height="12" rx="3" fill="#94a3b8" stroke="#1e293b" stroke-width="3"/>
  <rect x="266" y="154" width="26" height="12" rx="3" fill="#94a3b8" stroke="#1e293b" stroke-width="3"/>
  <line x1="98" y1="168" x2="138" y2="168" stroke="#64748b" stroke-width="6"/>
  <line x1="262" y1="168" x2="302" y2="168" stroke="#64748b" stroke-width="6"/>
  <g fill="#f8fafc" stroke="#1e293b" stroke-width="3.5">
    <circle cx="104" cy="176" r="15"/><circle cx="134" cy="176" r="15"/>
    <circle cx="268" cy="176" r="15"/><circle cx="298" cy="176" r="15"/>
  </g>
  <circle cx="104" cy="176" r="5.5" fill="#3b82f6"/><circle cx="134" cy="176" r="5.5" fill="#3b82f6"/>
  <circle cx="268" cy="176" r="5.5" fill="#3b82f6"/><circle cx="298" cy="176" r="5.5" fill="#3b82f6"/>
  <path d="M 88 204 L 312 204" stroke="#cbd5e1" stroke-width="3" stroke-dasharray="10 8"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'skateboard');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 370, 'surfing', 'surfing', 'サーフィン', 'saafin', '冲浪', 'sport', '#f0f9ff', '#e0f2fe', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <path d="M 62 224 C 92 160 152 92 232 78 C 296 66 336 106 326 152 C 320 120 286 110 262 126 C 238 142 248 184 292 196 C 322 204 338 218 342 230 L 62 230 Z" fill="#0284c7" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M 232 78 C 296 66 336 106 326 152 C 320 120 286 110 262 126 C 256 106 246 90 232 78 Z" fill="#38bdf8"/>
  <path d="M 238 76 C 282 66 324 90 330 132 C 336 116 348 112 354 122 C 342 124 338 134 334 146 C 326 108 292 84 252 88 C 228 90 204 104 186 122 C 200 100 218 82 238 76 Z" fill="#ffffff" stroke="#1e293b" stroke-width="3"/>
  <circle cx="344" cy="98" r="6" fill="#ffffff" stroke="#1e293b" stroke-width="2.5"/>
  <circle cx="318" cy="66" r="4.5" fill="#ffffff" stroke="#1e293b" stroke-width="2"/>
  <g transform="translate(188,166) rotate(-18)">
    <path d="M -86 0 C -60 -22 60 -22 86 0 C 60 22 -60 22 -86 0 Z" fill="#f8fafc" stroke="#1e293b" stroke-width="3.5"/>
    <path d="M -78 0 L 78 0" stroke="#f97316" stroke-width="6"/>
    <path d="M 40 12 L 52 24 L 56 10 Z" fill="#f97316" stroke="#1e293b" stroke-width="2.5"/>
  </g>
  <path d="M 72 230 Q 110 214 150 230 T 230 230 T 310 230" fill="none" stroke="#e0f2fe" stroke-width="5"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'surfing');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 371, 'fishing', 'fishing', '釣り', 'tsuri', '钓鱼', 'sport', '#f0f9ff', '#e0f2fe', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <path d="M 168 224 Q 184 214 200 224 T 232 224 T 264 224 T 296 224 T 328 224 T 356 224 L 356 248 L 168 248 Z" fill="#38bdf8" stroke="#0284c7" stroke-width="2.5"/>
  <path d="M 292 60 C 292 112 268 156 256 196" fill="none" stroke="#475569" stroke-width="2"/>
  <path d="M 68 234 L 122 182" stroke="#1e293b" stroke-width="11"/>
  <path d="M 118 186 Q 206 118 292 60" fill="none" stroke="#1e293b" stroke-width="7"/>
  <path d="M 118 186 Q 206 118 292 60" fill="none" stroke="#b45309" stroke-width="4"/>
  <circle cx="292" cy="60" r="5" fill="#f8fafc" stroke="#1e293b" stroke-width="2.5"/>
  <circle cx="206" cy="126" r="4.5" fill="#f8fafc" stroke="#1e293b" stroke-width="2.5"/>
  <circle cx="146" cy="166" r="5" fill="#f8fafc" stroke="#1e293b" stroke-width="2.5"/>
  <line x1="108" y1="194" x2="96" y2="180" stroke="#1e293b" stroke-width="5"/>
  <circle cx="114" cy="204" r="20" fill="#f59e0b" stroke="#1e293b" stroke-width="3.5"/>
  <circle cx="114" cy="204" r="9" fill="#fef3c7" stroke="#1e293b" stroke-width="2.5"/>
  <line x1="126" y1="216" x2="138" y2="228" stroke="#1e293b" stroke-width="4"/>
  <circle cx="140" cy="230" r="5" fill="#ef4444" stroke="#1e293b" stroke-width="2.5"/>
  <path d="M 248 196 A 8 8 0 0 1 264 196 L 256 208 Z" fill="#ef4444" stroke="#1e293b" stroke-width="2.5"/>
  <path d="M 248 196 L 256 208 L 264 196 A 8 8 0 0 1 248 196 Z" fill="#ffffff" opacity=".85"/>
  <ellipse cx="256" cy="210" rx="22" ry="5" fill="none" stroke="#ffffff" stroke-width="2.5"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'fishing');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 372, 'camping', 'camping', 'キャンプ', 'kyanpu', '露营', 'sport', '#f0f9ff', '#e0f2fe', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <ellipse cx="196" cy="232" rx="146" ry="16" fill="#86efac"/>
  <polygon points="168,84 248,102 304,226 228,226" fill="#ea580c" stroke="#1e293b" stroke-width="3.5"/>
  <polygon points="168,84 92,226 228,226" fill="#f97316" stroke="#1e293b" stroke-width="4"/>
  <polygon points="168,134 136,226 200,226" fill="#7c2d12" stroke="#1e293b" stroke-width="3"/>
  <polygon points="168,134 168,226 200,226" fill="#431407"/>
  <path d="M 168 84 L 168 72 M 168 84 L 74 234 M 168 84 L 248 234" fill="none" stroke="#1e293b" stroke-width="2.5"/>
  <line x1="70" y1="228" x2="78" y2="240" stroke="#78350f" stroke-width="4"/>
  <line x1="244" y1="228" x2="252" y2="240" stroke="#78350f" stroke-width="4"/>
  <g transform="translate(296,212)">
    <line x1="-24" y1="16" x2="24" y2="26" stroke="#78350f" stroke-width="9"/>
    <line x1="-24" y1="26" x2="24" y2="16" stroke="#92400e" stroke-width="9"/>
    <path d="M 0 16 C -20 8 -18 -10 -6 -24 C -4 -12 2 -12 4 -28 C 18 -14 22 4 0 16 Z" fill="#ef4444" stroke="#1e293b" stroke-width="3"/>
    <path d="M 0 15 C -10 10 -9 -2 -2 -12 C 2 -6 6 -4 6 4 C 6 10 4 13 0 15 Z" fill="#facc15"/>
    <circle cx="-10" cy="-36" r="3" fill="#f97316"/><circle cx="10" cy="-44" r="2.5" fill="#ef4444"/>
  </g>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'camping');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 373, 'hiking', 'hiking', 'ハイキング', 'haikingu', '徒步', 'sport', '#f0f9ff', '#e0f2fe', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <path d="M 86 238 L 136 172 L 176 238 Z" fill="#cbd5e1" opacity=".7"/>
  <path d="M 278 78 L 302 236 M 298 82 L 270 236" stroke="#1e293b" stroke-width="7"/>
  <path d="M 278 78 L 302 236 M 298 82 L 270 236" stroke="#64748b" stroke-width="4"/>
  <rect x="266" y="64" width="18" height="34" rx="7" transform="rotate(-10 275 81)" fill="#1e293b"/>
  <rect x="288" y="68" width="18" height="34" rx="7" transform="rotate(8 297 85)" fill="#1e293b"/>
  <path d="M 276 88 C 258 96 266 112 280 106 M 298 92 C 314 102 306 116 292 110" fill="none" stroke="#ef4444" stroke-width="3"/>
  <rect x="106" y="212" width="146" height="30" rx="15" fill="#fbbf24" stroke="#1e293b" stroke-width="3.5"/>
  <circle cx="121" cy="227" r="9" fill="#f59e0b" stroke="#1e293b" stroke-width="2.5"/>
  <rect x="118" y="98" width="126" height="122" rx="26" fill="#14b8a6" stroke="#1e293b" stroke-width="4"/>
  <rect x="128" y="68" width="106" height="44" rx="16" fill="#0d9488" stroke="#1e293b" stroke-width="4"/>
  <rect x="134" y="148" width="94" height="62" rx="14" fill="#f97316" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M 144 162 L 218 162" stroke="#1e293b" stroke-width="3"/>
  <rect x="172" y="158" width="18" height="8" rx="2" fill="#f8fafc" stroke="#1e293b" stroke-width="2"/>
  <path d="M 120 122 L 102 142 L 106 192 L 120 198 M 242 122 L 258 142 L 254 192 L 242 198" fill="#0f766e" stroke="#1e293b" stroke-width="3.5"/>
  <rect x="156" y="112" width="48" height="18" rx="4" fill="#99f6e4" stroke="#1e293b" stroke-width="2.5"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'hiking');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 374, 'medal', 'medal', 'メダル', 'medaru', '奖牌', 'sport', '#f0f9ff', '#e0f2fe', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <polygon points="132,44 164,44 200,128 178,140" fill="#ef4444" stroke="#1e293b" stroke-width="3"/>
  <polygon points="236,44 268,44 222,140 200,128" fill="#ef4444" stroke="#1e293b" stroke-width="3"/>
  <polygon points="144,44 152,44 190,134 184,137" fill="#ffffff"/>
  <polygon points="248,44 256,44 216,137 210,134" fill="#3b82f6"/>
  <rect x="128" y="36" width="42" height="14" rx="5" fill="#1e293b"/>
  <rect x="230" y="36" width="42" height="14" rx="5" fill="#1e293b"/>
  <circle cx="200" cy="132" r="11" fill="none" stroke="#b45309" stroke-width="6"/>
  <circle cx="200" cy="132" r="11" fill="none" stroke="#fbbf24" stroke-width="3"/>
  <circle cx="200" cy="184" r="58" fill="#f59e0b" stroke="#1e293b" stroke-width="4"/>
  <circle cx="200" cy="184" r="58" fill="none" stroke="#fbbf24" stroke-width="3"/>
  <circle cx="200" cy="184" r="46" fill="#fbbf24" stroke="#b45309" stroke-width="2.5"/>
  <polygon points="200,152 209,173 232,175 214,190 220,213 200,200 180,213 186,190 168,175 191,173" fill="#fef08a" stroke="#b45309" stroke-width="3"/>
  <path d="M 164 156 A 46 46 0 0 1 194 139" fill="none" stroke="#fef9c3" stroke-width="4"/>
  <path d="M 282 132 L 286 122 L 290 132 L 300 136 L 290 140 L 286 150 L 282 140 L 272 136 Z" fill="#fbbf24"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'medal');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 375, 'jump_rope', 'jump_rope', '縄跳び', 'nawatobi', '跳绳', 'sport', '#f0f9ff', '#e0f2fe', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <path d="M 94 120 C 42 176 88 238 200 238 C 312 238 358 176 306 120" fill="none" stroke="#1e293b" stroke-width="9"/>
  <path d="M 94 120 C 42 176 88 238 200 238 C 312 238 358 176 306 120" fill="none" stroke="#ef4444" stroke-width="5"/>
  <path d="M 138 206 Q 200 224 262 206" fill="none" stroke="#94a3b8" stroke-width="3" stroke-dasharray="7 7"/>
  <g transform="translate(86,100) rotate(22)">
    <rect x="-10" y="-42" width="20" height="58" rx="9" fill="#3b82f6" stroke="#1e293b" stroke-width="3.5"/>
    <rect x="-11" y="12" width="22" height="12" rx="4" fill="#1e293b"/>
    <line x1="-4" y1="-32" x2="-4" y2="4" stroke="#93c5fd" stroke-width="3"/>
  </g>
  <g transform="translate(314,100) rotate(-22)">
    <rect x="-10" y="-42" width="20" height="58" rx="9" fill="#3b82f6" stroke="#1e293b" stroke-width="3.5"/>
    <rect x="-11" y="12" width="22" height="12" rx="4" fill="#1e293b"/>
    <line x1="-4" y1="-32" x2="-4" y2="4" stroke="#93c5fd" stroke-width="3"/>
  </g>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'jump_rope');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 376, 'wardrobe', 'wardrobe', 'クローゼット', 'kuroozetto', '衣柜', 'home', '#eff6ff', '#dbeafe', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <rect x="114" y="228" width="20" height="14" rx="3" fill="#78350f" stroke="#1e293b" stroke-width="3"/>
  <rect x="266" y="228" width="20" height="14" rx="3" fill="#78350f" stroke="#1e293b" stroke-width="3"/>
  <rect x="100" y="50" width="200" height="182" rx="5" fill="#b45309" stroke="#1e293b" stroke-width="4"/>
  <rect x="90" y="40" width="220" height="16" rx="5" fill="#92400e" stroke="#1e293b" stroke-width="4"/>
  <rect x="110" y="64" width="86" height="150" rx="3" fill="#f59e0b" stroke="#1e293b" stroke-width="3"/>
  <rect x="204" y="64" width="86" height="150" rx="3" fill="#f59e0b" stroke="#1e293b" stroke-width="3"/>
  <rect x="122" y="78" width="62" height="122" rx="3" fill="#fbbf24" stroke="#d97706" stroke-width="3"/>
  <rect x="216" y="78" width="62" height="122" rx="3" fill="#fbbf24" stroke="#d97706" stroke-width="3"/>
  <rect x="184" y="122" width="7" height="36" rx="3.5" fill="#1e293b"/>
  <rect x="209" y="122" width="7" height="36" rx="3.5" fill="#1e293b"/>
  <rect x="98" y="214" width="204" height="18" rx="3" fill="#92400e" stroke="#1e293b" stroke-width="3.5"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'wardrobe');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 377, 'shelf', 'shelf', '棚', 'tana', '置物架', 'home', '#eff6ff', '#dbeafe', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <rect x="102" y="48" width="10" height="194" rx="3" fill="#334155" stroke="#1e293b" stroke-width="3"/>
  <rect x="288" y="48" width="10" height="194" rx="3" fill="#334155" stroke="#1e293b" stroke-width="3"/>
  <g fill="#f59e0b" stroke="#1e293b" stroke-width="3.5">
    <rect x="96" y="98" width="208" height="12" rx="3"/>
    <rect x="96" y="154" width="208" height="12" rx="3"/>
    <rect x="96" y="210" width="208" height="12" rx="3"/>
  </g>
  <path d="M 128 96 L 128 72 L 154 72 L 154 96 Z" fill="#ea580c" stroke="#1e293b" stroke-width="3"/>
  <path d="M 141 72 C 124 58 126 46 134 46 C 142 46 142 58 142 62 C 144 50 156 46 160 52 C 164 60 152 68 141 72 Z" fill="#22c55e" stroke="#15803d" stroke-width="2.5"/>
  <rect x="208" y="68" width="66" height="28" rx="3" fill="#5eead4" stroke="#1e293b" stroke-width="3"/>
  <rect x="216" y="76" width="22" height="6" rx="2" fill="#0f766e"/>
  <g stroke="#1e293b" stroke-width="2.5">
    <rect x="122" y="116" width="16" height="38" fill="#ef4444"/>
    <rect x="140" y="112" width="15" height="42" fill="#3b82f6"/>
    <rect x="157" y="118" width="15" height="36" fill="#a855f7"/>
    <rect x="174" y="114" width="16" height="40" transform="rotate(10 182 154)" fill="#fbbf24"/>
  </g>
  <rect x="232" y="114" width="44" height="40" rx="3" fill="#f8fafc" stroke="#1e293b" stroke-width="3"/>
  <polygon points="238,148 252,130 262,140 270,128 270,148" fill="#38bdf8"/>
  <rect x="118" y="176" width="84" height="34" rx="5" fill="#d97706" stroke="#1e293b" stroke-width="3"/>
  <path d="M 118 186 L 202 186 M 118 196 L 202 196 M 134 176 L 134 210 M 160 176 L 160 210 M 186 176 L 186 210" stroke="#92400e" stroke-width="2"/>
  <rect x="228" y="172" width="54" height="38" rx="3" fill="#fda4af" stroke="#1e293b" stroke-width="3"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'shelf');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 378, 'curtain', 'curtain', 'カーテン', 'kaaten', '窗帘', 'home', '#eff6ff', '#dbeafe', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <rect x="114" y="60" width="172" height="160" rx="4" fill="#bae6fd" stroke="#1e293b" stroke-width="4"/>
  <line x1="200" y1="60" x2="200" y2="220" stroke="#f8fafc" stroke-width="6"/>
  <line x1="114" y1="138" x2="286" y2="138" stroke="#f8fafc" stroke-width="6"/>
  <circle cx="160" cy="96" r="14" fill="#fde047" opacity=".8"/>
  <rect x="102" y="218" width="196" height="12" rx="3" fill="#f8fafc" stroke="#1e293b" stroke-width="3.5"/>
  <line x1="84" y1="48" x2="316" y2="48" stroke="#78350f" stroke-width="7"/>
  <circle cx="82" cy="48" r="7" fill="#f59e0b" stroke="#1e293b" stroke-width="3"/>
  <circle cx="318" cy="48" r="7" fill="#f59e0b" stroke="#1e293b" stroke-width="3"/>
  <path d="M 100 52 L 194 52 C 178 88 158 112 146 138 C 158 164 170 194 176 228 L 108 228 C 112 190 122 162 134 138 C 120 112 108 82 100 52 Z" fill="#14b8a6" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M 300 52 L 206 52 C 222 88 242 112 254 138 C 242 164 230 194 224 228 L 292 228 C 288 190 278 162 266 138 C 280 112 292 82 300 52 Z" fill="#14b8a6" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M 122 54 C 128 86 138 112 140 136 C 132 164 126 194 124 226 M 154 54 C 156 86 152 112 144 136 C 150 164 156 194 160 226" fill="none" stroke="#0f766e" stroke-width="3"/>
  <path d="M 278 54 C 272 86 262 112 260 136 C 268 164 274 194 276 226 M 246 54 C 244 86 248 112 256 136 C 250 164 244 194 240 226" fill="none" stroke="#0f766e" stroke-width="3"/>
  <rect x="128" y="130" width="24" height="14" rx="4" fill="#fbbf24" stroke="#1e293b" stroke-width="2.5"/>
  <rect x="248" y="130" width="24" height="14" rx="4" fill="#fbbf24" stroke="#1e293b" stroke-width="2.5"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'curtain');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 379, 'carpet', 'carpet', 'カーペット', 'kaapetto', '地毯', 'home', '#eff6ff', '#dbeafe', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <g stroke="#b91c1c" stroke-width="3">
    <line x1="70" y1="224" x2="66" y2="236"/><line x1="86" y1="224" x2="82" y2="236"/><line x1="102" y1="224" x2="98" y2="236"/><line x1="118" y1="224" x2="114" y2="236"/><line x1="134" y1="224" x2="130" y2="236"/><line x1="150" y1="224" x2="146" y2="236"/><line x1="166" y1="224" x2="162" y2="236"/><line x1="182" y1="224" x2="178" y2="236"/><line x1="198" y1="224" x2="194" y2="236"/><line x1="214" y1="224" x2="210" y2="236"/><line x1="230" y1="224" x2="226" y2="236"/><line x1="246" y1="224" x2="242" y2="236"/><line x1="262" y1="224" x2="258" y2="236"/><line x1="278" y1="224" x2="274" y2="236"/><line x1="294" y1="224" x2="290" y2="236"/><line x1="310" y1="224" x2="306" y2="236"/><line x1="326" y1="224" x2="322" y2="236"/>
  </g>
  <polygon points="112,80 288,80 336,224 64,224" fill="#dc2626" stroke="#1e293b" stroke-width="4"/>
  <polygon points="124,92 276,92 314,212 86,212" fill="#ef4444" stroke="#fde68a" stroke-width="5"/>
  <polygon points="200,114 248,152 200,192 152,152" fill="#fbbf24" stroke="#1e293b" stroke-width="3"/>
  <polygon points="200,130 226,152 200,175 174,152" fill="#14b8a6" stroke="#1e293b" stroke-width="2.5"/>
  <polygon points="118,108 134,120 122,132 106,120" fill="#fde68a"/>
  <polygon points="282,108 294,120 278,132 266,120" fill="#fde68a"/>
  <polygon points="104,190 118,178 130,192 114,202" fill="#fde68a"/>
  <polygon points="296,190 282,178 270,192 286,202" fill="#fde68a"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'carpet');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 380, 'cushion', 'cushion', 'クッション', 'kusshon', '靠垫', 'home', '#eff6ff', '#dbeafe', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <path d="M 118 72 Q 200 90 282 72 Q 264 148 282 224 Q 200 206 118 224 Q 136 148 118 72 Z" fill="#fb7185" stroke="#1e293b" stroke-width="4"/>
  <path d="M 132 86 Q 200 101 268 86 Q 254 148 268 210 Q 200 196 132 210 Q 146 148 132 86 Z" fill="none" stroke="#fda4af" stroke-width="3" stroke-dasharray="7 5"/>
  <circle cx="200" cy="148" r="9" fill="#e11d48" stroke="#1e293b" stroke-width="3"/>
  <path d="M 192 140 L 178 126 M 208 140 L 222 126 M 192 156 L 178 170 M 208 156 L 222 170" stroke="#be123c" stroke-width="3"/>
  <path d="M 140 80 Q 200 94 260 80" fill="none" stroke="#fecdd3" stroke-width="5"/>
  <circle cx="116" cy="70" r="5" fill="#e11d48"/><circle cx="284" cy="70" r="5" fill="#e11d48"/><circle cx="116" cy="226" r="5" fill="#e11d48"/><circle cx="284" cy="226" r="5" fill="#e11d48"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'cushion');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 381, 'hanger', 'hanger', 'ハンガー', 'hangaa', '衣架', 'home', '#eff6ff', '#dbeafe', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <path d="M 200 102 L 200 78 C 200 54 234 54 234 74 C 234 88 222 92 214 88" fill="none" stroke="#1e293b" stroke-width="9"/>
  <path d="M 200 102 L 200 78 C 200 54 234 54 234 74 C 234 88 222 92 214 88" fill="none" stroke="#cbd5e1" stroke-width="5"/>
  <path d="M 200 98 L 82 176 Q 70 186 86 192 L 314 192 Q 330 186 318 176 Z" fill="#f59e0b" stroke="#1e293b" stroke-width="4"/>
  <line x1="88" y1="192" x2="312" y2="192" stroke="#1e293b" stroke-width="12"/>
  <line x1="88" y1="192" x2="312" y2="192" stroke="#b45309" stroke-width="7"/>
  <path d="M 116 168 Q 128 172 140 162 M 260 162 Q 272 172 284 168" fill="none" stroke="#b45309" stroke-width="3"/>
  <path d="M 174 120 L 200 104 L 226 120" fill="none" stroke="#fde68a" stroke-width="4"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'hanger');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 382, 'iron', 'iron', 'アイロン', 'airon', '熨斗', 'home', '#eff6ff', '#dbeafe', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <path d="M 314 186 C 342 186 346 214 332 230" fill="none" stroke="#1e293b" stroke-width="4"/>
  <path d="M 112 92 Q 102 78 114 64 M 136 88 Q 126 74 138 58 M 160 90 Q 150 78 160 64" fill="none" stroke="#94a3b8" stroke-width="3.5"/>
  <path d="M 156 140 L 162 98 Q 164 84 180 84 L 268 84 Q 284 84 286 98 L 292 140 L 260 140 L 256 112 L 188 112 L 184 140 Z" fill="#1e293b" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M 86 194 C 110 158 160 140 224 140 L 292 140 Q 312 140 314 162 L 316 194 Z" fill="#38bdf8" stroke="#1e293b" stroke-width="4"/>
  <path d="M 108 182 C 132 160 168 152 210 152 L 232 152 L 226 182 Z" fill="#bae6fd" stroke="#0284c7" stroke-width="2.5"/>
  <circle cx="268" cy="168" r="15" fill="#f8fafc" stroke="#1e293b" stroke-width="3"/>
  <line x1="268" y1="168" x2="276" y2="158" stroke="#ef4444" stroke-width="3.5"/>
  <path d="M 68 194 L 316 194 L 322 210 L 82 210 Q 68 208 68 194 Z" fill="#cbd5e1" stroke="#1e293b" stroke-width="4"/>
  <line x1="80" y1="204" x2="318" y2="204" stroke="#64748b" stroke-width="3"/>
  <circle cx="116" cy="201" r="2.2" fill="#475569"/><circle cx="134" cy="201" r="2.2" fill="#475569"/><circle cx="152" cy="201" r="2.2" fill="#475569"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'iron');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 383, 'dryer', 'dryer', 'ドライヤー', 'doraiyaa', '吹风机', 'home', '#eff6ff', '#dbeafe', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <path d="M 38 98 Q 52 106 38 118 M 34 122 Q 52 128 38 142" fill="none" stroke="#38bdf8" stroke-width="4"/>
  <path d="M 162 236 C 162 250 200 244 206 232" fill="none" stroke="#1e293b" stroke-width="4"/>
  <path d="M 158 158 L 186 162 L 174 230 Q 170 242 152 238 L 144 234 Z" fill="#ec4899" stroke="#1e293b" stroke-width="4"/>
  <rect x="156" y="184" width="16" height="10" rx="3" fill="#f8fafc" stroke="#1e293b" stroke-width="2"/>
  <rect x="153" y="200" width="16" height="10" rx="3" fill="#fbbf24" stroke="#1e293b" stroke-width="2"/>
  <path d="M 96 82 L 212 82 C 246 82 266 100 266 124 C 266 148 246 164 212 164 L 96 164 Q 86 122 96 82 Z" fill="#ec4899" stroke="#1e293b" stroke-width="4"/>
  <path d="M 104 94 L 196 94" stroke="#f9a8d4" stroke-width="5"/>
  <rect x="64" y="94" width="34" height="56" rx="6" fill="#be185d" stroke="#1e293b" stroke-width="4"/>
  <circle cx="254" cy="123" r="35" fill="#be185d" stroke="#1e293b" stroke-width="4"/>
  <circle cx="254" cy="123" r="24" fill="none" stroke="#1e293b" stroke-width="2.5"/>
  <circle cx="254" cy="123" r="13" fill="none" stroke="#1e293b" stroke-width="2.5"/>
  <circle cx="254" cy="123" r="4" fill="#1e293b"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'dryer');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 384, 'fan', 'fan', '扇風機', 'senpuuki', '电风扇', 'home', '#eff6ff', '#dbeafe', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <path d="M 68 96 Q 52 126 68 156 M 332 96 Q 348 126 332 156" fill="none" stroke="#38bdf8" stroke-width="4"/>
  <ellipse cx="200" cy="234" rx="74" ry="13" fill="#64748b" stroke="#1e293b" stroke-width="4"/>
  <ellipse cx="200" cy="230" rx="52" ry="6" fill="#94a3b8"/>
  <rect x="184" y="180" width="32" height="52" rx="7" fill="#cbd5e1" stroke="#1e293b" stroke-width="3.5"/>
  <rect x="174" y="182" width="52" height="18" rx="5" fill="#94a3b8" stroke="#1e293b" stroke-width="3"/>
  <circle cx="188" cy="191" r="3.5" fill="#1e293b"/><circle cx="200" cy="191" r="3.5" fill="#1e293b"/><circle cx="212" cy="191" r="3.5" fill="#1e293b"/>
  <circle cx="200" cy="120" r="80" fill="#f8fafc" stroke="#1e293b" stroke-width="4"/>
  <g fill="#38bdf8" stroke="#0369a1" stroke-width="2.5">
    <path d="M 200 120 C 168 104 166 68 198 62 C 228 56 236 94 200 120 Z"/>
    <path d="M 200 120 C 168 104 166 68 198 62 C 228 56 236 94 200 120 Z" transform="rotate(120 200 120)"/>
    <path d="M 200 120 C 168 104 166 68 198 62 C 228 56 236 94 200 120 Z" transform="rotate(240 200 120)"/>
  </g>
  <g stroke="#94a3b8" stroke-width="2">
    <circle cx="200" cy="120" r="48" fill="none"/>
    <line x1="200" y1="44" x2="200" y2="196"/><line x1="124" y1="120" x2="276" y2="120"/>
    <line x1="146" y1="66" x2="254" y2="174"/><line x1="254" y1="66" x2="146" y2="174"/>
  </g>
  <circle cx="200" cy="120" r="18" fill="#f8fafc" stroke="#1e293b" stroke-width="3.5"/>
  <circle cx="200" cy="120" r="6" fill="#3b82f6"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'fan');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 385, 'aircon', 'aircon', 'エアコン', 'eakon', '空调', 'home', '#eff6ff', '#dbeafe', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <rect x="64" y="80" width="272" height="98" rx="16" fill="#f8fafc" stroke="#1e293b" stroke-width="4"/>
  <path d="M 84 94 L 316 94 M 84 103 L 316 103 M 84 112 L 316 112" stroke="#cbd5e1" stroke-width="3"/>
  <path d="M 66 124 Q 200 138 334 124" fill="none" stroke="#cbd5e1" stroke-width="3"/>
  <rect x="282" y="140" width="30" height="12" rx="4" fill="#dcfce7" stroke="#86efac" stroke-width="2"/>
  <circle cx="290" cy="146" r="2.5" fill="#22c55e"/>
  <path d="M 82 166 L 318 166 L 308 188 Q 200 198 92 188 Z" fill="#e2e8f0" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M 92 171 L 308 171 L 304 180 L 96 180 Z" fill="#475569"/>
  <path d="M 126 198 Q 114 214 128 234 M 200 200 Q 188 216 202 236 M 274 198 Q 262 214 276 234" fill="none" stroke="#38bdf8" stroke-width="4"/>
  <path d="M 152 212 L 162 212 M 157 207 L 157 217 M 236 216 L 246 216 M 241 211 L 241 221" stroke="#0ea5e9" stroke-width="2.5"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'aircon');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 386, 'heater', 'heater', 'ヒーター', 'hiitaa', '取暖器', 'home', '#eff6ff', '#dbeafe', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <path d="M 122 70 Q 112 54 124 38 M 158 70 Q 148 54 160 38 M 194 70 Q 184 54 196 38 M 230 70 Q 220 54 232 38" fill="none" stroke="#f97316" stroke-width="4"/>
  <g fill="#f1f5f9" stroke="#64748b" stroke-width="3.5">
    <rect x="94" y="82" width="30" height="140" rx="14"/>
    <rect x="120" y="82" width="30" height="140" rx="14"/>
    <rect x="146" y="82" width="30" height="140" rx="14"/>
    <rect x="172" y="82" width="30" height="140" rx="14"/>
    <rect x="198" y="82" width="30" height="140" rx="14"/>
  </g>
  <path d="M 104 96 L 104 208 M 156 96 L 156 208 M 208 96 L 208 208" stroke="#cbd5e1" stroke-width="5"/>
  <rect x="224" y="90" width="72" height="128" rx="9" fill="#e2e8f0" stroke="#1e293b" stroke-width="4"/>
  <circle cx="260" cy="120" r="13" fill="#94a3b8" stroke="#1e293b" stroke-width="3"/>
  <line x1="260" y1="120" x2="260" y2="110" stroke="#1e293b" stroke-width="3.5"/>
  <circle cx="260" cy="154" r="13" fill="#94a3b8" stroke="#1e293b" stroke-width="3"/>
  <line x1="260" y1="154" x2="268" y2="148" stroke="#1e293b" stroke-width="3.5"/>
  <circle cx="260" cy="186" r="6" fill="#ef4444" stroke="#991b1b" stroke-width="2.5"/>
  <g fill="#334155" stroke="#1e293b" stroke-width="3">
    <circle cx="116" cy="232" r="10"/><circle cx="212" cy="232" r="10"/><circle cx="278" cy="232" r="10"/>
  </g>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'heater');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 387, 'vacuum', 'vacuum', '掃除機', 'soujiki', '吸尘器', 'home', '#eff6ff', '#dbeafe', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <path d="M 160 178 C 206 168 204 92 252 96" fill="none" stroke="#1e293b" stroke-width="16"/>
  <path d="M 160 178 C 206 168 204 92 252 96" fill="none" stroke="#94a3b8" stroke-width="10" stroke-dasharray="4 4"/>
  <line x1="252" y1="96" x2="266" y2="216" stroke="#1e293b" stroke-width="9"/>
  <line x1="252" y1="96" x2="266" y2="216" stroke="#cbd5e1" stroke-width="5"/>
  <rect x="242" y="88" width="20" height="28" rx="5" transform="rotate(-14 252 102)" fill="#ef4444" stroke="#1e293b" stroke-width="3"/>
  <path d="M 236 216 L 294 216 L 308 234 L 224 234 Z" fill="#334155" stroke="#1e293b" stroke-width="4"/>
  <rect x="72" y="160" width="114" height="74" rx="32" fill="#ef4444" stroke="#1e293b" stroke-width="4"/>
  <path d="M 96 160 L 104 144 L 146 144 L 156 162" fill="#b91c1c" stroke="#1e293b" stroke-width="3.5"/>
  <rect x="84" y="182" width="30" height="24" rx="4" fill="#7f1d1d" stroke="#1e293b" stroke-width="2.5"/>
  <line x1="90" y1="188" x2="108" y2="188" stroke="#fca5a5" stroke-width="2.5"/>
  <line x1="90" y1="194" x2="108" y2="194" stroke="#fca5a5" stroke-width="2.5"/>
  <line x1="90" y1="200" x2="108" y2="200" stroke="#fca5a5" stroke-width="2.5"/>
  <circle cx="154" cy="216" r="21" fill="#334155" stroke="#1e293b" stroke-width="4"/>
  <circle cx="154" cy="216" r="8" fill="#94a3b8" stroke="#1e293b" stroke-width="2.5"/>
  <circle cx="318" cy="206" r="3" fill="#94a3b8"/><circle cx="326" cy="218" r="2.5" fill="#94a3b8"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'vacuum');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 388, 'kettle', 'kettle', 'ケトル', 'ketoru', '电热水壶', 'home', '#eff6ff', '#dbeafe', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <path d="M 158 76 Q 148 62 160 48 M 198 78 Q 188 62 200 46" fill="none" stroke="#94a3b8" stroke-width="3.5"/>
  <ellipse cx="200" cy="232" rx="80" ry="13" fill="#1e293b"/>
  <ellipse cx="200" cy="227" rx="70" ry="9" fill="#334155"/>
  <circle cx="252" cy="230" r="3.5" fill="#38bdf8"/>
  <path d="M 140 106 L 110 84 L 122 132 L 138 140 Z" fill="#e2e8f0" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M 256 110 C 302 110 304 182 262 194 L 258 176 C 284 172 284 128 254 128 Z" fill="#334155" stroke="#1e293b" stroke-width="4"/>
  <path d="M 142 100 L 252 100 L 266 214 Q 200 226 134 214 Z" fill="#f8fafc" stroke="#1e293b" stroke-width="4"/>
  <path d="M 226 106 L 236 212" stroke="#cbd5e1" stroke-width="8"/>
  <rect x="150" y="124" width="14" height="70" rx="7" fill="#bae6fd" stroke="#1e293b" stroke-width="2.5"/>
  <line x1="152" y1="144" x2="162" y2="144" stroke="#0284c7" stroke-width="2"/>
  <line x1="152" y1="166" x2="162" y2="166" stroke="#0284c7" stroke-width="2"/>
  <ellipse cx="197" cy="100" rx="56" ry="10" fill="#cbd5e1" stroke="#1e293b" stroke-width="3.5"/>
  <rect x="186" y="84" width="22" height="12" rx="5" fill="#1e293b"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'kettle');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 389, 'blender', 'blender', 'ミキサー', 'mikisaa', '搅拌机', 'home', '#eff6ff', '#dbeafe', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <path d="M 144 184 L 256 184 L 268 232 Q 200 244 132 232 Z" fill="#3b82f6" stroke="#1e293b" stroke-width="4"/>
  <circle cx="200" cy="212" r="13" fill="#f8fafc" stroke="#1e293b" stroke-width="3"/>
  <line x1="200" y1="212" x2="207" y2="204" stroke="#1e293b" stroke-width="3"/>
  <circle cx="166" cy="214" r="4" fill="#fbbf24"/><circle cx="234" cy="214" r="4" fill="#22c55e"/>
  <path d="M 248 96 C 286 96 284 154 244 162" fill="none" stroke="#1e293b" stroke-width="9"/>
  <path d="M 152 84 L 248 84 L 238 182 L 162 182 Z" fill="#e0f2fe" stroke="#1e293b" stroke-width="4"/>
  <path d="M 157 122 L 243 122 L 237 178 L 163 178 Z" fill="#fb923c"/>
  <path d="M 166 130 Q 200 142 234 130" fill="none" stroke="#fdba74" stroke-width="4"/>
  <path d="M 188 170 L 212 170 M 200 160 L 200 180" stroke="#475569" stroke-width="4"/>
  <path d="M 232 100 L 242 100 M 233 114 L 241 114" stroke="#64748b" stroke-width="2.5"/>
  <rect x="146" y="72" width="108" height="14" rx="5" fill="#1e293b"/>
  <rect x="184" y="60" width="32" height="12" rx="4" fill="#64748b" stroke="#1e293b" stroke-width="2.5"/>
  <circle cx="296" cy="222" r="17" fill="#f97316" stroke="#9a3412" stroke-width="3"/>
  <circle cx="296" cy="222" r="11" fill="#fed7aa"/>
  <path d="M 296 212 L 296 232 M 286 222 L 306 222" stroke="#f97316" stroke-width="2"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'blender');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 390, 'toaster', 'toaster', 'トースター', 'toosutaa', '烤面包机', 'home', '#eff6ff', '#dbeafe', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <path d="M 150 48 L 150 38 M 244 44 L 244 34" stroke="#f97316" stroke-width="3.5"/>
  <g transform="translate(162,94) rotate(-8)">
    <path d="M -28 32 L -28 -10 C -28 -32 28 -32 28 -10 L 28 32 Z" fill="#fbbf24" stroke="#b45309" stroke-width="6"/>
    <path d="M -18 24 L -18 -8 C -18 -20 18 -20 18 -8 L 18 24 Z" fill="#fde68a"/>
  </g>
  <g transform="translate(238,88) rotate(8)">
    <path d="M -28 32 L -28 -10 C -28 -32 28 -32 28 -10 L 28 32 Z" fill="#fbbf24" stroke="#b45309" stroke-width="6"/>
    <path d="M -18 24 L -18 -8 C -18 -20 18 -20 18 -8 L 18 24 Z" fill="#fde68a"/>
  </g>
  <rect x="124" y="226" width="20" height="10" rx="3" fill="#1e293b"/>
  <rect x="256" y="226" width="20" height="10" rx="3" fill="#1e293b"/>
  <rect x="104" y="122" width="192" height="106" rx="20" fill="#2dd4bf" stroke="#1e293b" stroke-width="4"/>
  <rect x="118" y="116" width="164" height="14" rx="7" fill="#cbd5e1" stroke="#1e293b" stroke-width="3"/>
  <rect x="132" y="120" width="52" height="5" rx="2.5" fill="#334155"/>
  <rect x="216" y="120" width="52" height="5" rx="2.5" fill="#334155"/>
  <path d="M 122 152 L 122 204" stroke="#99f6e4" stroke-width="6"/>
  <circle cx="258" cy="178" r="13" fill="#f8fafc" stroke="#1e293b" stroke-width="3"/>
  <line x1="258" y1="178" x2="264" y2="169" stroke="#1e293b" stroke-width="3"/>
  <line x1="296" y1="152" x2="322" y2="152" stroke="#1e293b" stroke-width="5"/>
  <rect x="314" y="144" width="16" height="16" rx="4" fill="#f8fafc" stroke="#1e293b" stroke-width="3"/>
  <line x1="114" y1="214" x2="286" y2="214" stroke="#0f766e" stroke-width="3"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'toaster');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 391, 'ricecooker', 'ricecooker', '炊飯器', 'suihanki', '电饭煲', 'home', '#eff6ff', '#dbeafe', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <path d="M 170 74 Q 160 58 172 44 M 206 72 Q 196 56 208 42" fill="none" stroke="#94a3b8" stroke-width="3.5"/>
  <rect x="92" y="146" width="24" height="22" rx="6" fill="#334155" stroke="#1e293b" stroke-width="3"/>
  <rect x="284" y="146" width="24" height="22" rx="6" fill="#334155" stroke="#1e293b" stroke-width="3"/>
  <path d="M 112 128 Q 200 112 288 128 L 280 216 Q 200 236 120 216 Z" fill="#f8fafc" stroke="#1e293b" stroke-width="4"/>
  <path d="M 108 126 Q 200 90 292 126 Q 200 146 108 126 Z" fill="#e2e8f0" stroke="#1e293b" stroke-width="4"/>
  <path d="M 164 104 Q 200 80 236 104" fill="none" stroke="#1e293b" stroke-width="9"/>
  <path d="M 164 104 Q 200 80 236 104" fill="none" stroke="#64748b" stroke-width="4"/>
  <circle cx="256" cy="114" r="7" fill="#64748b" stroke="#1e293b" stroke-width="2.5"/>
  <rect x="154" y="156" width="92" height="48" rx="10" fill="#334155" stroke="#1e293b" stroke-width="3"/>
  <rect x="176" y="164" width="48" height="14" rx="3" fill="#bbf7d0"/>
  <circle cx="172" cy="190" r="5" fill="#f8fafc"/><circle cx="200" cy="190" r="5" fill="#f97316"/><circle cx="228" cy="190" r="5" fill="#f8fafc"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'ricecooker');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 392, 'chopboard', 'chopboard', 'まな板', 'manaita', '砧板', 'home', '#eff6ff', '#dbeafe', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <g transform="rotate(-5 200 155)">
    <rect x="78" y="84" width="244" height="144" rx="16" fill="#fbbf24" stroke="#92400e" stroke-width="4"/>
    <rect x="92" y="98" width="216" height="116" rx="10" fill="none" stroke="#d97706" stroke-width="2.5"/>
    <circle cx="298" cy="106" r="8" fill="#fef3c7" stroke="#92400e" stroke-width="3"/>
    <path d="M 108 116 Q 160 110 204 116 M 108 202 Q 170 208 236 200" fill="none" stroke="#d97706" stroke-width="2"/>
  </g>
  <g transform="translate(196,152) rotate(-26)">
    <path d="M -96 -4 L 20 -22 L 20 16 L -76 16 Q -90 10 -96 -4 Z" fill="#e2e8f0" stroke="#1e293b" stroke-width="3.5"/>
    <path d="M -76 10 L 18 -6" stroke="#ffffff" stroke-width="3"/>
    <path d="M 20 -22 L 92 -22 Q 100 -22 100 -12 L 100 4 Q 100 12 92 12 L 20 16 Z" fill="#1e293b" stroke="#1e293b" stroke-width="3.5"/>
    <circle cx="42" cy="-4" r="3.5" fill="#cbd5e1"/><circle cx="74" cy="-4" r="3.5" fill="#cbd5e1"/>
  </g>
  <circle cx="272" cy="194" r="16" fill="#ef4444" stroke="#991b1b" stroke-width="3"/>
  <circle cx="272" cy="194" r="10" fill="#fca5a5"/>
  <circle cx="296" cy="180" r="13" fill="#22c55e" stroke="#15803d" stroke-width="3"/>
  <circle cx="296" cy="180" r="8" fill="#dcfce7"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'chopboard');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 393, 'spatula', 'spatula', 'フライ返し', 'furaigaeshi', '锅铲', 'home', '#eff6ff', '#dbeafe', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g transform="translate(200,148) rotate(40)" stroke-linecap="round" stroke-linejoin="round">
  <rect x="-13" y="-100" width="26" height="84" rx="11" fill="#92400e" stroke="#1e293b" stroke-width="4"/>
  <circle cx="0" cy="-86" r="4.5" fill="#fef3c7" stroke="#1e293b" stroke-width="2"/>
  <line x1="-5" y1="-70" x2="-5" y2="-32" stroke="#b45309" stroke-width="3"/>
  <rect x="-7" y="-18" width="14" height="40" fill="#94a3b8" stroke="#1e293b" stroke-width="3"/>
  <path d="M -38 20 L 38 20 L 43 86 Q 0 98 -43 86 Z" fill="#cbd5e1" stroke="#1e293b" stroke-width="4"/>
  <g fill="#64748b">
    <rect x="-24" y="34" width="8" height="44" rx="4"/>
    <rect x="-4" y="34" width="8" height="48" rx="4"/>
    <rect x="16" y="34" width="8" height="44" rx="4"/>
  </g>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'spatula');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 394, 'apron', 'apron', 'エプロン', 'epuron', '围裙', 'home', '#eff6ff', '#dbeafe', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <path d="M 160 92 C 160 42 240 42 240 92" fill="none" stroke="#1e293b" stroke-width="11"/>
  <path d="M 160 92 C 160 42 240 42 240 92" fill="none" stroke="#be123c" stroke-width="6"/>
  <path d="M 148 138 C 116 118 92 122 70 138 M 252 138 C 284 118 308 122 330 138" fill="none" stroke="#1e293b" stroke-width="9"/>
  <path d="M 148 138 C 116 118 92 122 70 138 M 252 138 C 284 118 308 122 330 138" fill="none" stroke="#e11d48" stroke-width="5"/>
  <rect x="146" y="88" width="108" height="54" rx="10" fill="#f43f5e" stroke="#1e293b" stroke-width="4"/>
  <path d="M 146 138 L 114 230 Q 200 246 286 230 L 254 138 Z" fill="#f43f5e" stroke="#1e293b" stroke-width="4"/>
  <path d="M 156 146 L 130 224 M 244 146 L 270 224" stroke="#fb7185" stroke-width="3" stroke-dasharray="6 5"/>
  <g transform="translate(218,162) rotate(-16)">
    <rect x="-5" y="-8" width="10" height="42" rx="4" fill="#d97706" stroke="#78350f" stroke-width="2.5"/>
    <ellipse cx="0" cy="-20" rx="12" ry="16" fill="#f59e0b" stroke="#78350f" stroke-width="2.5"/>
  </g>
  <rect x="154" y="172" width="92" height="48" rx="8" fill="#fb7185" stroke="#1e293b" stroke-width="3.5"/>
  <line x1="200" y1="174" x2="200" y2="218" stroke="#1e293b" stroke-width="2.5"/>
  <path d="M 162 182 L 238 182" stroke="#fecdd3" stroke-width="2.5" stroke-dasharray="5 4"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'apron');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 395, 'hammer', 'hammer', 'ハンマー', 'hanmaa', '锤子', 'home', '#eff6ff', '#dbeafe', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <g transform="translate(296,204) rotate(22)">
    <rect x="-3" y="-16" width="6" height="36" fill="#94a3b8" stroke="#1e293b" stroke-width="2"/>
    <rect x="-9" y="-22" width="18" height="6" rx="2" fill="#cbd5e1" stroke="#1e293b" stroke-width="2"/>
  </g>
  <g transform="translate(190,142) rotate(-38) scale(.92)">
    <path d="M -10 -52 L 10 -52 L 14 96 Q 0 106 -14 96 Z" fill="#f59e0b" stroke="#1e293b" stroke-width="4"/>
    <path d="M -12 44 L 12 44 L 14 96 Q 0 106 -14 96 Z" fill="#78350f" stroke="#1e293b" stroke-width="3"/>
    <path d="M 38 -76 C 68 -78 82 -60 86 -36 L 74 -34 C 70 -52 58 -58 42 -56 Z" fill="#94a3b8" stroke="#1e293b" stroke-width="3.5"/>
    <path d="M 40 -58 C 62 -54 72 -42 74 -26 L 62 -22 C 58 -38 50 -46 38 -48 Z" fill="#94a3b8" stroke="#1e293b" stroke-width="3.5"/>
    <rect x="-44" y="-78" width="86" height="32" rx="6" fill="#94a3b8" stroke="#1e293b" stroke-width="4"/>
    <rect x="-55" y="-82" width="14" height="40" rx="4" fill="#cbd5e1" stroke="#1e293b" stroke-width="3.5"/>
    <line x1="-24" y1="-70" x2="22" y2="-70" stroke="#e2e8f0" stroke-width="4"/>
  </g>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'hammer');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 396, 'screwdriver', 'screwdriver', 'ドライバー', 'doraibaa', '螺丝刀', 'home', '#eff6ff', '#dbeafe', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <g transform="translate(186,142) rotate(-40)">
    <path d="M -23 -104 Q 0 -114 23 -104 L 18 -34 Q 0 -26 -18 -34 Z" fill="#ef4444" stroke="#1e293b" stroke-width="4"/>
    <rect x="-24" y="-110" width="48" height="14" rx="6" fill="#1e293b"/>
    <path d="M -18 -88 L -16 -46 L -7 -44 L -8 -90 Z M 18 -88 L 16 -46 L 7 -44 L 8 -90 Z" fill="#1e293b"/>
    <rect x="-12" y="-34" width="24" height="12" rx="2" fill="#cbd5e1" stroke="#1e293b" stroke-width="3"/>
    <rect x="-5" y="-22" width="10" height="104" fill="#cbd5e1" stroke="#1e293b" stroke-width="3"/>
    <line x1="-1.5" y1="-18" x2="-1.5" y2="78" stroke="#ffffff" stroke-width="2.5"/>
    <polygon points="-5,82 5,82 3,100 -3,100" fill="#475569" stroke="#1e293b" stroke-width="2.5"/>
  </g>
  <g transform="translate(282,204) rotate(28)">
    <rect x="-11" y="-14" width="22" height="12" rx="3" fill="#94a3b8" stroke="#1e293b" stroke-width="2.5"/>
    <line x1="-4" y1="-8" x2="4" y2="-8" stroke="#1e293b" stroke-width="2.5"/>
    <path d="M -5 -2 L -4 30 L 0 36 L 4 30 L 5 -2 Z" fill="#cbd5e1" stroke="#1e293b" stroke-width="2.5"/>
    <path d="M -5 6 L 5 10 M -5 14 L 5 18 M -5 22 L 4 26" stroke="#475569" stroke-width="2"/>
  </g>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'screwdriver');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 397, 'wrench', 'wrench', 'レンチ', 'renchi', '扳手', 'home', '#eff6ff', '#dbeafe', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <g transform="translate(200,138) rotate(35) scale(.92)">
    <rect x="-13" y="-80" width="26" height="164" rx="11" fill="#cbd5e1" stroke="#1e293b" stroke-width="4"/>
    <line x1="-4" y1="-68" x2="-4" y2="68" stroke="#f8fafc" stroke-width="4"/>
    <path d="M -38 -110 L -16 -80 L 16 -80 L 38 -110 L 22 -122 L 12 -100 L -12 -100 L -22 -122 Z" fill="#cbd5e1" stroke="#1e293b" stroke-width="4"/>
    <circle cx="0" cy="100" r="31" fill="#cbd5e1" stroke="#1e293b" stroke-width="4"/>
    <polygon points="0,86 12,93 12,107 0,114 -12,107 -12,93" fill="#f1f5f9" stroke="#1e293b" stroke-width="3"/>
  </g>
  <g transform="translate(292,196) rotate(12)">
    <polygon points="0,-20 17,-10 17,10 0,20 -17,10 -17,-10" fill="#94a3b8" stroke="#1e293b" stroke-width="3.5"/>
    <circle cx="0" cy="0" r="8" fill="#f1f5f9" stroke="#1e293b" stroke-width="2.5"/>
  </g>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'wrench');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 398, 'ladder', 'ladder', 'はしご', 'hashigo', '梯子', 'home', '#eff6ff', '#dbeafe', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <line x1="186" y1="68" x2="290" y2="236" stroke="#1e293b" stroke-width="12"/>
  <line x1="186" y1="68" x2="290" y2="236" stroke="#94a3b8" stroke-width="7"/>
  <line x1="212" y1="166" x2="256" y2="166" stroke="#1e293b" stroke-width="6"/>
  <line x1="212" y1="166" x2="256" y2="166" stroke="#cbd5e1" stroke-width="3"/>
  <g fill="#cbd5e1" stroke="#1e293b" stroke-width="3">
    <rect x="138" y="92" width="70" height="10" rx="2"/>
    <rect x="129" y="128" width="87" height="10" rx="2"/>
    <rect x="120" y="164" width="103" height="10" rx="2"/>
    <rect x="111" y="200" width="120" height="10" rx="2"/>
  </g>
  <line x1="148" y1="62" x2="104" y2="236" stroke="#1e293b" stroke-width="13"/>
  <line x1="148" y1="62" x2="104" y2="236" stroke="#e2e8f0" stroke-width="8"/>
  <line x1="200" y1="62" x2="236" y2="236" stroke="#1e293b" stroke-width="13"/>
  <line x1="200" y1="62" x2="236" y2="236" stroke="#e2e8f0" stroke-width="8"/>
  <rect x="140" y="50" width="68" height="18" rx="5" fill="#ef4444" stroke="#1e293b" stroke-width="3.5"/>
  <rect x="94" y="232" width="20" height="10" rx="3" fill="#334155"/>
  <rect x="226" y="232" width="20" height="10" rx="3" fill="#334155"/>
  <rect x="280" y="232" width="20" height="10" rx="3" fill="#334155"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'ladder');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 399, 'toolbox', 'toolbox', '工具箱', 'kougu', '工具箱', 'home', '#eff6ff', '#dbeafe', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <g transform="translate(126,102) rotate(-18)">
    <rect x="-6" y="-26" width="12" height="36" rx="3" fill="#f59e0b" stroke="#1e293b" stroke-width="3"/>
    <rect x="-18" y="-34" width="36" height="12" rx="3" fill="#94a3b8" stroke="#1e293b" stroke-width="3"/>
  </g>
  <g transform="translate(272,100) rotate(16)">
    <rect x="-7" y="-28" width="14" height="30" rx="5" fill="#ef4444" stroke="#1e293b" stroke-width="3"/>
    <line x1="0" y1="2" x2="0" y2="24" stroke="#94a3b8" stroke-width="5"/>
  </g>
  <path d="M 156 114 L 162 84 Q 164 74 176 74 L 224 74 Q 236 74 238 84 L 244 114" fill="none" stroke="#1e293b" stroke-width="12"/>
  <path d="M 156 114 L 162 84 Q 164 74 176 74 L 224 74 Q 236 74 238 84 L 244 114" fill="none" stroke="#64748b" stroke-width="6"/>
  <path d="M 92 112 L 308 112 L 298 144 L 102 144 Z" fill="#dc2626" stroke="#1e293b" stroke-width="4"/>
  <rect x="98" y="144" width="204" height="88" rx="8" fill="#ef4444" stroke="#1e293b" stroke-width="4"/>
  <path d="M 112 172 L 288 172 M 112 206 L 288 206" stroke="#b91c1c" stroke-width="5"/>
  <rect x="132" y="134" width="18" height="26" rx="3" fill="#cbd5e1" stroke="#1e293b" stroke-width="3"/>
  <rect x="250" y="134" width="18" height="26" rx="3" fill="#cbd5e1" stroke="#1e293b" stroke-width="3"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'toolbox');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 400, 'flashlight', 'flashlight', '懐中電灯', 'kaichuudentou', '手电筒', 'home', '#eff6ff', '#dbeafe', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <polygon points="185,122 362,54 362,214 223,176" fill="#fde047" opacity=".36"/>
  <line x1="228" y1="128" x2="348" y2="88" stroke="#facc15" stroke-width="3" opacity=".7"/>
  <line x1="234" y1="168" x2="348" y2="194" stroke="#facc15" stroke-width="3" opacity=".7"/>
  <path d="M 292 108 L 296 98 L 300 108 L 310 112 L 300 116 L 296 126 L 292 116 L 282 112 Z" fill="#facc15"/>
  <path d="M 326 150 L 329 143 L 332 150 L 339 153 L 332 156 L 329 163 L 326 156 L 319 153 Z" fill="#facc15"/>
  <g transform="translate(160,180) rotate(55)">
    <path d="M -10 100 C -26 116 -8 128 4 108" fill="none" stroke="#1e293b" stroke-width="4"/>
    <rect x="-18" y="-8" width="36" height="110" rx="10" fill="#334155" stroke="#1e293b" stroke-width="4"/>
    <path d="M -17 24 L 17 24 M -17 38 L 17 38 M -17 52 L 17 52 M -17 66 L 17 66" stroke="#0f172a" stroke-width="4"/>
    <rect x="12" y="4" width="10" height="20" rx="4" fill="#ef4444" stroke="#1e293b" stroke-width="2.5"/>
    <path d="M -18 -8 L -34 -54 L 34 -54 L 18 -8 Z" fill="#475569" stroke="#1e293b" stroke-width="4"/>
    <ellipse cx="0" cy="-54" rx="33" ry="9" fill="#fef08a" stroke="#1e293b" stroke-width="3.5"/>
    <ellipse cx="0" cy="-55" rx="22" ry="5" fill="#ffffff"/>
  </g>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'flashlight');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 401, 'tshirt', 'tshirt', 'Tシャツ', 'tiishatsu', 'T恤', 'home', '#eff6ff', '#dbeafe', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <path d="M 145 62 L 118 72 L 82 122 L 114 142 L 128 128 L 124 226 Q 200 238 276 226 L 272 128 L 286 142 L 318 122 L 282 72 L 255 62 Q 200 94 145 62 Z" fill="#3b82f6" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M 255 62 L 272 128 L 276 226 Q 254 231 232 232 L 236 84 Q 248 74 255 62 Z" fill="#1d4ed8" opacity=".38"/>
  <path d="M 145 60 Q 200 94 255 60 L 249 51 Q 200 81 151 51 Z" fill="#eff6ff" stroke="#1e293b" stroke-width="3"/>
  <path d="M 152 62 Q 200 88 248 62" fill="none" stroke="#bfdbfe" stroke-width="2.5"/>
  <path d="M 90 115 L 120 133 M 310 115 L 280 133" fill="none" stroke="#1e293b" stroke-width="3"/>
  <path d="M 93 110 L 121 127 M 307 110 L 279 127" fill="none" stroke="#93c5fd" stroke-width="2"/>
  <path d="M 126 214 Q 200 225 274 214 M 126 221 Q 200 232 274 221" fill="none" stroke="#1d4ed8" stroke-width="2.5"/>
  <path d="M 130 130 L 142 140 M 270 130 L 258 140" fill="none" stroke="#1e293b" stroke-width="2.5"/>
  <path d="M 216 106 L 250 106 L 247 136 Q 233 142 219 136 Z" fill="#2563eb" stroke="#1e293b" stroke-width="2.5"/>
  <polygon points="233,114 236,121 243,122 238,127 239,134 233,130 227,134 228,127 223,122 230,121" fill="#facc15" stroke="#78350f" stroke-width="1.5"/>
  <path d="M 150 98 Q 146 150 150 198" fill="none" stroke="#60a5fa" stroke-width="3" opacity=".6"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'tshirt');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 402, 'jeans', 'jeans', 'ジーンズ', 'jiinzu', '牛仔裤', 'home', '#eff6ff', '#dbeafe', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <path d="M 120 58 L 280 58 L 284 108 L 290 238 L 214 238 L 204 134 L 200 126 L 196 134 L 186 238 L 110 238 L 116 108 Z" fill="#2563eb" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M 200 128 L 214 238 L 290 238 L 284 108 L 280 74 L 266 74 L 268 232 L 222 232 L 208 130 Z" fill="#1e40af" opacity=".35"/>
  <rect x="120" y="50" width="160" height="24" rx="4" fill="#1d4ed8" stroke="#1e293b" stroke-width="3.5"/>
  <rect x="136" y="46" width="9" height="30" rx="2" fill="#3b82f6" stroke="#1e293b" stroke-width="2.5"/>
  <rect x="195" y="46" width="9" height="30" rx="2" fill="#3b82f6" stroke="#1e293b" stroke-width="2.5"/>
  <rect x="254" y="46" width="9" height="30" rx="2" fill="#3b82f6" stroke="#1e293b" stroke-width="2.5"/>
  <circle cx="200" cy="62" r="4.5" fill="#fbbf24" stroke="#78350f" stroke-width="2"/>
  <rect x="240" y="55" width="18" height="12" rx="2" fill="#78350f" stroke="#451a03" stroke-width="1.5"/>
  <path d="M 200 75 L 200 98 Q 200 112 187 118" fill="none" stroke="#fbbf24" stroke-width="2.5"/>
  <path d="M 122 76 Q 148 80 158 106 M 278 76 Q 252 80 242 106" fill="none" stroke="#1e293b" stroke-width="3"/>
  <path d="M 125 77 Q 149 82 156 103 M 275 77 Q 251 82 244 103" fill="none" stroke="#fbbf24" stroke-width="1.8"/>
  <path d="M 126 78 L 116 232 M 274 78 L 284 232 M 191 136 L 182 232 M 209 136 L 218 232" fill="none" stroke="#f59e0b" stroke-width="2"/>
  <path d="M 112 222 L 187 222 M 213 222 L 288 222" fill="none" stroke="#1e293b" stroke-width="3"/>
  <path d="M 112 227 L 187 227 M 213 227 L 288 227" fill="none" stroke="#fbbf24" stroke-width="1.8"/>
  <path d="M 132 142 Q 160 136 186 142 M 134 156 Q 160 150 184 156 M 214 142 Q 240 136 268 142" fill="none" stroke="#60a5fa" stroke-width="3" opacity=".7"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'jeans');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 403, 'shorts', 'shorts', '半ズボン', 'hanzubon', '短裤', 'home', '#eff6ff', '#dbeafe', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <path d="M 116 76 L 284 76 L 292 190 Q 250 200 208 194 L 202 132 L 198 132 L 192 194 Q 150 200 108 190 Z" fill="#f97316" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M 200 132 L 208 194 Q 250 200 292 190 L 284 90 L 268 90 L 272 186 L 220 188 L 206 132 Z" fill="#ea580c" opacity=".4"/>
  <rect x="116" y="66" width="168" height="24" rx="6" fill="#ea580c" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M 120 78 L 280 78" stroke="#fdba74" stroke-width="2" stroke-dasharray="5,4"/>
  <path d="M 194 88 Q 186 108 180 122 M 206 88 Q 214 106 220 120" fill="none" stroke="#1e293b" stroke-width="5"/>
  <path d="M 194 88 Q 186 108 180 122 M 206 88 Q 214 106 220 120" fill="none" stroke="#f8fafc" stroke-width="2.5"/>
  <path d="M 188 82 Q 200 90 212 82" fill="none" stroke="#f8fafc" stroke-width="3"/>
  <path d="M 118 94 Q 142 98 150 122 M 282 94 Q 258 98 250 122" fill="none" stroke="#1e293b" stroke-width="3"/>
  <rect x="222" y="130" width="54" height="42" rx="4" fill="#fb923c" stroke="#1e293b" stroke-width="3"/>
  <path d="M 228 168 L 270 168 M 249 146 L 249 166" stroke="#fed7aa" stroke-width="2"/>
  <rect x="219" y="124" width="60" height="16" rx="3" fill="#ea580c" stroke="#1e293b" stroke-width="2.5"/>
  <circle cx="249" cy="134" r="3" fill="#fbbf24" stroke="#78350f" stroke-width="1.5"/>
  <path d="M 112 178 L 190 178 M 210 178 L 288 178 M 112 186 L 190 186 M 210 186 L 288 186" fill="none" stroke="#ffedd5" stroke-width="2"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'shorts');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 404, 'sweater', 'sweater', 'セーター', 'seetaa', '毛衣', 'home', '#eff6ff', '#dbeafe', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <path d="M 138 68 L 106 78 L 74 186 L 110 198 L 138 126 Z" fill="#ef4444" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M 262 68 L 294 78 L 326 186 L 290 198 L 262 126 Z" fill="#dc2626" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M 138 62 Q 200 90 262 62 L 270 214 L 266 234 L 134 234 L 130 214 Z" fill="#ef4444" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M 262 62 L 270 214 L 266 234 L 238 234 L 240 82 Q 254 72 262 62 Z" fill="#b91c1c" opacity=".35"/>
  <path d="M 144 60 Q 200 90 256 60 L 250 50 Q 200 76 150 50 Z" fill="#b91c1c" stroke="#1e293b" stroke-width="3"/>
  <path d="M 160 58 L 158 68 M 174 63 L 173 74 M 188 66 L 188 78 M 202 67 L 202 79 M 216 66 L 217 77 M 230 63 L 232 73 M 243 58 L 245 67" stroke="#fecdd3" stroke-width="2"/>
  <g transform="rotate(-16 93 190)">
    <rect x="73" y="180" width="40" height="22" rx="4" fill="#b91c1c" stroke="#1e293b" stroke-width="3"/>
    <path d="M 81 182 L 81 200 M 89 182 L 89 200 M 97 182 L 97 200 M 105 182 L 105 200" stroke="#fecdd3" stroke-width="2"/>
  </g>
  <g transform="rotate(16 307 190)">
    <rect x="287" y="180" width="40" height="22" rx="4" fill="#b91c1c" stroke="#1e293b" stroke-width="3"/>
    <path d="M 295 182 L 295 200 M 303 182 L 303 200 M 311 182 L 311 200 M 319 182 L 319 200" stroke="#fecdd3" stroke-width="2"/>
  </g>
  <rect x="132" y="214" width="136" height="20" rx="4" fill="#b91c1c" stroke="#1e293b" stroke-width="3"/>
  <path d="M 144 216 L 144 232 M 158 216 L 158 232 M 172 216 L 172 232 M 186 216 L 186 232 M 200 216 L 200 232 M 214 216 L 214 232 M 228 216 L 228 232 M 242 216 L 242 232 M 256 216 L 256 232" stroke="#fecdd3" stroke-width="2"/>
  <path d="M 134 106 L 266 106 M 132 142 L 268 142" stroke="#fecdd3" stroke-width="3"/>
  <path d="M 140 124 L 154 110 L 168 124 L 182 110 L 196 124 L 210 110 L 224 124 L 238 110 L 258 124 L 244 138 L 230 124 L 216 138 L 202 124 L 188 138 L 174 124 L 160 138 Z" fill="none" stroke="#ffffff" stroke-width="3.5" stroke-linejoin="round"/>
  <circle cx="154" cy="124" r="3" fill="#ffffff"/><circle cx="200" cy="124" r="3" fill="#ffffff"/><circle cx="244" cy="124" r="3" fill="#ffffff"/>
  <path d="M 152 158 L 160 166 L 168 158 M 182 158 L 190 166 L 198 158 M 212 158 L 220 166 L 228 158 M 152 182 L 160 190 L 168 182 M 182 182 L 190 190 L 198 182 M 212 182 L 220 190 L 228 182" fill="none" stroke="#fca5a5" stroke-width="2.5"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'sweater');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 405, 'hoodie', 'hoodie', 'パーカー', 'paakaa', '连帽衫', 'home', '#eff6ff', '#dbeafe', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <path d="M 146 88 C 128 48 156 32 200 32 C 244 32 272 48 254 88 Z" fill="#7e22ce" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M 156 84 C 146 56 168 42 200 42 C 232 42 254 56 244 84 Q 200 66 156 84 Z" fill="#e2e8f0" stroke="#1e293b" stroke-width="3"/>
  <path d="M 164 82 C 158 60 174 50 200 50 C 226 50 242 60 236 82 Q 200 68 164 82 Z" fill="#4c1d95"/>
  <path d="M 134 80 L 104 92 L 76 192 L 112 204 L 140 128 Z" fill="#a855f7" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M 266 80 L 296 92 L 324 192 L 288 204 L 260 128 Z" fill="#9333ea" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M 134 76 Q 200 102 266 76 L 272 216 L 268 236 L 132 236 L 128 216 Z" fill="#a855f7" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M 266 76 L 272 216 L 268 236 L 240 236 L 242 94 Q 258 84 266 76 Z" fill="#7e22ce" opacity=".35"/>
  <path d="M 148 80 Q 200 100 252 80 Q 200 116 148 80 Z" fill="#c084fc" stroke="#1e293b" stroke-width="3"/>
  <g transform="rotate(-14 94 194)">
    <rect x="75" y="186" width="38" height="20" rx="4" fill="#7e22ce" stroke="#1e293b" stroke-width="3"/>
    <path d="M 83 188 L 83 204 M 92 188 L 92 204 M 101 188 L 101 204" stroke="#d8b4fe" stroke-width="2"/>
  </g>
  <g transform="rotate(14 306 194)">
    <rect x="287" y="186" width="38" height="20" rx="4" fill="#7e22ce" stroke="#1e293b" stroke-width="3"/>
    <path d="M 295 188 L 295 204 M 304 188 L 304 204 M 313 188 L 313 204" stroke="#d8b4fe" stroke-width="2"/>
  </g>
  <rect x="130" y="216" width="140" height="20" rx="4" fill="#7e22ce" stroke="#1e293b" stroke-width="3"/>
  <path d="M 144 218 L 144 234 M 162 218 L 162 234 M 180 218 L 180 234 M 198 218 L 198 234 M 216 218 L 216 234 M 234 218 L 234 234 M 252 218 L 252 234" stroke="#d8b4fe" stroke-width="2"/>
  <path d="M 188 96 Q 184 114 182 132 M 212 96 Q 216 114 218 132" fill="none" stroke="#1e293b" stroke-width="5"/>
  <path d="M 188 96 Q 184 114 182 132 M 212 96 Q 216 114 218 132" fill="none" stroke="#f8fafc" stroke-width="2.5"/>
  <line x1="182" y1="132" x2="181" y2="141" stroke="#1e293b" stroke-width="4"/>
  <line x1="218" y1="132" x2="219" y2="141" stroke="#1e293b" stroke-width="4"/>
  <path d="M 156 170 L 244 170 L 254 214 L 146 214 Z" fill="#9333ea" stroke="#1e293b" stroke-width="3"/>
  <path d="M 156 170 L 174 196 M 244 170 L 226 196" fill="none" stroke="#1e293b" stroke-width="3"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'hoodie');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 406, 'pajamas', 'pajamas', 'パジャマ', 'pajama', '睡衣', 'home', '#eff6ff', '#dbeafe', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <path d="M 108 72 L 84 82 L 62 172 L 90 180 L 104 130 L 100 202 L 204 202 L 200 130 L 214 180 L 242 172 L 220 82 L 196 72 Q 152 92 108 72 Z" fill="#818cf8" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M 126 72 L 152 104 L 138 114 L 152 78 Z" fill="#e0e7ff" stroke="#1e293b" stroke-width="2.5"/>
  <path d="M 178 72 L 152 104 L 166 114 L 152 78 Z" fill="#e0e7ff" stroke="#1e293b" stroke-width="2.5"/>
  <line x1="152" y1="104" x2="152" y2="202" stroke="#e0e7ff" stroke-width="5"/>
  <line x1="152" y1="104" x2="152" y2="202" stroke="#1e293b" stroke-width="1.8"/>
  <circle cx="152" cy="122" r="3.5" fill="#ffffff" stroke="#1e293b" stroke-width="1.5"/>
  <circle cx="152" cy="146" r="3.5" fill="#ffffff" stroke="#1e293b" stroke-width="1.5"/>
  <circle cx="152" cy="170" r="3.5" fill="#ffffff" stroke="#1e293b" stroke-width="1.5"/>
  <rect x="112" y="124" width="24" height="24" rx="3" fill="#6366f1" stroke="#e0e7ff" stroke-width="2.5"/>
  <path d="M 66 164 L 92 171 M 212 171 L 238 164 M 104 192 L 200 192" stroke="#e0e7ff" stroke-width="3"/>
  <path d="M 120 88 A 7 7 0 1 0 126 98 A 5.5 5.5 0 1 1 120 88 Z" fill="#fde047"/>
  <polygon points="182,152 184,157 189,158 185,161 186,166 182,163 178,166 179,161 175,158 180,157" fill="#fde047"/>
  <polygon points="118,168 120,172 124,173 121,176 122,180 118,178 114,180 115,176 112,173 116,172" fill="#fde047"/>
  <path d="M 244 88 L 308 88 L 314 214 L 238 214 Z" fill="#6366f1" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M 276 88 L 276 214" stroke="#4338ca" stroke-width="3"/>
  <rect x="242" y="82" width="68" height="20" rx="4" fill="#4f46e5" stroke="#1e293b" stroke-width="3"/>
  <path d="M 270 100 Q 266 112 262 120 M 282 100 Q 286 112 290 120" stroke="#ffffff" stroke-width="2.5"/>
  <path d="M 240 198 L 313 198" stroke="#e0e7ff" stroke-width="3"/>
  <path d="M 254 126 A 6 6 0 1 0 259 135 A 5 5 0 1 1 254 126 Z" fill="#fde047"/>
  <polygon points="296,152 298,156 302,157 299,160 300,164 296,162 292,164 293,160 290,157 294,156" fill="#fde047"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'pajamas');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 407, 'boots', 'boots', 'ブーツ', 'buutsu', '靴子', 'home', '#eff6ff', '#dbeafe', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <path d="M 98 84 L 142 84 L 144 168 C 160 180 190 188 208 204 L 208 218 L 98 218 Z" fill="#92400e" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M 96 216 L 210 216 L 210 230 L 122 230 L 122 238 L 96 238 Z" fill="#451a03" stroke="#1e293b" stroke-width="3"/>
  <path d="M 176 66 L 226 66 L 230 164 C 250 178 292 186 314 200 Q 322 206 318 216 L 176 216 Z" fill="#b45309" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M 226 66 L 230 164 C 250 178 292 186 314 200 Q 322 206 318 216 L 282 216 L 284 198 C 262 184 226 176 212 162 L 210 66 Z" fill="#92400e" opacity=".45"/>
  <rect x="172" y="62" width="58" height="22" rx="7" fill="#78350f" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M 174 208 L 318 208 L 320 222 L 174 222 Z" fill="#78350f" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M 174 222 L 204 222 L 204 238 L 174 238 Z" fill="#451a03" stroke="#1e293b" stroke-width="3"/>
  <path d="M 208 224 L 208 230 M 226 224 L 226 230 M 244 224 L 244 230 M 262 224 L 262 230 M 280 224 L 280 230 M 298 224 L 298 230" stroke="#1e293b" stroke-width="4"/>
  <path d="M 276 184 Q 268 198 272 208" fill="none" stroke="#1e293b" stroke-width="3"/>
  <path d="M 280 185 Q 273 197 276 208" fill="none" stroke="#fbbf24" stroke-width="1.8" stroke-dasharray="4,3"/>
  <path d="M 214 88 L 218 164 L 264 184" fill="none" stroke="#78350f" stroke-width="4"/>
  <circle cx="220" cy="102" r="3.5" fill="#fbbf24" stroke="#451a03" stroke-width="1.5"/>
  <circle cx="222" cy="120" r="3.5" fill="#fbbf24" stroke="#451a03" stroke-width="1.5"/>
  <circle cx="224" cy="138" r="3.5" fill="#fbbf24" stroke="#451a03" stroke-width="1.5"/>
  <circle cx="234" cy="156" r="3.5" fill="#fbbf24" stroke="#451a03" stroke-width="1.5"/>
  <circle cx="250" cy="168" r="3.5" fill="#fbbf24" stroke="#451a03" stroke-width="1.5"/>
  <path d="M 218 106 L 232 122 L 222 124 L 238 140 L 226 142 L 246 158 L 236 162 L 260 172" fill="none" stroke="#fde68a" stroke-width="3"/>
  <path d="M 184 92 L 184 196" stroke="#d97706" stroke-width="4" opacity=".7"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'boots');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 408, 'sandals', 'sandals', 'サンダル', 'sandaru', '凉鞋', 'home', '#eff6ff', '#dbeafe', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <g transform="rotate(-8 152 150)">
    <path d="M 128 72 Q 152 60 176 72 L 184 204 Q 152 232 120 204 Z" fill="#b45309" stroke="#1e293b" stroke-width="3.5"/>
    <path d="M 132 78 Q 152 68 172 78 L 179 202 Q 152 222 125 202 Z" fill="#fcd34d" stroke="#92400e" stroke-width="2.5"/>
    <ellipse cx="152" cy="192" rx="21" ry="15" fill="none" stroke="#d97706" stroke-width="2.5"/>
    <path d="M 130 96 Q 152 90 175 96" fill="none" stroke="#d97706" stroke-width="2.5"/>
    <path d="M 124 106 L 180 106 L 182 130 L 122 130 Z" fill="#b45309" stroke="#1e293b" stroke-width="3"/>
    <path d="M 121 150 L 183 150 L 184 176 L 120 176 Z" fill="#b45309" stroke="#1e293b" stroke-width="3"/>
    <rect x="172" y="109" width="14" height="18" rx="2" fill="#fbbf24" stroke="#451a03" stroke-width="2.5"/>
    <rect x="174" y="153" width="14" height="18" rx="2" fill="#fbbf24" stroke="#451a03" stroke-width="2.5"/>
  </g>
  <g transform="rotate(8 248 150)">
    <path d="M 224 72 Q 248 60 272 72 L 280 204 Q 248 232 216 204 Z" fill="#b45309" stroke="#1e293b" stroke-width="3.5"/>
    <path d="M 228 78 Q 248 68 268 78 L 275 202 Q 248 222 221 202 Z" fill="#fcd34d" stroke="#92400e" stroke-width="2.5"/>
    <ellipse cx="248" cy="192" rx="21" ry="15" fill="none" stroke="#d97706" stroke-width="2.5"/>
    <path d="M 225 96 Q 248 90 271 96" fill="none" stroke="#d97706" stroke-width="2.5"/>
    <path d="M 220 106 L 276 106 L 278 130 L 218 130 Z" fill="#b45309" stroke="#1e293b" stroke-width="3"/>
    <path d="M 217 150 L 279 150 L 280 176 L 216 176 Z" fill="#b45309" stroke="#1e293b" stroke-width="3"/>
    <rect x="214" y="109" width="14" height="18" rx="2" fill="#fbbf24" stroke="#451a03" stroke-width="2.5"/>
    <rect x="212" y="153" width="14" height="18" rx="2" fill="#fbbf24" stroke="#451a03" stroke-width="2.5"/>
  </g>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'sandals');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 409, 'sunglasses', 'sunglasses', 'サングラス', 'sangurasu', '太阳镜', 'home', '#eff6ff', '#dbeafe', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <path d="M 94 114 L 64 92 Q 56 88 58 102 L 84 134 Z" fill="#1e293b" stroke="#0f172a" stroke-width="3"/>
  <path d="M 306 114 L 336 92 Q 344 88 342 102 L 316 134 Z" fill="#1e293b" stroke="#0f172a" stroke-width="3"/>
  <path d="M 88 108 L 186 108 Q 193 108 191 122 L 181 176 Q 177 195 156 195 L 122 195 Q 101 195 97 176 L 83 120 Q 81 108 88 108 Z" fill="#1e293b" stroke="#0f172a" stroke-width="3.5"/>
  <path d="M 214 108 L 312 108 Q 319 108 317 120 L 303 176 Q 299 195 278 195 L 244 195 Q 223 195 219 176 L 209 122 Q 207 108 214 108 Z" fill="#1e293b" stroke="#0f172a" stroke-width="3.5"/>
  <path d="M 190 122 Q 200 112 210 122" fill="none" stroke="#0f172a" stroke-width="10"/>
  <path d="M 190 121 Q 200 113 210 121" fill="none" stroke="#334155" stroke-width="4"/>
  <path d="M 98 120 L 178 120 L 170 172 Q 167 183 154 183 L 124 183 Q 112 183 109 171 Z" fill="#1e3a8a"/>
  <path d="M 222 120 L 302 120 L 291 171 Q 288 183 276 183 L 246 183 Q 233 183 230 172 Z" fill="#1e3a8a"/>
  <path d="M 106 122 L 138 122 L 114 178 L 109 168 Z" fill="#60a5fa" opacity=".75"/>
  <path d="M 146 122 L 158 122 L 136 180 L 128 180 Z" fill="#bae6fd" opacity=".8"/>
  <path d="M 230 122 L 262 122 L 238 178 L 232 168 Z" fill="#60a5fa" opacity=".75"/>
  <path d="M 270 122 L 282 122 L 260 180 L 252 180 Z" fill="#bae6fd" opacity=".8"/>
  <ellipse cx="190" cy="142" rx="4" ry="8" fill="#cbd5e1" opacity=".8"/>
  <ellipse cx="210" cy="142" rx="4" ry="8" fill="#cbd5e1" opacity=".8"/>
  <circle cx="94" cy="117" r="2.8" fill="#fbbf24"/><circle cx="306" cy="117" r="2.8" fill="#fbbf24"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'sunglasses');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 410, 'belt', 'belt', 'ベルト', 'beruto', '腰带', 'home', '#eff6ff', '#dbeafe', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <path d="M 282 102 C 175 70 82 96 82 144 C 82 192 160 226 278 198" fill="none" stroke="#1e293b" stroke-width="30"/>
  <path d="M 282 102 C 175 70 82 96 82 144 C 82 192 160 226 278 198" fill="none" stroke="#78350f" stroke-width="23"/>
  <path d="M 282 96 C 175 66 88 90 88 140" fill="none" stroke="#b45309" stroke-width="3" opacity=".8"/>
  <path d="M 285 140 L 124 140 Q 100 158 124 176 L 285 176 Z" fill="#b45309" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M 280 146 L 128 146 M 280 170 L 128 170" stroke="#78350f" stroke-width="1.8" stroke-dasharray="5,4"/>
  <circle cx="124" cy="158" r="3.8" fill="#451a03" stroke="#1e293b" stroke-width="1.5"/>
  <circle cx="142" cy="158" r="3.8" fill="#451a03" stroke="#1e293b" stroke-width="1.5"/>
  <circle cx="160" cy="158" r="3.8" fill="#451a03" stroke="#1e293b" stroke-width="1.5"/>
  <circle cx="178" cy="158" r="3.8" fill="#451a03" stroke="#1e293b" stroke-width="1.5"/>
  <circle cx="196" cy="158" r="3.8" fill="#451a03" stroke="#1e293b" stroke-width="1.5"/>
  <rect x="222" y="136" width="14" height="44" rx="3" fill="#92400e" stroke="#1e293b" stroke-width="3"/>
  <rect x="270" y="128" width="44" height="60" rx="10" fill="#fbbf24" stroke="#78350f" stroke-width="3.5"/>
  <rect x="281" y="140" width="22" height="36" rx="4" fill="#b45309" stroke="#78350f" stroke-width="2.5"/>
  <line x1="273" y1="158" x2="296" y2="158" stroke="#78350f" stroke-width="4"/>
  <path d="M 278 136 L 292 136" stroke="#fef3c7" stroke-width="3"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'belt');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 411, 'sunrise', 'sunrise', '日の出', 'hinode', '日出', 'nature', '#f0fdf4', '#dcfce7', '
<g stroke-linecap="round" stroke-linejoin="round">
  <path d="M 200 62 L 200 40 M 152 72 L 138 52 M 248 72 L 262 52 M 118 102 L 96 90 M 282 102 L 304 90 M 98 136 L 74 130 M 302 136 L 326 130" stroke="#f59e0b" stroke-width="5"/>
  <circle cx="200" cy="162" r="76" fill="#fdba74" opacity=".35"/>
  <circle cx="200" cy="162" r="60" fill="#ef4444" stroke="#b91c1c" stroke-width="3"/>
  <path d="M 78 86 Q 88 72 104 78 Q 114 66 130 76 Q 144 78 140 88 L 78 88 Z" fill="#ffffff" stroke="#fda4af" stroke-width="2.5"/>
  <path d="M 268 70 Q 278 58 292 63 Q 302 52 316 62 Q 328 64 324 73 L 268 73 Z" fill="#ffffff" stroke="#fda4af" stroke-width="2.5"/>
  <path d="M 106 118 q 6 -6 12 0 q 6 -6 12 0 M 262 110 q 5 -5 10 0 q 5 -5 10 0" fill="none" stroke="#475569" stroke-width="2.5"/>
  <path d="M 45 162 L 355 162 L 355 240 Q 200 250 45 240 Z" fill="#3b82f6" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M 182 170 L 218 170 M 174 182 L 226 182 M 182 194 L 218 194 M 166 206 L 234 206 M 176 218 L 224 218 M 158 230 L 242 230" stroke="#fbbf24" stroke-width="6" opacity=".9"/>
  <path d="M 70 178 L 130 178 M 270 178 L 335 178 M 60 198 L 140 198 M 260 198 L 345 198 M 76 218 L 138 218 M 262 218 L 330 218" stroke="#93c5fd" stroke-width="3.5"/>
  <path d="M 88 188 L 128 188 M 272 188 L 312 188 M 80 228 L 128 228" stroke="#1d4ed8" stroke-width="3"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'sunrise');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 412, 'sunset', 'sunset', '夕日', 'yuuhi', '日落', 'nature', '#f0fdf4', '#dcfce7', '
<g stroke-linecap="round" stroke-linejoin="round">
  <circle cx="200" cy="152" r="68" fill="#fdba74" opacity=".35"/>
  <circle cx="200" cy="154" r="56" fill="#f97316" stroke="#ea580c" stroke-width="3"/>
  <path d="M 62 66 Q 78 52 98 58 Q 114 44 136 56 L 196 56 Q 210 56 206 68 L 70 72 Q 56 72 62 66 Z" fill="#f472b6" stroke="#9d174d" stroke-width="2.5"/>
  <path d="M 224 82 Q 240 68 260 75 Q 276 62 298 74 L 342 74 Q 354 74 350 85 L 232 88 Q 218 88 224 82 Z" fill="#fb923c" stroke="#9a3412" stroke-width="2.5"/>
  <path d="M 54 116 Q 70 102 92 109 Q 108 96 132 108 L 162 108 Q 174 108 170 120 L 62 122 Q 48 122 54 116 Z" fill="#fb923c" stroke="#9a3412" stroke-width="2.5"/>
  <path d="M 234 122 Q 250 108 272 115 Q 288 102 312 114 L 340 114 Q 352 114 348 126 L 242 128 Q 228 128 234 122 Z" fill="#c084fc" stroke="#6b21a8" stroke-width="2.5"/>
  <path d="M 92 96 q 6 -6 12 0 q 6 -6 12 0 M 280 100 q 5 -5 10 0 q 5 -5 10 0 M 244 54 q 5 -5 10 0 q 5 -5 10 0" fill="none" stroke="#581c87" stroke-width="2.8"/>
  <path d="M 45 212 L 45 192 Q 95 158 142 184 Q 172 170 200 180 Q 232 166 268 182 Q 310 158 355 192 L 355 212 Z" fill="#581c87" stroke="#3b0764" stroke-width="3"/>
  <path d="M 45 244 L 45 212 L 355 212 L 355 244 Z" fill="#312e81" stroke="#1e1b4b" stroke-width="3"/>
  <path d="M 170 220 L 230 220 M 158 230 L 242 230 M 176 239 L 224 239" stroke="#fb923c" stroke-width="5"/>
  <path d="M 68 222 L 128 222 M 272 222 L 332 222 M 84 235 L 136 235 M 264 235 L 316 235" stroke="#818cf8" stroke-width="3"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'sunset');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 413, 'fog', 'fog', '霧', 'kiri', '雾', 'nature', '#f0fdf4', '#dcfce7', '
<g stroke-linecap="round" stroke-linejoin="round">
  <path d="M 55 178 L 118 82 L 168 146 L 232 72 L 295 150 L 345 108 L 345 220 L 55 220 Z" fill="#cbd5e1" opacity=".55"/>
  <path d="M 118 176 L 118 122 M 100 142 L 118 122 L 136 142 M 106 158 L 118 140 L 130 158" stroke="#64748b" stroke-width="5" opacity=".45"/>
  <path d="M 282 176 L 282 114 M 264 138 L 282 114 L 300 138 M 270 156 L 282 136 L 294 156" stroke="#64748b" stroke-width="5" opacity=".4"/>
  <path d="M 70 86 C 130 70 180 98 240 82 C 275 74 305 76 330 84" fill="none" stroke="#94a3b8" stroke-width="20"/>
  <path d="M 70 86 C 130 70 180 98 240 82 C 275 74 305 76 330 84" fill="none" stroke="#f1f5f9" stroke-width="15"/>
  <path d="M 56 122 C 110 108 160 134 220 120 C 270 108 310 112 344 122" fill="none" stroke="#94a3b8" stroke-width="22"/>
  <path d="M 56 122 C 110 108 160 134 220 120 C 270 108 310 112 344 122" fill="none" stroke="#e2e8f0" stroke-width="17"/>
  <path d="M 72 158 C 132 142 182 172 244 156 C 284 146 314 150 334 158" fill="none" stroke="#94a3b8" stroke-width="24"/>
  <path d="M 72 158 C 132 142 182 172 244 156 C 284 146 314 150 334 158" fill="none" stroke="#f8fafc" stroke-width="19"/>
  <path d="M 60 196 C 120 180 175 208 235 194 C 275 184 310 188 340 196" fill="none" stroke="#94a3b8" stroke-width="21"/>
  <path d="M 60 196 C 120 180 175 208 235 194 C 275 184 310 188 340 196" fill="none" stroke="#e2e8f0" stroke-width="16"/>
  <path d="M 94 226 C 144 214 194 234 244 224 C 274 218 294 220 308 226" fill="none" stroke="#94a3b8" stroke-width="17"/>
  <path d="M 94 226 C 144 214 194 234 244 224 C 274 218 294 220 308 226" fill="none" stroke="#f1f5f9" stroke-width="12"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'fog');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 414, 'hail', 'hail', '雹', 'hyou', '冰雹', 'nature', '#f0fdf4', '#dcfce7', '
<g stroke-linecap="round" stroke-linejoin="round">
  <path d="M 104 118 C 82 118 76 90 96 80 C 94 56 126 44 146 56 C 158 34 198 32 214 50 C 236 36 268 48 270 70 C 296 68 306 98 286 112 C 276 122 120 126 104 118 Z" fill="#64748b" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M 102 108 C 140 118 250 118 288 106 C 282 120 120 128 102 108 Z" fill="#475569"/>
  <path d="M 132 128 L 128 140 M 194 122 L 190 134 M 256 130 L 252 142 M 160 168 L 156 180 M 226 174 L 222 186 M 118 198 L 114 210 M 282 194 L 278 206" stroke="#38bdf8" stroke-width="3.5"/>
  <g fill="#e0f2fe" stroke="#0284c7" stroke-width="3">
    <circle cx="134" cy="156" r="13"/>
    <circle cx="196" cy="150" r="15"/>
    <circle cx="258" cy="158" r="12"/>
    <circle cx="162" cy="196" r="14"/>
    <circle cx="228" cy="202" r="13"/>
    <circle cx="120" cy="226" r="11"/>
    <circle cx="284" cy="222" r="12"/>
    <circle cx="198" cy="234" r="11"/>
  </g>
  <g fill="#ffffff">
    <circle cx="129" cy="151" r="4"/><circle cx="190" cy="144" r="4.5"/><circle cx="253" cy="153" r="3.5"/>
    <circle cx="156" cy="190" r="4"/><circle cx="223" cy="197" r="4"/><circle cx="116" cy="222" r="3"/>
    <circle cx="279" cy="217" r="3.5"/><circle cx="194" cy="230" r="3"/>
  </g>
  <path d="M 144 240 L 144 246 M 138 243 L 150 243 M 252 238 L 252 246 M 246 242 L 258 242" stroke="#0284c7" stroke-width="2.5"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'hail');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 415, 'tornado', 'tornado', '竜巻', 'tatsumaki', '龙卷风', 'nature', '#f0fdf4', '#dcfce7', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <path d="M 92 76 C 74 60 88 38 112 40 C 122 24 154 24 166 36 C 184 22 220 24 232 38 C 254 26 286 34 290 52 C 312 54 316 72 298 82 L 100 86 Z" fill="#475569" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M 112 80 C 142 112 230 116 236 148 C 242 180 178 188 188 216 C 193 230 206 236 206 244 L 214 244 C 216 236 206 228 204 216 C 200 190 264 180 260 148 C 256 114 182 108 288 80 Z" fill="#94a3b8" stroke="#334155" stroke-width="3.5"/>
  <path d="M 126 96 C 170 112 234 108 262 124 M 152 126 C 190 138 240 134 260 146 M 176 156 C 204 164 238 162 254 170 M 184 184 C 204 190 224 188 236 194 M 188 210 C 198 214 210 214 216 218 M 196 230 L 212 230" fill="none" stroke="#475569" stroke-width="4"/>
  <path d="M 136 104 C 176 116 228 114 254 126 M 166 136 C 198 144 236 142 254 152 M 184 166 C 206 172 232 170 246 176 M 190 196 C 202 200 218 198 228 202" fill="none" stroke="#cbd5e1" stroke-width="3"/>
  <path d="M 168 242 Q 186 230 204 240 Q 224 230 244 242 Q 232 250 204 248 Q 178 250 168 242 Z" fill="#cbd5e1" stroke="#475569" stroke-width="3"/>
  <circle cx="108" cy="168" r="5" fill="#78716c" stroke="#1e293b" stroke-width="2"/>
  <polygon points="296,142 306,138 310,148 300,152" fill="#78716c" stroke="#1e293b" stroke-width="2"/>
  <ellipse cx="288" cy="204" rx="7" ry="3.5" fill="#22c55e" stroke="#14532d" stroke-width="2" transform="rotate(-25 288 204)"/>
  <path d="M 126 214 L 136 218 L 128 226 Z" fill="#a16207" stroke="#1e293b" stroke-width="2"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'tornado');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 416, 'volcano', 'volcano', '火山', 'kazan', '火山', 'nature', '#f0fdf4', '#dcfce7', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <path d="M 186 92 C 162 84 160 62 178 54 C 172 38 194 28 208 38 C 224 28 246 42 240 58 C 258 64 254 84 234 90 L 226 104 L 190 104 Z" fill="#94a3b8" stroke="#475569" stroke-width="3.5"/>
  <path d="M 186 104 C 178 82 190 66 200 48 C 210 66 222 82 214 104 Z" fill="#f97316" stroke="#7c2d12" stroke-width="3"/>
  <path d="M 194 102 C 192 86 198 74 200 64 C 204 74 208 86 206 102 Z" fill="#fde047"/>
  <circle cx="172" cy="66" r="7" fill="#ef4444" stroke="#7c2d12" stroke-width="2.5"/>
  <circle cx="232" cy="72" r="8" fill="#f97316" stroke="#7c2d12" stroke-width="2.5"/>
  <circle cx="156" cy="88" r="5" fill="#f97316" stroke="#7c2d12" stroke-width="2"/>
  <circle cx="248" cy="94" r="5" fill="#ef4444" stroke="#7c2d12" stroke-width="2"/>
  <path d="M 80 238 L 162 106 Q 200 120 238 106 L 320 238 Z" fill="#78716c" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M 200 114 L 238 106 L 320 238 L 230 238 L 214 180 Z" fill="#57534e" opacity=".6"/>
  <path d="M 162 106 Q 200 122 238 106 L 232 118 Q 200 132 168 118 Z" fill="#44403c" stroke="#1e293b" stroke-width="3"/>
  <ellipse cx="200" cy="108" rx="28" ry="8" fill="#fbbf24" stroke="#7c2d12" stroke-width="2.5"/>
  <path d="M 186 114 C 176 138 188 156 172 180 C 158 202 148 218 142 238 L 162 238 C 168 218 180 200 188 182 C 200 156 190 136 198 114 Z" fill="#ef4444" stroke="#7c2d12" stroke-width="2.5"/>
  <path d="M 191 116 C 186 138 194 156 182 180 C 172 200 162 220 156 238 L 162 238 C 168 218 180 200 188 182 C 198 158 192 136 198 116 Z" fill="#fbbf24"/>
  <path d="M 214 116 C 224 140 218 162 236 186 C 252 206 262 222 270 238 L 250 238 C 242 220 230 204 224 186 C 214 160 220 138 208 116 Z" fill="#f97316" stroke="#7c2d12" stroke-width="2.5"/>
  <path d="M 112 198 L 128 188 L 142 200 M 262 168 L 276 158 L 290 172" fill="none" stroke="#44403c" stroke-width="3"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'volcano');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 417, 'waterfall', 'waterfall', '滝', 'taki', '瀑布', 'nature', '#f0fdf4', '#dcfce7', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <path d="M 58 238 L 58 94 L 96 74 L 150 82 L 164 96 L 150 134 L 158 178 L 144 238 Z" fill="#a8a29e" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M 342 238 L 342 88 L 304 72 L 250 82 L 236 96 L 250 136 L 242 180 L 256 238 Z" fill="#a8a29e" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M 62 140 L 98 128 L 146 138 M 72 196 L 112 184 L 150 194 M 338 136 L 302 126 L 254 138 M 330 194 L 288 182 L 250 192" fill="none" stroke="#78716c" stroke-width="3"/>
  <path d="M 66 82 C 62 62 88 54 102 64 C 114 50 142 58 146 76 L 150 86 L 66 90 Z" fill="#22c55e" stroke="#14532d" stroke-width="3"/>
  <path d="M 334 80 C 338 60 312 52 298 62 C 286 48 258 56 254 74 L 250 84 L 334 88 Z" fill="#22c55e" stroke="#14532d" stroke-width="3"/>
  <path d="M 150 84 L 250 84 L 244 98 L 156 98 Z" fill="#38bdf8" stroke="#1e293b" stroke-width="3"/>
  <path d="M 154 94 L 246 94 L 254 216 Q 200 230 146 216 Z" fill="#38bdf8" stroke="#0284c7" stroke-width="3"/>
  <path d="M 168 96 L 164 210 M 186 96 L 184 218 M 204 96 L 204 220 M 222 96 L 226 216 M 238 96 L 242 208" stroke="#e0f2fe" stroke-width="6" opacity=".9"/>
  <path d="M 176 96 L 174 214 M 214 96 L 215 218" stroke="#ffffff" stroke-width="3.5"/>
  <path d="M 48 232 Q 90 214 146 222 Q 200 208 254 222 Q 310 214 352 232 L 352 244 L 48 244 Z" fill="#0ea5e9" stroke="#1e293b" stroke-width="3"/>
  <g fill="#ffffff" stroke="#0284c7" stroke-width="2.5">
    <circle cx="152" cy="216" r="12"/><circle cx="176" cy="220" r="15"/><circle cx="204" cy="218" r="17"/><circle cx="232" cy="220" r="14"/><circle cx="252" cy="215" r="11"/>
    <circle cx="144" cy="196" r="5"/><circle cx="262" cy="192" r="5"/><circle cx="168" cy="188" r="4"/><circle cx="238" cy="184" r="4"/>
  </g>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'waterfall');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 418, 'island', 'island', '島', 'shima', '岛屿', 'nature', '#f0fdf4', '#dcfce7', '
<g stroke-linecap="round" stroke-linejoin="round">
  <path d="M 45 226 Q 80 208 120 222 T 200 222 T 280 222 T 355 222 L 355 246 L 45 246 Z" fill="#38bdf8" stroke="#0284c7" stroke-width="3"/>
  <path d="M 58 236 Q 92 224 126 234 M 274 234 Q 308 224 342 234" fill="none" stroke="#e0f2fe" stroke-width="4"/>
  <ellipse cx="200" cy="206" rx="112" ry="22" fill="#e0f2fe" stroke="#0284c7" stroke-width="3"/>
  <path d="M 102 204 Q 200 172 298 204 Q 200 226 102 204 Z" fill="#fde047" stroke="#1e293b" stroke-width="3.5"/>
  <polygon points="262,198 266,204 273,203 269,209 272,215 264,212 258,216 259,209 254,204 261,204" fill="#f97316" stroke="#9a3412" stroke-width="1.8"/>
  <path d="M 186 198 C 180 164 190 126 212 96 L 226 102 C 206 128 198 164 204 198 Z" fill="#b45309" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M 186 178 L 201 181 M 187 158 L 201 161 M 192 138 L 207 142 M 200 118 L 214 123" stroke="#78350f" stroke-width="2.5"/>
  <g fill="#22c55e" stroke="#14532d" stroke-width="3">
    <path d="M 218 98 C 188 72 158 72 138 88 C 162 88 188 96 214 106 Z"/>
    <path d="M 218 100 C 184 96 160 112 152 134 C 172 120 194 114 218 108 Z"/>
    <path d="M 222 98 C 244 68 274 64 296 78 C 272 80 248 90 226 106 Z"/>
    <path d="M 224 102 C 254 98 278 112 286 134 C 266 122 246 114 222 110 Z"/>
    <path d="M 220 96 C 208 66 188 54 166 56 C 186 68 202 82 216 102 Z"/>
    <path d="M 222 96 C 234 66 254 54 276 58 C 256 68 240 82 226 102 Z"/>
  </g>
  <path d="M 218 98 L 152 84 M 218 102 L 164 126 M 222 98 L 284 76 M 224 102 L 274 126" stroke="#15803d" stroke-width="2"/>
  <circle cx="212" cy="104" r="8" fill="#78350f" stroke="#1e293b" stroke-width="2.5"/>
  <circle cx="226" cy="108" r="8" fill="#78350f" stroke="#1e293b" stroke-width="2.5"/>
  <circle cx="220" cy="96" r="7" fill="#92400e" stroke="#1e293b" stroke-width="2.5"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'island');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 419, 'desert', 'desert', '砂漠', 'sabaku', '沙漠', 'nature', '#f0fdf4', '#dcfce7', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <circle cx="118" cy="74" r="25" fill="#fbbf24" stroke="#f59e0b" stroke-width="3"/>
  <path d="M 118 38 L 118 30 M 118 110 L 118 118 M 82 74 L 74 74 M 154 74 L 162 74 M 92 48 L 86 42 M 144 48 L 150 42 M 92 100 L 86 106 M 144 100 L 150 106" stroke="#f59e0b" stroke-width="3.5"/>
  <path d="M 45 196 Q 130 132 220 178 T 355 174 L 355 244 L 45 244 Z" fill="#fcd34d" stroke="#d97706" stroke-width="3"/>
  <path d="M 72 182 Q 130 148 188 168" fill="none" stroke="#f59e0b" stroke-width="3"/>
  <path d="M 45 232 Q 160 182 260 214 T 355 210 L 355 246 L 45 246 Z" fill="#fbbf24" stroke="#b45309" stroke-width="3"/>
  <path d="M 96 168 L 96 148 Q 96 143 101 143 Q 106 143 106 148 L 106 155 L 112 155 L 112 149 Q 112 146 115 146 Q 118 146 118 149 L 118 159 Q 118 163 113 163 L 106 163 L 106 172 Z" fill="#22c55e" stroke="#14532d" stroke-width="2.5"/>
  <path d="M 232 214 L 232 120 Q 232 104 246 104 Q 260 104 260 120 L 260 214 Z" fill="#22c55e" stroke="#14532d" stroke-width="3.5"/>
  <path d="M 232 178 L 212 178 Q 200 178 200 166 L 200 148 Q 200 140 207 140 Q 214 140 214 148 L 214 162 L 232 162 Z" fill="#22c55e" stroke="#14532d" stroke-width="3.5"/>
  <path d="M 260 158 L 282 158 Q 294 158 294 146 L 294 130 Q 294 122 287 122 Q 280 122 280 130 L 280 142 L 260 142 Z" fill="#22c55e" stroke="#14532d" stroke-width="3.5"/>
  <path d="M 240 112 L 240 208 M 252 112 L 252 208 M 207 148 L 207 170 L 226 170 M 287 130 L 287 150 L 266 150" stroke="#15803d" stroke-width="2.5"/>
  <path d="M 226 132 L 220 132 M 266 120 L 272 120 M 226 196 L 220 196 M 266 188 L 272 188" stroke="#14532d" stroke-width="2"/>
  <circle cx="240" cy="102" r="4" fill="#f472b6"/><circle cx="252" cy="102" r="4" fill="#f472b6"/><circle cx="246" cy="98" r="4" fill="#fb7185"/><circle cx="246" cy="102" r="2.5" fill="#fde047"/>
  <ellipse cx="152" cy="226" rx="12" ry="5" fill="#d97706"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'desert');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 420, 'cave', 'cave', '洞窟', 'doukutsu', '洞穴', 'nature', '#f0fdf4', '#dcfce7', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <path d="M 54 244 L 54 122 Q 64 48 200 42 Q 336 48 346 122 L 346 244 Z" fill="#78716c" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M 70 96 L 92 108 L 80 130 M 312 92 L 292 108 L 308 128 M 64 184 L 86 194 M 314 182 L 336 194" fill="none" stroke="#57534e" stroke-width="3.5"/>
  <path d="M 90 244 L 90 130 Q 100 76 200 72 Q 300 76 310 130 L 310 244 Z" fill="#1e293b" stroke="#0f172a" stroke-width="3.5"/>
  <path d="M 90 214 Q 200 204 310 214 L 310 244 L 90 244 Z" fill="#44403c" stroke="#0f172a" stroke-width="3"/>
  <g fill="#a8a29e" stroke="#0f172a" stroke-width="2.5">
    <path d="M 104 92 L 128 96 L 114 142 Z"/>
    <path d="M 138 78 L 166 82 L 150 156 Z"/>
    <path d="M 186 72 L 212 72 L 199 116 Z"/>
    <path d="M 228 78 L 258 82 L 244 162 Z"/>
    <path d="M 272 94 L 296 98 L 284 138 Z"/>
    <path d="M 108 236 L 140 236 L 124 198 Z"/>
    <path d="M 156 236 L 198 236 L 177 176 Z"/>
    <path d="M 216 236 L 252 236 L 234 190 Z"/>
    <path d="M 264 236 L 294 236 L 279 204 Z"/>
  </g>
  <path d="M 144 88 L 150 140 M 234 90 L 242 146 M 170 226 L 177 190 M 230 226 L 234 198" stroke="#d6d3d1" stroke-width="2.5"/>
  <path d="M 244 172 C 248 180 249 184 244 187 C 239 184 240 180 244 172 Z" fill="#38bdf8" stroke="#0369a1" stroke-width="1.8"/>
  <path d="M 186 148 Q 192 140 199 147 Q 206 140 212 148 Q 206 146 199 153 Q 192 146 186 148 Z" fill="#64748b"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'cave');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 421, 'earth', 'earth', '地球', 'chikyuu', '地球', 'nature', '#f0fdf4', '#dcfce7', '
<g stroke-linecap="round" stroke-linejoin="round">
  <polygon points="88,68 91,77 100,80 91,83 88,92 85,83 76,80 85,77" fill="#fbbf24"/>
  <polygon points="312,196 315,205 324,208 315,211 312,220 309,211 300,208 309,205" fill="#94a3b8"/>
  <circle cx="200" cy="145" r="90" fill="#3b82f6" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M 268 82 A 90 90 0 0 1 200 235 A 72 90 0 0 0 232 98 Z" fill="#1d4ed8" opacity=".45"/>
  <g fill="#22c55e" stroke="#15803d" stroke-width="2.2">
    <path d="M 146 84 L 168 76 L 186 82 L 178 96 L 188 108 L 172 118 L 164 136 L 152 132 L 144 114 L 130 104 Z"/>
    <path d="M 158 142 L 176 146 L 182 160 L 174 184 L 164 200 L 156 180 L 150 158 Z"/>
    <path d="M 214 80 L 248 76 L 272 88 L 280 104 L 258 112 L 240 104 L 226 112 L 216 100 Z"/>
    <path d="M 222 118 L 246 116 L 256 134 L 248 160 L 234 172 L 222 152 L 216 134 Z"/>
    <path d="M 258 160 L 276 156 L 282 170 L 266 180 Z"/>
  </g>
  <path d="M 168 62 Q 200 52 232 62 Q 200 76 168 62 Z" fill="#f8fafc" stroke="#cbd5e1" stroke-width="2"/>
  <path d="M 172 228 Q 200 236 228 228 Q 200 220 172 228 Z" fill="#f8fafc" stroke="#cbd5e1" stroke-width="2"/>
  <path d="M 122 122 C 150 112 176 128 204 120 M 196 186 C 224 176 254 190 278 180" fill="none" stroke="#ffffff" stroke-width="8" opacity=".8"/>
  <path d="M 134 158 C 150 152 166 160 180 156" fill="none" stroke="#ffffff" stroke-width="6" opacity=".75"/>
  <path d="M 142 92 A 72 72 0 0 1 178 70" fill="none" stroke="#93c5fd" stroke-width="5" opacity=".8"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'earth');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 422, 'planet', 'planet', '惑星', 'wakusei', '行星', 'nature', '#f0fdf4', '#dcfce7', '
<g stroke-linecap="round" stroke-linejoin="round">
  <polygon points="96,58 99,66 107,69 99,72 96,80 93,72 85,69 93,66" fill="#fbbf24"/>
  <polygon points="312,216 314,222 320,224 314,226 312,232 310,226 304,224 310,222" fill="#94a3b8"/>
  <g transform="rotate(-18 200 145)">
    <path d="M 62 145 A 138 40 0 0 1 338 145" fill="none" stroke="#1e293b" stroke-width="20"/>
    <path d="M 62 145 A 138 40 0 0 1 338 145" fill="none" stroke="#f59e0b" stroke-width="14"/>
    <path d="M 62 145 A 138 40 0 0 1 338 145" fill="none" stroke="#fde047" stroke-width="5"/>
    <circle cx="200" cy="145" r="64" fill="#fb923c" stroke="#1e293b" stroke-width="3.5"/>
    <path d="M 144 122 Q 200 108 256 122 L 262 142 Q 200 128 138 142 Z" fill="#f472b6"/>
    <path d="M 138 148 Q 200 134 262 148 L 258 166 Q 200 152 142 166 Z" fill="#fbbf24"/>
    <path d="M 150 176 Q 200 166 250 176 L 238 192 Q 200 184 162 192 Z" fill="#ea580c"/>
    <path d="M 156 106 A 56 56 0 0 1 186 86" fill="none" stroke="#fed7aa" stroke-width="5"/>
    <path d="M 62 145 A 138 40 0 0 0 338 145" fill="none" stroke="#1e293b" stroke-width="20"/>
    <path d="M 62 145 A 138 40 0 0 0 338 145" fill="none" stroke="#f59e0b" stroke-width="14"/>
    <path d="M 62 145 A 138 40 0 0 0 338 145" fill="none" stroke="#fde047" stroke-width="5"/>
  </g>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'planet');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 423, 'satellite', 'satellite', '人工衛星', 'jinkoueisei', '卫星', 'nature', '#f0fdf4', '#dcfce7', '
<g stroke-linecap="round" stroke-linejoin="round">
  <polygon points="92,58 95,66 103,69 95,72 92,80 89,72 81,69 89,66" fill="#fbbf24"/>
  <polygon points="318,204 320,210 326,212 320,214 318,220 316,214 310,212 316,210" fill="#94a3b8"/>
  <line x1="200" y1="102" x2="200" y2="66" stroke="#1e293b" stroke-width="4"/>
  <circle cx="200" cy="62" r="6" fill="#ef4444" stroke="#1e293b" stroke-width="2.5"/>
  <path d="M 214 52 Q 224 62 214 72 M 226 44 Q 242 62 226 80" fill="none" stroke="#38bdf8" stroke-width="3"/>
  <rect x="55" y="102" width="102" height="78" rx="4" fill="#1d4ed8" stroke="#1e293b" stroke-width="3.5"/>
  <rect x="243" y="102" width="102" height="78" rx="4" fill="#1d4ed8" stroke="#1e293b" stroke-width="3.5"/>
  <rect x="61" y="108" width="90" height="66" fill="none" stroke="#fbbf24" stroke-width="2"/>
  <rect x="249" y="108" width="90" height="66" fill="none" stroke="#fbbf24" stroke-width="2"/>
  <path d="M 85 108 L 85 174 M 109 108 L 109 174 M 133 108 L 133 174 M 61 141 L 151 141 M 267 108 L 267 174 M 291 108 L 291 174 M 315 108 L 315 174 M 249 141 L 339 141" stroke="#60a5fa" stroke-width="2"/>
  <rect x="157" y="132" width="15" height="18" fill="#94a3b8" stroke="#1e293b" stroke-width="3"/>
  <rect x="228" y="132" width="15" height="18" fill="#94a3b8" stroke="#1e293b" stroke-width="3"/>
  <rect x="170" y="98" width="60" height="84" rx="6" fill="#fbbf24" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M 176 108 L 224 126 M 176 126 L 224 108 M 176 152 L 224 170 M 176 170 L 224 152" stroke="#d97706" stroke-width="1.8"/>
  <rect x="184" y="122" width="32" height="32" rx="3" fill="#e2e8f0" stroke="#1e293b" stroke-width="2.5"/>
  <circle cx="200" cy="138" r="7" fill="#3b82f6" stroke="#1e293b" stroke-width="2"/>
  <line x1="200" y1="182" x2="200" y2="202" stroke="#1e293b" stroke-width="4"/>
  <path d="M 172 212 Q 200 182 228 212 Q 200 228 172 212 Z" fill="#f8fafc" stroke="#1e293b" stroke-width="3"/>
  <line x1="200" y1="204" x2="200" y2="190" stroke="#1e293b" stroke-width="2.5"/>
  <circle cx="200" cy="188" r="3.5" fill="#ef4444" stroke="#1e293b" stroke-width="1.5"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'satellite');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 424, 'comet', 'comet', '彗星', 'suisei', '彗星', 'nature', '#f0fdf4', '#dcfce7', '
<g stroke-linecap="round" stroke-linejoin="round">
  <polygon points="300,64 304,75 315,79 304,83 300,94 296,83 285,79 296,75" fill="#fbbf24"/>
  <polygon points="106,206 109,214 117,217 109,220 106,228 103,220 95,217 103,214" fill="#38bdf8"/>
  <path d="M 250 170 C 198 118 128 76 60 48 C 108 96 158 152 232 210 Z" fill="#a5f3fc" opacity=".8" stroke="#0891b2" stroke-width="2.5"/>
  <path d="M 252 198 C 210 192 164 176 118 150 C 160 184 202 206 244 214 Z" fill="#67e8f9" opacity=".85" stroke="#0891b2" stroke-width="2"/>
  <path d="M 248 174 C 205 134 150 100 94 72 C 140 116 186 162 238 204 Z" fill="#38bdf8"/>
  <path d="M 246 178 C 212 150 172 122 130 100 C 168 136 204 170 240 198 Z" fill="#f0f9ff"/>
  <circle cx="254" cy="190" r="39" fill="#67e8f9" opacity=".35"/>
  <circle cx="254" cy="190" r="24" fill="#e0f2fe" stroke="#0369a1" stroke-width="3.5"/>
  <circle cx="245" cy="181" r="8" fill="#ffffff"/>
  <circle cx="264" cy="196" r="5" fill="#7dd3fc" stroke="#0284c7" stroke-width="1.5"/>
  <circle cx="258" cy="204" r="3" fill="#7dd3fc"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'comet');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 425, 'telescope', 'telescope', '望遠鏡', 'bouenkyou', '望远镜', 'nature', '#f0fdf4', '#dcfce7', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <polygon points="306,48 310,59 321,63 310,67 306,78 302,67 291,63 302,59" fill="#fbbf24" stroke="#d97706" stroke-width="1.5"/>
  <polygon points="340,94 342,100 348,102 342,104 340,110 338,104 332,102 338,100" fill="#f59e0b"/>
  <line x1="196" y1="156" x2="116" y2="244" stroke="#1e293b" stroke-width="10"/>
  <line x1="196" y1="156" x2="116" y2="244" stroke="#64748b" stroke-width="5"/>
  <line x1="204" y1="156" x2="286" y2="244" stroke="#1e293b" stroke-width="10"/>
  <line x1="204" y1="156" x2="286" y2="244" stroke="#64748b" stroke-width="5"/>
  <line x1="200" y1="160" x2="200" y2="246" stroke="#1e293b" stroke-width="10"/>
  <line x1="200" y1="160" x2="200" y2="246" stroke="#94a3b8" stroke-width="5"/>
  <line x1="152" y1="202" x2="248" y2="202" stroke="#475569" stroke-width="4"/>
  <ellipse cx="114" cy="246" rx="9" ry="5" fill="#1e293b"/>
  <ellipse cx="288" cy="246" rx="9" ry="5" fill="#1e293b"/>
  <ellipse cx="200" cy="248" rx="9" ry="5" fill="#1e293b"/>
  <rect x="182" y="130" width="36" height="36" rx="7" fill="#f59e0b" stroke="#1e293b" stroke-width="3.5"/>
  <circle cx="224" cy="150" r="7" fill="#ef4444" stroke="#1e293b" stroke-width="2.5"/>
  <g transform="translate(200,136) rotate(-38)">
    <rect x="-82" y="-22" width="162" height="44" rx="8" fill="#f8fafc" stroke="#1e293b" stroke-width="3.5"/>
    <path d="M -70 -14 L 50 -14" stroke="#ffffff" stroke-width="5"/>
    <rect x="-32" y="-22" width="18" height="44" fill="#3b82f6" stroke="#1e293b" stroke-width="2.5"/>
    <rect x="66" y="-27" width="20" height="54" rx="5" fill="#334155" stroke="#1e293b" stroke-width="3"/>
    <ellipse cx="86" cy="0" rx="5" ry="21" fill="#38bdf8" stroke="#1e293b" stroke-width="2.5"/>
    <rect x="-96" y="-14" width="16" height="28" rx="3" fill="#94a3b8" stroke="#1e293b" stroke-width="3"/>
    <rect x="-108" y="-8" width="13" height="16" rx="2" fill="#1e293b"/>
    <rect x="-22" y="-35" width="48" height="12" rx="4" fill="#ef4444" stroke="#1e293b" stroke-width="2.5"/>
    <line x1="-4" y1="-23" x2="-4" y2="-14" stroke="#1e293b" stroke-width="3"/>
  </g>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'telescope');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 426, 'policecar', 'policecar', 'パトカー', 'patokaa', '警车', 'city', '#f8fafc', '#e2e8f0', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <path d="M 68 198 L 68 166 Q 68 154 82 152 L 126 148 L 158 112 Q 164 104 176 104 L 242 104 Q 254 104 262 114 L 286 148 L 318 154 Q 332 156 332 170 L 332 198 Z" fill="#f8fafc" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M 68 182 L 332 182 L 332 198 L 68 198 Z" fill="#1e293b"/>
  <path d="M 284 148 L 318 154 Q 332 156 332 170 L 332 182 L 278 182 Z" fill="#1e293b"/>
  <path d="M 68 166 Q 68 154 82 152 L 126 148 L 118 182 L 68 182 Z" fill="#1e293b"/>
  <path d="M 176 114 L 164 114 L 140 146 L 198 146 L 198 114 Z" fill="#bae6fd" stroke="#1e293b" stroke-width="2.5"/>
  <path d="M 208 114 L 240 114 L 240 146 L 208 146 Z" fill="#bae6fd" stroke="#1e293b" stroke-width="2.5"/>
  <path d="M 248 114 L 256 114 L 280 146 L 248 146 Z" fill="#7dd3fc" stroke="#1e293b" stroke-width="2.5"/>
  <line x1="202" y1="150" x2="202" y2="182" stroke="#1e293b" stroke-width="2.5"/>
  <rect x="210" y="155" width="18" height="5" rx="2.5" fill="#1e293b"/>
  <polygon points="156,158 159,165 166,166 161,171 162,178 156,174 150,178 151,171 146,166 153,165" fill="#fbbf24" stroke="#78350f" stroke-width="1.5"/>
  <rect x="180" y="96" width="48" height="9" rx="3" fill="#475569" stroke="#1e293b" stroke-width="2.5"/>
  <path d="M 184 96 L 184 89 Q 184 84 193 84 Q 202 84 202 89 L 202 96 Z" fill="#ef4444" stroke="#1e293b" stroke-width="2.5"/>
  <path d="M 206 96 L 206 89 Q 206 84 215 84 Q 224 84 224 89 L 224 96 Z" fill="#3b82f6" stroke="#1e293b" stroke-width="2.5"/>
  <path d="M 176 78 L 170 70 M 193 76 L 193 66 M 230 78 L 236 70" stroke="#f59e0b" stroke-width="3"/>
  <rect x="318" y="160" width="13" height="9" rx="3" fill="#fde047" stroke="#1e293b" stroke-width="2"/>
  <rect x="69" y="160" width="9" height="10" rx="2" fill="#ef4444" stroke="#1e293b" stroke-width="2"/>
  <path d="M 272 142 L 282 136 L 286 144 Z" fill="#1e293b" stroke="#1e293b" stroke-width="2"/>
  <circle cx="132" cy="198" r="25" fill="#1e293b" stroke="#0f172a" stroke-width="3"/>
  <circle cx="132" cy="198" r="11" fill="#cbd5e1" stroke="#64748b" stroke-width="2.5"/>
  <circle cx="272" cy="198" r="25" fill="#1e293b" stroke="#0f172a" stroke-width="3"/>
  <circle cx="272" cy="198" r="11" fill="#cbd5e1" stroke="#64748b" stroke-width="2.5"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'policecar');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 427, 'firetruck', 'firetruck', '消防車', 'shoubousha', '消防车', 'city', '#f8fafc', '#e2e8f0', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <rect x="62" y="106" width="176" height="92" rx="6" fill="#ef4444" stroke="#1e293b" stroke-width="3.5"/>
  <rect x="74" y="120" width="102" height="62" rx="3" fill="#e2e8f0" stroke="#1e293b" stroke-width="2.5"/>
  <path d="M 76 132 L 174 132 M 76 144 L 174 144 M 76 156 L 174 156 M 76 168 L 174 168" stroke="#94a3b8" stroke-width="2.5"/>
  <rect x="112" y="174" width="26" height="5" rx="2" fill="#475569"/>
  <rect x="186" y="122" width="40" height="60" rx="3" fill="#b91c1c" stroke="#1e293b" stroke-width="2.5"/>
  <circle cx="198" cy="136" r="6" fill="#f8fafc" stroke="#1e293b" stroke-width="2"/>
  <circle cx="214" cy="136" r="6" fill="#facc15" stroke="#1e293b" stroke-width="2"/>
  <circle cx="206" cy="158" r="9" fill="#94a3b8" stroke="#1e293b" stroke-width="2"/>
  <rect x="64" y="184" width="172" height="9" fill="#f8fafc"/>
  <path d="M 236 198 L 236 110 L 292 110 L 326 146 L 330 198 Z" fill="#dc2626" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M 284 120 L 314 148 L 282 148 Z" fill="#bae6fd" stroke="#1e293b" stroke-width="2.5"/>
  <rect x="244" y="120" width="28" height="28" rx="3" fill="#bae6fd" stroke="#1e293b" stroke-width="2.5"/>
  <rect x="236" y="184" width="90" height="9" fill="#f8fafc"/>
  <rect x="250" y="100" width="28" height="10" rx="3" fill="#475569" stroke="#1e293b" stroke-width="2"/>
  <path d="M 254 100 L 254 93 Q 254 88 264 88 Q 274 88 274 93 L 274 100 Z" fill="#ef4444" stroke="#1e293b" stroke-width="2.5"/>
  <rect x="60" y="80" width="214" height="22" rx="3" fill="#fbbf24" stroke="#1e293b" stroke-width="3"/>
  <path d="M 74 82 L 74 100 M 92 82 L 92 100 M 110 82 L 110 100 M 128 82 L 128 100 M 146 82 L 146 100 M 164 82 L 164 100 M 182 82 L 182 100 M 200 82 L 200 100 M 218 82 L 218 100 M 236 82 L 236 100 M 254 82 L 254 100" stroke="#78350f" stroke-width="2.5"/>
  <rect x="192" y="100" width="24" height="10" fill="#475569" stroke="#1e293b" stroke-width="2.5"/>
  <rect x="316" y="164" width="13" height="10" rx="2" fill="#fde047" stroke="#1e293b" stroke-width="2"/>
  <rect x="60" y="194" width="274" height="8" rx="3" fill="#64748b" stroke="#1e293b" stroke-width="2.5"/>
  <circle cx="124" cy="198" r="25" fill="#1e293b" stroke="#0f172a" stroke-width="3"/>
  <circle cx="124" cy="198" r="11" fill="#cbd5e1" stroke="#64748b" stroke-width="2.5"/>
  <circle cx="282" cy="198" r="25" fill="#1e293b" stroke="#0f172a" stroke-width="3"/>
  <circle cx="282" cy="198" r="11" fill="#cbd5e1" stroke="#64748b" stroke-width="2.5"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'firetruck');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 428, 'tractor', 'tractor', 'トラクター', 'torakutaa', '拖拉机', 'city', '#f8fafc', '#e2e8f0', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <path d="M 130 194 L 306 194 L 306 176 L 212 166 L 198 146 L 130 146 Z" fill="#15803d" stroke="#1e293b" stroke-width="3.5"/>
  <rect x="206" y="136" width="102" height="54" rx="8" fill="#22c55e" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M 214 146 L 282 146 M 214 158 L 282 158" stroke="#16a34a" stroke-width="3"/>
  <path d="M 290 140 L 290 186 M 297 142 L 297 186" stroke="#1e293b" stroke-width="2.5"/>
  <circle cx="299" cy="148" r="5.5" fill="#fde047" stroke="#1e293b" stroke-width="2"/>
  <rect x="110" y="72" width="94" height="78" fill="#bae6fd" stroke="#1e293b" stroke-width="3.5"/>
  <line x1="180" y1="72" x2="180" y2="150" stroke="#1e293b" stroke-width="4"/>
  <rect x="102" y="62" width="110" height="14" rx="5" fill="#1e293b"/>
  <line x1="186" y1="134" x2="174" y2="146" stroke="#1e293b" stroke-width="3"/>
  <circle cx="188" cy="131" r="8" fill="none" stroke="#1e293b" stroke-width="3"/>
  <rect x="234" y="94" width="12" height="44" rx="2" fill="#475569" stroke="#1e293b" stroke-width="3"/>
  <rect x="231" y="90" width="18" height="7" rx="2" fill="#1e293b"/>
  <circle cx="246" cy="80" r="8" fill="#cbd5e1" stroke="#64748b" stroke-width="2.5"/>
  <circle cx="256" cy="66" r="10" fill="#e2e8f0" stroke="#64748b" stroke-width="2.5"/>
  <path d="M 80 164 Q 138 110 196 164 L 186 174 Q 138 128 90 174 Z" fill="#16a34a" stroke="#1e293b" stroke-width="3"/>
  <circle cx="138" cy="188" r="54" fill="#1e293b" stroke="#0f172a" stroke-width="3.5"/>
  <path d="M 138 134 L 138 142 M 176 150 L 170 156 M 192 188 L 184 188 M 176 226 L 170 220 M 138 242 L 138 234 M 100 226 L 106 220 M 84 188 L 92 188 M 100 150 L 106 156" stroke="#475569" stroke-width="5"/>
  <circle cx="138" cy="188" r="31" fill="#facc15" stroke="#1e293b" stroke-width="3"/>
  <circle cx="138" cy="188" r="12" fill="#16a34a" stroke="#1e293b" stroke-width="2.5"/>
  <circle cx="276" cy="212" r="30" fill="#1e293b" stroke="#0f172a" stroke-width="3"/>
  <circle cx="276" cy="212" r="16" fill="#facc15" stroke="#1e293b" stroke-width="2.5"/>
  <circle cx="276" cy="212" r="6" fill="#16a34a" stroke="#1e293b" stroke-width="2"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'tractor');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 429, 'scooter', 'scooter', 'スクーター', 'sukuutaa', '踏板车', 'city', '#f8fafc', '#e2e8f0', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <circle cx="132" cy="212" r="25" fill="#1e293b" stroke="#0f172a" stroke-width="3"/>
  <circle cx="132" cy="212" r="11" fill="#cbd5e1" stroke="#64748b" stroke-width="2.5"/>
  <circle cx="268" cy="212" r="25" fill="#1e293b" stroke="#0f172a" stroke-width="3"/>
  <circle cx="268" cy="212" r="11" fill="#cbd5e1" stroke="#64748b" stroke-width="2.5"/>
  <path d="M 96 204 C 86 162 108 136 148 136 C 178 136 192 154 196 184 L 190 198 L 158 198 A 28 28 0 0 0 106 198 Z" fill="#14b8a6" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M 102 162 C 118 148 152 146 178 154" fill="none" stroke="#5eead4" stroke-width="4"/>
  <rect x="120" y="126" width="70" height="15" rx="7" fill="#78350f" stroke="#1e293b" stroke-width="3"/>
  <rect x="90" y="150" width="10" height="14" rx="3" fill="#ef4444" stroke="#1e293b" stroke-width="2"/>
  <rect x="182" y="186" width="64" height="13" rx="4" fill="#0f766e" stroke="#1e293b" stroke-width="3"/>
  <path d="M 232 192 C 252 172 256 142 244 108 L 266 104 C 282 142 276 176 256 196 Z" fill="#14b8a6" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M 240 200 Q 268 174 296 200 L 289 208 Q 268 188 247 208 Z" fill="#0d9488" stroke="#1e293b" stroke-width="3"/>
  <path d="M 258 110 L 268 194" fill="none" stroke="#64748b" stroke-width="5"/>
  <path d="M 246 106 L 280 106" stroke="#1e293b" stroke-width="6"/>
  <circle cx="250" cy="104" r="14" fill="#fef3c7" stroke="#1e293b" stroke-width="3"/>
  <circle cx="246" cy="100" r="4" fill="#ffffff"/>
  <line x1="244" y1="94" x2="234" y2="76" stroke="#1e293b" stroke-width="3"/>
  <ellipse cx="230" cy="70" rx="10" ry="7" fill="#e2e8f0" stroke="#1e293b" stroke-width="2.5" transform="rotate(-20 230 70)"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'scooter');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 430, 'tram', 'tram', '路面電車', 'romendensha', '有轨电车', 'city', '#f8fafc', '#e2e8f0', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <line x1="52" y1="48" x2="348" y2="48" stroke="#475569" stroke-width="3"/>
  <path d="M 52 48 L 72 34 M 348 48 L 328 34" stroke="#64748b" stroke-width="2.5"/>
  <polygon points="144,224 256,224 274,248 126,248" fill="#94a3b8" stroke="#1e293b" stroke-width="2.5"/>
  <path d="M 138 232 L 262 232 M 132 240 L 268 240" stroke="#78350f" stroke-width="4"/>
  <line x1="152" y1="216" x2="142" y2="248" stroke="#1e293b" stroke-width="6"/>
  <line x1="248" y1="216" x2="258" y2="248" stroke="#1e293b" stroke-width="6"/>
  <path d="M 182 90 L 200 72 L 218 90 M 200 72 L 180 50 M 200 72 L 220 50 M 174 49 L 226 49" fill="none" stroke="#1e293b" stroke-width="6"/>
  <path d="M 182 90 L 200 72 L 218 90 M 200 72 L 180 50 M 200 72 L 220 50 M 174 49 L 226 49" fill="none" stroke="#fbbf24" stroke-width="2.5"/>
  <path d="M 122 96 Q 122 88 134 88 L 266 88 Q 278 88 278 96 L 284 200 Q 284 214 270 214 L 130 214 Q 116 214 116 200 Z" fill="#ef4444" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M 122 96 Q 122 88 134 88 L 266 88 Q 278 88 278 96 L 280 152 L 120 152 Z" fill="#fef3c7"/>
  <path d="M 120 152 L 280 152" stroke="#1e293b" stroke-width="3"/>
  <rect x="170" y="94" width="60" height="14" rx="3" fill="#1e293b"/>
  <circle cx="182" cy="101" r="2" fill="#fde047"/><circle cx="192" cy="101" r="2" fill="#fde047"/><circle cx="202" cy="101" r="2" fill="#fde047"/><circle cx="212" cy="101" r="2" fill="#fde047"/>
  <rect x="128" y="114" width="64" height="36" rx="4" fill="#bae6fd" stroke="#1e293b" stroke-width="2.5"/>
  <rect x="208" y="114" width="64" height="36" rx="4" fill="#bae6fd" stroke="#1e293b" stroke-width="2.5"/>
  <path d="M 136 120 L 152 144 M 216 120 L 232 144" stroke="#ffffff" stroke-width="3"/>
  <line x1="200" y1="114" x2="200" y2="208" stroke="#1e293b" stroke-width="3"/>
  <circle cx="142" cy="180" r="9" fill="#fde047" stroke="#1e293b" stroke-width="2.5"/>
  <circle cx="258" cy="180" r="9" fill="#fde047" stroke="#1e293b" stroke-width="2.5"/>
  <rect x="126" y="200" width="148" height="9" rx="3" fill="#64748b" stroke="#1e293b" stroke-width="2.5"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'tram');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 431, 'ferry', 'ferry', 'フェリー', 'ferii', '渡轮', 'city', '#f8fafc', '#e2e8f0', '
<g stroke-linecap="round" stroke-linejoin="round">
  <path d="M 45 222 Q 80 210 115 220 T 185 220 T 255 220 T 355 220 L 355 246 L 45 246 Z" fill="#38bdf8" stroke="#0284c7" stroke-width="3"/>
  <path d="M 62 166 L 338 166 L 314 210 Q 200 222 86 210 Z" fill="#f8fafc" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M 74 190 L 326 190 L 314 210 Q 200 222 86 210 Z" fill="#2563eb"/>
  <path d="M 74 190 L 326 190" stroke="#1e293b" stroke-width="2.5"/>
  <circle cx="110" cy="178" r="5" fill="#1e293b"/><circle cx="140" cy="178" r="5" fill="#1e293b"/><circle cx="170" cy="178" r="5" fill="#1e293b"/><circle cx="200" cy="178" r="5" fill="#1e293b"/><circle cx="230" cy="178" r="5" fill="#1e293b"/><circle cx="260" cy="178" r="5" fill="#1e293b"/><circle cx="290" cy="178" r="5" fill="#1e293b"/>
  <rect x="100" y="128" width="200" height="38" rx="4" fill="#f8fafc" stroke="#1e293b" stroke-width="3"/>
  <path d="M 112 138 L 130 138 L 130 154 L 112 154 Z M 140 138 L 158 138 L 158 154 L 140 154 Z M 168 138 L 186 138 L 186 154 L 168 154 Z M 196 138 L 214 138 L 214 154 L 196 154 Z M 224 138 L 242 138 L 242 154 L 224 154 Z M 252 138 L 270 138 L 270 154 L 252 154 Z" fill="#38bdf8" stroke="#1e293b" stroke-width="2"/>
  <rect x="130" y="98" width="130" height="30" rx="4" fill="#f8fafc" stroke="#1e293b" stroke-width="3"/>
  <path d="M 140 106 L 158 106 L 158 120 L 140 120 Z M 166 106 L 184 106 L 184 120 L 166 120 Z M 192 106 L 210 106 L 210 120 L 192 120 Z M 218 106 L 236 106 L 236 120 L 218 120 Z" fill="#7dd3fc" stroke="#1e293b" stroke-width="2"/>
  <path d="M 232 98 L 236 68 L 262 68 L 266 98 Z" fill="#f97316" stroke="#1e293b" stroke-width="3"/>
  <rect x="233" y="64" width="32" height="8" rx="2" fill="#1e293b"/>
  <line x1="116" y1="98" x2="116" y2="64" stroke="#1e293b" stroke-width="3"/>
  <path d="M 116 66 L 140 72 L 116 80 Z" fill="#ef4444" stroke="#1e293b" stroke-width="2"/>
  <path d="M 62 226 Q 96 216 130 224 M 270 224 Q 304 216 338 226" fill="none" stroke="#e0f2fe" stroke-width="4"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'ferry');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 432, 'submarine', 'submarine', '潜水艦', 'sensuikan', '潜水艇', 'city', '#f8fafc', '#e2e8f0', '
<g stroke-linecap="round" stroke-linejoin="round">
  <path d="M 45 64 Q 70 54 95 64 T 145 64 T 195 64 T 245 64 T 295 64 T 355 64" fill="none" stroke="#0284c7" stroke-width="5"/>
  <path d="M 55 72 Q 80 64 105 72 M 280 72 Q 305 64 330 72" fill="none" stroke="#7dd3fc" stroke-width="3"/>
  <circle cx="248" cy="48" r="6" fill="#e0f2fe" stroke="#0284c7" stroke-width="2"/>
  <circle cx="266" cy="34" r="8" fill="#e0f2fe" stroke="#0284c7" stroke-width="2"/>
  <circle cx="120" cy="98" r="7" fill="#e0f2fe" stroke="#0284c7" stroke-width="2"/>
  <circle cx="104" cy="82" r="5" fill="#e0f2fe" stroke="#0284c7" stroke-width="2"/>
  <path d="M 200 102 L 200 58 L 230 58" fill="none" stroke="#1e293b" stroke-width="12"/>
  <path d="M 200 102 L 200 58 L 230 58" fill="none" stroke="#94a3b8" stroke-width="6"/>
  <rect x="226" y="52" width="10" height="12" rx="2" fill="#38bdf8" stroke="#1e293b" stroke-width="2"/>
  <path d="M 82 132 L 66 106 L 100 122 Z" fill="#eab308" stroke="#1e293b" stroke-width="3"/>
  <path d="M 82 204 L 66 230 L 100 214 Z" fill="#eab308" stroke="#1e293b" stroke-width="3"/>
  <path d="M 96 128 L 296 128 C 330 128 344 146 344 167 C 344 188 330 206 296 206 L 96 206 C 68 206 54 188 54 167 C 54 146 68 128 96 128 Z" fill="#facc15" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M 60 182 C 120 196 280 196 338 182 C 330 198 316 206 296 206 L 96 206 C 78 206 66 198 60 182 Z" fill="#eab308"/>
  <path d="M 172 128 L 176 102 Q 200 94 224 102 L 228 128 Z" fill="#eab308" stroke="#1e293b" stroke-width="3.5"/>
  <circle cx="116" cy="167" r="14" fill="#38bdf8" stroke="#1e293b" stroke-width="3.5"/>
  <circle cx="168" cy="167" r="14" fill="#38bdf8" stroke="#1e293b" stroke-width="3.5"/>
  <circle cx="220" cy="167" r="14" fill="#38bdf8" stroke="#1e293b" stroke-width="3.5"/>
  <circle cx="272" cy="167" r="14" fill="#38bdf8" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M 110 161 A 8 8 0 0 1 118 158 M 162 161 A 8 8 0 0 1 170 158 M 214 161 A 8 8 0 0 1 222 158 M 266 161 A 8 8 0 0 1 274 158" fill="none" stroke="#e0f2fe" stroke-width="3"/>
  <line x1="60" y1="167" x2="46" y2="167" stroke="#1e293b" stroke-width="4"/>
  <ellipse cx="44" cy="156" rx="5" ry="12" fill="#94a3b8" stroke="#1e293b" stroke-width="2.5" transform="rotate(-25 44 156)"/>
  <ellipse cx="44" cy="178" rx="5" ry="12" fill="#94a3b8" stroke="#1e293b" stroke-width="2.5" transform="rotate(25 44 178)"/>
  <path d="M 292 206 L 310 222 L 326 222" fill="none" stroke="#1e293b" stroke-width="6"/>
  <path d="M 292 206 L 310 222 L 326 222" fill="none" stroke="#eab308" stroke-width="3"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'submarine');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 433, 'sailboat', 'sailboat', 'ヨット', 'yotto', '帆船', 'city', '#f8fafc', '#e2e8f0', '
<g stroke-linecap="round" stroke-linejoin="round">
  <path d="M 198 48 L 198 182" stroke="#1e293b" stroke-width="7"/>
  <path d="M 198 48 L 198 182" stroke="#78350f" stroke-width="3.5"/>
  <path d="M 198 50 L 228 57 L 198 66 Z" fill="#ef4444" stroke="#1e293b" stroke-width="2.5"/>
  <path d="M 208 64 L 208 170 L 292 170 Z" fill="#ffffff" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M 208 104 L 252 104 L 266 124 L 208 124 Z" fill="#fb7185"/>
  <path d="M 208 146 L 280 146 L 292 164 L 208 164 Z" fill="#fb7185"/>
  <path d="M 188 76 L 188 170 L 108 170 Z" fill="#e0f2fe" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M 188 122 L 148 122 L 134 140 L 188 140 Z" fill="#38bdf8"/>
  <line x1="104" y1="172" x2="296" y2="172" stroke="#1e293b" stroke-width="4"/>
  <rect x="98" y="174" width="204" height="10" rx="4" fill="#d97706" stroke="#1e293b" stroke-width="3"/>
  <path d="M 94 182 L 306 182 L 284 210 Q 200 220 116 210 Z" fill="#ef4444" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M 104 190 L 296 190" stroke="#ffffff" stroke-width="4"/>
  <path d="M 45 224 Q 80 210 120 222 T 200 222 T 280 222 T 355 222 L 355 246 L 45 246 Z" fill="#38bdf8" stroke="#0284c7" stroke-width="3"/>
  <path d="M 60 234 Q 95 224 130 232 M 270 232 Q 305 224 340 232" fill="none" stroke="#e0f2fe" stroke-width="4"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'sailboat');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 434, 'trafficlight', 'trafficlight', '信号', 'shingou', '红绿灯', 'city', '#f8fafc', '#e2e8f0', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <rect x="192" y="212" width="16" height="36" fill="#64748b" stroke="#1e293b" stroke-width="3"/>
  <rect x="180" y="244" width="40" height="7" rx="3" fill="#475569" stroke="#1e293b" stroke-width="2.5"/>
  <rect x="146" y="92" width="8" height="26" rx="2" fill="#475569" stroke="#1e293b" stroke-width="2.5"/>
  <rect x="246" y="92" width="8" height="26" rx="2" fill="#475569" stroke="#1e293b" stroke-width="2.5"/>
  <rect x="152" y="46" width="96" height="172" rx="18" fill="#1e293b" stroke="#0f172a" stroke-width="3.5"/>
  <rect x="160" y="54" width="80" height="156" rx="12" fill="#334155"/>
  <path d="M 162 82 Q 200 60 238 82 L 238 89 L 162 89 Z" fill="#1e293b" stroke="#0f172a" stroke-width="2.5"/>
  <path d="M 162 132 Q 200 110 238 132 L 238 139 L 162 139 Z" fill="#1e293b" stroke="#0f172a" stroke-width="2.5"/>
  <path d="M 162 182 Q 200 160 238 182 L 238 189 L 162 189 Z" fill="#1e293b" stroke="#0f172a" stroke-width="2.5"/>
  <circle cx="200" cy="96" r="30" fill="#ef4444" opacity=".2"/>
  <circle cx="200" cy="96" r="22" fill="#ef4444" stroke="#0f172a" stroke-width="3"/>
  <ellipse cx="192" cy="88" rx="6" ry="4" fill="#fecdd3" transform="rotate(-30 192 88)"/>
  <circle cx="200" cy="146" r="22" fill="#a16207" stroke="#0f172a" stroke-width="3"/>
  <ellipse cx="192" cy="138" rx="6" ry="4" fill="#facc15" opacity=".4" transform="rotate(-30 192 138)"/>
  <circle cx="200" cy="196" r="22" fill="#166534" stroke="#0f172a" stroke-width="3"/>
  <ellipse cx="192" cy="188" rx="6" ry="4" fill="#4ade80" opacity=".4" transform="rotate(-30 192 188)"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'trafficlight');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 435, 'crosswalk', 'crosswalk', '横断歩道', 'oudanhodou', '斑马线', 'city', '#f8fafc', '#e2e8f0', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <polygon points="60,68 340,68 364,244 36,244" fill="#475569" stroke="#1e293b" stroke-width="3.5"/>
  <polygon points="48,54 352,54 340,72 60,72" fill="#cbd5e1" stroke="#1e293b" stroke-width="3"/>
  <line x1="70" y1="63" x2="330" y2="63" stroke="#94a3b8" stroke-width="2" stroke-dasharray="14,10"/>
  <path d="M 200 76 L 200 104" stroke="#facc15" stroke-width="6"/>
  <polygon points="66,112 92,112 90,125 63,125" fill="#f8fafc"/>
  <polygon points="114,112 140,112 139,125 112,125" fill="#f8fafc"/>
  <polygon points="162,112 188,112 188,125 161,125" fill="#f8fafc"/>
  <polygon points="212,112 238,112 239,125 212,125" fill="#f8fafc"/>
  <polygon points="260,112 286,112 288,125 261,125" fill="#f8fafc"/>
  <polygon points="308,112 334,112 337,125 310,125" fill="#f8fafc"/>
  <polygon points="61,134 89,134 86,149 58,149" fill="#f8fafc"/>
  <polygon points="111,134 139,134 138,149 109,149" fill="#f8fafc"/>
  <polygon points="161,134 189,134 189,149 160,149" fill="#f8fafc"/>
  <polygon points="211,134 239,134 240,149 211,149" fill="#f8fafc"/>
  <polygon points="261,134 289,134 291,149 262,149" fill="#f8fafc"/>
  <polygon points="311,134 339,134 342,149 314,149" fill="#f8fafc"/>
  <polygon points="56,158 86,158 83,175 52,175" fill="#f8fafc"/>
  <polygon points="107,158 137,158 135,175 104,175" fill="#f8fafc"/>
  <polygon points="158,158 188,158 187,175 156,175" fill="#f8fafc"/>
  <polygon points="211,158 241,158 242,175 211,175" fill="#f8fafc"/>
  <polygon points="262,158 292,158 294,175 263,175" fill="#f8fafc"/>
  <polygon points="314,158 344,158 348,175 317,175" fill="#f8fafc"/>
  <polygon points="51,184 83,184 79,203 46,203" fill="#f8fafc"/>
  <polygon points="103,184 135,184 133,203 100,203" fill="#f8fafc"/>
  <polygon points="156,184 188,184 187,203 154,203" fill="#f8fafc"/>
  <polygon points="211,184 243,184 244,203 211,203" fill="#f8fafc"/>
  <polygon points="264,184 296,184 299,203 266,203" fill="#f8fafc"/>
  <polygon points="317,184 349,184 354,203 321,203" fill="#f8fafc"/>
  <polygon points="46,212 80,212 75,233 40,233" fill="#f8fafc"/>
  <polygon points="100,212 134,212 131,233 96,233" fill="#f8fafc"/>
  <polygon points="155,212 189,212 187,233 152,233" fill="#f8fafc"/>
  <polygon points="211,212 245,212 246,233 211,233" fill="#f8fafc"/>
  <polygon points="266,212 300,212 304,233 269,233" fill="#f8fafc"/>
  <polygon points="320,212 354,212 360,233 325,233" fill="#f8fafc"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'crosswalk');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 436, 'fountain', 'fountain', '噴水', 'funsui', '喷泉', 'city', '#f8fafc', '#e2e8f0', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <path d="M 72 196 Q 200 178 328 196 L 320 224 Q 200 246 80 224 Z" fill="#94a3b8" stroke="#1e293b" stroke-width="3.5"/>
  <ellipse cx="200" cy="196" rx="118" ry="17" fill="#38bdf8" stroke="#0284c7" stroke-width="2.5"/>
  <path d="M 184 152 L 216 152 L 222 196 L 178 196 Z" fill="#cbd5e1" stroke="#1e293b" stroke-width="3"/>
  <path d="M 128 142 Q 200 130 272 142 L 264 158 Q 200 170 136 158 Z" fill="#cbd5e1" stroke="#1e293b" stroke-width="3.5"/>
  <ellipse cx="200" cy="142" rx="62" ry="9" fill="#38bdf8" stroke="#0284c7" stroke-width="2"/>
  <rect x="192" y="118" width="16" height="24" rx="3" fill="#cbd5e1" stroke="#1e293b" stroke-width="2.5"/>
  <circle cx="200" cy="112" r="9" fill="#e2e8f0" stroke="#1e293b" stroke-width="3"/>
  <path d="M 200 106 L 200 76 M 198 108 C 178 84 156 104 154 136 M 202 108 C 222 84 244 104 246 136" fill="none" stroke="#0284c7" stroke-width="6"/>
  <path d="M 200 106 L 200 76 M 198 108 C 178 84 156 104 154 136 M 202 108 C 222 84 244 104 246 136" fill="none" stroke="#bae6fd" stroke-width="3"/>
  <path d="M 136 140 C 104 138 96 164 104 192 M 264 140 C 296 138 304 164 296 192" fill="none" stroke="#0284c7" stroke-width="6"/>
  <path d="M 136 140 C 104 138 96 164 104 192 M 264 140 C 296 138 304 164 296 192" fill="none" stroke="#e0f2fe" stroke-width="3"/>
  <g fill="#e0f2fe" stroke="#0284c7" stroke-width="2">
    <circle cx="200" cy="72" r="4"/><circle cx="152" cy="122" r="3.5"/><circle cx="248" cy="122" r="3.5"/>
    <circle cx="100" cy="190" r="5"/><circle cx="300" cy="190" r="5"/><circle cx="116" cy="196" r="4"/><circle cx="284" cy="196" r="4"/>
  </g>
  <path d="M 86 218 Q 200 238 314 218" fill="none" stroke="#cbd5e1" stroke-width="3"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'fountain');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 437, 'castle', 'castle', 'お城', 'oshiro', '城堡', 'city', '#f8fafc', '#e2e8f0', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <path d="M 74 234 Q 200 220 326 234 L 326 246 L 74 246 Z" fill="#22c55e" stroke="#15803d" stroke-width="3"/>
  <rect x="140" y="110" width="120" height="120" fill="#e2e8f0" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M 140 136 L 136 136 L 136 126 L 148 126 L 148 136 L 160 136 L 160 126 L 172 126 L 172 136 L 184 136 L 184 126 L 196 126 L 196 136 L 208 136 L 208 126 L 220 126 L 220 136 L 232 136 L 232 126 L 244 126 L 244 136 L 256 136 L 256 126 L 264 126 L 264 110 L 140 110 Z" fill="#cbd5e1" stroke="#1e293b" stroke-width="3"/>
  <rect x="96" y="130" width="46" height="100" fill="#cbd5e1" stroke="#1e293b" stroke-width="3.5"/>
  <rect x="258" y="130" width="46" height="100" fill="#cbd5e1" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M 86 130 L 119 74 L 152 130 Z" fill="#6366f1" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M 248 130 L 281 74 L 314 130 Z" fill="#6366f1" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M 138 110 L 200 44 L 262 110 Z" fill="#8b5cf6" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M 138 110 L 200 44 L 200 110 Z" fill="#a78bfa" opacity=".55"/>
  <line x1="200" y1="44" x2="200" y2="28" stroke="#1e293b" stroke-width="3"/>
  <path d="M 200 29 L 224 34 L 200 41 Z" fill="#ef4444" stroke="#1e293b" stroke-width="2"/>
  <path d="M 158 156 L 184 156 M 216 156 L 242 156 M 158 174 L 176 174 M 224 174 L 242 174 M 106 164 L 132 164 M 268 164 L 294 164" stroke="#94a3b8" stroke-width="2.5"/>
  <path d="M 186 96 L 186 84 Q 200 72 214 84 L 214 96 Z" fill="#bae6fd" stroke="#1e293b" stroke-width="2.5"/>
  <path d="M 111 158 L 111 146 Q 119 138 127 146 L 127 158 Z" fill="#bae6fd" stroke="#1e293b" stroke-width="2.5"/>
  <path d="M 273 158 L 273 146 Q 281 138 289 146 L 289 158 Z" fill="#bae6fd" stroke="#1e293b" stroke-width="2.5"/>
  <path d="M 180 230 L 180 194 Q 200 176 220 194 L 220 230 Z" fill="#78350f" stroke="#1e293b" stroke-width="3"/>
  <path d="M 193 186 L 193 230 M 207 186 L 207 230" stroke="#451a03" stroke-width="2.5"/>
  <circle cx="187" cy="208" r="2.5" fill="#fbbf24"/><circle cx="213" cy="208" r="2.5" fill="#fbbf24"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'castle');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 438, 'museum', 'museum', '博物館', 'hakubutsukan', '博物馆', 'city', '#f8fafc', '#e2e8f0', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <rect x="108" y="118" width="184" height="92" fill="#64748b" stroke="#1e293b" stroke-width="3"/>
  <rect x="180" y="150" width="40" height="60" fill="#1e293b" stroke="#0f172a" stroke-width="2.5"/>
  <rect x="110" y="206" width="180" height="10" fill="#cbd5e1" stroke="#1e293b" stroke-width="2.5"/>
  <rect x="100" y="216" width="200" height="11" fill="#e2e8f0" stroke="#1e293b" stroke-width="2.5"/>
  <rect x="90" y="227" width="220" height="12" fill="#cbd5e1" stroke="#1e293b" stroke-width="2.5"/>
  <g fill="#f8fafc" stroke="#1e293b" stroke-width="2.5">
    <rect x="112" y="126" width="14" height="80"/>
    <rect x="146" y="126" width="14" height="80"/>
    <rect x="180" y="126" width="14" height="80" opacity=".95"/>
    <rect x="206" y="126" width="14" height="80" opacity=".95"/>
    <rect x="240" y="126" width="14" height="80"/>
    <rect x="274" y="126" width="14" height="80"/>
  </g>
  <g fill="#e2e8f0" stroke="#1e293b" stroke-width="2">
    <rect x="108" y="120" width="22" height="7"/><rect x="108" y="205" width="22" height="7"/>
    <rect x="142" y="120" width="22" height="7"/><rect x="142" y="205" width="22" height="7"/>
    <rect x="176" y="120" width="22" height="7"/><rect x="176" y="205" width="22" height="7"/>
    <rect x="202" y="120" width="22" height="7"/><rect x="202" y="205" width="22" height="7"/>
    <rect x="236" y="120" width="22" height="7"/><rect x="236" y="205" width="22" height="7"/>
    <rect x="270" y="120" width="22" height="7"/><rect x="270" y="205" width="22" height="7"/>
  </g>
  <rect x="94" y="104" width="212" height="17" rx="2" fill="#f1f5f9" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M 90 104 L 200 46 L 310 104 Z" fill="#f8fafc" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M 120 98 L 200 58 L 280 98 Z" fill="#e2e8f0" stroke="#94a3b8" stroke-width="2"/>
  <circle cx="200" cy="86" r="10" fill="#fbbf24" stroke="#78350f" stroke-width="2.5"/>
  <path d="M 200 80 L 200 86 L 205 89" fill="none" stroke="#78350f" stroke-width="2"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'museum');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 439, 'church', 'church', '教会', 'kyoukai', '教堂', 'city', '#f8fafc', '#e2e8f0', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <rect x="92" y="142" width="82" height="90" fill="#fef3c7" stroke="#1e293b" stroke-width="3.5"/>
  <rect x="226" y="142" width="82" height="90" fill="#fef3c7" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M 84 142 L 133 106 L 182 142 Z" fill="#ef4444" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M 218 142 L 267 106 L 316 142 Z" fill="#ef4444" stroke="#1e293b" stroke-width="3.5"/>
  <rect x="168" y="90" width="64" height="142" fill="#fffbeb" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M 160 90 L 200 36 L 240 90 Z" fill="#dc2626" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M 196 38 L 196 32 L 189 32 L 189 26 L 196 26 L 196 20 L 204 20 L 204 26 L 211 26 L 211 32 L 204 32 L 204 38 Z" fill="#fbbf24" stroke="#78350f" stroke-width="2.5" transform="translate(0,2)"/>
  <path d="M 184 124 L 184 106 Q 200 92 216 106 L 216 124 Z" fill="#1e293b" stroke="#1e293b" stroke-width="2.5"/>
  <path d="M 192 108 Q 200 102 208 108 L 206 118 L 194 118 Z" fill="#fbbf24" stroke="#78350f" stroke-width="2"/>
  <circle cx="200" cy="150" r="13" fill="#818cf8" stroke="#1e293b" stroke-width="2.5"/>
  <path d="M 200 137 L 200 163 M 187 150 L 213 150" stroke="#fef3c7" stroke-width="2"/>
  <path d="M 182 232 L 182 200 Q 200 184 218 200 L 218 232 Z" fill="#78350f" stroke="#1e293b" stroke-width="3"/>
  <line x1="200" y1="192" x2="200" y2="232" stroke="#451a03" stroke-width="2.5"/>
  <circle cx="194" cy="216" r="2.2" fill="#fbbf24"/><circle cx="206" cy="216" r="2.2" fill="#fbbf24"/>
  <path d="M 121 192 L 121 172 Q 133 158 145 172 L 145 192 Z" fill="#38bdf8" stroke="#1e293b" stroke-width="2.5"/>
  <path d="M 255 192 L 255 172 Q 267 158 279 172 L 279 192 Z" fill="#a855f7" stroke="#1e293b" stroke-width="2.5"/>
  <path d="M 133 160 L 133 192 M 121 176 L 145 176 M 267 160 L 267 192 M 255 176 L 279 176" stroke="#fef3c7" stroke-width="2"/>
  <path d="M 80 232 L 320 232" stroke="#94a3b8" stroke-width="4"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'church');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 440, 'postoffice', 'postoffice', '郵便局', 'yuubinkyoku', '邮局', 'city', '#f8fafc', '#e2e8f0', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <rect x="78" y="106" width="206" height="126" rx="4" fill="#fffbeb" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M 68 106 L 96 72 L 266 72 L 294 106 Z" fill="#ef4444" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M 80 100 L 282 100" stroke="#b91c1c" stroke-width="4"/>
  <rect x="140" y="112" width="82" height="38" rx="5" fill="#ffffff" stroke="#1e293b" stroke-width="3"/>
  <rect x="154" y="120" width="54" height="22" rx="2" fill="#ef4444" stroke="#991b1b" stroke-width="2"/>
  <path d="M 155 121 L 181 134 L 207 121" fill="none" stroke="#ffffff" stroke-width="2.5"/>
  <rect x="106" y="162" width="44" height="70" fill="#3b82f6" stroke="#1e293b" stroke-width="3"/>
  <rect x="113" y="170" width="30" height="28" fill="#bae6fd" stroke="#1e293b" stroke-width="2"/>
  <circle cx="142" cy="206" r="2.8" fill="#fbbf24" stroke="#1e293b" stroke-width="1.5"/>
  <path d="M 166 156 L 260 156 L 254 168 L 172 168 Z" fill="#ef4444" stroke="#1e293b" stroke-width="2.5"/>
  <path d="M 182 156 L 180 168 M 198 156 L 197 168 M 214 156 L 214 168 M 230 156 L 231 168 M 246 156 L 248 168" stroke="#ffffff" stroke-width="4"/>
  <rect x="170" y="168" width="86" height="42" fill="#bae6fd" stroke="#1e293b" stroke-width="3"/>
  <path d="M 182 174 L 202 204 M 202 174 L 222 204" stroke="#ffffff" stroke-width="3"/>
  <path d="M 272 234 L 272 158 L 320 158 L 320 234 Z" fill="#dc2626" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M 268 158 Q 296 130 324 158 Z" fill="#ef4444" stroke="#1e293b" stroke-width="3.5"/>
  <rect x="282" y="164" width="28" height="7" rx="2" fill="#1e293b"/>
  <polygon points="288,162 304,162 306,154 286,154" fill="#ffffff" stroke="#64748b" stroke-width="1.5"/>
  <rect x="284" y="182" width="24" height="16" rx="2" fill="#f8fafc" stroke="#1e293b" stroke-width="2"/>
  <path d="M 296 190 L 296 232" stroke="#991b1b" stroke-width="3"/>
  <rect x="266" y="232" width="60" height="9" rx="2" fill="#1e293b"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'postoffice');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 441, 'sit', 'sit', '座る', 'suwaru', '坐下', 'action', '#ecfeff', '#cffafe', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <rect x="120" y="88" width="14" height="88" rx="4" fill="#d97706" stroke="#1e293b" stroke-width="3"/>
  <rect x="120" y="98" width="44" height="9" rx="3" fill="#f59e0b" stroke="#1e293b" stroke-width="2.5"/>
  <rect x="120" y="118" width="44" height="9" rx="3" fill="#f59e0b" stroke="#1e293b" stroke-width="2.5"/>
  <rect x="120" y="166" width="102" height="13" rx="4" fill="#d97706" stroke="#1e293b" stroke-width="3"/>
  <line x1="130" y1="178" x2="126" y2="242" stroke="#78350f" stroke-width="8"/>
  <line x1="212" y1="178" x2="218" y2="242" stroke="#78350f" stroke-width="8"/>
  <path d="M 172 160 L 236 164 L 238 232" fill="none" stroke="#1e293b" stroke-width="14" stroke-linecap="round" stroke-linejoin="round"/><path d="M 172 160 L 236 164 L 238 232" fill="none" stroke="#334155" stroke-width="9" stroke-linecap="round" stroke-linejoin="round"/>
  <ellipse cx="246" cy="238" rx="14" ry="6.5" fill="#ef4444" stroke="#1e293b" stroke-width="2.5"/>
  <path d="M 156 110 Q 178 102 198 110 L 194 168 L 162 168 Z" fill="#3b82f6" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M 190 118 L 212 146 L 234 158" fill="none" stroke="#1e293b" stroke-width="13" stroke-linecap="round" stroke-linejoin="round"/><path d="M 190 118 L 212 146 L 234 158" fill="none" stroke="#fcd34d" stroke-width="8" stroke-linecap="round" stroke-linejoin="round"/>
  <path d="M 164 120 L 184 148 L 214 160" fill="none" stroke="#1e293b" stroke-width="13" stroke-linecap="round" stroke-linejoin="round"/><path d="M 164 120 L 184 148 L 214 160" fill="none" stroke="#fcd34d" stroke-width="8" stroke-linecap="round" stroke-linejoin="round"/>
  <circle cx="236" cy="159" r="6.5" fill="#fcd34d" stroke="#1e293b" stroke-width="2.5"/>
  <circle cx="216" cy="161" r="6.5" fill="#fcd34d" stroke="#1e293b" stroke-width="2.5"/>
  <circle cx="176" cy="82" r="24" fill="#fcd34d" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M 152 81 A 24 24 0 0 1 200 81 L 200 78 Q 186.8 81 176 74 Q 164.0 80 152 81 Z" fill="#78350f" stroke="#1e293b" stroke-width="2.5" stroke-linejoin="round"/>
  <circle cx="185" cy="85" r="2.7" fill="#1e293b"/>
  <path d="M 184 94 Q 190 98 195 93" fill="none" stroke="#1e293b" stroke-width="2.5"/>
  <circle cx="170" cy="92" r="3.8" fill="#f472b6" opacity=".65"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'sit');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 442, 'stand', 'stand', '立つ', 'tatsu', '站立', 'action', '#ecfeff', '#cffafe', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <path d="M 188 158 L 186 196 L 184 234" fill="none" stroke="#1e293b" stroke-width="14" stroke-linecap="round" stroke-linejoin="round"/><path d="M 188 158 L 186 196 L 184 234" fill="none" stroke="#334155" stroke-width="9" stroke-linecap="round" stroke-linejoin="round"/>
  <path d="M 212 158 L 214 196 L 216 234" fill="none" stroke="#1e293b" stroke-width="14" stroke-linecap="round" stroke-linejoin="round"/><path d="M 212 158 L 214 196 L 216 234" fill="none" stroke="#334155" stroke-width="9" stroke-linecap="round" stroke-linejoin="round"/>
  <ellipse cx="180" cy="240" rx="13" ry="6" fill="#1e293b"/>
  <ellipse cx="220" cy="240" rx="13" ry="6" fill="#1e293b"/>
  <path d="M 170 104 Q 200 96 230 104 L 232 160 L 168 160 Z" fill="#22c55e" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M 190 102 Q 200 110 210 102" fill="none" stroke="#1e293b" stroke-width="2.5"/>
  <path d="M 170 150 L 230 150" stroke="#15803d" stroke-width="3"/>
  <path d="M 174 114 L 162 142 L 158 170" fill="none" stroke="#1e293b" stroke-width="13" stroke-linecap="round" stroke-linejoin="round"/><path d="M 174 114 L 162 142 L 158 170" fill="none" stroke="#fcd34d" stroke-width="8" stroke-linecap="round" stroke-linejoin="round"/>
  <path d="M 226 114 L 238 142 L 242 170" fill="none" stroke="#1e293b" stroke-width="13" stroke-linecap="round" stroke-linejoin="round"/><path d="M 226 114 L 238 142 L 242 170" fill="none" stroke="#fcd34d" stroke-width="8" stroke-linecap="round" stroke-linejoin="round"/>
  <circle cx="158" cy="172" r="6.5" fill="#fcd34d" stroke="#1e293b" stroke-width="2.5"/>
  <circle cx="242" cy="172" r="6.5" fill="#fcd34d" stroke="#1e293b" stroke-width="2.5"/>
  <circle cx="200" cy="74" r="24" fill="#fcd34d" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M 176 73 A 24 24 0 0 1 224 73 L 224 70 Q 210.8 73 200 66 Q 188.0 72 176 73 Z" fill="#78350f" stroke="#1e293b" stroke-width="2.5" stroke-linejoin="round"/>
  <circle cx="191" cy="77" r="2.7" fill="#1e293b"/><circle cx="209" cy="77" r="2.7" fill="#1e293b"/>
  <path d="M 193 87 Q 200 93 207 87" fill="none" stroke="#1e293b" stroke-width="2.5"/>
  <circle cx="184" cy="83" r="3.8" fill="#f472b6" opacity=".65"/><circle cx="216" cy="83" r="3.8" fill="#f472b6" opacity=".65"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'stand');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 443, 'swim', 'swim', '泳ぐ', 'oyogu', '游泳', 'action', '#ecfeff', '#cffafe', '
<g stroke-linecap="round" stroke-linejoin="round">
  <path d="M 45 178 Q 80 166 115 178 T 185 178 T 255 178 T 355 178 L 355 244 L 45 244 Z" fill="#38bdf8" stroke="#0284c7" stroke-width="3"/>
  <path d="M 154 168 L 122 180 L 96 168" fill="none" stroke="#1e293b" stroke-width="13" stroke-linecap="round" stroke-linejoin="round"/><path d="M 154 168 L 122 180 L 96 168" fill="none" stroke="#fcd34d" stroke-width="8" stroke-linecap="round" stroke-linejoin="round"/>
  <path d="M 156 176 L 126 196 L 98 202" fill="none" stroke="#1e293b" stroke-width="13" stroke-linecap="round" stroke-linejoin="round"/><path d="M 156 176 L 126 196 L 98 202" fill="none" stroke="#fcd34d" stroke-width="8" stroke-linecap="round" stroke-linejoin="round"/>
  <path d="M 148 156 Q 190 144 234 152 L 238 178 Q 190 184 148 178 Z" fill="#2563eb" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M 224 156 L 262 136 L 300 140" fill="none" stroke="#1e293b" stroke-width="13" stroke-linecap="round" stroke-linejoin="round"/><path d="M 224 156 L 262 136 L 300 140" fill="none" stroke="#fcd34d" stroke-width="8" stroke-linecap="round" stroke-linejoin="round"/>
  <path d="M 218 168 L 244 194 L 274 184" fill="none" stroke="#1e293b" stroke-width="13" stroke-linecap="round" stroke-linejoin="round"/><path d="M 218 168 L 244 194 L 274 184" fill="none" stroke="#fcd34d" stroke-width="8" stroke-linecap="round" stroke-linejoin="round"/>
  <circle cx="254" cy="152" r="20" fill="#fcd34d" stroke="#1e293b" stroke-width="3"/>
  <path d="M 234 148 A 20 20 0 0 1 272 142 L 266 134 Q 246 128 236 138 Z" fill="#ef4444" stroke="#1e293b" stroke-width="2.5"/>
  <rect x="256" y="146" width="14" height="9" rx="3" fill="#bae6fd" stroke="#1e293b" stroke-width="2"/>
  <line x1="256" y1="150" x2="238" y2="150" stroke="#1e293b" stroke-width="2.5"/>
  <path d="M 262 162 Q 267 164 270 160" fill="none" stroke="#1e293b" stroke-width="2.5"/>
  <g fill="#ffffff" stroke="#0284c7" stroke-width="2">
    <circle cx="90" cy="160" r="5"/><circle cx="80" cy="172" r="4"/><circle cx="90" cy="208" r="5"/><circle cx="112" cy="156" r="4"/>
    <circle cx="146" cy="182" r="7"/><circle cx="182" cy="184" r="8"/><circle cx="220" cy="182" r="7"/><circle cx="254" cy="184" r="6"/>
  </g>
  <line x1="50" y1="222" x2="350" y2="222" stroke="#1e293b" stroke-width="2.5"/>
  <circle cx="80" cy="222" r="6" fill="#ef4444"/><circle cx="110" cy="222" r="6" fill="#f8fafc"/><circle cx="140" cy="222" r="6" fill="#ef4444"/><circle cx="170" cy="222" r="6" fill="#f8fafc"/><circle cx="200" cy="222" r="6" fill="#ef4444"/><circle cx="230" cy="222" r="6" fill="#f8fafc"/><circle cx="260" cy="222" r="6" fill="#ef4444"/><circle cx="290" cy="222" r="6" fill="#f8fafc"/><circle cx="320" cy="222" r="6" fill="#ef4444"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'swim');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 444, 'fly', 'fly', '飛ぶ', 'tobu', '飞翔', 'action', '#ecfeff', '#cffafe', '
<g stroke-linecap="round" stroke-linejoin="round">
  <path d="M 66 76 C 56 76 52 62 64 58 C 66 46 84 44 92 52 C 102 42 120 48 120 60 C 134 60 138 74 126 80 L 70 82 Z" fill="#ffffff" stroke="#94a3b8" stroke-width="3"/>
  <path d="M 262 216 C 250 216 246 200 260 196 C 264 182 284 180 294 190 C 306 178 326 186 326 198 C 342 200 346 214 332 220 L 268 222 Z" fill="#ffffff" stroke="#94a3b8" stroke-width="3"/>
  <path d="M 54 132 L 96 132 M 48 152 L 90 152 M 58 172 L 100 172" stroke="#38bdf8" stroke-width="4"/>
  <g transform="rotate(-10 200 150)">
    <path d="M 214 140 L 250 110 L 282 94" fill="none" stroke="#1e293b" stroke-width="13" stroke-linecap="round" stroke-linejoin="round"/><path d="M 214 140 L 250 110 L 282 94" fill="none" stroke="#fcd34d" stroke-width="8" stroke-linecap="round" stroke-linejoin="round"/>
    <path d="M 216 154 L 254 164 L 286 158" fill="none" stroke="#1e293b" stroke-width="13" stroke-linecap="round" stroke-linejoin="round"/><path d="M 216 154 L 254 164 L 286 158" fill="none" stroke="#fcd34d" stroke-width="8" stroke-linecap="round" stroke-linejoin="round"/>
    <circle cx="284" cy="93" r="6.5" fill="#fcd34d" stroke="#1e293b" stroke-width="2.5"/>
    <circle cx="288" cy="158" r="6.5" fill="#fcd34d" stroke="#1e293b" stroke-width="2.5"/>
    <path d="M 172 150 L 136 166 L 106 156" fill="none" stroke="#1e293b" stroke-width="14" stroke-linecap="round" stroke-linejoin="round"/><path d="M 172 150 L 136 166 L 106 156" fill="none" stroke="#334155" stroke-width="9" stroke-linecap="round" stroke-linejoin="round"/>
    <path d="M 174 162 L 142 186 L 112 190" fill="none" stroke="#1e293b" stroke-width="14" stroke-linecap="round" stroke-linejoin="round"/><path d="M 174 162 L 142 186 L 112 190" fill="none" stroke="#334155" stroke-width="9" stroke-linecap="round" stroke-linejoin="round"/>
    <ellipse cx="102" cy="153" rx="12" ry="6" fill="#ef4444" stroke="#1e293b" stroke-width="2.5" transform="rotate(-20 102 153)"/>
    <ellipse cx="108" cy="192" rx="12" ry="6" fill="#ef4444" stroke="#1e293b" stroke-width="2.5"/>
    <path d="M 168 132 Q 196 124 224 132 L 228 164 L 168 170 Z" fill="#f97316" stroke="#1e293b" stroke-width="3.5"/>
    <circle cx="246" cy="130" r="21" fill="#fcd34d" stroke="#1e293b" stroke-width="3"/>
    <path d="M 225 128 A 21 21 0 0 1 267 126 L 258 118 Q 240 110 228 120 Z" fill="#1e293b"/>
    <path d="M 254 131 Q 258 127 262 131" fill="none" stroke="#1e293b" stroke-width="2.5"/>
    <path d="M 254 140 Q 260 145 265 139" fill="none" stroke="#1e293b" stroke-width="2.5"/>
  </g>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'fly');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 445, 'climb', 'climb', '登る', 'noboru', '攀爬', 'action', '#ecfeff', '#cffafe', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <path d="M 128 248 L 190 42 M 188 248 L 250 42" stroke="#1e293b" stroke-width="11"/>
  <path d="M 128 248 L 190 42 M 188 248 L 250 42" stroke="#d97706" stroke-width="6"/>
  <path d="M 138 222 L 198 222 M 147 194 L 207 194 M 156 166 L 216 166 M 165 138 L 225 138 M 174 110 L 234 110 M 183 82 L 243 82 M 190 56 L 250 56" stroke="#1e293b" stroke-width="8"/>
  <path d="M 138 222 L 198 222 M 147 194 L 207 194 M 156 166 L 216 166 M 165 138 L 225 138 M 174 110 L 234 110 M 183 82 L 243 82 M 190 56 L 250 56" stroke="#f59e0b" stroke-width="4"/>
  <path d="M 228 122 L 248 102 L 236 84" fill="none" stroke="#1e293b" stroke-width="13" stroke-linecap="round" stroke-linejoin="round"/><path d="M 228 122 L 248 102 L 236 84" fill="none" stroke="#fcd34d" stroke-width="8" stroke-linecap="round" stroke-linejoin="round"/>
  <path d="M 198 124 L 180 138 L 184 112" fill="none" stroke="#1e293b" stroke-width="13" stroke-linecap="round" stroke-linejoin="round"/><path d="M 198 124 L 180 138 L 184 112" fill="none" stroke="#fcd34d" stroke-width="8" stroke-linecap="round" stroke-linejoin="round"/>
  <path d="M 226 166 L 244 188 L 212 196" fill="none" stroke="#1e293b" stroke-width="14" stroke-linecap="round" stroke-linejoin="round"/><path d="M 226 166 L 244 188 L 212 196" fill="none" stroke="#334155" stroke-width="9" stroke-linecap="round" stroke-linejoin="round"/>
  <path d="M 204 166 L 188 186 L 176 168" fill="none" stroke="#1e293b" stroke-width="14" stroke-linecap="round" stroke-linejoin="round"/><path d="M 204 166 L 188 186 L 176 168" fill="none" stroke="#334155" stroke-width="9" stroke-linecap="round" stroke-linejoin="round"/>
  <ellipse cx="208" cy="198" rx="12" ry="6" fill="#ef4444" stroke="#1e293b" stroke-width="2.5"/>
  <ellipse cx="173" cy="165" rx="11" ry="6" fill="#ef4444" stroke="#1e293b" stroke-width="2.5" transform="rotate(-30 173 165)"/>
  <path d="M 196 116 Q 218 108 238 116 L 234 168 L 198 168 Z" fill="#3b82f6" stroke="#1e293b" stroke-width="3.5"/>
  <circle cx="236" cy="84" r="6.5" fill="#fcd34d" stroke="#1e293b" stroke-width="2.5"/>
  <circle cx="184" cy="111" r="6.5" fill="#fcd34d" stroke="#1e293b" stroke-width="2.5"/>
  <circle cx="220" cy="90" r="21" fill="#fcd34d" stroke="#1e293b" stroke-width="3"/>
  <path d="M 199 89 A 21 21 0 0 1 241 89 L 241 86 Q 229.4 89 220 82 Q 209.5 88 199 89 Z" fill="#1e293b" stroke="#1e293b" stroke-width="2.5" stroke-linejoin="round"/>
  <circle cx="227" cy="87" r="2.6" fill="#1e293b"/>
  <path d="M 226 97 Q 232 101 236 96" fill="none" stroke="#1e293b" stroke-width="2.5"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'climb');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 446, 'throw', 'throw', '投げる', 'nageru', '投掷', 'action', '#ecfeff', '#cffafe', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <path d="M 252 82 Q 268 60 290 60" fill="none" stroke="#94a3b8" stroke-width="3" stroke-dasharray="5,5"/>
  <circle cx="296" cy="64" r="16" fill="#f97316" stroke="#1e293b" stroke-width="3"/>
  <path d="M 280 64 L 312 64 M 296 48 L 296 80 M 284 54 Q 296 64 284 74 M 308 54 Q 296 64 308 74" fill="none" stroke="#78350f" stroke-width="2"/>
  <path d="M 190 164 L 220 192 L 244 232" fill="none" stroke="#1e293b" stroke-width="14" stroke-linecap="round" stroke-linejoin="round"/><path d="M 190 164 L 220 192 L 244 232" fill="none" stroke="#334155" stroke-width="9" stroke-linecap="round" stroke-linejoin="round"/>
  <path d="M 178 164 L 150 194 L 128 230" fill="none" stroke="#1e293b" stroke-width="14" stroke-linecap="round" stroke-linejoin="round"/><path d="M 178 164 L 150 194 L 128 230" fill="none" stroke="#334155" stroke-width="9" stroke-linecap="round" stroke-linejoin="round"/>
  <ellipse cx="250" cy="238" rx="14" ry="6.5" fill="#1e293b"/>
  <ellipse cx="122" cy="236" rx="14" ry="6.5" fill="#1e293b" transform="rotate(-15 122 236)"/>
  <path d="M 164 112 Q 192 102 220 112 L 206 168 L 168 168 Z" fill="#ef4444" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M 212 118 L 240 98 L 258 88" fill="none" stroke="#1e293b" stroke-width="13" stroke-linecap="round" stroke-linejoin="round"/><path d="M 212 118 L 240 98 L 258 88" fill="none" stroke="#fcd34d" stroke-width="8" stroke-linecap="round" stroke-linejoin="round"/>
  <path d="M 170 120 L 140 136 L 118 122" fill="none" stroke="#1e293b" stroke-width="13" stroke-linecap="round" stroke-linejoin="round"/><path d="M 170 120 L 140 136 L 118 122" fill="none" stroke="#fcd34d" stroke-width="8" stroke-linecap="round" stroke-linejoin="round"/>
  <circle cx="260" cy="87" r="6.5" fill="#fcd34d" stroke="#1e293b" stroke-width="2.5"/>
  <circle cx="116" cy="121" r="6.5" fill="#fcd34d" stroke="#1e293b" stroke-width="2.5"/>
  <circle cx="210" cy="84" r="22" fill="#fcd34d" stroke="#1e293b" stroke-width="3"/>
  <path d="M 188 83 A 22 22 0 0 1 232 83 L 232 80 Q 219.9 83 210 76 Q 199.0 82 188 83 Z" fill="#78350f" stroke="#1e293b" stroke-width="2.5" stroke-linejoin="round"/>
  <circle cx="219" cy="84" r="2.7" fill="#1e293b"/>
  <path d="M 218 93 Q 224 97 229 92" fill="none" stroke="#1e293b" stroke-width="2.5"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'throw');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 447, 'catch', 'catch', '捕る', 'toru', '接住', 'action', '#ecfeff', '#cffafe', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <path d="M 272 50 L 254 72 M 282 60 L 264 80" stroke="#94a3b8" stroke-width="3"/>
  <circle cx="238" cy="88" r="15" fill="#facc15" stroke="#1e293b" stroke-width="3"/>
  <path d="M 226 80 Q 238 88 226 96 M 250 80 Q 238 88 250 96" fill="none" stroke="#ef4444" stroke-width="2.5"/>
  <path d="M 182 166 L 166 198 L 156 232" fill="none" stroke="#1e293b" stroke-width="14" stroke-linecap="round" stroke-linejoin="round"/><path d="M 182 166 L 166 198 L 156 232" fill="none" stroke="#334155" stroke-width="9" stroke-linecap="round" stroke-linejoin="round"/>
  <path d="M 208 166 L 226 198 L 238 232" fill="none" stroke="#1e293b" stroke-width="14" stroke-linecap="round" stroke-linejoin="round"/><path d="M 208 166 L 226 198 L 238 232" fill="none" stroke="#334155" stroke-width="9" stroke-linecap="round" stroke-linejoin="round"/>
  <ellipse cx="150" cy="238" rx="13" ry="6" fill="#1e293b"/>
  <ellipse cx="244" cy="238" rx="13" ry="6" fill="#1e293b"/>
  <path d="M 168 118 Q 196 110 224 118 L 220 170 L 172 170 Z" fill="#14b8a6" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M 174 124 L 196 106 L 220 98" fill="none" stroke="#1e293b" stroke-width="13" stroke-linecap="round" stroke-linejoin="round"/><path d="M 174 124 L 196 106 L 220 98" fill="none" stroke="#fcd34d" stroke-width="8" stroke-linecap="round" stroke-linejoin="round"/>
  <path d="M 218 124 L 240 112 L 254 100" fill="none" stroke="#1e293b" stroke-width="13" stroke-linecap="round" stroke-linejoin="round"/><path d="M 218 124 L 240 112 L 254 100" fill="none" stroke="#fcd34d" stroke-width="8" stroke-linecap="round" stroke-linejoin="round"/>
  <circle cx="221" cy="97" r="7" fill="#fcd34d" stroke="#1e293b" stroke-width="2.5"/>
  <circle cx="255" cy="99" r="7" fill="#fcd34d" stroke="#1e293b" stroke-width="2.5"/>
  <circle cx="196" cy="90" r="22" fill="#fcd34d" stroke="#1e293b" stroke-width="3"/>
  <path d="M 174 89 A 22 22 0 0 1 218 89 L 218 86 Q 205.9 89 196 82 Q 185.0 88 174 89 Z" fill="#78350f" stroke="#1e293b" stroke-width="2.5" stroke-linejoin="round"/>
  <circle cx="204" cy="86" r="2.7" fill="#1e293b"/>
  <ellipse cx="207" cy="97" rx="4.5" ry="5.5" fill="#7f1d1d" stroke="#1e293b" stroke-width="2"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'catch');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 448, 'laugh', 'laugh', '笑う', 'warau', '大笑', 'action', '#ecfeff', '#cffafe', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <path d="M 138 62 L 130 52 M 262 62 L 270 52 M 126 92 L 114 88 M 274 92 L 286 88" stroke="#f59e0b" stroke-width="4"/>
  <path d="M 152 172 Q 200 158 248 172 L 254 238 L 146 238 Z" fill="#f97316" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M 158 182 L 132 168 L 128 144" fill="none" stroke="#1e293b" stroke-width="13" stroke-linecap="round" stroke-linejoin="round"/><path d="M 158 182 L 132 168 L 128 144" fill="none" stroke="#fcd34d" stroke-width="8" stroke-linecap="round" stroke-linejoin="round"/>
  <path d="M 242 182 L 268 168 L 272 144" fill="none" stroke="#1e293b" stroke-width="13" stroke-linecap="round" stroke-linejoin="round"/><path d="M 242 182 L 268 168 L 272 144" fill="none" stroke="#fcd34d" stroke-width="8" stroke-linecap="round" stroke-linejoin="round"/>
  <circle cx="128" cy="140" r="8" fill="#fcd34d" stroke="#1e293b" stroke-width="2.5"/>
  <circle cx="272" cy="140" r="8" fill="#fcd34d" stroke="#1e293b" stroke-width="2.5"/>
  <circle cx="200" cy="116" r="50" fill="#fcd34d" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M 150 112 A 50 50 0 0 1 250 112 L 246 100 Q 224 106 200 90 Q 176 104 154 100 Z" fill="#78350f" stroke="#1e293b" stroke-width="3"/>
  <path d="M 170 110 Q 180 98 190 110 M 210 110 Q 220 98 230 110" fill="none" stroke="#1e293b" stroke-width="4"/>
  <path d="M 162 104 L 154 98 M 160 112 L 150 110 M 238 104 L 246 98 M 240 112 L 250 110" stroke="#b45309" stroke-width="2.5"/>
  <ellipse cx="162" cy="126" rx="9" ry="6" fill="#f472b6" opacity=".7"/>
  <ellipse cx="238" cy="126" rx="9" ry="6" fill="#f472b6" opacity=".7"/>
  <path d="M 172 128 Q 200 136 228 128 Q 226 160 200 162 Q 174 160 172 128 Z" fill="#7f1d1d" stroke="#1e293b" stroke-width="3"/>
  <path d="M 175 130 Q 200 137 225 130 L 222 139 Q 200 145 178 139 Z" fill="#ffffff"/>
  <path d="M 186 154 Q 200 144 214 154 Q 200 162 186 154 Z" fill="#f472b6"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'laugh');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 449, 'cry', 'cry', '泣く', 'naku', '哭泣', 'action', '#ecfeff', '#cffafe', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <path d="M 154 176 Q 200 162 246 176 L 252 238 L 148 238 Z" fill="#3b82f6" stroke="#1e293b" stroke-width="3.5"/>
  <circle cx="200" cy="120" r="48" fill="#fcd34d" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M 152 114 A 48 48 0 0 1 248 114 L 244 104 Q 222 108 200 94 Q 178 106 156 104 Z" fill="#1e293b" stroke="#1e293b" stroke-width="3"/>
  <path d="M 168 102 L 188 108 M 232 102 L 212 108" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M 170 118 Q 178 124 186 118 M 214 118 Q 222 124 230 118" fill="none" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M 176 122 C 172 136 170 148 172 160 L 182 160 C 184 146 184 134 182 122 Z" fill="#38bdf8" stroke="#0284c7" stroke-width="2"/>
  <path d="M 218 122 C 216 134 216 146 218 160 L 228 160 C 230 148 228 136 224 122 Z" fill="#38bdf8" stroke="#0284c7" stroke-width="2"/>
  <ellipse cx="200" cy="146" rx="11" ry="13" fill="#7f1d1d" stroke="#1e293b" stroke-width="2.5"/>
  <ellipse cx="200" cy="152" rx="6" ry="4" fill="#f472b6"/>
  <path d="M 158 184 L 144 164 L 166 142" fill="none" stroke="#1e293b" stroke-width="13" stroke-linecap="round" stroke-linejoin="round"/><path d="M 158 184 L 144 164 L 166 142" fill="none" stroke="#fcd34d" stroke-width="8" stroke-linecap="round" stroke-linejoin="round"/>
  <path d="M 242 184 L 256 164 L 234 142" fill="none" stroke="#1e293b" stroke-width="13" stroke-linecap="round" stroke-linejoin="round"/><path d="M 242 184 L 256 164 L 234 142" fill="none" stroke="#fcd34d" stroke-width="8" stroke-linecap="round" stroke-linejoin="round"/>
  <circle cx="168" cy="140" r="9" fill="#fcd34d" stroke="#1e293b" stroke-width="2.5"/>
  <circle cx="232" cy="140" r="9" fill="#fcd34d" stroke="#1e293b" stroke-width="2.5"/>
  <path d="M 136 108 C 141 116 142 121 136 124 C 130 121 131 116 136 108 Z" fill="#38bdf8" stroke="#0284c7" stroke-width="2"/>
  <path d="M 264 108 C 269 116 270 121 264 124 C 258 121 259 116 264 108 Z" fill="#38bdf8" stroke="#0284c7" stroke-width="2"/>
  <path d="M 126 142 C 130 148 131 152 126 155 C 121 152 122 148 126 142 Z" fill="#38bdf8" stroke="#0284c7" stroke-width="2"/>
  <path d="M 274 142 C 278 148 279 152 274 155 C 269 152 270 148 274 142 Z" fill="#38bdf8" stroke="#0284c7" stroke-width="2"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'cry');
INSERT INTO vocab_cards (num, slug, en, ja, romaji, zh, theme, bg1, bg2, svg) SELECT 450, 'think', 'think', '考える', 'kangaeru', '思考', 'action', '#ecfeff', '#cffafe', '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>
<g stroke-linecap="round" stroke-linejoin="round">
  <path d="M 150 188 L 146 238" fill="none" stroke="#1e293b" stroke-width="14" stroke-linecap="round" stroke-linejoin="round"/><path d="M 150 188 L 146 238" fill="none" stroke="#334155" stroke-width="9" stroke-linecap="round" stroke-linejoin="round"/>
  <path d="M 176 188 L 180 238" fill="none" stroke="#1e293b" stroke-width="14" stroke-linecap="round" stroke-linejoin="round"/><path d="M 176 188 L 180 238" fill="none" stroke="#334155" stroke-width="9" stroke-linecap="round" stroke-linejoin="round"/>
  <ellipse cx="140" cy="243" rx="12" ry="6" fill="#1e293b"/>
  <ellipse cx="186" cy="243" rx="12" ry="6" fill="#1e293b"/>
  <path d="M 136 136 Q 164 128 192 136 L 196 192 L 132 192 Z" fill="#a855f7" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M 138 144 L 156 170 L 188 162" fill="none" stroke="#1e293b" stroke-width="13" stroke-linecap="round" stroke-linejoin="round"/><path d="M 138 144 L 156 170 L 188 162" fill="none" stroke="#fcd34d" stroke-width="8" stroke-linecap="round" stroke-linejoin="round"/>
  <path d="M 188 142 L 206 170 L 190 132" fill="none" stroke="#1e293b" stroke-width="13" stroke-linecap="round" stroke-linejoin="round"/><path d="M 188 142 L 206 170 L 190 132" fill="none" stroke="#fcd34d" stroke-width="8" stroke-linecap="round" stroke-linejoin="round"/>
  <circle cx="164" cy="102" r="28" fill="#fcd34d" stroke="#1e293b" stroke-width="3.5"/>
  <path d="M 136 101 A 28 28 0 0 1 192 101 L 192 98 Q 176.6 101 164 94 Q 150.0 100 136 101 Z" fill="#78350f" stroke="#1e293b" stroke-width="2.5" stroke-linejoin="round"/>
  <circle cx="172" cy="102" r="3" fill="#1e293b"/>
  <path d="M 169 98 L 177 96" stroke="#1e293b" stroke-width="2.5"/>
  <path d="M 172 116 L 182 113" stroke="#1e293b" stroke-width="2.5"/>
  <circle cx="188" cy="126" r="7.5" fill="#fcd34d" stroke="#1e293b" stroke-width="2.5"/>
  <circle cx="204" cy="76" r="5.5" fill="#ffffff" stroke="#64748b" stroke-width="2.5"/>
  <circle cx="220" cy="60" r="8" fill="#ffffff" stroke="#64748b" stroke-width="2.5"/>
  <path d="M 238 96 C 222 96 218 76 232 68 C 230 50 254 42 268 50 C 280 34 308 38 314 54 C 334 52 344 72 332 84 C 338 100 318 110 304 104 C 292 116 266 114 258 104 C 248 106 240 102 238 96 Z" fill="#ffffff" stroke="#1e293b" stroke-width="3"/>
  <path d="M 272 72 C 272 58 298 56 300 71 C 302 82 286 84 286 93" fill="none" stroke="#7c3aed" stroke-width="6"/>
  <circle cx="286" cy="102" r="3.8" fill="#7c3aed"/>
</g>
' WHERE NOT EXISTS (SELECT 1 FROM vocab_cards WHERE slug = 'think');
