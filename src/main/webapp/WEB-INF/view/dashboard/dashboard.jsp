<%@page contentType="text/html" pageEncoding="UTF-8" %>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
        <%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

            <!DOCTYPE html>
            <html lang="en">

            <head>
                <meta charset="UTF-8" />
                <meta http-equiv="X-UA-Compatible" content="IE=edge" />
                <meta name="viewport" content="width=device-width, initial-scale=1.0" />
                <link rel="shortcut icon" href="/assets/images/pad.ico" type="image/x-icon" />
                <title>PADLaptop - Admin</title>

                <!-- ========== All CSS files linkup ========= -->
                <link rel="stylesheet" href="assets/css/bootstrap.min.css" />
                <link rel="stylesheet" href="assets/css/lineicons.css" rel="stylesheet" type="text/css" />
                <link rel="stylesheet" href="assets/css/materialdesignicons.min.css" rel="stylesheet" type="text/css" />
                <link rel="stylesheet" href="assets/css/fullcalendar.css" />
                <link rel="stylesheet" href="assets/css/fullcalendar.css" />
                <link rel="stylesheet" href="assets/css/main.css" />
                <script src="https://kit.fontawesome.com/b18b97bab9.js" crossorigin="anonymous"></script>
                <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>

            </head>

            <body>
                <div id="preloader">
                    <div class="spinner"></div>
                </div>

                <jsp:include page="../layouts/sidebar.jsp" />
                <jsp:include page="../layouts/header.jsp" />
                <main class="main-wrapper">
                    <section class="section">
                        <div class="container-fluid">
                            <div class="title-wrapper pt-30">
                                <div class="row align-items-center">
                                    <div class="col-md-6">
                                        <div class="title">
                                            <h2>Thống kê sản phẩm</h2>
                                        </div>
                                    </div>
                                </div>
                            </div>
                            <div class="row">
                                <div class="col-xl-6 col-lg-4 col-sm-6">
                                    <div class="icon-card mb-30  d-flex justify-content-center">
                                        <div class="icon purple">
                                            <i class="lni lni-cart-full"></i>
                                        </div>
                                        <div class="content">
                                            <h6 class="mb-10">Tổng sản phẩm</h6>
                                            <h3 class="text-bold mb-10">${totalProducts} sản phẩm</h3>
                                            <a href="/product" class="text-sm text-success">
                                                <i class="fa-solid fa-circle-info" style="color: #f8cbad;"></i>
                                                <span class="text-gray">Xem chi tiết</span>
                                            </a>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-xl-6 col-lg-4 col-sm-6">
                                    <div class="icon-card mb-30  d-flex justify-content-center">
                                        <div class="icon success">
                                            <i class="lni lni-dollar"></i>
                                        </div>
                                        <div class="content">
                                            <h6 class="mb-10">Tổng sản phẩm đã bán</h6>
                                            <h3 class="text-bold mb-10">${totalSoldProducts} sản phẩm</h3>
                                            <a href="/product" class="text-sm text-success">
                                                <i class="fa-solid fa-circle-info" style="color: #f8cbad;"></i>
                                                <span class="text-gray">Xem chi tiết</span>
                                            </a>
                                        </div>
                                    </div>
                                </div>
                            </div>
                            <div class="container-fluid">
                                <h4 style="text-align: center;">Biểu đồ doanh thu theo từng hãng sản xuất</h4>
                                <canvas id="revenueChart"></canvas>
                            </div>
                            <div class="container-fluid mt-3">
                                <h4 style="text-align: center;">Biểu đồ thống kê tỷ lệ sản phẩm theo hãng</h4>
                                <canvas id="productPieChart"></canvas>
                            </div>
                        </div>
                    </section>
                    <jsp:include page="../layouts/footer.jsp" />
                </main>
                <script src="assets/js/bootstrap.bundle.min.js"></script>
                <script src="assets/js/Chart.min.js"></script>
                <script src="assets/js/dynamic-pie-chart.js"></script>
                <script src="assets/js/moment.min.js"></script>
                <script src="assets/js/fullcalendar.js"></script>
                <script src="assets/js/jvectormap.min.js"></script>
                <script src="assets/js/world-merc.js"></script>
                <script src="assets/js/polyfill.js"></script>
                <script src="assets/js/main.js"></script>
                <script>
                    const labels = JSON.parse('${labels}');
                    const data = JSON.parse('${data}');

                    new Chart(document.getElementById("revenueChart"), {
                        type: 'bar',
                        data: {
                            labels: labels,
                            datasets: [{
                                label: 'Doanh thu (VNĐ)',
                                data: data,
                                backgroundColor: 'rgba(153, 102, 255, 0.6)',
                                borderColor: 'rgba(153, 102, 255, 1)',
                                borderWidth: 1
                            }]
                        },
                        options: {
                            scales: {
                                y: {
                                    beginAtZero: true
                                }
                            }
                        }
                    });
                </script>
                <script>
                    const productLabels = JSON.parse('${productLabels}');
                    const productData = JSON.parse('${productData}');

                    new Chart(document.getElementById("productPieChart"), {
                        type: 'bar',
                        data: {
                            labels: productLabels,
                            datasets: [{
                                label: 'Tỷ lệ sản phẩm theo hãng',
                                data: productData,
                                backgroundColor: 'rgba(153, 102, 255, 0.6)',
                                borderColor: 'rgba(153, 102, 255, 1)',
                                borderWidth: 1
                            }]
                        },
                        options: {
                            responsive: true,
                            plugins: {
                                legend: {
                                    position: 'top',
                                },
                                tooltip: {
                                    callbacks: {
                                        label: function (tooltipItem) {
                                            return tooltipItem.label + ': ' + tooltipItem.raw + ' sản phẩm';
                                        }
                                    }
                                }
                            }
                        }
                    });
                </script>
            </body>

            </html>