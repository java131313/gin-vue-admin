-- Go/Rust 在线编辑器菜单（文件存 Sealos，运行走 Playground 代理，后端零改动）
INSERT OR IGNORE INTO menus (id, parent_id, title, name, path, component, icon, type, perm, sort) VALUES (90, 0, 'Go编辑器', 'GoEditor', '/goeditor', 'goeditor/index', 'EditPen', 1, '', 22);
INSERT OR IGNORE INTO role_menus (menu_id, role_id) VALUES (90, 1);
INSERT OR IGNORE INTO menus (id, parent_id, title, name, path, component, icon, type, perm, sort) VALUES (91, 0, 'Rust编辑器', 'RustEditor', '/rusteditor', 'rusteditor/index', 'Cpu', 1, '', 23);
INSERT OR IGNORE INTO role_menus (menu_id, role_id) VALUES (91, 1);
