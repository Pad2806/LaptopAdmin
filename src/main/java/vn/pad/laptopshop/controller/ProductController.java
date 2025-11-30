package vn.pad.laptopshop.controller;

import com.fasterxml.jackson.core.JsonProcessingException;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.itextpdf.io.font.PdfEncodings;
import com.itextpdf.io.image.ImageDataFactory;
import com.itextpdf.kernel.pdf.*;

import java.io.FileInputStream;
import java.io.IOException;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import com.itextpdf.kernel.font.PdfFont;
import com.itextpdf.kernel.font.PdfFontFactory;
import com.itextpdf.kernel.geom.PageSize;

import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.Optional;

import org.apache.poi.ss.usermodel.*;
import org.apache.poi.xssf.usermodel.XSSFWorkbook;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;

import vn.pad.laptopshop.domain.Product;
import vn.pad.laptopshop.service.ProductService;
import vn.pad.laptopshop.service.UploadService;

import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.multipart.MultipartFile;

import com.itextpdf.layout.Document;
import com.itextpdf.layout.element.Cell;
import com.itextpdf.layout.element.Image;
import com.itextpdf.layout.element.Paragraph;
import com.itextpdf.layout.element.Table;

import jakarta.servlet.ServletOutputStream;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.validation.Valid;

@Controller
public class ProductController {

    private final ProductService productService;
    private final UploadService uploadService;

    public ProductController(ProductService productService, UploadService uploadService) {
        this.productService = productService;
        this.uploadService = uploadService;
    }

    @GetMapping("/")
    public String getProductPage(Model model) throws JsonProcessingException {
        long totalProducts = this.productService.countAllProduct();
        long soldProducts = this.productService.countSold();
        Map<String, Double> revenueByFactory = productService.getRevenueByFactory();
        Map<String, Long> productCountByFactory = productService.getProductCountByFactory();

        ObjectMapper objectMapper = new ObjectMapper();
        String labelsJson = objectMapper.writeValueAsString(new ArrayList<>(revenueByFactory.keySet()));
        String dataJson = objectMapper.writeValueAsString(new ArrayList<>(revenueByFactory.values()));

        ObjectMapper objectMapper1 = new ObjectMapper();
        String labelsJson1 = objectMapper1.writeValueAsString(new ArrayList<>(productCountByFactory.keySet()));
        String dataJson1 = objectMapper1.writeValueAsString(new ArrayList<>(productCountByFactory.values()));

        model.addAttribute("labels", labelsJson);
        model.addAttribute("data", dataJson);
        model.addAttribute("productLabels", labelsJson1);
        model.addAttribute("productData", dataJson1);
        model.addAttribute("totalProducts", totalProducts);
        model.addAttribute("totalSoldProducts", soldProducts);
        return "dashboard/dashboard";
    }

    @GetMapping("/product")
    public String getProducts(Model model, @RequestParam("page") Optional<String> pageOptional,
            @RequestParam(value = "keyword", required = false) Optional<String> keywordOptional,
            @RequestParam(value = "target", required = false) Optional<String> targetOptional,
            @RequestParam(value = "priceRange", required = false) Optional<String> priceRangeOptional,
            @RequestParam(value = "factory", required = false) Optional<String> factoryOptional) {
        int page = 1;
        String keyword = keywordOptional.orElse("").trim();
        String target = targetOptional.orElse("");
        String priceRange = priceRangeOptional.orElse("");
        String factory = factoryOptional.orElse("");
        try {
            if (pageOptional.isPresent()) {
                page = Integer.parseInt(pageOptional.get());
            } else {
                // page = 1
            }
        } catch (Exception e) {
            // page = 1
            // TODO: handle exception
        }
        Pageable pageable = PageRequest.of(page - 1, 5);
        Page<Product> products;

        if (!keyword.isEmpty() || !target.isEmpty() || !priceRange.isEmpty() || !factory.isEmpty()) {
            products = this.productService.searchProducts(keyword, target, priceRange, factory,
                    pageable);
        } else {
            products = this.productService.fetchProducts(pageable);
        }

        List<Product> listProducts = products.getContent();
        model.addAttribute("products", listProducts);
        model.addAttribute("currentPage", page);
        model.addAttribute("totalPages", products.getTotalPages());
        model.addAttribute("keyword", keyword);
        model.addAttribute("target", target);
        model.addAttribute("priceRange", priceRange);
        model.addAttribute("factory", factory);
        return "product/show";
    }

