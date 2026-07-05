using System;
using System.Collections.Generic;

namespace BaiTapLon
{
    public class BaiViet
    {
        public int Id { get; set; }
        public string TieuDe { get; set; }
        public string TomTat { get; set; }
        public string NoiDung { get; set; }
        public string ChuyenMuc { get; set; }
        public string TacGia { get; set; }
        public string AnhMinhHoa { get; set; }
        public DateTime NgayDang { get; set; }
        public string TrangThai { get; set; }
    }

    public class TaiKhoan
    {
        public string TenDangNhap { get; set; }
        public string MatKhau { get; set; }
        public string HoTen { get; set; }
        public string VaiTro { get; set; }
    }

    public class ChuyenMuc
    {
        public int Id { get; set; }
        public string Ten { get; set; }
    }

    public class Global : System.Web.HttpApplication
    {
        void Application_Start(object sender, EventArgs e)
        {
            var danhSachChuyenMuc = new List<ChuyenMuc>
            {
                new ChuyenMuc { Id = 1, Ten = "Thời sự" },
                new ChuyenMuc { Id = 2, Ten = "Thể thao" },
                new ChuyenMuc { Id = 3, Ten = "Công nghệ" },
                new ChuyenMuc { Id = 4, Ten = "Kinh tế" },
                new ChuyenMuc { Id = 5, Ten = "Xã hội" },
                new ChuyenMuc { Id = 6, Ten = "Thế giới" }
            };
            Application["DanhSachChuyenMuc"] = danhSachChuyenMuc;

            var danhSachTaiKhoan = new List<TaiKhoan>
            {
                new TaiKhoan { TenDangNhap = "admin", MatKhau = "admin123",
                    HoTen = "Quản trị viên", VaiTro = "Admin" },
                new TaiKhoan { TenDangNhap = "tbt", MatKhau = "tbt123",
                    HoTen = "Tổng Biên Tập", VaiTro = "Admin" },
                new TaiKhoan { TenDangNhap = "phongvien1", MatKhau = "pv123",
                    HoTen = "Nguyễn Ngọc Ánh", VaiTro = "PhoVien" },
                new TaiKhoan { TenDangNhap = "phongvien2", MatKhau = "pv123",
                    HoTen = "Nguyễn Quang Trung", VaiTro = "PhoVien" },
                new TaiKhoan { TenDangNhap = "phongvien3", MatKhau = "pv123",
                    HoTen = " Quang Kiên", VaiTro = "PhoVien" },
            };
            Application["DanhSachTaiKhoan"] = danhSachTaiKhoan;

            var danhSachBaiViet = new List<BaiViet>
            {
                // ===== THỜI SỰ =====
                new BaiViet { Id = 1, TieuDe = "Thủ tướng chủ trì phiên họp Chính phủ thường kỳ tháng 6",
                    TomTat = "Phiên họp tập trung đánh giá tình hình kinh tế - xã hội 6 tháng đầu năm.",
                    NoiDung = "Nội dung chi tiết bài viết 1...",
                    ChuyenMuc = "Thời sự", TacGia = "phongvien1",
                    AnhMinhHoa = "img/thutuongchutri.jpg",
                    NgayDang = DateTime.Now.AddDays(-1), TrangThai = "Xuất bản" },

                new BaiViet { Id = 8, TieuDe = "Quốc hội thông qua nghị quyết về sắp xếp đơn vị hành chính",
                    TomTat = "Nghị quyết mới được thông qua với tỷ lệ tán thành cao tại kỳ họp.",
                    NoiDung = "Nội dung chi tiết bài viết 8...",
                    ChuyenMuc = "Thời sự", TacGia = "phongvien1",
                    AnhMinhHoa = "img/quochoithong.jpg",
                    NgayDang = DateTime.Now.AddDays(-1).AddHours(-3), TrangThai = "Xuất bản" },

                new BaiViet { Id = 9, TieuDe = "Khánh thành cao tốc Bắc - Nam đoạn qua miền Trung",
                    TomTat = "Tuyến cao tốc mới giúp rút ngắn thời gian di chuyển đáng kể.",
                    NoiDung = "Nội dung chi tiết bài viết 9...",
                    ChuyenMuc = "Thời sự", TacGia = "phongvien2",
                    AnhMinhHoa = "img/khanhthanhcaotoc.jpg",
                    NgayDang = DateTime.Now.AddDays(-2).AddHours(-5), TrangThai = "Xuất bản" },

                new BaiViet { Id = 10, TieuDe = "Đề xuất tăng lương tối thiểu vùng từ đầu năm sau",
                    TomTat = "Bộ Lao động đang lấy ý kiến các bên liên quan về mức tăng phù hợp.",
                    NoiDung = "Nội dung chi tiết bài viết 10...",
                    ChuyenMuc = "Thời sự", TacGia = "phongvien1",
                    AnhMinhHoa = "img/tangluong.jpg",
                    NgayDang = DateTime.Now.AddDays(-3), TrangThai = "Xuất bản" },

                new BaiViet { Id = 11, TieuDe = "Hà Nội công bố quy hoạch phân khu đô thị sông Hồng",
                    TomTat = "Quy hoạch mới định hướng phát triển không gian xanh ven sông.",
                    NoiDung = "Nội dung chi tiết bài viết 11...",
                    ChuyenMuc = "Thời sự", TacGia = "phongvien2",
                    AnhMinhHoa = "img/quyhoachsonghong.jpg",
                    NgayDang = DateTime.Now.AddDays(-4), TrangThai = "Xuất bản" },


                // ===== THỂ THAO =====
               new BaiViet {
    Id = 2,
    TieuDe = "Tuyển Việt Nam thắng trận ra quân AFF Cup 2026",
    TomTat = "Màn trình diễn xuất sắc mang về chiến thắng 3-0 trong trận ra quân.",
    NoiDung = "Nội dung chi tiết bài viết 2...",
    ChuyenMuc = "Thể thao",
    TacGia = "phongvien2",
    
    // SỬA TẠI ĐÂY: Thêm chữ "doi" vào trước chữ "tuyenvietnam" và để đuôi chữ thường .webp
    AnhMinhHoa = "img/tuyenvienam.jpg",

    NgayDang = DateTime.Now.AddDays(-2),
    TrangThai = "Xuất bản"
},
                new BaiViet { Id = 12, TieuDe = "HAGL giành vé vào bán kết Cúp Quốc gia sau loạt luân lưu",
                    TomTat = "Trận đấu căng thẳng kéo dài đến những phút bù giờ cuối cùng.",
                    NoiDung = "Nội dung chi tiết bài viết 12...",
                    ChuyenMuc = "Thể thao", TacGia = "phongvien2",
                    AnhMinhHoa = "img/hagl.jpg",
                    NgayDang = DateTime.Now.AddDays(-2).AddHours(-6), TrangThai = "Xuất bản" },

                new BaiViet { Id = 13, TieuDe = "Nguyễn Thị Oanh phá kỷ lục quốc gia cự ly 5000m",
                    TomTat = "Thành tích mới giúp cô rộng cửa giành vé dự Asiad năm nay.",
                    NoiDung = "Nội dung chi tiết bài viết 13...",
                    ChuyenMuc = "Thể thao", TacGia = "phongvien1",
                    AnhMinhHoa = "img/nguyenthioanh.jpg",
                    NgayDang = DateTime.Now.AddDays(-3).AddHours(-2), TrangThai = "Xuất bản" },

                new BaiViet { Id = 14, TieuDe = "V-League 2026 chốt lịch thi đấu vòng cuối mùa giải",
                    TomTat = "Cuộc đua trụ hạng hứa hẹn kịch tính ở những vòng đấu cuối.",
                    NoiDung = "Nội dung chi tiết bài viết 14...",
                    ChuyenMuc = "Thể thao", TacGia = "phongvien3",
                    AnhMinhHoa = "img/vleague.jpg",
                    NgayDang = DateTime.Now.AddDays(-5), TrangThai = "Xuất bản" },

                new BaiViet { Id = 15, TieuDe = "Đội tuyển bóng chuyền nữ Việt Nam vào bán kết giải châu Á",
                    TomTat = "Chiến thắng thuyết phục trước đối thủ mạnh giúp đội vào top 4.",
                    NoiDung = "Nội dung chi tiết bài viết 15...",
                    ChuyenMuc = "Thể thao", TacGia = "phongvien1",
                    AnhMinhHoa = "img/bongchuyen.jpg",
                    NgayDang = DateTime.Now.AddDays(-6), TrangThai = "Xuất bản" },

                // ===== CÔNG NGHỆ =====
                new BaiViet { Id = 3, TieuDe = "AI tạo sinh thay đổi ngành báo chí hiện đại",
                    TomTat = "Trí tuệ nhân tạo đang thay đổi cách các tòa soạn báo vận hành.",
                    NoiDung = "Nội dung chi tiết bài viết 3...",
                    ChuyenMuc = "Công nghệ", TacGia = "phongvien1",
                    AnhMinhHoa = "img/ai.jpg",
                    NgayDang = DateTime.Now.AddDays(-3), TrangThai = "Xuất bản" },
                new BaiViet { Id = 16, TieuDe = "Chip xử lý thế hệ mới tiết kiệm 40% năng lượng",
                    TomTat = "Công nghệ bán dẫn tiên tiến giúp thiết bị hoạt động bền bỉ hơn.",
                    NoiDung = "Nội dung chi tiết bài viết 16...",
                    ChuyenMuc = "Công nghệ", TacGia = "phongvien2",
                    AnhMinhHoa = "img/chip.png",
                    NgayDang = DateTime.Now.AddDays(-3).AddHours(-4), TrangThai = "Xuất bản" },

                new BaiViet { Id = 17, TieuDe = "Ứng dụng ngân hàng số ghi nhận 20 triệu người dùng mới",
                    TomTat = "Xu hướng thanh toán không tiền mặt tiếp tục tăng trưởng mạnh.",
                    NoiDung = "Nội dung chi tiết bài viết 17...",
                    ChuyenMuc = "Công nghệ", TacGia = "phongvien1",
                    AnhMinhHoa = "img/nganhang.jpg",
                    NgayDang = DateTime.Now.AddDays(-4).AddHours(-2), TrangThai = "Xuất bản" },

                new BaiViet { Id = 18, TieuDe = "Cảnh báo lỗ hổng bảo mật nghiêm trọng trên trình duyệt phổ biến",
                    TomTat = "Người dùng được khuyến cáo cập nhật phiên bản mới nhất ngay.",
                    NoiDung = "Nội dung chi tiết bài viết 18...",
                    ChuyenMuc = "Công nghệ", TacGia = "phongvien2",
                    AnhMinhHoa = "img/bv18.jpg",
                    NgayDang = DateTime.Now.AddDays(-5), TrangThai = "Xuất bản" },

                new BaiViet { Id = 19, TieuDe = "Việt Nam lọt top điểm đến đầu tư bán dẫn khu vực châu Á",
                    TomTat = "Nhiều tập đoàn công nghệ lớn công bố kế hoạch mở rộng nhà máy.",
                    NoiDung = "Nội dung chi tiết bài viết 19...",
                    ChuyenMuc = "Công nghệ", TacGia = "phongvien1",
                    AnhMinhHoa = "img/bv19.jpg",
                    NgayDang = DateTime.Now.AddDays(-6), TrangThai = "Xuất bản" },

                // ===== KINH TẾ =====
                new BaiViet { Id = 4, TieuDe = "GDP 6 tháng đầu năm tăng trưởng 7,2% vượt mục tiêu",
                    TomTat = "Kết quả tăng trưởng kinh tế 6 tháng đầu năm 2026 vượt kỳ vọng.",
                    NoiDung = "Nội dung chi tiết bài viết 4...",
                    ChuyenMuc = "Kinh tế", TacGia = "phongvien3",
                    AnhMinhHoa = "img/gdp.jpg",
                    NgayDang = DateTime.Now.AddDays(-4), TrangThai = "Xuất bản" },

                new BaiViet { Id = 20, TieuDe = "Giá vàng trong nước lập đỉnh mới sau biến động thế giới",
                    TomTat = "Nhiều người dân xếp hàng mua vàng dù giá liên tục tăng cao.",
                    NoiDung = "Nội dung chi tiết bài viết 20...",
                    ChuyenMuc = "Kinh tế", TacGia = "phongvien1",
                    AnhMinhHoa = "img/vang.jpg",
                    NgayDang = DateTime.Now.AddDays(-4).AddHours(-6), TrangThai = "Xuất bản" },

                new BaiViet { Id = 21, TieuDe = "Xuất khẩu nông sản đạt kỉ lục trong nửa đầu năm ",
                    TomTat = "Gạo, cà phê và trái cây tiếp tục là những mặt hàng chủ lực.",
                    NoiDung = "Nội dung chi tiết bài viết 21...",
                    ChuyenMuc = "Kinh tế", TacGia = "phongvien2",
                    AnhMinhHoa = "img/nongsan.jpg",
                    NgayDang = DateTime.Now.AddDays(-5).AddHours(-1), TrangThai = "Xuất bản" },

                new BaiViet { Id = 22, TieuDe = "Ngân hàng Nhà nước giữ nguyên lãi suất điều hành",
                    TomTat = "Quyết định nhằm ổn định thị trường tiền tệ trong bối cảnh hiện nay.",
                    NoiDung = "Nội dung chi tiết bài viết 22...",
                    ChuyenMuc = "Kinh tế", TacGia = "phongvien1",
                    AnhMinhHoa = "img/bv22.jpg",
                    NgayDang = DateTime.Now.AddDays(-6), TrangThai = "Xuất bản" },

                new BaiViet { Id = 23, TieuDe = "Thị trường bất động sản phía Nam có dấu hiệu phục hồi",
                    TomTat = "Lượng giao dịch căn hộ tăng trở lại sau thời gian dài trầm lắng.",
                    NoiDung = "Nội dung chi tiết bài viết 23...",
                    ChuyenMuc = "Kinh tế", TacGia = "phongvien2",
                    AnhMinhHoa = "img/bv23.jpg",
                    NgayDang = DateTime.Now.AddDays(-7), TrangThai = "Xuất bản" },

                 new BaiViet { Id = 32, TieuDe = "50 năm thành phố mang tên Bác: Trang mới cho xe buýt TP.HCM",
                    TomTat = "Người dân hào hứng trở lại với xe buýt.",
                    NoiDung = "Nội dung chi tiết bài viết 24...",
                    ChuyenMuc = "Kinh tế", TacGia = "phongvien2",
                    AnhMinhHoa = "img/bv23.jpg",
                    NgayDang = DateTime.Now.AddDays(-7), TrangThai = "Xuất bản" },

                  new BaiViet { Id = 33, TieuDe = "Dự án mỏ sắt lớn nhất Đông Nam Á chính thức chấm dứt hoạt động",
                    TomTat = "Gần 30 kg vàng tinh khiết (Au) được xác lập quyền sở hữu toàn dân, được Sở Tài chính tỉnh Hà Tĩnh rao bán với giá hơn 142 tỉ đồng.",
                    NoiDung = "Nội dung chi tiết bài viết 25...",
                    ChuyenMuc = "Kinh tế", TacGia = "phongvien1",
                    AnhMinhHoa = "img/bv23.jpg",
                    NgayDang = DateTime.Now.AddDays(-7), TrangThai = "Xuất bản" },

                   new BaiViet { Id = 34, TieuDe = "Chuyển nhượng bất động sản được miễn thuế thu nhập cá nhân khi nào?",
                    TomTat = "Nghị định 253 hướng dẫn thi hành luật Thuế thu nhập cá nhân vừa được Chính phủ ban hành, quy định miễn thuế với thu nhập từ chuyển nhượng, nhận thừa kế, quà tặng là bất động sản. Nghị định có hiệu lực từ 1.7.2026..",
                    NoiDung = "Nội dung chi tiết bài viết 26...",
                    ChuyenMuc = "Kinh tế", TacGia = "phongvien2",
                    AnhMinhHoa = "img/bv23.jpg",
                    NgayDang = DateTime.Now.AddDays(-7), TrangThai = "Xuất bản" },

                // ===== XÃ HỘI =====
                new BaiViet { Id = 5, TieuDe = "Hà Nội triển khai 500 camera AI giám sát giao thông",
                    TomTat = "Hệ thống camera thông minh chính thức vận hành tại các nút giao thông trọng điểm.",
                    NoiDung = "Nội dung chi tiết bài viết 5...",
                    ChuyenMuc = "Xã hội", TacGia = "phongvien1",
                    AnhMinhHoa = "img/camera.jpg",
                    NgayDang = DateTime.Now.AddDays(-5), TrangThai = "Xuất bản" },

                new BaiViet { Id = 24, TieuDe = "Cả nước ra quân chiến dịch tình nguyện hè 2026",
                    TomTat = "Hàng nghìn sinh viên tham gia các hoạt động vì cộng đồng.",
                    NoiDung = "Nội dung chi tiết bài viết 24...",
                    ChuyenMuc = "Xã hội", TacGia = "phongvien2",
                    AnhMinhHoa = "img/tinhnguyenhe.jpg",
                    NgayDang = DateTime.Now.AddDays(-5).AddHours(-5), TrangThai = "Xuất bản" },

                new BaiViet { Id = 25, TieuDe = "Cảnh báo nắng nóng gay gắt kéo dài tại miền Bắc",
                    TomTat = "Người dân được khuyến cáo hạn chế ra ngoài vào giờ cao điểm nắng.",
                    NoiDung = "Nội dung chi tiết bài viết 25...",
                    ChuyenMuc = "Xã hội", TacGia = "phongvien1",
                    AnhMinhHoa = "img/nang.jpg",
                    NgayDang = DateTime.Now.AddDays(-6).AddHours(-3), TrangThai = "Xuất bản" },

                new BaiViet { Id = 26, TieuDe = "Bệnh viện tuyến trung ương thí điểm bệnh án điện tử",
                    TomTat = "Người bệnh không còn phải mang theo hồ sơ giấy khi tái khám.",
                    NoiDung = "Nội dung chi tiết bài viết 26...",
                    ChuyenMuc = "Xã hội", TacGia = "phongvien2",
                    AnhMinhHoa = "img/bv26.jpg",
                    NgayDang = DateTime.Now.AddDays(-7), TrangThai = "Xuất bản" },

                new BaiViet { Id = 27, TieuDe = "Nhiều tuyến phố cổ Hà Nội thí điểm không khói xe xăng",
                    TomTat = "Chỉ phương tiện xanh được lưu thông trong khung giờ quy định.",
                    NoiDung = "Nội dung chi tiết bài viết 27...",
                    ChuyenMuc = "Xã hội", TacGia = "phongvien1",
                    AnhMinhHoa = "img/bv27.jpg",
                    NgayDang = DateTime.Now.AddDays(-8), TrangThai = "Xuất bản" },

                 new BaiViet { Id = 35, TieuDe = "Niềm tin là 'vùng cấm' không thế lực nào được phép xâm phạm",
                    TomTat = "Làm chủ không gian mạng là vấn đề sống còn.",
                    NoiDung = "Nội dung chi tiết bài viết 28...",
                    ChuyenMuc = "Xã hội", TacGia = "phongvien1",
                    AnhMinhHoa = "img/bv27.jpg",
                    NgayDang = DateTime.Now.AddDays(-8), TrangThai = "Xuất bản" },

                  new BaiViet { Id = 36, TieuDe = "Tiêu hủy hơn 13.500 con heo do dịch tả heo châu Phi",
                    TomTat = "Không được để heo dịch bệnh đi vào đời sống người dân .",
                    NoiDung = "Nội dung chi tiết bài viết 29...",
                    ChuyenMuc = "Xã hội", TacGia = "phongvien2",
                    AnhMinhHoa = "img/bv27.jpg",
                    NgayDang = DateTime.Now.AddDays(-8), TrangThai = "Xuất bản" },

                   new BaiViet { Id = 37, TieuDe = "Xã, phường nào trong diện tiếp tục sáp nhập?",
                    TomTat = "Nhằm làm gọn lại bộ máy nhà nước dễ dàng quản lý .",
                    NoiDung = "Nội dung chi tiết bài viết 30...",
                    ChuyenMuc = "Xã hội", TacGia = "phongvien1",
                    AnhMinhHoa = "img/bv27.jpg",
                    NgayDang = DateTime.Now.AddDays(-9), TrangThai = "Xuất bản" },

                // ===== THẾ GIỚI =====
                new BaiViet { Id = 6, TieuDe = "Hội nghị G7 ra tuyên bố chung về biến đổi khí hậu",
                    TomTat = "Các nhà lãnh đạo G7 đạt đồng thuận về các biện pháp ứng phó biến đổi khí hậu.",
                    NoiDung = "Nội dung chi tiết bài viết 6...",
                    ChuyenMuc = "Thế giới", TacGia = "phongvien2",
                    AnhMinhHoa = "img/hoinghi.jpg",
                    NgayDang = DateTime.Now.AddDays(-6), TrangThai = "Xuất bản" },

                new BaiViet { Id = 28, TieuDe = "Liên Hợp Quốc kêu gọi ngừng bắn nhân đạo tại điểm nóng xung đột",
                    TomTat = "Đề xuất được đưa ra trong phiên họp khẩn của Hội đồng Bảo an.",
                    NoiDung = "Nội dung chi tiết bài viết 28...",
                    ChuyenMuc = "Thế giới", TacGia = "phongvien1",
                    AnhMinhHoa = "img/lienhopquoc.jpg",
                    NgayDang = DateTime.Now.AddDays(-6).AddHours(-4), TrangThai = "Xuất bản" },

                new BaiViet { Id = 29, TieuDe = "Kinh tế Trung Quốc tăng trưởng chậm lại trong quý II",
                    TomTat = "Số liệu mới công bố thấp hơn dự báo của nhiều chuyên gia.",
                    NoiDung = "Nội dung chi tiết bài viết 29...",
                    ChuyenMuc = "Thế giới", TacGia = "phongvien2",
                    AnhMinhHoa = "img/trungquoc.jpg",
                    NgayDang = DateTime.Now.AddDays(-7).AddHours(-2), TrangThai = "Xuất bản" },

                new BaiViet { Id = 30, TieuDe = "Châu Âu đối mặt đợt nắng nóng lịch sử",
                    TomTat = "Nhiều quốc gia ban bố tình trạng khẩn cấp về thời tiết cực đoan.",
                    NoiDung = "Nội dung chi tiết bài viết 30...",
                    ChuyenMuc = "Thế giới", TacGia = "phongvien1",
                    AnhMinhHoa = "img/bv30.jpg",
                    NgayDang = DateTime.Now.AddDays(-8), TrangThai = "Xuất bản" },

                new BaiViet { Id = 31, TieuDe = "Mỹ công bố gói đầu tư hạ tầng năng lượng sạch quy mô lớn",
                    TomTat = "Gói đầu tư hướng đến mục tiêu trung hòa carbon vào năm 2050.",
                    NoiDung = "Nội dung chi tiết bài viết 31...",
                    ChuyenMuc = "Thế giới", TacGia = "phongvien2",
                    AnhMinhHoa = "img/bv31.jpg",
                    NgayDang = DateTime.Now.AddDays(-9), TrangThai = "Xuất bản" },

                 new BaiViet { Id = 38, TieuDe = "Những đống đổ nát ở Kiev sau đòn tập kích quy mô lớn của Nga",
                    TomTat = "Đã để lại hậu quả khôn lường .",
                    NoiDung = "Nội dung chi tiết bài viết 32...",
                    ChuyenMuc = "Thế giới", TacGia = "phongvien2",
                    AnhMinhHoa = "img/bv31.jpg",
                    NgayDang = DateTime.Now.AddDays(-9), TrangThai = "Xuất bản" },

                  new BaiViet { Id = 39, TieuDe = "Khối tài sản của ông Trump tăng thế nào sau khi tái đắc cử",
                    TomTat = "Có thể lên tớn vài trăm tỉ USA không ai có thể biết chính xác .",
                    NoiDung = "Nội dung chi tiết bài viết 32...",
                    ChuyenMuc = "Thế giới", TacGia = "phongvien2",
                    AnhMinhHoa = "img/bv31.jpg",
                    NgayDang = DateTime.Now.AddDays(-9), TrangThai = "Xuất bản" },

                   new BaiViet { Id = 40, TieuDe = "Người đàn ông Venezuela sống sót sau 8 ngày kẹt dưới đống đổ nát",
                    TomTat = "Lực lượng cứu nạn giải thoát một người đàn ông bị mắc kẹt 8 ngày trong đống đổ nát ở bang La Guaira, Venezuela..",
                    NoiDung = "Nội dung chi tiết bài viết 33...",
                    ChuyenMuc = "Thế giới", TacGia = "phongvien2",
                    AnhMinhHoa = "img/bv31.jpg",
                    NgayDang = DateTime.Now.AddDays(-9), TrangThai = "Xuất bản" },

                // ===== BÀI CHỜ DUYỆT (không hiển thị lên trang chủ) =====
                new BaiViet { Id = 7, TieuDe = "Bài viết đang chờ duyệt",
                    TomTat = "Tóm tắt bài viết chờ duyệt...",
                    NoiDung = "Nội dung chi tiết...",
                    ChuyenMuc = "Thời sự", TacGia = "phongvien1",
                    AnhMinhHoa = "img/bv7.jpg",
                    NgayDang = DateTime.Now, TrangThai = "Chờ duyệt" },
            };
            Application["DanhSachBaiViet"] = danhSachBaiViet;
            Application["BaiVietIdCounter"] = 32;
        }
    }
}