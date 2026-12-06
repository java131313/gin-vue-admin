-- Java 在线编辑器菜单（文件存 Sealos code/java/，运行走 Wandbox OpenJDK 代理）
INSERT OR IGNORE INTO menus (id, parent_id, title, name, path, component, icon, type, perm, sort) VALUES (94, 0, 'Java编辑器', 'JavaEditor', '/javaeditor', 'javaeditor/index', 'Coffee', 1, '', 26);
INSERT OR IGNORE INTO role_menus (menu_id, role_id) VALUES (94, 1);
