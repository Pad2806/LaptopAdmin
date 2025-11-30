<%@page contentType="text/html" pageEncoding="UTF-8" %>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

        <!-- ======== sidebar-nav start =========== -->
        <aside class="sidebar-nav-wrapper">
            <div class="navbar-logo">
                <a href="/">
                    <img src="/assets/images/logo/image.png" alt="logo" />
                </a>
            </div>
            <nav class="sidebar-nav">
                <ul>
                    <li class="nav-item">
                        <a href="/">
                            <span class="icon">
                                <svg width="20" height="20" viewBox="0 0 20 20" fill="none"
                                    xmlns="http://www.w3.org/2000/svg">
                                    <path
                                        d="M8.74999 18.3333C12.2376 18.3333 15.1364 15.8128 15.7244 12.4941C15.8448 11.8143 15.2737 11.25 14.5833 11.25H9.99999C9.30966 11.25 8.74999 10.6903 8.74999 10V5.41666C8.74999 4.7263 8.18563 4.15512 7.50586 4.27556C4.18711 4.86357 1.66666 7.76243 1.66666 11.25C1.66666 15.162 4.83797 18.3333 8.74999 18.3333Z" />
                                    <path
                                        d="M17.0833 10C17.7737 10 18.3432 9.43708 18.2408 8.75433C17.7005 5.14918 14.8508 2.29947 11.2457 1.75912C10.5629 1.6568 10 2.2263 10 2.91665V9.16666C10 9.62691 10.3731 10 10.8333 10H17.0833Z" />
                                </svg>
                            </span>
                            <span class="text">Thống kê</span>
                        </a>
                    </li>
                    <li class="nav-item">
                        <a href="/product/create">
                            <span class="icon">
                                <svg width="20" height="20" fill="#000000" viewBox="0 -64 640 640"
                                    xmlns="http://www.w3.org/2000/svg">
                                    <g id="SVGRepo_bgCarrier" stroke-width="0"></g>
                                    <g id="SVGRepo_tracerCarrier" stroke-linecap="round" stroke-linejoin="round">
                                    </g>
                                    <g id="SVGRepo_iconCarrier">
                                        <path
                                            d="M232 224h56v56a8 8 0 0 0 8 8h48a8 8 0 0 0 8-8v-56h56a8 8 0 0 0 8-8v-48a8 8 0 0 0-8-8h-56v-56a8 8 0 0 0-8-8h-48a8 8 0 0 0-8 8v56h-56a8 8 0 0 0-8 8v48a8 8 0 0 0 8 8zM576 48a48.14 48.14 0 0 0-48-48H112a48.14 48.14 0 0 0-48 48v336h512zm-64 272H128V64h384zm112 96H381.54c-.74 19.81-14.71 32-32.74 32H288c-18.69 0-33-17.47-32.77-32H16a16 16 0 0 0-16 16v16a64.19 64.19 0 0 0 64 64h512a64.19 64.19 0 0 0 64-64v-16a16 16 0 0 0-16-16z">
                                        </path>
                                    </g>
                                </svg>
                            </span>
                            <span class="text">Thêm sản phẩm</span>
                        </a>
                    </li>
                    <li class="nav-item">
                        <a href="/product">
                            <span class="icon">
                                <svg width="20" height="20" fill="#000000" version="1.1" id="Capa_1"
                                    xmlns="http://www.w3.org/2000/svg" xmlns:xlink="http://www.w3.org/1999/xlink"
                                    viewBox="0 0 585.938 585.938" xml:space="preserve">
                                    <g id="SVGRepo_bgCarrier" stroke-width="0"></g>
                                    <g id="SVGRepo_tracerCarrier" stroke-linecap="round" stroke-linejoin="round">
                                    </g>
                                    <g id="SVGRepo_iconCarrier">
                                        <g>
                                            <g>
                                                <g>
                                                    <path
                                                        d="M439.552,250.876l13.009-12.999c1.234-1.252,1.726-3.083,1.217-4.773c-0.53-1.673-1.938-2.944-3.642-3.307 l-56.107-11.328c-1.585-0.322-3.207,0.177-4.347,1.312c-1.112,1.145-1.642,2.776-1.31,4.343l11.326,56.08 c0.373,1.72,1.626,3.14,3.289,3.647c1.7,0.518,3.558,0.041,4.81-1.222l12.971-12.98l30.402,30.384 c1.858,1.88,4.91,1.88,6.77,0.011l12.014-11.991c0.896-0.899,1.407-2.124,1.407-3.393c0-1.273-0.511-2.497-1.407-3.396 L439.552,250.876z">
                                                    </path>
                                                    <path
                                                        d="M583.033,490.401l-30.341-87.733c-2.995-8.627-11.114-14.42-20.251-14.42h-4.616 c16.767-5.312,29.031-20.836,29.031-39.343V66.721c0-22.862-18.605-41.457-41.457-41.457H70.534 c-22.85,0-41.457,18.595-41.457,41.457v282.182c0,18.506,12.269,34.031,29.034,39.343h-4.598c-9.135,0-17.256,5.791-20.249,14.42 L2.92,490.401c-5.616,16.189-3.033,34.078,6.905,48.037c9.939,13.949,26.002,22.236,43.14,22.236H532.97 c17.139,0,33.199-8.287,43.139-22.236C586.047,524.489,588.629,506.59,583.033,490.401z M292.978,34.832 c5.771,0,10.468,4.696,10.468,10.467c0,5.782-4.696,10.467-10.468,10.467c-5.773,0-10.469-4.686-10.469-10.467 C282.508,39.528,287.204,34.832,292.978,34.832z M70.534,65.332l446.256,1.389V350.27l-447.646-1.367L70.534,65.332z M373.642,520.088c-1.098,1.625-2.936,2.594-4.892,2.594H217.208c-1.958,0-3.796-0.969-4.892-2.594 c-1.075-1.621-1.292-3.678-0.567-5.484l14.615-36.166c2.974-7.326,10.094-12.129,17.999-12.129h97.235 c7.902,0,15.024,4.803,17.996,12.129l14.615,36.166C374.931,516.411,374.717,518.465,373.642,520.088z">
                                                    </path>
                                                </g>
                                            </g>
                                        </g>
                                    </g>
                                </svg>
                            </span>
                            <span class="text">Danh sách sản phẩm</span>
                        </a>
                    </li>
                </ul>
            </nav>
        </aside>
        <script>
            // Xác định URL hiện tại
            const currentPath = window.location.pathname;

            // Lấy tất cả các mục nav-item
            const navItems = document.querySelectorAll('.nav-item a');

            // Duyệt qua từng mục và thêm lớp active nếu URL trùng khớp
            navItems.forEach(item => {
                if (item.getAttribute('href') === currentPath) {
                    item.parentElement.classList.add('active');
                }
            });
        </script>
        <!-- ======== sidebar-nav end =========== -->