<%@page contentType="text/html" pageEncoding="UTF-8" %>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
        <%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
            <!DOCTYPE html>
            <html lang="en">

            <head>
                <meta charset="UTF-8" />
                <meta http-equiv="X-UA-Compatible" content="IE=edge" />
                <meta name="viewport" content="width=device-width, initial-scale=1.0" />
                <link rel="shortcut icon" href="/assets/images/pad.ico" type="image/x-icon" />
                <title>PADLaptop - Admin</title>

                <link rel="stylesheet" href="assets/css/bootstrap.min.css" />
                <link rel="stylesheet" href="assets/css/lineicons.css" rel="stylesheet" type="text/css" />
                <link rel="stylesheet" href="assets/css/materialdesignicons.min.css" rel="stylesheet" type="text/css" />
                <link rel="stylesheet" href="assets/css/fullcalendar.css" />
                <link rel="stylesheet" href="assets/css/fullcalendar.css" />
                <link rel="stylesheet" href="assets/css/main.css" />
                <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>

                <script src="https://kit.fontawesome.com/b18b97bab9.js" crossorigin="anonymous"></script>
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
                                    <div class="col-md-12">
                                        <div class="title">
                                            <div class="col-12 d-flex justify-content-between align-items-center">
                                                <h2 class="mb-3">Danh sách sản phẩm</h2>
                                                <div>
                                                    <a href="/product/export/pdf" class="btn"
                                                        style="background-color: bisque;"><i
                                                            class="fa-solid fa-file-pdf" style="color: #cf3030;"></i><i
                                                            class="fa-solid fa-download fa-2xs"
                                                            style="color: #cf3030; position: relative; top: 5px;"></i></a>
                                                    <a href="/product/export/excel" class="btn"
                                                        style="background-color: bisque;"><i
                                                            class="fa-solid fa-file-excel"
                                                            style="color: #cf3030;"></i><i
                                                            class="fa-solid fa-download fa-2xs"
                                                            style="color: #cf3030; position: relative; top: 5px;"></i>
                                                    </a>
                                                </div>
                                            </div>

                                            <div class="col-md-6">
                                                <div class="breadcrumb-wrapper">
                                                    <nav aria-label="breadcrumb">
                                                        <ol class="breadcrumb">
                                                            <li class="breadcrumb-item">
                                                                <a href="/">Thống kê</a>
                                                            </li>
                                                            <li class="breadcrumb-item active" aria-current="page">
                                                                Danh sách sản phẩm
                                                            </li>
                                                        </ol>
                                                    </nav>
                                                </div>
                                            </div>
                                            <form action="/product" method="get"
                                                class="row g-2 align-items-center mb-3">
                                                <div class="col-md-12 d-flex align-items-center">
                                                    <input type="text" name="keyword" class="form-control"
                                                        placeholder="Tìm theo tên sản phẩm" value="${param.keyword}" />
                                                    <a href="/product"
                                                        class="btn btn-sm border-0 bg-transparent text-danger p-0 ${not empty param.keyword ? 'd-block':'d-none'}"
                                                        style="font-size: 1.2rem; line-height: 1;  margin-left: 3px;"
                                                        title="Xóa tìm kiếm">
                                                        <i class="fas fa-times"></i>
                                                    </a>
                                                </div>

                                                <div class="col-12 d-flex align-items-center">
                                                    <div class="col-auto">
                                                        <a href="/product"
                                                            class="btn btn-primary d-flex justify-content-center align-items-center"
                                                            style="width: 100px; height: 44px;">
                                                            ${param.factory != null || param.priceRange !=null?
                                                            '<i class="fas fa-times" style="margin-right: 5px;"></i> Hủy
                                                            lọc' : '<i class="fa-solid fa-filter"
                                                                style="margin-right: 5px;"></i> Lọc'}</a>
                                                    </div>
                                                    <div class="col-auto">
                                                        <a href="/product?factory=Apple"
                                                            class="btn  ${param.factory == 'Apple' ? 'active' : ''}"
                                                            style="background-color: #ffffff; margin-left: 10px;">
                                                            <img src="https://cdnv2.tgdd.vn/mwg-static/common/Category/f9/bf/f9bf13ff9843115d6edacf7ba01af389.png"
                                                                alt="Apple" width="70" height="30" />
                                                        </a>
                                                        <a href="/product?factory=Asus"
                                                            class="btn  ${param.factory == 'Asus' ? 'active' : ''}"
                                                            style="background-color: #ffffff; margin-left: 5px;">
                                                            <img src="https://cdnv2.tgdd.vn/mwg-static/common/Category/9f/72/9f72697b78e17090628020cca9cce5e6.png"
                                                                alt="Asus" width="70" height="30" />
                                                        </a>
                                                        <a href="/product?factory=Acer"
                                                            class="btn  ${param.factory == 'Acer' ? 'active' : ''}"
                                                            style="background-color: #ffffff; margin-left: 5px;">
                                                            <img src="https://cdnv2.tgdd.vn/mwg-static/common/Category/6a/6f/6a6f7e4792cdbc7946e58e539d1f05f1.png"
                                                                alt="Acer" width="70" height="30" />
                                                        </a>
                                                        <a href="/product?factory=Dell"
                                                            class="btn  ${param.factory == 'Dell' ? 'active' : ''}"
                                                            style="background-color: #ffffff; margin-left: 5px;">
                                                            <img src="https://cdnv2.tgdd.vn/mwg-static/common/Category/c9/ea/c9eac61be9530e9c6c4404ba573086c4.png"
                                                                alt="Dell" width="70" height="30" />
                                                        </a>
                                                        <a href="/product?factory=Gigabyte"
                                                            class="btn  ${param.factory == 'Gigabyte' ? 'active' : ''}"
                                                            style="background-color: #ffffff; margin-left: 5px;">
                                                            <img src="https://cdnv2.tgdd.vn/mwg-static/common/Category/69/6f/696f3b1b67bbe449ff729b25784dfdfb.png"
                                                                alt="Gigabyte" width="70" height="30" />
                                                        </a>

                                                        <a href="/product?factory=HP"
                                                            class="btn  ${param.factory == 'HP' ? 'active' : ''}"
                                                            style="background-color: #ffffff; margin-left: 5px;">
                                                            <img src="https://cdnv2.tgdd.vn/mwg-static/common/Category/b2/11/b2118350c0f60b9ecb1e8ef65cb2de96.png"
                                                                alt="HP" width="70" height="30" />
                                                        </a>
                                                        <a href="/product?factory=Lenovo"
                                                            class="btn  ${param.factory == 'Lenovo' ? 'active' : ''}"
                                                            style="background-color: #ffffff; margin-left: 5px;">
                                                            <img src="https://cdnv2.tgdd.vn/mwg-static/common/Category/0b/90/0b907e4551b7ad8857426905ae627cad.png"
                                                                alt="Lenovo" width="70" height="30" />
                                                        </a>

                                                        <a href="/product?factory=MSI"
                                                            class="btn  ${param.factory == 'MSI' ? 'active' : ''}"
                                                            style="background-color: #ffffff; margin-left: 5px;">
                                                            <img src="https://cdnv2.tgdd.vn/mwg-static/common/Category/44/af/44af0b82dd48675388be5cf873c49393.png"
                                                                alt="MSI" width="70" height="30" />
                                                        </a>


                                                    </div>
                                                </div>
                                                <div class="col-md-6">
                                                    <a href="/product?priceRange=10to15"
                                                        class="btn  ${param.priceRange == '10to15' ? 'active' : ''}"
                                                        style="background-color: #ffffff; margin-left: 3px; height: 44px;">Từ
                                                        10-15 triệu
                                                    </a>
                                                    <a href="/product?priceRange=15to20"
                                                        class="btn  ${param.priceRange == '15to20' ? 'active' : ''}"
                                                        style="background-color: #ffffff; margin-left: 3px; height: 44px;">Từ
                                                        15-20 triệu
                                                    </a>
                                                    <a href="/product?priceRange=20to25"
                                                        class="btn  ${param.priceRange == '20to25' ? 'active' : ''}"
                                                        style="background-color: #ffffff; margin-left: 3px; height: 44px;">Từ
                                                        20-25
                                                        triệu
                                                    </a>

                                                    <a href="/product?priceRange=over25"
                                                        class="btn  ${param.priceRange == 'over25' ? 'active' : ''}"
                                                        style="background-color: #ffffff; margin-left: 3px; height: 44px;">Trên
                                                        25
                                                        triệu
                                                    </a>
                                                </div>
                                                <div class="col-md-6 d-flex align-items-center">
                                                    <select class="form-select" name="target"
                                                        onchange="this.form.submit()">
                                                        <c:if test="${empty param.target}">
                                                            <option value="">Chọn nhu cầu</option>
                                                        </c:if>
                                                        <option value="GAMING" ${param.target=='GAMING' ? 'selected'
                                                            : '' }>Gaming</option>
                                                        <option value="SINHVIEN-VANPHONG"
                                                            ${param.target=='SINHVIEN-VANPHONG' ? 'selected' : '' }>Sinh
                                                            viên - Văn phòng
                                                        </option>
                                                        <option value="THIET-KE-DO-HOA"
                                                            ${param.target=='THIET-KE-DO-HOA' ? 'selected' : '' }>Thiết
                                                            kế đồ họa
                                                        </option>
                                                        <option value="MONG-NHE" ${param.target=='MONG-NHE' ? 'selected'
                                                            : '' }>Mỏng nhẹ</option>
                                                        <option value="DOANH-NHAN" ${param.target=='DOANH-NHAN'
                                                            ? 'selected' : '' }>Doanh nhân</option>
                                                    </select>
                                                    <c:if test="${not empty param.target}">
                                                        <a href="/product"
                                                            class="btn btn-sm border-0 bg-transparent text-danger p-0"
                                                            style="font-size: 1.2rem; line-height: 1;"
                                                            title="Xóa lọc hãng">
                                                            <i class="fas fa-times"></i>
                                                        </a>
                                                    </c:if>
                                                </div>
                                            </form>
                                        </div>
                                    </div>

                                </div>
                            </div>
                            <div class="tables-wrapper">
                                <div class="row">
                                    <div class="col-lg-12">
                                        <div class="card-style mb-30">
                                            <div class="table-wrapper table-responsive">
                                                <table class="table">
                                                    <thead>
                                                        <tr>
                                                            <th class="lead-email">
                                                                <h6>Hình ảnh</h6>
                                                            </th>
                                                            <th class="lead-phone">
                                                                <h6>Tên sản phẩm</h6>
                                                            </th>
                                                            <th class="lead-company">
                                                                <h6>Giá</h6>
                                                            </th>
                                                            <th class="lead-company">
                                                                <h6>Hãng sản xuất</h6>
                                                            </th>
                                                            <th class="lead-company">
                                                                <h6>Mô tả</h6>
                                                            </th>
                                                            <th>
                                                                <h6></h6>
                                                            </th>
                                                        </tr>
                                                    </thead>
                                                    <tbody>
                                                        <c:forEach var="product" items="${products}">
                                                            <tr>
                                                                <td class="min-width">
                                                                    <image class="img-fluid img-thumbnail rounded-4"
                                                                        src="
                                                                /images/product/${product.image}" width="120"
                                                                        height="100" alt="${product.image}" />
                                                                </td>
                                                                <td class="min-width">
                                                                    <p>${product.name}</p>
                                                                </td>
                                                                <td class="min-width">
                                                                    <fmt:formatNumber type="number"
                                                                        value="${product.price}" /> đ
                                                                </td>
                                                                <td class="min-width">
                                                                    <p>${product.factory}</p>
                                                                </td>
                                                                <td class="min-width">
                                                                    <p>${product.shortDesc}</p>
                                                                </td>
                                                                <td class="min-width">
                                                                    <div class="action justify-content-end">
                                                                        <a href="/product/${product.id}"
                                                                            class="text-dark link-btn"><i
                                                                                class="fas fa-eye"></i>
                                                                        </a>
                                                                        <a href="/product/update/${product.id}"
                                                                            class="text-dark ml-10"><i
                                                                                class="fas fa-edit"></i>
                                                                        </a>
                                                                        <a href="/product/delete/${product.id}"
                                                                            class="text-dark ml-10 delete-btn"
                                                                            data-id="${product.id}">
                                                                            <i class="fas fa-trash"></i>
                                                                        </a>
                                                                    </div>
                                                                </td>
                                                            </tr>
                                                        </c:forEach>
                                                    </tbody>
                                                </table>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                            <nav aria-label="Page navigation example">
                                <ul class="pagination justify-content-center">
                                    <li class="page-item">
                                        <a class="${1 eq currentPage ? 'disabled page-link' : 'page-link'}"
                                            href="/product?page=${currentPage - 1}&keyword=${param.keyword}&target=${param.target}&factory=${param.factory}&priceRange=${param.priceRange}"
                                            aria-label="Previous">
                                            <span aria-hidden="true">&laquo;</span>
                                        </a>
                                    </li>
                                    <c:if test="${totalPages > 0}">
                                        <c:forEach begin="0" end="${totalPages-1}" varStatus="loop">
                                            <li class="page-item"><a
                                                    class="${(loop.index + 1) eq currentPage ? 'active page-link' : 'page-link'}"
                                                    href="/product?page=${loop.index+1}&keyword=${param.keyword}&target=${param.target}&factory=${param.factory}&priceRange=${param.priceRange}">${loop.index+1}</a>
                                            </li>
                                        </c:forEach>
                                    </c:if>
                                    <li class="page-item">
                                        <a class="${totalPages eq currentPage ? 'disabled page-link' : 'page-link'}"
                                            href="/product?page=${currentPage + 1}&keyword=${param.keyword}&target=${param.target}&factory=${param.factory}&priceRange=${param.priceRange}"
                                            aria-label="Next">
                                            <span aria-hidden="true">&raquo;</span>
                                        </a>
                                    </li>
                                </ul>
                            </nav>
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
                    document.addEventListener("DOMContentLoaded", function () {
                        const deleteButtons = document.querySelectorAll(".delete-btn");

                        deleteButtons.forEach(button => {
                            button.addEventListener("click", function (e) {
                                e.preventDefault(); // chặn hành động mặc định

                                const deleteUrl = button.getAttribute("href");

                                Swal.fire({
                                    title: 'Bạn có chắc chắn muốn xoá sản phẩm này?',
                                    text: "Hành động này sẽ không thể hoàn tác!",
                                    icon: 'warning',
                                    showCancelButton: true,
                                    confirmButtonColor: '#d33',
                                    cancelButtonColor: '#3085d6',
                                    confirmButtonText: 'Xóa',
                                    cancelButtonText: 'Hủy'
                                }).then((result) => {
                                    if (result.isConfirmed) {
                                        window.location.href = deleteUrl;
                                    }
                                });
                            });
                        });
                    });
                </script>
            </body>

            </html>