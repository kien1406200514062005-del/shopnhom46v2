USE shop_nhom46;

SET FOREIGN_KEY_CHECKS = 0;
TRUNCATE TABLE order_items;
TRUNCATE TABLE orders;
TRUNCATE TABLE cart_items;
TRUNCATE TABLE products;
TRUNCATE TABLE categories;
SET FOREIGN_KEY_CHECKS = 1;

INSERT INTO categories (category_code, category_name) VALUES
  ('pants', 'Quần dài'),
  ('t_shirt', 'Áo thun'),
  ('top', 'Áo kiểu khác'),
  ('jacket', 'Áo khoác'),
  ('shirt', 'Áo sơ mi'),
  ('dress', 'Váy liền/đầm'),
  ('hoodie', 'Áo hoodie'),
  ('shorts', 'Quần short'),
  ('sweater', 'Áo len'),
  ('skirt', 'Chân váy'),
  ('bag', 'Túi'),
  ('cardigan', 'Áo cardigan'),
  ('hat', 'Mũ'),
  ('vest', 'Áo vest/ghi-lê'),
  ('scarf', 'Khăn');

INSERT INTO products (category_id, name, description, price, stock, dominant_color, image_url) VALUES
((SELECT id FROM categories WHERE category_code='pants'), 'Quần jean ống suông', 'Quần jean xanh đậm, form suông', 350000, 37, '#1F3A5F', '/images/pants_01.jpg'),
((SELECT id FROM categories WHERE category_code='pants'), 'Quần kaki be', 'Quần kaki form đứng', 320000, 44, '#C8B89A', '/images/pants_02.jpg'),
((SELECT id FROM categories WHERE category_code='pants'), 'Quần tây đen', 'Quần tây công sở', 380000, 51, '#1A1A1A', '/images/pants_03.jpg'),
((SELECT id FROM categories WHERE category_code='t_shirt'), 'Áo thun trắng basic', 'Cotton 100%', 150000, 58, '#F5F5F5', '/images/t_shirt_01.jpg'),
((SELECT id FROM categories WHERE category_code='t_shirt'), 'Áo thun đen oversize', 'Form rộng, tay lỡ', 180000, 65, '#111111', '/images/t_shirt_02.jpg'),
((SELECT id FROM categories WHERE category_code='t_shirt'), 'Áo thun xám melange', 'Vải co giãn', 160000, 72, '#9E9E9E', '/images/t_shirt_03.jpg'),
((SELECT id FROM categories WHERE category_code='top'), 'Áo kiểu hai dây', 'Áo kiểu nữ hai dây', 190000, 79, '#E8B4B8', '/images/top_01.jpg'),
((SELECT id FROM categories WHERE category_code='top'), 'Áo croptop trắng', 'Áo croptop ôm nhẹ', 170000, 86, '#FAFAFA', '/images/top_02.jpg'),
((SELECT id FROM categories WHERE category_code='top'), 'Áo peplum đen', 'Áo kiểu xòe eo', 220000, 93, '#1C1C1C', '/images/top_03.jpg'),
((SELECT id FROM categories WHERE category_code='jacket'), 'Áo khoác bomber xanh rêu', 'Bomber lót dù', 450000, 100, '#4B5320', '/images/jacket_01.jpg'),
((SELECT id FROM categories WHERE category_code='jacket'), 'Áo khoác jean', 'Jean dày, form regular', 480000, 36, '#4A6FA5', '/images/jacket_02.jpg'),
((SELECT id FROM categories WHERE category_code='jacket'), 'Áo khoác dù đen', 'Chống nước nhẹ', 390000, 43, '#222222', '/images/jacket_03.jpg'),
((SELECT id FROM categories WHERE category_code='shirt'), 'Áo sơ mi xanh nhạt', 'Sơ mi công sở', 280000, 50, '#A9C7E8', '/images/shirt_01.jpg'),
((SELECT id FROM categories WHERE category_code='shirt'), 'Áo sơ mi trắng', 'Sơ mi dài tay', 260000, 57, '#FFFFFF', '/images/shirt_02.jpg'),
((SELECT id FROM categories WHERE category_code='shirt'), 'Áo sơ mi caro đỏ', 'Sơ mi flannel', 300000, 64, '#B03A2E', '/images/shirt_03.jpg'),
((SELECT id FROM categories WHERE category_code='dress'), 'Đầm hoa nhí', 'Đầm xòe họa tiết hoa', 420000, 71, '#F2C6D0', '/images/dress_01.jpg'),
((SELECT id FROM categories WHERE category_code='dress'), 'Đầm đen dự tiệc', 'Đầm ôm dáng dài', 550000, 78, '#141414', '/images/dress_02.jpg'),
((SELECT id FROM categories WHERE category_code='dress'), 'Đầm suông xanh navy', 'Đầm suông công sở', 390000, 85, '#1B2A49', '/images/dress_03.jpg'),
((SELECT id FROM categories WHERE category_code='hoodie'), 'Hoodie xám', 'Nỉ bông, có túi trước', 360000, 92, '#8D8D8D', '/images/hoodie_01.jpg'),
((SELECT id FROM categories WHERE category_code='hoodie'), 'Hoodie đen', 'Form rộng, nón liền', 380000, 99, '#161616', '/images/hoodie_02.jpg'),
((SELECT id FROM categories WHERE category_code='hoodie'), 'Hoodie kem', 'Nỉ bông dày', 370000, 35, '#EADFC8', '/images/hoodie_03.jpg'),
((SELECT id FROM categories WHERE category_code='shorts'), 'Quần short kaki', 'Short kaki dáng suông', 220000, 42, '#BFA98A', '/images/shorts_01.jpg'),
((SELECT id FROM categories WHERE category_code='shorts'), 'Quần short jean', 'Short jean rách nhẹ', 250000, 49, '#5B7DB1', '/images/shorts_02.jpg'),
((SELECT id FROM categories WHERE category_code='shorts'), 'Quần short thể thao đen', 'Vải thun lạnh', 180000, 56, '#1F1F1F', '/images/shorts_03.jpg'),
((SELECT id FROM categories WHERE category_code='sweater'), 'Áo len cổ tròn be', 'Len mềm, chui đầu', 320000, 63, '#D8C7A5', '/images/sweater_01.jpg'),
((SELECT id FROM categories WHERE category_code='sweater'), 'Áo len đỏ đô', 'Len dệt kim', 340000, 70, '#7B1E2B', '/images/sweater_02.jpg'),
((SELECT id FROM categories WHERE category_code='sweater'), 'Áo len xanh navy', 'Len cổ tròn', 330000, 77, '#1F2F55', '/images/sweater_03.jpg'),
((SELECT id FROM categories WHERE category_code='skirt'), 'Chân váy chữ A đen', 'Chân váy chữ A ngắn', 230000, 84, '#181818', '/images/skirt_01.jpg'),
((SELECT id FROM categories WHERE category_code='skirt'), 'Chân váy xếp ly kem', 'Chân váy xếp ly dài', 260000, 91, '#EFE4CF', '/images/skirt_02.jpg'),
((SELECT id FROM categories WHERE category_code='skirt'), 'Chân váy jean', 'Chân váy jean cạp cao', 240000, 98, '#5D7FAE', '/images/skirt_03.jpg'),
((SELECT id FROM categories WHERE category_code='bag'), 'Túi tote vải', 'Túi tote canvas', 150000, 34, '#E8DCC4', '/images/bag_01.jpg'),
((SELECT id FROM categories WHERE category_code='bag'), 'Túi đeo chéo da đen', 'Da PU, nhiều ngăn', 290000, 41, '#1A1A1A', '/images/bag_02.jpg'),
((SELECT id FROM categories WHERE category_code='bag'), 'Balo mini nâu', 'Balo mini thời trang', 310000, 48, '#6B4423', '/images/bag_03.jpg'),
((SELECT id FROM categories WHERE category_code='cardigan'), 'Cardigan len xám', 'Cardigan mở cúc', 350000, 55, '#A0A0A0', '/images/cardigan_01.jpg'),
((SELECT id FROM categories WHERE category_code='cardigan'), 'Cardigan kem', 'Len mỏng, mở trước', 340000, 62, '#EFE3CB', '/images/cardigan_02.jpg'),
((SELECT id FROM categories WHERE category_code='cardigan'), 'Cardigan xanh lá', 'Cardigan len dày', 360000, 69, '#6E8B5E', '/images/cardigan_03.jpg'),
((SELECT id FROM categories WHERE category_code='hat'), 'Mũ lưỡi trai đen', 'Mũ lưỡi trai thêu logo', 120000, 76, '#151515', '/images/hat_01.jpg'),
((SELECT id FROM categories WHERE category_code='hat'), 'Mũ bucket be', 'Mũ bucket vải', 130000, 83, '#D2C2A0', '/images/hat_02.jpg'),
((SELECT id FROM categories WHERE category_code='hat'), 'Mũ len đỏ', 'Mũ len đan', 110000, 90, '#B22A2A', '/images/hat_03.jpg'),
((SELECT id FROM categories WHERE category_code='vest'), 'Áo vest công sở đen', 'Vest có tay, form slim', 650000, 97, '#171717', '/images/vest_01.jpg'),
((SELECT id FROM categories WHERE category_code='vest'), 'Áo vest be', 'Vest có tay, form rộng', 620000, 33, '#CDBB9B', '/images/vest_02.jpg'),
((SELECT id FROM categories WHERE category_code='vest'), 'Ghi-lê xám', 'Ghi-lê không tay', 420000, 40, '#7D7D7D', '/images/vest_03.jpg'),
((SELECT id FROM categories WHERE category_code='scarf'), 'Khăn len caro', 'Khăn len quàng cổ', 140000, 47, '#8B3A3A', '/images/scarf_01.jpg'),
((SELECT id FROM categories WHERE category_code='scarf'), 'Khăn lụa hoa', 'Khăn lụa mềm', 160000, 54, '#D9A5B3', '/images/scarf_02.jpg'),
((SELECT id FROM categories WHERE category_code='scarf'), 'Khăn quàng xám', 'Khăn quàng dày', 150000, 61, '#8C8C8C', '/images/scarf_03.jpg');

SELECT c.category_code, COUNT(p.id) AS so_san_pham FROM categories c LEFT JOIN products p ON p.category_id = c.id GROUP BY c.id, c.category_code ORDER BY c.id;
