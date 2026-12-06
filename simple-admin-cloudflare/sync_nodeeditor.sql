-- Node 在线编辑器菜单（文件存 Sealos code/node/，运行走 Wandbox 代理）
INSERT OR IGNORE INTO menus (id, parent_id, title, name, path, component, icon, type, perm, sort) VALUES (92, 0, 'Node编辑器', 'NodeEditor', '/nodeeditor', 'nodeeditor/index', 'Monitor', 1, '', 24);
INSERT OR IGNORE INTO role_menus (menu_id, role_id) VALUES (92, 1);