    @GetMapping("/product/create")
    public String getCreateProductPage(Model model) {
        model.addAttribute("newProduct", new Product());
        return "product/create";
    }

    @PostMapping("/product/create")
    public String createProductPage(Model model, @ModelAttribute("newProduct") @Valid Product product,
            BindingResult newProductBindingResult, @RequestParam("productFile") MultipartFile file) {
        // validate
        if (newProductBindingResult.hasErrors()) {
            return "product/create";
        }

        String productImg = this.uploadService.handleUploadFile(file, "product");
        product.setImage(productImg);
        this.productService.saveProduct(product);
        return "redirect:/product";
    }

    @GetMapping("/product/{id}")
    public String getProductDetailPage(Model model, @PathVariable long id) {
        Product product = this.productService.fetchProductById(id).get();
        model.addAttribute("product", product);
        return "product/detail";
    }

    @GetMapping("/product/update/{id}")
    public String getUpdateProductPage(Model model, @PathVariable long id) {
        Product currProduct = this.productService.fetchProductById(id).get();
        model.addAttribute("newProduct", currProduct);
        return "product/update";
    }

    @PostMapping("/product/update")
    public String postUpdateProduct(@ModelAttribute("newProduct") @Valid Product product,
            BindingResult newProductBindingResult, @RequestParam("productFile") MultipartFile file) {
        // validate
        if (newProductBindingResult.hasErrors()) {
            return "product/update";
        }

        Product currProduct = this.productService.fetchProductById(product.getId()).get();
        if (currProduct != null) {
            if (!file.isEmpty()) {
                String newImage = this.uploadService.handleUploadFile(file, "product");
                currProduct.setImage(newImage);
            }
            currProduct.setName(product.getName());
            currProduct.setPrice(product.getPrice());
            currProduct.setDetailDesc(product.getDetailDesc());
            currProduct.setShortDesc(product.getShortDesc());
            currProduct.setQuantity(product.getQuantity());
            currProduct.setFactory(product.getFactory());
            currProduct.setTarget(product.getTarget());

            this.productService.saveProduct(currProduct);
        }

        return "redirect:/product";
    }

    @GetMapping("/product/delete/{id}")
    public String getDeleteProductPage(@PathVariable long id) {
        this.productService.deleteProduct(id);
        return "redirect:/product";
    }

