package vn.pad.laptopshop.service;

import java.util.HashMap;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Optional;

import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;

import vn.pad.laptopshop.domain.Product;
import vn.pad.laptopshop.repository.ProductRepository;

@Service
public class ProductService {
    private final ProductRepository productRepository;

    public ProductService(ProductRepository productRepository) {
        this.productRepository = productRepository;
    }

    public Page<Product> fetchProducts(Pageable page) {
        return this.productRepository.findAll(page);
    }

    public Product saveProduct(Product product) {
        return this.productRepository.save(product);
    }

    public Optional<Product> fetchProductById(long id) {
        return this.productRepository.findById(id);
    }

    public void deleteProduct(long id) {
        this.productRepository.deleteById(id);
    }

    public Page<Product> searchProducts(String keyword, String target, String priceRange, String factory,
            Pageable pageable) {
        if (!keyword.isEmpty() && !target.isEmpty() && !priceRange.isEmpty() && !factory.isEmpty()) {
            return this.productRepository.findByNameContainingIgnoreCaseAndPriceBetweenAndFactory(keyword,
                    target, priceRange, factory, pageable);
        } else if (!keyword.isEmpty()) {
            return this.productRepository.findByNameContainingIgnoreCase(keyword, pageable);
        } else if (!target.isEmpty()) {
            return this.productRepository.findByTarget(target, pageable);
        } else if (!priceRange.isEmpty()) {
            switch (priceRange) {
                case "10to15":
                    return this.productRepository.findByPriceBetween(10000000L, 15000000L, pageable);

                case "15to20":
                    return this.productRepository.findByPriceBetween(15000000L, 20000000L, pageable);

                case "20to25":
                    return this.productRepository.findByPriceBetween(20000000L, 25000000L, pageable);

                case "over25":
                    return this.productRepository.findByPriceBetween(25000001L, Long.MAX_VALUE, pageable);

                default:
                    return this.productRepository.findAll(pageable);

            }
        } else if (!factory.isEmpty()) {
            return this.productRepository.findByFactory(factory, pageable);
        } else {
            return this.productRepository.findAll(pageable);
        }
    }

    public long countAllProduct() {
        return this.productRepository.count();
    }

    public long countSold() {
        Long totalSold = this.productRepository.sumTotalSold();
        return totalSold != null ? totalSold : 0;
    }

    public Map<String, Double> getRevenueByFactory() {
        List<Object[]> results = productRepository.getRevenueByFactory();
        Map<String, Double> data = new LinkedHashMap<>();
        for (Object[] row : results) {
            String factory = (String) row[0];
            Double revenue = (Double) row[1];
            data.put(factory, revenue);
        }
        return data;
    }

    public Map<String, Long> getProductCountByFactory() {
        List<Object[]> results = productRepository.getProductCountByFactory();
        Map<String, Long> data = new LinkedHashMap<>();
        for (Object[] row : results) {
            String factory = (String) row[0];
            Long count = (Long) row[1];
            data.put(factory, count);
        }
        return data;
    }

}
