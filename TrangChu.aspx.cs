using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Text;
using System.Web.UI;

namespace BaiTapLon
{
    public partial class TrangChu : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadTinTuc();
                LoadTinTheoChuyenMuc();
                LoadThoiTiet();
            }
        }

        private void LoadTinTuc()
        {
            var dsBV = Application["DanhSachBaiViet"] as List<BaiViet>;
            if (dsBV == null) return;

            var baiDaDuyet = dsBV
                .Where(b => b.TrangThai == "Xuất bản")
                .OrderByDescending(b => b.NgayDang)
                .ToList();

            // Ticker
            litTicker.Text = baiDaDuyet.Any()
                ? string.Join(" &nbsp;•&nbsp; ", baiDaDuyet.Take(6).Select(b => b.TieuDe))
                : "Chưa có tin tức mới.";

            // Tin nổi bật trái
            var featured = baiDaDuyet.FirstOrDefault();
            if (featured != null)
            {
                litFeatured.Text = $@"
                    <div><span class='new-badge'>MỚI</span></div>
                    <div class='featured-title'>
                        <a href='ChiTiet.aspx?id={featured.Id}'>{featured.TieuDe}</a>
                    </div>
                    <div class='featured-desc'>{featured.TomTat}</div>
                    <div class='mini-list'>
                        {string.Join("", baiDaDuyet.Skip(1).Take(4).Select(b => $@"
                        <div class='mini-item'>
                            <img class='mini-img' src='{b.AnhMinhHoa}' onerror=""this.src='img/noimage.jpg'"" alt='{b.TieuDe}'/>
                            <div class='mini-content'>
                                <div class='mini-cat'>{b.ChuyenMuc}</div>
                                <div class='mini-title'><a href='ChiTiet.aspx?id={b.Id}'>{b.TieuDe}</a></div>
                                <div class='mini-date'>{b.NgayDang:dd/MM/yyyy}</div>
                            </div>
                        </div>"))}
                    </div>";
            }

            // Hero
            var hero = baiDaDuyet.Skip(1).FirstOrDefault();
            if (hero != null)
            {
                litHero.Text = $@"
                    <div class=""hero-img-wrap"">
                        <img src=""{hero.AnhMinhHoa}"" alt=""{hero.TieuDe}"" onerror=""this.src='img/noimage.jpg'""/>
                        <div class='hero-overlay'>
                            <span class='hero-cat'>{hero.ChuyenMuc}</span>
                            <div class='hero-title'><a href='ChiTiet.aspx?id={hero.Id}'>{hero.TieuDe}</a></div>
                            <div class='hero-meta'>✍ {hero.TacGia} &nbsp;•&nbsp; {hero.NgayDang:dd/MM/yyyy}</div>
                        </div>
                    </div>";
            }

            // Sub grid 3 tin nhỏ
            rptSubNews.DataSource = baiDaDuyet.Skip(2).Take(3).ToList();
            rptSubNews.DataBind();

            // Xem nhiều nhất
            rptXemNhieu.DataSource = baiDaDuyet.Take(5).ToList();
            rptXemNhieu.DataBind();
        }

        private void LoadTinTheoChuyenMuc()
        {
            var dsCM = Application["DanhSachChuyenMuc"] as List<ChuyenMuc>;
            var dsBV = Application["DanhSachBaiViet"] as List<BaiViet>;
            if (dsCM == null || dsBV == null) return;

            var baiDaDuyet = dsBV
                .Where(b => b.TrangThai == "Xuất bản")
                .OrderByDescending(b => b.NgayDang)
                .ToList();

            // Nhóm 1: hiển thị dạng thẻ dọc (hero + danh sách) - Thời sự, Thể thao, Công nghệ
            string[] nhomThe = { "Thời sự", "Thể thao", "Công nghệ" };
            var ketQuaThe = dsCM
                .Where(cm => nhomThe.Contains(cm.Ten))
                .OrderBy(cm => Array.IndexOf(nhomThe, cm.Ten))
                .Select(cm => new
                {
                    Ten = cm.Ten,
                    HtmlBaiViet = TaoHtmlChuyenMuc(baiDaDuyet.Where(b => b.ChuyenMuc == cm.Ten).Take(5).ToList())
                })
                .ToList();

            rptCacChuyenMuc.DataSource = ketQuaThe;
            rptCacChuyenMuc.DataBind();

            // Nhóm 2: hiển thị dạng khối ngang 3 cột full-width - Kinh tế, Xã hội, Thế giới
            string[] nhomBaCot = { "Kinh tế", "Xã hội", "Thế giới" };
            var ketQuaBaCot = dsCM
                .Where(cm => nhomBaCot.Contains(cm.Ten))
                .OrderBy(cm => Array.IndexOf(nhomBaCot, cm.Ten))
                .Select(cm => new
                {
                    Ten = cm.Ten,
                    HtmlBaCot = TaoHtmlBaCot(baiDaDuyet.Where(b => b.ChuyenMuc == cm.Ten).Take(6).ToList())
                })
                .ToList();

            rptBaCotChuyenMuc.DataSource = ketQuaBaCot;
            rptBaCotChuyenMuc.DataBind();
        }

        private string TaoHtmlChuyenMuc(List<BaiViet> ds)
        {
            if (ds == null || ds.Count == 0)
                return "<p style='padding:12px 0;font-size:12px;color:#999;'>Chưa có bài viết.</p>";

            var sb = new StringBuilder();
            var hero = ds[0];

            sb.Append($@"
                <div class='cat-hero-item'>
                    <img src='{hero.AnhMinhHoa}' alt='{hero.TieuDe}' onerror=""this.src='img/noimage.jpg'""/>
                    <div class='cat-hero-title'>
                        <a href='ChiTiet.aspx?id={hero.Id}'>{hero.TieuDe}</a>
                    </div>
                    <div class='cat-hero-date'>{hero.NgayDang:dd/MM/yyyy}</div>
                </div>");

            if (ds.Count > 1)
            {
                sb.Append("<ul class='cat-list'>");
                foreach (var b in ds.Skip(1))
                {
                    sb.Append($@"
                        <li>
                            <a href='ChiTiet.aspx?id={b.Id}'>{b.TieuDe}</a>
                        </li>");
                }
                sb.Append("</ul>");
            }

            return sb.ToString();
        }

        private string TaoHtmlBaCot(List<BaiViet> ds)
        {
            if (ds == null || ds.Count == 0)
            {
                return "<p style='padding:14px 0; font-size:12px; color:#999;'>Chưa có bài viết.</p>";
            }

            var cotChinh = ds.Take(3).ToList();
            var conLai = ds.Skip(3).ToList();

            var phuTheoCot = new List<BaiViet>[3] { new List<BaiViet>(), new List<BaiViet>(), new List<BaiViet>() };
            for (int i = 0; i < conLai.Count; i++)
            {
                phuTheoCot[i % cotChinh.Count].Add(conLai[i]);
            }

            var sb = new StringBuilder();
            sb.Append("<div class='full-cat-grid'>");

            for (int i = 0; i < cotChinh.Count; i++)
            {
                var b = cotChinh[i];
                sb.Append($@"
                    <div>
                        <img class='full-cat-img' src='{b.AnhMinhHoa}' alt='{b.TieuDe}' onerror=""this.src='img/noimage.jpg'""/>
                        <div class='full-cat-title'>
                            <a href='ChiTiet.aspx?id={b.Id}'>{b.TieuDe}</a>
                        </div>");

                if (i == 0)
                {
                    sb.Append($"<div class='full-cat-desc'>{b.TomTat}</div>");
                }

                if (phuTheoCot[i].Count > 0)
                {
                    sb.Append("<div class='full-cat-sublist'>");
                    foreach (var p in phuTheoCot[i])
                    {
                        sb.Append($"<a href='ChiTiet.aspx?id={p.Id}'>{p.TieuDe}</a>");
                    }
                    sb.Append("</div>");
                }

                sb.Append("</div>");
            }

            sb.Append("</div>");
            return sb.ToString();
        }

        private void LoadThoiTiet()
        {
            // Tự động tính toán thời tiết dựa trên giờ thực tế của máy tính (Offline 100%)
            int gioHienTai = DateTime.Now.Hour;
            int nhietDoHienTai = 29;
            string moTaThoiTiet = "Trời nhiều mây";
            string iconThoiTiet = "⛅";

            if (gioHienTai >= 5 && gioHienTai < 11)
            {
                nhietDoHienTai = 28;
                moTaThoiTiet = "Nắng nhẹ, trời mát";
                iconThoiTiet = "🌤️";
            }
            else if (gioHienTai >= 11 && gioHienTai < 17)
            {
                nhietDoHienTai = 34;
                moTaThoiTiet = "Nắng gắt, oi bức";
                iconThoiTiet = "☀️";
            }
            else if (gioHienTai >= 17 && gioHienTai < 22)
            {
                nhietDoHienTai = 27;
                moTaThoiTiet = "Trời dịu mát";
                iconThoiTiet = "⛅";
            }
            else
            {
                nhietDoHienTai = 24;
                moTaThoiTiet = "Đêm ít mây, gió mát";
                iconThoiTiet = "🌙";
            }

            // Tạo mã giả lập dự báo cho các ngày sau
            var dubao = new StringBuilder();
            string[] cacThu = { "T2", "T3", "T4", "T5", "T6", "T7", "CN" };

            for (int i = 1; i <= 4; i++)
            {
                DateTime ngayToi = DateTime.Now.AddDays(i);
                string thu = cacThu[(int)ngayToi.DayOfWeek == 0 ? 6 : (int)ngayToi.DayOfWeek - 1];
                string iconDuBao = i % 2 == 0 ? "☀️" : "⛅";
                int tempDuBao = nhietDoHienTai - i;

                dubao.Append($@"
                    <div class='weather-day'>
                        <div>{thu}</div>
                        <span class='icon'>{iconDuBao}</span>
                        <div class='temp'>{tempDuBao}°</div>
                    </div>");
            }

            // Đổ ra giao diện bằng chuỗi liên kết thuần túy - Sạch bóng lỗi cú pháp gạch đỏ
            litThoiTiet.Text = $@"
                <div class='weather-box'>
                    <div class='weather-top'>
                        <span class='weather-loc'>📍 Hà Nội</span>
                        <span class='weather-loc'>{DateTime.Now:dd/MM/yyyy}</span>
                    </div>
                    <div class='weather-temp-row'>
                        <span class='weather-icon'>{iconThoiTiet}</span>
                        <div>
                            <div class='weather-temp'>{nhietDoHienTai}°C</div>
                            <div class='weather-desc'>{moTaThoiTiet}</div>
                        </div>
                    </div>
                    <div class='weather-meta'>
                        <span>💨 Gió: 12 km/h</span>
                    </div>
                </div>
                <div class='weather-forecast'>{dubao}</div>";
        }

        protected void BtnDangXuat_Click(object sender, EventArgs e)
        {
            Session.RemoveAll();
            Response.Redirect("TrangChu.aspx");
        }
    }
}