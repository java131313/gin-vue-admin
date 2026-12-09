-- 学网络 / 学操作系统 模块菜单（与课程系统共用，module='network' / 'os'）
INSERT OR IGNORE INTO menus (id, parent_id, title, name, path, component, icon, type, perm, sort) VALUES (98, 0, '学网络', 'Network', '/network', '', 'Connection', 0, '', 14);
INSERT OR IGNORE INTO role_menus (menu_id, role_id) VALUES (98, 1);
INSERT OR IGNORE INTO menus (id, parent_id, title, name, path, component, icon, type, perm, sort) VALUES (99, 98, '网络学习', 'NetworkStudy', '/network/study', 'network/study/index', 'Reading', 1, '', 1);
INSERT OR IGNORE INTO role_menus (menu_id, role_id) VALUES (99, 1);
INSERT OR IGNORE INTO menus (id, parent_id, title, name, path, component, icon, type, perm, sort) VALUES (100, 98, '内容管理', 'NetworkManage', '/network/manage', 'network/manage/index', 'Document', 1, 'course:list', 2);
INSERT OR IGNORE INTO role_menus (menu_id, role_id) VALUES (100, 1);
INSERT OR IGNORE INTO menus (id, parent_id, title, name, path, component, icon, type, perm, sort) VALUES (101, 0, '学操作系统', 'OS', '/os', '', 'Platform', 0, '', 15);
INSERT OR IGNORE INTO role_menus (menu_id, role_id) VALUES (101, 1);
INSERT OR IGNORE INTO menus (id, parent_id, title, name, path, component, icon, type, perm, sort) VALUES (102, 101, '操作系统学习', 'OSStudy', '/os/study', 'os/study/index', 'Reading', 1, '', 1);
INSERT OR IGNORE INTO role_menus (menu_id, role_id) VALUES (102, 1);
INSERT OR IGNORE INTO menus (id, parent_id, title, name, path, component, icon, type, perm, sort) VALUES (103, 101, '内容管理', 'OSManage', '/os/manage', 'os/manage/index', 'Document', 1, 'course:list', 2);
INSERT OR IGNORE INTO role_menus (menu_id, role_id) VALUES (103, 1);
