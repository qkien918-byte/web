<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="TrangChu.aspx.cs" Inherits="BaiTapLon.TrangChu" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta name="description" content="VietNews - Trang tin tức trực tuyến hàng đầu Việt Nam">
    <title>VietNews - Trang chủ Tin Tức Toàn Cảnh</title>
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; }
        body { font-family: Arial, sans-serif; background: #f8f9fa; color: #222; }

        /* TOP BAR */
        .top-bar { background: #fff; border-bottom: 1px solid #eee; padding: 5px 20px; display: flex; justify-content: space-between; align-items: center; font-size: 12px; color: #555; border-top: 3px solid #003893; }
        .top-bar-left { display: flex; align-items: center; gap: 14px; }
        .top-bar-sep { color: #ddd; }
        .top-bar-left a { color: #555; text-decoration: none; }
        .top-bar-left a:hover { color: #003893; }
        .top-bar-right { display: flex; align-items: center; gap: 6px; font-size: 12px; color: #555; }
        .top-bar-right span { margin-right: 4px; }
        .social-icon-img { width: 24px; height: 24px; border-radius: 50%; object-fit: cover; display: block; }
        .icon-img { width: 22px; height: 22px; object-fit: contain; vertical-align: middle; display: block; }

        /* HEADER */
        .header { background: #fff; padding: 12px 20px; display: flex; align-items: center; justify-content: center; border-bottom: 1px solid #eee; position: relative; }
        .logo-wrap { text-align: center; }
        .logo { font-size: 44px; font-weight: 900; color: #003893; letter-spacing: -2px; line-height: 1; }
        .logo-sub { font-size: 10px; color: #888; letter-spacing: 1px; margin-top: 2px; text-transform: uppercase; white-space: nowrap; }
        .header-right { display: flex; align-items: center; gap: 16px; position: absolute; right: 20px; top: 50%; transform: translateY(-50%); }
        .icon-search-btn { cursor: pointer; background: none; border: none; padding: 4px; display: flex; align-items: center; justify-content: center; }
        .btn-header-action { display: flex; align-items: center; justify-content: center; text-decoration: none; cursor: pointer; border: none; background: none; padding: 4px; }
        .user-logged { display: flex; align-items: center; gap: 12px; }
        .avatar { width: 34px; height: 34px; background: #003893; border-radius: 50%; display: flex; align-items: center; justify-content: center; color: #fff; font-size: 15px; font-weight: 700; }
        .btn-logout { background: #666; color: #fff; border: none; padding: 6px 12px; border-radius: 20px; cursor: pointer; font-size: 12px; font-weight: 600; }
        .btn-admin-action { background: #e53935; color: #fff; padding: 6px 12px; border-radius: 20px; font-size: 12px; font-weight: 600; text-decoration: none; }

        /* NAV & HAMBURGER */
        .nav-wrap { background: #fff; border-bottom: 2px solid #003893; display: flex; align-items: center; width: 100%; }
        .nav { flex: 1; display: flex; align-items: center; justify-content: space-between; flex-wrap: nowrap; overflow-x: auto; scrollbar-width: none; }
        .nav::-webkit-scrollbar { display: none; }
        .nav a { color: #222; text-decoration: none; padding: 11px 8px; font-size: 12.5px; font-weight: 500; white-space: nowrap; display: block; flex: 1; text-align: center; }
        .nav a:hover { color: #003893; }
        .nav-home { color: #003893 !important; font-size: 18px !important; padding: 7px 12px !important; flex: 0 !important; }
        .btn-hamburger { flex-shrink: 0; background: none; border: none; font-size: 20px; cursor: pointer; color: #333; padding: 9px 16px; border-left: 1px solid #eee; }
        .btn-hamburger:hover { color: #003893; }

        /* TICKER / XU HƯỚNG */
        .trending-topics { max-width: 1300px; margin: 10px auto 0; padding: 0 20px; display: flex; align-items: center; gap: 10px; font-size: 12px; }
        .trending-label { color: #e53935; font-weight: bold; white-space: nowrap; }
        .trending-list { display: flex; gap: 15px; overflow-x: auto; scrollbar-width: none; }
        .trending-list::-webkit-scrollbar { display: none; }
        .trending-list a { color: #444; text-decoration: none; background: #fff; padding: 4px 10px; border-radius: 12px; border: 1px solid #e0e0e0; white-space: nowrap; }
        .trending-list a:hover { border-color: #003893; color: #003893; }

        .ticker { max-width: 1300px; margin: 8px auto 0; background: #fff; border: 1px solid #eee; padding: 6px 20px; display: flex; align-items: center; gap: 10px; overflow: hidden; }
        .ticker-label { background: #003893; color: #fff; font-size: 10px; font-weight: 700; padding: 3px 9px; border-radius: 2px; white-space: nowrap; }
        .ticker-wrap { overflow: hidden; flex: 1; }
        .ticker-text { font-size: 12px; color: #333; white-space: nowrap; display: inline-block; animation: tickerScroll 28s linear infinite; }
        @keyframes tickerScroll { 0% { transform: translateX(100%); } 100% { transform: translateX(-100%); } }

        /* LAYOUT CHÍNH */
        .container { max-width: 1300px; margin: 0 auto; padding: 14px 20px; }
        .main-grid { display: grid; grid-template-columns: 1fr 320px; gap: 18px; }
        .content-grid { display: grid; grid-template-columns: 260px 1fr; gap: 14px; }

        /* TIN TIÊU ĐIỂM ĐẦU TRANG */
        .featured-left { background: #fff; border-radius: 6px; padding: 14px; border: 1px solid #eee; height: fit-content; }
        .new-badge { background: #003893; color: #fff; font-size: 10px; font-weight: 700; padding: 2px 7px; border-radius: 2px; }
        .featured-title { font-size: 17px; font-weight: 700; color: #111; line-height: 1.4; margin: 8px 0 7px; }
        .featured-title a { color: inherit; text-decoration: none; }
        .featured-title a:hover { color: #003893; }
        .featured-desc { font-size: 12px; color: #666; line-height: 1.7; }
        
        .mini-list { margin-top: 12px; border-top: 1px solid #eee; padding-top: 10px; display: flex; flex-direction: column; gap: 10px; }
        .mini-item { display: flex; gap: 9px; align-items: flex-start; padding-bottom: 10px; border-bottom: 1px solid #f0f0f0; }
        .mini-item:last-child { border-bottom: none; padding-bottom: 0; }
        .mini-img { width: 75px; height: 56px; object-fit: cover; border-radius: 4px; background: #ddd; flex-shrink: 0; }
        .mini-content { flex: 1; }
        .mini-cat { font-size: 10px; color: #003893; font-weight: 600; margin-bottom: 3px; }
        .mini-title { font-size: 12px; font-weight: 500; color: #111; line-height: 1.5; }
        .mini-title a { color: inherit; text-decoration: none; }
        .mini-title a:hover { color: #003893; }
        .mini-date { font-size: 10px; color: #999; margin-top: 3px; }

        /* HERO AREA */
        .hero-img-wrap { border-radius: 6px; overflow: hidden; position: relative; background: #bbb; min-height: 280px; }
        .hero-img-wrap img { width: 100%; height: 280px; object-fit: cover; display: block; }
        .hero-overlay { position: absolute; bottom: 0; left: 0; right: 0; padding: 16px; background: linear-gradient(transparent, rgba(0,0,0,0.88)); }
        .hero-cat { background: #003893; color: #fff; font-size: 10px; padding: 2px 8px; border-radius: 2px; display: inline-block; }
        .hero-title { font-size: 16px; font-weight: 700; color: #fff; margin-top: 6px; line-height: 1.4; }
        .hero-title a { color: inherit; text-decoration: none; }
        .hero-meta { font-size: 11px; color: rgba(255,255,255,0.7); margin-top: 5px; }

        .sub-grid { display: grid; grid-template-columns: repeat(3, 1fr); gap: 10px; margin-top: 12px; }
        .sub-card { background: #fff; border-radius: 5px; overflow: hidden; border: 1px solid #eee; cursor: pointer; }
        .sub-card img { width: 100%; height: 70px; object-fit: cover; display: block; background: #ddd; }
        .sub-card-body { padding: 7px 9px; }
        .sub-cat { font-size: 10px; color: #003893; font-weight: 600; margin-bottom: 3px; }
        .sub-title { font-size: 11px; font-weight: 600; color: #111; line-height: 1.5; }
        .sub-title a { color: inherit; text-decoration: none; }
        .sub-title a:hover { color: #003893; }
        .sub-date { font-size: 10px; color: #999; margin-top: 3px; }

        /* TIÊU ĐỀ KHỐI CHUYÊN MỤC */
        .section-head { display: flex; align-items: center; gap: 10px; margin: 28px 0 14px; border-bottom: 2px solid #003893; padding-bottom: 6px; }
        .section-head h2 { font-size: 16px; font-weight: 700; color: #003893; text-transform: uppercase; letter-spacing: 0.5px; }
        .section-head a { font-size: 11px; color: #003893; text-decoration: none; margin-left: auto; font-weight: bold; }

        /* KHỐI TIN TIÊU ĐIỂM TẠP CHÍ */
        .magazine-grid { display: grid; grid-template-columns: repeat(4, 1fr); gap: 12px; margin-top: 10px; }
        .magazine-card { background: #fff; border: 1px solid #eee; border-radius: 5px; overflow: hidden; }
        .magazine-card img { width: 100%; height: 110px; object-fit: cover; background: #ddd; display: block; }
        .magazine-body { padding: 10px; }
        .magazine-title { font-size: 12px; font-weight: 700; line-height: 1.5; color: #222; }
        .magazine-title a { color: inherit; text-decoration: none; }
        .magazine-title a:hover { color: #003893; }
        .magazine-desc { font-size: 11px; color: #666; margin-top: 5px; line-height: 1.4; display: -webkit-box; -webkit-line-clamp: 2; -webkit-box-orient: vertical; overflow: hidden; }

        /* KHỐI CHUYÊN MỤC NỔI BẬT (dạng thẻ dọc) */
        .major-cats-grid { display: grid; grid-template-columns: repeat(3, 1fr); gap: 16px; }
        .major-cat-card { background: #fff; border: 1px solid #eee; border-radius: 6px; overflow: hidden; display: flex; flex-direction: column; }
        .major-cat-head { background: #003893; padding: 10px 14px; display: flex; align-items: center; justify-content: space-between; }
        .major-cat-head h3 { color: #fff; font-size: 12.5px; font-weight: 700; text-transform: uppercase; letter-spacing: 0.5px; }
        .major-cat-head a { color: rgba(255,255,255,0.85); font-size: 10.5px; text-decoration: none; font-weight: 600; }
        .major-cat-head a:hover { color: #fff; text-decoration: underline; }
        .major-cat-body { padding: 12px 14px; display: flex; flex-direction: column; flex: 1; }
        .cat-hero-item img { width: 100%; height: 160px; object-fit: cover; border-radius: 4px; background: #ddd; display: block; }
        .cat-hero-title { font-size: 13px; font-weight: 700; line-height: 1.4; margin-top: 8px; }
        .cat-hero-title a { color: #111; text-decoration: none; }
        .cat-hero-title a:hover { color: #003893; }
        .cat-hero-date { font-size: 10px; color: #999; margin-top: 4px; }
        .cat-list { list-style: none; margin-top: 10px; padding-top: 8px; border-top: 1px solid #f0f0f0; }
        .cat-list li { font-size: 12px; line-height: 1.5; padding: 6px 0 6px 13px; border-bottom: 1px solid #f5f5f5; position: relative; }
        .cat-list li:last-child { border-bottom: none; }
        .cat-list li::before { content: '•'; position: absolute; left: 0; top: 6px; color: #003893; font-weight: 700; }
        .cat-list li a { color: #333; text-decoration: none; }
        .cat-list li a:hover { color: #003893; }

        /* KHỐI CHUYÊN MỤC BỐ CỤC NGANG - 3 CỘT (Kinh tế / Xã hội / Thế giới) */
        .full-cat-grid { display: grid; grid-template-columns: repeat(3, 1fr); gap: 22px; margin-bottom: 8px; }
        .full-cat-img { width: 100%; height: 160px; object-fit: cover; border-radius: 4px; background: #ddd; display: block; }
        .full-cat-title { font-size: 14px; font-weight: 700; color: #111; line-height: 1.4; margin-top: 9px; }
        .full-cat-title a { color: inherit; text-decoration: none; }
        .full-cat-title a:hover { color: #003893; }
        .full-cat-desc { font-size: 12px; color: #666; line-height: 1.6; margin-top: 6px; }
        .full-cat-sublist { margin-top: 8px; padding-top: 8px; border-top: 1px solid #eee; display: flex; flex-direction: column; gap: 8px; }
        .full-cat-sublist a { font-size: 12px; color: #333; text-decoration: none; line-height: 1.5; display: block; }
        .full-cat-sublist a:hover { color: #003893; text-decoration: underline; }

        /* KHỐI GÓC NHÌN BÌNH LUẬN */
        .opinion-grid { display: grid; grid-template-columns: repeat(3, 1fr); gap: 16px; margin-bottom: 25px; }
        .opinion-card { background: #fff; border-top: 2px solid #003893; padding: 16px; border-left: 1px solid #eee; border-right: 1px solid #eee; border-bottom: 1px solid #eee; border-radius: 0 0 4px 4px; }
        .opinion-author { font-size: 12px; font-weight: bold; color: #003893; margin-bottom: 8px; text-transform: uppercase; letter-spacing: 0.3px; }
        .opinion-title { font-size: 13px; font-weight: 600; color: #222; line-height: 1.5; }
        .opinion-title a { color: inherit; text-decoration: none; }
        .opinion-title a:hover { color: #e53935; }
        .opinion-author-wrap { display: flex; align-items: center; gap: 10px; margin-bottom: 10px; }
        .opinion-avatar { width: 44px; height: 44px; border-radius: 50%; object-fit: cover; background: #ddd; border: 2px solid #003893; flex-shrink: 0; }
        .opinion-desc { font-size: 11px; color: #666; margin-top: 8px; line-height: 1.6; }

        /* KHỐI BA CỘT XU HƯỚNG NHỊP SỐNG */
        .three-col-grid { display: grid; grid-template-columns: repeat(3, 1fr); gap: 14px; }
        .three-col-card { background: #fff; border: 1px solid #eee; border-radius: 5px; padding: 12px; }
        .three-col-card img { width: 100%; height: 100px; object-fit: cover; border-radius: 4px; margin-bottom: 8px; }

        /* SIDEBAR */
        .sidebar { display: flex; flex-direction: column; gap: 16px; }
        .side-box { background: #fff; border-radius: 6px; overflow: hidden; border: 1px solid #eee; }
        .side-head { background: #003893; color: #fff; font-size: 12px; font-weight: 700; padding: 8px 13px; letter-spacing: 0.5px; text-transform: uppercase; }
        .side-item { padding: 9px 13px; border-bottom: 1px solid #f0f0f0; display: flex; gap: 9px; align-items: flex-start; }
        .side-item:last-child { border-bottom: none; }
        .side-num { font-size: 15px; font-weight: 700; color: #003893; min-width: 18px; }
        .side-img { width: 56px; height: 42px; object-fit: cover; border-radius: 4px; background: #ddd; flex-shrink: 0; }
        .side-title { font-size: 12px; color: #222; line-height: 1.5; }
        .side-title a { color: inherit; text-decoration: none; }
        .side-title a:hover { color: #003893; }
        
        .widget-table { width: 100%; border-collapse: collapse; font-size: 12px; text-align: left; }
        .widget-table th { background: #f8f9fa; color: #666; padding: 8px 12px; font-weight: 600; }
        .widget-table td { padding: 8px 12px; border-top: 1px solid #eee; color: #333; font-weight: bold; }
        .txt-red { color: #e53935; }
        .txt-green { color: #2e7d32; }

        .cat-item { padding: 8px 13px; border-bottom: 1px solid #f0f0f0; }
        .cat-item:last-child { border-bottom: none; }
        .cat-item a { color: #333; text-decoration: none; display: flex; justify-content: space-between; align-items: center; font-size: 13px; }
        .cat-item a:hover { color: #003893; }

        /* WIDGET THỜI TIẾT */
        .weather-box { padding: 14px; background: linear-gradient(135deg, #003893, #0058c9); color: #fff; }
        .weather-top { display: flex; align-items: center; justify-content: space-between; }
        .weather-loc { font-size: 12px; opacity: 0.85; }
        .weather-temp-row { display: flex; align-items: center; gap: 10px; margin-top: 4px; }
        .weather-icon { font-size: 34px; line-height: 1; }
        .weather-temp { font-size: 30px; font-weight: 700; }
        .weather-desc { font-size: 12px; opacity: 0.9; margin-top: 2px; }
        .weather-meta { display: flex; gap: 14px; margin-top: 10px; font-size: 11px; opacity: 0.9; }
        .weather-forecast { display: flex; justify-content: space-between; background: #fff; padding: 10px 13px; }
        .weather-day { text-align: center; font-size: 11px; color: #555; }
        .weather-day .icon { font-size: 17px; display: block; margin: 3px 0; }
        .weather-day .temp { font-size: 11px; font-weight: 700; color: #222; }

        /* FOOTER */
        .footer { background: #fff; border-top: 1px solid #ddd; margin-top: 30px; }
        .footer-top { max-width: 1300px; margin: 0 auto; padding: 24px 20px 16px; display: flex; align-items: flex-start; justify-content: space-between; border-bottom: 1px solid #eee; }
        .footer-logo { font-size: 32px; font-weight: 900; color: #003893; letter-spacing: -1px; line-height: 1; }
        .footer-logo-sub { font-size: 10px; color: #888; letter-spacing: 0.5px; margin-top: 4px; text-transform: uppercase; }
        
        .footer-nav { max-width: 1300px; margin: 0 auto; padding: 20px 20px; display: grid; grid-template-columns: repeat(5, 1fr); gap: 20px; border-bottom: 1px solid #eee; }
        .footer-nav-col h4 { font-size: 13px; font-weight: 700; color: #111; margin-bottom: 10px; text-transform: uppercase; border-left: 3px solid #003893; padding-left: 6px; }
        .footer-nav-col a { display: block; font-size: 12.5px; color: #444; text-decoration: none; margin-bottom: 6px; }
        .footer-nav-col a:hover { color: #003893; text-decoration: underline; }
        
        .footer-info { max-width: 1300px; margin: 0 auto; padding: 20px 20px; display: grid; grid-template-columns: 2fr 1fr 1fr 1fr; gap: 20px; border-bottom: 1px solid #eee; }
        .footer-info-col h4 { font-size: 12px; font-weight: 700; color: #111; margin-bottom: 8px; text-transform: uppercase; }
        .footer-info-col p { font-size: 11.5px; color: #555; line-height: 1.7; }
        .footer-info-col a { font-size: 11.5px; color: #003893; text-decoration: none; }
        .footer-social { display: flex; gap: 8px; margin-top: 6px; }
        
        .footer-bottom { background: #f8f9fa; padding: 16px 20px; }
        .footer-bottom-inner { max-width: 1300px; margin: 0 auto; display: flex; justify-content: space-between; align-items: center; flex-wrap: wrap; gap: 12px; }
        .footer-bottom p { font-size: 11.5px; color: #666; line-height: 1.6; }

        /* ==========================================================================
           HỆ THỐNG RESPONSIVE TỐI ƯU TOÀN DIỆN CHO ĐIỆN THOẠI (MEDIA QUERIES)
           ========================================================================== */
        @media (max-width: 900px) {
            /* Topbar ẩn các phần rườm rà, căn giữa icon */
            .top-bar { padding: 6px 10px; flex-direction: column; gap: 6px; text-align: center; }
            .top-bar-left { justify-content: center; flex-wrap: wrap; gap: 8px; }

            /* Thu gọn Logo và đẩy các nút Action góc phải cho gọn */
            .header { padding: 10px; flex-direction: column; gap: 8px; }
            .logo { font-size: 32px; }
            .header-right { position: static; transform: none; margin-top: 5px; justify-content: center; }

            /* Ép 2 hệ lưới chính dọc xuống thành 1 hàng đơn */
            .main-grid { grid-template-columns: 1fr; gap: 20px; }
            .content-grid { grid-template-columns: 1fr; gap: 15px; }

            /* Sắp xếp lại khối Tiêu Điểm Đầu Trang */
            .featured-left { order: 1; } /* Tin chữ đẩy lên trước hoặc sau tùy chọn */
            .hero-img-wrap { height: 220px; min-height: auto; }
            .hero-img-wrap img { height: 220px; }
            .hero-title { font-size: 14px; }

            /* Co các cột con từ 3, 4 cột chạy thẳng tuột xuống thành 1 cột */
            .sub-grid { grid-template-columns: 1fr; gap: 12px; }
            .sub-card img { height: 140px; } /* Tăng chiều cao ảnh con trên mobile nhìn cho rõ */
            .magazine-grid { grid-template-columns: 1fr; gap: 14px; }
            .magazine-card img { height: 160px; }
            .major-cats-grid { grid-template-columns: 1fr; gap: 16px; }
            .full-cat-grid { grid-template-columns: 1fr; gap: 20px; }
            .opinion-grid { grid-template-columns: 1fr; gap: 12px; }
            .three-col-grid { grid-template-columns: 1fr; gap: 14px; }
            .three-col-card img { height: 150px; }

            /* Chỉnh lại chân trang (Footer) */
            .footer-top { flex-direction: column; align-items: center; text-align: center; gap: 12px; }
            .footer-nav { grid-template-columns: repeat(2, 1fr); gap: 15px; padding: 15px; }
            .footer-info { grid-template-columns: 1fr; gap: 15px; padding: 15px; text-align: center; }
            .footer-social { justify-content: center; }
            .footer-bottom-inner { flex-direction: column; text-align: center; gap: 8px; }
        }

        @media (max-width: 480px) {
            /* Tối ưu riêng màn hình siêu nhỏ như iPhone SE, các dòng máy cũ */
            .footer-nav { grid-template-columns: 1fr; }
            .mini-item { flex-direction: row; }
            .mini-img { width: 90px; height: 68px; }
        }
    </style>
</head>
<body>
    

<div class="top-bar">
    <div class="top-bar-left">
        <span><%= DateTime.Now.ToString("dddd, dd/MM/yyyy", new System.Globalization.CultureInfo("vi-VN")) %></span>
        <span class="top-bar-sep">|</span>
        <span>Hà Nội, Việt Nam</span>
        <span class="top-bar-sep">|</span>
        <a href="#">Bạn cần biết</a>
        <span class="top-bar-sep">|</span>
        <a href="#">Tiện ích</a>
        <span class="top-bar-sep">|</span>
        <a href="#">Liên hệ</a>
    </div>
    <div class="top-bar-right">
        <span>Theo dõi báo trên</span>
        <a href="#"><img src="img/youtube.PNG" class="social-icon-img" alt="YouTube"/></a>
        <a href="#"><img src="img/facebook.PNG" class="social-icon-img" alt="Facebook"/></a>
        <a href="#"><img src="img/tik tok.PNG" class="social-icon-img" alt="TikTok"/></a>
        <a href="#"><img src="img/zalo.JPG" class="social-icon-img" alt="Zalo"/></a>
    </div>
</div>

<div class="header">
    <div class="logo-wrap">
        <a href="TrangChu.aspx" style="text-decoration:none;">
            <div class="logo">VietNews</div>
            <div class="logo-sub">Kênh Tin Tức Thời Sự Cập Nhật Liên Tục Mọi Giờ</div>
        </a>
    </div>
    <div class="header-right">
        <button type="button" class="icon-search-btn" onclick="kichHoatTimKiem()" title="Tìm kiếm">
            <img src="img/search.PNG" class="icon-img" alt="Tìm kiếm"/>
        </button>
        <% if (Session["TenDangNhap"] != null) { %>
            <div class="user-logged">
                <div class="avatar" title="<%= Session["HoTen"] %>">
                    <%= Session["HoTen"].ToString().Substring(0,1).ToUpper() %>
                </div>
                <% if (Session["VaiTro"].ToString() == "DocGia") { %>
                    <a href="DangBai.aspx" class="btn-admin-action">Đăng bài</a>
                <% } %>
                <% if (Session["VaiTro"].ToString() == "PhoVien" || Session["VaiTro"].ToString() == "Admin") { %>
                    <a href="Admin/QuanLyBai.aspx" class="btn-admin-action">Quản trị</a>
                <% } %>
                <form runat="server" style="display:inline;">
                    <asp:Button ID="btnDangXuat" runat="server" Text="Đăng xuất" CssClass="btn-logout" OnClick="BtnDangXuat_Click" />
                </form>
            </div>
        <% } else { %>
            <a href="DangNhap.aspx" class="btn-header-action" title="Đăng nhập">
                <img src="img/people.PNG" class="icon-img" alt="Đăng nhập"/>
            </a>
        <% } %>
    </div>
</div>

<div class="nav-wrap">
    <div class="nav">
        <a href="TrangChu.aspx" class="nav-home">🏠</a>
        <a href="DanhMuc.aspx?cm=Chính trị">Chính trị</a>
        <a href="DanhMuc.aspx?cm=Thời sự">Thời sự</a>
        <a href="DanhMuc.aspx?cm=Thế giới">Thế giới</a>
        <a href="DanhMuc.aspx?cm=Kinh tế">Kinh tế</a>
        <a href="DanhMuc.aspx?cm=Đời sống">Đời sống</a>
        <a href="DanhMuc.aspx?cm=Sức khỏe">Sức khỏe</a>
        <a href="DanhMuc.aspx?cm=Giới trẻ">Giới trẻ</a>
        <a href="DanhMuc.aspx?cm=Giáo dục">Giáo dục</a>
        <a href="DanhMuc.aspx?cm=Du lịch">Du lịch</a>
        <a href="DanhMuc.aspx?cm=Văn hóa">Văn hóa</a>
        <a href="DanhMuc.aspx?cm=Giải trí">Giải trí</a>
        <a href="DanhMuc.aspx?cm=Thể thao">Thể thao</a>
        <a href="DanhMuc.aspx?cm=Công nghệ">Công nghệ</a>
        <a href="DanhMuc.aspx?cm=Xe">Xe</a>
        <a href="DanhMuc.aspx?cm=Video">Video</a>
        <a href="DanhMuc.aspx?cm=Tiêu dùng">Tiêu dùng</a>
        <a href="DanhMuc.aspx?cm=Thời trang trẻ">Thời trang trẻ</a>
        <a href="DanhMuc.aspx?cm=Pháp luật">Pháp luật</a>
        <a href="DanhMuc.aspx?cm=Môi trường">Môi trường</a>
    </div>
    <button type="button" class="btn-hamburger" onclick="toggleMenu()">☰</button>
</div>

<div class="trending-topics">
    <span class="trending-label">Xu hướng:</span>
    <div class="trending-list">
        <a href="#">#Giá Vàng SJC</a>
        <a href="#">#Trí Tuệ Nhân Tạo AI</a>
        <a href="#">#Thị Trường Bất Động Sản</a>
        <a href="#">#Kỷ Nguyên Số 2026</a>
        <a href="#">#Xu Hướng Giới Trẻ</a>
    </div>
</div>

<div class="ticker">
    <span class="ticker-label">MỚI NHẤT</span>
    <div class="ticker-wrap">
        <span class="ticker-text">
            <asp:Literal ID="litTicker" runat="server"></asp:Literal>
        </span>
    </div>
</div>

<div class="container">
    <div class="main-grid">
        <div>
            <div class="content-grid">
                <div class="featured-left">
                    <asp:Literal ID="litFeatured" runat="server"></asp:Literal>
                </div>
                <div>
                    <asp:Literal ID="litHero" runat="server"></asp:Literal>
                    <div class="sub-grid">
                        <asp:Repeater ID="rptSubNews" runat="server">
                            <ItemTemplate>
                                <div class="sub-card" onclick="location.href='ChiTiet.aspx?id=<%# Eval("Id") %>'">
                                    <img src='<%# Eval("AnhMinhHoa") %>' alt='<%# Eval("TieuDe") %>' onerror="this.src='img/noimage.jpg'" />
                                    <div class="sub-card-body">
                                        <div class="sub-cat"><%# Eval("ChuyenMuc") %></div>
                                        <div class="sub-title"><a href='ChiTiet.aspx?id=<%# Eval("Id") %>'><%# Eval("TieuDe") %></a></div>
                                        <div class="sub-date"><%# ((DateTime)Eval("NgayDang")).ToString("dd/MM/yyyy") %></div>
                                    </div>
                                </div>
                            </ItemTemplate>
                        </asp:Repeater>
                    </div>
                </div>
            </div>

            <div class="section-head">
                <h2>Tin tiêu điểm / Tạp chí điện tử</h2>
                <a href="#">Xem thêm</a>
            </div>
            <div class="magazine-grid">
                <div class="magazine-card">
                    <img src="img/hanhtrinhxanh.JFIF" alt="Tin tức ảnh 1" />
                    <div class="magazine-body">
                        <div class="magazine-title"><a href="#">Hành trình xanh: Đô thị sinh thái thông minh bứt phá mạnh mẽ trong tương lai</a></div>
                        <div class="magazine-desc">Xu hướng tìm kiếm không gian sinh hoạt xanh kết hợp giải pháp công nghệ số ngày càng lên ngôi rõ rệt.</div>
                    </div>
                </div>
                <div class="magazine-card">
                    <img src="img/kinhtetuanhoan.JPG" alt="Tin tức ảnh 2" />
                    <div class="magazine-body">
                        <div class="magazine-title"><a href="#">Kinh tế tuần hoàn: Giải pháp cốt lõi cho sự phát triển vững bền lâu dài</a></div>
                        <div class="magazine-desc">Các doanh nghiệp lớn đồng loạt chuyển đổi mô hình nhằm tái sử dụng nguyên vật liệu hiệu quả tối đa.</div>
                    </div>
                </div>
                <div class="magazine-card">
                    <img src="img/nguoitrevalansongkhoinghiep.JPG" alt="Tin tức ảnh 3" />
                    <div class="magazine-body">
                        <div class="magazine-title"><a href="#">Người trẻ và làn sóng khởi nghiệp đổi mới sáng tạo trong thời đại số hóa</a></div>
                        <div class="magazine-desc">Hàng loạt dự án mang tính đột phá ứng dụng triệt để nền tảng tự động hoá thông minh toàn diện.</div>
                    </div>
                </div>
                <div class="magazine-card">
                    <img src="img/vedepvanhoa.JPG" alt="Tin tức ảnh 4" />
                    <div class="magazine-body">
                        <div class="magazine-title"><a href="#">Vẻ đẹp văn hóa kiến trúc truyền thống hòa quyện cùng phong cách tối giản</a></div>
                        <div class="magazine-desc">Khám phá các công trình di sản đậm đà bản sắc nhưng vẫn bắt kịp xu thế hội nhập ngày nay.</div>
                    </div>
                </div>
            </div>

            <div class="section-head">
                <h2>Chuyên mục nổi bật</h2>
                <a href="#">Xem tất cả chuyên mục</a>
            </div>
            <div class="major-cats-grid">
                <asp:Repeater ID="rptCacChuyenMuc" runat="server">
                    <ItemTemplate>
                        <div class="major-cat-card">
                            <div class="major-cat-head">
                                <h3><%# Eval("Ten") %></h3>
                                <a href='DanhMuc.aspx?cm=<%# Eval("Ten") %>'>Xem thêm</a>
                            </div>
                            <div class="major-cat-body">
                                <%# Eval("HtmlBaiViet") %>
                            </div>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>
            </div>

            <asp:Repeater ID="rptBaCotChuyenMuc" runat="server">
                <ItemTemplate>
                    <div class="section-head">
                        <h2><%# Eval("Ten") %></h2>
                        <a href='DanhMuc.aspx?cm=<%# Eval("Ten") %>'>Xem thêm</a>
                    </div>
                    <%# Eval("HtmlBaCot") %>
                </ItemTemplate>
            </asp:Repeater>

            <div class="section-head">
                <h2>Nhịp sống thời đại & Xu hướng giải trí</h2>
                <a href="#">Xem thêm bài viết</a>
            </div>
            <div class="three-col-grid">
                <div class="three-col-card">
                    <img src="img/traoluudulicchualanh.JPG" alt="Trend 1" />
                    <div class="magazine-title"><a href="#">Trào lưu du lịch chữa lành và cắm trại thiên nhiên hoang sơ của giới văn phòng</a></div>
                </div>
                <div class="three-col-card">
                    <img src="img/thuongthuckhonggiannt.JPG" alt="Trend 2" />
                    <div class="magazine-title"><a href="#">Thưởng thức không gian nghệ thuật sắp đặt đương đại độc đáo giữa lòng phố cổ</a></div>
                </div>
                <div class="three-col-card">
                    <img src="img/phongcachthoitrang.jpg" alt="Trend 3" />
                    <div class="magazine-title"><a href="#">Phong cách thời trang bền vững ứng dụng chất liệu sợi tự nhiên lên ngôi rực rỡ</a></div>
                </div>
            </div>

            <div class="section-head">
                <h2>Góc nhìn & Bình luận trong ngày</h2>
                <a href="#">Xem tất cả</a>
            </div>
            <div class="opinion-grid">
                <div class="opinion-card">
                    <div class="opinion-author-wrap">
                        <img src="img/lanhdaonhabao.JPEG" class="opinion-avatar" onerror="this.src='img/noimage.jpg'" alt="Tác giả"/>
                        <div class="opinion-author">Lãnh đạo hội nhà báo Việt Nam </div>
                    </div>
                    <div class="opinion-title"><a href="#">Trí tuệ nhân tạo đang tái định hình cách thức tiếp cận thông tin và tư duy sáng tạo của giới trẻ ra sao?</a></div>
                    <div class="opinion-desc">Trong kỷ nguyên số, AI không chỉ là công cụ mà đang trở thành người biên tập, người lọc tin và người định hướng dư luận...</div>
                </div>
                <div class="opinion-card">
                    <div class="opinion-author-wrap">
                        <img src="img/cacchuyengia.JPG" class="opinion-avatar" onerror="this.src='img/noimage.jpg'" alt="Tác giả"/>
                        <div class="opinion-author">Các chuyên gia </div>
                    </div>
                    <div class="opinion-title"><a href="#">Thử thách lớn và bài toán kiểm soát ổn định luồng tài chính dịch chuyển trong giai đoạn nửa cuối năm.</a></div>
                    <div class="opinion-desc">Áp lực lạm phát và biến động tỷ giá đặt ra yêu cầu mới cho chính sách tiền tệ quốc gia...</div>
                </div>
                <div class="opinion-card">
                    <div class="opinion-author-wrap">
                        <img src="img/thacsi.JPEG" class="opinion-avatar" onerror="this.src='img/noimage.jpg'" alt="Tác giả"/>
                        <div class="opinion-author">Thạc sĩ Việt Nam phát biểu </div>
                    </div>
                    <div class="opinion-title"><a href="#">Giáo dục kỹ năng thực tế: Chìa khóa vàng giúp nguồn lao động trẻ khẳng định vị thế vững chắc toàn cầu.</a></div>
                    <div class="opinion-desc">Hệ thống giáo dục cần đổi mới mạnh mẽ để bắt kịp nhu cầu thực tế của thị trường lao động...</div>
                </div>
            </div>
        </div>

        <div class="sidebar">
            <div class="side-box">
                <div class="side-head">XEM NHIỀU NHẤT</div>
                <asp:Repeater ID="rptXemNhieu" runat="server">
                    <ItemTemplate>
                        <div class="side-item">
                            <span class="side-num"><%# Container.ItemIndex + 1 %></span>
                            <img class="side-img" src='<%# Eval("AnhMinhHoa") %>' alt='<%# Eval("TieuDe") %>' onerror="this.src='img/noimage.jpg'" />
                            <span class="side-title"><a href='ChiTiet.aspx?id=<%# Eval("Id") %>'><%# Eval("TieuDe") %></a></span>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>
            </div>

            <div class="side-box">
                <div class="side-head">THÔNG TIN THI TRƯỜNG</div>
                <table class="widget-table">
                    <thead>
                        <tr>
                            <th>Mã/Loại</th>
                            <th>Giá mua</th>
                            <th>Giá bán</th>
                        </tr>
                    </thead>
                    <tbody>
                        <tr>
                            <td>Vàng SJC</td>
                            <td class="txt-red">82.50M</td>
                            <td class="txt-red">85.00M</td>
                        </tr>
                        <tr>
                            <td>USD/VND</td>
                            <td>25.120</td>
                            <td>25.480</td>
                        </tr>
                        <tr>
                            <td>VN-Index</td>
                            <td class="txt-green">1,284.50</td>
                            <td class="txt-green">+5.40 (0.4%)</td>
                        </tr>
                    </tbody>
                </table>
            </div>

            <div class="side-box">
                <div class="side-head">THỜI TIẾT HÔM NAY</div>
                <asp:Literal ID="litThoiTiet" runat="server"></asp:Literal>
            </div>
        </div>
    </div>
</div>

<div class="footer">
    <div class="footer-top">
        <div>
            <div class="footer-logo">VietNews</div>
            <div class="footer-logo-sub">Trang tin tức trực tuyến hàng đầu Việt Nam</div>
        </div>
    </div>

    <div class="footer-nav">
        <div class="footer-nav-col">
            <h4>Chính trị - Xã hội</h4>
            <a href="DanhMuc.aspx?cm=Chính trị">Chính trị</a>
            <a href="DanhMuc.aspx?cm=Thời sự">Thời sự</a>
            <a href="DanhMuc.aspx?cm=Thế giới">Thế giới</a>
            <a href="DanhMuc.aspx?cm=Pháp luật">Pháp luật</a>
        </div>
        <div class="footer-nav-col">
            <h4>Kinh tế - Đời sống</h4>
            <a href="DanhMuc.aspx?cm=Kinh tế">Kinh tế</a>
            <a href="DanhMuc.aspx?cm=Đời sống">Đời sống</a>
            <a href="DanhMuc.aspx?cm=Sức khỏe">Sức khỏe</a>
            <a href="DanhMuc.aspx?cm=Tiêu dùng">Tiêu dùng</a>
        </div>
        <div class="footer-nav-col">
            <h4>Giáo dục - Giới trẻ</h4>
            <a href="DanhMuc.aspx?cm=Giới trẻ">Giới trẻ</a>
            <a href="DanhMuc.aspx?cm=Giáo dục">Giáo dục</a>
            <a href="DanhMuc.aspx?cm=Thời trang trẻ">Thời trang trẻ</a>
        </div>
        <div class="footer-nav-col">
            <h4>Văn hóa - Thể thao</h4>
            <a href="DanhMuc.aspx?cm=Du lịch">Du lịch</a>
            <a href="DanhMuc.aspx?cm=Văn hóa">Văn hóa</a>
            <a href="DanhMuc.aspx?cm=Giải trí">Giải trí</a>
            <a href="DanhMuc.aspx?cm=Thể thao">Thể thao</a>
        </div>
        <div class="footer-nav-col">
            <h4>Khoa học - Đa phương tiện</h4>
            <a href="DanhMuc.aspx?cm=Công nghệ">Công nghệ</a>
            <a href="DanhMuc.aspx?cm=Xe">Xe</a>
            <a href="DanhMuc.aspx?cm=Video">Video</a>
            <a href="DanhMuc.aspx?cm=Môi trường">Môi trường</a>
        </div>
    </div>

    <div class="footer-info">
        <div class="footer-info-col">
            <h4>Tòa soạn chính</h4>
            <p>📍 Trường Đại học Mở Hà Nội<br/>101 Nguyễn Hiền, Hà Nội</p>
            <p style="margin-top:5px;">📞 024.1234.5678</p>
        </div>
        <div class="footer-info-col">
            <h4>Liên hệ quảng cáo</h4>
            <p>📞 0909.123.456</p>
            <p>✉️ <a href="#">quangcao@vietnews.vn</a></p>
        </div>
        <div class="footer-info-col">
            <h4>Đặt mua báo in</h4>
            <p>📞 0903.456.789</p>
            <p style="margin-top:4px;">✉️ <a href="#">datbao@vietnews.vn</a></p>
            <p style="margin-top:4px; font-size:10px; color:#888;">Phát hành mỗi ngày từ 6:00 sáng</p>
        </div>
        <div class="footer-info-col">
            <h4>Theo dõi chúng tôi</h4>
            <div class="footer-social">
                <a href="#"><img src="img/facebook.PNG" class="social-icon-img" alt="Facebook"/></a>
                <a href="#"><img src="img/youtube.PNG" class="social-icon-img" alt="YouTube"/></a>
                <a href="#"><img src="img/tik tok.PNG" class="social-icon-img" alt="TikTok"/></a>
                <a href="#"><img src="img/zalo.JPG" class="social-icon-img" alt="Zalo"/></a>
            </div>
        </div>
        <div class="footer-info-col">
            <h4>Chính sách</h4>
            <p><a href="#">Điều khoản sử dụng</a></p>
            <p style="margin-top:4px;"><a href="#">Chính sách bảo mật</a></p>
            <p style="margin-top:4px;"><a href="#">Chính sách cookie</a></p>
        </div>
    </div>

    <div class="footer-bottom">
        <div class="footer-bottom-inner">
            <div>
                <p>Cơ quan phát hành: Tập đoàn Truyền thông Công nghệ VietNews</p>
                <p>© 2026 VietNews — Bản quyền thuộc VietNews. Cấm sao chép dưới mọi hình thức.</p>
                <p>Giấy phép hoạt động báo điện tử số: 01/GP-BTTTT, cấp ngày 01/01/2026</p>
            </div>
        </div>
    </div>
</div>

<script>
    function kichHoatTimKiem() {
        var tuKhoa = prompt("Nhập từ khóa cần tìm kiếm:", "");
        if (tuKhoa !== null && tuKhoa.trim() !== "") {
            window.location.href = "TimKiem.aspx?q=" + encodeURIComponent(tuKhoa.trim());
        }
    }

    function toggleMenu() {
        var nav = document.querySelector('.nav');
        nav.style.flexWrap = nav.style.flexWrap === 'wrap' ? 'nowrap' : 'wrap';
    }
</script>
</body>
</html>