    @GetMapping("/product/export/pdf")
    public void exportToPDF(HttpServletResponse response) throws IOException {

        response.setContentType("application/pdf");
        response.setHeader("Content-Disposition", "attachment; filename=danhsachsanpham.pdf");

        ServletOutputStream outputStream = response.getOutputStream();
        PdfWriter writer = new PdfWriter(outputStream);
        PdfDocument pdfDoc = new PdfDocument(writer);
        pdfDoc.setDefaultPageSize(PageSize.A4.rotate());

        Document document = new Document(pdfDoc);
        String fontBold = getClass().getClassLoader().getResource("font/montserrat_bold.ttf").getPath();
        String fontMedium = getClass().getClassLoader().getResource("font/montserrat_medium.ttf").getPath();
        String fontRegular = getClass().getClassLoader().getResource("font/montserrat_regular.ttf").getPath();
        PdfFont pdfFontBold = PdfFontFactory.createFont(fontBold, PdfEncodings.IDENTITY_H);
        PdfFont pdfFontMedium = PdfFontFactory.createFont(fontMedium, PdfEncodings.IDENTITY_H);
        PdfFont pdfFontRegular = PdfFontFactory.createFont(fontRegular, PdfEncodings.IDENTITY_H);

        document.add(new Paragraph("Danh sách sản phẩm").setFont(pdfFontBold).setFontSize(35)
                .setTextAlignment(com.itextpdf.layout.property.TextAlignment.CENTER));
        String currentDateTime = LocalDateTime.now().format(DateTimeFormatter.ofPattern("dd/MM/yyyy HH:mm:ss"));
        document.add(new Paragraph("Ngày tạo: " + currentDateTime).setFont(pdfFontRegular).setFontSize(10)
                .setTextAlignment(com.itextpdf.layout.property.TextAlignment.RIGHT));
        document.add(new Paragraph("Được tạo bởi PAD_ADMIN").setFont(pdfFontRegular).setFontSize(10)
                .setTextAlignment(com.itextpdf.layout.property.TextAlignment.RIGHT));

        float[] columnWidths = { 0.5f, 0.5f, 2f, 4f, 2f, 0.5f, 0.5f, 4f, 2f, 3f };
        Table table = new Table(columnWidths);

        table.addCell(new Cell().add(new Paragraph("STT").setFont(pdfFontMedium)));
        table.addCell(new Cell().add(new Paragraph("Mã sản phẩm").setFont(pdfFontMedium)));
        table.addCell(new Cell().add(new Paragraph("Hình ảnh").setFont(pdfFontMedium)));
        table.addCell(new Cell().add(new Paragraph("Tên sản phẩm").setFont(pdfFontMedium)));
        table.addCell(new Cell().add(new Paragraph("Giá").setFont(pdfFontMedium)));
        table.addCell(new Cell().add(new Paragraph("Số lượng tồn").setFont(pdfFontMedium)));
        table.addCell(new Cell().add(new Paragraph("Số lượng đã bán").setFont(pdfFontMedium)));
        table.addCell(new Cell().add(new Paragraph("Nhu cầu").setFont(pdfFontMedium)));
        table.addCell(new Cell().add(new Paragraph("Hãng sản xuất").setFont(pdfFontMedium)));
        table.addCell(new Cell().add(new Paragraph("Mô tả ngắn gọn").setFont(pdfFontMedium)));

        List<Product> products = productService.fetchProducts(PageRequest.of(0, Integer.MAX_VALUE)).getContent();
        int stt = 1;
        for (Product product : products) {
            table.addCell(new Cell().add(new Paragraph(String.valueOf(stt)).setFont(pdfFontRegular)
                    .setTextAlignment(com.itextpdf.layout.property.TextAlignment.CENTER)));
            table.addCell(new Cell().add(new Paragraph(String.valueOf(product.getId())).setFont(pdfFontRegular)
                    .setTextAlignment(com.itextpdf.layout.property.TextAlignment.CENTER)));
            if (product.getImage() != null && !product.getImage().isEmpty()) {
                String imagePath = "src/main/webapp/resources/images/product/" + product.getImage();
                try {
                    Image image = new Image(ImageDataFactory.create(imagePath));
                    image.scaleToFit(50, 50);
                    table.addCell(new Cell().add(image));
                } catch (Exception e) {
                    table.addCell(new Cell().add(new Paragraph("Không có hình ảnh")));
                }
            } else {
                table.addCell(new Cell().add(new Paragraph("Không có hình ảnh")));
            }

            table.addCell(new Cell().add(new Paragraph(product.getName()).setFont(pdfFontRegular)));
            String formattedPrice = String.format("%,.0fđ", product.getPrice());
            table.addCell(new Cell().add(new Paragraph(formattedPrice).setFont(pdfFontRegular)
                    .setTextAlignment(com.itextpdf.layout.property.TextAlignment.CENTER)));
            table.addCell(new Cell().add(new Paragraph(String.valueOf(product.getQuantity())).setFont(pdfFontRegular)
                    .setTextAlignment(com.itextpdf.layout.property.TextAlignment.CENTER)));
            table.addCell(new Cell().add(new Paragraph(String.valueOf(product.getSold())).setFont(pdfFontRegular)
                    .setTextAlignment(com.itextpdf.layout.property.TextAlignment.CENTER)));
            String target = product.getTarget();
            if (target != null) {
                if (target.equals("GAMING")) {
                    target = "Gaming";
                } else if (target.equals("SINHVIEN-VANPHONG")) {
                    target = "Sinh viên - Văn phòng";
                } else if (target.equals("THIET-KE-DO-HOA")) {
                    target = "Thiết kế đồ hoạ";
                } else if (target.equals("MONG-NHE")) {
                    target = "Mỏng nhẹ";
                } else if (target.equals("DOANH-NHAN")) {
                    target = "Doanh nhân";
                }
            }
            table.addCell(new Cell().add(new Paragraph(target).setFont(pdfFontRegular)));
            table.addCell(new Cell().add(new Paragraph(product.getFactory()).setFont(pdfFontRegular)));
            table.addCell(new Cell().add(new Paragraph(product.getShortDesc()).setFont(pdfFontRegular)));
            stt++;
        }
        document.add(table);
        document.close();
        outputStream.flush();
    }

