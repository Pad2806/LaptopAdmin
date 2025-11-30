<%@page contentType="text/html" pageEncoding="UTF-8" %>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
        <%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
            <%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
                <!DOCTYPE html>
                <html lang="en">

                <head>
                    <meta charset="UTF-8" />
                    <meta http-equiv="X-UA-Compatible" content="IE=edge" />
                    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
                    <link rel="shortcut icon" href="/assets/images/pad.ico" type="image/x-icon" />
                    <title>PADLaptop - Admin</title>

                    <link rel="stylesheet" href="../assets/css/bootstrap.min.css" />
                    <link rel="stylesheet" href="../assets/css/lineicons.css" rel="stylesheet" type="text/css" />
                    <link rel="stylesheet" href="../assets/css/materialdesignicons.min.css" rel="stylesheet"
                        type="text/css" />
                    <link rel="stylesheet" href="../assets/css/fullcalendar.css" />
                    <link rel="stylesheet" href="../assets/css/fullcalendar.css" />
                    <link rel="stylesheet" href="../assets/css/main.css" />
                    <script src="https://kit.fontawesome.com/b18b97bab9.js" crossorigin="anonymous"></script>
                    <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.7.1/jquery.min.js"></script>
                    <script>
                        $(document).ready(() => {
                            const orgImage = "${product.image}"

                            if (orgImage) {
                                const urlImage = "/images/product/" + orgImage;
                                $("#productPreview").attr("src", urlImage);
                                $("#productPreview").css({ "display": "block" });

                            } else {
                                $("#noProductText").css({ "display": "block" });
                            }
                        }); 
                    </script>
                    <script src="https://use.fontawesome.com/releases/v6.3.0/js/all.js"
                        crossorigin="anonymous"></script>
                </head>

                <body>
                    <div id="preloader">
                        <div class="spinner"></div>
                    </div>
                    <jsp:include page="../layouts/sidebar.jsp" />
                    <jsp:include page="../layouts/header.jsp" />

                    <main class="main-wrapper">
                        <section class="table-components">
                            <div class="container-fluid">
                                <div class="title-wrapper pt-30">
                                    <div class="row align-items-center">
                                        <div class="col-md-6">
                                            <div class="title">
                                                <h2>Chi tiết sản phẩm</h2>
                                            </div>
                                        </div>
                                        <div class="col-md-6">
                                            <div class="breadcrumb-wrapper"
                                                style="display: flex; justify-content: flex-end;">
                                                <nav aria-label="breadcrumb">
                                                    <ol class="breadcrumb">
                                                        <li class="breadcrumb-item">
                                                            <a href="/">Thống kê</a>
                                                        </li>
                                                        <li class="breadcrumb-item">
                                                            <a href="/product">Danh sách sản phẩm</a>
                                                        </li>
                                                        <li class="breadcrumb-item active" aria-current="page">
                                                            Chi tiết sản phẩm - ${product.name}
                                                        </li>
                                                    </ol>
                                                </nav>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                                <div class="form-elements-wrapper">
                                    <div class="row">
                                        <div class="card-style mb-20">
                                            <div class="input-style-1">
                                                <label>ID</label>
                                                <input type="text" value="${product.id}" readonly="true" />
                                            </div>
                                            <div class="input-style-1">
                                                <label>Tên sản phẩm</label>
                                                <input type="text" value="${product.name}" readonly="true" />
                                            </div>
                                            <div class="input-style-1">
                                                <label>Mô tả chi tiết</label>
                                                <textarea id="autoResize" readonly
                                                    oninput="autoResize(this)">${product.detailDesc}</textarea>
                                            </div>
                                            <div class=" input-style-1">
                                                <label>Mô tả ngắn gọn</label>
                                                <input type="text" value="${product.shortDesc}" readonly="true" />
                                            </div>
                                            <div class="input-style-1">
                                                <label>Hãng sản xuất</label>
                                                <input type="text" value="${product.factory}" readonly="true" />
                                            </div>
                                            <div class="input-style-1">
                                                <label>Nhu cầu</label>
                                                <input type="text" value="${product.target}" readonly="true" />
                                            </div>

                                            <div class="input-style-1">
                                                <label>Giá</label>
                                                <fmt:formatNumber var="formattedPrice" value="${product.price}"
                                                    type="number" />
                                                <input type="text" class="form-control" name="price"
                                                    value="${formattedPrice} đ" />
                                            </div>
                                            <div class="input-style-1">
                                                <label>Hình ảnh</label>
                                                <div class="d-flex justify-content-center mt-2">
                                                    <img id="productPreview" alt="product preview"
                                                        style="max-height: 250px; display: none;"
                                                        class="img-fluid rounded-4" />

                                                    <p id="noProductText" class="form-text text-muted"
                                                        style="display: none;">Sản phẩm chưa được thêm hình ảnh!!!</p>
                                                </div>
                                            </div>
                                            <div class="card-footer text-center">
                                                <a href="/product" class="btn btn-success">
                                                    <i class="fas fa-arrow-left me-1"></i>Quay về danh sách sản phẩm
                                                </a>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </section>
                        <jsp:include page="../layouts/footer.jsp" />
                    </main>
                    <script src="../assets/js/bootstrap.bundle.min.js"></script>
                    <script src="../assets/js/Chart.min.js"></script>
                    <script src="../assets/js/dynamic-pie-chart.js"></script>
                    <script src="../assets/js/moment.min.js"></script>
                    <script src="../assets/js/fullcalendar.js"></script>
                    <script src="../assets/js/jvectormap.min.js"></script>
                    <script src="../assets/js/world-merc.js"></script>
                    <script src="../assets/js/polyfill.js"></script>
                    <script src="../assets/js/main.js"></script>
                    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/js/bootstrap.bundle.min.js"
                        crossorigin="anonymous"></script>
                    <script src="/js/scripts.js"></script>
                    <script>
                        function autoResize(textarea) {
                            textarea.style.height = "auto";
                            textarea.style.height = (textarea.scrollHeight) + "px";
                        }
                        window.addEventListener('DOMContentLoaded', function () {
                            const ta = document.getElementById('autoResize');
                            if (ta) autoResize(ta);
                        });
                    </script>
                </body>

                </html>