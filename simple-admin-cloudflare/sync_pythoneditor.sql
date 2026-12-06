-- Python 在线编辑器菜单（文件存 Sealos code/python/，浏览器内 Pyodide 运行，后端零改动）
INSERT OR IGNORE INTO menus (id, parent_id, title, name, path, component, icon, type, perm, sort) VALUES (93, 0, 'Python编辑器', 'PythonEditor', '/pythoneditor', 'pythoneditor/index', 'Edit', 1, '', 25);
INSERT OR IGNORE INTO role_menus (menu_id, role_id) VALUES (93, 1);
