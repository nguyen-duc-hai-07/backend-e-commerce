const fs = require('fs');
const path = require('path');

const categories = [
  { name: 'Quần Áo', slug: 'quan-ao' },
  { name: 'Thời Trang', slug: 'thoi-trang' },
  { name: 'Thiết Bị Điện Tử', slug: 'thiet-bi-dien-tu' },
  { name: 'Thể Thao', slug: 'the-thao' },
  { name: 'Điện Thoại & Phụ Kiện', slug: 'dien-thoai-phu-kien' },
  { name: 'Máy Tính & Laptop', slug: 'may-tinh-laptop' },
  { name: 'Gia Dụng & Đời Sống', slug: 'gia-dung-doi-song' },
  { name: 'Mỹ Phẩm & Sắc Đẹp', slug: 'my-pham-sac-dep' },
  { name: 'Giày Dép & Phụ Kiện', slug: 'giay-dep-phu-kien' },
  { name: 'Đồng Hồ & Trang Sức', slug: 'dong-ho-trang-suc' },
  { name: 'Sách & Văn Phòng Phẩm', slug: 'sach-van-phong-pham' },
  { name: 'Mẹ & Bé', slug: 'me-va-be' },
  { name: 'Bách Hóa Online', slug: 'bach-hoa-online' }
];