    @GetMapping("/product/export/excel")
    public void exportToExcel(HttpServletResponse response) throws IOException {
        response.setContentType("application/vnd.openxmlformats-officedocument.spreadsheetml.sheet");
        response.setHeader("Content-Disposition", "attachment; filename=danhsachsanpham.xlsx");

        Workbook workbook = new XSSFWorkbook();
        Sheet sheet = workbook.createSheet("Danh sách sản phẩm");

        Row headerRow = sheet.createRow(0);
        String[] columnNames = {
                "STT", "Mã sản phẩm", "Hình ảnh", "Tên sản phẩm", "Giá", "Số lượng tồn",
                "Số lượng đã bán", "Nhu cầu", "Hãng sản xuất", "Mô tả ngắn gọn", "Mô tả chi tiết"
        };

        for (int i = 0; i < columnNames.length; i++) {
            org.apache.poi.ss.usermodel.Cell cell = headerRow.createCell(i);
            cell.setCellValue(columnNames[i]);
        }

        List<Product> products = productService.fetchProducts(PageRequest.of(0, Integer.MAX_VALUE)).getContent();

        int rowNum = 1;
        for (Product product : products) {
            Row row = sheet.createRow(rowNum++);

            row.createCell(0).setCellValue(rowNum - 1);
            row.createCell(1).setCellValue(product.getId());
            if (product.getImage() != null && !product.getImage().isEmpty()) {
                String imagePath = "src/main/webapp/resources/images/product/" + product.getImage();
                try {
                    FileInputStream imageInputStream = new FileInputStream(imagePath);
                    byte[] imageBytes = imageInputStream.readAllBytes();
                    int pictureIdx = workbook.addPicture(imageBytes, Workbook.PICTURE_TYPE_JPEG);
                    imageInputStream.close();

                    Drawing<?> drawing = sheet.createDrawingPatriarch();
                    ClientAnchor anchor = workbook.getCreationHelper().createClientAnchor();
                    anchor.setCol1(2);
                    anchor.setRow1(rowNum - 1);
                    Picture pict = drawing.createPicture(anchor, pictureIdx);
                    pict.resize(0.2, 0.2);
                } catch (Exception e) {
                    row.createCell(2).setCellValue("Không có hình ảnh");
                }
            } else {
                row.createCell(2).setCellValue("Không có hình ảnh");
            }

            row.createCell(3).setCellValue(product.getName());
            row.createCell(4).setCellValue(String.format("%,.0fđ", product.getPrice()));
            row.createCell(5).setCellValue(product.getQuantity());
            row.createCell(6).setCellValue(product.getSold());

            String target = product.getTarget();
            if (target != null) {
                if (target.equals("GAMING")) {
                    target = "Gaming";
                } else if (target.equals("SINHVIEN-VANPHONG")) {
                    target = "Sinh viên - Văn phòng";
                } else if (target.equals("THIET-KE-DO-HOA")) {
                    target = "Thiết kế đồ hoạ";
                } else if (target.equals("MONG-NHE")) {
                    target = "Mỏng nhẹ";
                } else if (target.equals("DOANH-NHAN")) {
                    target = "Doanh nhân";
                }
            }
            row.createCell(7).setCellValue(target);

            row.createCell(8).setCellValue(product.getFactory());
            row.createCell(9).setCellValue(product.getShortDesc());
            row.createCell(10).setCellValue(product.getDetailDesc());
        }
        for (int i = 0; i < columnNames.length; i++) {
            sheet.autoSizeColumn(i);
        }
        workbook.write(response.getOutputStream());
        workbook.close();
    }
}
