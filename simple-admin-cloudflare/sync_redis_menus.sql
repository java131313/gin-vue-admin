-- 学Redis 模块菜单（与 Node/Vue/React/Java/Python 共用课程系统，module='redis'）
INSERT OR IGNORE INTO menus (id, parent_id, title, name, path, component, icon, type, perm, sort) VALUES (95, 0, '学Redis', 'Redis', '/redis', '', 'Lightning', 0, '', 13);
INSERT OR IGNORE INTO role_menus (menu_id, role_id) VALUES (95, 1);
INSERT OR IGNORE INTO menus (id, parent_id, title, name, path, component, icon, type, perm, sort) VALUES (96, 95, 'Redis学习', 'RedisStudy', '/redis/study', 'redis/study/index', 'Reading', 1, '', 1);
INSERT OR IGNORE INTO role_menus (menu_id, role_id) VALUES (96, 1);
INSERT OR IGNORE INTO menus (id, parent_id, title, name, path, component, icon, type, perm, sort) VALUES (97, 95, '内容管理', 'RedisManage', '/redis/manage', 'redis/manage/index', 'Document', 1, 'course:list', 2);
INSERT OR IGNORE INTO role_menus (menu_id, role_id) VALUES (97, 1);