const products = [
  // ---------------- CATEGORY: quan-ao ----------------
  {
    category_slug: 'quan-ao',
    name: 'Áo Thun Nam Cotton 100% (Xả Kho Sale 50%)',
    description: 'Áo thun nam cổ tròn chất liệu cotton 100% thấm hút mồ hôi vượt trội, co giãn 4 chiều thoải mái suốt ngày dài.',
    thumbnail_url: 'https://images.unsplash.com/photo-1521572267360-ee0c2909d518?w=600&auto=format&fit=crop',
    rating: 4.8,
    reviews: 85,
    sold: 320,
    images: [
      'https://images.unsplash.com/photo-1521572267360-ee0c2909d518?w=600&auto=format&fit=crop',
      'https://images.unsplash.com/photo-1503342217505-b0a15ec3261c?w=600&auto=format&fit=crop'
    ],
    variants: [
      { sku: 'ATN-COTTON-TRANG-M', attributes: { 'Màu sắc': 'Trắng', 'Kích cỡ': 'M' }, price: 129000, quantity: 50, weight: 200, image: 'https://images.unsplash.com/photo-1521572267360-ee0c2909d518?w=600&auto=format&fit=crop' },
      { sku: 'ATN-COTTON-TRANG-L', attributes: { 'Màu sắc': 'Trắng', 'Kích cỡ': 'L' }, price: 129000, quantity: 45, weight: 200, image: 'https://images.unsplash.com/photo-1521572267360-ee0c2909d518?w=600&auto=format&fit=crop' },
      { sku: 'ATN-COTTON-DEN-M', attributes: { 'Màu sắc': 'Đen', 'Kích cỡ': 'M' }, price: 135000, quantity: 60, weight: 200, image: 'https://images.unsplash.com/photo-1503342217505-b0a15ec3261c?w=600&auto=format&fit=crop' }
    ]
  },
  {
    category_slug: 'quan-ao',
    name: 'Quần Jean Nam Ống Rộng Phong Cách Hàn Quốc',
    description: 'Quần jean nam dáng suông ống rộng trẻ trung, chất denim cotton dày dặn nhưng mềm mại, dễ phối áo thun và sơ mi.',
    thumbnail_url: 'https://images.unsplash.com/photo-1542272604-780c96856592?w=600&auto=format&fit=crop',
    rating: 4.7,
    reviews: 64,
    sold: 210,
    images: [
      'https://images.unsplash.com/photo-1542272604-780c96856592?w=600&auto=format&fit=crop',
      'https://images.unsplash.com/photo-1541099649105-f69ad21f3246?w=600&auto=format&fit=crop'
    ],
    variants: [
      { sku: 'JEAN-NAM-XANH-29', attributes: { 'Màu sắc': 'Xanh Indigo', 'Kích cỡ': '29' }, price: 325000, quantity: 35, weight: 520, image: 'https://images.unsplash.com/photo-1542272604-780c96856592?w=600&auto=format&fit=crop' },
      { sku: 'JEAN-NAM-XANH-30', attributes: { 'Màu sắc': 'Xanh Indigo', 'Kích cỡ': '30' }, price: 325000, quantity: 40, weight: 540, image: 'https://images.unsplash.com/photo-1542272604-780c96856592?w=600&auto=format&fit=crop' },
      { sku: 'JEAN-NAM-DEN-31', attributes: { 'Màu sắc': 'Đen Wash', 'Kích cỡ': '31' }, price: 345000, quantity: 30, weight: 550, image: 'https://images.unsplash.com/photo-1541099649105-f69ad21f3246?w=600&auto=format&fit=crop' }
    ]
  },
  {
    category_slug: 'quan-ao',
    name: 'Áo Khoác Bomber Unisex Chống Nước Form Rộng',
    description: 'Áo khoác bomber 2 lớp trượt nước nhẹ, cản gió hiệu quả, thiết kế unisex phù hợp cho cả nam và nữ.',
    thumbnail_url: 'https://images.unsplash.com/photo-1551028719-00167b16eac5?w=600&auto=format&fit=crop',
    rating: 4.7,
    reviews: 42,
    sold: 110,
    images: [
      'https://images.unsplash.com/photo-1551028719-00167b16eac5?w=600&auto=format&fit=crop',
      'https://images.unsplash.com/photo-1544441893-675973e31985?w=600&auto=format&fit=crop'
    ],
    variants: [
      { sku: 'AK-BOMBER-DEN-L', attributes: { 'Màu sắc': 'Đen', 'Kích cỡ': 'L' }, price: 320000, quantity: 30, weight: 450, image: 'https://images.unsplash.com/photo-1551028719-00167b16eac5?w=600&auto=format&fit=crop' },
      { sku: 'AK-BOMBER-REU-XL', attributes: { 'Màu sắc': 'Xanh Rêu', 'Kích cỡ': 'XL' }, price: 340000, quantity: 25, weight: 450, image: 'https://images.unsplash.com/photo-1544441893-675973e31985?w=600&auto=format&fit=crop' },
      { sku: 'BOMBER-GRN-L', attributes: { 'Màu sắc': 'Xanh Rêu', 'Kích cỡ': 'L' }, price: 340000, quantity: 20, weight: 450, image: 'https://images.unsplash.com/photo-1544441893-675973e31985?w=600&auto=format&fit=crop' }
    ]
  },
  {
    category_slug: 'quan-ao',
    name: 'Áo Polo Nam Cổ Bẻ Vải Pique Co Giãn Cao Cấp',
    description: 'Áo polo nam dệt mắt chim thoáng khí, giữ form cổ áo cứng cáp sau nhiều lần giặt, lịch sự và năng động.',
    thumbnail_url: 'https://images.unsplash.com/photo-1586363104862-3a5e2ab60d99?w=600&auto=format&fit=crop',
    rating: 4.8,
    reviews: 96,
    sold: 410,
    images: [
      'https://images.unsplash.com/photo-1586363104862-3a5e2ab60d99?w=600&auto=format&fit=crop'
    ],
    variants: [
      { sku: 'POLO-BLACK-M', attributes: { 'Màu sắc': 'Đen', 'Size': 'M' }, price: 195000, quantity: 50, weight: 200, image: 'https://images.unsplash.com/photo-1586363104862-3a5e2ab60d99?w=600&auto=format&fit=crop' },
      { sku: 'POLO-WHITE-L', attributes: { 'Màu sắc': 'Trắng', 'Size': 'L' }, price: 195000, quantity: 40, weight: 200, image: 'https://images.unsplash.com/photo-1586363104862-3a5e2ab60d99?w=600&auto=format&fit=crop' },
      { sku: 'POLO-NAVY-XL', attributes: { 'Màu sắc': 'Xanh Navy', 'Size': 'XL' }, price: 215000, quantity: 25, weight: 200, image: 'https://images.unsplash.com/photo-1586363104862-3a5e2ab60d99?w=600&auto=format&fit=crop' }
    ]
  },
  {
    category_slug: 'quan-ao',
    name: 'Áo Sơ Mi Nam Oxford Dài Tay Cao Cấp Chống Nhăn',
    description: 'Chất liệu vải Oxford 100% cotton dệt chéo cao cấp, thoáng mát, thấm hút mồ hôi tốt. Thiết kế form regular fit trẻ trung, phù hợp cả đi làm công sở lẫn đi chơi dạo phố.',
    thumbnail_url: 'https://images.unsplash.com/photo-1596755094514-f87e34085b2c?w=600&auto=format&fit=crop',
    rating: 4.8,
    reviews: 142,
    sold: 580,
    images: [
      'https://images.unsplash.com/photo-1596755094514-f87e34085b2c?w=600&auto=format&fit=crop',
      'https://images.unsplash.com/photo-1602810318383-e386cc2a3ccf?w=600&auto=format&fit=crop',
      'https://images.unsplash.com/photo-1603252109303-2751441dd157?w=600&auto=format&fit=crop'
    ],
    variants: [
      { sku: 'SM-OXFORD-TRANG-M', attributes: { 'Màu sắc': 'Trắng', 'Kích cỡ': 'M' }, price: 289000, quantity: 45, weight: 250, image: 'https://images.unsplash.com/photo-1596755094514-f87e34085b2c?w=600&auto=format&fit=crop' },
      { sku: 'SM-OXFORD-TRANG-L', attributes: { 'Màu sắc': 'Trắng', 'Kích cỡ': 'L' }, price: 289000, quantity: 40, weight: 250, image: 'https://images.unsplash.com/photo-1596755094514-f87e34085b2c?w=600&auto=format&fit=crop' },
      { sku: 'SM-OXFORD-XANH-M', attributes: { 'Màu sắc': 'Xanh Pastel', 'Kích cỡ': 'M' }, price: 299000, quantity: 35, weight: 250, image: 'https://images.unsplash.com/photo-1602810318383-e386cc2a3ccf?w=600&auto=format&fit=crop' },
      { sku: 'SM-OXFORD-XANH-L', attributes: { 'Màu sắc': 'Xanh Pastel', 'Kích cỡ': 'L' }, price: 299000, quantity: 30, weight: 250, image: 'https://images.unsplash.com/photo-1602810318383-e386cc2a3ccf?w=600&auto=format&fit=crop' }
    ]
  },
  {
    category_slug: 'quan-ao',
    name: 'Quần Jogger Nam Nỉ Bông Co Giãn Thể Thao',
    description: 'Quần Jogger thể thao chất liệu nỉ da cá dệt dày dặn, giữ ấm tốt nhưng không bí bách. Bo gấu co giãn năng động, túi hai bên có khóa kéo tiện lợi.',
    thumbnail_url: 'https://images.unsplash.com/photo-1552902865-b72c031ac5ea?w=600&auto=format&fit=crop',
    rating: 4.7,
    reviews: 95,
    sold: 340,
    images: [
      'https://images.unsplash.com/photo-1552902865-b72c031ac5ea?w=600&auto=format&fit=crop',
      'https://images.unsplash.com/photo-1506630448388-4e683c67ddb0?w=600&auto=format&fit=crop'
    ],
    variants: [
      { sku: 'JG-NI-XAM-M', attributes: { 'Màu sắc': 'Xám Khói', 'Kích cỡ': 'M' }, price: 199000, quantity: 60, weight: 350, image: 'https://images.unsplash.com/photo-1552902865-b72c031ac5ea?w=600&auto=format&fit=crop' },
      { sku: 'JG-NI-XAM-L', attributes: { 'Màu sắc': 'Xám Khói', 'Kích cỡ': 'L' }, price: 199000, quantity: 50, weight: 350, image: 'https://images.unsplash.com/photo-1552902865-b72c031ac5ea?w=600&auto=format&fit=crop' },
      { sku: 'JG-NI-DEN-L', attributes: { 'Màu sắc': 'Đen Đậm', 'Kích cỡ': 'L' }, price: 215000, quantity: 70, weight: 350, image: 'https://images.unsplash.com/photo-1506630448388-4e683c67ddb0?w=600&auto=format&fit=crop' }
    ]
  },
  {
    category_slug: 'quan-ao',
    name: 'Áo Len Cổ Lọ Nam Dệt Kim Phong Cách Hàn Quốc',
    description: 'Chất len lông thỏ mềm mượt, không xù lông, giữ ấm vượt trội trong mùa đông lạnh, dễ phối cùng blazer hoặc áo măng tô.',
    thumbnail_url: 'https://images.unsplash.com/photo-1614975058789-41316d0e2e9c?w=600&auto=format&fit=crop',
    rating: 4.9,
    reviews: 68,
    sold: 210,
    images: [
      'https://images.unsplash.com/photo-1614975058789-41316d0e2e9c?w=600&auto=format&fit=crop',
      'https://images.unsplash.com/photo-1620799140408-edc6dcb6d633?w=600&auto=format&fit=crop'
    ],
    variants: [
      { sku: 'AL-COLO-KEM-L', attributes: { 'Màu sắc': 'Kem Be', 'Kích cỡ': 'L' }, price: 275000, quantity: 35, weight: 400, image: 'https://images.unsplash.com/photo-1614975058789-41316d0e2e9c?w=600&auto=format&fit=crop' },
      { sku: 'AL-COLO-DEN-L', attributes: { 'Màu sắc': 'Đen', 'Kích cỡ': 'L' }, price: 275000, quantity: 40, weight: 400, image: 'https://images.unsplash.com/photo-1620799140408-edc6dcb6d633?w=600&auto=format&fit=crop' },
      { sku: 'AL-COLO-XANH-M', attributes: { 'Màu sắc': 'Xanh Rêu', 'Kích cỡ': 'M' }, price: 289000, quantity: 30, weight: 390, image: 'https://images.unsplash.com/photo-1614975058789-41316d0e2e9c?w=600&auto=format&fit=crop' }
    ]
  },

  // ---------------- CATEGORY: thoi-trang ----------------
  {
    category_slug: 'thoi-trang',
    name: 'Áo Sơ Mi Nữ Lụa Satin Dài Tay Công Sở',
    description: 'Áo sơ mi nữ lụa satin rủ nhẹ mềm mượt, ít nhăn, mang lại vẻ thanh lịch nơi công sở.',
    thumbnail_url: 'https://images.unsplash.com/photo-1598554747436-c9293d6a588f?w=600&auto=format&fit=crop',
    rating: 4.9,
    reviews: 64,
    sold: 240,
    images: [
      'https://images.unsplash.com/photo-1598554747436-c9293d6a588f?w=600&auto=format&fit=crop',
      'https://images.unsplash.com/photo-1589810635657-232948472d98?w=600&auto=format&fit=crop'
    ],
    variants: [
      { sku: 'SM-SATIN-BE-S', attributes: { 'Màu sắc': 'Màu Be', 'Kích cỡ': 'S' }, price: 220000, quantity: 40, weight: 250, image: 'https://images.unsplash.com/photo-1598554747436-c9293d6a588f?w=600&auto=format&fit=crop' },
      { sku: 'SM-SATIN-TRANG-M', attributes: { 'Màu sắc': 'Trắng Tinh Khôi', 'Kích cỡ': 'M' }, price: 235000, quantity: 35, weight: 250, image: 'https://images.unsplash.com/photo-1589810635657-232948472d98?w=600&auto=format&fit=crop' },
      { sku: 'SOMILUA-PNK-S', attributes: { 'Màu sắc': 'Hồng Pastel', 'Kích cỡ': 'S' }, price: 220000, quantity: 25, weight: 180, image: 'https://images.unsplash.com/photo-1598554747436-c9293d6a588f?w=600&auto=format&fit=crop' }
    ]
  },
  {
    category_slug: 'thoi-trang',
    name: 'Váy Đầm Maxi Đi Biển Họa Tiết Vintage',
    description: 'Đầm maxi chất voan tơ nhẹ bay bổng, hai lớp lót kín đáo, tôn vòng eo thon gọn cho những chuyến du lịch.',
    thumbnail_url: 'https://images.unsplash.com/photo-1496747611176-843222e1e57c?w=600&auto=format&fit=crop',
    rating: 4.6,
    reviews: 29,
    sold: 85,
    images: [
      'https://images.unsplash.com/photo-1496747611176-843222e1e57c?w=600&auto=format&fit=crop'
    ],
    variants: [
      { sku: 'VD-MAXI-HOA-M', attributes: { 'Họa tiết': 'Hoa Nhí Vàng', 'Kích cỡ': 'Freesize' }, price: 280000, quantity: 20, weight: 300, image: 'https://images.unsplash.com/photo-1496747611176-843222e1e57c?w=600&auto=format&fit=crop' },
      { sku: 'MAXI-FLOWER-M', attributes: { 'Họa tiết': 'Hoa Vintage', 'Kích cỡ': 'M' }, price: 280000, quantity: 45, weight: 250, image: 'https://images.unsplash.com/photo-1496747611176-843222e1e57c?w=600&auto=format&fit=crop' },
      { sku: 'MAXI-YELLOW-M', attributes: { 'Họa tiết': 'Vàng Nắng', 'Kích cỡ': 'M' }, price: 295000, quantity: 20, weight: 250, image: 'https://images.unsplash.com/photo-1496747611176-843222e1e57c?w=600&auto=format&fit=crop' }
    ]
  },
  {
    category_slug: 'thoi-trang',
    name: 'Túi Xách Nữ Đeo Chéo Da PU Cao Cấp',
    description: 'Túi xách nữ da PU mềm mịn chống trầy, khóa kim loại mạ vàng tinh tế, đựng vừa điện thoại, ví và mỹ phẩm cá nhân.',
    thumbnail_url: 'https://images.unsplash.com/photo-1584917865442-de89df76afd3?w=600&auto=format&fit=crop',
    rating: 4.8,
    reviews: 115,
    sold: 450,
    images: [
      'https://images.unsplash.com/photo-1584917865442-de89df76afd3?w=600&auto=format&fit=crop',
      'https://images.unsplash.com/photo-1548036328-c9fa89d128fa?w=600&auto=format&fit=crop'
    ],
    variants: [
      { sku: 'TX-CHEO-PU-DEN', attributes: { 'Màu sắc': 'Đen Huyền Bí' }, price: 195000, quantity: 50, weight: 350, image: 'https://images.unsplash.com/photo-1584917865442-de89df76afd3?w=600&auto=format&fit=crop' },
      { sku: 'TX-CHEO-PU-NAU', attributes: { 'Màu sắc': 'Nâu Bò Vintage' }, price: 195000, quantity: 40, weight: 350, image: 'https://images.unsplash.com/photo-1548036328-c9fa89d128fa?w=600&auto=format&fit=crop' },
      { sku: 'TUI-DA-CREAM', attributes: { 'Màu sắc': 'Kem Be' }, price: 210000, quantity: 25, weight: 350, image: 'https://images.unsplash.com/photo-1584917865442-de89df76afd3?w=600&auto=format&fit=crop' }
    ]
  },
  {
    category_slug: 'thoi-trang',
    name: 'Áo Blazer Nữ 2 Lớp Form Rộng Chuẩn Hàn Quốc',
    description: 'Áo vest blazer nữ thiết kế thanh lịch 2 lớp lót lụa mềm mại, đứng form tôn dáng, thích hợp đi làm và dạo phố.',
    thumbnail_url: 'https://images.unsplash.com/photo-1591047139829-d91aecb6caea?w=600&auto=format&fit=crop',
    rating: 4.9,
    reviews: 215,
    sold: 890,
    images: [
      'https://images.unsplash.com/photo-1591047139829-d91aecb6caea?w=600&auto=format&fit=crop',
      'https://images.unsplash.com/photo-1539109136881-3be0616acf4b?w=600&auto=format&fit=crop'
    ],
    variants: [
      { sku: 'BLAZER-BE-S', attributes: { 'Màu sắc': 'Be Nude', 'Kích cỡ': 'S' }, price: 389000, quantity: 30, weight: 500, image: 'https://images.unsplash.com/photo-1591047139829-d91aecb6caea?w=600&auto=format&fit=crop' },
      { sku: 'BLAZER-BE-M', attributes: { 'Màu sắc': 'Be Nude', 'Kích cỡ': 'M' }, price: 389000, quantity: 25, weight: 500, image: 'https://images.unsplash.com/photo-1591047139829-d91aecb6caea?w=600&auto=format&fit=crop' },
      { sku: 'BLAZER-DEN-M', attributes: { 'Màu sắc': 'Đen Sang Trọng', 'Kích cỡ': 'M' }, price: 399000, quantity: 40, weight: 500, image: 'https://images.unsplash.com/photo-1539109136881-3be0616acf4b?w=600&auto=format&fit=crop' }
    ]
  },
  {
    category_slug: 'thoi-trang',
    name: 'Chân Váy Chữ A Lưng Cao Xếp Ly Tôn Dáng',
    description: 'Chân váy chữ A chất vải tuyết mưa cao cấp không bai xù, có quần trong bảo hộ kín đáo giúp tự tin di chuyển.',
    thumbnail_url: 'https://images.unsplash.com/photo-1583496661160-fb5886a0aaaa?w=600&auto=format&fit=crop',
    rating: 4.8,
    reviews: 84,
    sold: 430,
    images: [
      'https://images.unsplash.com/photo-1583496661160-fb5886a0aaaa?w=600&auto=format&fit=crop',
      'https://images.unsplash.com/photo-1515886657613-9f3515b0c78f?w=600&auto=format&fit=crop'
    ],
    variants: [
      { sku: 'CV-CHUA-DEN-S', attributes: { 'Màu sắc': 'Đen', 'Kích cỡ': 'S' }, price: 175000, quantity: 50, weight: 200, image: 'https://images.unsplash.com/photo-1583496661160-fb5886a0aaaa?w=600&auto=format&fit=crop' },
      { sku: 'CV-CHUA-DEN-M', attributes: { 'Màu sắc': 'Đen', 'Kích cỡ': 'M' }, price: 175000, quantity: 45, weight: 200, image: 'https://images.unsplash.com/photo-1583496661160-fb5886a0aaaa?w=600&auto=format&fit=crop' },
      { sku: 'CV-CHUA-NAU-M', attributes: { 'Màu sắc': 'Nâu Tây', 'Kích cỡ': 'M' }, price: 185000, quantity: 35, weight: 200, image: 'https://images.unsplash.com/photo-1515886657613-9f3515b0c78f?w=600&auto=format&fit=crop' }
    ]
  },

  // ---------------- CATEGORY: thiet-bi-dien-tu ----------------
  {
    category_slug: 'thiet-bi-dien-tu',
    name: 'Tai Nghe Bluetooth Chống Ồn Chủ Động Sony WH-1000XM5',
    description: 'Tai nghe chụp tai hàng đầu với công nghệ chống ồn Auto NC Optimizer, pin 30 giờ, âm thanh Hi-Res Audio chuẩn phòng thu.',
    thumbnail_url: 'https://images.unsplash.com/photo-1505740420928-5e560c06d30e?w=600&auto=format&fit=crop',
    rating: 5.0,
    reviews: 310,
    sold: 620,
    images: [
      'https://images.unsplash.com/photo-1505740420928-5e560c06d30e?w=600&auto=format&fit=crop',
      'https://images.unsplash.com/photo-1484704849700-f032a568e944?w=600&auto=format&fit=crop'
    ],
    variants: [
      { sku: 'SONY-XM5-BLACK', attributes: { 'Màu sắc': 'Đen Huyền Bí' }, price: 7990000, quantity: 20, weight: 250, image: 'https://images.unsplash.com/photo-1505740420928-5e560c06d30e?w=600&auto=format&fit=crop' },
      { sku: 'SONY-XM5-SILVER', attributes: { 'Màu sắc': 'Bạc Ánh Kim' }, price: 7990000, quantity: 15, weight: 250, image: 'https://images.unsplash.com/photo-1484704849700-f032a568e944?w=600&auto=format&fit=crop' },
      { sku: 'SONY-XM5-MIDNIGHT', attributes: { 'Màu sắc': 'Xanh Midnight' }, price: 8190000, quantity: 12, weight: 250, image: 'https://images.unsplash.com/photo-1505740420928-5e560c06d30e?w=600&auto=format&fit=crop' }
    ]
  },
  {
    category_slug: 'thiet-bi-dien-tu',
    name: 'Bàn Phím Cơ Không Dây RGB Hot-Swap Gasket Mount',
    description: 'Bàn phím cơ layout 75% gọn gàng, kết nối 3 chế độ, switch Linear/Tactile đã lube sẵn, pin 4000mAh dùng nhiều tuần.',
    thumbnail_url: 'https://images.unsplash.com/photo-1587829741301-dc798b83add3?w=600&auto=format&fit=crop',
    rating: 4.9,
    reviews: 180,
    sold: 520,
    images: [
      'https://images.unsplash.com/photo-1587829741301-dc798b83add3?w=600&auto=format&fit=crop',
      'https://images.unsplash.com/photo-1618384887929-16ec33fab9ef?w=600&auto=format&fit=crop'
    ],
    variants: [
      { sku: 'KB-GASKET-RED-SW', attributes: { 'Switch': 'Red Switch (Êm)', 'Màu case': 'Trắng Xanh' }, price: 1250000, quantity: 40, weight: 950, image: 'https://images.unsplash.com/photo-1587829741301-dc798b83add3?w=600&auto=format&fit=crop' },
      { sku: 'KB-GASKET-BROWN-SW', attributes: { 'Switch': 'Brown Switch (Khấc nhẹ)', 'Màu case': 'Đen Nhám' }, price: 1290000, quantity: 35, weight: 950, image: 'https://images.unsplash.com/photo-1618384887929-16ec33fab9ef?w=600&auto=format&fit=crop' },
      { sku: 'KB-GASKET-BLUE-SW', attributes: { 'Switch': 'Blue Switch (Clicky)', 'Màu case': 'Xám Khoáng' }, price: 1250000, quantity: 25, weight: 950, image: 'https://images.unsplash.com/photo-1587829741301-dc798b83add3?w=600&auto=format&fit=crop' }
    ]
  },
  {
    category_slug: 'thiet-bi-dien-tu',
    name: 'Loa Bluetooth Di Động Marshall Emberton II Âm Thanh 360',
    description: 'Loa không dây nhỏ gọn công suất mạnh mẽ, âm thanh True Stereophonic đặc trưng Marshall, chống nước IP67.',
    thumbnail_url: 'https://images.unsplash.com/photo-1545454675-3531b543be5d?w=600&auto=format&fit=crop',
    rating: 4.9,
    reviews: 165,
    sold: 380,
    images: [
      'https://images.unsplash.com/photo-1545454675-3531b543be5d?w=600&auto=format&fit=crop'
    ],
    variants: [
      { sku: 'MS-EMBERTON-BLACK-BRASS', attributes: { 'Màu sắc': 'Đen Viền Vàng Kim' }, price: 3690000, quantity: 25, weight: 700, image: 'https://images.unsplash.com/photo-1545454675-3531b543be5d?w=600&auto=format&fit=crop' },
      { sku: 'MS-EMBERTON-CREAM', attributes: { 'Màu sắc': 'Kem Cổ Điển' }, price: 3790000, quantity: 20, weight: 700, image: 'https://images.unsplash.com/photo-1545454675-3531b543be5d?w=600&auto=format&fit=crop' },
      { sku: 'MS-EMBERTON-SAGE', attributes: { 'Màu sắc': 'Xanh Ngọc Rừng' }, price: 3890000, quantity: 14, weight: 700, image: 'https://images.unsplash.com/photo-1545454675-3531b543be5d?w=600&auto=format&fit=crop' }
    ]
  },

  // ---------------- CATEGORY: the-thao ----------------
  {
    category_slug: 'the-thao',
    name: 'Vợt Cầu Lông Yonex Astrox 88D Pro Full Carbon Chính Hãng',
    description: 'Dòng vợt tấn công uy lực dành cho người chơi cầu lông từ phong trào tới chuyên nghiệp, khung Namd trợ lực cực tốt.',
    thumbnail_url: 'https://images.unsplash.com/photo-1626224583764-f87db24ac4ea?w=600&auto=format&fit=crop',
    rating: 4.9,
    reviews: 78,
    sold: 190,
    images: [
      'https://images.unsplash.com/photo-1626224583764-f87db24ac4ea?w=600&auto=format&fit=crop'
    ],
    variants: [
      { sku: 'YNX-88D-3U', attributes: { 'Trọng lượng': '3U (88g)', 'Độ căng': '11.5kg' }, price: 3850000, quantity: 15, weight: 88, image: 'https://images.unsplash.com/photo-1626224583764-f87db24ac4ea?w=600&auto=format&fit=crop' },
      { sku: 'YNX-88D-4U', attributes: { 'Trọng lượng': '4U (83g)', 'Độ căng': '11kg' }, price: 3790000, quantity: 20, weight: 83, image: 'https://images.unsplash.com/photo-1626224583764-f87db24ac4ea?w=600&auto=format&fit=crop' },
      { sku: 'YNX-88D-4U-STRUNG', attributes: { 'Trọng lượng': '4U (Kèm Cước BG65)', 'Độ căng': '11kg' }, price: 3990000, quantity: 12, weight: 95, image: 'https://images.unsplash.com/photo-1626224583764-f87db24ac4ea?w=600&auto=format&fit=crop' }
    ]
  },
  {
    category_slug: 'the-thao',
    name: 'Thảm Tập Yoga Chống Trượt TPE 8mm Kèm Đường Kẻ Định Tuyến',
    description: 'Thảm Yoga chất liệu TPE thân thiện môi trường, đàn hồi vượt trội, chống trơn trượt và hỗ trợ vạch định tuyến.',
    thumbnail_url: 'https://images.unsplash.com/photo-1601925260368-ae2f83cf8b7f?w=600&auto=format&fit=crop',
    rating: 4.8,
    reviews: 130,
    sold: 670,
    images: [
      'https://images.unsplash.com/photo-1601925260368-ae2f83cf8b7f?w=600&auto=format&fit=crop'
    ],
    variants: [
      { sku: 'THAM-YOGA-TIM', attributes: { 'Màu sắc': 'Tím Violet', 'Độ dày': '8mm' }, price: 219000, quantity: 40, weight: 900, image: 'https://images.unsplash.com/photo-1601925260368-ae2f83cf8b7f?w=600&auto=format&fit=crop' },
      { sku: 'THAM-YOGA-XANH', attributes: { 'Màu sắc': 'Xanh Cốm', 'Độ dày': '8mm' }, price: 219000, quantity: 50, weight: 900, image: 'https://images.unsplash.com/photo-1601925260368-ae2f83cf8b7f?w=600&auto=format&fit=crop' },
      { sku: 'THAM-YOGA-10MM-DEN', attributes: { 'Màu sắc': 'Đen Than', 'Độ dày': '10mm' }, price: 259000, quantity: 30, weight: 1100, image: 'https://images.unsplash.com/photo-1601925260368-ae2f83cf8b7f?w=600&auto=format&fit=crop' }
    ]
  },
  {
    category_slug: 'the-thao',
    name: 'Bình Nước Thể Thao Giữ Nhiệt Inox 304 Cách Nhiệt Chân Không',
    description: 'Bình giữ nhiệt thép không gỉ 304 an toàn thực phẩm, giữ lạnh tới 24 giờ và giữ nóng 12 giờ cho tập gym, chạy bộ.',
    thumbnail_url: 'https://images.unsplash.com/photo-1602143407151-7111542de6e8?w=600&auto=format&fit=crop',
    rating: 4.9,
    reviews: 88,
    sold: 510,
    images: [
      'https://images.unsplash.com/photo-1602143407151-7111542de6e8?w=600&auto=format&fit=crop'
    ],
    variants: [
      { sku: 'BINH-NHIET-750-REU', attributes: { 'Dung tích': '750ml', 'Màu sắc': 'Xanh Rêu' }, price: 249000, quantity: 60, weight: 380, image: 'https://images.unsplash.com/photo-1602143407151-7111542de6e8?w=600&auto=format&fit=crop' },
      { sku: 'BINH-NHIET-1000-DEN', attributes: { 'Dung tích': '1000ml', 'Màu sắc': 'Đen Nhám' }, price: 289000, quantity: 45, weight: 460, image: 'https://images.unsplash.com/photo-1602143407151-7111542de6e8?w=600&auto=format&fit=crop' },
      { sku: 'BINH-NHIET-1000-KEM', attributes: { 'Dung tích': '1000ml', 'Màu sắc': 'Kem Sữa' }, price: 289000, quantity: 35, weight: 460, image: 'https://images.unsplash.com/photo-1602143407151-7111542de6e8?w=600&auto=format&fit=crop' }
    ]
  },

  // ---------------- CATEGORY: dien-thoai-phu-kien ----------------
  {
    category_slug: 'dien-thoai-phu-kien',
    name: 'Điện Thoại Apple iPhone 15 Pro Max 256GB Khung Titan',
    description: 'Chip A17 Pro mạnh mẽ, khung viền Titan siêu bền nhẹ, màn hình Super Retina XDR ProMotion 120Hz và camera tiềm vọng 5x.',
    thumbnail_url: 'https://images.unsplash.com/photo-1695048133142-1a20484d2569?w=600&auto=format&fit=crop',
    rating: 5.0,
    reviews: 420,
    sold: 1250,
    images: [
      'https://images.unsplash.com/photo-1695048133142-1a20484d2569?w=600&auto=format&fit=crop',
      'https://images.unsplash.com/photo-1592750475338-74b7b21085ab?w=600&auto=format&fit=crop'
    ],
    variants: [
      { sku: 'IP15PM-256GB-NATURAL', attributes: { 'Màu sắc': 'Titan Tự Nhiên', 'Dung lượng': '256GB' }, price: 28990000, quantity: 30, weight: 221, image: 'https://images.unsplash.com/photo-1695048133142-1a20484d2569?w=600&auto=format&fit=crop' },
      { sku: 'IP15PM-256GB-BLACK', attributes: { 'Màu sắc': 'Titan Đen', 'Dung lượng': '256GB' }, price: 28990000, quantity: 25, weight: 221, image: 'https://images.unsplash.com/photo-1695048133142-1a20484d2569?w=600&auto=format&fit=crop' },
      { sku: 'IP15PM-512GB-BLUE', attributes: { 'Màu sắc': 'Titan Xanh', 'Dung lượng': '512GB' }, price: 33990000, quantity: 15, weight: 221, image: 'https://images.unsplash.com/photo-1695048133142-1a20484d2569?w=600&auto=format&fit=crop' }
    ]
  },
  {
    category_slug: 'dien-thoai-phu-kien',
    name: 'Điện Thoại Samsung Galaxy S24 Ultra 5G AI Thông Minh',
    description: 'Galaxy AI thông minh, bút S-Pen tích hợp, camera mắt thần bóng đêm 200MP và chip Snapdragon 8 Gen 3 for Galaxy.',
    thumbnail_url: 'https://images.unsplash.com/photo-1610945265064-0e34e5519bbf?w=600&auto=format&fit=crop',
    rating: 4.9,
    reviews: 350,
    sold: 980,
    images: [
      'https://images.unsplash.com/photo-1610945265064-0e34e5519bbf?w=600&auto=format&fit=crop'
    ],
    variants: [
      { sku: 'SS-S24U-256GB-XAM', attributes: { 'Màu sắc': 'Xám Titan', 'Dung lượng': '256GB' }, price: 26990000, quantity: 25, weight: 232, image: 'https://images.unsplash.com/photo-1610945265064-0e34e5519bbf?w=600&auto=format&fit=crop' },
      { sku: 'SS-S24U-512GB-DEN', attributes: { 'Màu sắc': 'Đen Titan', 'Dung lượng': '512GB' }, price: 30990000, quantity: 20, weight: 232, image: 'https://images.unsplash.com/photo-1610945265064-0e34e5519bbf?w=600&auto=format&fit=crop' },
      { sku: 'SS-S24U-1TB-TIM', attributes: { 'Màu sắc': 'Tím Titan', 'Dung lượng': '1TB' }, price: 36490000, quantity: 10, weight: 232, image: 'https://images.unsplash.com/photo-1610945265064-0e34e5519bbf?w=600&auto=format&fit=crop' }
    ]
  },
  {
    category_slug: 'dien-thoai-phu-kien',
    name: 'Củ Sạc Nhanh Anker GaNPrime 65W 3 Cổng Tiện Lợi',
    description: 'Công nghệ bán dẫn GaN siêu nhỏ gọn, 2 cổng Type-C và 1 cổng USB-A sạc đồng thời MacBook, iPad và điện thoại.',
    thumbnail_url: 'https://images.unsplash.com/photo-1583863788434-e58a36330cf0?w=600&auto=format&fit=crop',
    rating: 4.9,
    reviews: 280,
    sold: 1400,
    images: [
      'https://images.unsplash.com/photo-1583863788434-e58a36330cf0?w=600&auto=format&fit=crop'
    ],
    variants: [
      { sku: 'ANKER-GAN-65W-DEN', attributes: { 'Màu sắc': 'Đen Nhám', 'Công suất': '65W' }, price: 790000, quantity: 80, weight: 130, image: 'https://images.unsplash.com/photo-1583863788434-e58a36330cf0?w=600&auto=format&fit=crop' },
      { sku: 'ANKER-GAN-65W-TRANG', attributes: { 'Màu sắc': 'Trắng Tinh Khôi', 'Công suất': '65W' }, price: 790000, quantity: 60, weight: 130, image: 'https://images.unsplash.com/photo-1583863788434-e58a36330cf0?w=600&auto=format&fit=crop' },
      { sku: 'ANKER-GAN-100W-DEN', attributes: { 'Màu sắc': 'Đen Nhám', 'Công suất': '100W' }, price: 1190000, quantity: 35, weight: 175, image: 'https://images.unsplash.com/photo-1583863788434-e58a36330cf0?w=600&auto=format&fit=crop' }
    ]
  },
  {
    category_slug: 'dien-thoai-phu-kien',
    name: 'Pin Sạc Dự Phòng Không Dây Từ Tính MagSafe 10.000mAh',
    description: 'Hít nam châm chắc chắn chuẩn MagSafe, sạc không dây 15W và sạc nhanh PD 20W, màn hình LED hiển thị % pin.',
    thumbnail_url: 'https://images.unsplash.com/photo-1609592424109-dd9892f1b177?w=600&auto=format&fit=crop',
    rating: 4.8,
    reviews: 190,
    sold: 890,
    images: [
      'https://images.unsplash.com/photo-1609592424109-dd9892f1b177?w=600&auto=format&fit=crop'
    ],
    variants: [
      { sku: 'PB-MAGSAFE-10K-XAM', attributes: { 'Màu sắc': 'Xám Không Gian', 'Dung lượng': '10000mAh' }, price: 490000, quantity: 50, weight: 210, image: 'https://images.unsplash.com/photo-1609592424109-dd9892f1b177?w=600&auto=format&fit=crop' },
      { sku: 'PB-MAGSAFE-10K-TRANG', attributes: { 'Màu sắc': 'Trắng Ngọc Trai', 'Dung lượng': '10000mAh' }, price: 490000, quantity: 45, weight: 210, image: 'https://images.unsplash.com/photo-1609592424109-dd9892f1b177?w=600&auto=format&fit=crop' },
      { sku: 'PB-MAGSAFE-20K-DEN', attributes: { 'Màu sắc': 'Đen Titan', 'Dung lượng': '20000mAh' }, price: 690000, quantity: 30, weight: 320, image: 'https://images.unsplash.com/photo-1609592424109-dd9892f1b177?w=600&auto=format&fit=crop' }
    ]
  },

  // ---------------- CATEGORY: may-tinh-laptop ----------------
  {
    category_slug: 'may-tinh-laptop',
    name: 'Apple MacBook Air 13.6 inch M3 (16GB RAM / 256GB SSD)',
    description: 'Thiết kế nhôm nguyên khối siêu mỏng nhẹ 1.24kg, chip Apple M3 xử lý mượt mà đồ họa và lập trình, pin lên đến 18 tiếng.',
    thumbnail_url: 'https://images.unsplash.com/photo-1517336714731-489689fd1ca8?w=600&auto=format&fit=crop',
    rating: 5.0,
    reviews: 180,
    sold: 490,
    images: [
      'https://images.unsplash.com/photo-1517336714731-489689fd1ca8?w=600&auto=format&fit=crop',
      'https://images.unsplash.com/photo-1611186871348-b1ce696e52c9?w=600&auto=format&fit=crop'
    ],
    variants: [
      { sku: 'MBA-M3-16-256-MIDNIGHT', attributes: { 'Màu sắc': 'Midnight (Xanh Đen)', 'Bộ nhớ': '16GB RAM - 256GB SSD' }, price: 27990000, quantity: 15, weight: 1240, image: 'https://images.unsplash.com/photo-1517336714731-489689fd1ca8?w=600&auto=format&fit=crop' },
      { sku: 'MBA-M3-16-256-STARLIGHT', attributes: { 'Màu sắc': 'Starlight (Ánh Sao)', 'Bộ nhớ': '16GB RAM - 256GB SSD' }, price: 27990000, quantity: 20, weight: 1240, image: 'https://images.unsplash.com/photo-1517336714731-489689fd1ca8?w=600&auto=format&fit=crop' },
      { sku: 'MBA-M3-16-512-SPACEGRAY', attributes: { 'Màu sắc': 'Xám Không Gian', 'Bộ nhớ': '16GB RAM - 512GB SSD' }, price: 32990000, quantity: 12, weight: 1240, image: 'https://images.unsplash.com/photo-1611186871348-b1ce696e52c9?w=600&auto=format&fit=crop' }
    ]
  },
  {
    category_slug: 'may-tinh-laptop',
    name: 'Laptop Gaming ASUS ROG Zephyrus G16 OLED Core Ultra 9',
    description: 'Cỗ máy gaming mỏng nhẹ màn hình ROG Nebula OLED 2.5K 240Hz, card đồ họa RTX mạnh mẽ cân mọi tựa game AAA và đồ họa.',
    thumbnail_url: 'https://images.unsplash.com/photo-1603302576837-37561b2e2302?w=600&auto=format&fit=crop',
    rating: 4.9,
    reviews: 65,
    sold: 140,
    images: [
      'https://images.unsplash.com/photo-1603302576837-37561b2e2302?w=600&auto=format&fit=crop'
    ],
    variants: [
      { sku: 'ROG-G16-RTX4060-16GB', attributes: { 'Cấu hình': 'Ultra 7 / 16GB RAM / 1TB / RTX 4060', 'Màu sắc': 'Eclipse Gray' }, price: 46990000, quantity: 12, weight: 1850, image: 'https://images.unsplash.com/photo-1603302576837-37561b2e2302?w=600&auto=format&fit=crop' },
      { sku: 'ROG-G16-RTX4070-32GB', attributes: { 'Cấu hình': 'Ultra 9 / 32GB RAM / 1TB / RTX 4070', 'Màu sắc': 'Eclipse Gray' }, price: 54990000, quantity: 10, weight: 1850, image: 'https://images.unsplash.com/photo-1603302576837-37561b2e2302?w=600&auto=format&fit=crop' },
      { sku: 'ROG-G16-RTX4080-WHT', attributes: { 'Cấu hình': 'Ultra 9 / 32GB RAM / 2TB / RTX 4080', 'Màu sắc': 'Platinum White' }, price: 65990000, quantity: 6, weight: 1900, image: 'https://images.unsplash.com/photo-1603302576837-37561b2e2302?w=600&auto=format&fit=crop' }
    ]
  },
  {
    category_slug: 'may-tinh-laptop',
    name: 'Màn Hình Đồ Họa Chuyên Nghiệp Dell UltraSharp 27 Inch 4K IPS',
    description: 'Độ phủ màu 100% sRGB và 98% DCI-P3 chuẩn xác cho thiết kế, chỉnh sửa ảnh phim, tích hợp USB-C Hub sạc ngược 90W.',
    thumbnail_url: 'https://images.unsplash.com/photo-1527443224154-c4a3942d3acf?w=600&auto=format&fit=crop',
    rating: 4.9,
    reviews: 110,
    sold: 280,
    images: [
      'https://images.unsplash.com/photo-1527443224154-c4a3942d3acf?w=600&auto=format&fit=crop'
    ],
    variants: [
      { sku: 'DELL-U2724DE-QHD', attributes: { 'Kích thước': '27 inch 2K 120Hz', 'Cổng kết nối': 'Type-C 90W Hub' }, price: 9490000, quantity: 25, weight: 6200, image: 'https://images.unsplash.com/photo-1527443224154-c4a3942d3acf?w=600&auto=format&fit=crop' },
      { sku: 'DELL-U2723QE-4K', attributes: { 'Kích thước': '27 inch 4K IPS Black', 'Cổng kết nối': 'Type-C 90W Hub' }, price: 12890000, quantity: 20, weight: 6500, image: 'https://images.unsplash.com/photo-1527443224154-c4a3942d3acf?w=600&auto=format&fit=crop' },
      { sku: 'DELL-U3223QE-4K', attributes: { 'Kích thước': '32 inch 4K IPS Black', 'Cổng kết nối': 'Type-C 90W Hub' }, price: 19890000, quantity: 10, weight: 8200, image: 'https://images.unsplash.com/photo-1527443224154-c4a3942d3acf?w=600&auto=format&fit=crop' }
    ]
  },

  // ---------------- CATEGORY: gia-dung-doi-song ----------------
  {
    category_slug: 'gia-dung-doi-song',
    name: 'Nồi Chiên Không Dầu Điện Tử Philips 6.2 Lít XXL Rapid Air',
    description: 'Công nghệ Rapid Air giảm 90% dầu mỡ thừa, bảng điều khiển cảm ứng 7 chương trình nấu, lòng nồi chống dính dễ vệ sinh.',
    thumbnail_url: 'https://images.unsplash.com/photo-1556911220-e15b29be8c8f?w=600&auto=format&fit=crop',
    rating: 4.8,
    reviews: 230,
    sold: 760,
    images: [
      'https://images.unsplash.com/photo-1556911220-e15b29be8c8f?w=600&auto=format&fit=crop'
    ],
    variants: [
      { sku: 'PHILIPS-NCKD-4L1-DEN', attributes: { 'Màu sắc': 'Đen Bóng', 'Dung tích': '4.1L' }, price: 1990000, quantity: 40, weight: 4500, image: 'https://images.unsplash.com/photo-1556911220-e15b29be8c8f?w=600&auto=format&fit=crop' },
      { sku: 'PHILIPS-NCKD-6L2-DEN', attributes: { 'Màu sắc': 'Đen Bóng', 'Dung tích': '6.2L' }, price: 2690000, quantity: 35, weight: 5500, image: 'https://images.unsplash.com/photo-1556911220-e15b29be8c8f?w=600&auto=format&fit=crop' },
      { sku: 'PHILIPS-NCKD-6L2-BAC', attributes: { 'Màu sắc': 'Bạc Titan', 'Dung tích': '6.2L' }, price: 2790000, quantity: 25, weight: 5500, image: 'https://images.unsplash.com/photo-1556911220-e15b29be8c8f?w=600&auto=format&fit=crop' }
    ]
  },
  {
    category_slug: 'gia-dung-doi-song',
    name: 'Robot Hút Bụi Lau Nhà Tự Giặt Giẻ Dreame L20 Ultra',
    description: 'Cánh tay robot MopExtend tiếp cận sát chân tường, lực hút 7000Pa, trạm sạc tự giặt giẻ nước nóng và sấy khô.',
    thumbnail_url: 'https://images.unsplash.com/photo-1584622650111-993a426fbf0a?w=600&auto=format&fit=crop',
    rating: 5.0,
    reviews: 95,
    sold: 180,
    images: [
      'https://images.unsplash.com/photo-1584622650111-993a426fbf0a?w=600&auto=format&fit=crop'
    ],
    variants: [
      { sku: 'DREAME-L20U-TRANG', attributes: { 'Màu sắc': 'Trắng Tinh Tế', 'Phiên bản': 'Tiêu Chuẩn' }, price: 18990000, quantity: 15, weight: 12000, image: 'https://images.unsplash.com/photo-1584622650111-993a426fbf0a?w=600&auto=format&fit=crop' },
      { sku: 'DREAME-L20U-DEN', attributes: { 'Màu sắc': 'Đen Obsidian', 'Phiên bản': 'Tiêu Chuẩn' }, price: 19290000, quantity: 12, weight: 12000, image: 'https://images.unsplash.com/photo-1584622650111-993a426fbf0a?w=600&auto=format&fit=crop' },
      { sku: 'DREAME-L20U-FULL', attributes: { 'Màu sắc': 'Trắng Tinh Tế', 'Phiên bản': 'Kèm Bộ Phụ Kiện 1 Năm' }, price: 20490000, quantity: 8, weight: 13200, image: 'https://images.unsplash.com/photo-1584622650111-993a426fbf0a?w=600&auto=format&fit=crop' }
    ]
  },
  {
    category_slug: 'gia-dung-doi-song',
    name: 'Máy Pha Cà Phê Tự Động DeLonghi Magnifica S Nhập Khẩu Ý',
    description: 'Thưởng thức Espresso và Cappuccino chuẩn Ý tại nhà chỉ với một nút bấm, cối xay hạt thép không gỉ 13 cấp độ.',
    thumbnail_url: 'https://images.unsplash.com/photo-1517668808822-9ebb02f2a0e6?w=600&auto=format&fit=crop',
    rating: 4.9,
    reviews: 140,
    sold: 230,
    images: [
      'https://images.unsplash.com/photo-1517668808822-9ebb02f2a0e6?w=600&auto=format&fit=crop'
    ],
    variants: [
      { sku: 'DELONGHI-ECAM-DEN', attributes: { 'Màu sắc': 'Đen Bạc Cổ Điển' }, price: 14500000, quantity: 12, weight: 9000, image: 'https://images.unsplash.com/photo-1517668808822-9ebb02f2a0e6?w=600&auto=format&fit=crop' },
      { sku: 'DELONGHI-ECAM-SILVER', attributes: { 'Màu sắc': 'Bạc Inox Cao Cấp' }, price: 15200000, quantity: 10, weight: 9000, image: 'https://images.unsplash.com/photo-1517668808822-9ebb02f2a0e6?w=600&auto=format&fit=crop' },
      { sku: 'DELONGHI-ECAM-PRO', attributes: { 'Màu sắc': 'Đen Bạc (Kèm Ca Sữa & Hạt)' }, price: 15990000, quantity: 8, weight: 9800, image: 'https://images.unsplash.com/photo-1517668808822-9ebb02f2a0e6?w=600&auto=format&fit=crop' }
    ]
  },

  // ---------------- CATEGORY: my-pham-sac-dep ----------------
  {
    category_slug: 'my-pham-sac-dep',
    name: 'Serum Phục Hồi Và Làm Sáng Da La Roche-Posay Hyalu B5 30ml',
    description: 'Công thức 2 loại Hyaluronic Acid nguyên chất, Vitamin B5 và Madecassoside giúp phục hồi hàng rào bảo vệ da căng mịn.',
    thumbnail_url: 'https://images.unsplash.com/photo-1620916566398-39f1143ab7be?w=600&auto=format&fit=crop',
    rating: 4.9,
    reviews: 490,
    sold: 2100,
    images: [
      'https://images.unsplash.com/photo-1620916566398-39f1143ab7be?w=600&auto=format&fit=crop'
    ],
    variants: [
      { sku: 'LRP-HYALU-B5-15ML', attributes: { 'Dung tích': '15ml Mini' }, price: 490000, quantity: 80, weight: 90, image: 'https://images.unsplash.com/photo-1620916566398-39f1143ab7be?w=600&auto=format&fit=crop' },
      { sku: 'LRP-HYALU-B5-30ML', attributes: { 'Dung tích': '30ml Tiêu Chuẩn' }, price: 890000, quantity: 100, weight: 150, image: 'https://images.unsplash.com/photo-1620916566398-39f1143ab7be?w=600&auto=format&fit=crop' },
      { sku: 'LRP-HYALU-B5-50ML', attributes: { 'Dung tích': '50ml Tiết Kiệm' }, price: 1290000, quantity: 60, weight: 200, image: 'https://images.unsplash.com/photo-1620916566398-39f1143ab7be?w=600&auto=format&fit=crop' }
    ]
  },
  {
    category_slug: 'my-pham-sac-dep',
    name: 'Kem Chống Nắng Kiềm Dầu Anessa Perfect UV Milk SPF50+ PA++++',
    description: 'Sữa chống nắng Nhật Bản với công nghệ Auto Booster chống trôi nước và mồ hôi cực tốt, nâng tông tự nhiên.',
    thumbnail_url: 'https://images.unsplash.com/photo-1556228720-195a672e8a03?w=600&auto=format&fit=crop',
    rating: 4.9,
    reviews: 620,
    sold: 3400,
    images: [
      'https://images.unsplash.com/photo-1556228720-195a672e8a03?w=600&auto=format&fit=crop'
    ],
    variants: [
      { sku: 'ANESSA-GOLD-20ML', attributes: { 'Dung tích': '20ml Du Lịch', 'Kết cấu': 'Dạng Sữa' }, price: 225000, quantity: 90, weight: 45, image: 'https://images.unsplash.com/photo-1556228720-195a672e8a03?w=600&auto=format&fit=crop' },
      { sku: 'ANESSA-GOLD-60ML', attributes: { 'Dung tích': '60ml Tiêu Chuẩn', 'Kết cấu': 'Dạng Sữa' }, price: 545000, quantity: 150, weight: 90, image: 'https://images.unsplash.com/photo-1556228720-195a672e8a03?w=600&auto=format&fit=crop' },
      { sku: 'ANESSA-GOLD-90G-GEL', attributes: { 'Dung tích': '90g Dưỡng Ẩm', 'Kết cấu': 'Dạng Gel' }, price: 590000, quantity: 70, weight: 120, image: 'https://images.unsplash.com/photo-1556228720-195a672e8a03?w=600&auto=format&fit=crop' }
    ]
  },
  {
    category_slug: 'my-pham-sac-dep',
    name: 'Son Thỏi Lì Cao Cấp YSL Rouge Pur Couture The Slim Velvet',
    description: 'Thiết kế thỏi vuông sang trọng của Yves Saint Laurent, chất son mịn như nhung matte không khô môi.',
    thumbnail_url: 'https://images.unsplash.com/photo-1586495777744-4413f21062fa?w=600&auto=format&fit=crop',
    rating: 4.9,
    reviews: 310,
    sold: 1100,
    images: [
      'https://images.unsplash.com/photo-1586495777744-4413f21062fa?w=600&auto=format&fit=crop'
    ],
    variants: [
      { sku: 'YSL-SLIM-301', attributes: { 'Mã màu': '301 Nude Pulsion (Cam Đất)' }, price: 960000, quantity: 40, weight: 40, image: 'https://images.unsplash.com/photo-1586495777744-4413f21062fa?w=600&auto=format&fit=crop' },
      { sku: 'YSL-SLIM-302', attributes: { 'Mã màu': '302 Brown No Way Back (Đỏ Đất)' }, price: 980000, quantity: 50, weight: 40, image: 'https://images.unsplash.com/photo-1586495777744-4413f21062fa?w=600&auto=format&fit=crop' },
      { sku: 'YSL-SLIM-21', attributes: { 'Mã màu': '21 Rouge Paradoxe (Đỏ Thuần)' }, price: 1020000, quantity: 35, weight: 40, image: 'https://images.unsplash.com/photo-1586495777744-4413f21062fa?w=600&auto=format&fit=crop' }
    ]
  },

  // ---------------- CATEGORY: giay-dep-phu-kien ----------------
  {
    category_slug: 'giay-dep-phu-kien',
    name: 'Giày Thể Thao Sneaker Nike Air Force 1 \'07 All White',
    description: 'Biểu tượng sneaker kinh điển, da thật cao cấp êm ái, đế đệm Air thoải mái trong từng bước chân cả ngày.',
    thumbnail_url: 'https://images.unsplash.com/photo-1595950653106-6c9ebd614d3a?w=600&auto=format&fit=crop',
    rating: 5.0,
    reviews: 410,
    sold: 1650,
    images: [
      'https://images.unsplash.com/photo-1595950653106-6c9ebd614d3a?w=600&auto=format&fit=crop'
    ],
    variants: [
      { sku: 'NIKE-AF1-WHT-40', attributes: { 'Màu sắc': 'Trắng Toàn Bộ', 'Kích cỡ': '40 EU' }, price: 2690000, quantity: 30, weight: 800, image: 'https://images.unsplash.com/photo-1595950653106-6c9ebd614d3a?w=600&auto=format&fit=crop' },
      { sku: 'NIKE-AF1-WHT-41', attributes: { 'Màu sắc': 'Trắng Toàn Bộ', 'Kích cỡ': '41 EU' }, price: 2690000, quantity: 35, weight: 800, image: 'https://images.unsplash.com/photo-1595950653106-6c9ebd614d3a?w=600&auto=format&fit=crop' },
      { sku: 'NIKE-AF1-WHT-42', attributes: { 'Màu sắc': 'Trắng Toàn Bộ', 'Kích cỡ': '42 EU' }, price: 2790000, quantity: 25, weight: 800, image: 'https://images.unsplash.com/photo-1595950653106-6c9ebd614d3a?w=600&auto=format&fit=crop' }
    ]
  },
  {
    category_slug: 'giay-dep-phu-kien',
    name: 'Giày Chạy Bộ Nam Nữ Siêu Nhẹ Siêu Êm Đàn Hồi',
    description: 'Thân giày vải dệt Flyknit thoáng khí tản nhiệt tốt, đệm bọt Boost hoàn trả năng lượng tối ưu bảo vệ khớp gối.',
    thumbnail_url: 'https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=600&auto=format&fit=crop',
    rating: 4.8,
    reviews: 180,
    sold: 720,
    images: [
      'https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=600&auto=format&fit=crop'
    ],
    variants: [
      { sku: 'RUN-SHOES-DO-40', attributes: { 'Màu sắc': 'Đỏ Nổi Bật', 'Kích cỡ': '40' }, price: 820000, quantity: 35, weight: 580, image: 'https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=600&auto=format&fit=crop' },
      { sku: 'RUN-SHOES-DO-41', attributes: { 'Màu sắc': 'Đỏ Nổi Bật', 'Kích cỡ': '41' }, price: 850000, quantity: 30, weight: 600, image: 'https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=600&auto=format&fit=crop' },
      { sku: 'RUN-SHOES-DO-42', attributes: { 'Màu sắc': 'Đỏ Nổi Bật', 'Kích cỡ': '42' }, price: 850000, quantity: 20, weight: 600, image: 'https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=600&auto=format&fit=crop' }
    ]
  },
  {
    category_slug: 'giay-dep-phu-kien',
    name: 'Giày Da Lười Loafer Nam Công Sở Da Bò Nguyên Tấm',
    description: 'Thiết kế Penny Loafer sang trọng, da bò thật nguyên tấm mềm mại không đau gót, đế cao su đúc chống trượt êm chân.',
    thumbnail_url: 'https://images.unsplash.com/photo-1614252235316-8c857d38b5f4?w=600&auto=format&fit=crop',
    rating: 4.9,
    reviews: 92,
    sold: 310,
    images: [
      'https://images.unsplash.com/photo-1614252235316-8c857d38b5f4?w=600&auto=format&fit=crop'
    ],
    variants: [
      { sku: 'LOAFER-DEN-40', attributes: { 'Màu sắc': 'Đen Bóng', 'Kích cỡ': '40 EU' }, price: 1190000, quantity: 25, weight: 750, image: 'https://images.unsplash.com/photo-1614252235316-8c857d38b5f4?w=600&auto=format&fit=crop' },
      { sku: 'LOAFER-DEN-41', attributes: { 'Màu sắc': 'Đen Bóng', 'Kích cỡ': '41 EU' }, price: 1190000, quantity: 30, weight: 750, image: 'https://images.unsplash.com/photo-1614252235316-8c857d38b5f4?w=600&auto=format&fit=crop' },
      { sku: 'LOAFER-NAU-42', attributes: { 'Màu sắc': 'Nâu Patina', 'Kích cỡ': '42 EU' }, price: 1250000, quantity: 20, weight: 750, image: 'https://images.unsplash.com/photo-1614252235316-8c857d38b5f4?w=600&auto=format&fit=crop' }
    ]
  },

  // ---------------- CATEGORY: dong-ho-trang-suc ----------------
  {
    category_slug: 'dong-ho-trang-suc',
    name: 'Đồng Hồ Nam Cơ Tự Động Seiko 5 Sports Automatic Kính Hardlex',
    description: 'Bộ máy tự động 4R36 24 chân kính, trữ cót 41 giờ, chống nước 10 ATM, mặt kính Hardlex chống xước và kim dạ quang.',
    thumbnail_url: 'https://images.unsplash.com/photo-1524805444758-089113d48a6d?w=600&auto=format&fit=crop',
    rating: 4.9,
    reviews: 135,
    sold: 360,
    images: [
      'https://images.unsplash.com/photo-1524805444758-089113d48a6d?w=600&auto=format&fit=crop'
    ],
    variants: [
      { sku: 'SEIKO5-DEN-THEP', attributes: { 'Mặt số': 'Mặt Đen', 'Dây': 'Thép Không Gỉ 316L' }, price: 5490000, quantity: 20, weight: 145, image: 'https://images.unsplash.com/photo-1524805444758-089113d48a6d?w=600&auto=format&fit=crop' },
      { sku: 'SEIKO5-XANH-THEP', attributes: { 'Mặt số': 'Mặt Xanh Biển', 'Dây': 'Thép Không Gỉ 316L' }, price: 5490000, quantity: 15, weight: 145, image: 'https://images.unsplash.com/photo-1524805444758-089113d48a6d?w=600&auto=format&fit=crop' },
      { sku: 'SEIKO5-EMERALD-GOLD', attributes: { 'Mặt số': 'Mặt Xanh Ngọc Vàng', 'Dây': 'Thép Mạ PVD' }, price: 6190000, quantity: 10, weight: 148, image: 'https://images.unsplash.com/photo-1524805444758-089113d48a6d?w=600&auto=format&fit=crop' }
    ]
  },
  {
    category_slug: 'dong-ho-trang-suc',
    name: 'Đồng Hồ Thông Minh Apple Watch Series 9 GPS Viền Nhôm',
    description: 'Chip S9 SiP với thao tác Double Tap tiện lợi, đo SpO2, ECG và theo dõi giấc ngủ chi tiết từng giai đoạn.',
    thumbnail_url: 'https://images.unsplash.com/photo-1523275335684-37898b6baf30?w=600&auto=format&fit=crop',
    rating: 4.9,
    reviews: 260,
    sold: 790,
    images: [
      'https://images.unsplash.com/photo-1523275335684-37898b6baf30?w=600&auto=format&fit=crop'
    ],
    variants: [
      { sku: 'AW-S9-41-MIDNIGHT', attributes: { 'Kích thước': '41mm', 'Màu sắc': 'Midnight (Nhôm Tối)' }, price: 9290000, quantity: 25, weight: 32, image: 'https://images.unsplash.com/photo-1523275335684-37898b6baf30?w=600&auto=format&fit=crop' },
      { sku: 'AW-S9-45-STARLIGHT', attributes: { 'Kích thước': '45mm', 'Màu sắc': 'Starlight (Nhôm Ánh Sao)' }, price: 9990000, quantity: 20, weight: 39, image: 'https://images.unsplash.com/photo-1523275335684-37898b6baf30?w=600&auto=format&fit=crop' },
      { sku: 'AW-S9-45-LTE-BLACK', attributes: { 'Kích thước': '45mm LTE', 'Màu sắc': 'Đen Graphite' }, price: 11490000, quantity: 12, weight: 41, image: 'https://images.unsplash.com/photo-1523275335684-37898b6baf30?w=600&auto=format&fit=crop' }
    ]
  },
  {
    category_slug: 'dong-ho-trang-suc',
    name: 'Vòng Cổ Bạc 925 Đính Đá Swarovski Sang Trọng Thanh Lịch',
    description: 'Chất liệu bạc Ý S925 mạ bạch kim sáng bóng chống xỉn màu, mặt đá cắt giác tinh xảo kèm hộp nhung quà tặng.',
    thumbnail_url: 'https://images.unsplash.com/photo-1599643478518-a784e5dc4c8f?w=600&auto=format&fit=crop',
    rating: 4.9,
    reviews: 74,
    sold: 290,
    images: [
      'https://images.unsplash.com/photo-1599643478518-a784e5dc4c8f?w=600&auto=format&fit=crop'
    ],
    variants: [
      { sku: 'VONG-BAC-40CM-TRANG', attributes: { 'Độ dài dây': '40cm', 'Màu đá': 'Trắng Pha Lê' }, price: 480000, quantity: 35, weight: 35, image: 'https://images.unsplash.com/photo-1599643478518-a784e5dc4c8f?w=600&auto=format&fit=crop' },
      { sku: 'VONG-BAC-45CM-NGOC', attributes: { 'Độ dài dây': '45cm', 'Màu đá': 'Xanh Lục Bảo' }, price: 520000, quantity: 25, weight: 38, image: 'https://images.unsplash.com/photo-1599643478518-a784e5dc4c8f?w=600&auto=format&fit=crop' },
      { sku: 'VONG-BAC-45CM-GOLD', attributes: { 'Độ dài dây': '45cm (Mạ Vàng 18K)', 'Màu đá': 'Champagne' }, price: 590000, quantity: 20, weight: 40, image: 'https://images.unsplash.com/photo-1599643478518-a784e5dc4c8f?w=600&auto=format&fit=crop' }
    ]
  },

  // ---------------- CATEGORY: sach-van-phong-pham ----------------
  {
    category_slug: 'sach-van-phong-pham',
    name: 'Sách Atomic Habits - Thay Đổi Tí Hon Hiệu Quả Bất Ngờ (Tái Bản)',
    description: 'Cuốn sách bán chạy toàn cầu của James Clear chia sẻ phương pháp khoa học xây dựng thói quen tốt bền bỉ mỗi ngày.',
    thumbnail_url: 'https://images.unsplash.com/photo-1544716278-ca5e3f4abd8c?w=600&auto=format&fit=crop',
    rating: 5.0,
    reviews: 580,
    sold: 3800,
    images: [
      'https://images.unsplash.com/photo-1544716278-ca5e3f4abd8c?w=600&auto=format&fit=crop'
    ],
    variants: [
      { sku: 'BOOK-ATOMIC-HABITS-BIA-MEM', attributes: { 'Phiên bản': 'Bìa Mềm Tay Gấp' }, price: 159000, quantity: 150, weight: 450, image: 'https://images.unsplash.com/photo-1544716278-ca5e3f4abd8c?w=600&auto=format&fit=crop' },
      { sku: 'BOOK-ATOMIC-HABITS-BIA-CUNG', attributes: { 'Phiên bản': 'Bìa Cứng Đặc Biệt (Kèm Bookmark)' }, price: 239000, quantity: 80, weight: 650, image: 'https://images.unsplash.com/photo-1544716278-ca5e3f4abd8c?w=600&auto=format&fit=crop' },
      { sku: 'BOOK-ATOMIC-HABITS-ENGLISH', attributes: { 'Phiên bản': 'Bản Tiếng Anh Nhập Khẩu' }, price: 320000, quantity: 40, weight: 520, image: 'https://images.unsplash.com/photo-1544716278-ca5e3f4abd8c?w=600&auto=format&fit=crop' }
    ]
  },
  {
    category_slug: 'sach-van-phong-pham',
    name: 'Bút Ký Kim Loại Khắc Tên Cao Cấp Kèm Hộp Đựng Sang Trọng',
    description: 'Vỏ hợp kim nguyên khối sơn tĩnh điện phủ bóng chống trầy, ngòi mực gel bi lăn nhập khẩu Đức viết trơn êm.',
    thumbnail_url: 'https://images.unsplash.com/photo-1583485088034-697b5bc54ccd?w=600&auto=format&fit=crop',
    rating: 4.8,
    reviews: 95,
    sold: 410,
    images: [
      'https://images.unsplash.com/photo-1583485088034-697b5bc54ccd?w=600&auto=format&fit=crop'
    ],
    variants: [
      { sku: 'BUT-KY-DEN-VANG', attributes: { 'Màu thân': 'Đen Cài Vàng Kim', 'Ngòi': '0.5mm Mực Đen' }, price: 185000, quantity: 60, weight: 120, image: 'https://images.unsplash.com/photo-1583485088034-697b5bc54ccd?w=600&auto=format&fit=crop' },
      { sku: 'BUT-KY-XANH-BAC', attributes: { 'Màu thân': 'Xanh Ngọc Cài Bạc', 'Ngòi': '0.5mm Mực Xanh' }, price: 195000, quantity: 45, weight: 120, image: 'https://images.unsplash.com/photo-1583485088034-697b5bc54ccd?w=600&auto=format&fit=crop' },
      { sku: 'BUT-KY-VANG-CHAMPAGNE', attributes: { 'Màu thân': 'Vàng Champagne (Kèm Hộp Gỗ)', 'Ngòi': '0.7mm' }, price: 245000, quantity: 30, weight: 210, image: 'https://images.unsplash.com/photo-1583485088034-697b5bc54ccd?w=600&auto=format&fit=crop' }
    ]
  },
  {
    category_slug: 'sach-van-phong-pham',
    name: 'Sổ Tay Bìa Da PU Cao Cấp Khổ A5 Giấy Kem Chống Lóa 200 Trang',
    description: 'Bìa da PU dập chìm tinh tế, giấy định lượng 100gsm dày dặn không thấm mực sang trang, có dây cài bút tiện lợi.',
    thumbnail_url: 'https://images.unsplash.com/photo-1531346878377-a5be20888e57?w=600&auto=format&fit=crop',
    rating: 4.9,
    reviews: 62,
    sold: 270,
    images: [
      'https://images.unsplash.com/photo-1531346878377-a5be20888e57?w=600&auto=format&fit=crop'
    ],
    variants: [
      { sku: 'SO-A5-XANH-NGOC', attributes: { 'Màu bìa': 'Xanh Ngọc Đậm', 'Ruột giấy': 'Kẻ Ngang' }, price: 125000, quantity: 70, weight: 320, image: 'https://images.unsplash.com/photo-1531346878377-a5be20888e57?w=600&auto=format&fit=crop' },
      { sku: 'SO-A5-NAU-DA', attributes: { 'Màu bìa': 'Nâu Bò Cổ Điển', 'Ruột giấy': 'Chấm DotGrid' }, price: 129000, quantity: 55, weight: 320, image: 'https://images.unsplash.com/photo-1531346878377-a5be20888e57?w=600&auto=format&fit=crop' },
      { sku: 'SO-A4-DEN-LUX', attributes: { 'Màu bìa': 'Đen Tuyền Khổ A4', 'Ruột giấy': 'Kẻ Ngang' }, price: 175000, quantity: 40, weight: 510, image: 'https://images.unsplash.com/photo-1531346878377-a5be20888e57?w=600&auto=format&fit=crop' }
    ]
  },

  // ---------------- CATEGORY: me-va-be ----------------
  {
    category_slug: 'me-va-be',
    name: 'Xe Đẩy Em Bé Gấp Gọn Siêu Nhẹ Đi Máy Bay Du Lịch',
    description: 'Trọng lượng chỉ 4.8kg gấp gọn bằng một tay mang lên khoang máy bay, lưng ghế ngả đa nấc 100° - 175°, mái che UV 50+.',
    thumbnail_url: 'https://images.unsplash.com/photo-1519689680058-324335c77eba?w=600&auto=format&fit=crop',
    rating: 4.9,
    reviews: 110,
    sold: 320,
    images: [
      'https://images.unsplash.com/photo-1519689680058-324335c77eba?w=600&auto=format&fit=crop'
    ],
    variants: [
      { sku: 'XE-DAY-XAM', attributes: { 'Màu sắc': 'Xám Ghi Cao Cấp', 'Phiên bản': 'Tiêu Chuẩn' }, price: 1450000, quantity: 20, weight: 4800, image: 'https://images.unsplash.com/photo-1519689680058-324335c77eba?w=600&auto=format&fit=crop' },
      { sku: 'XE-DAY-HONG', attributes: { 'Màu sắc': 'Hồng Pastel', 'Phiên bản': 'Tiêu Chuẩn' }, price: 1450000, quantity: 15, weight: 4800, image: 'https://images.unsplash.com/photo-1519689680058-324335c77eba?w=600&auto=format&fit=crop' },
      { sku: 'XE-DAY-XANH-FULL', attributes: { 'Màu sắc': 'Xanh Olive', 'Phiên bản': 'Kèm Màn Chống Muỗi & Đệm Mát' }, price: 1620000, quantity: 12, weight: 5200, image: 'https://images.unsplash.com/photo-1519689680058-324335c77eba?w=600&auto=format&fit=crop' }
    ]
  },
  {
    category_slug: 'me-va-be',
    name: 'Máy Tiệt Trùng Sấy Khô Khử Mùi Bình Sữa Bằng Tia UVC Đa Năng',
    description: 'Khử khuẩn tia UVC 360 độ tiêu diệt 99.9% vi khuẩn, dung tích lớn để vừa 12 bình sữa cùng phụ kiện ăn dặm.',
    thumbnail_url: 'https://images.unsplash.com/photo-1515488042361-ee00e0ddd4e4?w=600&auto=format&fit=crop',
    rating: 4.9,
    reviews: 145,
    sold: 450,
    images: [
      'https://images.unsplash.com/photo-1515488042361-ee00e0ddd4e4?w=600&auto=format&fit=crop'
    ],
    variants: [
      { sku: 'MAY-TIET-TRUNG-UVC-TRANG', attributes: { 'Màu sắc': 'Trắng Sữa', 'Dung tích': '18L' }, price: 1890000, quantity: 25, weight: 3500, image: 'https://images.unsplash.com/photo-1515488042361-ee00e0ddd4e4?w=600&auto=format&fit=crop' },
      { sku: 'MAY-TIET-TRUNG-UVC-BE', attributes: { 'Màu sắc': 'Kem Be', 'Dung tích': '18L' }, price: 1890000, quantity: 20, weight: 3500, image: 'https://images.unsplash.com/photo-1515488042361-ee00e0ddd4e4?w=600&auto=format&fit=crop' },
      { sku: 'MAY-TIET-TRUNG-UVC-24L', attributes: { 'Màu sắc': 'Trắng Sữa', 'Dung tích': '24L Bản Gia Đình' }, price: 2390000, quantity: 14, weight: 4200, image: 'https://images.unsplash.com/photo-1515488042361-ee00e0ddd4e4?w=600&auto=format&fit=crop' }
    ]
  },
  {
    category_slug: 'me-va-be',
    name: 'Địu Em Bé Trợ Lực 4 Tư Thế Vải Lưới Thoáng Khí Chống Gù',
    description: 'Thiết kế chữ M chuẩn công thái học bảo vệ khớp háng cho bé từ 3-36 tháng, đệm vai bản rộng giúp mẹ bế lâu không mỏi.',
    thumbnail_url: 'https://images.unsplash.com/photo-1555252333-9f8e92e65df9?w=600&auto=format&fit=crop',
    rating: 4.8,
    reviews: 73,
    sold: 260,
    images: [
      'https://images.unsplash.com/photo-1555252333-9f8e92e65df9?w=600&auto=format&fit=crop'
    ],
    variants: [
      { sku: 'DIU-EM-BE-XAM', attributes: { 'Màu sắc': 'Xám Nhạt', 'Loại': 'Vải Lưới Mát' }, price: 460000, quantity: 35, weight: 550, image: 'https://images.unsplash.com/photo-1555252333-9f8e92e65df9?w=600&auto=format&fit=crop' },
      { sku: 'DIU-EM-BE-XANH', attributes: { 'Màu sắc': 'Xanh Mint', 'Loại': 'Vải Lưới Mát' }, price: 460000, quantity: 30, weight: 550, image: 'https://images.unsplash.com/photo-1555252333-9f8e92e65df9?w=600&auto=format&fit=crop' },
      { sku: 'DIU-EM-BE-KEM-ORGANIC', attributes: { 'Màu sắc': 'Kem Sữa', 'Loại': 'Cotton Organic Cao Cấp' }, price: 540000, quantity: 22, weight: 580, image: 'https://images.unsplash.com/photo-1555252333-9f8e92e65df9?w=600&auto=format&fit=crop' }
    ]
  },

  // ---------------- CATEGORY: bach-hoa-online ----------------
  {
    category_slug: 'bach-hoa-online',
    name: 'Cà Phê Hạt Rang Mộc Arabica Cầu Đất Thượng Hạng 500g',
    description: '100% hạt Arabica tuyển chọn từ cao nguyên Cầu Đất Đà Lạt độ cao 1.600m, hương hoa quả dịu nhẹ, hậu vị ngọt sâu.',
    thumbnail_url: 'https://images.unsplash.com/photo-1559056199-641a0ac8b55e?w=600&auto=format&fit=crop',
    rating: 5.0,
    reviews: 320,
    sold: 1850,
    images: [
      'https://images.unsplash.com/photo-1559056199-641a0ac8b55e?w=600&auto=format&fit=crop'
    ],
    variants: [
      { sku: 'CAFE-ARABICA-HAT-500G', attributes: { 'Quy cách': 'Hạt Nguyên Chất Rang Mộc', 'Khối lượng': '500g' }, price: 185000, quantity: 80, weight: 520, image: 'https://images.unsplash.com/photo-1559056199-641a0ac8b55e?w=600&auto=format&fit=crop' },
      { sku: 'CAFE-ARABICA-XAY-500G', attributes: { 'Quy cách': 'Bột Xay Pha Phin / Máy', 'Khối lượng': '500g' }, price: 185000, quantity: 100, weight: 520, image: 'https://images.unsplash.com/photo-1559056199-641a0ac8b55e?w=600&auto=format&fit=crop' },
      { sku: 'CAFE-ARABICA-HAT-1KG', attributes: { 'Quy cách': 'Hạt Nguyên Chất Tiết Kiệm', 'Khối lượng': '1kg' }, price: 345000, quantity: 45, weight: 1050, image: 'https://images.unsplash.com/photo-1559056199-641a0ac8b55e?w=600&auto=format&fit=crop' }
    ]
  },
  {
    category_slug: 'bach-hoa-online',
    name: 'Set 5 Hộp Hạt Dinh Dưỡng Cao Cấp Nhập Khẩu (Hạt Óc Chó, Macca, Hạnh Nhân)',
    description: 'Hạt dinh dưỡng sấy giòn tự nhiên không tẩm ướp đường muối, giàu chất chống oxy hóa và Omega 3-6 tốt cho tim mạch.',
    thumbnail_url: 'https://images.unsplash.com/photo-1536591375315-1b8368903277?w=600&auto=format&fit=crop',
    rating: 4.9,
    reviews: 210,
    sold: 940,
    images: [
      'https://images.unsplash.com/photo-1536591375315-1b8368903277?w=600&auto=format&fit=crop'
    ],
    variants: [
      { sku: 'SET-HAT-3-HOP-250G', attributes: { 'Quy cách': 'Set 3 Hũ x 250g Dùng Thử' }, price: 195000, quantity: 60, weight: 900, image: 'https://images.unsplash.com/photo-1536591375315-1b8368903277?w=600&auto=format&fit=crop' },
      { sku: 'SET-HAT-5-HOP-500G', attributes: { 'Quy cách': 'Set 5 Hũ x 500g' }, price: 420000, quantity: 45, weight: 2600, image: 'https://images.unsplash.com/photo-1536591375315-1b8368903277?w=600&auto=format&fit=crop' },
      { sku: 'SET-HAT-VIP-5-HOP', attributes: { 'Quy cách': 'Hộp Quà Biếu Cao Cấp 5 Hũ' }, price: 520000, quantity: 25, weight: 2800, image: 'https://images.unsplash.com/photo-1536591375315-1b8368903277?w=600&auto=format&fit=crop' }
    ]
  },
  {
    category_slug: 'bach-hoa-online',
    name: 'Mật Ong Hoa Rừng Tây Bắc Nguyên Chất Thu Hoạch Tự Nhiên',
    description: 'Mật ong hoa rừng tự nhiên sánh mịn, thơm dịu giàu vitamin và khoáng chất giúp tăng sức đề kháng, đẹp da mỗi sáng.',
    thumbnail_url: 'https://images.unsplash.com/photo-1587049352846-4a222e784d38?w=600&auto=format&fit=crop',
    rating: 4.9,
    reviews: 158,
    sold: 620,
    images: [
      'https://images.unsplash.com/photo-1587049352846-4a222e784d38?w=600&auto=format&fit=crop'
    ],
    variants: [
      { sku: 'MAT-ONG-RUNG-500ML', attributes: { 'Dung tích': 'Chai Thủy Tinh 500ml' }, price: 245000, quantity: 70, weight: 750, image: 'https://images.unsplash.com/photo-1587049352846-4a222e784d38?w=600&auto=format&fit=crop' },
      { sku: 'MAT-ONG-RUNG-1000ML', attributes: { 'Dung tích': 'Chai Thủy Tinh 1 Lít' }, price: 450000, quantity: 40, weight: 1450, image: 'https://images.unsplash.com/photo-1587049352846-4a222e784d38?w=600&auto=format&fit=crop' },
      { sku: 'MAT-ONG-COMBO-CHANH', attributes: { 'Dung tích': 'Hũ 500ml Kèm Tắc Sấy Mật' }, price: 295000, quantity: 30, weight: 880, image: 'https://images.unsplash.com/photo-1587049352846-4a222e784d38?w=600&auto=format&fit=crop' }
    ]
  }
];

