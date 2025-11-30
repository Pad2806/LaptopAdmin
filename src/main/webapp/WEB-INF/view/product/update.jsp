<%@page contentType="text/html" pageEncoding="UTF-8" %>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
        <%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
            <!DOCTYPE html>
            <html lang="en">

            <head>
                <meta charset="UTF-8" />
                <meta http-equiv="X-UA-Compatible" content="IE=edge" />
                <meta name="viewport" content="width=device-width, initial-scale=1.0" />
                <link rel="shortcut icon" href="/assets/images/pad.ico" type="image/x-icon" />
                <title>PADLaptop - Admin</title>

                <!-- ========== All CSS files linkup ========= -->
                <link rel="stylesheet" href="../../assets/css/bootstrap.min.css" />
                <link rel="stylesheet" href="../../assets/css/lineicons.css" rel="stylesheet" type="text/css" />
                <link rel="stylesheet" href="../../assets/css/materialdesignicons.min.css" rel="stylesheet"
                    type="text/css" />
                <link rel="stylesheet" href="../../assets/css/fullcalendar.css" />
                <link rel="stylesheet" href="../../assets/css/fullcalendar.css" />
                <link rel="stylesheet" href="../../assets/css/main.css" />
                <script src="https://kit.fontawesome.com/b18b97bab9.js" crossorigin="anonymous"></script>
                <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.7.1/jquery.min.js"></script>
                <script>
                    $(document).ready(() => {
                        const productFile = $("#productFile");
                        const orgImage = "${newProduct.image}"

                        if (orgImage) {
                            const urlImage = "/images/product/" + orgImage;
                            $("#productPreview").attr("src", urlImage);
                            $("#productPreview").css({ "display": "block" });
                        } else {
                            $("#noProductText").css({ "display": "block" });
                        }

                        productFile.change(function (e) {
                            const imgURL = URL.createObjectURL(e.target.files[0]);
                            $("#productPreview").attr("src", imgURL);
                            $("#productPreview").css({ "display": "block" });
                            $("#noProductText").css({ "display": "none" });
                        });
                    }); 
                </script>
            </head>

            <body>
                <div id="preloader">
                    <div class="spinner"></div>
                </div>

                <jsp:include page="../layouts/header.jsp" />
                <jsp:include page="../layouts/sidebar.jsp" />
                <main class="main-wrapper">
                    <section class="table-components">
                        <div class="container-fluid">
                            <div class="title-wrapper pt-30">
                                <div class="row align-items-center">
                                    <div class="col-md-6">
                                        <div class="title">
                                            <h2>Cập nhật sản phẩm</h2>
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
                                                        Cập nhật sản phẩm - ${newProduct.name}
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
                                        <form:form method="post" action="/product/update" class="row"
                                            enctype="multipart/form-data" modelAttribute="newProduct">
                                            <c:set var="errorName">
                                                <form:errors path="name" cssClass="invalid-feedback" />
                                            </c:set>
                                            <c:set var="errorPrice">
                                                <form:errors path="price" cssClass="invalid-feedback" />
                                            </c:set>
                                            <c:set var="errorDetailDesc">
                                                <form:errors path="detailDesc" cssClass="invalid-feedback" />
                                            </c:set>
                                            <c:set var="errorShortDesc">
                                                <form:errors path="shortDesc" cssClass="invalid-feedback" />
                                            </c:set>
                                            <c:set var="errorQuantity">
                                                <form:errors path="quantity" cssClass="invalid-feedback" />
                                            </c:set>
                                            <div class="input-style-1" style="display: none;">
                                                <label>ID</label>
                                                <form:input type="text" path="id" />
                                            </div>
                                            <div class="input-style-1">
                                                <label>Tên sản phẩm</label>
                                                <form:input type="text" placeholder="Nhập tên sản phẩm"
                                                    class="form-control ${not empty errorName ? 'is-invalid' : ''}"
                                                    path="name" />
                                                ${errorName}
                                            </div>
                                            <div class="input-style-1">
                                                <label>Giá</label>
                                                <form:input type="number" placeholder="Nhập giá"
                                                    class="form-control ${not empty errorPrice ? 'is-invalid' : ''}"
                                                    path="price" />
                                                ${errorPrice}
                                            </div>
                                            <div class=" input-style-1">
                                                <label>Mô tả chi tiết</label>
                                                <form:textarea type="text" placeholder="Nhập mô tả chi tiết"
                                                    class="form-control ${not empty errorDetailDesc ? 'is-invalid' : ''}"
                                                    path="detailDesc" />
                                                ${errorDetailDesc}
                                            </div>
                                            <div class="input-style-1">
                                                <label>Mô tả ngắn gọn</label>
                                                <form:input type="text"
                                                    class="form-control ${not empty errorShortDesc ? 'is-invalid' : ''}"
                                                    path="shortDesc" />
                                                ${errorShortDesc}
                                            </div>
                                            <div class="input-style-1">
                                                <label>Số lượng</label>
                                                <form:input type="number"
                                                    class="form-control ${not empty errorQuantity ? 'is-invalid' : ''}"
                                                    path="quantity" />
                                                ${errorQuantity}
                                            </div>
                                            <div class="select-style-1">
                                                <label class="form-label">Hãng sản xuất</label>
                                                <form:select class="form-select" path="factory">
                                                    <form:option value="APPLE">Apple (MacBook)</form:option>
                                                    <form:option value="ASUS">Asus</form:option>
                                                    <form:option value="ACER">Acer</form:option>
                                                    <form:option value="DELL">Dell</form:option>
                                                    <form:option value="GIGABYTE">Gigabyte</form:option>
                                                    <form:option value="HP">HP</form:option>
                                                    <form:option value="LENOVO">Lenovo</form:option>
                                                    <form:option value="MSI">MSI</form:option>
                                                </form:select>
                                            </div>
                                            <div class="select-style-1">
                                                <label class="form-label">Nhu cầu</label>
                                                <form:select class="form-select" path="target">
                                                    <form:option value="GAMING">Gaming</form:option>
                                                    <form:option value="SINHVIEN-VANPHONG">Sinh viên - Văn phòng
                                                    </form:option>
                                                    <form:option value="THIET-KE-DO-HOA">Thiết kế đồ họa
                                                    </form:option>
                                                    <form:option value="MONG-NHE">Mỏng nhẹ</form:option>
                                                    <form:option value="DOANH-NHAN">Doanh nhân</form:option>
                                                </form:select>
                                            </div>
                                            <div class="col-12 mb-3">
                                                <label for="productFile" class="form-label">Hình ảnh:</label>
                                                <input class="form-control" type="file" id="productFile"
                                                    accept=".png, .jpg, .jpeg" name="productFile" />
                                            </div>
                                            <div class="d-flex justify-content-center mb-3">
                                                <img style="max-height: 250px; display: none;" alt="productImg preview"
                                                    id="productPreview" class="img-fluid rounded-4" />
                                            </div>
                                            <button class="main-btn primary-btn btn-hover w-100 text-center">
                                                Cập nhật sản phẩm
                                            </button>
                                        </form:form>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </section>
                    <jsp:include page="../layouts/footer.jsp" />
                </main>
                <script src="../../assets/js/bootstrap.bundle.min.js"></script>
                <script src="../../assets/js/Chart.min.js"></script>
                <script src="../../assets/js/dynamic-pie-chart.js"></script>
                <script src="../../assets/js/moment.min.js"></script>
                <script src="../../assets/js/fullcalendar.js"></script>
                <script src="../../assets/js/jvectormap.min.js"></script>
                <script src="../../assets/js/world-merc.js"></script>
                <script src="../../assets/js/polyfill.js"></script>
                <script src="../../assets/js/main.js"></script>
                <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/js/bootstrap.bundle.min.js"
                    crossorigin="anonymous"></script>
                <script src="/js/scripts.js"></script>
            </body>

            </html>