function escapeSql(str) {
  if (!str) return "''";
  return "'" + String(str).replace(/'/g, "''") + "'";
}

let sql = `-- AUTO-GENERATED IDEMPOTENT CATALOG SEED DATA (CATEGORIES, PAYMENT METHODS, PRODUCTS, SKUS, IMAGES)
DO $$
DECLARE
  v_cat_id BIGINT;
  v_prod_id BIGINT;
  v_min_price NUMERIC(15, 2);
BEGIN
  -- 1. Seed Categories idempotently
`;

for (const c of categories) {
  sql += `  INSERT INTO categories (name, slug, is_deleted, created_at, created_by)
  VALUES (${escapeSql(c.name)}, ${escapeSql(c.slug)}, false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (slug) DO UPDATE SET name = EXCLUDED.name, is_deleted = false;
`;
}

sql += `
  -- 2. Seed Payment Methods idempotently
  INSERT INTO payment_methods (name, code, is_deleted, created_at, created_by)
  VALUES ('Thanh toán trực tiếp', 'COD', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (code) DO NOTHING;

  INSERT INTO payment_methods (name, code, is_deleted, created_at, created_by)
  VALUES ('Thanh toán online', 'SEPAY', false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (code) DO NOTHING;

  -- 3. Remove legacy variantless dummy benchmark products (H00001..H10000) without orders/reviews
  DELETE FROM products
  WHERE name ~ ' - Mã H[0-9]+$'
    AND NOT EXISTS (SELECT 1 FROM product_variants pv WHERE pv.product_id = products.id)
    AND NOT EXISTS (SELECT 1 FROM reviews r WHERE r.product_id = products.id);

  -- Soft-delete Swagger test SKU 'string' so it does not skew min_price sorting
  UPDATE product_variants
  SET is_deleted = true, updated_at = CURRENT_TIMESTAMP, updated_by = 'system'
  WHERE sku = 'string' AND is_deleted = false;

  -- Clean up any empty duplicate product rows that lack variants and reviews
  DELETE FROM product_images pi
  WHERE NOT EXISTS (SELECT 1 FROM product_variants pv WHERE pv.product_id = pi.product_id)
    AND NOT EXISTS (SELECT 1 FROM reviews r WHERE r.product_id = pi.product_id);

  DELETE FROM products p
  WHERE NOT EXISTS (SELECT 1 FROM product_variants pv WHERE pv.product_id = p.id)
    AND NOT EXISTS (SELECT 1 FROM reviews r WHERE r.product_id = p.id);

  -- Fix example.com placeholder thumbnail on legacy product #1 if present
  UPDATE products
  SET thumbnail_url = 'https://images.unsplash.com/photo-1521572267360-ee0c2909d518?w=600&auto=format&fit=crop'
  WHERE thumbnail_url LIKE '%example.com%';
`;

for (const p of products) {
  const minPrice = Math.min(...p.variants.map((v) => v.price));
  sql += `
  -- ========================================================
  -- Product: ${p.name}
  -- ========================================================
  SELECT id INTO v_cat_id FROM categories WHERE slug = ${escapeSql(p.category_slug)} LIMIT 1;

  SELECT id INTO v_prod_id
  FROM products
  WHERE name = ${escapeSql(p.name)}
  ORDER BY is_deleted ASC, id ASC
  LIMIT 1;

  IF v_prod_id IS NULL THEN
    INSERT INTO products (name, description, category_id, thumbnail_url, average_rating, review_count, min_price, sold_count, is_deleted, created_at, created_by)
    VALUES (
      ${escapeSql(p.name)},
      ${escapeSql(p.description)},
      v_cat_id,
      ${escapeSql(p.thumbnail_url)},
      ${p.rating},
      ${p.reviews},
      ${minPrice},
      ${p.sold},
      false,
      CURRENT_TIMESTAMP,
      'system'
    )
    RETURNING id INTO v_prod_id;
  ELSE
    UPDATE products
    SET is_deleted = false,
        category_id = COALESCE(v_cat_id, category_id),
        thumbnail_url = CASE WHEN thumbnail_url IS NULL OR thumbnail_url = '' OR thumbnail_url LIKE '%example.com%' THEN ${escapeSql(p.thumbnail_url)} ELSE thumbnail_url END
    WHERE id = v_prod_id;
  END IF;
`;

  for (const v of p.variants) {
    const attrJson = escapeSql(JSON.stringify(v.attributes));
    sql += `
  INSERT INTO product_variants (product_id, sku, attributes, price, quantity, weight, image_url, is_deleted, created_at, created_by)
  VALUES (v_prod_id, ${escapeSql(v.sku)}, ${attrJson}::jsonb, ${v.price}, ${v.quantity}, ${v.weight}, ${escapeSql(v.image)}, false, CURRENT_TIMESTAMP, 'system')
  ON CONFLICT (sku) DO NOTHING;`;
  }

  p.images.forEach((img, idx) => {
    sql += `

  IF NOT EXISTS (
    SELECT 1 FROM product_images
    WHERE product_id = v_prod_id AND image_url = ${escapeSql(img)} AND is_deleted = false
  ) THEN
    INSERT INTO product_images (product_id, image_url, display_order, is_deleted, created_at, created_by)
    VALUES (v_prod_id, ${escapeSql(img)}, ${idx}, false, CURRENT_TIMESTAMP, 'system');
  END IF;`;
  });

  sql += `

  SELECT MIN(price) INTO v_min_price
  FROM product_variants
  WHERE product_id = v_prod_id AND is_deleted = false;

  IF v_min_price IS NOT NULL THEN
    UPDATE products SET min_price = v_min_price WHERE id = v_prod_id;
  END IF;
`;
}

sql += `
  -- 4. Keep PostgreSQL sequences in sync
  PERFORM setval(pg_get_serial_sequence('categories', 'id'), COALESCE((SELECT MAX(id) FROM categories), 1));
  PERFORM setval(pg_get_serial_sequence('payment_methods', 'id'), COALESCE((SELECT MAX(id) FROM payment_methods), 1));
  PERFORM setval(pg_get_serial_sequence('products', 'id'), COALESCE((SELECT MAX(id) FROM products), 1));
  PERFORM setval(pg_get_serial_sequence('product_variants', 'id'), COALESCE((SELECT MAX(id) FROM product_variants), 1));
  PERFORM setval(pg_get_serial_sequence('product_images', 'id'), COALESCE((SELECT MAX(id) FROM product_images), 1));
END $$;
`;

const outputPath = path.join(__dirname, 'seed_products_full.sql');
fs.writeFileSync(outputPath, sql, 'utf8');
console.log(`Generated ${products.length} products cleanly at ${outputPath}`);
